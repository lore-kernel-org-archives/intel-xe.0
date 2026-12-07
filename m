Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA56C606A32D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:06:04 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D2F110EA19;
	Mon,  7 Dec 2026 22:06:04 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EF0010EA19;
 Mon,  7 Dec 2026 22:06:03 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/i915/ddi=5Fmgr=3A_Add_supp?=
 =?utf-8?q?ort_for_dynamic_DDI_allocation_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Imre Deak" <imre.deak@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 07 Dec 2026 22:06:03 -0000
Message-ID: <179668116338.15.4476815955898284741@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261207192418.1584765-1-imre.deak@intel.com>
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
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

Series: drm/i915/ddi_mgr: Add support for dynamic DDI allocation (rev2)
URL   : https://patchwork.freedesktop.org/series/179738/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[22:03:52] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[22:03:57] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[22:04:18] Starting KUnit Kernel (1/1)...
[22:04:18] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[22:04:18] ================= gpu_buddy (15 subtests) ==================
[22:04:18] [PASSED] gpu_test_buddy_alloc_limit
[22:04:18] [PASSED] gpu_test_buddy_alloc_optimistic
[22:04:18] [PASSED] gpu_test_buddy_alloc_pessimistic
[22:04:18] [PASSED] gpu_test_buddy_alloc_pathological
[22:04:18] [PASSED] gpu_test_buddy_alloc_contiguous
[22:04:18] [PASSED] gpu_test_buddy_alloc_clear
[22:04:18] [PASSED] gpu_test_buddy_alloc_range
[22:04:18] [PASSED] gpu_test_buddy_alloc_range_bias
[22:04:18] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[22:04:19] [PASSED] gpu_test_buddy_fragmentation_performance
[22:04:20] [PASSED] gpu_test_buddy_dirty_tracker_performance
[22:04:20] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[22:04:20] [PASSED] gpu_test_buddy_offset_aligned_allocation
[22:04:20] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[22:04:20] [PASSED] gpu_test_buddy_addr_to_block
[22:04:20] ==================== [PASSED] gpu_buddy ====================
[22:04:20] ============================================================
[22:04:20] Testing complete. Ran 15 tests: passed: 15
[22:04:20] Elapsed time: 27.772s total, 5.166s configuring, 20.589s building, 1.984s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[22:04:20] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[22:04:22] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[22:05:00] Starting KUnit Kernel (1/1)...
[22:05:00] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[22:05:01] ================ xe_ggtt_iov (10 subtests) =================
[22:05:01] [PASSED] init_shared_pf
[22:05:01] [PASSED] init_partial_overlap
[22:05:01] [PASSED] alloc_usable_pool_low
[22:05:01] [PASSED] alloc_shareable_pool_high
[22:05:01] [PASSED] alloc_partial_overlap
[22:05:01] [PASSED] alloc_partial_overlap_usable_full
[22:05:01] [PASSED] alloc_partial_overlap_shareable_full
[22:05:01] [PASSED] alloc_shareable_pool_unavailable
[22:05:01] [PASSED] alloc_shareable_pool_oversized
[22:05:01] [PASSED] alloc_shareable_aligned_addr
[22:05:01] =================== [PASSED] xe_ggtt_iov ===================
[22:05:01] =================== xe_ggtt (3 subtests) ===================
[22:05:01] [PASSED] init_native
[22:05:01] [PASSED] alloc_usable_pool_native
[22:05:01] [PASSED] alloc_usable_pool_oversized
[22:05:01] ===================== [PASSED] xe_ggtt =====================
[22:05:01] ================== guc_buf (11 subtests) ===================
[22:05:01] [PASSED] test_smallest
[22:05:01] [PASSED] test_largest
[22:05:01] [PASSED] test_granular
[22:05:01] [PASSED] test_unique
[22:05:01] [PASSED] test_overlap
[22:05:01] [PASSED] test_reusable
[22:05:01] [PASSED] test_too_big
[22:05:01] [PASSED] test_flush
[22:05:01] [PASSED] test_lookup
[22:05:01] [PASSED] test_data
[22:05:01] [PASSED] test_class
[22:05:01] ===================== [PASSED] guc_buf =====================
[22:05:01] =================== guc_dbm (7 subtests) ===================
[22:05:01] [PASSED] test_empty
[22:05:01] [PASSED] test_default
[22:05:01] ======================== test_size  ========================
[22:05:01] [PASSED] 4
[22:05:01] [PASSED] 8
[22:05:01] [PASSED] 32
[22:05:01] [PASSED] 256
[22:05:01] ==================== [PASSED] test_size ====================
[22:05:01] ======================= test_reuse  ========================
[22:05:01] [PASSED] 4
[22:05:01] [PASSED] 8
[22:05:01] [PASSED] 32
[22:05:01] [PASSED] 256
[22:05:01] =================== [PASSED] test_reuse ====================
[22:05:01] =================== test_range_overlap  ====================
[22:05:01] [PASSED] 4
[22:05:01] [PASSED] 8
[22:05:01] [PASSED] 32
[22:05:01] [PASSED] 256
[22:05:01] =============== [PASSED] test_range_overlap ================
[22:05:01] =================== test_range_compact  ====================
[22:05:01] [PASSED] 4
[22:05:01] [PASSED] 8
[22:05:01] [PASSED] 32
[22:05:01] [PASSED] 256
[22:05:01] =============== [PASSED] test_range_compact ================
[22:05:01] ==================== test_range_spare  =====================
[22:05:01] [PASSED] 4
[22:05:01] [PASSED] 8
[22:05:01] [PASSED] 32
[22:05:01] [PASSED] 256
[22:05:01] ================ [PASSED] test_range_spare =================
[22:05:01] ===================== [PASSED] guc_dbm =====================
[22:05:01] ================== guc_idm (22 subtests) ===================
[22:05:01] [PASSED] bad_init
[22:05:01] [PASSED] no_init
[22:05:01] [PASSED] init_fini
[22:05:01] [PASSED] check_init_small
[22:05:01] [PASSED] check_init_shared
[22:05:01] [PASSED] check_used
[22:05:01] [PASSED] check_quota
[22:05:01] [PASSED] check_all
[22:05:01] [PASSED] check_limits
[22:05:01] [PASSED] check_overlap
[22:05:01] [PASSED] check_overlap_alloc
[22:05:01] [PASSED] check_overlap_release
[22:05:01] [PASSED] check_overlap_partial_init
[22:05:01] [PASSED] check_overlap_partial_shared_range_blocking
[22:05:01] [PASSED] check_used_usable
[22:05:01] [PASSED] check_used_shareable
[22:05:01] [PASSED] check_used_mixed
[22:05:01] [PASSED] check_release_usable_range
[22:05:01] [PASSED] check_release_shareable_range
[22:05:01] [PASSED] check_split_boundaries
[22:05:01] [PASSED] check_shareable_spare
[22:05:01] [PASSED] check_shareable_spare_fragmented_tail
[22:05:01] ===================== [PASSED] guc_idm =====================
[22:05:01] ============== guc_klv_helpers (13 subtests) ===============
[22:05:01] [PASSED] test_count
[22:05:01] [PASSED] test_encode_u32
[22:05:01] [PASSED] test_encode_u64
[22:05:01] [PASSED] test_encode_string
[22:05:01] [PASSED] test_encode_object_raw
[22:05:01] [PASSED] test_encode_object_klv
[22:05:01] [PASSED] test_encode_object_nested
[22:05:01] [PASSED] test_encode_object_basic
[22:05:01] ===================== test_decode_u16  =====================
[22:05:01] [PASSED] empty
[22:05:01] [PASSED] valid
[22:05:01] [PASSED] max
[22:05:01] [PASSED] big
[22:05:01] [PASSED] long
[22:05:01] ================= [PASSED] test_decode_u16 =================
[22:05:01] ===================== test_decode_u32  =====================
[22:05:01] [PASSED] empty
[22:05:01] [PASSED] valid
[22:05:01] [PASSED] max
[22:05:01] [PASSED] long
[22:05:01] ================= [PASSED] test_decode_u32 =================
[22:05:01] ===================== test_decode_u64  =====================
[22:05:01] [PASSED] empty
[22:05:01] [PASSED] short
[22:05:01] [PASSED] valid
[22:05:01] [PASSED] max
[22:05:01] [PASSED] long
[22:05:01] ================= [PASSED] test_decode_u64 =================
[22:05:01] ===================== test_decode_str  =====================
[22:05:01] [PASSED] empty
[22:05:01] [PASSED] one
[22:05:01] [PASSED] one_trash
[22:05:01] [PASSED] two
[22:05:01] [PASSED] two_trash
[22:05:01] [PASSED] three
[22:05:01] [PASSED] dword
[22:05:01] [PASSED] four
[22:05:01] [PASSED] five
[22:05:01] [PASSED] six
[22:05:01] [PASSED] seven
[22:05:01] [PASSED] qword
[22:05:01] ================= [PASSED] test_decode_str =================
[22:05:01] [PASSED] test_print
[22:05:01] ================= [PASSED] guc_klv_helpers =================
[22:05:01] =================== xe_log (6 subtests) ====================
[22:05:01] [PASSED] demo_cper
[22:05:01] [PASSED] demo_dmesg
[22:05:01] [PASSED] test_cper_null_xe
[22:05:01] ======================= test_dmesg  ========================
[22:05:01] [PASSED] test_fatal
[22:05:01] [PASSED] test_fatal_tile
[22:05:01] [PASSED] test_fatal_gt
[22:05:01] [PASSED] test_fatal_comp
[22:05:01] [PASSED] test_fatal_comp_tile
[22:05:01] [PASSED] test_fatal_comp_gt
[22:05:01] [PASSED] test_fatal_all
[22:05:01] [PASSED] test_recoverable
[22:05:01] [PASSED] test_recoverable_tile
[22:05:01] [PASSED] test_recoverable_gt
[22:05:01] [PASSED] test_recoverable_comp
[22:05:01] [PASSED] test_recoverable_comp_tile
[22:05:01] [PASSED] test_recoverable_comp_gt
[22:05:01] [PASSED] test_recoverable_all
[22:05:01] [PASSED] test_info
[22:05:01] [PASSED] test_info_tile
[22:05:01] [PASSED] test_info_gt
[22:05:01] [PASSED] test_info_err
[22:05:01] [PASSED] test_info_comp
[22:05:01] [PASSED] test_info_comp_tile
[22:05:01] [PASSED] test_info_comp_gt
[22:05:01] [PASSED] test_info_all
[22:05:01] [PASSED] test_hw_fatal
[22:05:01] [PASSED] test_hw_recoverable
[22:05:01] [PASSED] test_hw_corrected
[22:05:01] [PASSED] test_hw_informational
[22:05:01] =================== [PASSED] test_dmesg ====================
[22:05:01] ====================== test_sw_cper  =======================
[22:05:01] [PASSED] sw-fatal-errno
[22:05:01] [PASSED] sw-recoverable-errno
[22:05:01] [PASSED] sw-corrected
[22:05:01] [PASSED] sw-informational
[22:05:01] [PASSED] sw-with-error-class
[22:05:01] ================== [PASSED] test_sw_cper ===================
[22:05:01] ====================== test_invalid  =======================
[22:05:01] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[22:05:01] ================== [SKIPPED] test_invalid ==================
[22:05:01] ===================== [PASSED] xe_log ======================
[22:05:01] ================== no_relay (3 subtests) ===================
[22:05:01] [PASSED] xe_drops_guc2pf_if_not_ready
[22:05:01] [PASSED] xe_drops_guc2vf_if_not_ready
[22:05:01] [PASSED] xe_rejects_send_if_not_ready
[22:05:01] ==================== [PASSED] no_relay =====================
[22:05:01] ================== pf_relay (14 subtests) ==================
[22:05:01] [PASSED] pf_rejects_guc2pf_too_short
[22:05:01] [PASSED] pf_rejects_guc2pf_too_long
[22:05:01] [PASSED] pf_rejects_guc2pf_no_payload
[22:05:01] [PASSED] pf_fails_no_payload
[22:05:01] [PASSED] pf_fails_bad_origin
[22:05:01] [PASSED] pf_fails_bad_type
[22:05:01] [PASSED] pf_txn_reports_error
[22:05:01] [PASSED] pf_txn_sends_pf2guc
[22:05:01] [PASSED] pf_sends_pf2guc
[22:05:01] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[22:05:01] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[22:05:01] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[22:05:01] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[22:05:01] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[22:05:01] ==================== [PASSED] pf_relay =====================
[22:05:01] ================== vf_relay (3 subtests) ===================
[22:05:01] [PASSED] vf_rejects_guc2vf_too_short
[22:05:01] [PASSED] vf_rejects_guc2vf_too_long
[22:05:01] [PASSED] vf_rejects_guc2vf_no_payload
[22:05:01] ==================== [PASSED] vf_relay =====================
[22:05:01] ================ pf_gt_config (9 subtests) =================
[22:05:01] [PASSED] fair_contexts_1vf
[22:05:01] [PASSED] fair_doorbells_1vf
[22:05:01] [PASSED] fair_ggtt_1vf
[22:05:01] ====================== fair_vram_1vf  ======================
[22:05:01] [PASSED] 3.50 GiB
[22:05:01] [PASSED] 11.5 GiB
[22:05:01] [PASSED] 15.5 GiB
[22:05:01] [PASSED] 31.5 GiB
[22:05:01] [PASSED] 63.5 GiB
[22:05:01] [PASSED] 1.91 GiB
[22:05:01] ================== [PASSED] fair_vram_1vf ==================
[22:05:01] ================ fair_vram_1vf_admin_only  =================
[22:05:01] [PASSED] 3.50 GiB
[22:05:01] [PASSED] 11.5 GiB
[22:05:01] [PASSED] 15.5 GiB
[22:05:01] [PASSED] 31.5 GiB
[22:05:01] [PASSED] 63.5 GiB
[22:05:01] [PASSED] 1.91 GiB
[22:05:01] ============ [PASSED] fair_vram_1vf_admin_only =============
[22:05:01] ====================== fair_contexts  ======================
[22:05:01] [PASSED] 1 VF
[22:05:01] [PASSED] 2 VFs
[22:05:01] [PASSED] 3 VFs
[22:05:01] [PASSED] 4 VFs
[22:05:01] [PASSED] 5 VFs
[22:05:01] [PASSED] 6 VFs
[22:05:01] [PASSED] 7 VFs
[22:05:01] [PASSED] 8 VFs
[22:05:01] [PASSED] 9 VFs
[22:05:01] [PASSED] 10 VFs
[22:05:01] [PASSED] 11 VFs
[22:05:01] [PASSED] 12 VFs
[22:05:01] [PASSED] 13 VFs
[22:05:01] [PASSED] 14 VFs
[22:05:01] [PASSED] 15 VFs
[22:05:01] [PASSED] 16 VFs
[22:05:01] [PASSED] 17 VFs
[22:05:01] [PASSED] 18 VFs
[22:05:01] [PASSED] 19 VFs
[22:05:01] [PASSED] 20 VFs
[22:05:01] [PASSED] 21 VFs
[22:05:01] [PASSED] 22 VFs
[22:05:01] [PASSED] 23 VFs
[22:05:01] [PASSED] 24 VFs
[22:05:01] [PASSED] 25 VFs
[22:05:01] [PASSED] 26 VFs
[22:05:01] [PASSED] 27 VFs
[22:05:01] [PASSED] 28 VFs
[22:05:01] [PASSED] 29 VFs
[22:05:01] [PASSED] 30 VFs
[22:05:01] [PASSED] 31 VFs
[22:05:01] [PASSED] 32 VFs
[22:05:01] [PASSED] 33 VFs
[22:05:01] [PASSED] 34 VFs
[22:05:01] [PASSED] 35 VFs
[22:05:01] [PASSED] 36 VFs
[22:05:01] [PASSED] 37 VFs
[22:05:01] [PASSED] 38 VFs
[22:05:01] [PASSED] 39 VFs
[22:05:01] [PASSED] 40 VFs
[22:05:01] [PASSED] 41 VFs
[22:05:01] [PASSED] 42 VFs
[22:05:01] [PASSED] 43 VFs
[22:05:01] [PASSED] 44 VFs
[22:05:01] [PASSED] 45 VFs
[22:05:01] [PASSED] 46 VFs
[22:05:01] [PASSED] 47 VFs
[22:05:01] [PASSED] 48 VFs
[22:05:01] [PASSED] 49 VFs
[22:05:01] [PASSED] 50 VFs
[22:05:01] [PASSED] 51 VFs
[22:05:01] [PASSED] 52 VFs
[22:05:01] [PASSED] 53 VFs
[22:05:01] [PASSED] 54 VFs
[22:05:01] [PASSED] 55 VFs
[22:05:01] [PASSED] 56 VFs
[22:05:01] [PASSED] 57 VFs
[22:05:01] [PASSED] 58 VFs
[22:05:01] [PASSED] 59 VFs
[22:05:01] [PASSED] 60 VFs
[22:05:01] [PASSED] 61 VFs
[22:05:01] [PASSED] 62 VFs
[22:05:01] [PASSED] 63 VFs
[22:05:01] ================== [PASSED] fair_contexts ==================
[22:05:01] ===================== fair_doorbells  ======================
[22:05:01] [PASSED] 1 VF
[22:05:01] [PASSED] 2 VFs
[22:05:01] [PASSED] 3 VFs
[22:05:01] [PASSED] 4 VFs
[22:05:01] [PASSED] 5 VFs
[22:05:01] [PASSED] 6 VFs
[22:05:01] [PASSED] 7 VFs
[22:05:01] [PASSED] 8 VFs
[22:05:01] [PASSED] 9 VFs
[22:05:01] [PASSED] 10 VFs
[22:05:01] [PASSED] 11 VFs
[22:05:01] [PASSED] 12 VFs
[22:05:01] [PASSED] 13 VFs
[22:05:01] [PASSED] 14 VFs
[22:05:01] [PASSED] 15 VFs
[22:05:01] [PASSED] 16 VFs
[22:05:01] [PASSED] 17 VFs
[22:05:01] [PASSED] 18 VFs
[22:05:01] [PASSED] 19 VFs
[22:05:01] [PASSED] 20 VFs
[22:05:01] [PASSED] 21 VFs
[22:05:01] [PASSED] 22 VFs
[22:05:01] [PASSED] 23 VFs
[22:05:01] [PASSED] 24 VFs
[22:05:01] [PASSED] 25 VFs
[22:05:01] [PASSED] 26 VFs
[22:05:01] [PASSED] 27 VFs
[22:05:01] [PASSED] 28 VFs
[22:05:01] [PASSED] 29 VFs
[22:05:01] [PASSED] 30 VFs
[22:05:01] [PASSED] 31 VFs
[22:05:01] [PASSED] 32 VFs
[22:05:01] [PASSED] 33 VFs
[22:05:01] [PASSED] 34 VFs
[22:05:01] [PASSED] 35 VFs
[22:05:01] [PASSED] 36 VFs
[22:05:01] [PASSED] 37 VFs
[22:05:01] [PASSED] 38 VFs
[22:05:01] [PASSED] 39 VFs
[22:05:01] [PASSED] 40 VFs
[22:05:01] [PASSED] 41 VFs
[22:05:01] [PASSED] 42 VFs
[22:05:01] [PASSED] 43 VFs
[22:05:01] [PASSED] 44 VFs
[22:05:01] [PASSED] 45 VFs
[22:05:01] [PASSED] 46 VFs
[22:05:01] [PASSED] 47 VFs
[22:05:01] [PASSED] 48 VFs
[22:05:01] [PASSED] 49 VFs
[22:05:01] [PASSED] 50 VFs
[22:05:01] [PASSED] 51 VFs
[22:05:01] [PASSED] 52 VFs
[22:05:01] [PASSED] 53 VFs
[22:05:01] [PASSED] 54 VFs
[22:05:01] [PASSED] 55 VFs
[22:05:01] [PASSED] 56 VFs
[22:05:01] [PASSED] 57 VFs
[22:05:01] [PASSED] 58 VFs
[22:05:01] [PASSED] 59 VFs
[22:05:01] [PASSED] 60 VFs
[22:05:01] [PASSED] 61 VFs
[22:05:01] [PASSED] 62 VFs
[22:05:01] [PASSED] 63 VFs
[22:05:01] ================= [PASSED] fair_doorbells ==================
[22:05:01] ======================== fair_ggtt  ========================
[22:05:01] [PASSED] 1 VF
[22:05:01] [PASSED] 2 VFs
[22:05:01] [PASSED] 3 VFs
[22:05:01] [PASSED] 4 VFs
[22:05:01] [PASSED] 5 VFs
[22:05:01] [PASSED] 6 VFs
[22:05:01] [PASSED] 7 VFs
[22:05:01] [PASSED] 8 VFs
[22:05:01] [PASSED] 9 VFs
[22:05:01] [PASSED] 10 VFs
[22:05:01] [PASSED] 11 VFs
[22:05:01] [PASSED] 12 VFs
[22:05:01] [PASSED] 13 VFs
[22:05:01] [PASSED] 14 VFs
[22:05:01] [PASSED] 15 VFs
[22:05:01] [PASSED] 16 VFs
[22:05:01] [PASSED] 17 VFs
[22:05:01] [PASSED] 18 VFs
[22:05:01] [PASSED] 19 VFs
[22:05:01] [PASSED] 20 VFs
[22:05:01] [PASSED] 21 VFs
[22:05:01] [PASSED] 22 VFs
[22:05:01] [PASSED] 23 VFs
[22:05:01] [PASSED] 24 VFs
[22:05:01] [PASSED] 25 VFs
[22:05:01] [PASSED] 26 VFs
[22:05:01] [PASSED] 27 VFs
[22:05:01] [PASSED] 28 VFs
[22:05:01] [PASSED] 29 VFs
[22:05:01] [PASSED] 30 VFs
[22:05:01] [PASSED] 31 VFs
[22:05:01] [PASSED] 32 VFs
[22:05:01] [PASSED] 33 VFs
[22:05:01] [PASSED] 34 VFs
[22:05:01] [PASSED] 35 VFs
[22:05:01] [PASSED] 36 VFs
[22:05:01] [PASSED] 37 VFs
[22:05:01] [PASSED] 38 VFs
[22:05:01] [PASSED] 39 VFs
[22:05:01] [PASSED] 40 VFs
[22:05:01] [PASSED] 41 VFs
[22:05:01] [PASSED] 42 VFs
[22:05:01] [PASSED] 43 VFs
[22:05:01] [PASSED] 44 VFs
[22:05:01] [PASSED] 45 VFs
[22:05:01] [PASSED] 46 VFs
[22:05:01] [PASSED] 47 VFs
[22:05:01] [PASSED] 48 VFs
[22:05:01] [PASSED] 49 VFs
[22:05:01] [PASSED] 50 VFs
[22:05:01] [PASSED] 51 VFs
[22:05:01] [PASSED] 52 VFs
[22:05:01] [PASSED] 53 VFs
[22:05:01] [PASSED] 54 VFs
[22:05:01] [PASSED] 55 VFs
[22:05:01] [PASSED] 56 VFs
[22:05:01] [PASSED] 57 VFs
[22:05:01] [PASSED] 58 VFs
[22:05:01] [PASSED] 59 VFs
[22:05:01] [PASSED] 60 VFs
[22:05:01] [PASSED] 61 VFs
[22:05:01] [PASSED] 62 VFs
[22:05:01] [PASSED] 63 VFs
[22:05:01] ==================== [PASSED] fair_ggtt ====================
[22:05:01] ======================== fair_vram  ========================
[22:05:01] [PASSED] 1 VF
[22:05:01] [PASSED] 2 VFs
[22:05:01] [PASSED] 3 VFs
[22:05:01] [PASSED] 4 VFs
[22:05:01] [PASSED] 5 VFs
[22:05:01] [PASSED] 6 VFs
[22:05:01] [PASSED] 7 VFs
[22:05:01] [PASSED] 8 VFs
[22:05:01] [PASSED] 9 VFs
[22:05:01] [PASSED] 10 VFs
[22:05:01] [PASSED] 11 VFs
[22:05:01] [PASSED] 12 VFs
[22:05:01] [PASSED] 13 VFs
[22:05:01] [PASSED] 14 VFs
[22:05:01] [PASSED] 15 VFs
[22:05:01] [PASSED] 16 VFs
[22:05:01] [PASSED] 17 VFs
[22:05:01] [PASSED] 18 VFs
[22:05:01] [PASSED] 19 VFs
[22:05:01] [PASSED] 20 VFs
[22:05:01] [PASSED] 21 VFs
[22:05:01] [PASSED] 22 VFs
[22:05:01] [PASSED] 23 VFs
[22:05:01] [PASSED] 24 VFs
[22:05:01] [PASSED] 25 VFs
[22:05:01] [PASSED] 26 VFs
[22:05:01] [PASSED] 27 VFs
[22:05:01] [PASSED] 28 VFs
[22:05:01] [PASSED] 29 VFs
[22:05:01] [PASSED] 30 VFs
[22:05:01] [PASSED] 31 VFs
[22:05:01] [PASSED] 32 VFs
[22:05:01] [PASSED] 33 VFs
[22:05:01] [PASSED] 34 VFs
[22:05:01] [PASSED] 35 VFs
[22:05:01] [PASSED] 36 VFs
[22:05:01] [PASSED] 37 VFs
[22:05:01] [PASSED] 38 VFs
[22:05:01] [PASSED] 39 VFs
[22:05:01] [PASSED] 40 VFs
[22:05:01] [PASSED] 41 VFs
[22:05:01] [PASSED] 42 VFs
[22:05:01] [PASSED] 43 VFs
[22:05:01] [PASSED] 44 VFs
[22:05:01] [PASSED] 45 VFs
[22:05:01] [PASSED] 46 VFs
[22:05:01] [PASSED] 47 VFs
[22:05:01] [PASSED] 48 VFs
[22:05:01] [PASSED] 49 VFs
[22:05:01] [PASSED] 50 VFs
[22:05:01] [PASSED] 51 VFs
[22:05:01] [PASSED] 52 VFs
[22:05:01] [PASSED] 53 VFs
[22:05:01] [PASSED] 54 VFs
[22:05:01] [PASSED] 55 VFs
[22:05:01] [PASSED] 56 VFs
[22:05:01] [PASSED] 57 VFs
[22:05:01] [PASSED] 58 VFs
[22:05:01] [PASSED] 59 VFs
[22:05:01] [PASSED] 60 VFs
[22:05:01] [PASSED] 61 VFs
[22:05:01] [PASSED] 62 VFs
[22:05:01] [PASSED] 63 VFs
[22:05:01] ==================== [PASSED] fair_vram ====================
[22:05:01] ================== [PASSED] pf_gt_config ===================
[22:05:01] ===================== lmtt (1 subtest) =====================
[22:05:01] ======================== test_ops  =========================
[22:05:01] [PASSED] 2-level
[22:05:01] [PASSED] multi-level
[22:05:01] ==================== [PASSED] test_ops =====================
[22:05:01] ====================== [PASSED] lmtt =======================
[22:05:01] ================= sriov_packet (1 subtest) =================
[22:05:01] [PASSED] test_descriptor_init
[22:05:01] ================== [PASSED] sriov_packet ===================
[22:05:01] ================= pf_service (11 subtests) =================
[22:05:01] [PASSED] pf_negotiate_any
[22:05:01] [PASSED] pf_negotiate_base_match
[22:05:01] [PASSED] pf_negotiate_base_newer
[22:05:01] [PASSED] pf_negotiate_base_next
[22:05:01] [SKIPPED] pf_negotiate_base_older (no older minor)
[22:05:01] [PASSED] pf_negotiate_base_prev
[22:05:01] [PASSED] pf_negotiate_latest_match
[22:05:01] [PASSED] pf_negotiate_latest_newer
[22:05:01] [PASSED] pf_negotiate_latest_next
[22:05:01] [SKIPPED] pf_negotiate_latest_older (no older minor)
[22:05:01] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[22:05:01] =================== [PASSED] pf_service ====================
[22:05:01] ================= xe_guc_g2g (2 subtests) ==================
[22:05:01] ============== xe_live_guc_g2g_kunit_default  ==============
[22:05:01] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[22:05:01] ============== xe_live_guc_g2g_kunit_allmem  ===============
[22:05:01] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[22:05:01] =================== [SKIPPED] xe_guc_g2g ===================
[22:05:01] =================== xe_mocs (2 subtests) ===================
[22:05:01] ================ xe_live_mocs_kernel_kunit  ================
[22:05:01] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[22:05:01] ================ xe_live_mocs_reset_kunit  =================
[22:05:01] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[22:05:01] ==================== [SKIPPED] xe_mocs =====================
[22:05:01] ================= xe_migrate (3 subtests) ==================
[22:05:01] ================= xe_migrate_sanity_kunit  =================
[22:05:01] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[22:05:01] ================== xe_validate_ccs_kunit  ==================
[22:05:01] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[22:05:01] ============= xe_migrate_access_memory_kunit  ==============
[22:05:01] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[22:05:01] =================== [SKIPPED] xe_migrate ===================
[22:05:01] ================== xe_dma_buf (1 subtest) ==================
[22:05:01] ==================== xe_dma_buf_kunit  =====================
[22:05:01] ================ [SKIPPED] xe_dma_buf_kunit ================
[22:05:01] =================== [SKIPPED] xe_dma_buf ===================
[22:05:01] ================= xe_bo_shrink (1 subtest) =================
[22:05:01] =================== xe_bo_shrink_kunit  ====================
[22:05:01] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[22:05:01] ================== [SKIPPED] xe_bo_shrink ==================
[22:05:01] ==================== xe_bo (2 subtests) ====================
[22:05:01] ================== xe_ccs_migrate_kunit  ===================
[22:05:01] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[22:05:01] ==================== xe_bo_evict_kunit  ====================
[22:05:01] =============== [SKIPPED] xe_bo_evict_kunit ================
[22:05:01] ===================== [SKIPPED] xe_bo ======================
[22:05:01] =================== xe_any (9 subtests) ====================
[22:05:01] [PASSED] test_to_xe
[22:05:01] [PASSED] test_to_dev
[22:05:01] [PASSED] test_to_pdev
[22:05:01] [PASSED] test_to_drm
[22:05:01] [PASSED] test_if_pdev
[22:05:01] [PASSED] test_if_xe
[22:05:01] [PASSED] test_if_tile
[22:05:01] [PASSED] test_if_gt
[22:05:01] [PASSED] test_to_id
[22:05:01] ===================== [PASSED] xe_any ======================
[22:05:01] ==================== args (13 subtests) ====================
[22:05:01] [PASSED] count_args_test
[22:05:01] [PASSED] call_args_example
[22:05:01] [PASSED] call_args_test
[22:05:01] [PASSED] drop_first_arg_example
[22:05:01] [PASSED] drop_first_arg_test
[22:05:01] [PASSED] first_arg_example
[22:05:01] [PASSED] first_arg_test
[22:05:01] [PASSED] last_arg_example
[22:05:01] [PASSED] last_arg_test
[22:05:01] [PASSED] pick_arg_example
[22:05:01] [PASSED] if_args_example
[22:05:01] [PASSED] if_args_test
[22:05:01] [PASSED] sep_comma_example
[22:05:01] ====================== [PASSED] args =======================
[22:05:01] =================== xe_pci (3 subtests) ====================
[22:05:01] ==================== check_graphics_ip  ====================
[22:05:01] [PASSED] 12.00 Xe_LP
[22:05:01] [PASSED] 12.10 Xe_LP+
[22:05:01] [PASSED] 12.55 Xe_HPG
[22:05:01] [PASSED] 12.60 Xe_HPC
[22:05:01] [PASSED] 12.70 Xe_LPG
[22:05:01] [PASSED] 12.71 Xe_LPG
[22:05:01] [PASSED] 12.74 Xe_LPG+
[22:05:01] [PASSED] 20.01 Xe2_HPG
[22:05:01] [PASSED] 20.02 Xe2_HPG
[22:05:01] [PASSED] 20.04 Xe2_LPG
[22:05:01] [PASSED] 30.00 Xe3_LPG
[22:05:01] [PASSED] 30.01 Xe3_LPG
[22:05:01] [PASSED] 30.03 Xe3_LPG
[22:05:01] [PASSED] 30.04 Xe3_LPG
[22:05:01] [PASSED] 30.05 Xe3_LPG
[22:05:01] [PASSED] 35.10 Xe3p_LPG
[22:05:01] [PASSED] 35.11 Xe3p_XPC
[22:05:01] ================ [PASSED] check_graphics_ip ================
[22:05:01] ===================== check_media_ip  ======================
[22:05:01] [PASSED] 12.00 Xe_M
[22:05:01] [PASSED] 12.55 Xe_HPM
[22:05:01] [PASSED] 13.00 Xe_LPM+
[22:05:01] [PASSED] 13.01 Xe2_HPM
[22:05:01] [PASSED] 20.00 Xe2_LPM
[22:05:01] [PASSED] 30.00 Xe3_LPM
[22:05:01] [PASSED] 30.02 Xe3_LPM
[22:05:01] [PASSED] 35.00 Xe3p_LPM
[22:05:01] [PASSED] 35.03 Xe3p_HPM
[22:05:01] ================= [PASSED] check_media_ip ==================
[22:05:01] =================== check_platform_desc  ===================
[22:05:01] [PASSED] 0x9A60 (TIGERLAKE)
[22:05:01] [PASSED] 0x9A68 (TIGERLAKE)
[22:05:01] [PASSED] 0x9A70 (TIGERLAKE)
[22:05:01] [PASSED] 0x9A40 (TIGERLAKE)
[22:05:01] [PASSED] 0x9A49 (TIGERLAKE)
[22:05:01] [PASSED] 0x9A59 (TIGERLAKE)
[22:05:01] [PASSED] 0x9A78 (TIGERLAKE)
[22:05:01] [PASSED] 0x9AC0 (TIGERLAKE)
[22:05:01] [PASSED] 0x9AC9 (TIGERLAKE)
[22:05:01] [PASSED] 0x9AD9 (TIGERLAKE)
[22:05:01] [PASSED] 0x9AF8 (TIGERLAKE)
[22:05:01] [PASSED] 0x4C80 (ROCKETLAKE)
[22:05:01] [PASSED] 0x4C8A (ROCKETLAKE)
[22:05:01] [PASSED] 0x4C8B (ROCKETLAKE)
[22:05:01] [PASSED] 0x4C8C (ROCKETLAKE)
[22:05:01] [PASSED] 0x4C90 (ROCKETLAKE)
[22:05:01] [PASSED] 0x4C9A (ROCKETLAKE)
[22:05:01] [PASSED] 0x4680 (ALDERLAKE_S)
[22:05:01] [PASSED] 0x4682 (ALDERLAKE_S)
[22:05:01] [PASSED] 0x4688 (ALDERLAKE_S)
[22:05:01] [PASSED] 0x468A (ALDERLAKE_S)
[22:05:01] [PASSED] 0x468B (ALDERLAKE_S)
[22:05:01] [PASSED] 0x4690 (ALDERLAKE_S)
[22:05:01] [PASSED] 0x4692 (ALDERLAKE_S)
[22:05:01] [PASSED] 0x4693 (ALDERLAKE_S)
[22:05:01] [PASSED] 0x46A0 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46A1 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46A2 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46A3 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46A6 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46A8 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46AA (ALDERLAKE_P)
[22:05:01] [PASSED] 0x462A (ALDERLAKE_P)
[22:05:01] [PASSED] 0x4626 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x4628 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46B0 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46B1 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46B2 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46B3 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46C0 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46C1 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46C2 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46C3 (ALDERLAKE_P)
[22:05:01] [PASSED] 0x46D0 (ALDERLAKE_N)
[22:05:01] [PASSED] 0x46D1 (ALDERLAKE_N)
[22:05:01] [PASSED] 0x46D2 (ALDERLAKE_N)
[22:05:01] [PASSED] 0x46D3 (ALDERLAKE_N)
[22:05:01] [PASSED] 0x46D4 (ALDERLAKE_N)
[22:05:01] [PASSED] 0xA721 (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7A1 (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7A9 (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7AC (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7AD (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA720 (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7A0 (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7A8 (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7AA (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA7AB (ALDERLAKE_P)
[22:05:01] [PASSED] 0xA780 (ALDERLAKE_S)
[22:05:01] [PASSED] 0xA781 (ALDERLAKE_S)
[22:05:01] [PASSED] 0xA782 (ALDERLAKE_S)
[22:05:01] [PASSED] 0xA783 (ALDERLAKE_S)
[22:05:01] [PASSED] 0xA788 (ALDERLAKE_S)
[22:05:01] [PASSED] 0xA789 (ALDERLAKE_S)
[22:05:01] [PASSED] 0xA78A (ALDERLAKE_S)
[22:05:01] [PASSED] 0xA78B (ALDERLAKE_S)
[22:05:01] [PASSED] 0x4905 (DG1)
[22:05:01] [PASSED] 0x4906 (DG1)
[22:05:01] [PASSED] 0x4907 (DG1)
[22:05:01] [PASSED] 0x4908 (DG1)
[22:05:01] [PASSED] 0x4909 (DG1)
[22:05:01] [PASSED] 0x56C0 (DG2)
[22:05:01] [PASSED] 0x56C2 (DG2)
[22:05:01] [PASSED] 0x56C1 (DG2)
[22:05:01] [PASSED] 0x7D51 (METEORLAKE)
[22:05:01] [PASSED] 0x7DD1 (METEORLAKE)
[22:05:01] [PASSED] 0x7D41 (METEORLAKE)
[22:05:01] [PASSED] 0x7D67 (METEORLAKE)
[22:05:01] [PASSED] 0xB640 (METEORLAKE)
[22:05:01] [PASSED] 0x56A0 (DG2)
[22:05:01] [PASSED] 0x56A1 (DG2)
[22:05:01] [PASSED] 0x56A2 (DG2)
[22:05:01] [PASSED] 0x56BE (DG2)
[22:05:01] [PASSED] 0x56BF (DG2)
[22:05:01] [PASSED] 0x5690 (DG2)
[22:05:01] [PASSED] 0x5691 (DG2)
[22:05:01] [PASSED] 0x5692 (DG2)
[22:05:01] [PASSED] 0x56A5 (DG2)
[22:05:01] [PASSED] 0x56A6 (DG2)
[22:05:01] [PASSED] 0x56B0 (DG2)
[22:05:01] [PASSED] 0x56B1 (DG2)
[22:05:01] [PASSED] 0x56BA (DG2)
[22:05:01] [PASSED] 0x56BB (DG2)
[22:05:01] [PASSED] 0x56BC (DG2)
[22:05:01] [PASSED] 0x56BD (DG2)
[22:05:01] [PASSED] 0x5693 (DG2)
[22:05:01] [PASSED] 0x5694 (DG2)
[22:05:01] [PASSED] 0x5695 (DG2)
[22:05:01] [PASSED] 0x56A3 (DG2)
[22:05:01] [PASSED] 0x56A4 (DG2)
[22:05:01] [PASSED] 0x56B2 (DG2)
[22:05:01] [PASSED] 0x56B3 (DG2)
[22:05:01] [PASSED] 0x5696 (DG2)
[22:05:01] [PASSED] 0x5697 (DG2)
[22:05:01] [PASSED] 0xB69 (PVC)
[22:05:01] [PASSED] 0xB6E (PVC)
[22:05:01] [PASSED] 0xBD4 (PVC)
[22:05:01] [PASSED] 0xBD5 (PVC)
[22:05:01] [PASSED] 0xBD6 (PVC)
[22:05:01] [PASSED] 0xBD7 (PVC)
[22:05:01] [PASSED] 0xBD8 (PVC)
[22:05:01] [PASSED] 0xBD9 (PVC)
[22:05:01] [PASSED] 0xBDA (PVC)
[22:05:01] [PASSED] 0xBDB (PVC)
[22:05:01] [PASSED] 0xBE0 (PVC)
[22:05:01] [PASSED] 0xBE1 (PVC)
[22:05:01] [PASSED] 0xBE5 (PVC)
[22:05:01] [PASSED] 0x7D40 (METEORLAKE)
[22:05:01] [PASSED] 0x7D45 (METEORLAKE)
[22:05:01] [PASSED] 0x7D55 (METEORLAKE)
[22:05:01] [PASSED] 0x7D60 (METEORLAKE)
[22:05:01] [PASSED] 0x7DD5 (METEORLAKE)
[22:05:01] [PASSED] 0x6420 (LUNARLAKE)
[22:05:01] [PASSED] 0x64A0 (LUNARLAKE)
[22:05:01] [PASSED] 0x64B0 (LUNARLAKE)
[22:05:01] [PASSED] 0xE202 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE209 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE20B (BATTLEMAGE)
[22:05:01] [PASSED] 0xE20C (BATTLEMAGE)
[22:05:01] [PASSED] 0xE20D (BATTLEMAGE)
[22:05:01] [PASSED] 0xE210 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE211 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE212 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE216 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE220 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE221 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE222 (BATTLEMAGE)
[22:05:01] [PASSED] 0xE223 (BATTLEMAGE)
[22:05:01] [PASSED] 0xB080 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB081 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB082 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB083 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB084 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB085 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB086 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB087 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB08F (PANTHERLAKE)
[22:05:01] [PASSED] 0xB090 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB0A0 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB0A1 (PANTHERLAKE)
[22:05:01] [PASSED] 0xB0B0 (PANTHERLAKE)
[22:05:01] [PASSED] 0xFD80 (PANTHERLAKE)
[22:05:01] [PASSED] 0xFD81 (PANTHERLAKE)
[22:05:01] [PASSED] 0xD740 (NOVALAKE_S)
[22:05:01] [PASSED] 0xD741 (NOVALAKE_S)
[22:05:01] [PASSED] 0xD742 (NOVALAKE_S)
[22:05:01] [PASSED] 0xD743 (NOVALAKE_S)
[22:05:01] [PASSED] 0xD745 (NOVALAKE_S)
[22:05:01] [PASSED] 0xD74A (NOVALAKE_S)
[22:05:01] [PASSED] 0xD74B (NOVALAKE_S)
[22:05:01] [PASSED] 0x674C (CRESCENTISLAND)
[22:05:01] [PASSED] 0x674D (CRESCENTISLAND)
[22:05:01] [PASSED] 0x674E (CRESCENTISLAND)
[22:05:01] [PASSED] 0x674F (CRESCENTISLAND)
[22:05:01] [PASSED] 0x6750 (CRESCENTISLAND)
[22:05:01] [PASSED] 0x6751 (CRESCENTISLAND)
[22:05:01] [PASSED] 0x6752 (CRESCENTISLAND)
[22:05:01] [PASSED] 0x6753 (CRESCENTISLAND)
[22:05:01] [PASSED] 0x6754 (CRESCENTISLAND)
[22:05:01] [PASSED] 0x6755 (CRESCENTISLAND)
[22:05:01] [PASSED] 0x6756 (CRESCENTISLAND)
[22:05:01] [PASSED] 0xD74F (NOVALAKE_P)
[22:05:01] [PASSED] 0xD750 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD751 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD752 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD753 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD754 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD755 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD756 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD757 (NOVALAKE_P)
[22:05:01] [PASSED] 0xD75F (NOVALAKE_P)
[22:05:01] =============== [PASSED] check_platform_desc ===============
[22:05:01] ===================== [PASSED] xe_pci ======================
[22:05:01] ============= xe_rtp_tables_test (5 subtests) ==============
[22:05:01] ================== xe_rtp_table_gt_test  ===================
[22:05:01] [PASSED] gt_was/14011060649
[22:05:01] [PASSED] gt_was/14011059788
[22:05:01] [PASSED] gt_was/14015795083
[22:05:01] [PASSED] gt_was/16021867713
[22:05:01] [PASSED] gt_was/14019449301
[22:05:01] [PASSED] gt_was/16028005424
[22:05:01] [PASSED] gt_was/14026578760
[22:05:01] [PASSED] gt_was/1409420604
[22:05:01] [PASSED] gt_was/1408615072
[22:05:01] [PASSED] gt_was/22010523718
[22:05:01] [PASSED] gt_was/14011006942
[22:05:01] [PASSED] gt_was/14014830051
[22:05:01] [PASSED] gt_was/18018781329
[22:05:01] [PASSED] gt_was/1509235366
[22:05:01] [PASSED] gt_was/18018781329
[22:05:01] [PASSED] gt_was/16016694945
[22:05:01] [PASSED] gt_was/14018575942
[22:05:01] [PASSED] gt_was/22016670082
[22:05:01] [PASSED] gt_was/22016670082
[22:05:01] [PASSED] gt_was/14017421178
[22:05:01] [PASSED] gt_was/16025250150
[22:05:01] [PASSED] gt_was/14021871409
[22:05:01] [PASSED] gt_was/16021865536
[22:05:01] [PASSED] gt_was/14021486841
[22:05:01] [PASSED] gt_was/14025160223
[22:05:01] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[22:05:01] [PASSED] gt_was/14025635424
[22:05:01] [PASSED] gt_was/16028005424
[22:05:01] ============== [PASSED] xe_rtp_table_gt_test ===============
[22:05:01] ================== xe_rtp_table_gt_test  ===================
[22:05:01] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[22:05:01] [PASSED] gt_tunings/Tuning: 32B Access Enable
[22:05:01] [PASSED] gt_tunings/Tuning: L3 cache
[22:05:01] [PASSED] gt_tunings/Tuning: L3 cache - media
[22:05:01] [PASSED] gt_tunings/Tuning: Compression Overfetch
[22:05:01] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[22:05:01] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[22:05:01] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[22:05:01] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[22:05:01] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[22:05:01] [PASSED] gt_tunings/Tuning: Stateless compression control
[22:05:01] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[22:05:01] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[22:05:01] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[22:05:01] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[22:05:01] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[22:05:01] ============== [PASSED] xe_rtp_table_gt_test ===============
[22:05:01] ================== xe_rtp_table_oob_test  ==================
[22:05:01] [PASSED] oob_was/1607983814
[22:05:01] [PASSED] oob_was/16010904313
[22:05:01] [PASSED] oob_was/18022495364
[22:05:01] [PASSED] oob_was/22012773006
[22:05:01] [PASSED] oob_was/14014475959
[22:05:01] [PASSED] oob_was/22011391025
[22:05:01] [PASSED] oob_was/22012727170
[22:05:01] [PASSED] oob_was/22012727685
[22:05:01] [PASSED] oob_was/22016596838
[22:05:01] [PASSED] oob_was/18020744125
[22:05:01] [PASSED] oob_was/1409600907
[22:05:01] [PASSED] oob_was/22014953428
[22:05:01] [PASSED] oob_was/16017236439
[22:05:01] [PASSED] oob_was/14019821291
[22:05:01] [PASSED] oob_was/14015076503
[22:05:01] [PASSED] oob_was/22016122933
[22:05:01] [PASSED] oob_was/14018913170
[22:05:01] [PASSED] oob_was/14018094691
[22:05:01] [PASSED] oob_was/18024947630
[22:05:01] [PASSED] oob_was/16022287689
[22:05:01] [PASSED] oob_was/13011645652
[22:05:01] [PASSED] oob_was/14022293748
[22:05:01] [PASSED] oob_was/22019794406
[22:05:01] [PASSED] oob_was/22019338487
[22:05:01] [PASSED] oob_was/16023588340
[22:05:01] [PASSED] oob_was/14019789679
[22:05:01] [PASSED] oob_was/14022866841
[22:05:01] [PASSED] oob_was/16021333562
[22:05:01] [PASSED] oob_was/14016712196
[22:05:01] [PASSED] oob_was/14015568240
[22:05:01] [PASSED] oob_was/18013179988
[22:05:01] [PASSED] oob_was/1508761755
[22:05:01] [PASSED] oob_was/16023105232
[22:05:01] [PASSED] oob_was/16026508708
[22:05:01] [PASSED] oob_was/14020001231
[22:05:01] [PASSED] oob_was/16023683509
[22:05:01] [PASSED] oob_was/14025515070
[22:05:01] [PASSED] oob_was/15015404425_disable
[22:05:01] [PASSED] oob_was/16026007364
[22:05:01] [PASSED] oob_was/14020316580
[22:05:01] [PASSED] oob_was/14025883347
[22:05:01] [PASSED] oob_was/16029380221
[22:05:01] [PASSED] oob_was/22022079272
[22:05:01] [PASSED] oob_was/16029897822
[22:05:01] [PASSED] oob_was/14026539277
[22:05:01] [PASSED] oob_was/14028564128
[22:05:01] [PASSED] oob_was/14027054324
[22:05:01] [PASSED] oob_was/14025941587
[22:05:01] [PASSED] oob_was/16030224309
[22:05:01] [PASSED] oob_was/14028709524
[22:05:01] [PASSED] oob_was/14028250015
[22:05:01] [PASSED] oob_was/16031259911
[22:05:01] [PASSED] oob_was/14028597154
[22:05:01] ============== [PASSED] xe_rtp_table_oob_test ==============
[22:05:01] ================ xe_rtp_table_dev_oob_test  ================
[22:05:01] [PASSED] device_oob_was/22010954014
[22:05:01] [PASSED] device_oob_was/15015404425
[22:05:01] [PASSED] device_oob_was/22019338487_display
[22:05:01] [PASSED] device_oob_was/14022085890
[22:05:01] [PASSED] device_oob_was/14026633728
[22:05:01] [PASSED] device_oob_was/14026746987
[22:05:01] [PASSED] device_oob_was/14026779378
[22:05:01] [PASSED] device_oob_was/14028586678
[22:05:01] [PASSED] device_oob_was/14028434957
[22:05:01] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[22:05:01] ========== xe_rtp_table_missing_upper_bound_test  ==========
[22:05:01] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[22:05:01] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[22:05:01] [PASSED] register_whitelist/1806527549
[22:05:01] [PASSED] register_whitelist/allow_read_ctx_timestamp
[22:05:01] [PASSED] register_whitelist/allow_read_queue_timestamp
[22:05:01] [PASSED] register_whitelist/16014440446
[22:05:01] [PASSED] register_whitelist/16017236439
[22:05:01] [PASSED] register_whitelist/16020183090
[22:05:01] [PASSED] register_whitelist/14024997852
[22:05:01] [PASSED] register_whitelist/14024997852
[22:05:01] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[22:05:01] =============== [PASSED] xe_rtp_tables_test ================
[22:05:01] =================== xe_rtp (3 subtests) ====================
[22:05:01] =================== xe_rtp_rules_tests  ====================
[22:05:01] [PASSED] no
[22:05:01] [PASSED] yes
[22:05:01] [PASSED] no-and-no
[22:05:01] [PASSED] no-and-yes
[22:05:01] [PASSED] yes-and-no
[22:05:01] [PASSED] yes-and-yes
[22:05:01] [PASSED] no-or-no
[22:05:01] [PASSED] no-or-yes
[22:05:01] [PASSED] yes-or-no
[22:05:01] [PASSED] yes-or-yes
[22:05:01] [PASSED] no-yes-or-yes-no
[22:05:01] [PASSED] no-yes-or-yes-yes
[22:05:01] [PASSED] yes-yes-or-no-yes
[22:05:01] [PASSED] yes-yes-or-yes-yes
[22:05:01] [PASSED] no-no-or-yes-or-no
[22:05:01] [PASSED] or
[22:05:01] [PASSED] or-yes
[22:05:01] [PASSED] or-no
[22:05:01] [PASSED] yes-or
[22:05:01] [PASSED] no-or
[22:05:01] [PASSED] no-or-or-yes
[22:05:01] [PASSED] yes-or-or-no
[22:05:01] [PASSED] no-or-or-no
[22:05:01] [PASSED] missing-context-engine-class
[22:05:01] [PASSED] missing-context-engine-class-or-yes
[22:05:01] [PASSED] missing-context-engine-class-or-or-yes
[22:05:01] =============== [PASSED] xe_rtp_rules_tests ================
[22:05:01] =============== xe_rtp_process_to_sr_tests  ================
[22:05:01] [PASSED] coalesce-same-reg
[22:05:01] [PASSED] coalesce-same-reg-literal-and-func
[22:05:01] [PASSED] no-match-no-add
[22:05:01] [PASSED] two-regs-two-entries
[22:05:01] [PASSED] clr-one-set-other
[22:05:01] [PASSED] set-field
[22:05:01] [PASSED] conflict-duplicate
[22:05:01] [PASSED] conflict-not-disjoint
[22:05:01] [PASSED] conflict-not-disjoint-literal-and-func
[22:05:01] [PASSED] conflict-reg-type
[22:05:01] [PASSED] bad-mcr-reg-forced-to-regular
[22:05:01] [PASSED] bad-regular-reg-forced-to-mcr
[22:05:01] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[22:05:01] ================== xe_rtp_process_tests  ===================
[22:05:01] [PASSED] active1
[22:05:01] [PASSED] active2
[22:05:01] [PASSED] active-inactive
[22:05:01] [PASSED] inactive-active
[22:05:01] [PASSED] inactive-active-inactive
[22:05:01] [PASSED] inactive-inactive-inactive
[22:05:01] ============== [PASSED] xe_rtp_process_tests ===============
[22:05:01] ===================== [PASSED] xe_rtp ======================
[22:05:01] ==================== xe_wa (1 subtest) =====================
[22:05:01] ======================== xe_wa_gt  =========================
[22:05:01] [PASSED] TIGERLAKE B0
[22:05:01] [PASSED] DG1 A0
[22:05:01] [PASSED] DG1 B0
[22:05:01] [PASSED] ALDERLAKE_S A0
[22:05:01] [PASSED] ALDERLAKE_S B0
[22:05:01] [PASSED] ALDERLAKE_S C0
[22:05:01] [PASSED] ALDERLAKE_S D0
[22:05:01] [PASSED] ALDERLAKE_P A0
[22:05:01] [PASSED] ALDERLAKE_P B0
[22:05:01] [PASSED] ALDERLAKE_P C0
[22:05:01] [PASSED] ALDERLAKE_S RPLS D0
[22:05:01] [PASSED] ALDERLAKE_P RPLU E0
[22:05:01] [PASSED] DG2 G10 C0
[22:05:01] [PASSED] DG2 G11 B1
[22:05:01] [PASSED] DG2 G12 A1
[22:05:01] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[22:05:01] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[22:05:01] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[22:05:01] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[22:05:01] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[22:05:01] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[22:05:01] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[22:05:01] ==================== [PASSED] xe_wa_gt =====================
[22:05:01] ====================== [PASSED] xe_wa ======================
[22:05:01] ============================================================
[22:05:01] Testing complete. Ran 870 tests: passed: 841, skipped: 29
[22:05:01] Elapsed time: 41.561s total, 2.583s configuring, 38.196s building, 0.749s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[22:05:01] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[22:05:04] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[22:05:29] Starting KUnit Kernel (1/1)...
[22:05:29] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[22:05:29] ============ drm_test_pick_cmdline (2 subtests) ============
[22:05:29] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[22:05:29] =============== drm_test_pick_cmdline_named  ===============
[22:05:29] [PASSED] NTSC
[22:05:29] [PASSED] NTSC-J
[22:05:29] [PASSED] PAL
[22:05:29] [PASSED] PAL-M
[22:05:29] =========== [PASSED] drm_test_pick_cmdline_named ===========
[22:05:29] ============== [PASSED] drm_test_pick_cmdline ==============
[22:05:29] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[22:05:29] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[22:05:29] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[22:05:29] =========== drm_validate_clone_mode (2 subtests) ===========
[22:05:29] ============== drm_test_check_in_clone_mode  ===============
[22:05:29] [PASSED] in_clone_mode
[22:05:29] [PASSED] not_in_clone_mode
[22:05:29] ========== [PASSED] drm_test_check_in_clone_mode ===========
[22:05:29] =============== drm_test_check_valid_clones  ===============
[22:05:29] [PASSED] not_in_clone_mode
[22:05:29] [PASSED] valid_clone
[22:05:29] [PASSED] invalid_clone
[22:05:29] =========== [PASSED] drm_test_check_valid_clones ===========
[22:05:29] ============= [PASSED] drm_validate_clone_mode =============
[22:05:29] ============= drm_validate_modeset (1 subtest) =============
[22:05:29] [PASSED] drm_test_check_connector_changed_modeset
[22:05:29] ============== [PASSED] drm_validate_modeset ===============
[22:05:29] ====== drm_test_bridge_get_current_state (1 subtest) =======
[22:05:29] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[22:05:29] ======== [PASSED] drm_test_bridge_get_current_state ========
[22:05:29] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[22:05:29] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[22:05:29] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[22:05:29] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[22:05:29] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[22:05:29] ============== drm_bridge_alloc (2 subtests) ===============
[22:05:29] [PASSED] drm_test_drm_bridge_alloc_basic
[22:05:29] [PASSED] drm_test_drm_bridge_alloc_get_put
[22:05:29] ================ [PASSED] drm_bridge_alloc =================
[22:05:29] ============= drm_bridge_bus_fmt (5 subtests) ==============
[22:05:29] [PASSED] drm_test_bridge_rgb_yuv_rgb
[22:05:29] [PASSED] drm_test_bridge_must_convert_to_yuv444
[22:05:29] [PASSED] drm_test_bridge_hdmi_auto_rgb
[22:05:29] [PASSED] drm_test_bridge_auto_first
[22:05:29] [PASSED] drm_test_bridge_rgb_yuv_no_path
[22:05:29] =============== [PASSED] drm_bridge_bus_fmt ================
[22:05:29] ============= drm_cmdline_parser (40 subtests) =============
[22:05:29] [PASSED] drm_test_cmdline_force_d_only
[22:05:29] [PASSED] drm_test_cmdline_force_D_only_dvi
[22:05:29] [PASSED] drm_test_cmdline_force_D_only_hdmi
[22:05:29] [PASSED] drm_test_cmdline_force_D_only_not_digital
[22:05:29] [PASSED] drm_test_cmdline_force_e_only
[22:05:29] [PASSED] drm_test_cmdline_res
[22:05:29] [PASSED] drm_test_cmdline_res_vesa
[22:05:29] [PASSED] drm_test_cmdline_res_vesa_rblank
[22:05:29] [PASSED] drm_test_cmdline_res_rblank
[22:05:29] [PASSED] drm_test_cmdline_res_bpp
[22:05:29] [PASSED] drm_test_cmdline_res_refresh
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[22:05:29] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[22:05:29] [PASSED] drm_test_cmdline_res_margins_force_on
[22:05:29] [PASSED] drm_test_cmdline_res_vesa_margins
[22:05:29] [PASSED] drm_test_cmdline_name
[22:05:29] [PASSED] drm_test_cmdline_name_bpp
[22:05:29] [PASSED] drm_test_cmdline_name_option
[22:05:29] [PASSED] drm_test_cmdline_name_bpp_option
[22:05:29] [PASSED] drm_test_cmdline_rotate_0
[22:05:29] [PASSED] drm_test_cmdline_rotate_90
[22:05:29] [PASSED] drm_test_cmdline_rotate_180
[22:05:29] [PASSED] drm_test_cmdline_rotate_270
[22:05:29] [PASSED] drm_test_cmdline_hmirror
[22:05:29] [PASSED] drm_test_cmdline_vmirror
[22:05:29] [PASSED] drm_test_cmdline_margin_options
[22:05:29] [PASSED] drm_test_cmdline_multiple_options
[22:05:29] [PASSED] drm_test_cmdline_bpp_extra_and_option
[22:05:29] [PASSED] drm_test_cmdline_extra_and_option
[22:05:29] [PASSED] drm_test_cmdline_freestanding_options
[22:05:29] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[22:05:29] [PASSED] drm_test_cmdline_panel_orientation
[22:05:29] ================ drm_test_cmdline_invalid  =================
[22:05:29] [PASSED] margin_only
[22:05:29] [PASSED] interlace_only
[22:05:29] [PASSED] res_missing_x
[22:05:29] [PASSED] res_missing_y
[22:05:29] [PASSED] res_bad_y
[22:05:29] [PASSED] res_missing_y_bpp
[22:05:29] [PASSED] res_bad_bpp
[22:05:29] [PASSED] res_bad_refresh
[22:05:29] [PASSED] res_bpp_refresh_force_on_off
[22:05:29] [PASSED] res_invalid_mode
[22:05:29] [PASSED] res_bpp_wrong_place_mode
[22:05:29] [PASSED] name_bpp_refresh
[22:05:29] [PASSED] name_refresh
[22:05:29] [PASSED] name_refresh_wrong_mode
[22:05:29] [PASSED] name_refresh_invalid_mode
[22:05:29] [PASSED] rotate_multiple
[22:05:29] [PASSED] rotate_invalid_val
[22:05:29] [PASSED] rotate_truncated
[22:05:29] [PASSED] invalid_option
[22:05:29] [PASSED] invalid_tv_option
[22:05:29] [PASSED] truncated_tv_option
[22:05:29] ============ [PASSED] drm_test_cmdline_invalid =============
[22:05:29] =============== drm_test_cmdline_tv_options  ===============
[22:05:29] [PASSED] NTSC
[22:05:29] [PASSED] NTSC_443
[22:05:29] [PASSED] NTSC_J
[22:05:29] [PASSED] PAL
[22:05:29] [PASSED] PAL_M
[22:05:29] [PASSED] PAL_N
[22:05:29] [PASSED] SECAM
[22:05:29] [PASSED] MONO_525
[22:05:29] [PASSED] MONO_625
[22:05:29] =========== [PASSED] drm_test_cmdline_tv_options ===========
[22:05:29] =============== [PASSED] drm_cmdline_parser ================
[22:05:29] ========== drmm_connector_hdmi_init (20 subtests) ==========
[22:05:29] [PASSED] drm_test_connector_hdmi_init_valid
[22:05:29] [PASSED] drm_test_connector_hdmi_init_bpc_8
[22:05:29] [PASSED] drm_test_connector_hdmi_init_bpc_10
[22:05:29] [PASSED] drm_test_connector_hdmi_init_bpc_12
[22:05:29] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[22:05:29] [PASSED] drm_test_connector_hdmi_init_bpc_null
[22:05:29] [PASSED] drm_test_connector_hdmi_init_formats_empty
[22:05:29] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[22:05:29] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[22:05:29] [PASSED] supported_formats=0x9 yuv420_allowed=1
[22:05:29] [PASSED] supported_formats=0x9 yuv420_allowed=0
[22:05:29] [PASSED] supported_formats=0x5 yuv420_allowed=1
[22:05:29] [PASSED] supported_formats=0x5 yuv420_allowed=0
[22:05:29] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[22:05:29] [PASSED] drm_test_connector_hdmi_init_null_ddc
[22:05:29] [PASSED] drm_test_connector_hdmi_init_null_product
[22:05:29] [PASSED] drm_test_connector_hdmi_init_null_vendor
[22:05:29] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[22:05:29] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[22:05:29] [PASSED] drm_test_connector_hdmi_init_product_valid
[22:05:29] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[22:05:29] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[22:05:29] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[22:05:29] ========= drm_test_connector_hdmi_init_type_valid  =========
[22:05:29] [PASSED] HDMI-A
[22:05:29] [PASSED] HDMI-B
[22:05:29] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[22:05:29] ======== drm_test_connector_hdmi_init_type_invalid  ========
[22:05:29] [PASSED] Unknown
[22:05:29] [PASSED] VGA
[22:05:29] [PASSED] DVI-I
[22:05:29] [PASSED] DVI-D
[22:05:29] [PASSED] DVI-A
[22:05:29] [PASSED] Composite
[22:05:29] [PASSED] SVIDEO
[22:05:29] [PASSED] LVDS
[22:05:29] [PASSED] Component
[22:05:29] [PASSED] DIN
[22:05:29] [PASSED] DP
[22:05:29] [PASSED] TV
[22:05:29] [PASSED] eDP
[22:05:29] [PASSED] Virtual
[22:05:29] [PASSED] DSI
[22:05:29] [PASSED] DPI
[22:05:29] [PASSED] Writeback
[22:05:29] [PASSED] SPI
[22:05:29] [PASSED] USB
[22:05:29] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[22:05:29] ============ [PASSED] drmm_connector_hdmi_init =============
[22:05:29] ============= drmm_connector_init (3 subtests) =============
[22:05:29] [PASSED] drm_test_drmm_connector_init
[22:05:29] [PASSED] drm_test_drmm_connector_init_null_ddc
[22:05:29] ========= drm_test_drmm_connector_init_type_valid  =========
[22:05:29] [PASSED] Unknown
[22:05:29] [PASSED] VGA
[22:05:29] [PASSED] DVI-I
[22:05:29] [PASSED] DVI-D
[22:05:29] [PASSED] DVI-A
[22:05:29] [PASSED] Composite
[22:05:29] [PASSED] SVIDEO
[22:05:29] [PASSED] LVDS
[22:05:29] [PASSED] Component
[22:05:29] [PASSED] DIN
[22:05:29] [PASSED] DP
[22:05:29] [PASSED] HDMI-A
[22:05:29] [PASSED] HDMI-B
[22:05:29] [PASSED] TV
[22:05:29] [PASSED] eDP
[22:05:29] [PASSED] Virtual
[22:05:29] [PASSED] DSI
[22:05:29] [PASSED] DPI
[22:05:29] [PASSED] Writeback
[22:05:29] [PASSED] SPI
[22:05:29] [PASSED] USB
[22:05:29] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[22:05:29] =============== [PASSED] drmm_connector_init ===============
[22:05:29] ========= drm_connector_dynamic_init (6 subtests) ==========
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_init
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_init_properties
[22:05:29] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[22:05:29] [PASSED] Unknown
[22:05:29] [PASSED] VGA
[22:05:29] [PASSED] DVI-I
[22:05:29] [PASSED] DVI-D
[22:05:29] [PASSED] DVI-A
[22:05:29] [PASSED] Composite
[22:05:29] [PASSED] SVIDEO
[22:05:29] [PASSED] LVDS
[22:05:29] [PASSED] Component
[22:05:29] [PASSED] DIN
[22:05:29] [PASSED] DP
[22:05:29] [PASSED] HDMI-A
[22:05:29] [PASSED] HDMI-B
[22:05:29] [PASSED] TV
[22:05:29] [PASSED] eDP
[22:05:29] [PASSED] Virtual
[22:05:29] [PASSED] DSI
[22:05:29] [PASSED] DPI
[22:05:29] [PASSED] Writeback
[22:05:29] [PASSED] SPI
[22:05:29] [PASSED] USB
[22:05:29] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[22:05:29] ======== drm_test_drm_connector_dynamic_init_name  =========
[22:05:29] [PASSED] Unknown
[22:05:29] [PASSED] VGA
[22:05:29] [PASSED] DVI-I
[22:05:29] [PASSED] DVI-D
[22:05:29] [PASSED] DVI-A
[22:05:29] [PASSED] Composite
[22:05:29] [PASSED] SVIDEO
[22:05:29] [PASSED] LVDS
[22:05:29] [PASSED] Component
[22:05:29] [PASSED] DIN
[22:05:29] [PASSED] DP
[22:05:29] [PASSED] HDMI-A
[22:05:29] [PASSED] HDMI-B
[22:05:29] [PASSED] TV
[22:05:29] [PASSED] eDP
[22:05:29] [PASSED] Virtual
[22:05:29] [PASSED] DSI
[22:05:29] [PASSED] DPI
[22:05:29] [PASSED] Writeback
[22:05:29] [PASSED] SPI
[22:05:29] [PASSED] USB
[22:05:29] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[22:05:29] =========== [PASSED] drm_connector_dynamic_init ============
[22:05:29] ==== drm_connector_dynamic_register_early (4 subtests) =====
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[22:05:29] ====== [PASSED] drm_connector_dynamic_register_early =======
[22:05:29] ======= drm_connector_dynamic_register (7 subtests) ========
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[22:05:29] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[22:05:29] ========= [PASSED] drm_connector_dynamic_register ==========
[22:05:29] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[22:05:29] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[22:05:29] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[22:05:29] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[22:05:29] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[22:05:29] ========== drm_test_get_tv_mode_from_name_valid  ===========
[22:05:29] [PASSED] NTSC
[22:05:29] [PASSED] NTSC-443
[22:05:29] [PASSED] NTSC-J
[22:05:29] [PASSED] PAL
[22:05:29] [PASSED] PAL-M
[22:05:29] [PASSED] PAL-N
[22:05:29] [PASSED] SECAM
[22:05:29] [PASSED] Mono
[22:05:29] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[22:05:29] [PASSED] drm_test_get_tv_mode_from_name_truncated
[22:05:29] ============ [PASSED] drm_get_tv_mode_from_name ============
[22:05:29] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[22:05:29] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[22:05:29] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[22:05:29] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[22:05:29] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[22:05:29] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[22:05:29] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[22:05:29] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[22:05:29] [PASSED] VIC 96
[22:05:29] [PASSED] VIC 97
[22:05:29] [PASSED] VIC 101
[22:05:29] [PASSED] VIC 102
[22:05:29] [PASSED] VIC 106
[22:05:29] [PASSED] VIC 107
[22:05:29] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[22:05:29] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[22:05:29] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[22:05:29] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[22:05:29] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[22:05:29] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[22:05:29] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[22:05:29] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[22:05:29] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[22:05:29] [PASSED] Automatic
[22:05:29] [PASSED] Full
[22:05:29] [PASSED] Limited 16:235
[22:05:29] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[22:05:29] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[22:05:29] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[22:05:29] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[22:05:29] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[22:05:29] [PASSED] RGB
[22:05:29] [PASSED] YUV 4:2:0
[22:05:29] [PASSED] YUV 4:2:2
[22:05:29] [PASSED] YUV 4:4:4
[22:05:29] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[22:05:29] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[22:05:29] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[22:05:29] ============= drm_damage_helper (21 subtests) ==============
[22:05:29] [PASSED] drm_test_damage_iter_no_damage
[22:05:29] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[22:05:29] [PASSED] drm_test_damage_iter_no_damage_src_moved
[22:05:29] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[22:05:29] [PASSED] drm_test_damage_iter_no_damage_not_visible
[22:05:29] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[22:05:29] [PASSED] drm_test_damage_iter_no_damage_no_fb
[22:05:29] [PASSED] drm_test_damage_iter_simple_damage
[22:05:29] [PASSED] drm_test_damage_iter_single_damage
[22:05:29] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[22:05:29] [PASSED] drm_test_damage_iter_single_damage_outside_src
[22:05:29] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[22:05:29] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[22:05:29] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[22:05:29] [PASSED] drm_test_damage_iter_single_damage_src_moved
[22:05:29] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[22:05:29] [PASSED] drm_test_damage_iter_damage
[22:05:29] [PASSED] drm_test_damage_iter_damage_one_intersect
[22:05:29] [PASSED] drm_test_damage_iter_damage_one_outside
[22:05:29] [PASSED] drm_test_damage_iter_damage_src_moved
[22:05:29] [PASSED] drm_test_damage_iter_damage_not_visible
[22:05:29] ================ [PASSED] drm_damage_helper ================
[22:05:29] ============== drm_dp_mst_helper (3 subtests) ==============
[22:05:29] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[22:05:29] [PASSED] Clock 154000 BPP 30 DSC disabled
[22:05:29] [PASSED] Clock 234000 BPP 30 DSC disabled
[22:05:29] [PASSED] Clock 297000 BPP 24 DSC disabled
[22:05:29] [PASSED] Clock 332880 BPP 24 DSC enabled
[22:05:29] [PASSED] Clock 324540 BPP 24 DSC enabled
[22:05:29] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[22:05:29] ============== drm_test_dp_mst_calc_pbn_div  ===============
[22:05:29] [PASSED] Link rate 2000000 lane count 4
[22:05:29] [PASSED] Link rate 2000000 lane count 2
[22:05:29] [PASSED] Link rate 2000000 lane count 1
[22:05:29] [PASSED] Link rate 1350000 lane count 4
[22:05:29] [PASSED] Link rate 1350000 lane count 2
[22:05:29] [PASSED] Link rate 1350000 lane count 1
[22:05:29] [PASSED] Link rate 1000000 lane count 4
[22:05:29] [PASSED] Link rate 1000000 lane count 2
[22:05:29] [PASSED] Link rate 1000000 lane count 1
[22:05:29] [PASSED] Link rate 810000 lane count 4
[22:05:29] [PASSED] Link rate 810000 lane count 2
[22:05:29] [PASSED] Link rate 810000 lane count 1
[22:05:29] [PASSED] Link rate 540000 lane count 4
[22:05:29] [PASSED] Link rate 540000 lane count 2
[22:05:29] [PASSED] Link rate 540000 lane count 1
[22:05:29] [PASSED] Link rate 270000 lane count 4
[22:05:29] [PASSED] Link rate 270000 lane count 2
[22:05:29] [PASSED] Link rate 270000 lane count 1
[22:05:29] [PASSED] Link rate 162000 lane count 4
[22:05:29] [PASSED] Link rate 162000 lane count 2
[22:05:29] [PASSED] Link rate 162000 lane count 1
[22:05:29] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[22:05:29] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[22:05:29] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[22:05:29] [PASSED] DP_POWER_UP_PHY with port number
[22:05:29] [PASSED] DP_POWER_DOWN_PHY with port number
[22:05:29] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[22:05:29] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[22:05:29] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[22:05:29] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[22:05:29] [PASSED] DP_QUERY_PAYLOAD with port number
[22:05:29] [PASSED] DP_QUERY_PAYLOAD with VCPI
[22:05:29] [PASSED] DP_REMOTE_DPCD_READ with port number
[22:05:29] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[22:05:29] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[22:05:29] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[22:05:29] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[22:05:29] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[22:05:29] [PASSED] DP_REMOTE_I2C_READ with port number
[22:05:29] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[22:05:29] [PASSED] DP_REMOTE_I2C_READ with transactions array
[22:05:29] [PASSED] DP_REMOTE_I2C_WRITE with port number
[22:05:29] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[22:05:29] [PASSED] DP_REMOTE_I2C_WRITE with data array
[22:05:29] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[22:05:29] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[22:05:29] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[22:05:29] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[22:05:29] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[22:05:29] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[22:05:29] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[22:05:29] ================ [PASSED] drm_dp_mst_helper ================
[22:05:29] ================== drm_exec (7 subtests) ===================
[22:05:29] [PASSED] sanitycheck
[22:05:29] [PASSED] test_lock
[22:05:29] [PASSED] test_lock_unlock
[22:05:29] [PASSED] test_duplicates
[22:05:29] [PASSED] test_prepare
[22:05:29] [PASSED] test_prepare_array
[22:05:29] [PASSED] test_multiple_loops
[22:05:29] ==================== [PASSED] drm_exec =====================
[22:05:29] =========== drm_format_helper_test (17 subtests) ===========
[22:05:29] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[22:05:29] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[22:05:29] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[22:05:29] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[22:05:29] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[22:05:29] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[22:05:29] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[22:05:29] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[22:05:29] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[22:05:29] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[22:05:29] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[22:05:29] ============== drm_test_fb_xrgb8888_to_mono  ===============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[22:05:29] ==================== drm_test_fb_swab  =====================
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ================ [PASSED] drm_test_fb_swab =================
[22:05:29] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[22:05:29] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[22:05:29] [PASSED] single_pixel_source_buffer
[22:05:29] [PASSED] single_pixel_clip_rectangle
[22:05:29] [PASSED] well_known_colors
[22:05:29] [PASSED] destination_pitch
[22:05:29] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[22:05:29] ================= drm_test_fb_clip_offset  =================
[22:05:29] [PASSED] pass through
[22:05:29] [PASSED] horizontal offset
[22:05:29] [PASSED] vertical offset
[22:05:29] [PASSED] horizontal and vertical offset
[22:05:29] [PASSED] horizontal offset (custom pitch)
[22:05:29] [PASSED] vertical offset (custom pitch)
[22:05:29] [PASSED] horizontal and vertical offset (custom pitch)
[22:05:29] ============= [PASSED] drm_test_fb_clip_offset =============
[22:05:29] =================== drm_test_fb_memcpy  ====================
[22:05:29] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[22:05:29] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[22:05:29] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[22:05:29] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[22:05:29] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[22:05:29] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[22:05:29] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[22:05:29] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[22:05:29] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[22:05:29] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[22:05:29] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[22:05:29] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[22:05:29] =============== [PASSED] drm_test_fb_memcpy ================
[22:05:29] ============= [PASSED] drm_format_helper_test ==============
[22:05:29] ================= drm_format (18 subtests) =================
[22:05:29] [PASSED] drm_test_format_block_width_invalid
[22:05:29] [PASSED] drm_test_format_block_width_one_plane
[22:05:29] [PASSED] drm_test_format_block_width_two_plane
[22:05:29] [PASSED] drm_test_format_block_width_three_plane
[22:05:29] [PASSED] drm_test_format_block_width_tiled
[22:05:29] [PASSED] drm_test_format_block_height_invalid
[22:05:29] [PASSED] drm_test_format_block_height_one_plane
[22:05:29] [PASSED] drm_test_format_block_height_two_plane
[22:05:29] [PASSED] drm_test_format_block_height_three_plane
[22:05:29] [PASSED] drm_test_format_block_height_tiled
[22:05:29] [PASSED] drm_test_format_min_pitch_invalid
[22:05:29] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[22:05:29] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[22:05:29] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[22:05:29] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[22:05:29] [PASSED] drm_test_format_min_pitch_two_plane
[22:05:29] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[22:05:29] [PASSED] drm_test_format_min_pitch_tiled
[22:05:29] =================== [PASSED] drm_format ====================
[22:05:29] ============== drm_framebuffer (10 subtests) ===============
[22:05:29] ========== drm_test_framebuffer_check_src_coords  ==========
[22:05:29] [PASSED] Success: source fits into fb
[22:05:29] [PASSED] Fail: overflowing fb with x-axis coordinate
[22:05:29] [PASSED] Fail: overflowing fb with y-axis coordinate
[22:05:29] [PASSED] Fail: overflowing fb with source width
[22:05:29] [PASSED] Fail: overflowing fb with source height
[22:05:29] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[22:05:29] [PASSED] drm_test_framebuffer_cleanup
[22:05:29] =============== drm_test_framebuffer_create  ===============
[22:05:29] [PASSED] ABGR8888 normal sizes
[22:05:29] [PASSED] ABGR8888 max sizes
[22:05:29] [PASSED] ABGR8888 pitch greater than min required
[22:05:29] [PASSED] ABGR8888 pitch less than min required
[22:05:29] [PASSED] ABGR8888 Invalid width
[22:05:29] [PASSED] ABGR8888 Invalid buffer handle
[22:05:29] [PASSED] No pixel format
[22:05:29] [PASSED] ABGR8888 Width 0
[22:05:29] [PASSED] ABGR8888 Height 0
[22:05:29] [PASSED] ABGR8888 Out of bound height * pitch combination
[22:05:29] [PASSED] ABGR8888 Large buffer offset
[22:05:29] [PASSED] ABGR8888 Buffer offset for inexistent plane
[22:05:29] [PASSED] ABGR8888 Invalid flag
[22:05:29] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[22:05:29] [PASSED] ABGR8888 Valid buffer modifier
[22:05:29] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[22:05:29] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[22:05:29] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[22:05:29] [PASSED] NV12 Normal sizes
[22:05:29] [PASSED] NV12 Max sizes
[22:05:29] [PASSED] NV12 Invalid pitch
[22:05:29] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[22:05:29] [PASSED] NV12 different  modifier per-plane
[22:05:29] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[22:05:29] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[22:05:29] [PASSED] NV12 Modifier for inexistent plane
[22:05:29] [PASSED] NV12 Handle for inexistent plane
[22:05:29] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[22:05:29] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[22:05:29] [PASSED] YVU420 Normal sizes
[22:05:29] [PASSED] YVU420 Max sizes
[22:05:29] [PASSED] YVU420 Invalid pitch
[22:05:29] [PASSED] YVU420 Different pitches
[22:05:29] [PASSED] YVU420 Different buffer offsets/pitches
[22:05:29] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[22:05:29] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[22:05:29] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[22:05:29] [PASSED] YVU420 Valid modifier
[22:05:29] [PASSED] YVU420 Different modifiers per plane
[22:05:29] [PASSED] YVU420 Modifier for inexistent plane
[22:05:29] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[22:05:29] [PASSED] X0L2 Normal sizes
[22:05:29] [PASSED] X0L2 Max sizes
[22:05:29] [PASSED] X0L2 Invalid pitch
[22:05:29] [PASSED] X0L2 Pitch greater than minimum required
[22:05:29] [PASSED] X0L2 Handle for inexistent plane
[22:05:29] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[22:05:29] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[22:05:29] [PASSED] X0L2 Valid modifier
[22:05:29] [PASSED] X0L2 Modifier for inexistent plane
[22:05:29] =========== [PASSED] drm_test_framebuffer_create ===========
[22:05:29] [PASSED] drm_test_framebuffer_free
[22:05:29] [PASSED] drm_test_framebuffer_init
[22:05:29] [PASSED] drm_test_framebuffer_init_bad_format
[22:05:29] [PASSED] drm_test_framebuffer_init_dev_mismatch
[22:05:29] [PASSED] drm_test_framebuffer_lookup
[22:05:29] [PASSED] drm_test_framebuffer_lookup_inexistent
[22:05:29] [PASSED] drm_test_framebuffer_modifiers_not_supported
[22:05:29] ================= [PASSED] drm_framebuffer =================
[22:05:29] ================ drm_gem_shmem (8 subtests) ================
[22:05:29] [PASSED] drm_gem_shmem_test_obj_create
[22:05:29] [PASSED] drm_gem_shmem_test_obj_create_private
[22:05:29] [PASSED] drm_gem_shmem_test_pin_pages
[22:05:29] [PASSED] drm_gem_shmem_test_vmap
[22:05:29] [PASSED] drm_gem_shmem_test_get_sg_table
[22:05:29] [PASSED] drm_gem_shmem_test_get_pages_sgt
[22:05:29] [PASSED] drm_gem_shmem_test_madvise
[22:05:29] [PASSED] drm_gem_shmem_test_purge
[22:05:29] ================== [PASSED] drm_gem_shmem ==================
[22:05:29] === drm_atomic_helper_connector_hdmi_check (29 subtests) ===
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[22:05:29] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[22:05:29] [PASSED] Automatic
[22:05:29] [PASSED] Full
[22:05:29] [PASSED] Limited 16:235
[22:05:29] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[22:05:29] [PASSED] drm_test_check_disable_connector
[22:05:29] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[22:05:29] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[22:05:29] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[22:05:29] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[22:05:29] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[22:05:29] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[22:05:29] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[22:05:29] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[22:05:29] [PASSED] drm_test_check_output_bpc_dvi
[22:05:29] [PASSED] drm_test_check_output_bpc_format_vic_1
[22:05:29] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[22:05:29] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[22:05:29] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[22:05:29] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[22:05:29] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[22:05:29] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[22:05:29] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[22:05:29] ============ drm_test_check_hdmi_color_format  =============
[22:05:29] [PASSED] AUTO -> RGB
[22:05:29] [PASSED] YCBCR422 -> YUV422
[22:05:29] [PASSED] YCBCR420 -> YUV420
[22:05:29] [PASSED] YCBCR444 -> YUV444
[22:05:29] [PASSED] RGB -> RGB
[22:05:29] ======== [PASSED] drm_test_check_hdmi_color_format =========
[22:05:29] ======== drm_test_check_hdmi_color_format_420_only  ========
[22:05:29] [PASSED] RGB should fail
[22:05:29] [PASSED] YUV444 should fail
[22:05:29] [PASSED] YUV422 should fail
[22:05:29] [PASSED] YUV420 should work
[22:05:29] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[22:05:29] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[22:05:29] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[22:05:29] [PASSED] drm_test_check_broadcast_rgb_value
[22:05:29] [PASSED] drm_test_check_bpc_8_value
[22:05:29] [PASSED] drm_test_check_bpc_10_value
[22:05:29] [PASSED] drm_test_check_bpc_12_value
[22:05:29] [PASSED] drm_test_check_format_value
[22:05:29] [PASSED] drm_test_check_tmds_char_value
[22:05:29] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[22:05:29] = drm_atomic_helper_connector_hdmi_mode_valid (7 subtests) =
[22:05:29] [PASSED] drm_test_check_mode_valid
[22:05:29] [PASSED] drm_test_check_mode_valid_reject
[22:05:29] [PASSED] drm_test_check_mode_valid_reject_rate
[22:05:29] [PASSED] drm_test_check_mode_valid_reject_max_clock
[22:05:29] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[22:05:29] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[22:05:29] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[22:05:29] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[22:05:29] = drm_atomic_helper_connector_hdmi_infoframes (5 subtests) =
[22:05:29] [PASSED] drm_test_check_infoframes
[22:05:29] [PASSED] drm_test_check_reject_avi_infoframe
[22:05:29] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[22:05:29] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[22:05:29] [PASSED] drm_test_check_reject_audio_infoframe
[22:05:29] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[22:05:29] ================= drm_managed (2 subtests) =================
[22:05:29] [PASSED] drm_test_managed_release_action
[22:05:29] [PASSED] drm_test_managed_run_action
[22:05:29] =================== [PASSED] drm_managed ===================
[22:05:29] =================== drm_mm (6 subtests) ====================
[22:05:29] [PASSED] drm_test_mm_init
[22:05:29] [PASSED] drm_test_mm_debug
[22:05:29] [PASSED] drm_test_mm_align32
[22:05:29] [PASSED] drm_test_mm_align64
[22:05:29] [PASSED] drm_test_mm_lowest
[22:05:29] [PASSED] drm_test_mm_highest
[22:05:29] ===================== [PASSED] drm_mm ======================
[22:05:29] ============= drm_modes_analog_tv (5 subtests) =============
[22:05:29] [PASSED] drm_test_modes_analog_tv_mono_576i
[22:05:29] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[22:05:29] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[22:05:29] [PASSED] drm_test_modes_analog_tv_pal_576i
[22:05:29] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[22:05:29] =============== [PASSED] drm_modes_analog_tv ===============
[22:05:29] ============== drm_panic_helper (3 subtests) ===============
[22:05:29] ============= drm_test_panic_screen_user_map  ==============
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[22:05:29] ========= [PASSED] drm_test_panic_screen_user_map ==========
[22:05:29] ============= drm_test_panic_screen_user_page  =============
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[22:05:29] ========= [PASSED] drm_test_panic_screen_user_page =========
[22:05:29] ========== drm_test_panic_screen_user_set_pixel  ===========
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[22:05:29] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[22:05:29] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[22:05:29] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[22:05:29] ================ [PASSED] drm_panic_helper =================
[22:05:29] ============== drm_plane_helper (2 subtests) ===============
[22:05:29] =============== drm_test_check_plane_state  ================
[22:05:29] [PASSED] clipping_simple
[22:05:29] [PASSED] clipping_rotate_reflect
[22:05:29] [PASSED] positioning_simple
[22:05:29] [PASSED] upscaling
[22:05:29] [PASSED] downscaling
[22:05:29] [PASSED] rounding1
[22:05:29] [PASSED] rounding2
[22:05:29] [PASSED] rounding3
[22:05:29] [PASSED] rounding4
[22:05:29] =========== [PASSED] drm_test_check_plane_state ============
[22:05:29] =========== drm_test_check_invalid_plane_state  ============
[22:05:29] [PASSED] positioning_invalid
[22:05:29] [PASSED] upscaling_invalid
[22:05:29] [PASSED] downscaling_invalid
[22:05:29] ======= [PASSED] drm_test_check_invalid_plane_state ========
[22:05:29] ================ [PASSED] drm_plane_helper =================
[22:05:29] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[22:05:29] ====== drm_test_connector_helper_tv_get_modes_check  =======
[22:05:29] [PASSED] None
[22:05:29] [PASSED] PAL
[22:05:29] [PASSED] NTSC
[22:05:29] [PASSED] Both, NTSC Default
[22:05:29] [PASSED] Both, PAL Default
[22:05:29] [PASSED] Both, NTSC Default, with PAL on command-line
[22:05:29] [PASSED] Both, PAL Default, with NTSC on command-line
[22:05:29] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[22:05:29] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[22:05:29] ================== drm_rect (9 subtests) ===================
[22:05:29] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[22:05:29] [PASSED] drm_test_rect_clip_scaled_not_clipped
[22:05:29] [PASSED] drm_test_rect_clip_scaled_clipped
[22:05:29] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[22:05:29] ================= drm_test_rect_intersect  =================
[22:05:29] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[22:05:29] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[22:05:29] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[22:05:29] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[22:05:29] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[22:05:29] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[22:05:29] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[22:05:29] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[22:05:29] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[22:05:29] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[22:05:29] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[22:05:29] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[22:05:29] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[22:05:29] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[22:05:29] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[22:05:29] ============= [PASSED] drm_test_rect_intersect =============
[22:05:29] ================ drm_test_rect_calc_hscale  ================
[22:05:29] [PASSED] normal use
[22:05:29] [PASSED] out of max range
[22:05:29] [PASSED] out of min range
[22:05:29] [PASSED] zero dst
[22:05:29] [PASSED] negative src
[22:05:29] [PASSED] negative dst
[22:05:29] ============ [PASSED] drm_test_rect_calc_hscale ============
[22:05:29] ================ drm_test_rect_calc_vscale  ================
[22:05:29] [PASSED] normal use
[22:05:29] [PASSED] out of max range
[22:05:29] [PASSED] out of min range
[22:05:29] [PASSED] zero dst
[22:05:29] [PASSED] negative src
[22:05:29] [PASSED] negative dst
[22:05:29] ============ [PASSED] drm_test_rect_calc_vscale ============
[22:05:29] ================== drm_test_rect_rotate  ===================
[22:05:29] [PASSED] reflect-x
[22:05:29] [PASSED] reflect-y
[22:05:29] [PASSED] rotate-0
[22:05:29] [PASSED] rotate-90
[22:05:29] [PASSED] rotate-180
[22:05:29] [PASSED] rotate-270
[22:05:29] ============== [PASSED] drm_test_rect_rotate ===============
[22:05:29] ================ drm_test_rect_rotate_inv  =================
[22:05:29] [PASSED] reflect-x
[22:05:29] [PASSED] reflect-y
[22:05:29] [PASSED] rotate-0
[22:05:29] [PASSED] rotate-90
[22:05:29] [PASSED] rotate-180
[22:05:29] [PASSED] rotate-270
[22:05:29] ============ [PASSED] drm_test_rect_rotate_inv =============
[22:05:29] ==================== [PASSED] drm_rect =====================
[22:05:29] ============ drm_sysfb_modeset_test (1 subtest) ============
[22:05:29] ============ drm_test_sysfb_build_fourcc_list  =============
[22:05:29] [PASSED] no native formats
[22:05:29] [PASSED] XRGB8888 as native format
[22:05:29] [PASSED] remove duplicates
[22:05:29] [PASSED] convert alpha formats
[22:05:29] [PASSED] random formats
[22:05:29] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[22:05:29] ============= [PASSED] drm_sysfb_modeset_test ==============
[22:05:29] ================== drm_fixp (2 subtests) ===================
[22:05:29] [PASSED] drm_test_int2fixp
[22:05:29] [PASSED] drm_test_sm2fixp
[22:05:29] ==================== [PASSED] drm_fixp =====================
[22:05:29] ============================================================
[22:05:29] Testing complete. Ran 667 tests: passed: 667
[22:05:29] Elapsed time: 28.058s total, 2.534s configuring, 25.207s building, 0.292s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[22:05:30] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[22:05:32] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[22:05:42] Starting KUnit Kernel (1/1)...
[22:05:42] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[22:05:42] ================= ttm_device (5 subtests) ==================
[22:05:42] [PASSED] ttm_device_init_basic
[22:05:42] [PASSED] ttm_device_init_multiple
[22:05:42] [PASSED] ttm_device_fini_basic
[22:05:42] [PASSED] ttm_device_init_no_vma_man
[22:05:42] ================== ttm_device_init_pools  ==================
[22:05:42] [PASSED] No DMA allocations, no DMA32 required
[22:05:42] [PASSED] DMA allocations, DMA32 required
[22:05:42] [PASSED] No DMA allocations, DMA32 required
[22:05:42] [PASSED] DMA allocations, no DMA32 required
[22:05:42] ============== [PASSED] ttm_device_init_pools ==============
[22:05:42] =================== [PASSED] ttm_device ====================
[22:05:42] ================== ttm_pool (8 subtests) ===================
[22:05:42] ================== ttm_pool_alloc_basic  ===================
[22:05:42] [PASSED] One page
[22:05:42] [PASSED] More than one page
[22:05:42] [PASSED] Above the allocation limit
[22:05:42] [PASSED] One page, with coherent DMA mappings enabled
[22:05:42] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[22:05:42] ============== [PASSED] ttm_pool_alloc_basic ===============
[22:05:42] ============== ttm_pool_alloc_basic_dma_addr  ==============
[22:05:42] [PASSED] One page
[22:05:42] [PASSED] More than one page
[22:05:42] [PASSED] Above the allocation limit
[22:05:42] [PASSED] One page, with coherent DMA mappings enabled
[22:05:42] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[22:05:42] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[22:05:42] [PASSED] ttm_pool_alloc_order_caching_match
[22:05:42] [PASSED] ttm_pool_alloc_caching_mismatch
[22:05:42] [PASSED] ttm_pool_alloc_order_mismatch
[22:05:42] [PASSED] ttm_pool_free_dma_alloc
[22:05:42] [PASSED] ttm_pool_free_no_dma_alloc
[22:05:42] [PASSED] ttm_pool_fini_basic
[22:05:42] ==================== [PASSED] ttm_pool =====================
[22:05:42] ================ ttm_resource (8 subtests) =================
[22:05:42] ================= ttm_resource_init_basic  =================
[22:05:42] [PASSED] Init resource in TTM_PL_SYSTEM
[22:05:42] [PASSED] Init resource in TTM_PL_VRAM
[22:05:42] [PASSED] Init resource in a private placement
[22:05:42] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[22:05:42] ============= [PASSED] ttm_resource_init_basic =============
[22:05:42] [PASSED] ttm_resource_init_pinned
[22:05:42] [PASSED] ttm_resource_fini_basic
[22:05:42] [PASSED] ttm_resource_manager_init_basic
[22:05:42] [PASSED] ttm_resource_manager_usage_basic
[22:05:42] [PASSED] ttm_resource_manager_set_used_basic
[22:05:42] [PASSED] ttm_sys_man_alloc_basic
[22:05:42] [PASSED] ttm_sys_man_free_basic
[22:05:42] ================== [PASSED] ttm_resource ===================
[22:05:42] =================== ttm_tt (15 subtests) ===================
[22:05:42] ==================== ttm_tt_init_basic  ====================
[22:05:42] [PASSED] Page-aligned size
[22:05:42] [PASSED] Extra pages requested
[22:05:42] ================ [PASSED] ttm_tt_init_basic ================
[22:05:42] [PASSED] ttm_tt_init_misaligned
[22:05:42] [PASSED] ttm_tt_fini_basic
[22:05:42] [PASSED] ttm_tt_fini_sg
[22:05:42] [PASSED] ttm_tt_fini_shmem
[22:05:42] [PASSED] ttm_tt_create_basic
[22:05:42] [PASSED] ttm_tt_create_invalid_bo_type
[22:05:42] [PASSED] ttm_tt_create_ttm_exists
[22:05:42] [PASSED] ttm_tt_create_failed
[22:05:42] [PASSED] ttm_tt_destroy_basic
[22:05:42] [PASSED] ttm_tt_populate_null_ttm
[22:05:42] [PASSED] ttm_tt_populate_populated_ttm
[22:05:42] [PASSED] ttm_tt_unpopulate_basic
[22:05:42] [PASSED] ttm_tt_unpopulate_empty_ttm
[22:05:42] [PASSED] ttm_tt_swapin_basic
[22:05:42] ===================== [PASSED] ttm_tt ======================
[22:05:42] =================== ttm_bo (14 subtests) ===================
[22:05:42] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[22:05:42] [PASSED] Cannot be interrupted and sleeps
[22:05:42] [PASSED] Cannot be interrupted, locks straight away
[22:05:42] [PASSED] Can be interrupted, sleeps
[22:05:42] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[22:05:42] [PASSED] ttm_bo_reserve_locked_no_sleep
[22:05:42] [PASSED] ttm_bo_reserve_no_wait_ticket
[22:05:42] [PASSED] ttm_bo_reserve_double_resv
[22:05:42] [PASSED] ttm_bo_reserve_interrupted
[22:05:42] [PASSED] ttm_bo_reserve_deadlock
[22:05:42] [PASSED] ttm_bo_unreserve_basic
[22:05:42] [PASSED] ttm_bo_unreserve_pinned
[22:05:42] [PASSED] ttm_bo_unreserve_bulk
[22:05:42] [PASSED] ttm_bo_fini_basic
[22:05:42] [PASSED] ttm_bo_fini_shared_resv
[22:05:42] [PASSED] ttm_bo_pin_basic
[22:05:42] [PASSED] ttm_bo_pin_unpin_resource
[22:05:42] [PASSED] ttm_bo_multiple_pin_one_unpin
[22:05:42] ===================== [PASSED] ttm_bo ======================
[22:05:42] ============== ttm_bo_validate (22 subtests) ===============
[22:05:42] ============== ttm_bo_init_reserved_sys_man  ===============
[22:05:42] [PASSED] Buffer object for userspace
[22:05:42] [PASSED] Kernel buffer object
[22:05:42] [PASSED] Shared buffer object
[22:05:42] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[22:05:42] ============== ttm_bo_init_reserved_mock_man  ==============
[22:05:42] [PASSED] Buffer object for userspace
[22:05:42] [PASSED] Kernel buffer object
[22:05:42] [PASSED] Shared buffer object
[22:05:42] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[22:05:42] [PASSED] ttm_bo_init_reserved_resv
[22:05:42] ================== ttm_bo_validate_basic  ==================
[22:05:42] [PASSED] Buffer object for userspace
[22:05:42] [PASSED] Kernel buffer object
[22:05:42] [PASSED] Shared buffer object
[22:05:42] ============== [PASSED] ttm_bo_validate_basic ==============
[22:05:42] [PASSED] ttm_bo_validate_invalid_placement
[22:05:42] ============= ttm_bo_validate_same_placement  ==============
[22:05:42] [PASSED] System manager
[22:05:42] [PASSED] VRAM manager
[22:05:42] ========= [PASSED] ttm_bo_validate_same_placement ==========
[22:05:42] [PASSED] ttm_bo_validate_failed_alloc
[22:05:42] [PASSED] ttm_bo_validate_pinned
[22:05:42] [PASSED] ttm_bo_validate_busy_placement
[22:05:42] ================ ttm_bo_validate_multihop  =================
[22:05:42] [PASSED] Buffer object for userspace
[22:05:42] [PASSED] Kernel buffer object
[22:05:42] [PASSED] Shared buffer object
[22:05:42] ============ [PASSED] ttm_bo_validate_multihop =============
[22:05:42] ========== ttm_bo_validate_no_placement_signaled  ==========
[22:05:42] [PASSED] Buffer object in system domain, no page vector
[22:05:42] [PASSED] Buffer object in system domain with an existing page vector
[22:05:42] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[22:05:42] ======== ttm_bo_validate_no_placement_not_signaled  ========
[22:05:42] [PASSED] Buffer object for userspace
[22:05:42] [PASSED] Kernel buffer object
[22:05:42] [PASSED] Shared buffer object
[22:05:42] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[22:05:42] [PASSED] ttm_bo_validate_move_fence_signaled
[22:05:43] ========= ttm_bo_validate_move_fence_not_signaled  =========
[22:05:43] [PASSED] Waits for GPU
[22:05:43] [PASSED] Tries to lock straight away
[22:05:43] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[22:05:43] [PASSED] ttm_bo_validate_swapout
[22:05:43] [PASSED] ttm_bo_validate_happy_evict
[22:05:43] [PASSED] ttm_bo_validate_all_pinned_evict
[22:05:43] [PASSED] ttm_bo_validate_allowed_only_evict
[22:05:43] [PASSED] ttm_bo_validate_deleted_evict
[22:05:43] [PASSED] ttm_bo_validate_busy_domain_evict
[22:05:43] [PASSED] ttm_bo_validate_evict_gutting
[22:05:43] [PASSED] ttm_bo_validate_recursive_evict
[22:05:43] ================= [PASSED] ttm_bo_validate =================
[22:05:43] ============================================================
[22:05:43] Testing complete. Ran 102 tests: passed: 102
[22:05:43] Elapsed time: 12.991s total, 2.568s configuring, 10.208s building, 0.185s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[22:05:43] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[22:05:45] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[22:05:54] Starting KUnit Kernel (1/1)...
[22:05:54] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[22:05:54] =============== dma-buf-fence (12 subtests) ================
[22:05:54] [PASSED] test_sanitycheck
[22:05:54] [PASSED] test_signaling
[22:05:54] [PASSED] test_add_callback
[22:05:54] [PASSED] test_late_add_callback
[22:05:54] [PASSED] test_rm_callback
[22:05:54] [PASSED] test_late_rm_callback
[22:05:54] [PASSED] test_status
[22:05:54] [PASSED] test_error
[22:05:54] [PASSED] test_wait
[22:05:54] [PASSED] test_wait_timeout
[22:05:54] [PASSED] test_stub
[22:05:54] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[22:05:54] ================== [PASSED] dma-buf-fence ==================
[22:05:54] ============ dma-buf-fence-chain (11 subtests) =============
[22:05:54] [PASSED] test_sanitycheck
[22:05:54] [PASSED] test_find_seqno
[22:05:54] [PASSED] test_find_signaled
[22:05:54] [PASSED] test_find_out_of_order
[22:05:59] [PASSED] test_find_gap
[22:05:59] [PASSED] test_find_race
[22:05:59] [PASSED] test_signal_forward
[22:05:59] [PASSED] test_signal_backward
[22:05:59] [PASSED] test_wait_forward
[22:05:59] [PASSED] test_wait_backward
[22:05:59] [PASSED] test_wait_random
[22:05:59] =============== [PASSED] dma-buf-fence-chain ===============
[22:05:59] ============ dma-buf-fence-unwrap (11 subtests) ============
[22:05:59] [PASSED] test_sanitycheck
[22:05:59] [PASSED] test_unwrap_array
[22:05:59] [PASSED] test_unwrap_chain
[22:05:59] [PASSED] test_unwrap_chain_array
[22:05:59] [PASSED] test_unwrap_merge
[22:05:59] [PASSED] test_unwrap_merge_duplicate
[22:05:59] [PASSED] test_unwrap_merge_seqno
[22:05:59] [PASSED] test_unwrap_merge_order
[22:05:59] [PASSED] test_unwrap_merge_complex
[22:05:59] [PASSED] test_unwrap_merge_complex_seqno
[22:05:59] [PASSED] test_dedup_empty
[22:05:59] ============== [PASSED] dma-buf-fence-unwrap ===============
[22:05:59] ================ dma-buf-resv (5 subtests) =================
[22:05:59] [PASSED] test_sanitycheck
[22:05:59] ===================== test_signaling  ======================
[22:05:59] [PASSED] kernel
[22:05:59] [PASSED] write
[22:05:59] [PASSED] read
[22:05:59] [PASSED] bookkeep
[22:05:59] ================= [PASSED] test_signaling ==================
[22:05:59] ====================== test_for_each  ======================
[22:05:59] [PASSED] kernel
[22:05:59] [PASSED] write
[22:05:59] [PASSED] read
[22:05:59] [PASSED] bookkeep
[22:05:59] ================== [PASSED] test_for_each ==================
[22:05:59] ================= test_for_each_unlocked  ==================
[22:05:59] [PASSED] kernel
[22:05:59] [PASSED] write
[22:05:59] [PASSED] read
[22:05:59] [PASSED] bookkeep
[22:05:59] ============= [PASSED] test_for_each_unlocked ==============
[22:05:59] ===================== test_get_fences  =====================
[22:05:59] [PASSED] kernel
[22:05:59] [PASSED] write
[22:05:59] [PASSED] read
[22:05:59] [PASSED] bookkeep
[22:05:59] ================= [PASSED] test_get_fences =================
[22:05:59] ================== [PASSED] dma-buf-resv ===================
[22:05:59] ============================================================
[22:05:59] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[22:05:59] Elapsed time: 16.698s total, 2.465s configuring, 8.961s building, 5.261s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


