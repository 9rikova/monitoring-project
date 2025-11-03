import http from "k6/http";
import { check, sleep } from "k6";

export let options = {
    vus: 5,
    iterations: 50
};

export default function () {
    let createRes = http.post("http://localhost:3000/orders", JSON.stringify({}), {
        headers: { "Content-Type": "application/json" },
    });

    check(createRes, {
        "order created": (r) => r.status === 201,
    });

    const order = createRes.json();
    const orderId = order.id;

    sleep(10)

    if (orderId) {
        let cancelRes = http.patch(`http://localhost:3000/orders/${orderId}/complete`);

        check(cancelRes, {
            "order completed": (r) => r.status === 200,
        });
    }

    sleep(10)

    if (orderId) {
        let cancelRes = http.patch(`http://localhost:3000/orders/${orderId}/refund`);

        check(cancelRes, {
            "order refunded": (r) => r.status === 200,
        });
    }

    sleep(15);
}