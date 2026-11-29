
package com.intranet.api.audit.service;

import com.intranet.api.audit.entity.AuditAction;
import com.intranet.api.audit.repository.AuditLogRepository;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Map;

@Service
public class AuditLogService {

    private final AuditLogRepository auditLogRepository;

    public AuditLogService(AuditLogRepository auditLogRepository) {
        this.auditLogRepository = auditLogRepository;
    }

    @Transactional
    public void register(
            AuditAction action,
            String entityName,
            String entityId,
            Map<String, Object> oldValues,
            Map<String, Object> newValues,
            String reason
    ) {
        Authentication authentication = SecurityContextHolder
                .getContext()
                .getAuthentication();

        if (authentication == null
                || !authentication.isAuthenticated()
                || "anonymousUser".equals(authentication.getPrincipal())) {

            throw new IllegalStateException(
                    "No se puede registrar auditoría sin un usuario autenticado"
            );
        }

        // Pendiente: obtener el UUID del usuario autenticado
        // y persistir el evento mediante auditLogRepository.
    }
}
