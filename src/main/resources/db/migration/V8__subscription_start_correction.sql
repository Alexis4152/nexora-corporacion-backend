-- =====================================================================================
-- V8: corrección de la fecha de inicio de una suscripción (captura equivocada).
-- Permiso sensible propio: solo SUPER_ADMIN y ADMINISTRADOR. Anula y reemite el cargo del primer periodo.
-- =====================================================================================

INSERT INTO permissions (code, module, description, sensitive, sort_order) VALUES
 ('subscriptions.correct', 'subscriptions', 'Corregir la fecha de inicio (anula y reemite el cargo del primer periodo)', TRUE, 54)
ON CONFLICT (code) DO NOTHING;

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.code = 'subscriptions.correct'
WHERE r.code IN ('SUPER_ADMIN', 'ADMINISTRADOR')
ON CONFLICT DO NOTHING;
