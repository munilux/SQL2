from PyQt5.QtWidgets import (
    QApplication,
    QWidget,
    QLineEdit,
    QPushButton,
    QMessageBox,
    QFormLayout,
)
import sys
import json
import pymysql
from pymysql import MySQLError

try:
    connect = pymysql.connect(
        host="localhost",
        user="root",
        password="1234",
        database="movies",
    )
    cursor = connect.cursor()
    print("Databasaga ulandi")
except MySQLError as a:
    print("Xatolik.", a)
    sys.exit(1)


class MyAPP(QWidget):
    def __init__(self):
        super().__init__()

        self.setWindowTitle("Yangi film qo'shish ilovasi")
        self.resize(450, 350)

        self.inp_nom = QLineEdit(self)
        self.inp_rejissor = QLineEdit(self)
        self.inp_yil = QLineEdit(self)
        self.inp_janr = QLineEdit(self)

        self.btn_qoshish = QPushButton("Qo'shish", self)
        self.btn_qoshish.clicked.connect(self.saqlash)

        layout = QFormLayout()
        layout.addRow("Film nomi:", self.inp_nom)
        layout.addRow("Film rejissori:", self.inp_rejissor)
        layout.addRow("Film yili:", self.inp_yil)
        layout.addRow("Film janri:", self.inp_janr)
        layout.addRow(self.btn_qoshish)

        self.setLayout(layout)

    def saqlash(self):
        nom = self.inp_nom.text().strip()
        rejissor = self.inp_rejissor.text().strip()
        yil = self.inp_yil.text().strip()
        janr = self.inp_janr.text().strip()

        if not nom or not rejissor or not yil or not janr:
            QMessageBox.warning(
                self, "Xatolik", "Iltimos, barcha ma'lumotlarni to'ldiring!"
            )
            return
        if not yil.isdigit():
            QMessageBox.warning(self, "Xatolik", "Yil raqam bo'lishi kerak!")
            return
        if int(yil) <= 0 or int(yil) > 2026:
            QMessageBox.warning(self, "Xatolik", "Yil miqdorida xatolik!")
            return

        film = {"Title": nom, "Director": rejissor, "Year": yil, "Genre": janr}

        try:
            with open("movies.json", "r", encoding="utf-8") as f:
                text = json.load(f)
        except (FileNotFoundError, json.JSONDecodeError):
            text = []

        text.append(film)
        with open("movies.json", "w", encoding="utf-8") as f:
            json.dump(text, f, indent=4, ensure_ascii=False)

        try:
            sql = "INSERT INTO movies (name, rejissor, year, janr) VALUES (%s, %s, %s, %s);"
            cursor.execute(sql, (nom, rejissor, int(yil), janr))
            connect.commit()
        except MySQLError as e:
            QMessageBox.critical(self, "Baza xatoligi", str(e))
            return

        QMessageBox.information(
            self, "Muvaffaqqiyatli", "Film muvaffaqqiyatli qo'shildi!"
        )

        self.inp_nom.clear()
        self.inp_rejissor.clear()
        self.inp_yil.clear()
        self.inp_janr.clear()


app = QApplication(sys.argv)
myApp = MyAPP()
myApp.show()
code = app.exec_()

cursor.close()
connect.close()
sys.exit(code)