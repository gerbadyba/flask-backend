# import flask

from flask import *

# initialize our app

app=Flask(__name__)

# creating routes

# api for home
@app.route("/api/home")

# define function

def home():
    return jsonify ({"message":"Welcome to home api"})


# api for products

@app.route("/api/products")

def products():
    return jsonify ({"message":"Welcome to products api"})


# endpoint to calculate 2 numbers

@app.route("/api/calc",methods=["POST"])
def calc():
    num1=request.form["num1"]
    num2=request.form["num2"]
    
    sum=int(num1)+int(num2)
    return jsonify ({"The sum is":sum})



# endpoint to calculate simple interest
@app.route("/api/calculate",methods=["POST"])
def simple_interest():
    principal=request.form["principal"]
    rate=request.form["rate"]
    time=request.form["time"]

    interest=(int(principal)*int(rate)*int(time)/100)
    return jsonify({"The interest is":interest})






























# running the app

app.run(debug=True)
