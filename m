Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6A4606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 03:35:51 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1AFA10E43F;
	Thu, 24 Dec 2026 03:35:50 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E52110E4F2;
 Thu, 24 Dec 2026 03:35:49 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/i915/dp=3A_Add_UHBR13=2E5_?=
 =?utf-8?q?link_rate_for_NVL+_platforms_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arun R Murthy" <arun.r.murthy@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 24 Dec 2026 03:35:49 -0000
Message-ID: <179808334931.56004.11615219051725901321@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261224-uhbr13-v3-0-8b24f26b0992@intel.com>
In-Reply-To: <20261224-uhbr13-v3-0-8b24f26b0992@intel.com>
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

Series: drm/i915/dp: Add UHBR13.5 link rate for NVL+ platforms (rev2)
URL   : https://patchwork.freedesktop.org/series/182532/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[03:33:34] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[03:33:40] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[03:34:01] Starting KUnit Kernel (1/1)...
[03:34:01] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[03:34:01] ================= gpu_buddy (15 subtests) ==================
[03:34:01] [PASSED] gpu_test_buddy_alloc_limit
[03:34:01] [PASSED] gpu_test_buddy_alloc_optimistic
[03:34:01] [PASSED] gpu_test_buddy_alloc_pessimistic
[03:34:01] [PASSED] gpu_test_buddy_alloc_pathological
[03:34:01] [PASSED] gpu_test_buddy_alloc_contiguous
[03:34:01] [PASSED] gpu_test_buddy_alloc_clear
[03:34:01] [PASSED] gpu_test_buddy_alloc_range
[03:34:01] [PASSED] gpu_test_buddy_alloc_range_bias
[03:34:01] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[03:34:02] [PASSED] gpu_test_buddy_fragmentation_performance
[03:34:03] [PASSED] gpu_test_buddy_dirty_tracker_performance
[03:34:03] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[03:34:03] [PASSED] gpu_test_buddy_offset_aligned_allocation
[03:34:03] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[03:34:03] [PASSED] gpu_test_buddy_addr_to_block
[03:34:03] ==================== [PASSED] gpu_buddy ====================
[03:34:03] ============================================================
[03:34:03] Testing complete. Ran 15 tests: passed: 15
[03:34:03] Elapsed time: 28.460s total, 5.188s configuring, 21.054s building, 2.181s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[03:34:03] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[03:34:06] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[03:34:44] Starting KUnit Kernel (1/1)...
[03:34:44] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[03:34:44] ================ xe_ggtt_iov (10 subtests) =================
[03:34:44] [PASSED] init_shared_pf
[03:34:44] [PASSED] init_partial_overlap
[03:34:44] [PASSED] alloc_usable_pool_low
[03:34:44] [PASSED] alloc_shareable_pool_high
[03:34:44] [PASSED] alloc_partial_overlap
[03:34:44] [PASSED] alloc_partial_overlap_usable_full
[03:34:44] [PASSED] alloc_partial_overlap_shareable_full
[03:34:44] [PASSED] alloc_shareable_pool_unavailable
[03:34:44] [PASSED] alloc_shareable_pool_oversized
[03:34:44] [PASSED] alloc_shareable_aligned_addr
[03:34:44] =================== [PASSED] xe_ggtt_iov ===================
[03:34:44] =================== xe_ggtt (3 subtests) ===================
[03:34:44] [PASSED] init_native
[03:34:44] [PASSED] alloc_usable_pool_native
[03:34:44] [PASSED] alloc_usable_pool_oversized
[03:34:44] ===================== [PASSED] xe_ggtt =====================
[03:34:44] ================== guc_buf (11 subtests) ===================
[03:34:44] [PASSED] test_smallest
[03:34:44] [PASSED] test_largest
[03:34:44] [PASSED] test_granular
[03:34:44] [PASSED] test_unique
[03:34:44] [PASSED] test_overlap
[03:34:44] [PASSED] test_reusable
[03:34:44] [PASSED] test_too_big
[03:34:44] [PASSED] test_flush
[03:34:44] [PASSED] test_lookup
[03:34:44] [PASSED] test_data
[03:34:44] [PASSED] test_class
[03:34:44] ===================== [PASSED] guc_buf =====================
[03:34:44] =================== guc_dbm (9 subtests) ===================
[03:34:44] [PASSED] test_init_out_of_range
[03:34:44] [PASSED] test_empty
[03:34:44] [PASSED] test_default
[03:34:44] ======================== test_size  ========================
[03:34:44] [PASSED] 4
[03:34:44] [PASSED] 8
[03:34:44] [PASSED] 32
[03:34:44] [PASSED] 256
[03:34:44] ==================== [PASSED] test_size ====================
[03:34:44] ======================= test_reuse  ========================
[03:34:44] [PASSED] 4
[03:34:44] [PASSED] 8
[03:34:44] [PASSED] 32
[03:34:44] [PASSED] 256
[03:34:44] =================== [PASSED] test_reuse ====================
[03:34:44] =================== test_range_overlap  ====================
[03:34:44] [PASSED] 4
[03:34:44] [PASSED] 8
[03:34:44] [PASSED] 32
[03:34:44] [PASSED] 256
[03:34:44] =============== [PASSED] test_range_overlap ================
[03:34:44] =================== test_range_compact  ====================
[03:34:44] [PASSED] 4
[03:34:44] [PASSED] 8
[03:34:44] [PASSED] 32
[03:34:44] [PASSED] 256
[03:34:44] =============== [PASSED] test_range_compact ================
[03:34:44] [PASSED] test_used_usable
[03:34:44] [PASSED] test_release_usable_range
[03:34:44] ===================== [PASSED] guc_dbm =====================
[03:34:44] ================= guc_dbm_pf (15 subtests) =================
[03:34:44] [PASSED] test_init_shared
[03:34:44] ==================== test_range_spare  =====================
[03:34:44] [PASSED] 4
[03:34:44] [PASSED] 8
[03:34:44] [PASSED] 32
[03:34:44] [PASSED] 256
[03:34:44] ================ [PASSED] test_range_spare =================
[03:34:44] [PASSED] test_limits
[03:34:44] [PASSED] test_overlap
[03:34:44] [PASSED] test_overlap_alloc
[03:34:44] [PASSED] test_overlap_release
[03:34:44] [PASSED] test_overlap_partial_init
[03:34:44] [PASSED] test_overlap_partial_shared_range_blocking
[03:34:44] [PASSED] test_used_shareable
[03:34:44] [PASSED] test_used_mixed
[03:34:44] [PASSED] test_release_shareable_range
[03:34:44] [PASSED] test_split_boundaries
[03:34:44] [PASSED] test_shareable_quota
[03:34:44] [PASSED] test_shareable_spare
[03:34:44] [PASSED] test_shareable_spare_fragmented_tail
[03:34:44] =================== [PASSED] guc_dbm_pf ====================
[03:34:44] ================== guc_idm (22 subtests) ===================
[03:34:44] [PASSED] bad_init
[03:34:44] [PASSED] no_init
[03:34:44] [PASSED] init_fini
[03:34:44] [PASSED] check_init_small
[03:34:44] [PASSED] check_init_shared
[03:34:44] [PASSED] check_used
[03:34:44] [PASSED] check_quota
[03:34:44] [PASSED] check_all
[03:34:44] [PASSED] check_limits
[03:34:44] [PASSED] check_overlap
[03:34:44] [PASSED] check_overlap_alloc
[03:34:44] [PASSED] check_overlap_release
[03:34:44] [PASSED] check_overlap_partial_init
[03:34:44] [PASSED] check_overlap_partial_shared_range_blocking
[03:34:44] [PASSED] check_used_usable
[03:34:44] [PASSED] check_used_shareable
[03:34:44] [PASSED] check_used_mixed
[03:34:44] [PASSED] check_release_usable_range
[03:34:44] [PASSED] check_release_shareable_range
[03:34:44] [PASSED] check_split_boundaries
[03:34:44] [PASSED] check_shareable_spare
[03:34:44] [PASSED] check_shareable_spare_fragmented_tail
[03:34:44] ===================== [PASSED] guc_idm =====================
[03:34:44] ============== guc_klv_helpers (14 subtests) ===============
[03:34:44] [PASSED] test_count
[03:34:44] [PASSED] test_print_nested
[03:34:44] [PASSED] test_encode_u32
[03:34:44] [PASSED] test_encode_u64
[03:34:44] [PASSED] test_encode_string
[03:34:44] [PASSED] test_encode_object_raw
[03:34:44] [PASSED] test_encode_object_klv
[03:34:44] [PASSED] test_encode_object_nested
[03:34:44] [PASSED] test_encode_object_basic
[03:34:44] ===================== test_decode_u16  =====================
[03:34:44] [PASSED] empty
[03:34:44] [PASSED] valid
[03:34:44] [PASSED] max
[03:34:44] [PASSED] big
[03:34:44] [PASSED] long
[03:34:44] ================= [PASSED] test_decode_u16 =================
[03:34:44] ===================== test_decode_u32  =====================
[03:34:44] [PASSED] empty
[03:34:44] [PASSED] valid
[03:34:44] [PASSED] max
[03:34:44] [PASSED] long
[03:34:44] ================= [PASSED] test_decode_u32 =================
[03:34:44] ===================== test_decode_u64  =====================
[03:34:44] [PASSED] empty
[03:34:44] [PASSED] short
[03:34:44] [PASSED] valid
[03:34:44] [PASSED] max
[03:34:44] [PASSED] long
[03:34:44] ================= [PASSED] test_decode_u64 =================
[03:34:44] ===================== test_decode_str  =====================
[03:34:44] [PASSED] empty
[03:34:44] [PASSED] one
[03:34:44] [PASSED] one_trash
[03:34:44] [PASSED] two
[03:34:44] [PASSED] two_trash
[03:34:44] [PASSED] three
[03:34:44] [PASSED] dword
[03:34:44] [PASSED] four
[03:34:44] [PASSED] five
[03:34:44] [PASSED] six
[03:34:44] [PASSED] seven
[03:34:44] [PASSED] qword
[03:34:44] ================= [PASSED] test_decode_str =================
[03:34:44] [PASSED] test_print
[03:34:44] ================= [PASSED] guc_klv_helpers =================
[03:34:44] ================== xe_guc_log (1 subtest) ==================
[03:34:44] =================== test_add_crash_dump  ===================
[03:34:44] [PASSED] zero_size
[03:34:44] [PASSED] single_chunk_all_zero
[03:34:44] [PASSED] single_chunk_nonzero
[03:34:44] [PASSED] span_two_chunks_all_zero
[03:34:44] [PASSED] span_two_chunks_nonzero_in_first
[03:34:44] [PASSED] span_two_chunks_nonzero_in_second
[03:34:44] [PASSED] span_three_chunks_nonzero_last_byte
[03:34:44] [PASSED] end_at_snapshot_size_all_zero
[03:34:44] [PASSED] end_at_snapshot_size_nonzero
[03:34:44] =============== [PASSED] test_add_crash_dump ===============
[03:34:44] =================== [PASSED] xe_guc_log ====================
[03:34:44] =================== xe_log (6 subtests) ====================
[03:34:44] [PASSED] demo_cper
[03:34:44] [PASSED] demo_dmesg
[03:34:44] [PASSED] test_cper_null_xe
[03:34:44] ======================= test_dmesg  ========================
[03:34:44] [PASSED] test_fatal
[03:34:44] [PASSED] test_fatal_tile
[03:34:44] [PASSED] test_fatal_gt
[03:34:44] [PASSED] test_fatal_comp
[03:34:44] [PASSED] test_fatal_comp_tile
[03:34:44] [PASSED] test_fatal_comp_gt
[03:34:44] [PASSED] test_fatal_all
[03:34:44] [PASSED] test_recoverable
[03:34:44] [PASSED] test_recoverable_tile
[03:34:44] [PASSED] test_recoverable_gt
[03:34:44] [PASSED] test_recoverable_comp
[03:34:44] [PASSED] test_recoverable_comp_tile
[03:34:44] [PASSED] test_recoverable_comp_gt
[03:34:44] [PASSED] test_recoverable_all
[03:34:44] [PASSED] test_info
[03:34:44] [PASSED] test_info_tile
[03:34:44] [PASSED] test_info_gt
[03:34:44] [PASSED] test_info_err
[03:34:44] [PASSED] test_info_comp
[03:34:44] [PASSED] test_info_comp_tile
[03:34:44] [PASSED] test_info_comp_gt
[03:34:44] [PASSED] test_info_all
[03:34:44] [PASSED] test_hw_fatal
[03:34:44] [PASSED] test_hw_recoverable
[03:34:44] [PASSED] test_hw_corrected
[03:34:44] [PASSED] test_hw_informational
[03:34:44] =================== [PASSED] test_dmesg ====================
[03:34:44] ====================== test_sw_cper  =======================
[03:34:44] [PASSED] sw-fatal-errno
[03:34:44] [PASSED] sw-recoverable-errno
[03:34:45] [PASSED] sw-corrected
[03:34:45] [PASSED] sw-informational
[03:34:45] [PASSED] sw-with-error-class
[03:34:45] ================== [PASSED] test_sw_cper ===================
[03:34:45] ====================== test_invalid  =======================
[03:34:45] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[03:34:45] ================== [SKIPPED] test_invalid ==================
[03:34:45] ===================== [PASSED] xe_log ======================
[03:34:45] ================== no_relay (3 subtests) ===================
[03:34:45] [PASSED] xe_drops_guc2pf_if_not_ready
[03:34:45] [PASSED] xe_drops_guc2vf_if_not_ready
[03:34:45] [PASSED] xe_rejects_send_if_not_ready
[03:34:45] ==================== [PASSED] no_relay =====================
[03:34:45] ================== pf_relay (14 subtests) ==================
[03:34:45] [PASSED] pf_rejects_guc2pf_too_short
[03:34:45] [PASSED] pf_rejects_guc2pf_too_long
[03:34:45] [PASSED] pf_rejects_guc2pf_no_payload
[03:34:45] [PASSED] pf_fails_no_payload
[03:34:45] [PASSED] pf_fails_bad_origin
[03:34:45] [PASSED] pf_fails_bad_type
[03:34:45] [PASSED] pf_txn_reports_error
[03:34:45] [PASSED] pf_txn_sends_pf2guc
[03:34:45] [PASSED] pf_sends_pf2guc
[03:34:45] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[03:34:45] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[03:34:45] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[03:34:45] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[03:34:45] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[03:34:45] ==================== [PASSED] pf_relay =====================
[03:34:45] ================== vf_relay (3 subtests) ===================
[03:34:45] [PASSED] vf_rejects_guc2vf_too_short
[03:34:45] [PASSED] vf_rejects_guc2vf_too_long
[03:34:45] [PASSED] vf_rejects_guc2vf_no_payload
[03:34:45] ==================== [PASSED] vf_relay =====================
[03:34:45] ================ pf_gt_config (9 subtests) =================
[03:34:45] [PASSED] fair_contexts_1vf
[03:34:45] [PASSED] fair_doorbells_1vf
[03:34:45] [PASSED] fair_ggtt_1vf
[03:34:45] ====================== fair_vram_1vf  ======================
[03:34:45] [PASSED] 3.50 GiB
[03:34:45] [PASSED] 11.5 GiB
[03:34:45] [PASSED] 15.5 GiB
[03:34:45] [PASSED] 31.5 GiB
[03:34:45] [PASSED] 63.5 GiB
[03:34:45] [PASSED] 1.91 GiB
[03:34:45] ================== [PASSED] fair_vram_1vf ==================
[03:34:45] ================ fair_vram_1vf_admin_only  =================
[03:34:45] [PASSED] 3.50 GiB
[03:34:45] [PASSED] 11.5 GiB
[03:34:45] [PASSED] 15.5 GiB
[03:34:45] [PASSED] 31.5 GiB
[03:34:45] [PASSED] 63.5 GiB
[03:34:45] [PASSED] 1.91 GiB
[03:34:45] ============ [PASSED] fair_vram_1vf_admin_only =============
[03:34:45] ====================== fair_contexts  ======================
[03:34:45] [PASSED] 1 VF
[03:34:45] [PASSED] 2 VFs
[03:34:45] [PASSED] 3 VFs
[03:34:45] [PASSED] 4 VFs
[03:34:45] [PASSED] 5 VFs
[03:34:45] [PASSED] 6 VFs
[03:34:45] [PASSED] 7 VFs
[03:34:45] [PASSED] 8 VFs
[03:34:45] [PASSED] 9 VFs
[03:34:45] [PASSED] 10 VFs
[03:34:45] [PASSED] 11 VFs
[03:34:45] [PASSED] 12 VFs
[03:34:45] [PASSED] 13 VFs
[03:34:45] [PASSED] 14 VFs
[03:34:45] [PASSED] 15 VFs
[03:34:45] [PASSED] 16 VFs
[03:34:45] [PASSED] 17 VFs
[03:34:45] [PASSED] 18 VFs
[03:34:45] [PASSED] 19 VFs
[03:34:45] [PASSED] 20 VFs
[03:34:45] [PASSED] 21 VFs
[03:34:45] [PASSED] 22 VFs
[03:34:45] [PASSED] 23 VFs
[03:34:45] [PASSED] 24 VFs
[03:34:45] [PASSED] 25 VFs
[03:34:45] [PASSED] 26 VFs
[03:34:45] [PASSED] 27 VFs
[03:34:45] [PASSED] 28 VFs
[03:34:45] [PASSED] 29 VFs
[03:34:45] [PASSED] 30 VFs
[03:34:45] [PASSED] 31 VFs
[03:34:45] [PASSED] 32 VFs
[03:34:45] [PASSED] 33 VFs
[03:34:45] [PASSED] 34 VFs
[03:34:45] [PASSED] 35 VFs
[03:34:45] [PASSED] 36 VFs
[03:34:45] [PASSED] 37 VFs
[03:34:45] [PASSED] 38 VFs
[03:34:45] [PASSED] 39 VFs
[03:34:45] [PASSED] 40 VFs
[03:34:45] [PASSED] 41 VFs
[03:34:45] [PASSED] 42 VFs
[03:34:45] [PASSED] 43 VFs
[03:34:45] [PASSED] 44 VFs
[03:34:45] [PASSED] 45 VFs
[03:34:45] [PASSED] 46 VFs
[03:34:45] [PASSED] 47 VFs
[03:34:45] [PASSED] 48 VFs
[03:34:45] [PASSED] 49 VFs
[03:34:45] [PASSED] 50 VFs
[03:34:45] [PASSED] 51 VFs
[03:34:45] [PASSED] 52 VFs
[03:34:45] [PASSED] 53 VFs
[03:34:45] [PASSED] 54 VFs
[03:34:45] [PASSED] 55 VFs
[03:34:45] [PASSED] 56 VFs
[03:34:45] [PASSED] 57 VFs
[03:34:45] [PASSED] 58 VFs
[03:34:45] [PASSED] 59 VFs
[03:34:45] [PASSED] 60 VFs
[03:34:45] [PASSED] 61 VFs
[03:34:45] [PASSED] 62 VFs
[03:34:45] [PASSED] 63 VFs
[03:34:45] ================== [PASSED] fair_contexts ==================
[03:34:45] ===================== fair_doorbells  ======================
[03:34:45] [PASSED] 1 VF
[03:34:45] [PASSED] 2 VFs
[03:34:45] [PASSED] 3 VFs
[03:34:45] [PASSED] 4 VFs
[03:34:45] [PASSED] 5 VFs
[03:34:45] [PASSED] 6 VFs
[03:34:45] [PASSED] 7 VFs
[03:34:45] [PASSED] 8 VFs
[03:34:45] [PASSED] 9 VFs
[03:34:45] [PASSED] 10 VFs
[03:34:45] [PASSED] 11 VFs
[03:34:45] [PASSED] 12 VFs
[03:34:45] [PASSED] 13 VFs
[03:34:45] [PASSED] 14 VFs
[03:34:45] [PASSED] 15 VFs
[03:34:45] [PASSED] 16 VFs
[03:34:45] [PASSED] 17 VFs
[03:34:45] [PASSED] 18 VFs
[03:34:45] [PASSED] 19 VFs
[03:34:45] [PASSED] 20 VFs
[03:34:45] [PASSED] 21 VFs
[03:34:45] [PASSED] 22 VFs
[03:34:45] [PASSED] 23 VFs
[03:34:45] [PASSED] 24 VFs
[03:34:45] [PASSED] 25 VFs
[03:34:45] [PASSED] 26 VFs
[03:34:45] [PASSED] 27 VFs
[03:34:45] [PASSED] 28 VFs
[03:34:45] [PASSED] 29 VFs
[03:34:45] [PASSED] 30 VFs
[03:34:45] [PASSED] 31 VFs
[03:34:45] [PASSED] 32 VFs
[03:34:45] [PASSED] 33 VFs
[03:34:45] [PASSED] 34 VFs
[03:34:45] [PASSED] 35 VFs
[03:34:45] [PASSED] 36 VFs
[03:34:45] [PASSED] 37 VFs
[03:34:45] [PASSED] 38 VFs
[03:34:45] [PASSED] 39 VFs
[03:34:45] [PASSED] 40 VFs
[03:34:45] [PASSED] 41 VFs
[03:34:45] [PASSED] 42 VFs
[03:34:45] [PASSED] 43 VFs
[03:34:45] [PASSED] 44 VFs
[03:34:45] [PASSED] 45 VFs
[03:34:45] [PASSED] 46 VFs
[03:34:45] [PASSED] 47 VFs
[03:34:45] [PASSED] 48 VFs
[03:34:45] [PASSED] 49 VFs
[03:34:45] [PASSED] 50 VFs
[03:34:45] [PASSED] 51 VFs
[03:34:45] [PASSED] 52 VFs
[03:34:45] [PASSED] 53 VFs
[03:34:45] [PASSED] 54 VFs
[03:34:45] [PASSED] 55 VFs
[03:34:45] [PASSED] 56 VFs
[03:34:45] [PASSED] 57 VFs
[03:34:45] [PASSED] 58 VFs
[03:34:45] [PASSED] 59 VFs
[03:34:45] [PASSED] 60 VFs
[03:34:45] [PASSED] 61 VFs
[03:34:45] [PASSED] 62 VFs
[03:34:45] [PASSED] 63 VFs
[03:34:45] ================= [PASSED] fair_doorbells ==================
[03:34:45] ======================== fair_ggtt  ========================
[03:34:45] [PASSED] 1 VF
[03:34:45] [PASSED] 2 VFs
[03:34:45] [PASSED] 3 VFs
[03:34:45] [PASSED] 4 VFs
[03:34:45] [PASSED] 5 VFs
[03:34:45] [PASSED] 6 VFs
[03:34:45] [PASSED] 7 VFs
[03:34:45] [PASSED] 8 VFs
[03:34:45] [PASSED] 9 VFs
[03:34:45] [PASSED] 10 VFs
[03:34:45] [PASSED] 11 VFs
[03:34:45] [PASSED] 12 VFs
[03:34:45] [PASSED] 13 VFs
[03:34:45] [PASSED] 14 VFs
[03:34:45] [PASSED] 15 VFs
[03:34:45] [PASSED] 16 VFs
[03:34:45] [PASSED] 17 VFs
[03:34:45] [PASSED] 18 VFs
[03:34:45] [PASSED] 19 VFs
[03:34:45] [PASSED] 20 VFs
[03:34:45] [PASSED] 21 VFs
[03:34:45] [PASSED] 22 VFs
[03:34:45] [PASSED] 23 VFs
[03:34:45] [PASSED] 24 VFs
[03:34:45] [PASSED] 25 VFs
[03:34:45] [PASSED] 26 VFs
[03:34:45] [PASSED] 27 VFs
[03:34:45] [PASSED] 28 VFs
[03:34:45] [PASSED] 29 VFs
[03:34:45] [PASSED] 30 VFs
[03:34:45] [PASSED] 31 VFs
[03:34:45] [PASSED] 32 VFs
[03:34:45] [PASSED] 33 VFs
[03:34:45] [PASSED] 34 VFs
[03:34:45] [PASSED] 35 VFs
[03:34:45] [PASSED] 36 VFs
[03:34:45] [PASSED] 37 VFs
[03:34:45] [PASSED] 38 VFs
[03:34:45] [PASSED] 39 VFs
[03:34:45] [PASSED] 40 VFs
[03:34:45] [PASSED] 41 VFs
[03:34:45] [PASSED] 42 VFs
[03:34:45] [PASSED] 43 VFs
[03:34:45] [PASSED] 44 VFs
[03:34:45] [PASSED] 45 VFs
[03:34:45] [PASSED] 46 VFs
[03:34:45] [PASSED] 47 VFs
[03:34:45] [PASSED] 48 VFs
[03:34:45] [PASSED] 49 VFs
[03:34:45] [PASSED] 50 VFs
[03:34:45] [PASSED] 51 VFs
[03:34:45] [PASSED] 52 VFs
[03:34:45] [PASSED] 53 VFs
[03:34:45] [PASSED] 54 VFs
[03:34:45] [PASSED] 55 VFs
[03:34:45] [PASSED] 56 VFs
[03:34:45] [PASSED] 57 VFs
[03:34:45] [PASSED] 58 VFs
[03:34:45] [PASSED] 59 VFs
[03:34:45] [PASSED] 60 VFs
[03:34:45] [PASSED] 61 VFs
[03:34:45] [PASSED] 62 VFs
[03:34:45] [PASSED] 63 VFs
[03:34:45] ==================== [PASSED] fair_ggtt ====================
[03:34:45] ======================== fair_vram  ========================
[03:34:45] [PASSED] 1 VF
[03:34:45] [PASSED] 2 VFs
[03:34:45] [PASSED] 3 VFs
[03:34:45] [PASSED] 4 VFs
[03:34:45] [PASSED] 5 VFs
[03:34:45] [PASSED] 6 VFs
[03:34:45] [PASSED] 7 VFs
[03:34:45] [PASSED] 8 VFs
[03:34:45] [PASSED] 9 VFs
[03:34:45] [PASSED] 10 VFs
[03:34:45] [PASSED] 11 VFs
[03:34:45] [PASSED] 12 VFs
[03:34:45] [PASSED] 13 VFs
[03:34:45] [PASSED] 14 VFs
[03:34:45] [PASSED] 15 VFs
[03:34:45] [PASSED] 16 VFs
[03:34:45] [PASSED] 17 VFs
[03:34:45] [PASSED] 18 VFs
[03:34:45] [PASSED] 19 VFs
[03:34:45] [PASSED] 20 VFs
[03:34:45] [PASSED] 21 VFs
[03:34:45] [PASSED] 22 VFs
[03:34:45] [PASSED] 23 VFs
[03:34:45] [PASSED] 24 VFs
[03:34:45] [PASSED] 25 VFs
[03:34:45] [PASSED] 26 VFs
[03:34:45] [PASSED] 27 VFs
[03:34:45] [PASSED] 28 VFs
[03:34:45] [PASSED] 29 VFs
[03:34:45] [PASSED] 30 VFs
[03:34:45] [PASSED] 31 VFs
[03:34:45] [PASSED] 32 VFs
[03:34:45] [PASSED] 33 VFs
[03:34:45] [PASSED] 34 VFs
[03:34:45] [PASSED] 35 VFs
[03:34:45] [PASSED] 36 VFs
[03:34:45] [PASSED] 37 VFs
[03:34:45] [PASSED] 38 VFs
[03:34:45] [PASSED] 39 VFs
[03:34:45] [PASSED] 40 VFs
[03:34:45] [PASSED] 41 VFs
[03:34:45] [PASSED] 42 VFs
[03:34:45] [PASSED] 43 VFs
[03:34:45] [PASSED] 44 VFs
[03:34:45] [PASSED] 45 VFs
[03:34:45] [PASSED] 46 VFs
[03:34:45] [PASSED] 47 VFs
[03:34:45] [PASSED] 48 VFs
[03:34:45] [PASSED] 49 VFs
[03:34:45] [PASSED] 50 VFs
[03:34:45] [PASSED] 51 VFs
[03:34:45] [PASSED] 52 VFs
[03:34:45] [PASSED] 53 VFs
[03:34:45] [PASSED] 54 VFs
[03:34:45] [PASSED] 55 VFs
[03:34:45] [PASSED] 56 VFs
[03:34:45] [PASSED] 57 VFs
[03:34:45] [PASSED] 58 VFs
[03:34:45] [PASSED] 59 VFs
[03:34:45] [PASSED] 60 VFs
[03:34:45] [PASSED] 61 VFs
[03:34:45] [PASSED] 62 VFs
[03:34:45] [PASSED] 63 VFs
[03:34:45] ==================== [PASSED] fair_vram ====================
[03:34:45] ================== [PASSED] pf_gt_config ===================
[03:34:45] ===================== lmtt (1 subtest) =====================
[03:34:45] ======================== test_ops  =========================
[03:34:45] [PASSED] 2-level
[03:34:45] [PASSED] multi-level
[03:34:45] ==================== [PASSED] test_ops =====================
[03:34:45] ====================== [PASSED] lmtt =======================
[03:34:45] ================= sriov_packet (1 subtest) =================
[03:34:45] [PASSED] test_descriptor_init
[03:34:45] ================== [PASSED] sriov_packet ===================
[03:34:45] ================ pf_profiles (30 subtests) =================
[03:34:45] [PASSED] import_valid
[03:34:45] [PASSED] import_without_version
[03:34:45] [PASSED] import_version_not_first
[03:34:45] [PASSED] import_concatenated
[03:34:45] [PASSED] import_concatenated_is_atomic
[03:34:45] [PASSED] import_unsupported_major
[03:34:45] [PASSED] import_newer_minor
[03:34:45] [PASSED] import_other_device
[03:34:45] [PASSED] import_same_name_other_device
[03:34:45] [PASSED] import_duplicate_is_atomic
[03:34:45] [PASSED] import_already_imported
[03:34:45] [PASSED] import_duplicate_keys
[03:34:45] [PASSED] import_missing_keys
[03:34:45] [PASSED] import_zero_values
[03:34:45] [PASSED] import_invalid_num_vfs
[03:34:45] [PASSED] import_over_max_vfs
[03:34:45] [PASSED] import_invalid_pf_priority
[03:34:45] [PASSED] import_invalid_vf_priority
[03:34:45] [PASSED] import_invalid_name
[03:34:45] [PASSED] import_invalid_description
[03:34:45] [PASSED] import_invalid_devids
[03:34:45] [PASSED] import_too_many_profiles
[03:34:45] [PASSED] import_invalid_blob_size
[03:34:45] [PASSED] replace_profiles
[03:34:45] [PASSED] replace_invalid_keeps_profiles
[03:34:45] [PASSED] replace_other_device_keeps_profiles
[03:34:45] [PASSED] replace_empty_deletes_all
[03:34:45] [PASSED] replace_frees_space
[03:34:45] [PASSED] replace_busy
[03:34:45] [PASSED] replace_held
[03:34:45] =================== [PASSED] pf_profiles ===================
[03:34:45] ================= pf_service (11 subtests) =================
[03:34:45] [PASSED] pf_negotiate_any
[03:34:45] [PASSED] pf_negotiate_base_match
[03:34:45] [PASSED] pf_negotiate_base_newer
[03:34:45] [PASSED] pf_negotiate_base_next
[03:34:45] [SKIPPED] pf_negotiate_base_older (no older minor)
[03:34:45] [PASSED] pf_negotiate_base_prev
[03:34:45] [PASSED] pf_negotiate_latest_match
[03:34:45] [PASSED] pf_negotiate_latest_newer
[03:34:45] [PASSED] pf_negotiate_latest_next
[03:34:45] [SKIPPED] pf_negotiate_latest_older (no older minor)
[03:34:45] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[03:34:45] =================== [PASSED] pf_service ====================
[03:34:45] ================= xe_guc_g2g (2 subtests) ==================
[03:34:45] ============== xe_live_guc_g2g_kunit_default  ==============
[03:34:45] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[03:34:45] ============== xe_live_guc_g2g_kunit_allmem  ===============
[03:34:45] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[03:34:45] =================== [SKIPPED] xe_guc_g2g ===================
[03:34:45] =================== xe_mocs (2 subtests) ===================
[03:34:45] ================ xe_live_mocs_kernel_kunit  ================
[03:34:45] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[03:34:45] ================ xe_live_mocs_reset_kunit  =================
[03:34:45] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[03:34:45] ==================== [SKIPPED] xe_mocs =====================
[03:34:45] ================= xe_migrate (3 subtests) ==================
[03:34:45] ================= xe_migrate_sanity_kunit  =================
[03:34:45] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[03:34:45] ================== xe_validate_ccs_kunit  ==================
[03:34:45] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[03:34:45] ============= xe_migrate_access_memory_kunit  ==============
[03:34:45] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[03:34:45] =================== [SKIPPED] xe_migrate ===================
[03:34:45] ================== xe_dma_buf (1 subtest) ==================
[03:34:45] ==================== xe_dma_buf_kunit  =====================
[03:34:45] ================ [SKIPPED] xe_dma_buf_kunit ================
[03:34:45] =================== [SKIPPED] xe_dma_buf ===================
[03:34:45] ================= xe_bo_shrink (1 subtest) =================
[03:34:45] =================== xe_bo_shrink_kunit  ====================
[03:34:45] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[03:34:45] ================== [SKIPPED] xe_bo_shrink ==================
[03:34:45] ==================== xe_bo (2 subtests) ====================
[03:34:45] ================== xe_ccs_migrate_kunit  ===================
[03:34:45] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[03:34:45] ==================== xe_bo_evict_kunit  ====================
[03:34:45] =============== [SKIPPED] xe_bo_evict_kunit ================
[03:34:45] ===================== [SKIPPED] xe_bo ======================
[03:34:45] =================== xe_any (9 subtests) ====================
[03:34:45] [PASSED] test_to_xe
[03:34:45] [PASSED] test_to_dev
[03:34:45] [PASSED] test_to_pdev
[03:34:45] [PASSED] test_to_drm
[03:34:45] [PASSED] test_if_pdev
[03:34:45] [PASSED] test_if_xe
[03:34:45] [PASSED] test_if_tile
[03:34:45] [PASSED] test_if_gt
[03:34:45] [PASSED] test_to_id
[03:34:45] ===================== [PASSED] xe_any ======================
[03:34:45] ==================== args (13 subtests) ====================
[03:34:45] [PASSED] count_args_test
[03:34:45] [PASSED] call_args_example
[03:34:45] [PASSED] call_args_test
[03:34:45] [PASSED] drop_first_arg_example
[03:34:45] [PASSED] drop_first_arg_test
[03:34:45] [PASSED] first_arg_example
[03:34:45] [PASSED] first_arg_test
[03:34:45] [PASSED] last_arg_example
[03:34:45] [PASSED] last_arg_test
[03:34:45] [PASSED] pick_arg_example
[03:34:45] [PASSED] if_args_example
[03:34:45] [PASSED] if_args_test
[03:34:45] [PASSED] sep_comma_example
[03:34:45] ====================== [PASSED] args =======================
[03:34:45] =================== xe_pci (3 subtests) ====================
[03:34:45] ==================== check_graphics_ip  ====================
[03:34:45] [PASSED] 12.00 Xe_LP
[03:34:45] [PASSED] 12.10 Xe_LP+
[03:34:45] [PASSED] 12.55 Xe_HPG
[03:34:45] [PASSED] 12.60 Xe_HPC
[03:34:45] [PASSED] 12.70 Xe_LPG
[03:34:45] [PASSED] 12.71 Xe_LPG
[03:34:45] [PASSED] 12.74 Xe_LPG+
[03:34:45] [PASSED] 20.01 Xe2_HPG
[03:34:45] [PASSED] 20.02 Xe2_HPG
[03:34:45] [PASSED] 20.04 Xe2_LPG
[03:34:45] [PASSED] 30.00 Xe3_LPG
[03:34:45] [PASSED] 30.01 Xe3_LPG
[03:34:45] [PASSED] 30.03 Xe3_LPG
[03:34:45] [PASSED] 30.04 Xe3_LPG
[03:34:45] [PASSED] 30.05 Xe3_LPG
[03:34:45] [PASSED] 35.10 Xe3p_LPG
[03:34:45] [PASSED] 35.11 Xe3p_XPC
[03:34:45] ================ [PASSED] check_graphics_ip ================
[03:34:45] ===================== check_media_ip  ======================
[03:34:45] [PASSED] 12.00 Xe_M
[03:34:45] [PASSED] 12.55 Xe_HPM
[03:34:45] [PASSED] 13.00 Xe_LPM+
[03:34:45] [PASSED] 13.01 Xe2_HPM
[03:34:45] [PASSED] 20.00 Xe2_LPM
[03:34:45] [PASSED] 30.00 Xe3_LPM
[03:34:45] [PASSED] 30.02 Xe3_LPM
[03:34:45] [PASSED] 35.00 Xe3p_LPM
[03:34:45] [PASSED] 35.03 Xe3p_HPM
[03:34:45] ================= [PASSED] check_media_ip ==================
[03:34:45] =================== check_platform_desc  ===================
[03:34:45] [PASSED] 0x9A60 (TIGERLAKE)
[03:34:45] [PASSED] 0x9A68 (TIGERLAKE)
[03:34:45] [PASSED] 0x9A70 (TIGERLAKE)
[03:34:45] [PASSED] 0x9A40 (TIGERLAKE)
[03:34:45] [PASSED] 0x9A49 (TIGERLAKE)
[03:34:45] [PASSED] 0x9A59 (TIGERLAKE)
[03:34:45] [PASSED] 0x9A78 (TIGERLAKE)
[03:34:45] [PASSED] 0x9AC0 (TIGERLAKE)
[03:34:45] [PASSED] 0x9AC9 (TIGERLAKE)
[03:34:45] [PASSED] 0x9AD9 (TIGERLAKE)
[03:34:45] [PASSED] 0x9AF8 (TIGERLAKE)
[03:34:45] [PASSED] 0x4C80 (ROCKETLAKE)
[03:34:45] [PASSED] 0x4C8A (ROCKETLAKE)
[03:34:45] [PASSED] 0x4C8B (ROCKETLAKE)
[03:34:45] [PASSED] 0x4C8C (ROCKETLAKE)
[03:34:45] [PASSED] 0x4C90 (ROCKETLAKE)
[03:34:45] [PASSED] 0x4C9A (ROCKETLAKE)
[03:34:45] [PASSED] 0x4680 (ALDERLAKE_S)
[03:34:45] [PASSED] 0x4682 (ALDERLAKE_S)
[03:34:45] [PASSED] 0x4688 (ALDERLAKE_S)
[03:34:45] [PASSED] 0x468A (ALDERLAKE_S)
[03:34:45] [PASSED] 0x468B (ALDERLAKE_S)
[03:34:45] [PASSED] 0x4690 (ALDERLAKE_S)
[03:34:45] [PASSED] 0x4692 (ALDERLAKE_S)
[03:34:45] [PASSED] 0x4693 (ALDERLAKE_S)
[03:34:45] [PASSED] 0x46A0 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46A1 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46A2 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46A3 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46A6 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46A8 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46AA (ALDERLAKE_P)
[03:34:45] [PASSED] 0x462A (ALDERLAKE_P)
[03:34:45] [PASSED] 0x4626 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x4628 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46B0 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46B1 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46B2 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46B3 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46C0 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46C1 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46C2 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46C3 (ALDERLAKE_P)
[03:34:45] [PASSED] 0x46D0 (ALDERLAKE_N)
[03:34:45] [PASSED] 0x46D1 (ALDERLAKE_N)
[03:34:45] [PASSED] 0x46D2 (ALDERLAKE_N)
[03:34:45] [PASSED] 0x46D3 (ALDERLAKE_N)
[03:34:45] [PASSED] 0x46D4 (ALDERLAKE_N)
[03:34:45] [PASSED] 0xA721 (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7A1 (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7A9 (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7AC (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7AD (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA720 (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7A0 (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7A8 (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7AA (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA7AB (ALDERLAKE_P)
[03:34:45] [PASSED] 0xA780 (ALDERLAKE_S)
[03:34:45] [PASSED] 0xA781 (ALDERLAKE_S)
[03:34:45] [PASSED] 0xA782 (ALDERLAKE_S)
[03:34:45] [PASSED] 0xA783 (ALDERLAKE_S)
[03:34:45] [PASSED] 0xA788 (ALDERLAKE_S)
[03:34:45] [PASSED] 0xA789 (ALDERLAKE_S)
[03:34:45] [PASSED] 0xA78A (ALDERLAKE_S)
[03:34:45] [PASSED] 0xA78B (ALDERLAKE_S)
[03:34:45] [PASSED] 0x4905 (DG1)
[03:34:45] [PASSED] 0x4906 (DG1)
[03:34:45] [PASSED] 0x4907 (DG1)
[03:34:45] [PASSED] 0x4908 (DG1)
[03:34:45] [PASSED] 0x4909 (DG1)
[03:34:45] [PASSED] 0x56C0 (DG2)
[03:34:45] [PASSED] 0x56C2 (DG2)
[03:34:45] [PASSED] 0x56C1 (DG2)
[03:34:45] [PASSED] 0x7D51 (METEORLAKE)
[03:34:45] [PASSED] 0x7DD1 (METEORLAKE)
[03:34:45] [PASSED] 0x7D41 (METEORLAKE)
[03:34:45] [PASSED] 0x7D67 (METEORLAKE)
[03:34:45] [PASSED] 0xB640 (METEORLAKE)
[03:34:45] [PASSED] 0x56A0 (DG2)
[03:34:45] [PASSED] 0x56A1 (DG2)
[03:34:45] [PASSED] 0x56A2 (DG2)
[03:34:45] [PASSED] 0x56BE (DG2)
[03:34:45] [PASSED] 0x56BF (DG2)
[03:34:45] [PASSED] 0x5690 (DG2)
[03:34:45] [PASSED] 0x5691 (DG2)
[03:34:45] [PASSED] 0x5692 (DG2)
[03:34:45] [PASSED] 0x56A5 (DG2)
[03:34:45] [PASSED] 0x56A6 (DG2)
[03:34:45] [PASSED] 0x56B0 (DG2)
[03:34:45] [PASSED] 0x56B1 (DG2)
[03:34:45] [PASSED] 0x56BA (DG2)
[03:34:45] [PASSED] 0x56BB (DG2)
[03:34:45] [PASSED] 0x56BC (DG2)
[03:34:45] [PASSED] 0x56BD (DG2)
[03:34:45] [PASSED] 0x5693 (DG2)
[03:34:45] [PASSED] 0x5694 (DG2)
[03:34:45] [PASSED] 0x5695 (DG2)
[03:34:45] [PASSED] 0x56A3 (DG2)
[03:34:45] [PASSED] 0x56A4 (DG2)
[03:34:45] [PASSED] 0x56B2 (DG2)
[03:34:45] [PASSED] 0x56B3 (DG2)
[03:34:45] [PASSED] 0x5696 (DG2)
[03:34:45] [PASSED] 0x5697 (DG2)
[03:34:45] [PASSED] 0xB69 (PVC)
[03:34:45] [PASSED] 0xB6E (PVC)
[03:34:45] [PASSED] 0xBD4 (PVC)
[03:34:45] [PASSED] 0xBD5 (PVC)
[03:34:45] [PASSED] 0xBD6 (PVC)
[03:34:45] [PASSED] 0xBD7 (PVC)
[03:34:45] [PASSED] 0xBD8 (PVC)
[03:34:45] [PASSED] 0xBD9 (PVC)
[03:34:45] [PASSED] 0xBDA (PVC)
[03:34:45] [PASSED] 0xBDB (PVC)
[03:34:45] [PASSED] 0xBE0 (PVC)
[03:34:45] [PASSED] 0xBE1 (PVC)
[03:34:45] [PASSED] 0xBE5 (PVC)
[03:34:45] [PASSED] 0x7D40 (METEORLAKE)
[03:34:45] [PASSED] 0x7D45 (METEORLAKE)
[03:34:45] [PASSED] 0x7D55 (METEORLAKE)
[03:34:45] [PASSED] 0x7D60 (METEORLAKE)
[03:34:45] [PASSED] 0x7DD5 (METEORLAKE)
[03:34:45] [PASSED] 0x6420 (LUNARLAKE)
[03:34:45] [PASSED] 0x64A0 (LUNARLAKE)
[03:34:45] [PASSED] 0x64B0 (LUNARLAKE)
[03:34:45] [PASSED] 0xE202 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE209 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE20B (BATTLEMAGE)
[03:34:45] [PASSED] 0xE20C (BATTLEMAGE)
[03:34:45] [PASSED] 0xE20D (BATTLEMAGE)
[03:34:45] [PASSED] 0xE210 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE211 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE212 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE216 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE220 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE221 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE222 (BATTLEMAGE)
[03:34:45] [PASSED] 0xE223 (BATTLEMAGE)
[03:34:45] [PASSED] 0xB080 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB081 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB082 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB083 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB084 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB085 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB086 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB087 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB08F (PANTHERLAKE)
[03:34:45] [PASSED] 0xB090 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB0A0 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB0A1 (PANTHERLAKE)
[03:34:45] [PASSED] 0xB0B0 (PANTHERLAKE)
[03:34:45] [PASSED] 0xFD80 (PANTHERLAKE)
[03:34:45] [PASSED] 0xFD81 (PANTHERLAKE)
[03:34:45] [PASSED] 0xD740 (NOVALAKE_S)
[03:34:45] [PASSED] 0xD741 (NOVALAKE_S)
[03:34:45] [PASSED] 0xD742 (NOVALAKE_S)
[03:34:45] [PASSED] 0xD743 (NOVALAKE_S)
[03:34:45] [PASSED] 0xD745 (NOVALAKE_S)
[03:34:45] [PASSED] 0xD74A (NOVALAKE_S)
[03:34:45] [PASSED] 0xD74B (NOVALAKE_S)
[03:34:45] [PASSED] 0x674C (CRESCENTISLAND)
[03:34:45] [PASSED] 0x674D (CRESCENTISLAND)
[03:34:45] [PASSED] 0x674E (CRESCENTISLAND)
[03:34:45] [PASSED] 0x674F (CRESCENTISLAND)
[03:34:45] [PASSED] 0x6750 (CRESCENTISLAND)
[03:34:45] [PASSED] 0x6751 (CRESCENTISLAND)
[03:34:45] [PASSED] 0x6752 (CRESCENTISLAND)
[03:34:45] [PASSED] 0x6753 (CRESCENTISLAND)
[03:34:45] [PASSED] 0x6754 (CRESCENTISLAND)
[03:34:45] [PASSED] 0x6755 (CRESCENTISLAND)
[03:34:45] [PASSED] 0x6756 (CRESCENTISLAND)
[03:34:45] [PASSED] 0xD74F (NOVALAKE_P)
[03:34:45] [PASSED] 0xD750 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD751 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD752 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD753 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD754 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD755 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD756 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD757 (NOVALAKE_P)
[03:34:45] [PASSED] 0xD75F (NOVALAKE_P)
[03:34:45] =============== [PASSED] check_platform_desc ===============
[03:34:45] ===================== [PASSED] xe_pci ======================
[03:34:45] ============= xe_rtp_tables_test (5 subtests) ==============
[03:34:45] ================== xe_rtp_table_gt_test  ===================
[03:34:45] [PASSED] gt_was/14011060649
[03:34:45] [PASSED] gt_was/14011059788
[03:34:45] [PASSED] gt_was/14015795083
[03:34:45] [PASSED] gt_was/16021867713
[03:34:45] [PASSED] gt_was/14019449301
[03:34:45] [PASSED] gt_was/16028005424
[03:34:45] [PASSED] gt_was/14026578760
[03:34:45] [PASSED] gt_was/1409420604
[03:34:45] [PASSED] gt_was/1408615072
[03:34:45] [PASSED] gt_was/22010523718
[03:34:45] [PASSED] gt_was/14011006942
[03:34:45] [PASSED] gt_was/14014830051
[03:34:45] [PASSED] gt_was/18018781329
[03:34:45] [PASSED] gt_was/1509235366
[03:34:45] [PASSED] gt_was/18018781329
[03:34:45] [PASSED] gt_was/16016694945
[03:34:45] [PASSED] gt_was/14018575942
[03:34:45] [PASSED] gt_was/22016670082
[03:34:45] [PASSED] gt_was/22016670082
[03:34:45] [PASSED] gt_was/14017421178
[03:34:45] [PASSED] gt_was/16025250150
[03:34:45] [PASSED] gt_was/14021871409
[03:34:45] [PASSED] gt_was/16021865536
[03:34:45] [PASSED] gt_was/14021486841
[03:34:45] [PASSED] gt_was/14025160223
[03:34:45] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[03:34:45] [PASSED] gt_was/14025635424
[03:34:45] [PASSED] gt_was/16028005424
[03:34:45] [PASSED] gt_was/15019958655
[03:34:45] ============== [PASSED] xe_rtp_table_gt_test ===============
[03:34:45] ================== xe_rtp_table_gt_test  ===================
[03:34:45] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[03:34:45] [PASSED] gt_tunings/Tuning: 32B Access Enable
[03:34:45] [PASSED] gt_tunings/Tuning: L3 cache
[03:34:45] [PASSED] gt_tunings/Tuning: L3 cache - media
[03:34:45] [PASSED] gt_tunings/Tuning: Compression Overfetch
[03:34:45] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[03:34:45] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[03:34:45] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[03:34:45] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[03:34:45] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[03:34:45] [PASSED] gt_tunings/Tuning: Stateless compression control
[03:34:45] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[03:34:45] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[03:34:45] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[03:34:45] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[03:34:45] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[03:34:45] ============== [PASSED] xe_rtp_table_gt_test ===============
[03:34:45] ================== xe_rtp_table_oob_test  ==================
[03:34:45] [PASSED] oob_was/1607983814
[03:34:45] [PASSED] oob_was/16010904313
[03:34:45] [PASSED] oob_was/18022495364
[03:34:45] [PASSED] oob_was/22012773006
[03:34:45] [PASSED] oob_was/14014475959
[03:34:45] [PASSED] oob_was/22011391025
[03:34:45] [PASSED] oob_was/22012727170
[03:34:45] [PASSED] oob_was/22012727685
[03:34:45] [PASSED] oob_was/22016596838
[03:34:45] [PASSED] oob_was/18020744125
[03:34:45] [PASSED] oob_was/1409600907
[03:34:45] [PASSED] oob_was/22014953428
[03:34:45] [PASSED] oob_was/16017236439
[03:34:45] [PASSED] oob_was/14019821291
[03:34:45] [PASSED] oob_was/14015076503
[03:34:45] [PASSED] oob_was/22016122933
[03:34:45] [PASSED] oob_was/14018913170
[03:34:45] [PASSED] oob_was/14018094691
[03:34:45] [PASSED] oob_was/18024947630
[03:34:45] [PASSED] oob_was/16022287689
[03:34:45] [PASSED] oob_was/13011645652
[03:34:45] [PASSED] oob_was/14022293748
[03:34:45] [PASSED] oob_was/22019794406
[03:34:45] [PASSED] oob_was/22019338487
[03:34:45] [PASSED] oob_was/16023588340
[03:34:45] [PASSED] oob_was/14019789679
[03:34:45] [PASSED] oob_was/14022866841
[03:34:45] [PASSED] oob_was/16021333562
[03:34:45] [PASSED] oob_was/14016712196
[03:34:45] [PASSED] oob_was/14015568240
[03:34:45] [PASSED] oob_was/18013179988
[03:34:45] [PASSED] oob_was/1508761755
[03:34:45] [PASSED] oob_was/16023105232
[03:34:45] [PASSED] oob_was/16026508708
[03:34:45] [PASSED] oob_was/14020001231
[03:34:45] [PASSED] oob_was/16023683509
[03:34:45] [PASSED] oob_was/14025515070
[03:34:45] [PASSED] oob_was/15015404425_disable
[03:34:45] [PASSED] oob_was/16026007364
[03:34:45] [PASSED] oob_was/14020316580
[03:34:45] [PASSED] oob_was/14025883347
[03:34:45] [PASSED] oob_was/16029380221
[03:34:45] [PASSED] oob_was/22022079272
[03:34:45] [PASSED] oob_was/16029897822
[03:34:45] [PASSED] oob_was/14026539277
[03:34:45] [PASSED] oob_was/14028564128
[03:34:45] [PASSED] oob_was/14027054324
[03:34:45] [PASSED] oob_was/14025941587
[03:34:45] [PASSED] oob_was/16030224309
[03:34:45] [PASSED] oob_was/14028709524
[03:34:45] [PASSED] oob_was/14028250015
[03:34:45] [PASSED] oob_was/16031259911
[03:34:45] [PASSED] oob_was/14028597154
[03:34:45] ============== [PASSED] xe_rtp_table_oob_test ==============
[03:34:45] ================ xe_rtp_table_dev_oob_test  ================
[03:34:45] [PASSED] device_oob_was/22010954014
[03:34:45] [PASSED] device_oob_was/15015404425
[03:34:45] [PASSED] device_oob_was/22019338487_display
[03:34:45] [PASSED] device_oob_was/14022085890
[03:34:45] [PASSED] device_oob_was/14026633728
[03:34:45] [PASSED] device_oob_was/14026746987
[03:34:45] [PASSED] device_oob_was/14026779378
[03:34:45] [PASSED] device_oob_was/14028586678
[03:34:45] [PASSED] device_oob_was/14028434957
[03:34:45] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[03:34:45] ========== xe_rtp_table_missing_upper_bound_test  ==========
[03:34:45] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[03:34:45] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[03:34:45] [PASSED] register_whitelist/1806527549
[03:34:45] [PASSED] register_whitelist/allow_read_ctx_timestamp
[03:34:45] [PASSED] register_whitelist/allow_read_queue_timestamp
[03:34:45] [PASSED] register_whitelist/16014440446
[03:34:45] [PASSED] register_whitelist/16017236439
[03:34:45] [PASSED] register_whitelist/16020183090
[03:34:45] [PASSED] register_whitelist/14024997852
[03:34:45] [PASSED] register_whitelist/14024997852
[03:34:45] [PASSED] register_whitelist/16032579288
[03:34:45] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[03:34:45] =============== [PASSED] xe_rtp_tables_test ================
[03:34:45] =================== xe_rtp (3 subtests) ====================
[03:34:45] =================== xe_rtp_rules_tests  ====================
[03:34:45] [PASSED] no
[03:34:45] [PASSED] yes
[03:34:45] [PASSED] no-and-no
[03:34:45] [PASSED] no-and-yes
[03:34:45] [PASSED] yes-and-no
[03:34:45] [PASSED] yes-and-yes
[03:34:45] [PASSED] no-or-no
[03:34:45] [PASSED] no-or-yes
[03:34:45] [PASSED] yes-or-no
[03:34:45] [PASSED] yes-or-yes
[03:34:45] [PASSED] no-yes-or-yes-no
[03:34:45] [PASSED] no-yes-or-yes-yes
[03:34:45] [PASSED] yes-yes-or-no-yes
[03:34:45] [PASSED] yes-yes-or-yes-yes
[03:34:45] [PASSED] no-no-or-yes-or-no
[03:34:45] [PASSED] or
[03:34:45] [PASSED] or-yes
[03:34:45] [PASSED] or-no
[03:34:45] [PASSED] yes-or
[03:34:45] [PASSED] no-or
[03:34:45] [PASSED] no-or-or-yes
[03:34:45] [PASSED] yes-or-or-no
[03:34:45] [PASSED] no-or-or-no
[03:34:45] [PASSED] missing-context-engine-class
[03:34:45] [PASSED] missing-context-engine-class-or-yes
[03:34:45] [PASSED] missing-context-engine-class-or-or-yes
[03:34:45] =============== [PASSED] xe_rtp_rules_tests ================
[03:34:45] =============== xe_rtp_process_to_sr_tests  ================
[03:34:45] [PASSED] coalesce-same-reg
[03:34:45] [PASSED] coalesce-same-reg-literal-and-func
[03:34:45] [PASSED] no-match-no-add
[03:34:45] [PASSED] two-regs-two-entries
[03:34:45] [PASSED] clr-one-set-other
[03:34:45] [PASSED] set-field
[03:34:45] [PASSED] conflict-duplicate
[03:34:45] [PASSED] conflict-not-disjoint
[03:34:45] [PASSED] conflict-not-disjoint-literal-and-func
[03:34:45] [PASSED] conflict-reg-type
[03:34:45] [PASSED] bad-mcr-reg-forced-to-regular
[03:34:45] [PASSED] bad-regular-reg-forced-to-mcr
[03:34:45] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[03:34:45] ================== xe_rtp_process_tests  ===================
[03:34:45] [PASSED] active1
[03:34:45] [PASSED] active2
[03:34:45] [PASSED] active-inactive
[03:34:45] [PASSED] inactive-active
[03:34:45] [PASSED] inactive-active-inactive
[03:34:45] [PASSED] inactive-inactive-inactive
[03:34:45] ============== [PASSED] xe_rtp_process_tests ===============
[03:34:45] ===================== [PASSED] xe_rtp ======================
[03:34:45] ==================== xe_wa (1 subtest) =====================
[03:34:45] ======================== xe_wa_gt  =========================
[03:34:45] [PASSED] TIGERLAKE B0
[03:34:45] [PASSED] DG1 A0
[03:34:45] [PASSED] DG1 B0
[03:34:45] [PASSED] ALDERLAKE_S A0
[03:34:45] [PASSED] ALDERLAKE_S B0
[03:34:45] [PASSED] ALDERLAKE_S C0
[03:34:45] [PASSED] ALDERLAKE_S D0
[03:34:45] [PASSED] ALDERLAKE_P A0
[03:34:45] [PASSED] ALDERLAKE_P B0
[03:34:45] [PASSED] ALDERLAKE_P C0
[03:34:45] [PASSED] ALDERLAKE_S RPLS D0
[03:34:45] [PASSED] ALDERLAKE_P RPLU E0
[03:34:45] [PASSED] DG2 G10 C0
[03:34:45] [PASSED] DG2 G11 B1
[03:34:45] [PASSED] DG2 G12 A1
[03:34:45] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[03:34:45] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[03:34:45] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[03:34:45] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[03:34:45] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[03:34:45] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[03:34:45] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[03:34:45] ==================== [PASSED] xe_wa_gt =====================
[03:34:45] ====================== [PASSED] xe_wa ======================
[03:34:45] ============================================================
[03:34:45] Testing complete. Ran 929 tests: passed: 900, skipped: 29
[03:34:45] Elapsed time: 41.877s total, 2.612s configuring, 38.449s building, 0.772s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[03:34:45] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[03:34:48] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[03:35:14] Starting KUnit Kernel (1/1)...
[03:35:14] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[03:35:14] ============ drm_test_pick_cmdline (2 subtests) ============
[03:35:14] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[03:35:14] =============== drm_test_pick_cmdline_named  ===============
[03:35:14] [PASSED] NTSC
[03:35:14] [PASSED] NTSC-J
[03:35:14] [PASSED] PAL
[03:35:14] [PASSED] PAL-M
[03:35:14] =========== [PASSED] drm_test_pick_cmdline_named ===========
[03:35:14] ============== [PASSED] drm_test_pick_cmdline ==============
[03:35:14] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[03:35:14] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[03:35:14] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[03:35:14] =========== drm_validate_clone_mode (2 subtests) ===========
[03:35:14] ============== drm_test_check_in_clone_mode  ===============
[03:35:14] [PASSED] in_clone_mode
[03:35:14] [PASSED] not_in_clone_mode
[03:35:14] ========== [PASSED] drm_test_check_in_clone_mode ===========
[03:35:14] =============== drm_test_check_valid_clones  ===============
[03:35:14] [PASSED] not_in_clone_mode
[03:35:14] [PASSED] valid_clone
[03:35:14] [PASSED] invalid_clone
[03:35:14] =========== [PASSED] drm_test_check_valid_clones ===========
[03:35:14] ============= [PASSED] drm_validate_clone_mode =============
[03:35:14] ============= drm_validate_modeset (1 subtest) =============
[03:35:14] [PASSED] drm_test_check_connector_changed_modeset
[03:35:14] ============== [PASSED] drm_validate_modeset ===============
[03:35:14] ====== drm_test_bridge_get_current_state (1 subtest) =======
[03:35:14] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[03:35:14] ======== [PASSED] drm_test_bridge_get_current_state ========
[03:35:14] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[03:35:14] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[03:35:14] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[03:35:14] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[03:35:14] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[03:35:14] ============== drm_bridge_alloc (2 subtests) ===============
[03:35:14] [PASSED] drm_test_drm_bridge_alloc_basic
[03:35:14] [PASSED] drm_test_drm_bridge_alloc_get_put
[03:35:14] ================ [PASSED] drm_bridge_alloc =================
[03:35:14] ============= drm_bridge_bus_fmt (5 subtests) ==============
[03:35:14] [PASSED] drm_test_bridge_rgb_yuv_rgb
[03:35:14] [PASSED] drm_test_bridge_must_convert_to_yuv444
[03:35:14] [PASSED] drm_test_bridge_hdmi_auto_rgb
[03:35:14] [PASSED] drm_test_bridge_auto_first
[03:35:14] [PASSED] drm_test_bridge_rgb_yuv_no_path
[03:35:14] =============== [PASSED] drm_bridge_bus_fmt ================
[03:35:14] ============== drm_bridge_chain (2 subtests) ===============
[03:35:14] [PASSED] drm_test_bridge_chain_callback_order
[03:35:14] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[03:35:14] ================ [PASSED] drm_bridge_chain =================
[03:35:14] ============= drm_cmdline_parser (40 subtests) =============
[03:35:14] [PASSED] drm_test_cmdline_force_d_only
[03:35:14] [PASSED] drm_test_cmdline_force_D_only_dvi
[03:35:14] [PASSED] drm_test_cmdline_force_D_only_hdmi
[03:35:14] [PASSED] drm_test_cmdline_force_D_only_not_digital
[03:35:14] [PASSED] drm_test_cmdline_force_e_only
[03:35:14] [PASSED] drm_test_cmdline_res
[03:35:14] [PASSED] drm_test_cmdline_res_vesa
[03:35:14] [PASSED] drm_test_cmdline_res_vesa_rblank
[03:35:14] [PASSED] drm_test_cmdline_res_rblank
[03:35:14] [PASSED] drm_test_cmdline_res_bpp
[03:35:14] [PASSED] drm_test_cmdline_res_refresh
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[03:35:14] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[03:35:14] [PASSED] drm_test_cmdline_res_margins_force_on
[03:35:14] [PASSED] drm_test_cmdline_res_vesa_margins
[03:35:14] [PASSED] drm_test_cmdline_name
[03:35:14] [PASSED] drm_test_cmdline_name_bpp
[03:35:14] [PASSED] drm_test_cmdline_name_option
[03:35:14] [PASSED] drm_test_cmdline_name_bpp_option
[03:35:14] [PASSED] drm_test_cmdline_rotate_0
[03:35:14] [PASSED] drm_test_cmdline_rotate_90
[03:35:14] [PASSED] drm_test_cmdline_rotate_180
[03:35:14] [PASSED] drm_test_cmdline_rotate_270
[03:35:14] [PASSED] drm_test_cmdline_hmirror
[03:35:14] [PASSED] drm_test_cmdline_vmirror
[03:35:14] [PASSED] drm_test_cmdline_margin_options
[03:35:14] [PASSED] drm_test_cmdline_multiple_options
[03:35:14] [PASSED] drm_test_cmdline_bpp_extra_and_option
[03:35:14] [PASSED] drm_test_cmdline_extra_and_option
[03:35:14] [PASSED] drm_test_cmdline_freestanding_options
[03:35:14] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[03:35:14] [PASSED] drm_test_cmdline_panel_orientation
[03:35:14] ================ drm_test_cmdline_invalid  =================
[03:35:14] [PASSED] margin_only
[03:35:14] [PASSED] interlace_only
[03:35:14] [PASSED] res_missing_x
[03:35:14] [PASSED] res_missing_y
[03:35:14] [PASSED] res_bad_y
[03:35:14] [PASSED] res_missing_y_bpp
[03:35:14] [PASSED] res_bad_bpp
[03:35:14] [PASSED] res_bad_refresh
[03:35:14] [PASSED] res_bpp_refresh_force_on_off
[03:35:14] [PASSED] res_invalid_mode
[03:35:14] [PASSED] res_bpp_wrong_place_mode
[03:35:14] [PASSED] name_bpp_refresh
[03:35:14] [PASSED] name_refresh
[03:35:14] [PASSED] name_refresh_wrong_mode
[03:35:14] [PASSED] name_refresh_invalid_mode
[03:35:14] [PASSED] rotate_multiple
[03:35:14] [PASSED] rotate_invalid_val
[03:35:14] [PASSED] rotate_truncated
[03:35:14] [PASSED] invalid_option
[03:35:14] [PASSED] invalid_tv_option
[03:35:14] [PASSED] truncated_tv_option
[03:35:14] ============ [PASSED] drm_test_cmdline_invalid =============
[03:35:14] =============== drm_test_cmdline_tv_options  ===============
[03:35:14] [PASSED] NTSC
[03:35:14] [PASSED] NTSC_443
[03:35:14] [PASSED] NTSC_J
[03:35:14] [PASSED] PAL
[03:35:14] [PASSED] PAL_M
[03:35:14] [PASSED] PAL_N
[03:35:14] [PASSED] SECAM
[03:35:14] [PASSED] MONO_525
[03:35:14] [PASSED] MONO_625
[03:35:14] =========== [PASSED] drm_test_cmdline_tv_options ===========
[03:35:14] =============== [PASSED] drm_cmdline_parser ================
[03:35:14] ========== drmm_connector_hdmi_init (31 subtests) ==========
[03:35:14] [PASSED] drm_test_connector_hdmi_init_valid
[03:35:14] [PASSED] drm_test_connector_hdmi_init_bpc_8
[03:35:14] [PASSED] drm_test_connector_hdmi_init_bpc_10
[03:35:14] [PASSED] drm_test_connector_hdmi_init_bpc_12
[03:35:14] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[03:35:14] [PASSED] drm_test_connector_hdmi_init_bpc_null
[03:35:14] [PASSED] drm_test_connector_hdmi_init_formats_empty
[03:35:14] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[03:35:14] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[03:35:14] [PASSED] supported_formats=0x9 yuv420_allowed=1
[03:35:14] [PASSED] supported_formats=0x9 yuv420_allowed=0
[03:35:14] [PASSED] supported_formats=0x5 yuv420_allowed=1
[03:35:14] [PASSED] supported_formats=0x5 yuv420_allowed=0
[03:35:14] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[03:35:14] [PASSED] drm_test_connector_hdmi_init_null_ddc
[03:35:14] [PASSED] drm_test_connector_hdmi_init_null_hdmi_funcs
[03:35:14] [PASSED] drm_test_connector_hdmi_init_null_product
[03:35:14] [PASSED] drm_test_connector_hdmi_init_null_vendor
[03:35:14] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[03:35:14] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[03:35:14] [PASSED] drm_test_connector_hdmi_init_product_valid
[03:35:14] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[03:35:14] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[03:35:14] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[03:35:14] ========= drm_test_connector_hdmi_init_type_valid  =========
[03:35:14] [PASSED] HDMI-A
[03:35:14] [PASSED] HDMI-B
[03:35:14] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[03:35:14] ======== drm_test_connector_hdmi_init_type_invalid  ========
[03:35:14] [PASSED] Unknown
[03:35:14] [PASSED] VGA
[03:35:14] [PASSED] DVI-I
[03:35:14] [PASSED] DVI-D
[03:35:14] [PASSED] DVI-A
[03:35:14] [PASSED] Composite
[03:35:14] [PASSED] SVIDEO
[03:35:14] [PASSED] LVDS
[03:35:14] [PASSED] Component
[03:35:14] [PASSED] DIN
[03:35:14] [PASSED] DP
[03:35:14] [PASSED] TV
[03:35:14] [PASSED] eDP
[03:35:14] [PASSED] Virtual
[03:35:14] [PASSED] DSI
[03:35:14] [PASSED] DPI
[03:35:14] [PASSED] Writeback
[03:35:14] [PASSED] SPI
[03:35:14] [PASSED] USB
[03:35:14] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[03:35:14] === drm_test_connector_hdmi_init_max_tmds_rate_inferred  ===
[03:35:14] [PASSED] unknown
[03:35:14] [PASSED] 1.0
[03:35:14] [PASSED] 1.1
[03:35:14] [PASSED] 1.2
[03:35:14] [PASSED] 1.3
[03:35:14] [PASSED] 1.4
[03:35:14] [PASSED] 2.0
[03:35:14] [PASSED] 2.1
[03:35:14] [PASSED] 2.2
[03:35:14] === [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_inferred ===
[03:35:14] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override
[03:35:14] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override_hdmi20
[03:35:14] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_at_limit
[03:35:14] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_off_limit
[03:35:14] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_no_version
[03:35:14] [PASSED] drm_test_connector_hdmi_init_scrambler_valid
[03:35:14] [PASSED] drm_test_connector_hdmi_init_scrambler_unsupported
[03:35:14] [PASSED] drm_test_connector_hdmi_init_scrambler_cb_ignored
[03:35:14] ==== drm_test_connector_hdmi_init_scrambler_missing_cb  ====
[03:35:14] [PASSED] scrambler_enable
[03:35:14] [PASSED] scrambler_disable
[03:35:14] [PASSED] scrambler_*
[03:35:14] === [PASSED] drm_test_connector_hdmi_init_scrambler_missing_cb ===
[03:35:14] ============ [PASSED] drmm_connector_hdmi_init =============
[03:35:14] ============= drmm_connector_init (3 subtests) =============
[03:35:14] [PASSED] drm_test_drmm_connector_init
[03:35:14] [PASSED] drm_test_drmm_connector_init_null_ddc
[03:35:14] ========= drm_test_drmm_connector_init_type_valid  =========
[03:35:14] [PASSED] Unknown
[03:35:14] [PASSED] VGA
[03:35:14] [PASSED] DVI-I
[03:35:14] [PASSED] DVI-D
[03:35:14] [PASSED] DVI-A
[03:35:14] [PASSED] Composite
[03:35:14] [PASSED] SVIDEO
[03:35:14] [PASSED] LVDS
[03:35:14] [PASSED] Component
[03:35:14] [PASSED] DIN
[03:35:14] [PASSED] DP
[03:35:14] [PASSED] HDMI-A
[03:35:14] [PASSED] HDMI-B
[03:35:14] [PASSED] TV
[03:35:14] [PASSED] eDP
[03:35:14] [PASSED] Virtual
[03:35:14] [PASSED] DSI
[03:35:14] [PASSED] DPI
[03:35:14] [PASSED] Writeback
[03:35:14] [PASSED] SPI
[03:35:14] [PASSED] USB
[03:35:14] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[03:35:14] =============== [PASSED] drmm_connector_init ===============
[03:35:14] ========= drm_connector_dynamic_init (6 subtests) ==========
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_init
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_init_properties
[03:35:14] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[03:35:14] [PASSED] Unknown
[03:35:14] [PASSED] VGA
[03:35:14] [PASSED] DVI-I
[03:35:14] [PASSED] DVI-D
[03:35:14] [PASSED] DVI-A
[03:35:14] [PASSED] Composite
[03:35:14] [PASSED] SVIDEO
[03:35:14] [PASSED] LVDS
[03:35:14] [PASSED] Component
[03:35:14] [PASSED] DIN
[03:35:14] [PASSED] DP
[03:35:14] [PASSED] HDMI-A
[03:35:14] [PASSED] HDMI-B
[03:35:14] [PASSED] TV
[03:35:14] [PASSED] eDP
[03:35:14] [PASSED] Virtual
[03:35:14] [PASSED] DSI
[03:35:14] [PASSED] DPI
[03:35:14] [PASSED] Writeback
[03:35:14] [PASSED] SPI
[03:35:14] [PASSED] USB
[03:35:14] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[03:35:14] ======== drm_test_drm_connector_dynamic_init_name  =========
[03:35:14] [PASSED] Unknown
[03:35:14] [PASSED] VGA
[03:35:14] [PASSED] DVI-I
[03:35:14] [PASSED] DVI-D
[03:35:14] [PASSED] DVI-A
[03:35:14] [PASSED] Composite
[03:35:14] [PASSED] SVIDEO
[03:35:14] [PASSED] LVDS
[03:35:14] [PASSED] Component
[03:35:14] [PASSED] DIN
[03:35:14] [PASSED] DP
[03:35:14] [PASSED] HDMI-A
[03:35:14] [PASSED] HDMI-B
[03:35:14] [PASSED] TV
[03:35:14] [PASSED] eDP
[03:35:14] [PASSED] Virtual
[03:35:14] [PASSED] DSI
[03:35:14] [PASSED] DPI
[03:35:14] [PASSED] Writeback
[03:35:14] [PASSED] SPI
[03:35:14] [PASSED] USB
[03:35:14] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[03:35:14] =========== [PASSED] drm_connector_dynamic_init ============
[03:35:14] ==== drm_connector_dynamic_register_early (4 subtests) =====
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[03:35:14] ====== [PASSED] drm_connector_dynamic_register_early =======
[03:35:14] ======= drm_connector_dynamic_register (7 subtests) ========
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[03:35:14] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[03:35:14] ========= [PASSED] drm_connector_dynamic_register ==========
[03:35:14] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[03:35:14] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[03:35:14] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[03:35:14] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[03:35:14] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[03:35:14] ========== drm_test_get_tv_mode_from_name_valid  ===========
[03:35:14] [PASSED] NTSC
[03:35:14] [PASSED] NTSC-443
[03:35:14] [PASSED] NTSC-J
[03:35:14] [PASSED] PAL
[03:35:14] [PASSED] PAL-M
[03:35:14] [PASSED] PAL-N
[03:35:14] [PASSED] SECAM
[03:35:14] [PASSED] Mono
[03:35:14] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[03:35:14] [PASSED] drm_test_get_tv_mode_from_name_truncated
[03:35:14] ============ [PASSED] drm_get_tv_mode_from_name ============
[03:35:14] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[03:35:14] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[03:35:14] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[03:35:14] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[03:35:14] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[03:35:14] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[03:35:14] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[03:35:14] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[03:35:14] [PASSED] VIC 96
[03:35:14] [PASSED] VIC 97
[03:35:14] [PASSED] VIC 101
[03:35:14] [PASSED] VIC 102
[03:35:14] [PASSED] VIC 106
[03:35:14] [PASSED] VIC 107
[03:35:14] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[03:35:14] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[03:35:14] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[03:35:14] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[03:35:14] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[03:35:14] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[03:35:14] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[03:35:14] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[03:35:14] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[03:35:14] [PASSED] Automatic
[03:35:14] [PASSED] Full
[03:35:14] [PASSED] Limited 16:235
[03:35:14] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[03:35:14] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[03:35:14] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[03:35:14] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[03:35:14] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[03:35:14] [PASSED] RGB
[03:35:14] [PASSED] YUV 4:2:0
[03:35:14] [PASSED] YUV 4:2:2
[03:35:14] [PASSED] YUV 4:4:4
[03:35:14] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[03:35:14] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[03:35:14] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[03:35:14] ============= drm_damage_helper (21 subtests) ==============
[03:35:14] [PASSED] drm_test_damage_iter_no_damage
[03:35:14] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[03:35:14] [PASSED] drm_test_damage_iter_no_damage_src_moved
[03:35:14] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[03:35:14] [PASSED] drm_test_damage_iter_no_damage_not_visible
[03:35:14] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[03:35:14] [PASSED] drm_test_damage_iter_no_damage_no_fb
[03:35:14] [PASSED] drm_test_damage_iter_simple_damage
[03:35:14] [PASSED] drm_test_damage_iter_single_damage
[03:35:14] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[03:35:14] [PASSED] drm_test_damage_iter_single_damage_outside_src
[03:35:14] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[03:35:14] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[03:35:14] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[03:35:14] [PASSED] drm_test_damage_iter_single_damage_src_moved
[03:35:14] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[03:35:14] [PASSED] drm_test_damage_iter_damage
[03:35:14] [PASSED] drm_test_damage_iter_damage_one_intersect
[03:35:14] [PASSED] drm_test_damage_iter_damage_one_outside
[03:35:14] [PASSED] drm_test_damage_iter_damage_src_moved
[03:35:14] [PASSED] drm_test_damage_iter_damage_not_visible
[03:35:14] ================ [PASSED] drm_damage_helper ================
[03:35:14] ============== drm_dp_mst_helper (3 subtests) ==============
[03:35:14] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[03:35:14] [PASSED] Clock 154000 BPP 30 DSC disabled
[03:35:14] [PASSED] Clock 234000 BPP 30 DSC disabled
[03:35:14] [PASSED] Clock 297000 BPP 24 DSC disabled
[03:35:14] [PASSED] Clock 332880 BPP 24 DSC enabled
[03:35:14] [PASSED] Clock 324540 BPP 24 DSC enabled
[03:35:14] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[03:35:14] ============== drm_test_dp_mst_calc_pbn_div  ===============
[03:35:14] [PASSED] Link rate 2000000 lane count 4
[03:35:14] [PASSED] Link rate 2000000 lane count 2
[03:35:14] [PASSED] Link rate 2000000 lane count 1
[03:35:14] [PASSED] Link rate 1350000 lane count 4
[03:35:14] [PASSED] Link rate 1350000 lane count 2
[03:35:14] [PASSED] Link rate 1350000 lane count 1
[03:35:14] [PASSED] Link rate 1000000 lane count 4
[03:35:14] [PASSED] Link rate 1000000 lane count 2
[03:35:14] [PASSED] Link rate 1000000 lane count 1
[03:35:14] [PASSED] Link rate 810000 lane count 4
[03:35:14] [PASSED] Link rate 810000 lane count 2
[03:35:14] [PASSED] Link rate 810000 lane count 1
[03:35:14] [PASSED] Link rate 540000 lane count 4
[03:35:14] [PASSED] Link rate 540000 lane count 2
[03:35:14] [PASSED] Link rate 540000 lane count 1
[03:35:14] [PASSED] Link rate 270000 lane count 4
[03:35:14] [PASSED] Link rate 270000 lane count 2
[03:35:14] [PASSED] Link rate 270000 lane count 1
[03:35:14] [PASSED] Link rate 162000 lane count 4
[03:35:14] [PASSED] Link rate 162000 lane count 2
[03:35:14] [PASSED] Link rate 162000 lane count 1
[03:35:14] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[03:35:14] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[03:35:14] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[03:35:14] [PASSED] DP_POWER_UP_PHY with port number
[03:35:14] [PASSED] DP_POWER_DOWN_PHY with port number
[03:35:14] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[03:35:14] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[03:35:14] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[03:35:14] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[03:35:14] [PASSED] DP_QUERY_PAYLOAD with port number
[03:35:14] [PASSED] DP_QUERY_PAYLOAD with VCPI
[03:35:14] [PASSED] DP_REMOTE_DPCD_READ with port number
[03:35:14] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[03:35:14] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[03:35:14] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[03:35:14] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[03:35:14] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[03:35:14] [PASSED] DP_REMOTE_I2C_READ with port number
[03:35:14] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[03:35:14] [PASSED] DP_REMOTE_I2C_READ with transactions array
[03:35:14] [PASSED] DP_REMOTE_I2C_WRITE with port number
[03:35:14] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[03:35:14] [PASSED] DP_REMOTE_I2C_WRITE with data array
[03:35:14] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[03:35:14] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[03:35:14] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[03:35:14] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[03:35:14] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[03:35:14] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[03:35:14] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[03:35:14] ================ [PASSED] drm_dp_mst_helper ================
[03:35:14] ================== drm_exec (7 subtests) ===================
[03:35:14] [PASSED] sanitycheck
[03:35:14] [PASSED] test_lock
[03:35:14] [PASSED] test_lock_unlock
[03:35:14] [PASSED] test_duplicates
[03:35:14] [PASSED] test_prepare
[03:35:14] [PASSED] test_prepare_array
[03:35:14] [PASSED] test_multiple_loops
[03:35:14] ==================== [PASSED] drm_exec =====================
[03:35:14] =========== drm_format_helper_test (17 subtests) ===========
[03:35:14] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[03:35:14] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[03:35:14] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[03:35:14] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[03:35:14] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[03:35:14] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[03:35:14] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[03:35:14] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[03:35:14] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[03:35:14] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[03:35:14] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[03:35:14] ============== drm_test_fb_xrgb8888_to_mono  ===============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[03:35:14] ==================== drm_test_fb_swab  =====================
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ================ [PASSED] drm_test_fb_swab =================
[03:35:14] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[03:35:14] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[03:35:14] [PASSED] single_pixel_source_buffer
[03:35:14] [PASSED] single_pixel_clip_rectangle
[03:35:14] [PASSED] well_known_colors
[03:35:14] [PASSED] destination_pitch
[03:35:14] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[03:35:14] ================= drm_test_fb_clip_offset  =================
[03:35:14] [PASSED] pass through
[03:35:14] [PASSED] horizontal offset
[03:35:14] [PASSED] vertical offset
[03:35:14] [PASSED] horizontal and vertical offset
[03:35:14] [PASSED] horizontal offset (custom pitch)
[03:35:14] [PASSED] vertical offset (custom pitch)
[03:35:14] [PASSED] horizontal and vertical offset (custom pitch)
[03:35:14] ============= [PASSED] drm_test_fb_clip_offset =============
[03:35:14] =================== drm_test_fb_memcpy  ====================
[03:35:14] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[03:35:14] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[03:35:14] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[03:35:14] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[03:35:14] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[03:35:14] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[03:35:14] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[03:35:14] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[03:35:14] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[03:35:14] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[03:35:14] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[03:35:14] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[03:35:14] =============== [PASSED] drm_test_fb_memcpy ================
[03:35:14] ============= [PASSED] drm_format_helper_test ==============
[03:35:14] ================= drm_format (18 subtests) =================
[03:35:14] [PASSED] drm_test_format_block_width_invalid
[03:35:14] [PASSED] drm_test_format_block_width_one_plane
[03:35:14] [PASSED] drm_test_format_block_width_two_plane
[03:35:14] [PASSED] drm_test_format_block_width_three_plane
[03:35:14] [PASSED] drm_test_format_block_width_tiled
[03:35:14] [PASSED] drm_test_format_block_height_invalid
[03:35:14] [PASSED] drm_test_format_block_height_one_plane
[03:35:14] [PASSED] drm_test_format_block_height_two_plane
[03:35:14] [PASSED] drm_test_format_block_height_three_plane
[03:35:14] [PASSED] drm_test_format_block_height_tiled
[03:35:14] [PASSED] drm_test_format_min_pitch_invalid
[03:35:14] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[03:35:14] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[03:35:14] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[03:35:14] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[03:35:14] [PASSED] drm_test_format_min_pitch_two_plane
[03:35:14] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[03:35:14] [PASSED] drm_test_format_min_pitch_tiled
[03:35:14] =================== [PASSED] drm_format ====================
[03:35:14] ============== drm_framebuffer (10 subtests) ===============
[03:35:14] ========== drm_test_framebuffer_check_src_coords  ==========
[03:35:14] [PASSED] Success: source fits into fb
[03:35:14] [PASSED] Fail: overflowing fb with x-axis coordinate
[03:35:14] [PASSED] Fail: overflowing fb with y-axis coordinate
[03:35:14] [PASSED] Fail: overflowing fb with source width
[03:35:14] [PASSED] Fail: overflowing fb with source height
[03:35:14] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[03:35:14] [PASSED] drm_test_framebuffer_cleanup
[03:35:14] =============== drm_test_framebuffer_create  ===============
[03:35:14] [PASSED] ABGR8888 normal sizes
[03:35:14] [PASSED] ABGR8888 max sizes
[03:35:14] [PASSED] ABGR8888 pitch greater than min required
[03:35:14] [PASSED] ABGR8888 pitch less than min required
[03:35:14] [PASSED] ABGR8888 Invalid width
[03:35:14] [PASSED] ABGR8888 Invalid buffer handle
[03:35:14] [PASSED] No pixel format
[03:35:14] [PASSED] ABGR8888 Width 0
[03:35:14] [PASSED] ABGR8888 Height 0
[03:35:14] [PASSED] ABGR8888 Out of bound height * pitch combination
[03:35:14] [PASSED] ABGR8888 Large buffer offset
[03:35:14] [PASSED] ABGR8888 Buffer offset for inexistent plane
[03:35:14] [PASSED] ABGR8888 Invalid flag
[03:35:14] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[03:35:14] [PASSED] ABGR8888 Valid buffer modifier
[03:35:14] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[03:35:14] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[03:35:14] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[03:35:14] [PASSED] NV12 Normal sizes
[03:35:14] [PASSED] NV12 Max sizes
[03:35:14] [PASSED] NV12 Invalid pitch
[03:35:14] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[03:35:14] [PASSED] NV12 different  modifier per-plane
[03:35:14] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[03:35:14] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[03:35:14] [PASSED] NV12 Modifier for inexistent plane
[03:35:14] [PASSED] NV12 Handle for inexistent plane
[03:35:14] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[03:35:14] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[03:35:14] [PASSED] YVU420 Normal sizes
[03:35:14] [PASSED] YVU420 Max sizes
[03:35:14] [PASSED] YVU420 Invalid pitch
[03:35:14] [PASSED] YVU420 Different pitches
[03:35:14] [PASSED] YVU420 Different buffer offsets/pitches
[03:35:14] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[03:35:14] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[03:35:14] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[03:35:14] [PASSED] YVU420 Valid modifier
[03:35:14] [PASSED] YVU420 Different modifiers per plane
[03:35:14] [PASSED] YVU420 Modifier for inexistent plane
[03:35:14] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[03:35:14] [PASSED] X0L2 Normal sizes
[03:35:14] [PASSED] X0L2 Max sizes
[03:35:14] [PASSED] X0L2 Invalid pitch
[03:35:14] [PASSED] X0L2 Pitch greater than minimum required
[03:35:14] [PASSED] X0L2 Handle for inexistent plane
[03:35:14] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[03:35:14] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[03:35:14] [PASSED] X0L2 Valid modifier
[03:35:14] [PASSED] X0L2 Modifier for inexistent plane
[03:35:14] =========== [PASSED] drm_test_framebuffer_create ===========
[03:35:14] [PASSED] drm_test_framebuffer_free
[03:35:14] [PASSED] drm_test_framebuffer_init
[03:35:14] [PASSED] drm_test_framebuffer_init_bad_format
[03:35:14] [PASSED] drm_test_framebuffer_init_dev_mismatch
[03:35:14] [PASSED] drm_test_framebuffer_lookup
[03:35:14] [PASSED] drm_test_framebuffer_lookup_inexistent
[03:35:14] [PASSED] drm_test_framebuffer_modifiers_not_supported
[03:35:14] ================= [PASSED] drm_framebuffer =================
[03:35:14] ================ drm_gem_shmem (8 subtests) ================
[03:35:14] [PASSED] drm_gem_shmem_test_obj_create
[03:35:14] [PASSED] drm_gem_shmem_test_obj_create_private
[03:35:14] [PASSED] drm_gem_shmem_test_pin_pages
[03:35:14] [PASSED] drm_gem_shmem_test_vmap
[03:35:14] [PASSED] drm_gem_shmem_test_get_sg_table
[03:35:14] [PASSED] drm_gem_shmem_test_get_pages_sgt
[03:35:14] [PASSED] drm_gem_shmem_test_madvise
[03:35:14] [PASSED] drm_gem_shmem_test_purge
[03:35:14] ================== [PASSED] drm_gem_shmem ==================
[03:35:14] === drm_atomic_helper_connector_hdmi_check (34 subtests) ===
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[03:35:14] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[03:35:14] [PASSED] Automatic
[03:35:14] [PASSED] Full
[03:35:14] [PASSED] Limited 16:235
[03:35:14] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[03:35:14] [PASSED] drm_test_check_disable_connector
[03:35:14] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[03:35:14] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[03:35:14] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[03:35:14] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[03:35:14] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[03:35:14] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[03:35:14] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[03:35:14] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[03:35:14] [PASSED] drm_test_check_output_bpc_dvi
[03:35:14] [PASSED] drm_test_check_output_bpc_format_vic_1
[03:35:14] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[03:35:14] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[03:35:14] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[03:35:14] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[03:35:14] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[03:35:14] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[03:35:14] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[03:35:14] [PASSED] drm_test_check_scrambler_needed_low_rate
[03:35:14] [PASSED] drm_test_check_scrambler_needed_high_rate
[03:35:14] [PASSED] drm_test_check_scrambler_needed_yuv420
[03:35:14] [PASSED] drm_test_check_scrambler_needed_deep_color
[03:35:14] [PASSED] drm_test_check_scrambler_needed_cleared
[03:35:14] ============ drm_test_check_hdmi_color_format  =============
[03:35:14] [PASSED] AUTO -> RGB
[03:35:14] [PASSED] YCBCR422 -> YUV422
[03:35:14] [PASSED] YCBCR420 -> YUV420
[03:35:14] [PASSED] YCBCR444 -> YUV444
[03:35:14] [PASSED] RGB -> RGB
[03:35:14] ======== [PASSED] drm_test_check_hdmi_color_format =========
[03:35:14] ======== drm_test_check_hdmi_color_format_420_only  ========
[03:35:14] [PASSED] RGB should fail
[03:35:14] [PASSED] YUV444 should fail
[03:35:14] [PASSED] YUV422 should fail
[03:35:14] [PASSED] YUV420 should work
[03:35:14] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[03:35:14] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[03:35:14] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[03:35:14] [PASSED] drm_test_check_broadcast_rgb_value
[03:35:14] [PASSED] drm_test_check_bpc_8_value
[03:35:14] [PASSED] drm_test_check_bpc_10_value
[03:35:14] [PASSED] drm_test_check_bpc_12_value
[03:35:14] [PASSED] drm_test_check_format_value
[03:35:14] [PASSED] drm_test_check_tmds_char_value
[03:35:14] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[03:35:14]  drm_atomic_helper_connector_hdmi_mode_valid (10 subtests) =
[03:35:14] [PASSED] drm_test_check_mode_valid
[03:35:14] [PASSED] drm_test_check_mode_valid_reject
[03:35:14] [PASSED] drm_test_check_mode_valid_reject_rate
[03:35:14] [PASSED] drm_test_check_mode_valid_reject_max_clock
[03:35:14] [PASSED] drm_test_check_mode_valid_reject_inferred_max_tmds_char_rate
[03:35:14] [PASSED] drm_test_check_mode_valid_connector_max_tmds_char_rate_precedes_driver_hook
[03:35:14] [PASSED] drm_test_check_mode_valid_driver_hook_limits_connector_max_tmds_char_rate
[03:35:14] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[03:35:14] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[03:35:14] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[03:35:14] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[03:35:14] = drm_atomic_helper_connector_hdmi_infoframes (6 subtests) =
[03:35:14] [PASSED] drm_test_check_infoframes
[03:35:14] ============== drm_test_check_spd_infoframe  ===============
[03:35:14] [PASSED] shorter-than-field
[03:35:14] [PASSED] whole-field
[03:35:14] ========== [PASSED] drm_test_check_spd_infoframe ===========
[03:35:14] [PASSED] drm_test_check_reject_avi_infoframe
[03:35:14] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[03:35:14] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[03:35:14] [PASSED] drm_test_check_reject_audio_infoframe
[03:35:14] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[03:35:14] ================= drm_managed (2 subtests) =================
[03:35:14] [PASSED] drm_test_managed_release_action
[03:35:14] [PASSED] drm_test_managed_run_action
[03:35:14] =================== [PASSED] drm_managed ===================
[03:35:14] =================== drm_mm (6 subtests) ====================
[03:35:14] [PASSED] drm_test_mm_init
[03:35:14] [PASSED] drm_test_mm_debug
[03:35:14] [PASSED] drm_test_mm_align32
[03:35:14] [PASSED] drm_test_mm_align64
[03:35:14] [PASSED] drm_test_mm_lowest
[03:35:14] [PASSED] drm_test_mm_highest
[03:35:14] ===================== [PASSED] drm_mm ======================
[03:35:14] ============= drm_modes_analog_tv (5 subtests) =============
[03:35:14] [PASSED] drm_test_modes_analog_tv_mono_576i
[03:35:14] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[03:35:14] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[03:35:14] [PASSED] drm_test_modes_analog_tv_pal_576i
[03:35:14] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[03:35:14] =============== [PASSED] drm_modes_analog_tv ===============
[03:35:14] ============== drm_panic_helper (3 subtests) ===============
[03:35:14] ============= drm_test_panic_screen_user_map  ==============
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[03:35:14] ========= [PASSED] drm_test_panic_screen_user_map ==========
[03:35:14] ============= drm_test_panic_screen_user_page  =============
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[03:35:14] ========= [PASSED] drm_test_panic_screen_user_page =========
[03:35:14] ========== drm_test_panic_screen_user_set_pixel  ===========
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[03:35:14] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[03:35:14] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[03:35:14] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[03:35:14] ================ [PASSED] drm_panic_helper =================
[03:35:14] ============== drm_plane_helper (2 subtests) ===============
[03:35:14] =============== drm_test_check_plane_state  ================
[03:35:14] [PASSED] clipping_simple
[03:35:14] [PASSED] clipping_rotate_reflect
[03:35:14] [PASSED] positioning_simple
[03:35:14] [PASSED] upscaling
[03:35:14] [PASSED] downscaling
[03:35:14] [PASSED] rounding1
[03:35:14] [PASSED] rounding2
[03:35:14] [PASSED] rounding3
[03:35:14] [PASSED] rounding4
[03:35:14] =========== [PASSED] drm_test_check_plane_state ============
[03:35:14] =========== drm_test_check_invalid_plane_state  ============
[03:35:14] [PASSED] positioning_invalid
[03:35:14] [PASSED] upscaling_invalid
[03:35:14] [PASSED] downscaling_invalid
[03:35:14] ======= [PASSED] drm_test_check_invalid_plane_state ========
[03:35:14] ================ [PASSED] drm_plane_helper =================
[03:35:14] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[03:35:14] ====== drm_test_connector_helper_tv_get_modes_check  =======
[03:35:14] [PASSED] None
[03:35:14] [PASSED] PAL
[03:35:14] [PASSED] NTSC
[03:35:14] [PASSED] Both, NTSC Default
[03:35:14] [PASSED] Both, PAL Default
[03:35:14] [PASSED] Both, NTSC Default, with PAL on command-line
[03:35:14] [PASSED] Both, PAL Default, with NTSC on command-line
[03:35:14] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[03:35:14] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[03:35:14] ================== drm_rect (10 subtests) ==================
[03:35:14] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[03:35:14] [PASSED] drm_test_rect_clip_scaled_not_clipped
[03:35:14] [PASSED] drm_test_rect_clip_scaled_clipped
[03:35:14] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[03:35:14] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[03:35:14] ================= drm_test_rect_intersect  =================
[03:35:14] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[03:35:14] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[03:35:14] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[03:35:14] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[03:35:14] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[03:35:14] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[03:35:14] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[03:35:14] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[03:35:14] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[03:35:14] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[03:35:14] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[03:35:14] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[03:35:14] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[03:35:14] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[03:35:14] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[03:35:14] ============= [PASSED] drm_test_rect_intersect =============
[03:35:14] ================ drm_test_rect_calc_hscale  ================
[03:35:14] [PASSED] normal use
[03:35:14] [PASSED] out of max range
[03:35:14] [PASSED] out of min range
[03:35:14] [PASSED] zero dst
[03:35:14] [PASSED] negative src
[03:35:14] [PASSED] negative dst
[03:35:14] ============ [PASSED] drm_test_rect_calc_hscale ============
[03:35:14] ================ drm_test_rect_calc_vscale  ================
[03:35:14] [PASSED] normal use
[03:35:14] [PASSED] out of max range
[03:35:14] [PASSED] out of min range
[03:35:14] [PASSED] zero dst
[03:35:14] [PASSED] negative src
[03:35:14] [PASSED] negative dst
[03:35:14] ============ [PASSED] drm_test_rect_calc_vscale ============
[03:35:14] ================== drm_test_rect_rotate  ===================
[03:35:14] [PASSED] reflect-x
[03:35:14] [PASSED] reflect-y
[03:35:14] [PASSED] rotate-0
[03:35:14] [PASSED] rotate-90
[03:35:14] [PASSED] rotate-180
[03:35:14] [PASSED] rotate-270
[03:35:14] ============== [PASSED] drm_test_rect_rotate ===============
[03:35:14] ================ drm_test_rect_rotate_inv  =================
[03:35:14] [PASSED] reflect-x
[03:35:14] [PASSED] reflect-y
[03:35:14] [PASSED] rotate-0
[03:35:14] [PASSED] rotate-90
[03:35:14] [PASSED] rotate-180
[03:35:14] [PASSED] rotate-270
[03:35:14] ============ [PASSED] drm_test_rect_rotate_inv =============
[03:35:14] ==================== [PASSED] drm_rect =====================
[03:35:14] ============ drm_sysfb_modeset_test (1 subtest) ============
[03:35:14] ============ drm_test_sysfb_build_fourcc_list  =============
[03:35:14] [PASSED] no native formats
[03:35:14] [PASSED] XRGB8888 as native format
[03:35:14] [PASSED] remove duplicates
[03:35:14] [PASSED] convert alpha formats
[03:35:14] [PASSED] random formats
[03:35:14] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[03:35:14] ============= [PASSED] drm_sysfb_modeset_test ==============
[03:35:14] ================== drm_fixp (2 subtests) ===================
[03:35:14] [PASSED] drm_test_int2fixp
[03:35:14] [PASSED] drm_test_sm2fixp
[03:35:14] ==================== [PASSED] drm_fixp =====================
[03:35:14] ============================================================
[03:35:14] Testing complete. Ran 701 tests: passed: 701
[03:35:14] Elapsed time: 29.000s total, 2.634s configuring, 26.000s building, 0.364s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[03:35:14] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[03:35:17] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[03:35:27] Starting KUnit Kernel (1/1)...
[03:35:27] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[03:35:27] ================= ttm_device (5 subtests) ==================
[03:35:27] [PASSED] ttm_device_init_basic
[03:35:27] [PASSED] ttm_device_init_multiple
[03:35:27] [PASSED] ttm_device_fini_basic
[03:35:27] [PASSED] ttm_device_init_no_vma_man
[03:35:27] ================== ttm_device_init_pools  ==================
[03:35:27] [PASSED] No DMA allocations, no DMA32 required
[03:35:27] [PASSED] DMA allocations, DMA32 required
[03:35:27] [PASSED] No DMA allocations, DMA32 required
[03:35:27] [PASSED] DMA allocations, no DMA32 required
[03:35:27] ============== [PASSED] ttm_device_init_pools ==============
[03:35:27] =================== [PASSED] ttm_device ====================
[03:35:27] ================== ttm_pool (8 subtests) ===================
[03:35:27] ================== ttm_pool_alloc_basic  ===================
[03:35:27] [PASSED] One page
[03:35:27] [PASSED] More than one page
[03:35:27] [PASSED] Above the allocation limit
[03:35:27] [PASSED] One page, with coherent DMA mappings enabled
[03:35:27] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[03:35:27] ============== [PASSED] ttm_pool_alloc_basic ===============
[03:35:27] ============== ttm_pool_alloc_basic_dma_addr  ==============
[03:35:27] [PASSED] One page
[03:35:27] [PASSED] More than one page
[03:35:27] [PASSED] Above the allocation limit
[03:35:27] [PASSED] One page, with coherent DMA mappings enabled
[03:35:27] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[03:35:27] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[03:35:27] [PASSED] ttm_pool_alloc_order_caching_match
[03:35:27] [PASSED] ttm_pool_alloc_caching_mismatch
[03:35:27] [PASSED] ttm_pool_alloc_order_mismatch
[03:35:27] [PASSED] ttm_pool_free_dma_alloc
[03:35:27] [PASSED] ttm_pool_free_no_dma_alloc
[03:35:27] [PASSED] ttm_pool_fini_basic
[03:35:27] ==================== [PASSED] ttm_pool =====================
[03:35:27] ================ ttm_resource (8 subtests) =================
[03:35:27] ================= ttm_resource_init_basic  =================
[03:35:27] [PASSED] Init resource in TTM_PL_SYSTEM
[03:35:27] [PASSED] Init resource in TTM_PL_VRAM
[03:35:27] [PASSED] Init resource in a private placement
[03:35:27] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[03:35:27] ============= [PASSED] ttm_resource_init_basic =============
[03:35:27] [PASSED] ttm_resource_init_pinned
[03:35:27] [PASSED] ttm_resource_fini_basic
[03:35:27] [PASSED] ttm_resource_manager_init_basic
[03:35:27] [PASSED] ttm_resource_manager_usage_basic
[03:35:27] [PASSED] ttm_resource_manager_set_used_basic
[03:35:27] [PASSED] ttm_sys_man_alloc_basic
[03:35:27] [PASSED] ttm_sys_man_free_basic
[03:35:27] ================== [PASSED] ttm_resource ===================
[03:35:27] =================== ttm_tt (15 subtests) ===================
[03:35:27] ==================== ttm_tt_init_basic  ====================
[03:35:27] [PASSED] Page-aligned size
[03:35:27] [PASSED] Extra pages requested
[03:35:27] ================ [PASSED] ttm_tt_init_basic ================
[03:35:27] [PASSED] ttm_tt_init_misaligned
[03:35:27] [PASSED] ttm_tt_fini_basic
[03:35:27] [PASSED] ttm_tt_fini_sg
[03:35:27] [PASSED] ttm_tt_fini_shmem
[03:35:27] [PASSED] ttm_tt_create_basic
[03:35:27] [PASSED] ttm_tt_create_invalid_bo_type
[03:35:27] [PASSED] ttm_tt_create_ttm_exists
[03:35:27] [PASSED] ttm_tt_create_failed
[03:35:27] [PASSED] ttm_tt_destroy_basic
[03:35:27] [PASSED] ttm_tt_populate_null_ttm
[03:35:27] [PASSED] ttm_tt_populate_populated_ttm
[03:35:27] [PASSED] ttm_tt_unpopulate_basic
[03:35:27] [PASSED] ttm_tt_unpopulate_empty_ttm
[03:35:27] [PASSED] ttm_tt_swapin_basic
[03:35:27] ===================== [PASSED] ttm_tt ======================
[03:35:27] =================== ttm_bo (14 subtests) ===================
[03:35:27] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[03:35:27] [PASSED] Cannot be interrupted and sleeps
[03:35:27] [PASSED] Cannot be interrupted, locks straight away
[03:35:27] [PASSED] Can be interrupted, sleeps
[03:35:27] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[03:35:27] [PASSED] ttm_bo_reserve_locked_no_sleep
[03:35:27] [PASSED] ttm_bo_reserve_no_wait_ticket
[03:35:27] [PASSED] ttm_bo_reserve_double_resv
[03:35:27] [PASSED] ttm_bo_reserve_interrupted
[03:35:27] [PASSED] ttm_bo_reserve_deadlock
[03:35:27] [PASSED] ttm_bo_unreserve_basic
[03:35:27] [PASSED] ttm_bo_unreserve_pinned
[03:35:27] [PASSED] ttm_bo_unreserve_bulk
[03:35:27] [PASSED] ttm_bo_fini_basic
[03:35:27] [PASSED] ttm_bo_fini_shared_resv
[03:35:27] [PASSED] ttm_bo_pin_basic
[03:35:27] [PASSED] ttm_bo_pin_unpin_resource
[03:35:27] [PASSED] ttm_bo_multiple_pin_one_unpin
[03:35:27] ===================== [PASSED] ttm_bo ======================
[03:35:27] ============== ttm_bo_validate (22 subtests) ===============
[03:35:27] ============== ttm_bo_init_reserved_sys_man  ===============
[03:35:27] [PASSED] Buffer object for userspace
[03:35:27] [PASSED] Kernel buffer object
[03:35:27] [PASSED] Shared buffer object
[03:35:27] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[03:35:27] ============== ttm_bo_init_reserved_mock_man  ==============
[03:35:27] [PASSED] Buffer object for userspace
[03:35:27] [PASSED] Kernel buffer object
[03:35:27] [PASSED] Shared buffer object
[03:35:27] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[03:35:27] [PASSED] ttm_bo_init_reserved_resv
[03:35:27] ================== ttm_bo_validate_basic  ==================
[03:35:27] [PASSED] Buffer object for userspace
[03:35:27] [PASSED] Kernel buffer object
[03:35:27] [PASSED] Shared buffer object
[03:35:27] ============== [PASSED] ttm_bo_validate_basic ==============
[03:35:27] [PASSED] ttm_bo_validate_invalid_placement
[03:35:27] ============= ttm_bo_validate_same_placement  ==============
[03:35:27] [PASSED] System manager
[03:35:27] [PASSED] VRAM manager
[03:35:27] ========= [PASSED] ttm_bo_validate_same_placement ==========
[03:35:27] [PASSED] ttm_bo_validate_failed_alloc
[03:35:27] [PASSED] ttm_bo_validate_pinned
[03:35:27] [PASSED] ttm_bo_validate_busy_placement
[03:35:27] ================ ttm_bo_validate_multihop  =================
[03:35:27] [PASSED] Buffer object for userspace
[03:35:27] [PASSED] Kernel buffer object
[03:35:27] [PASSED] Shared buffer object
[03:35:27] ============ [PASSED] ttm_bo_validate_multihop =============
[03:35:27] ========== ttm_bo_validate_no_placement_signaled  ==========
[03:35:27] [PASSED] Buffer object in system domain, no page vector
[03:35:27] [PASSED] Buffer object in system domain with an existing page vector
[03:35:27] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[03:35:27] ======== ttm_bo_validate_no_placement_not_signaled  ========
[03:35:27] [PASSED] Buffer object for userspace
[03:35:27] [PASSED] Kernel buffer object
[03:35:27] [PASSED] Shared buffer object
[03:35:27] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[03:35:27] [PASSED] ttm_bo_validate_move_fence_signaled
[03:35:28] ========= ttm_bo_validate_move_fence_not_signaled  =========
[03:35:28] [PASSED] Waits for GPU
[03:35:28] [PASSED] Tries to lock straight away
[03:35:28] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[03:35:28] [PASSED] ttm_bo_validate_swapout
[03:35:28] [PASSED] ttm_bo_validate_happy_evict
[03:35:28] [PASSED] ttm_bo_validate_all_pinned_evict
[03:35:28] [PASSED] ttm_bo_validate_allowed_only_evict
[03:35:28] [PASSED] ttm_bo_validate_deleted_evict
[03:35:28] [PASSED] ttm_bo_validate_busy_domain_evict
[03:35:28] [PASSED] ttm_bo_validate_evict_gutting
[03:35:28] [PASSED] ttm_bo_validate_recursive_evict
[03:35:28] ================= [PASSED] ttm_bo_validate =================
[03:35:28] ============================================================
[03:35:28] Testing complete. Ran 102 tests: passed: 102
[03:35:28] Elapsed time: 13.365s total, 2.576s configuring, 10.524s building, 0.225s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[03:35:28] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[03:35:30] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[03:35:39] Starting KUnit Kernel (1/1)...
[03:35:39] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[03:35:39] =============== dma-buf-fence (12 subtests) ================
[03:35:39] [PASSED] test_sanitycheck
[03:35:39] [PASSED] test_signaling
[03:35:39] [PASSED] test_add_callback
[03:35:39] [PASSED] test_late_add_callback
[03:35:39] [PASSED] test_rm_callback
[03:35:39] [PASSED] test_late_rm_callback
[03:35:39] [PASSED] test_status
[03:35:39] [PASSED] test_error
[03:35:39] [PASSED] test_wait
[03:35:39] [PASSED] test_wait_timeout
[03:35:39] [PASSED] test_stub
[03:35:39] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[03:35:39] ================== [PASSED] dma-buf-fence ==================
[03:35:39] ============ dma-buf-fence-chain (11 subtests) =============
[03:35:39] [PASSED] test_sanitycheck
[03:35:39] [PASSED] test_find_seqno
[03:35:39] [PASSED] test_find_signaled
[03:35:39] [PASSED] test_find_out_of_order
[03:35:44] [PASSED] test_find_gap
[03:35:44] [PASSED] test_find_race
[03:35:44] [PASSED] test_signal_forward
[03:35:44] [PASSED] test_signal_backward
[03:35:45] [PASSED] test_wait_forward
[03:35:45] [PASSED] test_wait_backward
[03:35:45] [PASSED] test_wait_random
[03:35:45] =============== [PASSED] dma-buf-fence-chain ===============
[03:35:45] ============ dma-buf-fence-unwrap (11 subtests) ============
[03:35:45] [PASSED] test_sanitycheck
[03:35:45] [PASSED] test_unwrap_array
[03:35:45] [PASSED] test_unwrap_chain
[03:35:45] [PASSED] test_unwrap_chain_array
[03:35:45] [PASSED] test_unwrap_merge
[03:35:45] [PASSED] test_unwrap_merge_duplicate
[03:35:45] [PASSED] test_unwrap_merge_seqno
[03:35:45] [PASSED] test_unwrap_merge_order
[03:35:45] [PASSED] test_unwrap_merge_complex
[03:35:45] [PASSED] test_unwrap_merge_complex_seqno
[03:35:45] [PASSED] test_dedup_empty
[03:35:45] ============== [PASSED] dma-buf-fence-unwrap ===============
[03:35:45] ================ dma-buf-resv (5 subtests) =================
[03:35:45] [PASSED] test_sanitycheck
[03:35:45] ===================== test_signaling  ======================
[03:35:45] [PASSED] kernel
[03:35:45] [PASSED] write
[03:35:45] [PASSED] read
[03:35:45] [PASSED] bookkeep
[03:35:45] ================= [PASSED] test_signaling ==================
[03:35:45] ====================== test_for_each  ======================
[03:35:45] [PASSED] kernel
[03:35:45] [PASSED] write
[03:35:45] [PASSED] read
[03:35:45] [PASSED] bookkeep
[03:35:45] ================== [PASSED] test_for_each ==================
[03:35:45] ================= test_for_each_unlocked  ==================
[03:35:45] [PASSED] kernel
[03:35:45] [PASSED] write
[03:35:45] [PASSED] read
[03:35:45] [PASSED] bookkeep
[03:35:45] ============= [PASSED] test_for_each_unlocked ==============
[03:35:45] ===================== test_get_fences  =====================
[03:35:45] [PASSED] kernel
[03:35:45] [PASSED] write
[03:35:45] [PASSED] read
[03:35:45] [PASSED] bookkeep
[03:35:45] ================= [PASSED] test_get_fences =================
[03:35:45] ================== [PASSED] dma-buf-resv ===================
[03:35:45] ============================================================
[03:35:45] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[03:35:45] Elapsed time: 16.817s total, 2.567s configuring, 8.879s building, 5.337s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


