const frontLoginUrl =
  Cypress.env("frontLoginUrl") ||
  "http://127.0.0.1:8080/springboot2y6s2/front/dist/index.html#/login";
const apiBaseUrl =
  Cypress.env("apiBaseUrl") || "http://127.0.0.1:8080/springboot2y6s2";

function loginByApi() {
  return cy
    .request({
      method: "POST",
      url: `${apiBaseUrl}/yonghu/login`,
      qs: { username: "user1", password: "user1" },
    })
    .its("body")
    .then((body) => body.token);
}

function cleanupCart(token) {
  return cy
    .request({
      method: "GET",
      url: `${apiBaseUrl}/cart/list`,
      qs: { page: 1, limit: 20, userid: 11, goodid: 81 },
      headers: { Token: token },
    })
    .then((response) => {
      const rows = response.body.data.list || [];
      rows.forEach((row) => {
        cy.request({
          method: "POST",
          url: `${apiBaseUrl}/cart/delete`,
          headers: { Token: token },
          body: [row.id],
        });
      });
    });
}

describe("front shopping flow", () => {
  beforeEach(() => {
    cy.clearLocalStorage();
    loginByApi().then((token) => {
      cleanupCart(token);
    });
  });

  it("logs in and adds a product to cart", () => {
    cy.visit(frontLoginUrl);
    cy.get('input[placeholder="请输入账户"]').type("user1");
    cy.get('input[placeholder="请输入密码"]').type("user1");
    cy.contains("button", "登录").click();

    cy.url().should("include", "/index/center");
    cy.contains("健身商品").click();
    cy.url().should("include", "/index/jianshenshangpin");

    cy.contains("商品名称:商品名称1").click();
    cy.url().should("include", "jianshenshangpinDetail");
    cy.contains("button", "添加到购物车").click();
    cy.contains("添加成功").should("be.visible");

    cy.visit("http://127.0.0.1:8080/springboot2y6s2/front/dist/index.html#/index/cart");
    cy.contains("商品名称1").should("be.visible");
  });
});
