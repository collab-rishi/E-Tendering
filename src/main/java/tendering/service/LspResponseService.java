
// --- Service: LspResponseService.java ---
package tendering.service;

import org.springframework.stereotype.Service;
import tendering.dto.TenderReplyRequest;
import tendering.model.LspResponse;
import tendering.model.LspResponse.Status;
import tendering.repository.LspResponseRepository;

import java.util.List;

@Service
public class LspResponseService {

    private final LspResponseRepository lspResponseRepository;

    public LspResponseService(LspResponseRepository lspResponseRepository) {
        this.lspResponseRepository = lspResponseRepository;
    }

    public List<LspResponse> getResponsesByCompanyName(String companyName) {
        return lspResponseRepository.findByLspCompanyName(companyName);
    }

    public boolean updateLspTenderReply(String tenderNo, String companyName, TenderReplyRequest request) {
        var optionalResponse = lspResponseRepository.findByTenderNoAndLspCompanyName(tenderNo, companyName);
        if (optionalResponse.isEmpty()) return false;

        LspResponse response = optionalResponse.get();
        response.setEstimatedArrivalDate(request.getEstimatedArrivalDate());
        response.setBidPrice(request.getBidPrice());
        response.setLspMessage(request.getLspMessage());
        response.setStatus(Status.INPROCESS);

        lspResponseRepository.save(response);
        return true;
    }

    public List<LspResponse> getResponsesByCompanyAndStatus(String companyName, Status status) {
        return lspResponseRepository.findByLspCompanyNameAndStatus(companyName, status);
    }
    public List<LspResponse> getResponsesByCreatedByCompanyAndTenderNo(String companyName, String tenderNo) {
        return lspResponseRepository.findByCreatedByCompanyNameAndTenderNo(companyName, tenderNo);
    }

}
