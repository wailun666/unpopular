package model.dao;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

import java.util.Date;
import java.util.List;
import model.entity.Cart;
import model.entity.CartPK;
import model.entity.Customer;
import model.entity.Product;

@Stateless
public class CartDAO {

    @PersistenceContext
    private EntityManager em;

    public void addItemToCart(int customerId, int productId, int quantity) {
        Customer customer = em.find(Customer.class, customerId);
        Product product = em.find(Product.class, productId);

        CartPK pk = new CartPK(customerId, productId);
        Cart cart = em.find(Cart.class, pk);

        Date now = new Date();

        if (cart != null) {
            cart.setQuantity(cart.getQuantity() + quantity);
            cart.setUpdatedAt(now);
        } else {
            cart = new Cart(pk, quantity);
            cart.setCustomer(customer);
            cart.setProduct(product);
            cart.setCreatedAt(now);
            cart.setUpdatedAt(now);
            em.persist(cart);
        }
    }

    public void removeItemFromCart(int customerId, int productId) {
        CartPK pk = new CartPK(customerId, productId);
        Cart cart = em.find(Cart.class, pk);
        if (cart != null) {
            em.remove(cart);
        }
    }

    public List<Cart> getCartItemsByCustomer(int customerId) {
        TypedQuery<Cart> query = em.createNamedQuery("Cart.findByCustomerId", Cart.class);
        query.setParameter("customerId", customerId);
        return query.getResultList();
    }

    public void clearCartByCustomer(int customerId) {
        List<Cart> items = getCartItemsByCustomer(customerId);
        for (Cart cart : items) {
            em.remove(cart);
        }
    }

    public void updateCartItemQuantity(int customerId, int productId, int newQuantity) {
        CartPK pk = new CartPK(customerId, productId);
        Cart cart = em.find(Cart.class, pk);
        if (cart != null) {
            cart.setQuantity(newQuantity);
            cart.setUpdatedAt(new Date());
            em.merge(cart);
        }
    }
       
    public void addItemToCart(Cart cart) {      
        System.out.println("cartPK: " + cart.getCartPK());
       // Cart cart = em.find(Cart.class, cart.getCartPK());
     
            em.persist(cart);
        
    }
}
