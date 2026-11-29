// let cart = JSON.parse(localStorage.getItem("cart")) || [];

// let buttons = document.querySelectorAll(".add-btn");

// for (let btn of buttons) {
//     btn.addEventListener("click", function(){
//         let title = btn.dataset.title;
//         let price = Number(btn.dataset.price);

//         let item = cart.find(function(b) {
//             return b.title === title;
//         });
        
//         if (item) {
//             item.qty = item.qty + 1;
//         } else {
//             cart.push({title: title, price: price, qty: 1});
//         }
//         btn.textContent = "✓ Added!";
//         setTimeout(function () {
//             btn.textContent = "add to cart";
//         }, 2000);

//         updateCart();

//     });
// }

// function updateCart(){
//     let count = 0;
//     let total = 0;
//     let list = document.getElementById("bill-list");
//     list.innerHTML = "" ;

//     for (let i = 0; i < cart.length; i++) {
//         let item = cart[i];
//         let cost = item.price * item.qty;
//         count = count + item.qty;
//         total = total + cost;

//         let row = document.createElement("tr");
//         row.innerHTML = 
//             "<td>" + item.title + "</td>" +
//             "<td>" + item.qty + "</td>" +
//             "<td>$" + cost + "</td>" +
//             "<td><button onclick='removeItem(" + i + ")'>🗑</button></td>";
//         list.appendChild(row);
//     }

//     if (cart.length == 0){
//         list.innerHTML = "<tr><td colspan='4'>Your cart is empty</td></tr>";
//     }
//     document.getElementById("cart-count").textContent = count;
//     document.getElementById("cart-total").textContent = total;
//     document.getElementById("bill-total").textContent = total;

//     localStorage.setItem("cart", JSON.stringify(cart)); // this saves the cart whenever a book is added or removed

// }

// function removeItem(i) {
//     cart.splice(i, 1);
//     updateCart();
// }



let cart = JSON.parse(localStorage.getItem("cart")) || [];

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
                "<td align='left'>" + item.title + "</td>" +  //align center so it aligns with headings from cart.html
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


function removeItem(i) {

    cart.splice(i, 1);

    updateCart();

}

// Show saved cart when the page opens
updateCart();

