// --- Repository: LspResponseRepository.java ---
package tendering.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import tendering.model.LspResponse;
import java.util.List;
import java.util.Optional;

public interface LspResponseRepository extends JpaRepository<LspResponse, Long> {
    List<LspResponse> findByLspCompanyName(String companyName);
    Optional<LspResponse> findByTenderNoAndLspCompanyName(String tenderNo, String companyName);
    List<LspResponse> findByLspCompanyNameAndStatus(String companyName, LspResponse.Status status);
    List<LspResponse> findByCreatedByCompanyNameAndTenderNo(String createdByCompanyName, String tenderNo);

}