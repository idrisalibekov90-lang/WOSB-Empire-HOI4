-- =========================================================
-- Mod defines for the "In the 20th Century There Is
-- Nothing But War" mode. Loaded only while this mod is enabled.
--
-- Wars are declared with annex_everything and must end only in
-- full annexation at a peace conference:
--  * puppet / liberate actions have zero base factor, so no
--    puppets or liberated countries can be created;
--  * conditional surrender (separate peace by the losing side)
--    is pushed beyond the reach of the war length and warscore
--    limits, so a war cannot be ended early by a separate deal.
-- =========================================================
NDefines.NDiplomacy.BASE_PEACE_PUPPET_FACTOR = 0
NDefines.NDiplomacy.BASE_PEACE_LIBERATE_FACTOR = 0
NDefines.NDiplomacy.BASE_CONDITIONAL_PEACE_WARESCORE_RATIO = 100.0
NDefines.NDiplomacy.BASE_CONDITIONAL_PEACE_MONTHS = 99999
NDefines.NGame.END_DATE = "1955.1.1.1"
