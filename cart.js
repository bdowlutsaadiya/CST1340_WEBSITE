// Loads the saved cart from the browser.
// The cart is saved as text, so JSON.parse turns it back into a list.
// If nothing is saved yet, it starts with an empty list [].
let cart = JSON.parse(localStorage.getItem("cart")) || [];


// Add to cart buttons:
// finds every "add to cart" button, and when one is clicked it
// reads the book's title and price, adds the book to the cart
// (or adds 1 to its quantity if it's already there),
// shows "✓ Added!" for 2 seconds, then updates the cart.
let buttons = document.querySelectorAll(".add-btn");

for (let btn of buttons) {

    btn.addEventListener("click", function(){

        let title = btn.dataset.title;
        let price = Number(btn.dataset.price);

        let item = cart.find(function(b) {
            return b.title === title;
        });

        if (item) {
            item.qty = item.qty + 1;
        } else {
            cart.push({title: title, price: price, qty: 1});
        }

        btn.textContent = "✓ Added!";

        setTimeout(function () {
            btn.textContent = "add to cart";
        }, 2000);

        updateCart();

    });

}


// updateCart():
// empties the cart table, goes through every book in the cart,
// works out its cost and adds it to the totals, adds a row for it
// in the table (title, quantity, cost, bin button), shows
// "Your cart is empty" if there's nothing, writes the totals
// on the page, then saves the cart as text so other pages can see it.
// The "if" checks make sure it only touches parts that exist on that page.
function updateCart(){

    let count = 0;
    let total = 0;

    let list = document.getElementById("bill-list");

    if (list) {
        list.innerHTML = "";
    }

    for (let i = 0; i < cart.length; i++) {

        let item = cart[i];
        let cost = item.price * item.qty;

        count = count + item.qty;
        total = total + cost;

        if (list) {

            let row = document.createElement("tr");

            row.innerHTML =
                "<td align='left'>" + item.title + "</td>" +
                "<td align='center'>" + item.qty + "</td>" +
                "<td align='center'>$" + cost + "</td>" +
                "<td align='center'><button onclick='removeItem(" + i + ")'>🗑</button></td>";

            list.appendChild(row);

        }

    }

    if (list && cart.length == 0) {
        list.innerHTML = "<tr><td colspan='4'>Your cart is empty</td></tr>";
    }

    if (document.getElementById("cart-count")) {
        document.getElementById("cart-count").textContent = count;
    }

    if (document.getElementById("cart-total")) {
        document.getElementById("cart-total").textContent = total;
    }

    if (document.getElementById("bill-total")) {
        document.getElementById("bill-total").textContent = total;
    }

    localStorage.setItem("cart", JSON.stringify(cart));

}


// removeItem(i):
// removes the book at position i from the cart, then updates the cart.
function removeItem(i) {

    cart.splice(i, 1);

    updateCart();

}


// Shows the saved cart as soon as the page opens.
updateCart();