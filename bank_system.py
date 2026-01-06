"""
Простая терминальная банковская система
"""

class BankAccount:
    def __init__(self, account_number, holder_name, pin, balance=0):
        self.account_number = account_number
        self.holder_name = holder_name
        self.pin = pin
        self.balance = balance
        self.transactions = []

    def deposit(self, amount):
        if amount > 0:
            self.balance += amount
            self.transactions.append(f"Пополнение: +{amount} руб.")
            return True
        return False

    def withdraw(self, amount):
        if 0 < amount <= self.balance:
            self.balance -= amount
            self.transactions.append(f"Снятие: -{amount} руб.")
            return True
        return False

    def transfer(self, other_account, amount):
        if self.withdraw(amount):
            other_account.deposit(amount)
            self.transactions.append(f"Перевод на счёт {other_account.account_number}: -{amount} руб.")
            other_account.transactions.append(f"Перевод от счёта {self.account_number}: +{amount} руб.")
            return True
        return False


class Bank:
    def __init__(self):
        self.accounts = {}
        self.next_account_number = 1001

    def create_account(self, holder_name, pin, initial_deposit=0):
        account = BankAccount(self.next_account_number, holder_name, pin, initial_deposit)
        self.accounts[self.next_account_number] = account
        self.next_account_number += 1
        return account

    def get_account(self, account_number):
        return self.accounts.get(account_number)

    def authenticate(self, account_number, pin):
        account = self.get_account(account_number)
        if account and account.pin == pin:
            return account
        return None


def main():
    bank = Bank()

    # Создаём тестовые аккаунты
    bank.create_account("Иван Иванов", "1234", 10000)
    bank.create_account("Мария Петрова", "5678", 5000)

    current_account = None

    while True:
        print("\n" + "=" * 40)
        print("       БАНКОВСКАЯ СИСТЕМА")
        print("=" * 40)

        if not current_account:
            print("\n1. Войти в аккаунт")
            print("2. Создать новый аккаунт")
            print("0. Выход")

            choice = input("\nВыберите действие: ")

            if choice == "1":
                try:
                    acc_num = int(input("Номер счёта: "))
                    pin = input("PIN-код: ")
                    current_account = bank.authenticate(acc_num, pin)
                    if current_account:
                        print(f"\nДобро пожаловать, {current_account.holder_name}!")
                    else:
                        print("\nНеверный номер счёта или PIN-код!")
                except ValueError:
                    print("\nОшибка ввода!")

            elif choice == "2":
                name = input("Ваше имя: ")
                pin = input("Придумайте PIN-код: ")
                try:
                    deposit = float(input("Начальный депозит (0 если нет): "))
                    account = bank.create_account(name, pin, deposit)
                    print(f"\nАккаунт создан! Ваш номер счёта: {account.account_number}")
                except ValueError:
                    print("\nОшибка ввода!")

            elif choice == "0":
                print("\nСпасибо за использование банковской системы!")
                break

        else:
            print(f"\nСчёт: {current_account.account_number}")
            print(f"Владелец: {current_account.holder_name}")
            print(f"Баланс: {current_account.balance:.2f} руб.")

            print("\n1. Пополнить счёт")
            print("2. Снять деньги")
            print("3. Перевод на другой счёт")
            print("4. История операций")
            print("5. Выйти из аккаунта")

            choice = input("\nВыберите действие: ")

            if choice == "1":
                try:
                    amount = float(input("Сумма пополнения: "))
                    if current_account.deposit(amount):
                        print(f"\nСчёт пополнен! Новый баланс: {current_account.balance:.2f} руб.")
                    else:
                        print("\nОшибка! Сумма должна быть положительной.")
                except ValueError:
                    print("\nОшибка ввода!")

            elif choice == "2":
                try:
                    amount = float(input("Сумма снятия: "))
                    if current_account.withdraw(amount):
                        print(f"\nУспешно! Новый баланс: {current_account.balance:.2f} руб.")
                    else:
                        print("\nОшибка! Недостаточно средств или неверная сумма.")
                except ValueError:
                    print("\nОшибка ввода!")

            elif choice == "3":
                try:
                    target_acc = int(input("Номер счёта получателя: "))
                    target = bank.get_account(target_acc)
                    if target and target != current_account:
                        amount = float(input("Сумма перевода: "))
                        if current_account.transfer(target, amount):
                            print(f"\nПеревод выполнен! Новый баланс: {current_account.balance:.2f} руб.")
                        else:
                            print("\nОшибка! Недостаточно средств.")
                    else:
                        print("\nСчёт не найден!")
                except ValueError:
                    print("\nОшибка ввода!")

            elif choice == "4":
                print("\n--- История операций ---")
                if current_account.transactions:
                    for t in current_account.transactions:
                        print(f"  {t}")
                else:
                    print("  Операций пока нет.")

            elif choice == "5":
                print(f"\nДо свидания, {current_account.holder_name}!")
                current_account = None


if __name__ == "__main__":
    main()
