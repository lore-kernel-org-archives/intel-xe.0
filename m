Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12094606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:57:17 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC54F890B2;
	Tue,  8 Dec 2026 14:57:16 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C809F88CFA;
 Tue,  8 Dec 2026 14:57:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_drm/xe/nvm=3A_Re-Initialize_nv?=
 =?utf-8?q?m_aux_device_across_PCIe_FLR?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Riana Tauro" <riana.tauro@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 08 Dec 2026 14:57:15 -0000
Message-ID: <179674183580.4570.11861921902893051302@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208144830.970531-2-riana.tauro@intel.com>
In-Reply-To: <20261208144830.970531-2-riana.tauro@intel.com>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
URL   : https://patchwork.freedesktop.org/series/180807/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[14:55:35] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[14:55:41] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[14:56:02] Starting KUnit Kernel (1/1)...
[14:56:02] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[14:56:02] ================= gpu_buddy (15 subtests) ==================
[14:56:02] [PASSED] gpu_test_buddy_alloc_limit
[14:56:02] [PASSED] gpu_test_buddy_alloc_optimistic
[14:56:02] [PASSED] gpu_test_buddy_alloc_pessimistic
[14:56:02] [PASSED] gpu_test_buddy_alloc_pathological
[14:56:02] [PASSED] gpu_test_buddy_alloc_contiguous
[14:56:02] [PASSED] gpu_test_buddy_alloc_clear
[14:56:02] [PASSED] gpu_test_buddy_alloc_range
[14:56:02] [PASSED] gpu_test_buddy_alloc_range_bias
[14:56:02] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[14:56:03] [PASSED] gpu_test_buddy_fragmentation_performance
[14:56:04] [PASSED] gpu_test_buddy_dirty_tracker_performance
[14:56:04] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[14:56:04] [PASSED] gpu_test_buddy_offset_aligned_allocation
[14:56:04] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[14:56:04] [PASSED] gpu_test_buddy_addr_to_block
[14:56:04] ==================== [PASSED] gpu_buddy ====================
[14:56:04] ============================================================
[14:56:04] Testing complete. Ran 15 tests: passed: 15
[14:56:04] Elapsed time: 28.480s total, 5.186s configuring, 21.226s building, 2.038s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[14:56:04] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[14:56:07] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[14:56:45] Starting KUnit Kernel (1/1)...
[14:56:45] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[14:56:45] ================ xe_ggtt_iov (10 subtests) =================
[14:56:45] [PASSED] init_shared_pf
[14:56:45] [PASSED] init_partial_overlap
[14:56:45] [PASSED] alloc_usable_pool_low
[14:56:45] [PASSED] alloc_shareable_pool_high
[14:56:45] [PASSED] alloc_partial_overlap
[14:56:45] [PASSED] alloc_partial_overlap_usable_full
[14:56:45] [PASSED] alloc_partial_overlap_shareable_full
[14:56:45] [PASSED] alloc_shareable_pool_unavailable
[14:56:45] [PASSED] alloc_shareable_pool_oversized
[14:56:45] [PASSED] alloc_shareable_aligned_addr
[14:56:45] =================== [PASSED] xe_ggtt_iov ===================
[14:56:45] =================== xe_ggtt (3 subtests) ===================
[14:56:45] [PASSED] init_native
[14:56:45] [PASSED] alloc_usable_pool_native
[14:56:45] [PASSED] alloc_usable_pool_oversized
[14:56:45] ===================== [PASSED] xe_ggtt =====================
[14:56:45] ================== guc_buf (11 subtests) ===================
[14:56:45] [PASSED] test_smallest
[14:56:45] [PASSED] test_largest
[14:56:45] [PASSED] test_granular
[14:56:45] [PASSED] test_unique
[14:56:45] [PASSED] test_overlap
[14:56:45] [PASSED] test_reusable
[14:56:45] [PASSED] test_too_big
[14:56:45] [PASSED] test_flush
[14:56:45] [PASSED] test_lookup
[14:56:45] [PASSED] test_data
[14:56:45] [PASSED] test_class
[14:56:45] ===================== [PASSED] guc_buf =====================
[14:56:45] =================== guc_dbm (7 subtests) ===================
[14:56:45] [PASSED] test_empty
[14:56:45] [PASSED] test_default
[14:56:45] ======================== test_size  ========================
[14:56:45] [PASSED] 4
[14:56:45] [PASSED] 8
[14:56:45] [PASSED] 32
[14:56:45] [PASSED] 256
[14:56:45] ==================== [PASSED] test_size ====================
[14:56:45] ======================= test_reuse  ========================
[14:56:45] [PASSED] 4
[14:56:45] [PASSED] 8
[14:56:45] [PASSED] 32
[14:56:45] [PASSED] 256
[14:56:45] =================== [PASSED] test_reuse ====================
[14:56:45] =================== test_range_overlap  ====================
[14:56:45] [PASSED] 4
[14:56:45] [PASSED] 8
[14:56:45] [PASSED] 32
[14:56:45] [PASSED] 256
[14:56:45] =============== [PASSED] test_range_overlap ================
[14:56:45] =================== test_range_compact  ====================
[14:56:45] [PASSED] 4
[14:56:45] [PASSED] 8
[14:56:45] [PASSED] 32
[14:56:45] [PASSED] 256
[14:56:45] =============== [PASSED] test_range_compact ================
[14:56:45] ==================== test_range_spare  =====================
[14:56:45] [PASSED] 4
[14:56:45] [PASSED] 8
[14:56:45] [PASSED] 32
[14:56:45] [PASSED] 256
[14:56:45] ================ [PASSED] test_range_spare =================
[14:56:45] ===================== [PASSED] guc_dbm =====================
[14:56:45] ================== guc_idm (22 subtests) ===================
[14:56:45] [PASSED] bad_init
[14:56:45] [PASSED] no_init
[14:56:45] [PASSED] init_fini
[14:56:45] [PASSED] check_init_small
[14:56:45] [PASSED] check_init_shared
[14:56:45] [PASSED] check_used
[14:56:45] [PASSED] check_quota
[14:56:45] [PASSED] check_all
[14:56:45] [PASSED] check_limits
[14:56:45] [PASSED] check_overlap
[14:56:45] [PASSED] check_overlap_alloc
[14:56:45] [PASSED] check_overlap_release
[14:56:45] [PASSED] check_overlap_partial_init
[14:56:45] [PASSED] check_overlap_partial_shared_range_blocking
[14:56:45] [PASSED] check_used_usable
[14:56:45] [PASSED] check_used_shareable
[14:56:45] [PASSED] check_used_mixed
[14:56:45] [PASSED] check_release_usable_range
[14:56:45] [PASSED] check_release_shareable_range
[14:56:45] [PASSED] check_split_boundaries
[14:56:45] [PASSED] check_shareable_spare
[14:56:45] [PASSED] check_shareable_spare_fragmented_tail
[14:56:45] ===================== [PASSED] guc_idm =====================
[14:56:45] ============== guc_klv_helpers (13 subtests) ===============
[14:56:45] [PASSED] test_count
[14:56:45] [PASSED] test_encode_u32
[14:56:45] [PASSED] test_encode_u64
[14:56:45] [PASSED] test_encode_string
[14:56:45] [PASSED] test_encode_object_raw
[14:56:45] [PASSED] test_encode_object_klv
[14:56:45] [PASSED] test_encode_object_nested
[14:56:45] [PASSED] test_encode_object_basic
[14:56:45] ===================== test_decode_u16  =====================
[14:56:45] [PASSED] empty
[14:56:45] [PASSED] valid
[14:56:45] [PASSED] max
[14:56:45] [PASSED] big
[14:56:45] [PASSED] long
[14:56:45] ================= [PASSED] test_decode_u16 =================
[14:56:45] ===================== test_decode_u32  =====================
[14:56:45] [PASSED] empty
[14:56:45] [PASSED] valid
[14:56:45] [PASSED] max
[14:56:45] [PASSED] long
[14:56:45] ================= [PASSED] test_decode_u32 =================
[14:56:45] ===================== test_decode_u64  =====================
[14:56:45] [PASSED] empty
[14:56:45] [PASSED] short
[14:56:45] [PASSED] valid
[14:56:45] [PASSED] max
[14:56:45] [PASSED] long
[14:56:45] ================= [PASSED] test_decode_u64 =================
[14:56:45] ===================== test_decode_str  =====================
[14:56:45] [PASSED] empty
[14:56:45] [PASSED] one
[14:56:45] [PASSED] one_trash
[14:56:45] [PASSED] two
[14:56:45] [PASSED] two_trash
[14:56:45] [PASSED] three
[14:56:45] [PASSED] dword
[14:56:45] [PASSED] four
[14:56:45] [PASSED] five
[14:56:45] [PASSED] six
[14:56:45] [PASSED] seven
[14:56:45] [PASSED] qword
[14:56:45] ================= [PASSED] test_decode_str =================
[14:56:45] [PASSED] test_print
[14:56:45] ================= [PASSED] guc_klv_helpers =================
[14:56:45] =================== xe_log (6 subtests) ====================
[14:56:45] [PASSED] demo_cper
[14:56:45] [PASSED] demo_dmesg
[14:56:45] [PASSED] test_cper_null_xe
[14:56:45] ======================= test_dmesg  ========================
[14:56:45] [PASSED] test_fatal
[14:56:45] [PASSED] test_fatal_tile
[14:56:45] [PASSED] test_fatal_gt
[14:56:45] [PASSED] test_fatal_comp
[14:56:45] [PASSED] test_fatal_comp_tile
[14:56:45] [PASSED] test_fatal_comp_gt
[14:56:45] [PASSED] test_fatal_all
[14:56:45] [PASSED] test_recoverable
[14:56:45] [PASSED] test_recoverable_tile
[14:56:45] [PASSED] test_recoverable_gt
[14:56:45] [PASSED] test_recoverable_comp
[14:56:45] [PASSED] test_recoverable_comp_tile
[14:56:46] [PASSED] test_recoverable_comp_gt
[14:56:46] [PASSED] test_recoverable_all
[14:56:46] [PASSED] test_info
[14:56:46] [PASSED] test_info_tile
[14:56:46] [PASSED] test_info_gt
[14:56:46] [PASSED] test_info_err
[14:56:46] [PASSED] test_info_comp
[14:56:46] [PASSED] test_info_comp_tile
[14:56:46] [PASSED] test_info_comp_gt
[14:56:46] [PASSED] test_info_all
[14:56:46] [PASSED] test_hw_fatal
[14:56:46] [PASSED] test_hw_recoverable
[14:56:46] [PASSED] test_hw_corrected
[14:56:46] [PASSED] test_hw_informational
[14:56:46] =================== [PASSED] test_dmesg ====================
[14:56:46] ====================== test_sw_cper  =======================
[14:56:46] [PASSED] sw-fatal-errno
[14:56:46] [PASSED] sw-recoverable-errno
[14:56:46] [PASSED] sw-corrected
[14:56:46] [PASSED] sw-informational
[14:56:46] [PASSED] sw-with-error-class
[14:56:46] ================== [PASSED] test_sw_cper ===================
[14:56:46] ====================== test_invalid  =======================
[14:56:46] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[14:56:46] ================== [SKIPPED] test_invalid ==================
[14:56:46] ===================== [PASSED] xe_log ======================
[14:56:46] ================== no_relay (3 subtests) ===================
[14:56:46] [PASSED] xe_drops_guc2pf_if_not_ready
[14:56:46] [PASSED] xe_drops_guc2vf_if_not_ready
[14:56:46] [PASSED] xe_rejects_send_if_not_ready
[14:56:46] ==================== [PASSED] no_relay =====================
[14:56:46] ================== pf_relay (14 subtests) ==================
[14:56:46] [PASSED] pf_rejects_guc2pf_too_short
[14:56:46] [PASSED] pf_rejects_guc2pf_too_long
[14:56:46] [PASSED] pf_rejects_guc2pf_no_payload
[14:56:46] [PASSED] pf_fails_no_payload
[14:56:46] [PASSED] pf_fails_bad_origin
[14:56:46] [PASSED] pf_fails_bad_type
[14:56:46] [PASSED] pf_txn_reports_error
[14:56:46] [PASSED] pf_txn_sends_pf2guc
[14:56:46] [PASSED] pf_sends_pf2guc
[14:56:46] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[14:56:46] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[14:56:46] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[14:56:46] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[14:56:46] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[14:56:46] ==================== [PASSED] pf_relay =====================
[14:56:46] ================== vf_relay (3 subtests) ===================
[14:56:46] [PASSED] vf_rejects_guc2vf_too_short
[14:56:46] [PASSED] vf_rejects_guc2vf_too_long
[14:56:46] [PASSED] vf_rejects_guc2vf_no_payload
[14:56:46] ==================== [PASSED] vf_relay =====================
[14:56:46] ================ pf_gt_config (9 subtests) =================
[14:56:46] [PASSED] fair_contexts_1vf
[14:56:46] [PASSED] fair_doorbells_1vf
[14:56:46] [PASSED] fair_ggtt_1vf
[14:56:46] ====================== fair_vram_1vf  ======================
[14:56:46] [PASSED] 3.50 GiB
[14:56:46] [PASSED] 11.5 GiB
[14:56:46] [PASSED] 15.5 GiB
[14:56:46] [PASSED] 31.5 GiB
[14:56:46] [PASSED] 63.5 GiB
[14:56:46] [PASSED] 1.91 GiB
[14:56:46] ================== [PASSED] fair_vram_1vf ==================
[14:56:46] ================ fair_vram_1vf_admin_only  =================
[14:56:46] [PASSED] 3.50 GiB
[14:56:46] [PASSED] 11.5 GiB
[14:56:46] [PASSED] 15.5 GiB
[14:56:46] [PASSED] 31.5 GiB
[14:56:46] [PASSED] 63.5 GiB
[14:56:46] [PASSED] 1.91 GiB
[14:56:46] ============ [PASSED] fair_vram_1vf_admin_only =============
[14:56:46] ====================== fair_contexts  ======================
[14:56:46] [PASSED] 1 VF
[14:56:46] [PASSED] 2 VFs
[14:56:46] [PASSED] 3 VFs
[14:56:46] [PASSED] 4 VFs
[14:56:46] [PASSED] 5 VFs
[14:56:46] [PASSED] 6 VFs
[14:56:46] [PASSED] 7 VFs
[14:56:46] [PASSED] 8 VFs
[14:56:46] [PASSED] 9 VFs
[14:56:46] [PASSED] 10 VFs
[14:56:46] [PASSED] 11 VFs
[14:56:46] [PASSED] 12 VFs
[14:56:46] [PASSED] 13 VFs
[14:56:46] [PASSED] 14 VFs
[14:56:46] [PASSED] 15 VFs
[14:56:46] [PASSED] 16 VFs
[14:56:46] [PASSED] 17 VFs
[14:56:46] [PASSED] 18 VFs
[14:56:46] [PASSED] 19 VFs
[14:56:46] [PASSED] 20 VFs
[14:56:46] [PASSED] 21 VFs
[14:56:46] [PASSED] 22 VFs
[14:56:46] [PASSED] 23 VFs
[14:56:46] [PASSED] 24 VFs
[14:56:46] [PASSED] 25 VFs
[14:56:46] [PASSED] 26 VFs
[14:56:46] [PASSED] 27 VFs
[14:56:46] [PASSED] 28 VFs
[14:56:46] [PASSED] 29 VFs
[14:56:46] [PASSED] 30 VFs
[14:56:46] [PASSED] 31 VFs
[14:56:46] [PASSED] 32 VFs
[14:56:46] [PASSED] 33 VFs
[14:56:46] [PASSED] 34 VFs
[14:56:46] [PASSED] 35 VFs
[14:56:46] [PASSED] 36 VFs
[14:56:46] [PASSED] 37 VFs
[14:56:46] [PASSED] 38 VFs
[14:56:46] [PASSED] 39 VFs
[14:56:46] [PASSED] 40 VFs
[14:56:46] [PASSED] 41 VFs
[14:56:46] [PASSED] 42 VFs
[14:56:46] [PASSED] 43 VFs
[14:56:46] [PASSED] 44 VFs
[14:56:46] [PASSED] 45 VFs
[14:56:46] [PASSED] 46 VFs
[14:56:46] [PASSED] 47 VFs
[14:56:46] [PASSED] 48 VFs
[14:56:46] [PASSED] 49 VFs
[14:56:46] [PASSED] 50 VFs
[14:56:46] [PASSED] 51 VFs
[14:56:46] [PASSED] 52 VFs
[14:56:46] [PASSED] 53 VFs
[14:56:46] [PASSED] 54 VFs
[14:56:46] [PASSED] 55 VFs
[14:56:46] [PASSED] 56 VFs
[14:56:46] [PASSED] 57 VFs
[14:56:46] [PASSED] 58 VFs
[14:56:46] [PASSED] 59 VFs
[14:56:46] [PASSED] 60 VFs
[14:56:46] [PASSED] 61 VFs
[14:56:46] [PASSED] 62 VFs
[14:56:46] [PASSED] 63 VFs
[14:56:46] ================== [PASSED] fair_contexts ==================
[14:56:46] ===================== fair_doorbells  ======================
[14:56:46] [PASSED] 1 VF
[14:56:46] [PASSED] 2 VFs
[14:56:46] [PASSED] 3 VFs
[14:56:46] [PASSED] 4 VFs
[14:56:46] [PASSED] 5 VFs
[14:56:46] [PASSED] 6 VFs
[14:56:46] [PASSED] 7 VFs
[14:56:46] [PASSED] 8 VFs
[14:56:46] [PASSED] 9 VFs
[14:56:46] [PASSED] 10 VFs
[14:56:46] [PASSED] 11 VFs
[14:56:46] [PASSED] 12 VFs
[14:56:46] [PASSED] 13 VFs
[14:56:46] [PASSED] 14 VFs
[14:56:46] [PASSED] 15 VFs
[14:56:46] [PASSED] 16 VFs
[14:56:46] [PASSED] 17 VFs
[14:56:46] [PASSED] 18 VFs
[14:56:46] [PASSED] 19 VFs
[14:56:46] [PASSED] 20 VFs
[14:56:46] [PASSED] 21 VFs
[14:56:46] [PASSED] 22 VFs
[14:56:46] [PASSED] 23 VFs
[14:56:46] [PASSED] 24 VFs
[14:56:46] [PASSED] 25 VFs
[14:56:46] [PASSED] 26 VFs
[14:56:46] [PASSED] 27 VFs
[14:56:46] [PASSED] 28 VFs
[14:56:46] [PASSED] 29 VFs
[14:56:46] [PASSED] 30 VFs
[14:56:46] [PASSED] 31 VFs
[14:56:46] [PASSED] 32 VFs
[14:56:46] [PASSED] 33 VFs
[14:56:46] [PASSED] 34 VFs
[14:56:46] [PASSED] 35 VFs
[14:56:46] [PASSED] 36 VFs
[14:56:46] [PASSED] 37 VFs
[14:56:46] [PASSED] 38 VFs
[14:56:46] [PASSED] 39 VFs
[14:56:46] [PASSED] 40 VFs
[14:56:46] [PASSED] 41 VFs
[14:56:46] [PASSED] 42 VFs
[14:56:46] [PASSED] 43 VFs
[14:56:46] [PASSED] 44 VFs
[14:56:46] [PASSED] 45 VFs
[14:56:46] [PASSED] 46 VFs
[14:56:46] [PASSED] 47 VFs
[14:56:46] [PASSED] 48 VFs
[14:56:46] [PASSED] 49 VFs
[14:56:46] [PASSED] 50 VFs
[14:56:46] [PASSED] 51 VFs
[14:56:46] [PASSED] 52 VFs
[14:56:46] [PASSED] 53 VFs
[14:56:46] [PASSED] 54 VFs
[14:56:46] [PASSED] 55 VFs
[14:56:46] [PASSED] 56 VFs
[14:56:46] [PASSED] 57 VFs
[14:56:46] [PASSED] 58 VFs
[14:56:46] [PASSED] 59 VFs
[14:56:46] [PASSED] 60 VFs
[14:56:46] [PASSED] 61 VFs
[14:56:46] [PASSED] 62 VFs
[14:56:46] [PASSED] 63 VFs
[14:56:46] ================= [PASSED] fair_doorbells ==================
[14:56:46] ======================== fair_ggtt  ========================
[14:56:46] [PASSED] 1 VF
[14:56:46] [PASSED] 2 VFs
[14:56:46] [PASSED] 3 VFs
[14:56:46] [PASSED] 4 VFs
[14:56:46] [PASSED] 5 VFs
[14:56:46] [PASSED] 6 VFs
[14:56:46] [PASSED] 7 VFs
[14:56:46] [PASSED] 8 VFs
[14:56:46] [PASSED] 9 VFs
[14:56:46] [PASSED] 10 VFs
[14:56:46] [PASSED] 11 VFs
[14:56:46] [PASSED] 12 VFs
[14:56:46] [PASSED] 13 VFs
[14:56:46] [PASSED] 14 VFs
[14:56:46] [PASSED] 15 VFs
[14:56:46] [PASSED] 16 VFs
[14:56:46] [PASSED] 17 VFs
[14:56:46] [PASSED] 18 VFs
[14:56:46] [PASSED] 19 VFs
[14:56:46] [PASSED] 20 VFs
[14:56:46] [PASSED] 21 VFs
[14:56:46] [PASSED] 22 VFs
[14:56:46] [PASSED] 23 VFs
[14:56:46] [PASSED] 24 VFs
[14:56:46] [PASSED] 25 VFs
[14:56:46] [PASSED] 26 VFs
[14:56:46] [PASSED] 27 VFs
[14:56:46] [PASSED] 28 VFs
[14:56:46] [PASSED] 29 VFs
[14:56:46] [PASSED] 30 VFs
[14:56:46] [PASSED] 31 VFs
[14:56:46] [PASSED] 32 VFs
[14:56:46] [PASSED] 33 VFs
[14:56:46] [PASSED] 34 VFs
[14:56:46] [PASSED] 35 VFs
[14:56:46] [PASSED] 36 VFs
[14:56:46] [PASSED] 37 VFs
[14:56:46] [PASSED] 38 VFs
[14:56:46] [PASSED] 39 VFs
[14:56:46] [PASSED] 40 VFs
[14:56:46] [PASSED] 41 VFs
[14:56:46] [PASSED] 42 VFs
[14:56:46] [PASSED] 43 VFs
[14:56:46] [PASSED] 44 VFs
[14:56:46] [PASSED] 45 VFs
[14:56:46] [PASSED] 46 VFs
[14:56:46] [PASSED] 47 VFs
[14:56:46] [PASSED] 48 VFs
[14:56:46] [PASSED] 49 VFs
[14:56:46] [PASSED] 50 VFs
[14:56:46] [PASSED] 51 VFs
[14:56:46] [PASSED] 52 VFs
[14:56:46] [PASSED] 53 VFs
[14:56:46] [PASSED] 54 VFs
[14:56:46] [PASSED] 55 VFs
[14:56:46] [PASSED] 56 VFs
[14:56:46] [PASSED] 57 VFs
[14:56:46] [PASSED] 58 VFs
[14:56:46] [PASSED] 59 VFs
[14:56:46] [PASSED] 60 VFs
[14:56:46] [PASSED] 61 VFs
[14:56:46] [PASSED] 62 VFs
[14:56:46] [PASSED] 63 VFs
[14:56:46] ==================== [PASSED] fair_ggtt ====================
[14:56:46] ======================== fair_vram  ========================
[14:56:46] [PASSED] 1 VF
[14:56:46] [PASSED] 2 VFs
[14:56:46] [PASSED] 3 VFs
[14:56:46] [PASSED] 4 VFs
[14:56:46] [PASSED] 5 VFs
[14:56:46] [PASSED] 6 VFs
[14:56:46] [PASSED] 7 VFs
[14:56:46] [PASSED] 8 VFs
[14:56:46] [PASSED] 9 VFs
[14:56:46] [PASSED] 10 VFs
[14:56:46] [PASSED] 11 VFs
[14:56:46] [PASSED] 12 VFs
[14:56:46] [PASSED] 13 VFs
[14:56:46] [PASSED] 14 VFs
[14:56:46] [PASSED] 15 VFs
[14:56:46] [PASSED] 16 VFs
[14:56:46] [PASSED] 17 VFs
[14:56:46] [PASSED] 18 VFs
[14:56:46] [PASSED] 19 VFs
[14:56:46] [PASSED] 20 VFs
[14:56:46] [PASSED] 21 VFs
[14:56:46] [PASSED] 22 VFs
[14:56:46] [PASSED] 23 VFs
[14:56:46] [PASSED] 24 VFs
[14:56:46] [PASSED] 25 VFs
[14:56:46] [PASSED] 26 VFs
[14:56:46] [PASSED] 27 VFs
[14:56:46] [PASSED] 28 VFs
[14:56:46] [PASSED] 29 VFs
[14:56:46] [PASSED] 30 VFs
[14:56:46] [PASSED] 31 VFs
[14:56:46] [PASSED] 32 VFs
[14:56:46] [PASSED] 33 VFs
[14:56:46] [PASSED] 34 VFs
[14:56:46] [PASSED] 35 VFs
[14:56:46] [PASSED] 36 VFs
[14:56:46] [PASSED] 37 VFs
[14:56:46] [PASSED] 38 VFs
[14:56:46] [PASSED] 39 VFs
[14:56:46] [PASSED] 40 VFs
[14:56:46] [PASSED] 41 VFs
[14:56:46] [PASSED] 42 VFs
[14:56:46] [PASSED] 43 VFs
[14:56:46] [PASSED] 44 VFs
[14:56:46] [PASSED] 45 VFs
[14:56:46] [PASSED] 46 VFs
[14:56:46] [PASSED] 47 VFs
[14:56:46] [PASSED] 48 VFs
[14:56:46] [PASSED] 49 VFs
[14:56:46] [PASSED] 50 VFs
[14:56:46] [PASSED] 51 VFs
[14:56:46] [PASSED] 52 VFs
[14:56:46] [PASSED] 53 VFs
[14:56:46] [PASSED] 54 VFs
[14:56:46] [PASSED] 55 VFs
[14:56:46] [PASSED] 56 VFs
[14:56:46] [PASSED] 57 VFs
[14:56:46] [PASSED] 58 VFs
[14:56:46] [PASSED] 59 VFs
[14:56:46] [PASSED] 60 VFs
[14:56:46] [PASSED] 61 VFs
[14:56:46] [PASSED] 62 VFs
[14:56:46] [PASSED] 63 VFs
[14:56:46] ==================== [PASSED] fair_vram ====================
[14:56:46] ================== [PASSED] pf_gt_config ===================
[14:56:46] ===================== lmtt (1 subtest) =====================
[14:56:46] ======================== test_ops  =========================
[14:56:46] [PASSED] 2-level
[14:56:46] [PASSED] multi-level
[14:56:46] ==================== [PASSED] test_ops =====================
[14:56:46] ====================== [PASSED] lmtt =======================
[14:56:46] ================= sriov_packet (1 subtest) =================
[14:56:46] [PASSED] test_descriptor_init
[14:56:46] ================== [PASSED] sriov_packet ===================
[14:56:46] ================= pf_service (11 subtests) =================
[14:56:46] [PASSED] pf_negotiate_any
[14:56:46] [PASSED] pf_negotiate_base_match
[14:56:46] [PASSED] pf_negotiate_base_newer
[14:56:46] [PASSED] pf_negotiate_base_next
[14:56:46] [SKIPPED] pf_negotiate_base_older (no older minor)
[14:56:46] [PASSED] pf_negotiate_base_prev
[14:56:46] [PASSED] pf_negotiate_latest_match
[14:56:46] [PASSED] pf_negotiate_latest_newer
[14:56:46] [PASSED] pf_negotiate_latest_next
[14:56:46] [SKIPPED] pf_negotiate_latest_older (no older minor)
[14:56:46] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[14:56:46] =================== [PASSED] pf_service ====================
[14:56:46] ================= xe_guc_g2g (2 subtests) ==================
[14:56:46] ============== xe_live_guc_g2g_kunit_default  ==============
[14:56:46] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[14:56:46] ============== xe_live_guc_g2g_kunit_allmem  ===============
[14:56:46] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[14:56:46] =================== [SKIPPED] xe_guc_g2g ===================
[14:56:46] =================== xe_mocs (2 subtests) ===================
[14:56:46] ================ xe_live_mocs_kernel_kunit  ================
[14:56:46] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[14:56:46] ================ xe_live_mocs_reset_kunit  =================
[14:56:46] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[14:56:46] ==================== [SKIPPED] xe_mocs =====================
[14:56:46] ================= xe_migrate (3 subtests) ==================
[14:56:46] ================= xe_migrate_sanity_kunit  =================
[14:56:46] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[14:56:46] ================== xe_validate_ccs_kunit  ==================
[14:56:46] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[14:56:46] ============= xe_migrate_access_memory_kunit  ==============
[14:56:46] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[14:56:46] =================== [SKIPPED] xe_migrate ===================
[14:56:46] ================== xe_dma_buf (1 subtest) ==================
[14:56:46] ==================== xe_dma_buf_kunit  =====================
[14:56:46] ================ [SKIPPED] xe_dma_buf_kunit ================
[14:56:46] =================== [SKIPPED] xe_dma_buf ===================
[14:56:46] ================= xe_bo_shrink (1 subtest) =================
[14:56:46] =================== xe_bo_shrink_kunit  ====================
[14:56:46] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[14:56:46] ================== [SKIPPED] xe_bo_shrink ==================
[14:56:46] ==================== xe_bo (2 subtests) ====================
[14:56:46] ================== xe_ccs_migrate_kunit  ===================
[14:56:46] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[14:56:46] ==================== xe_bo_evict_kunit  ====================
[14:56:46] =============== [SKIPPED] xe_bo_evict_kunit ================
[14:56:46] ===================== [SKIPPED] xe_bo ======================
[14:56:46] =================== xe_any (9 subtests) ====================
[14:56:46] [PASSED] test_to_xe
[14:56:46] [PASSED] test_to_dev
[14:56:46] [PASSED] test_to_pdev
[14:56:46] [PASSED] test_to_drm
[14:56:46] [PASSED] test_if_pdev
[14:56:46] [PASSED] test_if_xe
[14:56:46] [PASSED] test_if_tile
[14:56:46] [PASSED] test_if_gt
[14:56:46] [PASSED] test_to_id
[14:56:46] ===================== [PASSED] xe_any ======================
[14:56:46] ==================== args (13 subtests) ====================
[14:56:46] [PASSED] count_args_test
[14:56:46] [PASSED] call_args_example
[14:56:46] [PASSED] call_args_test
[14:56:46] [PASSED] drop_first_arg_example
[14:56:46] [PASSED] drop_first_arg_test
[14:56:46] [PASSED] first_arg_example
[14:56:46] [PASSED] first_arg_test
[14:56:46] [PASSED] last_arg_example
[14:56:46] [PASSED] last_arg_test
[14:56:46] [PASSED] pick_arg_example
[14:56:46] [PASSED] if_args_example
[14:56:46] [PASSED] if_args_test
[14:56:46] [PASSED] sep_comma_example
[14:56:46] ====================== [PASSED] args =======================
[14:56:46] =================== xe_pci (3 subtests) ====================
[14:56:46] ==================== check_graphics_ip  ====================
[14:56:46] [PASSED] 12.00 Xe_LP
[14:56:46] [PASSED] 12.10 Xe_LP+
[14:56:46] [PASSED] 12.55 Xe_HPG
[14:56:46] [PASSED] 12.60 Xe_HPC
[14:56:46] [PASSED] 12.70 Xe_LPG
[14:56:46] [PASSED] 12.71 Xe_LPG
[14:56:46] [PASSED] 12.74 Xe_LPG+
[14:56:46] [PASSED] 20.01 Xe2_HPG
[14:56:46] [PASSED] 20.02 Xe2_HPG
[14:56:46] [PASSED] 20.04 Xe2_LPG
[14:56:46] [PASSED] 30.00 Xe3_LPG
[14:56:46] [PASSED] 30.01 Xe3_LPG
[14:56:46] [PASSED] 30.03 Xe3_LPG
[14:56:46] [PASSED] 30.04 Xe3_LPG
[14:56:46] [PASSED] 30.05 Xe3_LPG
[14:56:46] [PASSED] 35.10 Xe3p_LPG
[14:56:46] [PASSED] 35.11 Xe3p_XPC
[14:56:46] ================ [PASSED] check_graphics_ip ================
[14:56:46] ===================== check_media_ip  ======================
[14:56:46] [PASSED] 12.00 Xe_M
[14:56:46] [PASSED] 12.55 Xe_HPM
[14:56:46] [PASSED] 13.00 Xe_LPM+
[14:56:46] [PASSED] 13.01 Xe2_HPM
[14:56:46] [PASSED] 20.00 Xe2_LPM
[14:56:46] [PASSED] 30.00 Xe3_LPM
[14:56:46] [PASSED] 30.02 Xe3_LPM
[14:56:46] [PASSED] 35.00 Xe3p_LPM
[14:56:46] [PASSED] 35.03 Xe3p_HPM
[14:56:46] ================= [PASSED] check_media_ip ==================
[14:56:46] =================== check_platform_desc  ===================
[14:56:46] [PASSED] 0x9A60 (TIGERLAKE)
[14:56:46] [PASSED] 0x9A68 (TIGERLAKE)
[14:56:46] [PASSED] 0x9A70 (TIGERLAKE)
[14:56:46] [PASSED] 0x9A40 (TIGERLAKE)
[14:56:46] [PASSED] 0x9A49 (TIGERLAKE)
[14:56:46] [PASSED] 0x9A59 (TIGERLAKE)
[14:56:46] [PASSED] 0x9A78 (TIGERLAKE)
[14:56:46] [PASSED] 0x9AC0 (TIGERLAKE)
[14:56:46] [PASSED] 0x9AC9 (TIGERLAKE)
[14:56:46] [PASSED] 0x9AD9 (TIGERLAKE)
[14:56:46] [PASSED] 0x9AF8 (TIGERLAKE)
[14:56:46] [PASSED] 0x4C80 (ROCKETLAKE)
[14:56:46] [PASSED] 0x4C8A (ROCKETLAKE)
[14:56:46] [PASSED] 0x4C8B (ROCKETLAKE)
[14:56:46] [PASSED] 0x4C8C (ROCKETLAKE)
[14:56:46] [PASSED] 0x4C90 (ROCKETLAKE)
[14:56:46] [PASSED] 0x4C9A (ROCKETLAKE)
[14:56:46] [PASSED] 0x4680 (ALDERLAKE_S)
[14:56:46] [PASSED] 0x4682 (ALDERLAKE_S)
[14:56:46] [PASSED] 0x4688 (ALDERLAKE_S)
[14:56:46] [PASSED] 0x468A (ALDERLAKE_S)
[14:56:46] [PASSED] 0x468B (ALDERLAKE_S)
[14:56:46] [PASSED] 0x4690 (ALDERLAKE_S)
[14:56:46] [PASSED] 0x4692 (ALDERLAKE_S)
[14:56:46] [PASSED] 0x4693 (ALDERLAKE_S)
[14:56:46] [PASSED] 0x46A0 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46A1 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46A2 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46A3 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46A6 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46A8 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46AA (ALDERLAKE_P)
[14:56:46] [PASSED] 0x462A (ALDERLAKE_P)
[14:56:46] [PASSED] 0x4626 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x4628 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46B0 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46B1 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46B2 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46B3 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46C0 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46C1 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46C2 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46C3 (ALDERLAKE_P)
[14:56:46] [PASSED] 0x46D0 (ALDERLAKE_N)
[14:56:46] [PASSED] 0x46D1 (ALDERLAKE_N)
[14:56:46] [PASSED] 0x46D2 (ALDERLAKE_N)
[14:56:46] [PASSED] 0x46D3 (ALDERLAKE_N)
[14:56:46] [PASSED] 0x46D4 (ALDERLAKE_N)
[14:56:46] [PASSED] 0xA721 (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7A1 (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7A9 (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7AC (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7AD (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA720 (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7A0 (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7A8 (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7AA (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA7AB (ALDERLAKE_P)
[14:56:46] [PASSED] 0xA780 (ALDERLAKE_S)
[14:56:46] [PASSED] 0xA781 (ALDERLAKE_S)
[14:56:46] [PASSED] 0xA782 (ALDERLAKE_S)
[14:56:46] [PASSED] 0xA783 (ALDERLAKE_S)
[14:56:46] [PASSED] 0xA788 (ALDERLAKE_S)
[14:56:46] [PASSED] 0xA789 (ALDERLAKE_S)
[14:56:46] [PASSED] 0xA78A (ALDERLAKE_S)
[14:56:46] [PASSED] 0xA78B (ALDERLAKE_S)
[14:56:46] [PASSED] 0x4905 (DG1)
[14:56:46] [PASSED] 0x4906 (DG1)
[14:56:46] [PASSED] 0x4907 (DG1)
[14:56:46] [PASSED] 0x4908 (DG1)
[14:56:46] [PASSED] 0x4909 (DG1)
[14:56:46] [PASSED] 0x56C0 (DG2)
[14:56:46] [PASSED] 0x56C2 (DG2)
[14:56:46] [PASSED] 0x56C1 (DG2)
[14:56:46] [PASSED] 0x7D51 (METEORLAKE)
[14:56:46] [PASSED] 0x7DD1 (METEORLAKE)
[14:56:46] [PASSED] 0x7D41 (METEORLAKE)
[14:56:46] [PASSED] 0x7D67 (METEORLAKE)
[14:56:46] [PASSED] 0xB640 (METEORLAKE)
[14:56:46] [PASSED] 0x56A0 (DG2)
[14:56:46] [PASSED] 0x56A1 (DG2)
[14:56:46] [PASSED] 0x56A2 (DG2)
[14:56:46] [PASSED] 0x56BE (DG2)
[14:56:46] [PASSED] 0x56BF (DG2)
[14:56:46] [PASSED] 0x5690 (DG2)
[14:56:46] [PASSED] 0x5691 (DG2)
[14:56:46] [PASSED] 0x5692 (DG2)
[14:56:46] [PASSED] 0x56A5 (DG2)
[14:56:46] [PASSED] 0x56A6 (DG2)
[14:56:46] [PASSED] 0x56B0 (DG2)
[14:56:46] [PASSED] 0x56B1 (DG2)
[14:56:46] [PASSED] 0x56BA (DG2)
[14:56:46] [PASSED] 0x56BB (DG2)
[14:56:46] [PASSED] 0x56BC (DG2)
[14:56:46] [PASSED] 0x56BD (DG2)
[14:56:46] [PASSED] 0x5693 (DG2)
[14:56:46] [PASSED] 0x5694 (DG2)
[14:56:46] [PASSED] 0x5695 (DG2)
[14:56:46] [PASSED] 0x56A3 (DG2)
[14:56:46] [PASSED] 0x56A4 (DG2)
[14:56:46] [PASSED] 0x56B2 (DG2)
[14:56:46] [PASSED] 0x56B3 (DG2)
[14:56:46] [PASSED] 0x5696 (DG2)
[14:56:46] [PASSED] 0x5697 (DG2)
[14:56:46] [PASSED] 0xB69 (PVC)
[14:56:46] [PASSED] 0xB6E (PVC)
[14:56:46] [PASSED] 0xBD4 (PVC)
[14:56:46] [PASSED] 0xBD5 (PVC)
[14:56:46] [PASSED] 0xBD6 (PVC)
[14:56:46] [PASSED] 0xBD7 (PVC)
[14:56:46] [PASSED] 0xBD8 (PVC)
[14:56:46] [PASSED] 0xBD9 (PVC)
[14:56:46] [PASSED] 0xBDA (PVC)
[14:56:46] [PASSED] 0xBDB (PVC)
[14:56:46] [PASSED] 0xBE0 (PVC)
[14:56:46] [PASSED] 0xBE1 (PVC)
[14:56:46] [PASSED] 0xBE5 (PVC)
[14:56:46] [PASSED] 0x7D40 (METEORLAKE)
[14:56:46] [PASSED] 0x7D45 (METEORLAKE)
[14:56:46] [PASSED] 0x7D55 (METEORLAKE)
[14:56:46] [PASSED] 0x7D60 (METEORLAKE)
[14:56:46] [PASSED] 0x7DD5 (METEORLAKE)
[14:56:46] [PASSED] 0x6420 (LUNARLAKE)
[14:56:46] [PASSED] 0x64A0 (LUNARLAKE)
[14:56:46] [PASSED] 0x64B0 (LUNARLAKE)
[14:56:46] [PASSED] 0xE202 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE209 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE20B (BATTLEMAGE)
[14:56:46] [PASSED] 0xE20C (BATTLEMAGE)
[14:56:46] [PASSED] 0xE20D (BATTLEMAGE)
[14:56:46] [PASSED] 0xE210 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE211 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE212 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE216 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE220 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE221 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE222 (BATTLEMAGE)
[14:56:46] [PASSED] 0xE223 (BATTLEMAGE)
[14:56:46] [PASSED] 0xB080 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB081 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB082 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB083 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB084 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB085 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB086 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB087 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB08F (PANTHERLAKE)
[14:56:46] [PASSED] 0xB090 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB0A0 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB0A1 (PANTHERLAKE)
[14:56:46] [PASSED] 0xB0B0 (PANTHERLAKE)
[14:56:46] [PASSED] 0xFD80 (PANTHERLAKE)
[14:56:46] [PASSED] 0xFD81 (PANTHERLAKE)
[14:56:46] [PASSED] 0xD740 (NOVALAKE_S)
[14:56:46] [PASSED] 0xD741 (NOVALAKE_S)
[14:56:46] [PASSED] 0xD742 (NOVALAKE_S)
[14:56:46] [PASSED] 0xD743 (NOVALAKE_S)
[14:56:46] [PASSED] 0xD745 (NOVALAKE_S)
[14:56:46] [PASSED] 0xD74A (NOVALAKE_S)
[14:56:46] [PASSED] 0xD74B (NOVALAKE_S)
[14:56:46] [PASSED] 0x674C (CRESCENTISLAND)
[14:56:46] [PASSED] 0x674D (CRESCENTISLAND)
[14:56:46] [PASSED] 0x674E (CRESCENTISLAND)
[14:56:46] [PASSED] 0x674F (CRESCENTISLAND)
[14:56:46] [PASSED] 0x6750 (CRESCENTISLAND)
[14:56:46] [PASSED] 0x6751 (CRESCENTISLAND)
[14:56:46] [PASSED] 0x6752 (CRESCENTISLAND)
[14:56:46] [PASSED] 0x6753 (CRESCENTISLAND)
[14:56:46] [PASSED] 0x6754 (CRESCENTISLAND)
[14:56:46] [PASSED] 0x6755 (CRESCENTISLAND)
[14:56:46] [PASSED] 0x6756 (CRESCENTISLAND)
[14:56:46] [PASSED] 0xD74F (NOVALAKE_P)
[14:56:46] [PASSED] 0xD750 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD751 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD752 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD753 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD754 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD755 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD756 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD757 (NOVALAKE_P)
[14:56:46] [PASSED] 0xD75F (NOVALAKE_P)
[14:56:46] =============== [PASSED] check_platform_desc ===============
[14:56:46] ===================== [PASSED] xe_pci ======================
[14:56:46] ============= xe_rtp_tables_test (5 subtests) ==============
[14:56:46] ================== xe_rtp_table_gt_test  ===================
[14:56:46] [PASSED] gt_was/14011060649
[14:56:46] [PASSED] gt_was/14011059788
[14:56:46] [PASSED] gt_was/14015795083
[14:56:46] [PASSED] gt_was/16021867713
[14:56:46] [PASSED] gt_was/14019449301
[14:56:46] [PASSED] gt_was/16028005424
[14:56:46] [PASSED] gt_was/14026578760
[14:56:46] [PASSED] gt_was/1409420604
[14:56:46] [PASSED] gt_was/1408615072
[14:56:46] [PASSED] gt_was/22010523718
[14:56:46] [PASSED] gt_was/14011006942
[14:56:46] [PASSED] gt_was/14014830051
[14:56:46] [PASSED] gt_was/18018781329
[14:56:46] [PASSED] gt_was/1509235366
[14:56:46] [PASSED] gt_was/18018781329
[14:56:46] [PASSED] gt_was/16016694945
[14:56:46] [PASSED] gt_was/14018575942
[14:56:46] [PASSED] gt_was/22016670082
[14:56:46] [PASSED] gt_was/22016670082
[14:56:46] [PASSED] gt_was/14017421178
[14:56:46] [PASSED] gt_was/16025250150
[14:56:46] [PASSED] gt_was/14021871409
[14:56:46] [PASSED] gt_was/16021865536
[14:56:46] [PASSED] gt_was/14021486841
[14:56:46] [PASSED] gt_was/14025160223
[14:56:46] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[14:56:46] [PASSED] gt_was/14025635424
[14:56:46] [PASSED] gt_was/16028005424
[14:56:46] ============== [PASSED] xe_rtp_table_gt_test ===============
[14:56:46] ================== xe_rtp_table_gt_test  ===================
[14:56:46] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[14:56:46] [PASSED] gt_tunings/Tuning: 32B Access Enable
[14:56:46] [PASSED] gt_tunings/Tuning: L3 cache
[14:56:46] [PASSED] gt_tunings/Tuning: L3 cache - media
[14:56:46] [PASSED] gt_tunings/Tuning: Compression Overfetch
[14:56:46] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[14:56:46] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[14:56:46] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[14:56:46] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[14:56:46] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[14:56:46] [PASSED] gt_tunings/Tuning: Stateless compression control
[14:56:46] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[14:56:46] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[14:56:46] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[14:56:46] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[14:56:46] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[14:56:46] ============== [PASSED] xe_rtp_table_gt_test ===============
[14:56:46] ================== xe_rtp_table_oob_test  ==================
[14:56:46] [PASSED] oob_was/1607983814
[14:56:46] [PASSED] oob_was/16010904313
[14:56:46] [PASSED] oob_was/18022495364
[14:56:46] [PASSED] oob_was/22012773006
[14:56:46] [PASSED] oob_was/14014475959
[14:56:46] [PASSED] oob_was/22011391025
[14:56:46] [PASSED] oob_was/22012727170
[14:56:46] [PASSED] oob_was/22012727685
[14:56:46] [PASSED] oob_was/22016596838
[14:56:46] [PASSED] oob_was/18020744125
[14:56:46] [PASSED] oob_was/1409600907
[14:56:46] [PASSED] oob_was/22014953428
[14:56:46] [PASSED] oob_was/16017236439
[14:56:46] [PASSED] oob_was/14019821291
[14:56:46] [PASSED] oob_was/14015076503
[14:56:46] [PASSED] oob_was/22016122933
[14:56:46] [PASSED] oob_was/14018913170
[14:56:46] [PASSED] oob_was/14018094691
[14:56:46] [PASSED] oob_was/18024947630
[14:56:46] [PASSED] oob_was/16022287689
[14:56:46] [PASSED] oob_was/13011645652
[14:56:46] [PASSED] oob_was/14022293748
[14:56:46] [PASSED] oob_was/22019794406
[14:56:46] [PASSED] oob_was/22019338487
[14:56:46] [PASSED] oob_was/16023588340
[14:56:46] [PASSED] oob_was/14019789679
[14:56:46] [PASSED] oob_was/14022866841
[14:56:46] [PASSED] oob_was/16021333562
[14:56:46] [PASSED] oob_was/14016712196
[14:56:46] [PASSED] oob_was/14015568240
[14:56:46] [PASSED] oob_was/18013179988
[14:56:46] [PASSED] oob_was/1508761755
[14:56:46] [PASSED] oob_was/16023105232
[14:56:46] [PASSED] oob_was/16026508708
[14:56:46] [PASSED] oob_was/14020001231
[14:56:46] [PASSED] oob_was/16023683509
[14:56:46] [PASSED] oob_was/14025515070
[14:56:46] [PASSED] oob_was/15015404425_disable
[14:56:46] [PASSED] oob_was/16026007364
[14:56:46] [PASSED] oob_was/14020316580
[14:56:46] [PASSED] oob_was/14025883347
[14:56:46] [PASSED] oob_was/16029380221
[14:56:46] [PASSED] oob_was/22022079272
[14:56:46] [PASSED] oob_was/16029897822
[14:56:46] [PASSED] oob_was/14026539277
[14:56:46] [PASSED] oob_was/14028564128
[14:56:46] [PASSED] oob_was/14027054324
[14:56:46] [PASSED] oob_was/14025941587
[14:56:46] [PASSED] oob_was/16030224309
[14:56:46] [PASSED] oob_was/14028709524
[14:56:46] [PASSED] oob_was/14028250015
[14:56:46] [PASSED] oob_was/16031259911
[14:56:46] [PASSED] oob_was/14028597154
[14:56:46] ============== [PASSED] xe_rtp_table_oob_test ==============
[14:56:46] ================ xe_rtp_table_dev_oob_test  ================
[14:56:46] [PASSED] device_oob_was/22010954014
[14:56:46] [PASSED] device_oob_was/15015404425
[14:56:46] [PASSED] device_oob_was/22019338487_display
[14:56:46] [PASSED] device_oob_was/14022085890
[14:56:46] [PASSED] device_oob_was/14026633728
[14:56:46] [PASSED] device_oob_was/14026746987
[14:56:46] [PASSED] device_oob_was/14026779378
[14:56:46] [PASSED] device_oob_was/14028586678
[14:56:46] [PASSED] device_oob_was/14028434957
[14:56:46] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[14:56:46] ========== xe_rtp_table_missing_upper_bound_test  ==========
[14:56:46] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[14:56:46] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[14:56:46] [PASSED] register_whitelist/1806527549
[14:56:46] [PASSED] register_whitelist/allow_read_ctx_timestamp
[14:56:46] [PASSED] register_whitelist/allow_read_queue_timestamp
[14:56:46] [PASSED] register_whitelist/16014440446
[14:56:46] [PASSED] register_whitelist/16017236439
[14:56:46] [PASSED] register_whitelist/16020183090
[14:56:46] [PASSED] register_whitelist/14024997852
[14:56:46] [PASSED] register_whitelist/14024997852
[14:56:46] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[14:56:46] =============== [PASSED] xe_rtp_tables_test ================
[14:56:46] =================== xe_rtp (3 subtests) ====================
[14:56:46] =================== xe_rtp_rules_tests  ====================
[14:56:46] [PASSED] no
[14:56:46] [PASSED] yes
[14:56:46] [PASSED] no-and-no
[14:56:46] [PASSED] no-and-yes
[14:56:46] [PASSED] yes-and-no
[14:56:46] [PASSED] yes-and-yes
[14:56:46] [PASSED] no-or-no
[14:56:46] [PASSED] no-or-yes
[14:56:46] [PASSED] yes-or-no
[14:56:46] [PASSED] yes-or-yes
[14:56:46] [PASSED] no-yes-or-yes-no
[14:56:46] [PASSED] no-yes-or-yes-yes
[14:56:46] [PASSED] yes-yes-or-no-yes
[14:56:46] [PASSED] yes-yes-or-yes-yes
[14:56:46] [PASSED] no-no-or-yes-or-no
[14:56:46] [PASSED] or
[14:56:46] [PASSED] or-yes
[14:56:46] [PASSED] or-no
[14:56:46] [PASSED] yes-or
[14:56:46] [PASSED] no-or
[14:56:46] [PASSED] no-or-or-yes
[14:56:46] [PASSED] yes-or-or-no
[14:56:46] [PASSED] no-or-or-no
[14:56:46] [PASSED] missing-context-engine-class
[14:56:46] [PASSED] missing-context-engine-class-or-yes
[14:56:46] [PASSED] missing-context-engine-class-or-or-yes
[14:56:46] =============== [PASSED] xe_rtp_rules_tests ================
[14:56:46] =============== xe_rtp_process_to_sr_tests  ================
[14:56:46] [PASSED] coalesce-same-reg
[14:56:46] [PASSED] coalesce-same-reg-literal-and-func
[14:56:46] [PASSED] no-match-no-add
[14:56:46] [PASSED] two-regs-two-entries
[14:56:46] [PASSED] clr-one-set-other
[14:56:46] [PASSED] set-field
[14:56:46] [PASSED] conflict-duplicate
[14:56:46] [PASSED] conflict-not-disjoint
[14:56:46] [PASSED] conflict-not-disjoint-literal-and-func
[14:56:46] [PASSED] conflict-reg-type
[14:56:46] [PASSED] bad-mcr-reg-forced-to-regular
[14:56:46] [PASSED] bad-regular-reg-forced-to-mcr
[14:56:46] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[14:56:46] ================== xe_rtp_process_tests  ===================
[14:56:46] [PASSED] active1
[14:56:46] [PASSED] active2
[14:56:46] [PASSED] active-inactive
[14:56:46] [PASSED] inactive-active
[14:56:46] [PASSED] inactive-active-inactive
[14:56:46] [PASSED] inactive-inactive-inactive
[14:56:46] ============== [PASSED] xe_rtp_process_tests ===============
[14:56:46] ===================== [PASSED] xe_rtp ======================
[14:56:46] ==================== xe_wa (1 subtest) =====================
[14:56:46] ======================== xe_wa_gt  =========================
[14:56:46] [PASSED] TIGERLAKE B0
[14:56:46] [PASSED] DG1 A0
[14:56:46] [PASSED] DG1 B0
[14:56:46] [PASSED] ALDERLAKE_S A0
[14:56:46] [PASSED] ALDERLAKE_S B0
[14:56:46] [PASSED] ALDERLAKE_S C0
[14:56:46] [PASSED] ALDERLAKE_S D0
[14:56:46] [PASSED] ALDERLAKE_P A0
[14:56:46] [PASSED] ALDERLAKE_P B0
[14:56:46] [PASSED] ALDERLAKE_P C0
[14:56:46] [PASSED] ALDERLAKE_S RPLS D0
[14:56:46] [PASSED] ALDERLAKE_P RPLU E0
[14:56:46] [PASSED] DG2 G10 C0
[14:56:46] [PASSED] DG2 G11 B1
[14:56:46] [PASSED] DG2 G12 A1
[14:56:46] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[14:56:46] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[14:56:46] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[14:56:46] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[14:56:46] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[14:56:46] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[14:56:46] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[14:56:46] ==================== [PASSED] xe_wa_gt =====================
[14:56:46] ====================== [PASSED] xe_wa ======================
[14:56:46] ============================================================
[14:56:46] Testing complete. Ran 870 tests: passed: 841, skipped: 29
[14:56:46] Elapsed time: 41.962s total, 2.562s configuring, 38.634s building, 0.737s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
ERROR:root:../drivers/gpu/drm/vkms/vkms_config.c: In function ‘vkms_config_show’:
../drivers/gpu/drm/vkms/vkms_config.c:357:28: error: implicit declaration of function ‘drm_get_plane_type_name’; did you mean ‘drm_get_connector_type_name’? [-Werror=implicit-function-declaration]
  357 |                            drm_get_plane_type_name(vkms_config_plane_get_type(plane_cfg)));
      |                            ^~~~~~~~~~~~~~~~~~~~~~~
      |                            drm_get_connector_type_name
../drivers/gpu/drm/vkms/vkms_config.c:356:40: warning: format ‘%s’ expects argument of type ‘char *’, but argument 3 has type ‘int’ [-Wformat=]
  356 |                 seq_printf(m, "\ttype=%s\n",
      |                                       ~^
      |                                        |
      |                                        char *
      |                                       %d
  357 |                            drm_get_plane_type_name(vkms_config_plane_get_type(plane_cfg)));
      |                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                            |
      |                            int
cc1: some warnings being treated as errors
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/vkms/vkms_config.o] Error 1
make[7]: *** Waiting for unfinished jobs....
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/vkms] Error 2
make[6]: *** Waiting for unfinished jobs....
make[5]: *** [../scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[4]: *** [../scripts/Makefile.build:572: drivers/gpu] Error 2
make[3]: *** [../scripts/Makefile.build:572: drivers] Error 2
make[2]: *** [/kernel/Makefile:2244: .] Error 2
make[1]: *** [/kernel/Makefile:248: __sub-make] Error 2
make: *** [Makefile:248: __sub-make] Error 2

[14:56:46] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[14:56:49] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


