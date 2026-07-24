package groupe2.service.impl;

import groupe2.entity.Type;
import groupe2.repository.TypeRepository;
import groupe2.service.TypeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TypeServiceImpl implements TypeService {

    @Autowired
    private TypeRepository repo;

    @Override
    public void save(Type type) {
        repo.save(type);
    }

    @Override
    public List<Type> findAll() {
        return repo.findAll();
    }

    @Override
    public Type findById(Long id) {
        return repo.findById(id);
    }

    @Override
    public void delete(Long id) {
        repo.delete(id);
    }
}
