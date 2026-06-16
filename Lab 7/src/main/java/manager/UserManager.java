package manager;

import entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;

import java.util.List;
import java.util.regex.Pattern;

public class UserManager {

    private final EntityManagerFactory factory = Persistence.createEntityManagerFactory("Lab7PU");
    private final EntityManager em = factory.createEntityManager();

    public void findAll() {
        List<User> list = em.createQuery("SELECT o FROM User o ORDER BY o.id", User.class)
                .getResultList();
        list.forEach(u -> System.out.println(u.getFullname() + " | " + u.getEmail() + " | " + u.getAdmin()));
    }

    public void findById(String id) {
        User user = em.find(User.class, id);
        if (user == null) {
            System.out.println("Không tìm thấy user: " + id);
        } else {
            System.out.println(user.getFullname() + " | " + user.getEmail() + " | " + user.getAdmin());
        }
    }

    public void create() {
        User user = new User("U10", "123", "teo@gmail.com", "Tèo", false);
        try {
            em.getTransaction().begin();
            em.persist(user);
            em.getTransaction().commit();
            System.out.println("Thêm user thành công");
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            System.out.println("Lỗi thêm user: " + e.getMessage());
        }
    }

    public void update() {
        User user = em.find(User.class, "U10");
        if (user == null) {
            System.out.println("Không tìm thấy U10 để cập nhật");
            return;
        }
        user.setFullname("Nguyễn Văn Tèo");
        user.setEmail("teonv@gmail.com");
        try {
            em.getTransaction().begin();
            em.merge(user);
            em.getTransaction().commit();
            System.out.println("Cập nhật user thành công");
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            System.out.println("Lỗi cập nhật: " + e.getMessage());
        }
    }

    public void deleteById(String id) {
        User user = em.find(User.class, id);
        if (user == null) {
            System.out.println("Không tìm thấy user để xóa: " + id);
            return;
        }
        try {
            em.getTransaction().begin();
            em.remove(user);
            em.getTransaction().commit();
            System.out.println("Xóa user thành công");
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            System.out.println("Lỗi xóa: " + e.getMessage());
        }
    }

    public void findByEmailSuffix() {
        TypedQuery<User> query = em.createQuery(
                "SELECT o FROM User o WHERE o.email LIKE :search AND o.admin = :role",
                User.class
        );
        query.setParameter("search", "%@fpt.edu.vn");
        query.setParameter("role", false);
        List<User> list = query.getResultList();
        list.forEach(u -> System.out.println(u.getFullname() + " | " + u.getEmail()));
    }

    public boolean isValidEmail(String email) {
        if (email == null || email.isBlank()) return false;
        String regex = "^[a-zA-Z0-9._%+\\-]+@[a-zA-Z0-9.\\-]+\\.[a-zA-Z]{2,}$";
        return Pattern.matches(regex, email);
    }

    public boolean isValidVietnamesePhone(String phone) {
        if (phone == null || phone.isBlank()) return false;
        String regex = "^(03[2-9]|05[6|8|9]|07[0|6|7|8|9]|08[1-9]|09[0-9])\\d{7}$";
        return Pattern.matches(regex, phone);
    }

    public void close() {
        if (em.isOpen()) em.close();
        if (factory.isOpen()) factory.close();
    }
}
