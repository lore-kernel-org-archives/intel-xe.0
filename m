Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260B1606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:25:37 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5E5010EEBB;
	Mon, 28 Dec 2026 13:25:36 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9234110EEB6;
 Mon, 28 Dec 2026 13:25:36 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_Introduce_purpose-specific_VRA?=
 =?utf-8?q?M_pools_=28rev7=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 28 Dec 2026 13:25:36 -0000
Message-ID: <179846433658.64346.14003169363893558374@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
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

Series: Introduce purpose-specific VRAM pools (rev7)
URL   : https://patchwork.freedesktop.org/series/175411/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[13:23:23] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[13:23:28] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[13:23:48] Starting KUnit Kernel (1/1)...
[13:23:48] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[13:23:49] ================= gpu_buddy (15 subtests) ==================
[13:23:49] [PASSED] gpu_test_buddy_alloc_limit
[13:23:49] [PASSED] gpu_test_buddy_alloc_optimistic
[13:23:49] [PASSED] gpu_test_buddy_alloc_pessimistic
[13:23:49] [PASSED] gpu_test_buddy_alloc_pathological
[13:23:49] [PASSED] gpu_test_buddy_alloc_contiguous
[13:23:49] [PASSED] gpu_test_buddy_alloc_clear
[13:23:49] [PASSED] gpu_test_buddy_alloc_range
[13:23:49] [PASSED] gpu_test_buddy_alloc_range_bias
[13:23:49] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[13:23:50] [PASSED] gpu_test_buddy_fragmentation_performance
[13:23:50] [PASSED] gpu_test_buddy_dirty_tracker_performance
[13:23:50] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[13:23:50] [PASSED] gpu_test_buddy_offset_aligned_allocation
[13:23:50] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[13:23:50] [PASSED] gpu_test_buddy_addr_to_block
[13:23:50] ==================== [PASSED] gpu_buddy ====================
[13:23:50] ============================================================
[13:23:50] Testing complete. Ran 15 tests: passed: 15
[13:23:51] Elapsed time: 27.702s total, 5.153s configuring, 20.481s building, 1.993s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[13:23:51] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[13:23:53] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[13:24:32] Starting KUnit Kernel (1/1)...
[13:24:32] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[13:24:33] ================ xe_ggtt_iov (10 subtests) =================
[13:24:33] [PASSED] init_shared_pf
[13:24:33] [PASSED] init_partial_overlap
[13:24:33] [PASSED] alloc_usable_pool_low
[13:24:33] [PASSED] alloc_shareable_pool_high
[13:24:33] [PASSED] alloc_partial_overlap
[13:24:33] [PASSED] alloc_partial_overlap_usable_full
[13:24:33] [PASSED] alloc_partial_overlap_shareable_full
[13:24:33] [PASSED] alloc_shareable_pool_unavailable
[13:24:33] [PASSED] alloc_shareable_pool_oversized
[13:24:33] [PASSED] alloc_shareable_aligned_addr
[13:24:33] =================== [PASSED] xe_ggtt_iov ===================
[13:24:33] =================== xe_ggtt (3 subtests) ===================
[13:24:33] [PASSED] init_native
[13:24:33] [PASSED] alloc_usable_pool_native
[13:24:33] [PASSED] alloc_usable_pool_oversized
[13:24:33] ===================== [PASSED] xe_ggtt =====================
[13:24:33] ================== guc_buf (11 subtests) ===================
[13:24:33] [PASSED] test_smallest
[13:24:33] [PASSED] test_largest
[13:24:33] [PASSED] test_granular
[13:24:33] [PASSED] test_unique
[13:24:33] [PASSED] test_overlap
[13:24:33] [PASSED] test_reusable
[13:24:33] [PASSED] test_too_big
[13:24:33] [PASSED] test_flush
[13:24:33] [PASSED] test_lookup
[13:24:33] [PASSED] test_data
[13:24:33] [PASSED] test_class
[13:24:33] ===================== [PASSED] guc_buf =====================
[13:24:33] =================== guc_dbm (9 subtests) ===================
[13:24:33] [PASSED] test_init_out_of_range
[13:24:33] [PASSED] test_empty
[13:24:33] [PASSED] test_default
[13:24:33] ======================== test_size  ========================
[13:24:33] [PASSED] 4
[13:24:33] [PASSED] 8
[13:24:33] [PASSED] 32
[13:24:33] [PASSED] 256
[13:24:33] ==================== [PASSED] test_size ====================
[13:24:33] ======================= test_reuse  ========================
[13:24:33] [PASSED] 4
[13:24:33] [PASSED] 8
[13:24:33] [PASSED] 32
[13:24:33] [PASSED] 256
[13:24:33] =================== [PASSED] test_reuse ====================
[13:24:33] =================== test_range_overlap  ====================
[13:24:33] [PASSED] 4
[13:24:33] [PASSED] 8
[13:24:33] [PASSED] 32
[13:24:33] [PASSED] 256
[13:24:33] =============== [PASSED] test_range_overlap ================
[13:24:33] =================== test_range_compact  ====================
[13:24:33] [PASSED] 4
[13:24:33] [PASSED] 8
[13:24:33] [PASSED] 32
[13:24:33] [PASSED] 256
[13:24:33] =============== [PASSED] test_range_compact ================
[13:24:33] [PASSED] test_used_usable
[13:24:33] [PASSED] test_release_usable_range
[13:24:33] ===================== [PASSED] guc_dbm =====================
[13:24:33] ================= guc_dbm_pf (15 subtests) =================
[13:24:33] [PASSED] test_init_shared
[13:24:33] ==================== test_range_spare  =====================
[13:24:33] [PASSED] 4
[13:24:33] [PASSED] 8
[13:24:33] [PASSED] 32
[13:24:33] [PASSED] 256
[13:24:33] ================ [PASSED] test_range_spare =================
[13:24:33] [PASSED] test_limits
[13:24:33] [PASSED] test_overlap
[13:24:33] [PASSED] test_overlap_alloc
[13:24:33] [PASSED] test_overlap_release
[13:24:33] [PASSED] test_overlap_partial_init
[13:24:33] [PASSED] test_overlap_partial_shared_range_blocking
[13:24:33] [PASSED] test_used_shareable
[13:24:33] [PASSED] test_used_mixed
[13:24:33] [PASSED] test_release_shareable_range
[13:24:33] [PASSED] test_split_boundaries
[13:24:33] [PASSED] test_shareable_quota
[13:24:33] [PASSED] test_shareable_spare
[13:24:33] [PASSED] test_shareable_spare_fragmented_tail
[13:24:33] =================== [PASSED] guc_dbm_pf ====================
[13:24:33] ================== guc_idm (22 subtests) ===================
[13:24:33] [PASSED] bad_init
[13:24:33] [PASSED] no_init
[13:24:33] [PASSED] init_fini
[13:24:33] [PASSED] check_init_small
[13:24:33] [PASSED] check_init_shared
[13:24:33] [PASSED] check_used
[13:24:33] [PASSED] check_quota
[13:24:33] [PASSED] check_all
[13:24:33] [PASSED] check_limits
[13:24:33] [PASSED] check_overlap
[13:24:33] [PASSED] check_overlap_alloc
[13:24:33] [PASSED] check_overlap_release
[13:24:33] [PASSED] check_overlap_partial_init
[13:24:33] [PASSED] check_overlap_partial_shared_range_blocking
[13:24:33] [PASSED] check_used_usable
[13:24:33] [PASSED] check_used_shareable
[13:24:33] [PASSED] check_used_mixed
[13:24:33] [PASSED] check_release_usable_range
[13:24:33] [PASSED] check_release_shareable_range
[13:24:33] [PASSED] check_split_boundaries
[13:24:33] [PASSED] check_shareable_spare
[13:24:33] [PASSED] check_shareable_spare_fragmented_tail
[13:24:33] ===================== [PASSED] guc_idm =====================
[13:24:33] ============== guc_klv_helpers (14 subtests) ===============
[13:24:33] [PASSED] test_count
[13:24:33] [PASSED] test_print_nested
[13:24:33] [PASSED] test_encode_u32
[13:24:33] [PASSED] test_encode_u64
[13:24:33] [PASSED] test_encode_string
[13:24:33] [PASSED] test_encode_object_raw
[13:24:33] [PASSED] test_encode_object_klv
[13:24:33] [PASSED] test_encode_object_nested
[13:24:33] [PASSED] test_encode_object_basic
[13:24:33] ===================== test_decode_u16  =====================
[13:24:33] [PASSED] empty
[13:24:33] [PASSED] valid
[13:24:33] [PASSED] max
[13:24:33] [PASSED] big
[13:24:33] [PASSED] long
[13:24:33] ================= [PASSED] test_decode_u16 =================
[13:24:33] ===================== test_decode_u32  =====================
[13:24:33] [PASSED] empty
[13:24:33] [PASSED] valid
[13:24:33] [PASSED] max
[13:24:33] [PASSED] long
[13:24:33] ================= [PASSED] test_decode_u32 =================
[13:24:33] ===================== test_decode_u64  =====================
[13:24:33] [PASSED] empty
[13:24:33] [PASSED] short
[13:24:33] [PASSED] valid
[13:24:33] [PASSED] max
[13:24:33] [PASSED] long
[13:24:33] ================= [PASSED] test_decode_u64 =================
[13:24:33] ===================== test_decode_str  =====================
[13:24:33] [PASSED] empty
[13:24:33] [PASSED] one
[13:24:33] [PASSED] one_trash
[13:24:33] [PASSED] two
[13:24:33] [PASSED] two_trash
[13:24:33] [PASSED] three
[13:24:33] [PASSED] dword
[13:24:33] [PASSED] four
[13:24:33] [PASSED] five
[13:24:33] [PASSED] six
[13:24:33] [PASSED] seven
[13:24:33] [PASSED] qword
[13:24:33] ================= [PASSED] test_decode_str =================
[13:24:33] [PASSED] test_print
[13:24:33] ================= [PASSED] guc_klv_helpers =================
[13:24:33] ================== xe_guc_log (1 subtest) ==================
[13:24:33] =================== test_add_crash_dump  ===================
[13:24:33] [PASSED] zero_size
[13:24:33] [PASSED] single_chunk_all_zero
[13:24:33] [PASSED] single_chunk_nonzero
[13:24:33] [PASSED] span_two_chunks_all_zero
[13:24:33] [PASSED] span_two_chunks_nonzero_in_first
[13:24:33] [PASSED] span_two_chunks_nonzero_in_second
[13:24:33] [PASSED] span_three_chunks_nonzero_last_byte
[13:24:33] [PASSED] end_at_snapshot_size_all_zero
[13:24:33] [PASSED] end_at_snapshot_size_nonzero
[13:24:33] =============== [PASSED] test_add_crash_dump ===============
[13:24:33] =================== [PASSED] xe_guc_log ====================
[13:24:33] =================== xe_log (6 subtests) ====================
[13:24:33] [PASSED] demo_cper
[13:24:33] [PASSED] demo_dmesg
[13:24:33] [PASSED] test_cper_null_xe
[13:24:33] ======================= test_dmesg  ========================
[13:24:33] [PASSED] test_fatal
[13:24:33] [PASSED] test_fatal_tile
[13:24:33] [PASSED] test_fatal_gt
[13:24:33] [PASSED] test_fatal_comp
[13:24:33] [PASSED] test_fatal_comp_tile
[13:24:33] [PASSED] test_fatal_comp_gt
[13:24:33] [PASSED] test_fatal_all
[13:24:33] [PASSED] test_recoverable
[13:24:33] [PASSED] test_recoverable_tile
[13:24:33] [PASSED] test_recoverable_gt
[13:24:33] [PASSED] test_recoverable_comp
[13:24:33] [PASSED] test_recoverable_comp_tile
[13:24:33] [PASSED] test_recoverable_comp_gt
[13:24:33] [PASSED] test_recoverable_all
[13:24:33] [PASSED] test_info
[13:24:33] [PASSED] test_info_tile
[13:24:33] [PASSED] test_info_gt
[13:24:33] [PASSED] test_info_err
[13:24:33] [PASSED] test_info_comp
[13:24:33] [PASSED] test_info_comp_tile
[13:24:33] [PASSED] test_info_comp_gt
[13:24:33] [PASSED] test_info_all
[13:24:33] [PASSED] test_hw_fatal
[13:24:33] [PASSED] test_hw_recoverable
[13:24:33] [PASSED] test_hw_corrected
[13:24:33] [PASSED] test_hw_informational
[13:24:33] =================== [PASSED] test_dmesg ====================
[13:24:33] ====================== test_sw_cper  =======================
[13:24:33] [PASSED] sw-fatal-errno
[13:24:33] [PASSED] sw-recoverable-errno
[13:24:33] [PASSED] sw-corrected
[13:24:33] [PASSED] sw-informational
[13:24:33] [PASSED] sw-with-error-class
[13:24:33] ================== [PASSED] test_sw_cper ===================
[13:24:33] ====================== test_invalid  =======================
[13:24:33] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[13:24:33] ================== [SKIPPED] test_invalid ==================
[13:24:33] ===================== [PASSED] xe_log ======================
[13:24:33] =============== xe_ttm_vram_mgr (7 subtests) ===============
[13:24:33] [PASSED] add_zone
[13:24:33] [PASSED] add_zone_top
[13:24:33] [PASSED] add_zone_invalid
[13:24:33] [PASSED] select_zone
[13:24:33] [PASSED] addr_to_zone
[13:24:33] [PASSED] pool_usage
[13:24:33] [PASSED] intersects_compatible
[13:24:33] ================= [PASSED] xe_ttm_vram_mgr =================
[13:24:33] =================== xe_vram (7 subtests) ===================
[13:24:33] [PASSED] general_pool
[13:24:33] [PASSED] kernel_pool_defaults_to_general
[13:24:33] [PASSED] pool_create
[13:24:33] [PASSED] pool_create_invalid
[13:24:33] [PASSED] pool_create_small_bar
[13:24:33] [PASSED] pool_limit
[13:24:33] [PASSED] pool_place
[13:24:33] ===================== [PASSED] xe_vram =====================
[13:24:33] ================== no_relay (3 subtests) ===================
[13:24:33] [PASSED] xe_drops_guc2pf_if_not_ready
[13:24:33] [PASSED] xe_drops_guc2vf_if_not_ready
[13:24:33] [PASSED] xe_rejects_send_if_not_ready
[13:24:33] ==================== [PASSED] no_relay =====================
[13:24:33] ================== pf_relay (14 subtests) ==================
[13:24:33] [PASSED] pf_rejects_guc2pf_too_short
[13:24:33] [PASSED] pf_rejects_guc2pf_too_long
[13:24:33] [PASSED] pf_rejects_guc2pf_no_payload
[13:24:33] [PASSED] pf_fails_no_payload
[13:24:33] [PASSED] pf_fails_bad_origin
[13:24:33] [PASSED] pf_fails_bad_type
[13:24:33] [PASSED] pf_txn_reports_error
[13:24:33] [PASSED] pf_txn_sends_pf2guc
[13:24:33] [PASSED] pf_sends_pf2guc
[13:24:33] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[13:24:33] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[13:24:33] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[13:24:33] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[13:24:33] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[13:24:33] ==================== [PASSED] pf_relay =====================
[13:24:33] ================== vf_relay (3 subtests) ===================
[13:24:33] [PASSED] vf_rejects_guc2vf_too_short
[13:24:33] [PASSED] vf_rejects_guc2vf_too_long
[13:24:33] [PASSED] vf_rejects_guc2vf_no_payload
[13:24:33] ==================== [PASSED] vf_relay =====================
[13:24:33] ================ pf_gt_config (9 subtests) =================
[13:24:33] [PASSED] fair_contexts_1vf
[13:24:33] [PASSED] fair_doorbells_1vf
[13:24:33] [PASSED] fair_ggtt_1vf
[13:24:33] ====================== fair_vram_1vf  ======================
[13:24:33] [PASSED] 3.50 GiB
[13:24:33] [PASSED] 11.5 GiB
[13:24:33] [PASSED] 15.5 GiB
[13:24:33] [PASSED] 31.5 GiB
[13:24:33] [PASSED] 63.5 GiB
[13:24:33] [PASSED] 1.91 GiB
[13:24:33] ================== [PASSED] fair_vram_1vf ==================
[13:24:33] ================ fair_vram_1vf_admin_only  =================
[13:24:33] [PASSED] 3.50 GiB
[13:24:33] [PASSED] 11.5 GiB
[13:24:33] [PASSED] 15.5 GiB
[13:24:33] [PASSED] 31.5 GiB
[13:24:33] [PASSED] 63.5 GiB
[13:24:33] [PASSED] 1.91 GiB
[13:24:33] ============ [PASSED] fair_vram_1vf_admin_only =============
[13:24:33] ====================== fair_contexts  ======================
[13:24:33] [PASSED] 1 VF
[13:24:33] [PASSED] 2 VFs
[13:24:33] [PASSED] 3 VFs
[13:24:33] [PASSED] 4 VFs
[13:24:33] [PASSED] 5 VFs
[13:24:33] [PASSED] 6 VFs
[13:24:33] [PASSED] 7 VFs
[13:24:33] [PASSED] 8 VFs
[13:24:33] [PASSED] 9 VFs
[13:24:33] [PASSED] 10 VFs
[13:24:33] [PASSED] 11 VFs
[13:24:33] [PASSED] 12 VFs
[13:24:33] [PASSED] 13 VFs
[13:24:33] [PASSED] 14 VFs
[13:24:33] [PASSED] 15 VFs
[13:24:33] [PASSED] 16 VFs
[13:24:33] [PASSED] 17 VFs
[13:24:33] [PASSED] 18 VFs
[13:24:33] [PASSED] 19 VFs
[13:24:33] [PASSED] 20 VFs
[13:24:33] [PASSED] 21 VFs
[13:24:33] [PASSED] 22 VFs
[13:24:33] [PASSED] 23 VFs
[13:24:33] [PASSED] 24 VFs
[13:24:33] [PASSED] 25 VFs
[13:24:33] [PASSED] 26 VFs
[13:24:33] [PASSED] 27 VFs
[13:24:33] [PASSED] 28 VFs
[13:24:33] [PASSED] 29 VFs
[13:24:33] [PASSED] 30 VFs
[13:24:33] [PASSED] 31 VFs
[13:24:33] [PASSED] 32 VFs
[13:24:33] [PASSED] 33 VFs
[13:24:33] [PASSED] 34 VFs
[13:24:33] [PASSED] 35 VFs
[13:24:33] [PASSED] 36 VFs
[13:24:33] [PASSED] 37 VFs
[13:24:33] [PASSED] 38 VFs
[13:24:33] [PASSED] 39 VFs
[13:24:33] [PASSED] 40 VFs
[13:24:33] [PASSED] 41 VFs
[13:24:33] [PASSED] 42 VFs
[13:24:33] [PASSED] 43 VFs
[13:24:33] [PASSED] 44 VFs
[13:24:33] [PASSED] 45 VFs
[13:24:33] [PASSED] 46 VFs
[13:24:33] [PASSED] 47 VFs
[13:24:33] [PASSED] 48 VFs
[13:24:33] [PASSED] 49 VFs
[13:24:33] [PASSED] 50 VFs
[13:24:33] [PASSED] 51 VFs
[13:24:33] [PASSED] 52 VFs
[13:24:33] [PASSED] 53 VFs
[13:24:33] [PASSED] 54 VFs
[13:24:33] [PASSED] 55 VFs
[13:24:33] [PASSED] 56 VFs
[13:24:33] [PASSED] 57 VFs
[13:24:33] [PASSED] 58 VFs
[13:24:33] [PASSED] 59 VFs
[13:24:33] [PASSED] 60 VFs
[13:24:33] [PASSED] 61 VFs
[13:24:33] [PASSED] 62 VFs
[13:24:33] [PASSED] 63 VFs
[13:24:33] ================== [PASSED] fair_contexts ==================
[13:24:33] ===================== fair_doorbells  ======================
[13:24:33] [PASSED] 1 VF
[13:24:33] [PASSED] 2 VFs
[13:24:33] [PASSED] 3 VFs
[13:24:33] [PASSED] 4 VFs
[13:24:33] [PASSED] 5 VFs
[13:24:33] [PASSED] 6 VFs
[13:24:33] [PASSED] 7 VFs
[13:24:33] [PASSED] 8 VFs
[13:24:33] [PASSED] 9 VFs
[13:24:33] [PASSED] 10 VFs
[13:24:33] [PASSED] 11 VFs
[13:24:33] [PASSED] 12 VFs
[13:24:33] [PASSED] 13 VFs
[13:24:33] [PASSED] 14 VFs
[13:24:33] [PASSED] 15 VFs
[13:24:33] [PASSED] 16 VFs
[13:24:33] [PASSED] 17 VFs
[13:24:33] [PASSED] 18 VFs
[13:24:33] [PASSED] 19 VFs
[13:24:33] [PASSED] 20 VFs
[13:24:33] [PASSED] 21 VFs
[13:24:33] [PASSED] 22 VFs
[13:24:33] [PASSED] 23 VFs
[13:24:33] [PASSED] 24 VFs
[13:24:33] [PASSED] 25 VFs
[13:24:33] [PASSED] 26 VFs
[13:24:33] [PASSED] 27 VFs
[13:24:33] [PASSED] 28 VFs
[13:24:33] [PASSED] 29 VFs
[13:24:33] [PASSED] 30 VFs
[13:24:33] [PASSED] 31 VFs
[13:24:33] [PASSED] 32 VFs
[13:24:33] [PASSED] 33 VFs
[13:24:33] [PASSED] 34 VFs
[13:24:33] [PASSED] 35 VFs
[13:24:33] [PASSED] 36 VFs
[13:24:33] [PASSED] 37 VFs
[13:24:33] [PASSED] 38 VFs
[13:24:33] [PASSED] 39 VFs
[13:24:33] [PASSED] 40 VFs
[13:24:33] [PASSED] 41 VFs
[13:24:33] [PASSED] 42 VFs
[13:24:33] [PASSED] 43 VFs
[13:24:33] [PASSED] 44 VFs
[13:24:33] [PASSED] 45 VFs
[13:24:33] [PASSED] 46 VFs
[13:24:33] [PASSED] 47 VFs
[13:24:33] [PASSED] 48 VFs
[13:24:33] [PASSED] 49 VFs
[13:24:33] [PASSED] 50 VFs
[13:24:33] [PASSED] 51 VFs
[13:24:33] [PASSED] 52 VFs
[13:24:33] [PASSED] 53 VFs
[13:24:33] [PASSED] 54 VFs
[13:24:33] [PASSED] 55 VFs
[13:24:33] [PASSED] 56 VFs
[13:24:33] [PASSED] 57 VFs
[13:24:33] [PASSED] 58 VFs
[13:24:33] [PASSED] 59 VFs
[13:24:33] [PASSED] 60 VFs
[13:24:33] [PASSED] 61 VFs
[13:24:33] [PASSED] 62 VFs
[13:24:33] [PASSED] 63 VFs
[13:24:33] ================= [PASSED] fair_doorbells ==================
[13:24:33] ======================== fair_ggtt  ========================
[13:24:33] [PASSED] 1 VF
[13:24:33] [PASSED] 2 VFs
[13:24:33] [PASSED] 3 VFs
[13:24:33] [PASSED] 4 VFs
[13:24:33] [PASSED] 5 VFs
[13:24:33] [PASSED] 6 VFs
[13:24:33] [PASSED] 7 VFs
[13:24:33] [PASSED] 8 VFs
[13:24:33] [PASSED] 9 VFs
[13:24:33] [PASSED] 10 VFs
[13:24:33] [PASSED] 11 VFs
[13:24:33] [PASSED] 12 VFs
[13:24:33] [PASSED] 13 VFs
[13:24:33] [PASSED] 14 VFs
[13:24:33] [PASSED] 15 VFs
[13:24:33] [PASSED] 16 VFs
[13:24:33] [PASSED] 17 VFs
[13:24:33] [PASSED] 18 VFs
[13:24:33] [PASSED] 19 VFs
[13:24:33] [PASSED] 20 VFs
[13:24:33] [PASSED] 21 VFs
[13:24:33] [PASSED] 22 VFs
[13:24:33] [PASSED] 23 VFs
[13:24:33] [PASSED] 24 VFs
[13:24:33] [PASSED] 25 VFs
[13:24:33] [PASSED] 26 VFs
[13:24:33] [PASSED] 27 VFs
[13:24:33] [PASSED] 28 VFs
[13:24:33] [PASSED] 29 VFs
[13:24:33] [PASSED] 30 VFs
[13:24:33] [PASSED] 31 VFs
[13:24:33] [PASSED] 32 VFs
[13:24:33] [PASSED] 33 VFs
[13:24:33] [PASSED] 34 VFs
[13:24:33] [PASSED] 35 VFs
[13:24:33] [PASSED] 36 VFs
[13:24:33] [PASSED] 37 VFs
[13:24:33] [PASSED] 38 VFs
[13:24:33] [PASSED] 39 VFs
[13:24:33] [PASSED] 40 VFs
[13:24:33] [PASSED] 41 VFs
[13:24:33] [PASSED] 42 VFs
[13:24:33] [PASSED] 43 VFs
[13:24:33] [PASSED] 44 VFs
[13:24:33] [PASSED] 45 VFs
[13:24:33] [PASSED] 46 VFs
[13:24:33] [PASSED] 47 VFs
[13:24:33] [PASSED] 48 VFs
[13:24:33] [PASSED] 49 VFs
[13:24:33] [PASSED] 50 VFs
[13:24:33] [PASSED] 51 VFs
[13:24:33] [PASSED] 52 VFs
[13:24:33] [PASSED] 53 VFs
[13:24:33] [PASSED] 54 VFs
[13:24:33] [PASSED] 55 VFs
[13:24:33] [PASSED] 56 VFs
[13:24:33] [PASSED] 57 VFs
[13:24:33] [PASSED] 58 VFs
[13:24:33] [PASSED] 59 VFs
[13:24:33] [PASSED] 60 VFs
[13:24:33] [PASSED] 61 VFs
[13:24:33] [PASSED] 62 VFs
[13:24:33] [PASSED] 63 VFs
[13:24:33] ==================== [PASSED] fair_ggtt ====================
[13:24:33] ======================== fair_vram  ========================
[13:24:33] [PASSED] 1 VF
[13:24:33] [PASSED] 2 VFs
[13:24:33] [PASSED] 3 VFs
[13:24:33] [PASSED] 4 VFs
[13:24:33] [PASSED] 5 VFs
[13:24:33] [PASSED] 6 VFs
[13:24:33] [PASSED] 7 VFs
[13:24:33] [PASSED] 8 VFs
[13:24:33] [PASSED] 9 VFs
[13:24:33] [PASSED] 10 VFs
[13:24:33] [PASSED] 11 VFs
[13:24:33] [PASSED] 12 VFs
[13:24:33] [PASSED] 13 VFs
[13:24:33] [PASSED] 14 VFs
[13:24:33] [PASSED] 15 VFs
[13:24:33] [PASSED] 16 VFs
[13:24:33] [PASSED] 17 VFs
[13:24:33] [PASSED] 18 VFs
[13:24:33] [PASSED] 19 VFs
[13:24:33] [PASSED] 20 VFs
[13:24:33] [PASSED] 21 VFs
[13:24:33] [PASSED] 22 VFs
[13:24:33] [PASSED] 23 VFs
[13:24:33] [PASSED] 24 VFs
[13:24:33] [PASSED] 25 VFs
[13:24:33] [PASSED] 26 VFs
[13:24:33] [PASSED] 27 VFs
[13:24:33] [PASSED] 28 VFs
[13:24:33] [PASSED] 29 VFs
[13:24:33] [PASSED] 30 VFs
[13:24:33] [PASSED] 31 VFs
[13:24:33] [PASSED] 32 VFs
[13:24:33] [PASSED] 33 VFs
[13:24:33] [PASSED] 34 VFs
[13:24:33] [PASSED] 35 VFs
[13:24:33] [PASSED] 36 VFs
[13:24:33] [PASSED] 37 VFs
[13:24:33] [PASSED] 38 VFs
[13:24:33] [PASSED] 39 VFs
[13:24:33] [PASSED] 40 VFs
[13:24:33] [PASSED] 41 VFs
[13:24:33] [PASSED] 42 VFs
[13:24:33] [PASSED] 43 VFs
[13:24:33] [PASSED] 44 VFs
[13:24:33] [PASSED] 45 VFs
[13:24:33] [PASSED] 46 VFs
[13:24:33] [PASSED] 47 VFs
[13:24:33] [PASSED] 48 VFs
[13:24:33] [PASSED] 49 VFs
[13:24:33] [PASSED] 50 VFs
[13:24:33] [PASSED] 51 VFs
[13:24:33] [PASSED] 52 VFs
[13:24:33] [PASSED] 53 VFs
[13:24:33] [PASSED] 54 VFs
[13:24:33] [PASSED] 55 VFs
[13:24:33] [PASSED] 56 VFs
[13:24:33] [PASSED] 57 VFs
[13:24:33] [PASSED] 58 VFs
[13:24:33] [PASSED] 59 VFs
[13:24:33] [PASSED] 60 VFs
[13:24:33] [PASSED] 61 VFs
[13:24:33] [PASSED] 62 VFs
[13:24:33] [PASSED] 63 VFs
[13:24:33] ==================== [PASSED] fair_vram ====================
[13:24:33] ================== [PASSED] pf_gt_config ===================
[13:24:33] ===================== lmtt (1 subtest) =====================
[13:24:33] ======================== test_ops  =========================
[13:24:33] [PASSED] 2-level
[13:24:33] [PASSED] multi-level
[13:24:33] ==================== [PASSED] test_ops =====================
[13:24:33] ====================== [PASSED] lmtt =======================
[13:24:33] ================= sriov_packet (1 subtest) =================
[13:24:33] [PASSED] test_descriptor_init
[13:24:33] ================== [PASSED] sriov_packet ===================
[13:24:33] ================ pf_profiles (30 subtests) =================
[13:24:33] [PASSED] import_valid
[13:24:33] [PASSED] import_without_version
[13:24:33] [PASSED] import_version_not_first
[13:24:33] [PASSED] import_concatenated
[13:24:33] [PASSED] import_concatenated_is_atomic
[13:24:33] [PASSED] import_unsupported_major
[13:24:33] [PASSED] import_newer_minor
[13:24:33] [PASSED] import_other_device
[13:24:33] [PASSED] import_same_name_other_device
[13:24:33] [PASSED] import_duplicate_is_atomic
[13:24:33] [PASSED] import_already_imported
[13:24:33] [PASSED] import_duplicate_keys
[13:24:33] [PASSED] import_missing_keys
[13:24:33] [PASSED] import_zero_values
[13:24:33] [PASSED] import_invalid_num_vfs
[13:24:33] [PASSED] import_over_max_vfs
[13:24:33] [PASSED] import_invalid_pf_priority
[13:24:33] [PASSED] import_invalid_vf_priority
[13:24:33] [PASSED] import_invalid_name
[13:24:33] [PASSED] import_invalid_description
[13:24:33] [PASSED] import_invalid_devids
[13:24:33] [PASSED] import_too_many_profiles
[13:24:33] [PASSED] import_invalid_blob_size
[13:24:33] [PASSED] replace_profiles
[13:24:33] [PASSED] replace_invalid_keeps_profiles
[13:24:33] [PASSED] replace_other_device_keeps_profiles
[13:24:33] [PASSED] replace_empty_deletes_all
[13:24:33] [PASSED] replace_frees_space
[13:24:33] [PASSED] replace_busy
[13:24:33] [PASSED] replace_held
[13:24:33] =================== [PASSED] pf_profiles ===================
[13:24:33] ================= pf_service (11 subtests) =================
[13:24:33] [PASSED] pf_negotiate_any
[13:24:33] [PASSED] pf_negotiate_base_match
[13:24:33] [PASSED] pf_negotiate_base_newer
[13:24:33] [PASSED] pf_negotiate_base_next
[13:24:33] [SKIPPED] pf_negotiate_base_older (no older minor)
[13:24:33] [PASSED] pf_negotiate_base_prev
[13:24:33] [PASSED] pf_negotiate_latest_match
[13:24:33] [PASSED] pf_negotiate_latest_newer
[13:24:33] [PASSED] pf_negotiate_latest_next
[13:24:33] [SKIPPED] pf_negotiate_latest_older (no older minor)
[13:24:33] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[13:24:33] =================== [PASSED] pf_service ====================
[13:24:33] ================= xe_guc_g2g (2 subtests) ==================
[13:24:33] ============== xe_live_guc_g2g_kunit_default  ==============
[13:24:33] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[13:24:33] ============== xe_live_guc_g2g_kunit_allmem  ===============
[13:24:33] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[13:24:33] =================== [SKIPPED] xe_guc_g2g ===================
[13:24:33] =================== xe_mocs (2 subtests) ===================
[13:24:33] ================ xe_live_mocs_kernel_kunit  ================
[13:24:33] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[13:24:33] ================ xe_live_mocs_reset_kunit  =================
[13:24:33] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[13:24:33] ==================== [SKIPPED] xe_mocs =====================
[13:24:33] ================= xe_migrate (3 subtests) ==================
[13:24:33] ================= xe_migrate_sanity_kunit  =================
[13:24:33] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[13:24:33] ================== xe_validate_ccs_kunit  ==================
[13:24:33] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[13:24:33] ============= xe_migrate_access_memory_kunit  ==============
[13:24:33] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[13:24:33] =================== [SKIPPED] xe_migrate ===================
[13:24:33] ================== xe_dma_buf (1 subtest) ==================
[13:24:33] ==================== xe_dma_buf_kunit  =====================
[13:24:33] ================ [SKIPPED] xe_dma_buf_kunit ================
[13:24:33] =================== [SKIPPED] xe_dma_buf ===================
[13:24:33] ================= xe_bo_shrink (1 subtest) =================
[13:24:33] =================== xe_bo_shrink_kunit  ====================
[13:24:33] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[13:24:33] ================== [SKIPPED] xe_bo_shrink ==================
[13:24:33] ==================== xe_bo (2 subtests) ====================
[13:24:33] ================== xe_ccs_migrate_kunit  ===================
[13:24:33] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[13:24:33] ==================== xe_bo_evict_kunit  ====================
[13:24:33] =============== [SKIPPED] xe_bo_evict_kunit ================
[13:24:33] ===================== [SKIPPED] xe_bo ======================
[13:24:33] =================== xe_any (9 subtests) ====================
[13:24:33] [PASSED] test_to_xe
[13:24:33] [PASSED] test_to_dev
[13:24:33] [PASSED] test_to_pdev
[13:24:33] [PASSED] test_to_drm
[13:24:33] [PASSED] test_if_pdev
[13:24:33] [PASSED] test_if_xe
[13:24:33] [PASSED] test_if_tile
[13:24:33] [PASSED] test_if_gt
[13:24:33] [PASSED] test_to_id
[13:24:33] ===================== [PASSED] xe_any ======================
[13:24:33] ==================== args (13 subtests) ====================
[13:24:33] [PASSED] count_args_test
[13:24:33] [PASSED] call_args_example
[13:24:33] [PASSED] call_args_test
[13:24:33] [PASSED] drop_first_arg_example
[13:24:33] [PASSED] drop_first_arg_test
[13:24:33] [PASSED] first_arg_example
[13:24:33] [PASSED] first_arg_test
[13:24:33] [PASSED] last_arg_example
[13:24:33] [PASSED] last_arg_test
[13:24:33] [PASSED] pick_arg_example
[13:24:33] [PASSED] if_args_example
[13:24:33] [PASSED] if_args_test
[13:24:33] [PASSED] sep_comma_example
[13:24:33] ====================== [PASSED] args =======================
[13:24:33] =================== xe_pci (3 subtests) ====================
[13:24:33] ==================== check_graphics_ip  ====================
[13:24:33] [PASSED] 12.00 Xe_LP
[13:24:33] [PASSED] 12.10 Xe_LP+
[13:24:33] [PASSED] 12.55 Xe_HPG
[13:24:33] [PASSED] 12.60 Xe_HPC
[13:24:33] [PASSED] 12.70 Xe_LPG
[13:24:33] [PASSED] 12.71 Xe_LPG
[13:24:33] [PASSED] 12.74 Xe_LPG+
[13:24:33] [PASSED] 20.01 Xe2_HPG
[13:24:33] [PASSED] 20.02 Xe2_HPG
[13:24:33] [PASSED] 20.04 Xe2_LPG
[13:24:33] [PASSED] 30.00 Xe3_LPG
[13:24:33] [PASSED] 30.01 Xe3_LPG
[13:24:33] [PASSED] 30.03 Xe3_LPG
[13:24:33] [PASSED] 30.04 Xe3_LPG
[13:24:33] [PASSED] 30.05 Xe3_LPG
[13:24:33] [PASSED] 35.10 Xe3p_LPG
[13:24:33] [PASSED] 35.11 Xe3p_XPC
[13:24:33] ================ [PASSED] check_graphics_ip ================
[13:24:33] ===================== check_media_ip  ======================
[13:24:33] [PASSED] 12.00 Xe_M
[13:24:33] [PASSED] 12.55 Xe_HPM
[13:24:33] [PASSED] 13.00 Xe_LPM+
[13:24:33] [PASSED] 13.01 Xe2_HPM
[13:24:33] [PASSED] 20.00 Xe2_LPM
[13:24:33] [PASSED] 30.00 Xe3_LPM
[13:24:33] [PASSED] 30.02 Xe3_LPM
[13:24:33] [PASSED] 35.00 Xe3p_LPM
[13:24:33] [PASSED] 35.03 Xe3p_HPM
[13:24:33] ================= [PASSED] check_media_ip ==================
[13:24:33] =================== check_platform_desc  ===================
[13:24:33] [PASSED] 0x9A60 (TIGERLAKE)
[13:24:33] [PASSED] 0x9A68 (TIGERLAKE)
[13:24:33] [PASSED] 0x9A70 (TIGERLAKE)
[13:24:33] [PASSED] 0x9A40 (TIGERLAKE)
[13:24:33] [PASSED] 0x9A49 (TIGERLAKE)
[13:24:33] [PASSED] 0x9A59 (TIGERLAKE)
[13:24:33] [PASSED] 0x9A78 (TIGERLAKE)
[13:24:33] [PASSED] 0x9AC0 (TIGERLAKE)
[13:24:33] [PASSED] 0x9AC9 (TIGERLAKE)
[13:24:33] [PASSED] 0x9AD9 (TIGERLAKE)
[13:24:33] [PASSED] 0x9AF8 (TIGERLAKE)
[13:24:33] [PASSED] 0x4C80 (ROCKETLAKE)
[13:24:33] [PASSED] 0x4C8A (ROCKETLAKE)
[13:24:33] [PASSED] 0x4C8B (ROCKETLAKE)
[13:24:33] [PASSED] 0x4C8C (ROCKETLAKE)
[13:24:33] [PASSED] 0x4C90 (ROCKETLAKE)
[13:24:33] [PASSED] 0x4C9A (ROCKETLAKE)
[13:24:33] [PASSED] 0x4680 (ALDERLAKE_S)
[13:24:33] [PASSED] 0x4682 (ALDERLAKE_S)
[13:24:33] [PASSED] 0x4688 (ALDERLAKE_S)
[13:24:33] [PASSED] 0x468A (ALDERLAKE_S)
[13:24:33] [PASSED] 0x468B (ALDERLAKE_S)
[13:24:33] [PASSED] 0x4690 (ALDERLAKE_S)
[13:24:33] [PASSED] 0x4692 (ALDERLAKE_S)
[13:24:33] [PASSED] 0x4693 (ALDERLAKE_S)
[13:24:33] [PASSED] 0x46A0 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46A1 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46A2 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46A3 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46A6 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46A8 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46AA (ALDERLAKE_P)
[13:24:33] [PASSED] 0x462A (ALDERLAKE_P)
[13:24:33] [PASSED] 0x4626 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x4628 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46B0 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46B1 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46B2 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46B3 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46C0 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46C1 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46C2 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46C3 (ALDERLAKE_P)
[13:24:33] [PASSED] 0x46D0 (ALDERLAKE_N)
[13:24:33] [PASSED] 0x46D1 (ALDERLAKE_N)
[13:24:33] [PASSED] 0x46D2 (ALDERLAKE_N)
[13:24:33] [PASSED] 0x46D3 (ALDERLAKE_N)
[13:24:33] [PASSED] 0x46D4 (ALDERLAKE_N)
[13:24:33] [PASSED] 0xA721 (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7A1 (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7A9 (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7AC (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7AD (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA720 (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7A0 (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7A8 (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7AA (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA7AB (ALDERLAKE_P)
[13:24:33] [PASSED] 0xA780 (ALDERLAKE_S)
[13:24:33] [PASSED] 0xA781 (ALDERLAKE_S)
[13:24:33] [PASSED] 0xA782 (ALDERLAKE_S)
[13:24:33] [PASSED] 0xA783 (ALDERLAKE_S)
[13:24:33] [PASSED] 0xA788 (ALDERLAKE_S)
[13:24:33] [PASSED] 0xA789 (ALDERLAKE_S)
[13:24:33] [PASSED] 0xA78A (ALDERLAKE_S)
[13:24:33] [PASSED] 0xA78B (ALDERLAKE_S)
[13:24:33] [PASSED] 0x4905 (DG1)
[13:24:33] [PASSED] 0x4906 (DG1)
[13:24:33] [PASSED] 0x4907 (DG1)
[13:24:33] [PASSED] 0x4908 (DG1)
[13:24:33] [PASSED] 0x4909 (DG1)
[13:24:33] [PASSED] 0x56C0 (DG2)
[13:24:33] [PASSED] 0x56C2 (DG2)
[13:24:33] [PASSED] 0x56C1 (DG2)
[13:24:33] [PASSED] 0x7D51 (METEORLAKE)
[13:24:33] [PASSED] 0x7DD1 (METEORLAKE)
[13:24:33] [PASSED] 0x7D41 (METEORLAKE)
[13:24:33] [PASSED] 0x7D67 (METEORLAKE)
[13:24:33] [PASSED] 0xB640 (METEORLAKE)
[13:24:33] [PASSED] 0x56A0 (DG2)
[13:24:33] [PASSED] 0x56A1 (DG2)
[13:24:33] [PASSED] 0x56A2 (DG2)
[13:24:33] [PASSED] 0x56BE (DG2)
[13:24:33] [PASSED] 0x56BF (DG2)
[13:24:33] [PASSED] 0x5690 (DG2)
[13:24:33] [PASSED] 0x5691 (DG2)
[13:24:33] [PASSED] 0x5692 (DG2)
[13:24:33] [PASSED] 0x56A5 (DG2)
[13:24:33] [PASSED] 0x56A6 (DG2)
[13:24:33] [PASSED] 0x56B0 (DG2)
[13:24:33] [PASSED] 0x56B1 (DG2)
[13:24:33] [PASSED] 0x56BA (DG2)
[13:24:33] [PASSED] 0x56BB (DG2)
[13:24:33] [PASSED] 0x56BC (DG2)
[13:24:33] [PASSED] 0x56BD (DG2)
[13:24:33] [PASSED] 0x5693 (DG2)
[13:24:33] [PASSED] 0x5694 (DG2)
[13:24:33] [PASSED] 0x5695 (DG2)
[13:24:33] [PASSED] 0x56A3 (DG2)
[13:24:33] [PASSED] 0x56A4 (DG2)
[13:24:33] [PASSED] 0x56B2 (DG2)
[13:24:33] [PASSED] 0x56B3 (DG2)
[13:24:33] [PASSED] 0x5696 (DG2)
[13:24:33] [PASSED] 0x5697 (DG2)
[13:24:33] [PASSED] 0xB69 (PVC)
[13:24:33] [PASSED] 0xB6E (PVC)
[13:24:33] [PASSED] 0xBD4 (PVC)
[13:24:33] [PASSED] 0xBD5 (PVC)
[13:24:33] [PASSED] 0xBD6 (PVC)
[13:24:33] [PASSED] 0xBD7 (PVC)
[13:24:33] [PASSED] 0xBD8 (PVC)
[13:24:33] [PASSED] 0xBD9 (PVC)
[13:24:33] [PASSED] 0xBDA (PVC)
[13:24:33] [PASSED] 0xBDB (PVC)
[13:24:33] [PASSED] 0xBE0 (PVC)
[13:24:33] [PASSED] 0xBE1 (PVC)
[13:24:33] [PASSED] 0xBE5 (PVC)
[13:24:33] [PASSED] 0x7D40 (METEORLAKE)
[13:24:33] [PASSED] 0x7D45 (METEORLAKE)
[13:24:33] [PASSED] 0x7D55 (METEORLAKE)
[13:24:33] [PASSED] 0x7D60 (METEORLAKE)
[13:24:33] [PASSED] 0x7DD5 (METEORLAKE)
[13:24:33] [PASSED] 0x6420 (LUNARLAKE)
[13:24:33] [PASSED] 0x64A0 (LUNARLAKE)
[13:24:33] [PASSED] 0x64B0 (LUNARLAKE)
[13:24:33] [PASSED] 0xE202 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE209 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE20B (BATTLEMAGE)
[13:24:33] [PASSED] 0xE20C (BATTLEMAGE)
[13:24:33] [PASSED] 0xE20D (BATTLEMAGE)
[13:24:33] [PASSED] 0xE210 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE211 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE212 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE216 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE220 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE221 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE222 (BATTLEMAGE)
[13:24:33] [PASSED] 0xE223 (BATTLEMAGE)
[13:24:33] [PASSED] 0xB080 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB081 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB082 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB083 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB084 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB085 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB086 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB087 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB08F (PANTHERLAKE)
[13:24:33] [PASSED] 0xB090 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB0A0 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB0A1 (PANTHERLAKE)
[13:24:33] [PASSED] 0xB0B0 (PANTHERLAKE)
[13:24:33] [PASSED] 0xFD80 (PANTHERLAKE)
[13:24:33] [PASSED] 0xFD81 (PANTHERLAKE)
[13:24:33] [PASSED] 0xD740 (NOVALAKE_S)
[13:24:33] [PASSED] 0xD741 (NOVALAKE_S)
[13:24:33] [PASSED] 0xD742 (NOVALAKE_S)
[13:24:33] [PASSED] 0xD743 (NOVALAKE_S)
[13:24:33] [PASSED] 0xD745 (NOVALAKE_S)
[13:24:33] [PASSED] 0xD74A (NOVALAKE_S)
[13:24:33] [PASSED] 0xD74B (NOVALAKE_S)
[13:24:33] [PASSED] 0x674C (CRESCENTISLAND)
[13:24:33] [PASSED] 0x674D (CRESCENTISLAND)
[13:24:33] [PASSED] 0x674E (CRESCENTISLAND)
[13:24:33] [PASSED] 0x674F (CRESCENTISLAND)
[13:24:33] [PASSED] 0x6750 (CRESCENTISLAND)
[13:24:33] [PASSED] 0x6751 (CRESCENTISLAND)
[13:24:33] [PASSED] 0x6752 (CRESCENTISLAND)
[13:24:33] [PASSED] 0x6753 (CRESCENTISLAND)
[13:24:33] [PASSED] 0x6754 (CRESCENTISLAND)
[13:24:33] [PASSED] 0x6755 (CRESCENTISLAND)
[13:24:33] [PASSED] 0x6756 (CRESCENTISLAND)
[13:24:33] [PASSED] 0xD74F (NOVALAKE_P)
[13:24:33] [PASSED] 0xD750 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD751 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD752 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD753 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD754 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD755 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD756 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD757 (NOVALAKE_P)
[13:24:33] [PASSED] 0xD75F (NOVALAKE_P)
[13:24:33] =============== [PASSED] check_platform_desc ===============
[13:24:33] ===================== [PASSED] xe_pci ======================
[13:24:33] ============= xe_rtp_tables_test (5 subtests) ==============
[13:24:33] ================== xe_rtp_table_gt_test  ===================
[13:24:33] [PASSED] gt_was/14011060649
[13:24:33] [PASSED] gt_was/14011059788
[13:24:33] [PASSED] gt_was/14015795083
[13:24:33] [PASSED] gt_was/16021867713
[13:24:33] [PASSED] gt_was/14019449301
[13:24:33] [PASSED] gt_was/16028005424
[13:24:33] [PASSED] gt_was/14026578760
[13:24:33] [PASSED] gt_was/1409420604
[13:24:33] [PASSED] gt_was/1408615072
[13:24:33] [PASSED] gt_was/22010523718
[13:24:33] [PASSED] gt_was/14011006942
[13:24:33] [PASSED] gt_was/14014830051
[13:24:33] [PASSED] gt_was/18018781329
[13:24:33] [PASSED] gt_was/1509235366
[13:24:33] [PASSED] gt_was/18018781329
[13:24:33] [PASSED] gt_was/16016694945
[13:24:33] [PASSED] gt_was/14018575942
[13:24:33] [PASSED] gt_was/22016670082
[13:24:33] [PASSED] gt_was/22016670082
[13:24:33] [PASSED] gt_was/14017421178
[13:24:33] [PASSED] gt_was/16025250150
[13:24:33] [PASSED] gt_was/14021871409
[13:24:33] [PASSED] gt_was/16021865536
[13:24:33] [PASSED] gt_was/14021486841
[13:24:33] [PASSED] gt_was/14025160223
[13:24:33] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[13:24:33] [PASSED] gt_was/14025635424
[13:24:33] [PASSED] gt_was/16028005424
[13:24:33] [PASSED] gt_was/15019958655
[13:24:33] ============== [PASSED] xe_rtp_table_gt_test ===============
[13:24:33] ================== xe_rtp_table_gt_test  ===================
[13:24:33] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[13:24:33] [PASSED] gt_tunings/Tuning: 32B Access Enable
[13:24:33] [PASSED] gt_tunings/Tuning: L3 cache
[13:24:33] [PASSED] gt_tunings/Tuning: L3 cache - media
[13:24:33] [PASSED] gt_tunings/Tuning: Compression Overfetch
[13:24:33] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[13:24:33] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[13:24:33] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[13:24:33] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[13:24:33] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[13:24:33] [PASSED] gt_tunings/Tuning: Stateless compression control
[13:24:33] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[13:24:33] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[13:24:33] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[13:24:33] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[13:24:33] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[13:24:33] ============== [PASSED] xe_rtp_table_gt_test ===============
[13:24:33] ================== xe_rtp_table_oob_test  ==================
[13:24:33] [PASSED] oob_was/1607983814
[13:24:33] [PASSED] oob_was/16010904313
[13:24:33] [PASSED] oob_was/18022495364
[13:24:33] [PASSED] oob_was/22012773006
[13:24:33] [PASSED] oob_was/14014475959
[13:24:33] [PASSED] oob_was/22011391025
[13:24:33] [PASSED] oob_was/22012727170
[13:24:33] [PASSED] oob_was/22012727685
[13:24:33] [PASSED] oob_was/22016596838
[13:24:33] [PASSED] oob_was/18020744125
[13:24:33] [PASSED] oob_was/1409600907
[13:24:33] [PASSED] oob_was/22014953428
[13:24:33] [PASSED] oob_was/16017236439
[13:24:33] [PASSED] oob_was/14019821291
[13:24:33] [PASSED] oob_was/14015076503
[13:24:33] [PASSED] oob_was/22016122933
[13:24:33] [PASSED] oob_was/14018913170
[13:24:33] [PASSED] oob_was/14018094691
[13:24:33] [PASSED] oob_was/18024947630
[13:24:33] [PASSED] oob_was/16022287689
[13:24:33] [PASSED] oob_was/13011645652
[13:24:33] [PASSED] oob_was/14022293748
[13:24:33] [PASSED] oob_was/22019794406
[13:24:33] [PASSED] oob_was/22019338487
[13:24:33] [PASSED] oob_was/16023588340
[13:24:33] [PASSED] oob_was/14019789679
[13:24:33] [PASSED] oob_was/14022866841
[13:24:33] [PASSED] oob_was/16021333562
[13:24:33] [PASSED] oob_was/14016712196
[13:24:33] [PASSED] oob_was/14015568240
[13:24:33] [PASSED] oob_was/18013179988
[13:24:33] [PASSED] oob_was/1508761755
[13:24:33] [PASSED] oob_was/16023105232
[13:24:33] [PASSED] oob_was/16026508708
[13:24:33] [PASSED] oob_was/14020001231
[13:24:33] [PASSED] oob_was/16023683509
[13:24:33] [PASSED] oob_was/14025515070
[13:24:33] [PASSED] oob_was/15015404425_disable
[13:24:33] [PASSED] oob_was/16026007364
[13:24:33] [PASSED] oob_was/14020316580
[13:24:33] [PASSED] oob_was/14025883347
[13:24:33] [PASSED] oob_was/16029380221
[13:24:33] [PASSED] oob_was/22022079272
[13:24:33] [PASSED] oob_was/16029897822
[13:24:33] [PASSED] oob_was/14026539277
[13:24:33] [PASSED] oob_was/14028564128
[13:24:33] [PASSED] oob_was/14027054324
[13:24:33] [PASSED] oob_was/14025941587
[13:24:33] [PASSED] oob_was/16030224309
[13:24:33] [PASSED] oob_was/14028709524
[13:24:33] [PASSED] oob_was/14028250015
[13:24:33] [PASSED] oob_was/16031259911
[13:24:33] [PASSED] oob_was/14028597154
[13:24:33] ============== [PASSED] xe_rtp_table_oob_test ==============
[13:24:33] ================ xe_rtp_table_dev_oob_test  ================
[13:24:33] [PASSED] device_oob_was/22010954014
[13:24:33] [PASSED] device_oob_was/15015404425
[13:24:33] [PASSED] device_oob_was/22019338487_display
[13:24:33] [PASSED] device_oob_was/14022085890
[13:24:33] [PASSED] device_oob_was/14026633728
[13:24:33] [PASSED] device_oob_was/14026746987
[13:24:33] [PASSED] device_oob_was/14026779378
[13:24:33] [PASSED] device_oob_was/14028586678
[13:24:33] [PASSED] device_oob_was/14028434957
[13:24:33] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[13:24:33] ========== xe_rtp_table_missing_upper_bound_test  ==========
[13:24:33] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[13:24:33] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[13:24:33] [PASSED] register_whitelist/1806527549
[13:24:33] [PASSED] register_whitelist/allow_read_ctx_timestamp
[13:24:33] [PASSED] register_whitelist/allow_read_queue_timestamp
[13:24:33] [PASSED] register_whitelist/16014440446
[13:24:33] [PASSED] register_whitelist/16017236439
[13:24:33] [PASSED] register_whitelist/16020183090
[13:24:33] [PASSED] register_whitelist/14024997852
[13:24:33] [PASSED] register_whitelist/14024997852
[13:24:33] [PASSED] register_whitelist/16032579288
[13:24:33] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[13:24:33] =============== [PASSED] xe_rtp_tables_test ================
[13:24:33] =================== xe_rtp (3 subtests) ====================
[13:24:33] =================== xe_rtp_rules_tests  ====================
[13:24:33] [PASSED] no
[13:24:33] [PASSED] yes
[13:24:33] [PASSED] no-and-no
[13:24:33] [PASSED] no-and-yes
[13:24:33] [PASSED] yes-and-no
[13:24:33] [PASSED] yes-and-yes
[13:24:33] [PASSED] no-or-no
[13:24:33] [PASSED] no-or-yes
[13:24:33] [PASSED] yes-or-no
[13:24:33] [PASSED] yes-or-yes
[13:24:33] [PASSED] no-yes-or-yes-no
[13:24:33] [PASSED] no-yes-or-yes-yes
[13:24:33] [PASSED] yes-yes-or-no-yes
[13:24:33] [PASSED] yes-yes-or-yes-yes
[13:24:33] [PASSED] no-no-or-yes-or-no
[13:24:33] [PASSED] or
[13:24:33] [PASSED] or-yes
[13:24:33] [PASSED] or-no
[13:24:33] [PASSED] yes-or
[13:24:33] [PASSED] no-or
[13:24:33] [PASSED] no-or-or-yes
[13:24:33] [PASSED] yes-or-or-no
[13:24:33] [PASSED] no-or-or-no
[13:24:33] [PASSED] missing-context-engine-class
[13:24:33] [PASSED] missing-context-engine-class-or-yes
[13:24:33] [PASSED] missing-context-engine-class-or-or-yes
[13:24:33] =============== [PASSED] xe_rtp_rules_tests ================
[13:24:33] =============== xe_rtp_process_to_sr_tests  ================
[13:24:33] [PASSED] coalesce-same-reg
[13:24:33] [PASSED] coalesce-same-reg-literal-and-func
[13:24:33] [PASSED] no-match-no-add
[13:24:33] [PASSED] two-regs-two-entries
[13:24:33] [PASSED] clr-one-set-other
[13:24:33] [PASSED] set-field
[13:24:33] [PASSED] conflict-duplicate
[13:24:33] [PASSED] conflict-not-disjoint
[13:24:33] [PASSED] conflict-not-disjoint-literal-and-func
[13:24:33] [PASSED] conflict-reg-type
[13:24:33] [PASSED] bad-mcr-reg-forced-to-regular
[13:24:33] [PASSED] bad-regular-reg-forced-to-mcr
[13:24:33] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[13:24:33] ================== xe_rtp_process_tests  ===================
[13:24:33] [PASSED] active1
[13:24:33] [PASSED] active2
[13:24:33] [PASSED] active-inactive
[13:24:33] [PASSED] inactive-active
[13:24:33] [PASSED] inactive-active-inactive
[13:24:33] [PASSED] inactive-inactive-inactive
[13:24:33] ============== [PASSED] xe_rtp_process_tests ===============
[13:24:33] ===================== [PASSED] xe_rtp ======================
[13:24:33] ==================== xe_wa (1 subtest) =====================
[13:24:33] ======================== xe_wa_gt  =========================
[13:24:33] [PASSED] TIGERLAKE B0
[13:24:33] [PASSED] DG1 A0
[13:24:33] [PASSED] DG1 B0
[13:24:33] [PASSED] ALDERLAKE_S A0
[13:24:33] [PASSED] ALDERLAKE_S B0
[13:24:33] [PASSED] ALDERLAKE_S C0
[13:24:33] [PASSED] ALDERLAKE_S D0
[13:24:33] [PASSED] ALDERLAKE_P A0
[13:24:33] [PASSED] ALDERLAKE_P B0
[13:24:33] [PASSED] ALDERLAKE_P C0
[13:24:33] [PASSED] ALDERLAKE_S RPLS D0
[13:24:33] [PASSED] ALDERLAKE_P RPLU E0
[13:24:33] [PASSED] DG2 G10 C0
[13:24:33] [PASSED] DG2 G11 B1
[13:24:33] [PASSED] DG2 G12 A1
[13:24:33] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[13:24:33] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[13:24:33] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[13:24:33] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[13:24:33] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[13:24:33] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[13:24:33] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[13:24:33] ==================== [PASSED] xe_wa_gt =====================
[13:24:33] ====================== [PASSED] xe_wa ======================
[13:24:33] ============================================================
[13:24:33] Testing complete. Ran 943 tests: passed: 914, skipped: 29
[13:24:33] Elapsed time: 42.479s total, 2.639s configuring, 39.023s building, 0.761s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[13:24:33] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[13:24:36] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[13:25:01] Starting KUnit Kernel (1/1)...
[13:25:01] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[13:25:02] ============ drm_test_pick_cmdline (2 subtests) ============
[13:25:02] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[13:25:02] =============== drm_test_pick_cmdline_named  ===============
[13:25:02] [PASSED] NTSC
[13:25:02] [PASSED] NTSC-J
[13:25:02] [PASSED] PAL
[13:25:02] [PASSED] PAL-M
[13:25:02] =========== [PASSED] drm_test_pick_cmdline_named ===========
[13:25:02] ============== [PASSED] drm_test_pick_cmdline ==============
[13:25:02] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[13:25:02] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[13:25:02] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[13:25:02] =========== drm_validate_clone_mode (2 subtests) ===========
[13:25:02] ============== drm_test_check_in_clone_mode  ===============
[13:25:02] [PASSED] in_clone_mode
[13:25:02] [PASSED] not_in_clone_mode
[13:25:02] ========== [PASSED] drm_test_check_in_clone_mode ===========
[13:25:02] =============== drm_test_check_valid_clones  ===============
[13:25:02] [PASSED] not_in_clone_mode
[13:25:02] [PASSED] valid_clone
[13:25:02] [PASSED] invalid_clone
[13:25:02] =========== [PASSED] drm_test_check_valid_clones ===========
[13:25:02] ============= [PASSED] drm_validate_clone_mode =============
[13:25:02] ============= drm_validate_modeset (1 subtest) =============
[13:25:02] [PASSED] drm_test_check_connector_changed_modeset
[13:25:02] ============== [PASSED] drm_validate_modeset ===============
[13:25:02] ====== drm_test_bridge_get_current_state (1 subtest) =======
[13:25:02] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[13:25:02] ======== [PASSED] drm_test_bridge_get_current_state ========
[13:25:02] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[13:25:02] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[13:25:02] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[13:25:02] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[13:25:02] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[13:25:02] ============== drm_bridge_alloc (2 subtests) ===============
[13:25:02] [PASSED] drm_test_drm_bridge_alloc_basic
[13:25:02] [PASSED] drm_test_drm_bridge_alloc_get_put
[13:25:02] ================ [PASSED] drm_bridge_alloc =================
[13:25:02] ============= drm_bridge_bus_fmt (5 subtests) ==============
[13:25:02] [PASSED] drm_test_bridge_rgb_yuv_rgb
[13:25:02] [PASSED] drm_test_bridge_must_convert_to_yuv444
[13:25:02] [PASSED] drm_test_bridge_hdmi_auto_rgb
[13:25:02] [PASSED] drm_test_bridge_auto_first
[13:25:02] [PASSED] drm_test_bridge_rgb_yuv_no_path
[13:25:02] =============== [PASSED] drm_bridge_bus_fmt ================
[13:25:02] ============== drm_bridge_chain (2 subtests) ===============
[13:25:02] [PASSED] drm_test_bridge_chain_callback_order
[13:25:02] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[13:25:02] ================ [PASSED] drm_bridge_chain =================
[13:25:02] ============= drm_cmdline_parser (40 subtests) =============
[13:25:02] [PASSED] drm_test_cmdline_force_d_only
[13:25:02] [PASSED] drm_test_cmdline_force_D_only_dvi
[13:25:02] [PASSED] drm_test_cmdline_force_D_only_hdmi
[13:25:02] [PASSED] drm_test_cmdline_force_D_only_not_digital
[13:25:02] [PASSED] drm_test_cmdline_force_e_only
[13:25:02] [PASSED] drm_test_cmdline_res
[13:25:02] [PASSED] drm_test_cmdline_res_vesa
[13:25:02] [PASSED] drm_test_cmdline_res_vesa_rblank
[13:25:02] [PASSED] drm_test_cmdline_res_rblank
[13:25:02] [PASSED] drm_test_cmdline_res_bpp
[13:25:02] [PASSED] drm_test_cmdline_res_refresh
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[13:25:02] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[13:25:02] [PASSED] drm_test_cmdline_res_margins_force_on
[13:25:02] [PASSED] drm_test_cmdline_res_vesa_margins
[13:25:02] [PASSED] drm_test_cmdline_name
[13:25:02] [PASSED] drm_test_cmdline_name_bpp
[13:25:02] [PASSED] drm_test_cmdline_name_option
[13:25:02] [PASSED] drm_test_cmdline_name_bpp_option
[13:25:02] [PASSED] drm_test_cmdline_rotate_0
[13:25:02] [PASSED] drm_test_cmdline_rotate_90
[13:25:02] [PASSED] drm_test_cmdline_rotate_180
[13:25:02] [PASSED] drm_test_cmdline_rotate_270
[13:25:02] [PASSED] drm_test_cmdline_hmirror
[13:25:02] [PASSED] drm_test_cmdline_vmirror
[13:25:02] [PASSED] drm_test_cmdline_margin_options
[13:25:02] [PASSED] drm_test_cmdline_multiple_options
[13:25:02] [PASSED] drm_test_cmdline_bpp_extra_and_option
[13:25:02] [PASSED] drm_test_cmdline_extra_and_option
[13:25:02] [PASSED] drm_test_cmdline_freestanding_options
[13:25:02] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[13:25:02] [PASSED] drm_test_cmdline_panel_orientation
[13:25:02] ================ drm_test_cmdline_invalid  =================
[13:25:02] [PASSED] margin_only
[13:25:02] [PASSED] interlace_only
[13:25:02] [PASSED] res_missing_x
[13:25:02] [PASSED] res_missing_y
[13:25:02] [PASSED] res_bad_y
[13:25:02] [PASSED] res_missing_y_bpp
[13:25:02] [PASSED] res_bad_bpp
[13:25:02] [PASSED] res_bad_refresh
[13:25:02] [PASSED] res_bpp_refresh_force_on_off
[13:25:02] [PASSED] res_invalid_mode
[13:25:02] [PASSED] res_bpp_wrong_place_mode
[13:25:02] [PASSED] name_bpp_refresh
[13:25:02] [PASSED] name_refresh
[13:25:02] [PASSED] name_refresh_wrong_mode
[13:25:02] [PASSED] name_refresh_invalid_mode
[13:25:02] [PASSED] rotate_multiple
[13:25:02] [PASSED] rotate_invalid_val
[13:25:02] [PASSED] rotate_truncated
[13:25:02] [PASSED] invalid_option
[13:25:02] [PASSED] invalid_tv_option
[13:25:02] [PASSED] truncated_tv_option
[13:25:02] ============ [PASSED] drm_test_cmdline_invalid =============
[13:25:02] =============== drm_test_cmdline_tv_options  ===============
[13:25:02] [PASSED] NTSC
[13:25:02] [PASSED] NTSC_443
[13:25:02] [PASSED] NTSC_J
[13:25:02] [PASSED] PAL
[13:25:02] [PASSED] PAL_M
[13:25:02] [PASSED] PAL_N
[13:25:02] [PASSED] SECAM
[13:25:02] [PASSED] MONO_525
[13:25:02] [PASSED] MONO_625
[13:25:02] =========== [PASSED] drm_test_cmdline_tv_options ===========
[13:25:02] =============== [PASSED] drm_cmdline_parser ================
[13:25:02] ========== drmm_connector_hdmi_init (31 subtests) ==========
[13:25:02] [PASSED] drm_test_connector_hdmi_init_valid
[13:25:02] [PASSED] drm_test_connector_hdmi_init_bpc_8
[13:25:02] [PASSED] drm_test_connector_hdmi_init_bpc_10
[13:25:02] [PASSED] drm_test_connector_hdmi_init_bpc_12
[13:25:02] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[13:25:02] [PASSED] drm_test_connector_hdmi_init_bpc_null
[13:25:02] [PASSED] drm_test_connector_hdmi_init_formats_empty
[13:25:02] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[13:25:02] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[13:25:02] [PASSED] supported_formats=0x9 yuv420_allowed=1
[13:25:02] [PASSED] supported_formats=0x9 yuv420_allowed=0
[13:25:02] [PASSED] supported_formats=0x5 yuv420_allowed=1
[13:25:02] [PASSED] supported_formats=0x5 yuv420_allowed=0
[13:25:02] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[13:25:02] [PASSED] drm_test_connector_hdmi_init_null_ddc
[13:25:02] [PASSED] drm_test_connector_hdmi_init_null_hdmi_funcs
[13:25:02] [PASSED] drm_test_connector_hdmi_init_null_product
[13:25:02] [PASSED] drm_test_connector_hdmi_init_null_vendor
[13:25:02] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[13:25:02] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[13:25:02] [PASSED] drm_test_connector_hdmi_init_product_valid
[13:25:02] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[13:25:02] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[13:25:02] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[13:25:02] ========= drm_test_connector_hdmi_init_type_valid  =========
[13:25:02] [PASSED] HDMI-A
[13:25:02] [PASSED] HDMI-B
[13:25:02] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[13:25:02] ======== drm_test_connector_hdmi_init_type_invalid  ========
[13:25:02] [PASSED] Unknown
[13:25:02] [PASSED] VGA
[13:25:02] [PASSED] DVI-I
[13:25:02] [PASSED] DVI-D
[13:25:02] [PASSED] DVI-A
[13:25:02] [PASSED] Composite
[13:25:02] [PASSED] SVIDEO
[13:25:02] [PASSED] LVDS
[13:25:02] [PASSED] Component
[13:25:02] [PASSED] DIN
[13:25:02] [PASSED] DP
[13:25:02] [PASSED] TV
[13:25:02] [PASSED] eDP
[13:25:02] [PASSED] Virtual
[13:25:02] [PASSED] DSI
[13:25:02] [PASSED] DPI
[13:25:02] [PASSED] Writeback
[13:25:02] [PASSED] SPI
[13:25:02] [PASSED] USB
[13:25:02] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[13:25:02] === drm_test_connector_hdmi_init_max_tmds_rate_inferred  ===
[13:25:02] [PASSED] unknown
[13:25:02] [PASSED] 1.0
[13:25:02] [PASSED] 1.1
[13:25:02] [PASSED] 1.2
[13:25:02] [PASSED] 1.3
[13:25:02] [PASSED] 1.4
[13:25:02] [PASSED] 2.0
[13:25:02] [PASSED] 2.1
[13:25:02] [PASSED] 2.2
[13:25:02] === [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_inferred ===
[13:25:02] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override
[13:25:02] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override_hdmi20
[13:25:02] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_at_limit
[13:25:02] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_off_limit
[13:25:02] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_no_version
[13:25:02] [PASSED] drm_test_connector_hdmi_init_scrambler_valid
[13:25:02] [PASSED] drm_test_connector_hdmi_init_scrambler_unsupported
[13:25:02] [PASSED] drm_test_connector_hdmi_init_scrambler_cb_ignored
[13:25:02] ==== drm_test_connector_hdmi_init_scrambler_missing_cb  ====
[13:25:02] [PASSED] scrambler_enable
[13:25:02] [PASSED] scrambler_disable
[13:25:02] [PASSED] scrambler_*
[13:25:02] === [PASSED] drm_test_connector_hdmi_init_scrambler_missing_cb ===
[13:25:02] ============ [PASSED] drmm_connector_hdmi_init =============
[13:25:02] ============= drmm_connector_init (3 subtests) =============
[13:25:02] [PASSED] drm_test_drmm_connector_init
[13:25:02] [PASSED] drm_test_drmm_connector_init_null_ddc
[13:25:02] ========= drm_test_drmm_connector_init_type_valid  =========
[13:25:02] [PASSED] Unknown
[13:25:02] [PASSED] VGA
[13:25:02] [PASSED] DVI-I
[13:25:02] [PASSED] DVI-D
[13:25:02] [PASSED] DVI-A
[13:25:02] [PASSED] Composite
[13:25:02] [PASSED] SVIDEO
[13:25:02] [PASSED] LVDS
[13:25:02] [PASSED] Component
[13:25:02] [PASSED] DIN
[13:25:02] [PASSED] DP
[13:25:02] [PASSED] HDMI-A
[13:25:02] [PASSED] HDMI-B
[13:25:02] [PASSED] TV
[13:25:02] [PASSED] eDP
[13:25:02] [PASSED] Virtual
[13:25:02] [PASSED] DSI
[13:25:02] [PASSED] DPI
[13:25:02] [PASSED] Writeback
[13:25:02] [PASSED] SPI
[13:25:02] [PASSED] USB
[13:25:02] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[13:25:02] =============== [PASSED] drmm_connector_init ===============
[13:25:02] ========= drm_connector_dynamic_init (6 subtests) ==========
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_init
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_init_properties
[13:25:02] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[13:25:02] [PASSED] Unknown
[13:25:02] [PASSED] VGA
[13:25:02] [PASSED] DVI-I
[13:25:02] [PASSED] DVI-D
[13:25:02] [PASSED] DVI-A
[13:25:02] [PASSED] Composite
[13:25:02] [PASSED] SVIDEO
[13:25:02] [PASSED] LVDS
[13:25:02] [PASSED] Component
[13:25:02] [PASSED] DIN
[13:25:02] [PASSED] DP
[13:25:02] [PASSED] HDMI-A
[13:25:02] [PASSED] HDMI-B
[13:25:02] [PASSED] TV
[13:25:02] [PASSED] eDP
[13:25:02] [PASSED] Virtual
[13:25:02] [PASSED] DSI
[13:25:02] [PASSED] DPI
[13:25:02] [PASSED] Writeback
[13:25:02] [PASSED] SPI
[13:25:02] [PASSED] USB
[13:25:02] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[13:25:02] ======== drm_test_drm_connector_dynamic_init_name  =========
[13:25:02] [PASSED] Unknown
[13:25:02] [PASSED] VGA
[13:25:02] [PASSED] DVI-I
[13:25:02] [PASSED] DVI-D
[13:25:02] [PASSED] DVI-A
[13:25:02] [PASSED] Composite
[13:25:02] [PASSED] SVIDEO
[13:25:02] [PASSED] LVDS
[13:25:02] [PASSED] Component
[13:25:02] [PASSED] DIN
[13:25:02] [PASSED] DP
[13:25:02] [PASSED] HDMI-A
[13:25:02] [PASSED] HDMI-B
[13:25:02] [PASSED] TV
[13:25:02] [PASSED] eDP
[13:25:02] [PASSED] Virtual
[13:25:02] [PASSED] DSI
[13:25:02] [PASSED] DPI
[13:25:02] [PASSED] Writeback
[13:25:02] [PASSED] SPI
[13:25:02] [PASSED] USB
[13:25:02] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[13:25:02] =========== [PASSED] drm_connector_dynamic_init ============
[13:25:02] ==== drm_connector_dynamic_register_early (4 subtests) =====
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[13:25:02] ====== [PASSED] drm_connector_dynamic_register_early =======
[13:25:02] ======= drm_connector_dynamic_register (7 subtests) ========
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[13:25:02] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[13:25:02] ========= [PASSED] drm_connector_dynamic_register ==========
[13:25:02] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[13:25:02] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[13:25:02] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[13:25:02] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[13:25:02] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[13:25:02] ========== drm_test_get_tv_mode_from_name_valid  ===========
[13:25:02] [PASSED] NTSC
[13:25:02] [PASSED] NTSC-443
[13:25:02] [PASSED] NTSC-J
[13:25:02] [PASSED] PAL
[13:25:02] [PASSED] PAL-M
[13:25:02] [PASSED] PAL-N
[13:25:02] [PASSED] SECAM
[13:25:02] [PASSED] Mono
[13:25:02] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[13:25:02] [PASSED] drm_test_get_tv_mode_from_name_truncated
[13:25:02] ============ [PASSED] drm_get_tv_mode_from_name ============
[13:25:02] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[13:25:02] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[13:25:02] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[13:25:02] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[13:25:02] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[13:25:02] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[13:25:02] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[13:25:02] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[13:25:02] [PASSED] VIC 96
[13:25:02] [PASSED] VIC 97
[13:25:02] [PASSED] VIC 101
[13:25:02] [PASSED] VIC 102
[13:25:02] [PASSED] VIC 106
[13:25:02] [PASSED] VIC 107
[13:25:02] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[13:25:02] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[13:25:02] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[13:25:02] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[13:25:02] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[13:25:02] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[13:25:02] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[13:25:02] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[13:25:02] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[13:25:02] [PASSED] Automatic
[13:25:02] [PASSED] Full
[13:25:02] [PASSED] Limited 16:235
[13:25:02] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[13:25:02] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[13:25:02] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[13:25:02] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[13:25:02] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[13:25:02] [PASSED] RGB
[13:25:02] [PASSED] YUV 4:2:0
[13:25:02] [PASSED] YUV 4:2:2
[13:25:02] [PASSED] YUV 4:4:4
[13:25:02] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[13:25:02] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[13:25:02] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[13:25:02] ============= drm_damage_helper (21 subtests) ==============
[13:25:02] [PASSED] drm_test_damage_iter_no_damage
[13:25:02] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[13:25:02] [PASSED] drm_test_damage_iter_no_damage_src_moved
[13:25:02] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[13:25:02] [PASSED] drm_test_damage_iter_no_damage_not_visible
[13:25:02] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[13:25:02] [PASSED] drm_test_damage_iter_no_damage_no_fb
[13:25:02] [PASSED] drm_test_damage_iter_simple_damage
[13:25:02] [PASSED] drm_test_damage_iter_single_damage
[13:25:02] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[13:25:02] [PASSED] drm_test_damage_iter_single_damage_outside_src
[13:25:02] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[13:25:02] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[13:25:02] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[13:25:02] [PASSED] drm_test_damage_iter_single_damage_src_moved
[13:25:02] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[13:25:02] [PASSED] drm_test_damage_iter_damage
[13:25:02] [PASSED] drm_test_damage_iter_damage_one_intersect
[13:25:02] [PASSED] drm_test_damage_iter_damage_one_outside
[13:25:02] [PASSED] drm_test_damage_iter_damage_src_moved
[13:25:02] [PASSED] drm_test_damage_iter_damage_not_visible
[13:25:02] ================ [PASSED] drm_damage_helper ================
[13:25:02] ============== drm_dp_mst_helper (3 subtests) ==============
[13:25:02] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[13:25:02] [PASSED] Clock 154000 BPP 30 DSC disabled
[13:25:02] [PASSED] Clock 234000 BPP 30 DSC disabled
[13:25:02] [PASSED] Clock 297000 BPP 24 DSC disabled
[13:25:02] [PASSED] Clock 332880 BPP 24 DSC enabled
[13:25:02] [PASSED] Clock 324540 BPP 24 DSC enabled
[13:25:02] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[13:25:02] ============== drm_test_dp_mst_calc_pbn_div  ===============
[13:25:02] [PASSED] Link rate 2000000 lane count 4
[13:25:02] [PASSED] Link rate 2000000 lane count 2
[13:25:02] [PASSED] Link rate 2000000 lane count 1
[13:25:02] [PASSED] Link rate 1350000 lane count 4
[13:25:02] [PASSED] Link rate 1350000 lane count 2
[13:25:02] [PASSED] Link rate 1350000 lane count 1
[13:25:02] [PASSED] Link rate 1000000 lane count 4
[13:25:02] [PASSED] Link rate 1000000 lane count 2
[13:25:02] [PASSED] Link rate 1000000 lane count 1
[13:25:02] [PASSED] Link rate 810000 lane count 4
[13:25:02] [PASSED] Link rate 810000 lane count 2
[13:25:02] [PASSED] Link rate 810000 lane count 1
[13:25:02] [PASSED] Link rate 540000 lane count 4
[13:25:02] [PASSED] Link rate 540000 lane count 2
[13:25:02] [PASSED] Link rate 540000 lane count 1
[13:25:02] [PASSED] Link rate 270000 lane count 4
[13:25:02] [PASSED] Link rate 270000 lane count 2
[13:25:02] [PASSED] Link rate 270000 lane count 1
[13:25:02] [PASSED] Link rate 162000 lane count 4
[13:25:02] [PASSED] Link rate 162000 lane count 2
[13:25:02] [PASSED] Link rate 162000 lane count 1
[13:25:02] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[13:25:02] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[13:25:02] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[13:25:02] [PASSED] DP_POWER_UP_PHY with port number
[13:25:02] [PASSED] DP_POWER_DOWN_PHY with port number
[13:25:02] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[13:25:02] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[13:25:02] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[13:25:02] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[13:25:02] [PASSED] DP_QUERY_PAYLOAD with port number
[13:25:02] [PASSED] DP_QUERY_PAYLOAD with VCPI
[13:25:02] [PASSED] DP_REMOTE_DPCD_READ with port number
[13:25:02] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[13:25:02] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[13:25:02] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[13:25:02] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[13:25:02] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[13:25:02] [PASSED] DP_REMOTE_I2C_READ with port number
[13:25:02] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[13:25:02] [PASSED] DP_REMOTE_I2C_READ with transactions array
[13:25:02] [PASSED] DP_REMOTE_I2C_WRITE with port number
[13:25:02] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[13:25:02] [PASSED] DP_REMOTE_I2C_WRITE with data array
[13:25:02] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[13:25:02] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[13:25:02] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[13:25:02] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[13:25:02] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[13:25:02] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[13:25:02] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[13:25:02] ================ [PASSED] drm_dp_mst_helper ================
[13:25:02] ================== drm_exec (7 subtests) ===================
[13:25:02] [PASSED] sanitycheck
[13:25:02] [PASSED] test_lock
[13:25:02] [PASSED] test_lock_unlock
[13:25:02] [PASSED] test_duplicates
[13:25:02] [PASSED] test_prepare
[13:25:02] [PASSED] test_prepare_array
[13:25:02] [PASSED] test_multiple_loops
[13:25:02] ==================== [PASSED] drm_exec =====================
[13:25:02] =========== drm_format_helper_test (17 subtests) ===========
[13:25:02] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[13:25:02] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[13:25:02] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[13:25:02] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[13:25:02] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[13:25:02] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[13:25:02] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[13:25:02] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[13:25:02] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[13:25:02] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[13:25:02] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[13:25:02] ============== drm_test_fb_xrgb8888_to_mono  ===============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[13:25:02] ==================== drm_test_fb_swab  =====================
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ================ [PASSED] drm_test_fb_swab =================
[13:25:02] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[13:25:02] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[13:25:02] [PASSED] single_pixel_source_buffer
[13:25:02] [PASSED] single_pixel_clip_rectangle
[13:25:02] [PASSED] well_known_colors
[13:25:02] [PASSED] destination_pitch
[13:25:02] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[13:25:02] ================= drm_test_fb_clip_offset  =================
[13:25:02] [PASSED] pass through
[13:25:02] [PASSED] horizontal offset
[13:25:02] [PASSED] vertical offset
[13:25:02] [PASSED] horizontal and vertical offset
[13:25:02] [PASSED] horizontal offset (custom pitch)
[13:25:02] [PASSED] vertical offset (custom pitch)
[13:25:02] [PASSED] horizontal and vertical offset (custom pitch)
[13:25:02] ============= [PASSED] drm_test_fb_clip_offset =============
[13:25:02] =================== drm_test_fb_memcpy  ====================
[13:25:02] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[13:25:02] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[13:25:02] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[13:25:02] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[13:25:02] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[13:25:02] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[13:25:02] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[13:25:02] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[13:25:02] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[13:25:02] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[13:25:02] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[13:25:02] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[13:25:02] =============== [PASSED] drm_test_fb_memcpy ================
[13:25:02] ============= [PASSED] drm_format_helper_test ==============
[13:25:02] ================= drm_format (18 subtests) =================
[13:25:02] [PASSED] drm_test_format_block_width_invalid
[13:25:02] [PASSED] drm_test_format_block_width_one_plane
[13:25:02] [PASSED] drm_test_format_block_width_two_plane
[13:25:02] [PASSED] drm_test_format_block_width_three_plane
[13:25:02] [PASSED] drm_test_format_block_width_tiled
[13:25:02] [PASSED] drm_test_format_block_height_invalid
[13:25:02] [PASSED] drm_test_format_block_height_one_plane
[13:25:02] [PASSED] drm_test_format_block_height_two_plane
[13:25:02] [PASSED] drm_test_format_block_height_three_plane
[13:25:02] [PASSED] drm_test_format_block_height_tiled
[13:25:02] [PASSED] drm_test_format_min_pitch_invalid
[13:25:02] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[13:25:02] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[13:25:02] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[13:25:02] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[13:25:02] [PASSED] drm_test_format_min_pitch_two_plane
[13:25:02] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[13:25:02] [PASSED] drm_test_format_min_pitch_tiled
[13:25:02] =================== [PASSED] drm_format ====================
[13:25:02] ============== drm_framebuffer (10 subtests) ===============
[13:25:02] ========== drm_test_framebuffer_check_src_coords  ==========
[13:25:02] [PASSED] Success: source fits into fb
[13:25:02] [PASSED] Fail: overflowing fb with x-axis coordinate
[13:25:02] [PASSED] Fail: overflowing fb with y-axis coordinate
[13:25:02] [PASSED] Fail: overflowing fb with source width
[13:25:02] [PASSED] Fail: overflowing fb with source height
[13:25:02] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[13:25:02] [PASSED] drm_test_framebuffer_cleanup
[13:25:02] =============== drm_test_framebuffer_create  ===============
[13:25:02] [PASSED] ABGR8888 normal sizes
[13:25:02] [PASSED] ABGR8888 max sizes
[13:25:02] [PASSED] ABGR8888 pitch greater than min required
[13:25:02] [PASSED] ABGR8888 pitch less than min required
[13:25:02] [PASSED] ABGR8888 Invalid width
[13:25:02] [PASSED] ABGR8888 Invalid buffer handle
[13:25:02] [PASSED] No pixel format
[13:25:02] [PASSED] ABGR8888 Width 0
[13:25:02] [PASSED] ABGR8888 Height 0
[13:25:02] [PASSED] ABGR8888 Out of bound height * pitch combination
[13:25:02] [PASSED] ABGR8888 Large buffer offset
[13:25:02] [PASSED] ABGR8888 Buffer offset for inexistent plane
[13:25:02] [PASSED] ABGR8888 Invalid flag
[13:25:02] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[13:25:02] [PASSED] ABGR8888 Valid buffer modifier
[13:25:02] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[13:25:02] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[13:25:02] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[13:25:02] [PASSED] NV12 Normal sizes
[13:25:02] [PASSED] NV12 Max sizes
[13:25:02] [PASSED] NV12 Invalid pitch
[13:25:02] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[13:25:02] [PASSED] NV12 different  modifier per-plane
[13:25:02] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[13:25:02] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[13:25:02] [PASSED] NV12 Modifier for inexistent plane
[13:25:02] [PASSED] NV12 Handle for inexistent plane
[13:25:02] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[13:25:02] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[13:25:02] [PASSED] YVU420 Normal sizes
[13:25:02] [PASSED] YVU420 Max sizes
[13:25:02] [PASSED] YVU420 Invalid pitch
[13:25:02] [PASSED] YVU420 Different pitches
[13:25:02] [PASSED] YVU420 Different buffer offsets/pitches
[13:25:02] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[13:25:02] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[13:25:02] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[13:25:02] [PASSED] YVU420 Valid modifier
[13:25:02] [PASSED] YVU420 Different modifiers per plane
[13:25:02] [PASSED] YVU420 Modifier for inexistent plane
[13:25:02] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[13:25:02] [PASSED] X0L2 Normal sizes
[13:25:02] [PASSED] X0L2 Max sizes
[13:25:02] [PASSED] X0L2 Invalid pitch
[13:25:02] [PASSED] X0L2 Pitch greater than minimum required
[13:25:02] [PASSED] X0L2 Handle for inexistent plane
[13:25:02] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[13:25:02] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[13:25:02] [PASSED] X0L2 Valid modifier
[13:25:02] [PASSED] X0L2 Modifier for inexistent plane
[13:25:02] =========== [PASSED] drm_test_framebuffer_create ===========
[13:25:02] [PASSED] drm_test_framebuffer_free
[13:25:02] [PASSED] drm_test_framebuffer_init
[13:25:02] [PASSED] drm_test_framebuffer_init_bad_format
[13:25:02] [PASSED] drm_test_framebuffer_init_dev_mismatch
[13:25:02] [PASSED] drm_test_framebuffer_lookup
[13:25:02] [PASSED] drm_test_framebuffer_lookup_inexistent
[13:25:02] [PASSED] drm_test_framebuffer_modifiers_not_supported
[13:25:02] ================= [PASSED] drm_framebuffer =================
[13:25:02] ================ drm_gem_shmem (8 subtests) ================
[13:25:02] [PASSED] drm_gem_shmem_test_obj_create
[13:25:02] [PASSED] drm_gem_shmem_test_obj_create_private
[13:25:02] [PASSED] drm_gem_shmem_test_pin_pages
[13:25:02] [PASSED] drm_gem_shmem_test_vmap
[13:25:02] [PASSED] drm_gem_shmem_test_get_sg_table
[13:25:02] [PASSED] drm_gem_shmem_test_get_pages_sgt
[13:25:02] [PASSED] drm_gem_shmem_test_madvise
[13:25:02] [PASSED] drm_gem_shmem_test_purge
[13:25:02] ================== [PASSED] drm_gem_shmem ==================
[13:25:02] === drm_atomic_helper_connector_hdmi_check (34 subtests) ===
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[13:25:02] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[13:25:02] [PASSED] Automatic
[13:25:02] [PASSED] Full
[13:25:02] [PASSED] Limited 16:235
[13:25:02] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[13:25:02] [PASSED] drm_test_check_disable_connector
[13:25:02] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[13:25:02] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[13:25:02] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[13:25:02] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[13:25:02] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[13:25:02] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[13:25:02] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[13:25:02] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[13:25:02] [PASSED] drm_test_check_output_bpc_dvi
[13:25:02] [PASSED] drm_test_check_output_bpc_format_vic_1
[13:25:02] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[13:25:02] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[13:25:02] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[13:25:02] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[13:25:02] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[13:25:02] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[13:25:02] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[13:25:02] [PASSED] drm_test_check_scrambler_needed_low_rate
[13:25:02] [PASSED] drm_test_check_scrambler_needed_high_rate
[13:25:02] [PASSED] drm_test_check_scrambler_needed_yuv420
[13:25:02] [PASSED] drm_test_check_scrambler_needed_deep_color
[13:25:02] [PASSED] drm_test_check_scrambler_needed_cleared
[13:25:02] ============ drm_test_check_hdmi_color_format  =============
[13:25:02] [PASSED] AUTO -> RGB
[13:25:02] [PASSED] YCBCR422 -> YUV422
[13:25:02] [PASSED] YCBCR420 -> YUV420
[13:25:02] [PASSED] YCBCR444 -> YUV444
[13:25:02] [PASSED] RGB -> RGB
[13:25:02] ======== [PASSED] drm_test_check_hdmi_color_format =========
[13:25:02] ======== drm_test_check_hdmi_color_format_420_only  ========
[13:25:02] [PASSED] RGB should fail
[13:25:02] [PASSED] YUV444 should fail
[13:25:02] [PASSED] YUV422 should fail
[13:25:02] [PASSED] YUV420 should work
[13:25:02] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[13:25:02] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[13:25:02] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[13:25:02] [PASSED] drm_test_check_broadcast_rgb_value
[13:25:02] [PASSED] drm_test_check_bpc_8_value
[13:25:02] [PASSED] drm_test_check_bpc_10_value
[13:25:02] [PASSED] drm_test_check_bpc_12_value
[13:25:02] [PASSED] drm_test_check_format_value
[13:25:02] [PASSED] drm_test_check_tmds_char_value
[13:25:02] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[13:25:02]  drm_atomic_helper_connector_hdmi_mode_valid (10 subtests) =
[13:25:02] [PASSED] drm_test_check_mode_valid
[13:25:02] [PASSED] drm_test_check_mode_valid_reject
[13:25:02] [PASSED] drm_test_check_mode_valid_reject_rate
[13:25:02] [PASSED] drm_test_check_mode_valid_reject_max_clock
[13:25:02] [PASSED] drm_test_check_mode_valid_reject_inferred_max_tmds_char_rate
[13:25:02] [PASSED] drm_test_check_mode_valid_connector_max_tmds_char_rate_precedes_driver_hook
[13:25:02] [PASSED] drm_test_check_mode_valid_driver_hook_limits_connector_max_tmds_char_rate
[13:25:02] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[13:25:02] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[13:25:02] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[13:25:02] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[13:25:02] = drm_atomic_helper_connector_hdmi_infoframes (6 subtests) =
[13:25:02] [PASSED] drm_test_check_infoframes
[13:25:02] ============== drm_test_check_spd_infoframe  ===============
[13:25:02] [PASSED] shorter-than-field
[13:25:02] [PASSED] whole-field
[13:25:02] ========== [PASSED] drm_test_check_spd_infoframe ===========
[13:25:02] [PASSED] drm_test_check_reject_avi_infoframe
[13:25:02] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[13:25:02] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[13:25:02] [PASSED] drm_test_check_reject_audio_infoframe
[13:25:02] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[13:25:02] ================= drm_managed (2 subtests) =================
[13:25:02] [PASSED] drm_test_managed_release_action
[13:25:02] [PASSED] drm_test_managed_run_action
[13:25:02] =================== [PASSED] drm_managed ===================
[13:25:02] =================== drm_mm (6 subtests) ====================
[13:25:02] [PASSED] drm_test_mm_init
[13:25:02] [PASSED] drm_test_mm_debug
[13:25:02] [PASSED] drm_test_mm_align32
[13:25:02] [PASSED] drm_test_mm_align64
[13:25:02] [PASSED] drm_test_mm_lowest
[13:25:02] [PASSED] drm_test_mm_highest
[13:25:02] ===================== [PASSED] drm_mm ======================
[13:25:02] ============= drm_modes_analog_tv (5 subtests) =============
[13:25:02] [PASSED] drm_test_modes_analog_tv_mono_576i
[13:25:02] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[13:25:02] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[13:25:02] [PASSED] drm_test_modes_analog_tv_pal_576i
[13:25:02] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[13:25:02] =============== [PASSED] drm_modes_analog_tv ===============
[13:25:02] ============== drm_panic_helper (3 subtests) ===============
[13:25:02] ============= drm_test_panic_screen_user_map  ==============
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[13:25:02] ========= [PASSED] drm_test_panic_screen_user_map ==========
[13:25:02] ============= drm_test_panic_screen_user_page  =============
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[13:25:02] ========= [PASSED] drm_test_panic_screen_user_page =========
[13:25:02] ========== drm_test_panic_screen_user_set_pixel  ===========
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[13:25:02] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[13:25:02] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[13:25:02] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[13:25:02] ================ [PASSED] drm_panic_helper =================
[13:25:02] ============== drm_plane_helper (2 subtests) ===============
[13:25:02] =============== drm_test_check_plane_state  ================
[13:25:02] [PASSED] clipping_simple
[13:25:02] [PASSED] clipping_rotate_reflect
[13:25:02] [PASSED] positioning_simple
[13:25:02] [PASSED] upscaling
[13:25:02] [PASSED] downscaling
[13:25:02] [PASSED] rounding1
[13:25:02] [PASSED] rounding2
[13:25:02] [PASSED] rounding3
[13:25:02] [PASSED] rounding4
[13:25:02] =========== [PASSED] drm_test_check_plane_state ============
[13:25:02] =========== drm_test_check_invalid_plane_state  ============
[13:25:02] [PASSED] positioning_invalid
[13:25:02] [PASSED] upscaling_invalid
[13:25:02] [PASSED] downscaling_invalid
[13:25:02] ======= [PASSED] drm_test_check_invalid_plane_state ========
[13:25:02] ================ [PASSED] drm_plane_helper =================
[13:25:02] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[13:25:02] ====== drm_test_connector_helper_tv_get_modes_check  =======
[13:25:02] [PASSED] None
[13:25:02] [PASSED] PAL
[13:25:02] [PASSED] NTSC
[13:25:02] [PASSED] Both, NTSC Default
[13:25:02] [PASSED] Both, PAL Default
[13:25:02] [PASSED] Both, NTSC Default, with PAL on command-line
[13:25:02] [PASSED] Both, PAL Default, with NTSC on command-line
[13:25:02] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[13:25:02] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[13:25:02] ================== drm_rect (10 subtests) ==================
[13:25:02] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[13:25:02] [PASSED] drm_test_rect_clip_scaled_not_clipped
[13:25:02] [PASSED] drm_test_rect_clip_scaled_clipped
[13:25:02] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[13:25:02] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[13:25:02] ================= drm_test_rect_intersect  =================
[13:25:02] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[13:25:02] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[13:25:02] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[13:25:02] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[13:25:02] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[13:25:02] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[13:25:02] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[13:25:02] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[13:25:02] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[13:25:02] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[13:25:02] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[13:25:02] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[13:25:02] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[13:25:02] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[13:25:02] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[13:25:02] ============= [PASSED] drm_test_rect_intersect =============
[13:25:02] ================ drm_test_rect_calc_hscale  ================
[13:25:02] [PASSED] normal use
[13:25:02] [PASSED] out of max range
[13:25:02] [PASSED] out of min range
[13:25:02] [PASSED] zero dst
[13:25:02] [PASSED] negative src
[13:25:02] [PASSED] negative dst
[13:25:02] ============ [PASSED] drm_test_rect_calc_hscale ============
[13:25:02] ================ drm_test_rect_calc_vscale  ================
[13:25:02] [PASSED] normal use
[13:25:02] [PASSED] out of max range
[13:25:02] [PASSED] out of min range
[13:25:02] [PASSED] zero dst
[13:25:02] [PASSED] negative src
[13:25:02] [PASSED] negative dst
[13:25:02] ============ [PASSED] drm_test_rect_calc_vscale ============
[13:25:02] ================== drm_test_rect_rotate  ===================
[13:25:02] [PASSED] reflect-x
[13:25:02] [PASSED] reflect-y
[13:25:02] [PASSED] rotate-0
[13:25:02] [PASSED] rotate-90
[13:25:02] [PASSED] rotate-180
[13:25:02] [PASSED] rotate-270
[13:25:02] ============== [PASSED] drm_test_rect_rotate ===============
[13:25:02] ================ drm_test_rect_rotate_inv  =================
[13:25:02] [PASSED] reflect-x
[13:25:02] [PASSED] reflect-y
[13:25:02] [PASSED] rotate-0
[13:25:02] [PASSED] rotate-90
[13:25:02] [PASSED] rotate-180
[13:25:02] [PASSED] rotate-270
[13:25:02] ============ [PASSED] drm_test_rect_rotate_inv =============
[13:25:02] ==================== [PASSED] drm_rect =====================
[13:25:02] ============ drm_sysfb_modeset_test (1 subtest) ============
[13:25:02] ============ drm_test_sysfb_build_fourcc_list  =============
[13:25:02] [PASSED] no native formats
[13:25:02] [PASSED] XRGB8888 as native format
[13:25:02] [PASSED] remove duplicates
[13:25:02] [PASSED] convert alpha formats
[13:25:02] [PASSED] random formats
[13:25:02] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[13:25:02] ============= [PASSED] drm_sysfb_modeset_test ==============
[13:25:02] ================== drm_fixp (2 subtests) ===================
[13:25:02] [PASSED] drm_test_int2fixp
[13:25:02] [PASSED] drm_test_sm2fixp
[13:25:02] ==================== [PASSED] drm_fixp =====================
[13:25:02] ============================================================
[13:25:02] Testing complete. Ran 701 tests: passed: 701
[13:25:02] Elapsed time: 28.509s total, 2.552s configuring, 25.591s building, 0.361s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[13:25:02] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[13:25:04] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[13:25:15] Starting KUnit Kernel (1/1)...
[13:25:15] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[13:25:15] ================= ttm_device (5 subtests) ==================
[13:25:15] [PASSED] ttm_device_init_basic
[13:25:15] [PASSED] ttm_device_init_multiple
[13:25:15] [PASSED] ttm_device_fini_basic
[13:25:15] [PASSED] ttm_device_init_no_vma_man
[13:25:15] ================== ttm_device_init_pools  ==================
[13:25:15] [PASSED] No DMA allocations, no DMA32 required
[13:25:15] [PASSED] DMA allocations, DMA32 required
[13:25:15] [PASSED] No DMA allocations, DMA32 required
[13:25:15] [PASSED] DMA allocations, no DMA32 required
[13:25:15] ============== [PASSED] ttm_device_init_pools ==============
[13:25:15] =================== [PASSED] ttm_device ====================
[13:25:15] ================== ttm_pool (8 subtests) ===================
[13:25:15] ================== ttm_pool_alloc_basic  ===================
[13:25:15] [PASSED] One page
[13:25:15] [PASSED] More than one page
[13:25:15] [PASSED] Above the allocation limit
[13:25:15] [PASSED] One page, with coherent DMA mappings enabled
[13:25:15] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[13:25:15] ============== [PASSED] ttm_pool_alloc_basic ===============
[13:25:15] ============== ttm_pool_alloc_basic_dma_addr  ==============
[13:25:15] [PASSED] One page
[13:25:15] [PASSED] More than one page
[13:25:15] [PASSED] Above the allocation limit
[13:25:15] [PASSED] One page, with coherent DMA mappings enabled
[13:25:15] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[13:25:15] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[13:25:15] [PASSED] ttm_pool_alloc_order_caching_match
[13:25:15] [PASSED] ttm_pool_alloc_caching_mismatch
[13:25:15] [PASSED] ttm_pool_alloc_order_mismatch
[13:25:15] [PASSED] ttm_pool_free_dma_alloc
[13:25:15] [PASSED] ttm_pool_free_no_dma_alloc
[13:25:15] [PASSED] ttm_pool_fini_basic
[13:25:15] ==================== [PASSED] ttm_pool =====================
[13:25:15] ================ ttm_resource (8 subtests) =================
[13:25:15] ================= ttm_resource_init_basic  =================
[13:25:15] [PASSED] Init resource in TTM_PL_SYSTEM
[13:25:15] [PASSED] Init resource in TTM_PL_VRAM
[13:25:15] [PASSED] Init resource in a private placement
[13:25:15] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[13:25:15] ============= [PASSED] ttm_resource_init_basic =============
[13:25:15] [PASSED] ttm_resource_init_pinned
[13:25:15] [PASSED] ttm_resource_fini_basic
[13:25:15] [PASSED] ttm_resource_manager_init_basic
[13:25:15] [PASSED] ttm_resource_manager_usage_basic
[13:25:15] [PASSED] ttm_resource_manager_set_used_basic
[13:25:15] [PASSED] ttm_sys_man_alloc_basic
[13:25:15] [PASSED] ttm_sys_man_free_basic
[13:25:15] ================== [PASSED] ttm_resource ===================
[13:25:15] =================== ttm_tt (15 subtests) ===================
[13:25:15] ==================== ttm_tt_init_basic  ====================
[13:25:15] [PASSED] Page-aligned size
[13:25:15] [PASSED] Extra pages requested
[13:25:15] ================ [PASSED] ttm_tt_init_basic ================
[13:25:15] [PASSED] ttm_tt_init_misaligned
[13:25:15] [PASSED] ttm_tt_fini_basic
[13:25:15] [PASSED] ttm_tt_fini_sg
[13:25:15] [PASSED] ttm_tt_fini_shmem
[13:25:15] [PASSED] ttm_tt_create_basic
[13:25:15] [PASSED] ttm_tt_create_invalid_bo_type
[13:25:15] [PASSED] ttm_tt_create_ttm_exists
[13:25:15] [PASSED] ttm_tt_create_failed
[13:25:15] [PASSED] ttm_tt_destroy_basic
[13:25:15] [PASSED] ttm_tt_populate_null_ttm
[13:25:15] [PASSED] ttm_tt_populate_populated_ttm
[13:25:15] [PASSED] ttm_tt_unpopulate_basic
[13:25:15] [PASSED] ttm_tt_unpopulate_empty_ttm
[13:25:15] [PASSED] ttm_tt_swapin_basic
[13:25:15] ===================== [PASSED] ttm_tt ======================
[13:25:15] =================== ttm_bo (14 subtests) ===================
[13:25:15] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[13:25:15] [PASSED] Cannot be interrupted and sleeps
[13:25:15] [PASSED] Cannot be interrupted, locks straight away
[13:25:15] [PASSED] Can be interrupted, sleeps
[13:25:15] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[13:25:15] [PASSED] ttm_bo_reserve_locked_no_sleep
[13:25:15] [PASSED] ttm_bo_reserve_no_wait_ticket
[13:25:15] [PASSED] ttm_bo_reserve_double_resv
[13:25:15] [PASSED] ttm_bo_reserve_interrupted
[13:25:15] [PASSED] ttm_bo_reserve_deadlock
[13:25:15] [PASSED] ttm_bo_unreserve_basic
[13:25:15] [PASSED] ttm_bo_unreserve_pinned
[13:25:15] [PASSED] ttm_bo_unreserve_bulk
[13:25:15] [PASSED] ttm_bo_fini_basic
[13:25:15] [PASSED] ttm_bo_fini_shared_resv
[13:25:15] [PASSED] ttm_bo_pin_basic
[13:25:15] [PASSED] ttm_bo_pin_unpin_resource
[13:25:15] [PASSED] ttm_bo_multiple_pin_one_unpin
[13:25:15] ===================== [PASSED] ttm_bo ======================
[13:25:15] ============== ttm_bo_validate (22 subtests) ===============
[13:25:15] ============== ttm_bo_init_reserved_sys_man  ===============
[13:25:15] [PASSED] Buffer object for userspace
[13:25:15] [PASSED] Kernel buffer object
[13:25:15] [PASSED] Shared buffer object
[13:25:15] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[13:25:15] ============== ttm_bo_init_reserved_mock_man  ==============
[13:25:15] [PASSED] Buffer object for userspace
[13:25:15] [PASSED] Kernel buffer object
[13:25:15] [PASSED] Shared buffer object
[13:25:15] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[13:25:15] [PASSED] ttm_bo_init_reserved_resv
[13:25:15] ================== ttm_bo_validate_basic  ==================
[13:25:15] [PASSED] Buffer object for userspace
[13:25:15] [PASSED] Kernel buffer object
[13:25:15] [PASSED] Shared buffer object
[13:25:15] ============== [PASSED] ttm_bo_validate_basic ==============
[13:25:15] [PASSED] ttm_bo_validate_invalid_placement
[13:25:15] ============= ttm_bo_validate_same_placement  ==============
[13:25:15] [PASSED] System manager
[13:25:15] [PASSED] VRAM manager
[13:25:15] ========= [PASSED] ttm_bo_validate_same_placement ==========
[13:25:15] [PASSED] ttm_bo_validate_failed_alloc
[13:25:15] [PASSED] ttm_bo_validate_pinned
[13:25:15] [PASSED] ttm_bo_validate_busy_placement
[13:25:15] ================ ttm_bo_validate_multihop  =================
[13:25:15] [PASSED] Buffer object for userspace
[13:25:15] [PASSED] Kernel buffer object
[13:25:15] [PASSED] Shared buffer object
[13:25:15] ============ [PASSED] ttm_bo_validate_multihop =============
[13:25:15] ========== ttm_bo_validate_no_placement_signaled  ==========
[13:25:15] [PASSED] Buffer object in system domain, no page vector
[13:25:15] [PASSED] Buffer object in system domain with an existing page vector
[13:25:15] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[13:25:15] ======== ttm_bo_validate_no_placement_not_signaled  ========
[13:25:15] [PASSED] Buffer object for userspace
[13:25:15] [PASSED] Kernel buffer object
[13:25:15] [PASSED] Shared buffer object
[13:25:15] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[13:25:15] [PASSED] ttm_bo_validate_move_fence_signaled
[13:25:15] ========= ttm_bo_validate_move_fence_not_signaled  =========
[13:25:15] [PASSED] Waits for GPU
[13:25:15] [PASSED] Tries to lock straight away
[13:25:15] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[13:25:15] [PASSED] ttm_bo_validate_swapout
[13:25:15] [PASSED] ttm_bo_validate_happy_evict
[13:25:15] [PASSED] ttm_bo_validate_all_pinned_evict
[13:25:15] [PASSED] ttm_bo_validate_allowed_only_evict
[13:25:15] [PASSED] ttm_bo_validate_deleted_evict
[13:25:15] [PASSED] ttm_bo_validate_busy_domain_evict
[13:25:15] [PASSED] ttm_bo_validate_evict_gutting
[13:25:15] [PASSED] ttm_bo_validate_recursive_evict
[13:25:15] ================= [PASSED] ttm_bo_validate =================
[13:25:15] ============================================================
[13:25:15] Testing complete. Ran 102 tests: passed: 102
[13:25:15] Elapsed time: 13.149s total, 2.554s configuring, 10.380s building, 0.181s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[13:25:15] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[13:25:18] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[13:25:27] Starting KUnit Kernel (1/1)...
[13:25:27] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[13:25:27] =============== dma-buf-fence (12 subtests) ================
[13:25:27] [PASSED] test_sanitycheck
[13:25:27] [PASSED] test_signaling
[13:25:27] [PASSED] test_add_callback
[13:25:27] [PASSED] test_late_add_callback
[13:25:27] [PASSED] test_rm_callback
[13:25:27] [PASSED] test_late_rm_callback
[13:25:27] [PASSED] test_status
[13:25:27] [PASSED] test_error
[13:25:27] [PASSED] test_wait
[13:25:27] [PASSED] test_wait_timeout
[13:25:27] [PASSED] test_stub
[13:25:27] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[13:25:27] ================== [PASSED] dma-buf-fence ==================
[13:25:27] ============ dma-buf-fence-chain (11 subtests) =============
[13:25:27] [PASSED] test_sanitycheck
[13:25:27] [PASSED] test_find_seqno
[13:25:27] [PASSED] test_find_signaled
[13:25:27] [PASSED] test_find_out_of_order
[13:25:32] [PASSED] test_find_gap
[13:25:32] [PASSED] test_find_race
[13:25:32] [PASSED] test_signal_forward
[13:25:32] [PASSED] test_signal_backward
[13:25:32] [PASSED] test_wait_forward
[13:25:32] [PASSED] test_wait_backward
[13:25:32] [PASSED] test_wait_random
[13:25:32] =============== [PASSED] dma-buf-fence-chain ===============
[13:25:32] ============ dma-buf-fence-unwrap (11 subtests) ============
[13:25:32] [PASSED] test_sanitycheck
[13:25:32] [PASSED] test_unwrap_array
[13:25:32] [PASSED] test_unwrap_chain
[13:25:32] [PASSED] test_unwrap_chain_array
[13:25:32] [PASSED] test_unwrap_merge
[13:25:32] [PASSED] test_unwrap_merge_duplicate
[13:25:32] [PASSED] test_unwrap_merge_seqno
[13:25:32] [PASSED] test_unwrap_merge_order
[13:25:32] [PASSED] test_unwrap_merge_complex
[13:25:32] [PASSED] test_unwrap_merge_complex_seqno
[13:25:32] [PASSED] test_dedup_empty
[13:25:32] ============== [PASSED] dma-buf-fence-unwrap ===============
[13:25:32] ================ dma-buf-resv (5 subtests) =================
[13:25:32] [PASSED] test_sanitycheck
[13:25:32] ===================== test_signaling  ======================
[13:25:32] [PASSED] kernel
[13:25:32] [PASSED] write
[13:25:32] [PASSED] read
[13:25:32] [PASSED] bookkeep
[13:25:32] ================= [PASSED] test_signaling ==================
[13:25:32] ====================== test_for_each  ======================
[13:25:32] [PASSED] kernel
[13:25:32] [PASSED] write
[13:25:32] [PASSED] read
[13:25:32] [PASSED] bookkeep
[13:25:32] ================== [PASSED] test_for_each ==================
[13:25:32] ================= test_for_each_unlocked  ==================
[13:25:32] [PASSED] kernel
[13:25:32] [PASSED] write
[13:25:32] [PASSED] read
[13:25:32] [PASSED] bookkeep
[13:25:32] ============= [PASSED] test_for_each_unlocked ==============
[13:25:32] ===================== test_get_fences  =====================
[13:25:32] [PASSED] kernel
[13:25:32] [PASSED] write
[13:25:32] [PASSED] read
[13:25:32] [PASSED] bookkeep
[13:25:32] ================= [PASSED] test_get_fences =================
[13:25:32] ================== [PASSED] dma-buf-resv ===================
[13:25:32] ============================================================
[13:25:32] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[13:25:32] Elapsed time: 16.732s total, 2.558s configuring, 8.902s building, 5.266s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


