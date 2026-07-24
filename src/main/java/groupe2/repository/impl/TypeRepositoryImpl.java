package groupe2.repository.impl;

import groupe2.entity.Type;
import groupe2.repository.TypeRepository;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.transaction.Transactional;
import java.util.List;

@Repository
@Transactional
public class TypeRepositoryImpl implements TypeRepository {

    @PersistenceContext
    private EntityManager em;

    @Override
    public void save(Type type) {
        em.merge(type);
    }

    @Override
    public List<Type> findAll() {
        return em.createQuery("FROM Type", Type.class).getResultList();
    }

    @Override
    public Type findById(Long id) {
        return em.find(Type.class, id);
    }

    @Override
    public void delete(Long id) {
        Type type = findById(id);
        if (type != null) em.remove(type);

    }
}
