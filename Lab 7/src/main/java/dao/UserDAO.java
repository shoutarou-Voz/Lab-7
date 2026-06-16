package dao;

import entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import utils.JpaUtils;

import java.util.List;

public class UserDAO {

    public User create(User user) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(user);
            em.getTransaction().commit();
            return user;
        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            if (em.isOpen()) {
                em.close();
            }
        }
    }

    public User update(User user) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            User merged = em.merge(user);
            em.getTransaction().commit();
            return merged;
        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            if (em.isOpen()) {
                em.close();
            }
        }
    }

    public User remove(String id) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            User user = em.find(User.class, id);
            if (user == null) {
                return null;
            }
            em.getTransaction().begin();
            em.remove(user);
            em.getTransaction().commit();
            return user;
        } catch (RuntimeException e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            if (em.isOpen()) {
                em.close();
            }
        }
    }

    public User findById(String id) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            return em.find(User.class, id);
        } finally {
            if (em.isOpen()) {
                em.close();
            }
        }
    }

    public List<User> findAll() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            return em.createQuery("SELECT o FROM User o ORDER BY o.id", User.class)
                    .getResultList();
        } finally {
            if (em.isOpen()) {
                em.close();
            }
        }
    }

    public User authenticate(String id, String password) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            TypedQuery<User> query = em.createQuery(
                    "SELECT o FROM User o WHERE o.id = :id AND o.password = :password",
                    User.class
            );
            query.setParameter("id", id);
            query.setParameter("password", password);
            return query.getResultStream().findFirst().orElse(null);
        } finally {
            if (em.isOpen()) {
                em.close();
            }
        }
    }
}
