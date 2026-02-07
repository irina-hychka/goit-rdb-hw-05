#  Звіт до виконання домашнього завдання до теми: "Вкладені запити. Повторне використання коду"

## Завдання 1: Вкладений запит в SELECT

### Опис завдання:
Відобразити таблицю 'order_details' та поле 'customer_id' з таблиці 'orders' для кожного запису.

### Результат виконання:
Виведено 518 рядків з додатковою колонкою 'customer_id'

**Скриншот:** 

'p1_subquery_select.png'

![p1_subquery_select.png](screenshots/p1_subquery_select.png)

---

## Завдання 2: Вкладений запит в WHERE

### Опис завдання:
Відобразити 'order_details', відфільтрувавши за умовою 'shipper_id=3' з таблиці 'orders'.

### Результат виконання:
Виведено 181 рядок (тільки замовлення з Federal Shipping)

**Скриншот:**

'p2_subquery_where.png'

![p2_subquery_where.png](screenshots/p2_subquery_where.png)

---

## Завдання 3: Вкладений запит в FROM

### Опис завдання:
Вибрати рядки з 'quantity>10', знайти середнє 'quantity', групуючи за 'order_id'.

### Результат виконання:
Виведено 175 замовлень з середніми значеннями

**Скриншот:**

'p3_subquery_from.png'

![p3_subquery_from.png](screenshots/p3_subquery_from.png)

---

## Завдання 4: WITH (CTE)

### Опис завдання:
Розв'язати завдання 3 використовуючи 'WITH'.

### Результат виконання:
Виведено 175 замовлень (результат такий самий як у Завданні 3)

**Скриншот:**

'p4_cte_with.png'

![p4_cte_with.png](screenshots/p4_cte_with.png)

---

## Завдання 5: Функція divide_floats

### Опис завдання:
Створити функцію для ділення двох FLOAT параметрів.

### Результат виконання:
Виведено 10 рядків з оригінальною та поділеною кількістю

**Скриншот:** 

'p5_function_divide.png'

![p5_function_divide.png](screenshots/p5_function_divide.png)
