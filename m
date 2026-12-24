Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE01606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 00:46:30 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BE8010E8F2;
	Thu, 24 Dec 2026 00:46:30 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2E8C10E78F;
 Thu, 24 Dec 2026 00:46:29 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/xe/ggtt=3A_Defer_GGTT_node?=
 =?utf-8?q?_removal_across_system_suspend_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Zongyao Bai" <zongyao.bai@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 24 Dec 2026 00:46:29 -0000
Message-ID: <179807318985.55839.15891311851197348752@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261224003719.143798-1-zongyao.bai@intel.com>
In-Reply-To: <20261224003719.143798-1-zongyao.bai@intel.com>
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

Series: drm/xe/ggtt: Defer GGTT node removal across system suspend (rev2)
URL   : https://patchwork.freedesktop.org/series/182528/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[00:44:16] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[00:44:21] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[00:44:42] Starting KUnit Kernel (1/1)...
[00:44:42] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[00:44:42] ================= gpu_buddy (15 subtests) ==================
[00:44:42] [PASSED] gpu_test_buddy_alloc_limit
[00:44:42] [PASSED] gpu_test_buddy_alloc_optimistic
[00:44:42] [PASSED] gpu_test_buddy_alloc_pessimistic
[00:44:42] [PASSED] gpu_test_buddy_alloc_pathological
[00:44:42] [PASSED] gpu_test_buddy_alloc_contiguous
[00:44:42] [PASSED] gpu_test_buddy_alloc_clear
[00:44:42] [PASSED] gpu_test_buddy_alloc_range
[00:44:42] [PASSED] gpu_test_buddy_alloc_range_bias
[00:44:42] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[00:44:44] [PASSED] gpu_test_buddy_fragmentation_performance
[00:44:44] [PASSED] gpu_test_buddy_dirty_tracker_performance
[00:44:44] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[00:44:44] [PASSED] gpu_test_buddy_offset_aligned_allocation
[00:44:44] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[00:44:44] [PASSED] gpu_test_buddy_addr_to_block
[00:44:44] ==================== [PASSED] gpu_buddy ====================
[00:44:44] ============================================================
[00:44:44] Testing complete. Ran 15 tests: passed: 15
[00:44:44] Elapsed time: 28.266s total, 5.121s configuring, 20.927s building, 2.179s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[00:44:44] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[00:44:47] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[00:45:26] Starting KUnit Kernel (1/1)...
[00:45:26] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[00:45:26] ================ xe_ggtt_iov (10 subtests) =================
[00:45:26] [PASSED] init_shared_pf
[00:45:26] [PASSED] init_partial_overlap
[00:45:26] [PASSED] alloc_usable_pool_low
[00:45:26] [PASSED] alloc_shareable_pool_high
[00:45:26] [PASSED] alloc_partial_overlap
[00:45:26] [PASSED] alloc_partial_overlap_usable_full
[00:45:26] [PASSED] alloc_partial_overlap_shareable_full
[00:45:26] [PASSED] alloc_shareable_pool_unavailable
[00:45:26] [PASSED] alloc_shareable_pool_oversized
[00:45:26] [PASSED] alloc_shareable_aligned_addr
[00:45:26] =================== [PASSED] xe_ggtt_iov ===================
[00:45:26] =================== xe_ggtt (3 subtests) ===================
[00:45:26] [PASSED] init_native
[00:45:26] [PASSED] alloc_usable_pool_native
[00:45:26] [PASSED] alloc_usable_pool_oversized
[00:45:26] ===================== [PASSED] xe_ggtt =====================
[00:45:26] ================== guc_buf (11 subtests) ===================
[00:45:26] [PASSED] test_smallest
[00:45:26] [PASSED] test_largest
[00:45:26] [PASSED] test_granular
[00:45:26] [PASSED] test_unique
[00:45:26] [PASSED] test_overlap
[00:45:26] [PASSED] test_reusable
[00:45:26] [PASSED] test_too_big
[00:45:26] [PASSED] test_flush
[00:45:26] [PASSED] test_lookup
[00:45:26] [PASSED] test_data
[00:45:26] [PASSED] test_class
[00:45:26] ===================== [PASSED] guc_buf =====================
[00:45:26] =================== guc_dbm (9 subtests) ===================
[00:45:26] [PASSED] test_init_out_of_range
[00:45:26] [PASSED] test_empty
[00:45:26] [PASSED] test_default
[00:45:26] ======================== test_size  ========================
[00:45:26] [PASSED] 4
[00:45:26] [PASSED] 8
[00:45:26] [PASSED] 32
[00:45:26] [PASSED] 256
[00:45:26] ==================== [PASSED] test_size ====================
[00:45:26] ======================= test_reuse  ========================
[00:45:26] [PASSED] 4
[00:45:26] [PASSED] 8
[00:45:26] [PASSED] 32
[00:45:26] [PASSED] 256
[00:45:26] =================== [PASSED] test_reuse ====================
[00:45:26] =================== test_range_overlap  ====================
[00:45:26] [PASSED] 4
[00:45:26] [PASSED] 8
[00:45:26] [PASSED] 32
[00:45:26] [PASSED] 256
[00:45:26] =============== [PASSED] test_range_overlap ================
[00:45:26] =================== test_range_compact  ====================
[00:45:26] [PASSED] 4
[00:45:26] [PASSED] 8
[00:45:26] [PASSED] 32
[00:45:26] [PASSED] 256
[00:45:26] =============== [PASSED] test_range_compact ================
[00:45:26] [PASSED] test_used_usable
[00:45:26] [PASSED] test_release_usable_range
[00:45:26] ===================== [PASSED] guc_dbm =====================
[00:45:26] ================= guc_dbm_pf (15 subtests) =================
[00:45:26] [PASSED] test_init_shared
[00:45:26] ==================== test_range_spare  =====================
[00:45:26] [PASSED] 4
[00:45:26] [PASSED] 8
[00:45:26] [PASSED] 32
[00:45:26] [PASSED] 256
[00:45:26] ================ [PASSED] test_range_spare =================
[00:45:26] [PASSED] test_limits
[00:45:26] [PASSED] test_overlap
[00:45:26] [PASSED] test_overlap_alloc
[00:45:26] [PASSED] test_overlap_release
[00:45:26] [PASSED] test_overlap_partial_init
[00:45:26] [PASSED] test_overlap_partial_shared_range_blocking
[00:45:26] [PASSED] test_used_shareable
[00:45:26] [PASSED] test_used_mixed
[00:45:26] [PASSED] test_release_shareable_range
[00:45:26] [PASSED] test_split_boundaries
[00:45:26] [PASSED] test_shareable_quota
[00:45:26] [PASSED] test_shareable_spare
[00:45:26] [PASSED] test_shareable_spare_fragmented_tail
[00:45:26] =================== [PASSED] guc_dbm_pf ====================
[00:45:26] ================== guc_idm (22 subtests) ===================
[00:45:26] [PASSED] bad_init
[00:45:26] [PASSED] no_init
[00:45:26] [PASSED] init_fini
[00:45:26] [PASSED] check_init_small
[00:45:26] [PASSED] check_init_shared
[00:45:26] [PASSED] check_used
[00:45:27] [PASSED] check_quota
[00:45:27] [PASSED] check_all
[00:45:27] [PASSED] check_limits
[00:45:27] [PASSED] check_overlap
[00:45:27] [PASSED] check_overlap_alloc
[00:45:27] [PASSED] check_overlap_release
[00:45:27] [PASSED] check_overlap_partial_init
[00:45:27] [PASSED] check_overlap_partial_shared_range_blocking
[00:45:27] [PASSED] check_used_usable
[00:45:27] [PASSED] check_used_shareable
[00:45:27] [PASSED] check_used_mixed
[00:45:27] [PASSED] check_release_usable_range
[00:45:27] [PASSED] check_release_shareable_range
[00:45:27] [PASSED] check_split_boundaries
[00:45:27] [PASSED] check_shareable_spare
[00:45:27] [PASSED] check_shareable_spare_fragmented_tail
[00:45:27] ===================== [PASSED] guc_idm =====================
[00:45:27] ============== guc_klv_helpers (14 subtests) ===============
[00:45:27] [PASSED] test_count
[00:45:27] [PASSED] test_print_nested
[00:45:27] [PASSED] test_encode_u32
[00:45:27] [PASSED] test_encode_u64
[00:45:27] [PASSED] test_encode_string
[00:45:27] [PASSED] test_encode_object_raw
[00:45:27] [PASSED] test_encode_object_klv
[00:45:27] [PASSED] test_encode_object_nested
[00:45:27] [PASSED] test_encode_object_basic
[00:45:27] ===================== test_decode_u16  =====================
[00:45:27] [PASSED] empty
[00:45:27] [PASSED] valid
[00:45:27] [PASSED] max
[00:45:27] [PASSED] big
[00:45:27] [PASSED] long
[00:45:27] ================= [PASSED] test_decode_u16 =================
[00:45:27] ===================== test_decode_u32  =====================
[00:45:27] [PASSED] empty
[00:45:27] [PASSED] valid
[00:45:27] [PASSED] max
[00:45:27] [PASSED] long
[00:45:27] ================= [PASSED] test_decode_u32 =================
[00:45:27] ===================== test_decode_u64  =====================
[00:45:27] [PASSED] empty
[00:45:27] [PASSED] short
[00:45:27] [PASSED] valid
[00:45:27] [PASSED] max
[00:45:27] [PASSED] long
[00:45:27] ================= [PASSED] test_decode_u64 =================
[00:45:27] ===================== test_decode_str  =====================
[00:45:27] [PASSED] empty
[00:45:27] [PASSED] one
[00:45:27] [PASSED] one_trash
[00:45:27] [PASSED] two
[00:45:27] [PASSED] two_trash
[00:45:27] [PASSED] three
[00:45:27] [PASSED] dword
[00:45:27] [PASSED] four
[00:45:27] [PASSED] five
[00:45:27] [PASSED] six
[00:45:27] [PASSED] seven
[00:45:27] [PASSED] qword
[00:45:27] ================= [PASSED] test_decode_str =================
[00:45:27] [PASSED] test_print
[00:45:27] ================= [PASSED] guc_klv_helpers =================
[00:45:27] ================== xe_guc_log (1 subtest) ==================
[00:45:27] =================== test_add_crash_dump  ===================
[00:45:27] [PASSED] zero_size
[00:45:27] [PASSED] single_chunk_all_zero
[00:45:27] [PASSED] single_chunk_nonzero
[00:45:27] [PASSED] span_two_chunks_all_zero
[00:45:27] [PASSED] span_two_chunks_nonzero_in_first
[00:45:27] [PASSED] span_two_chunks_nonzero_in_second
[00:45:27] [PASSED] span_three_chunks_nonzero_last_byte
[00:45:27] [PASSED] end_at_snapshot_size_all_zero
[00:45:27] [PASSED] end_at_snapshot_size_nonzero
[00:45:27] =============== [PASSED] test_add_crash_dump ===============
[00:45:27] =================== [PASSED] xe_guc_log ====================
[00:45:27] =================== xe_log (6 subtests) ====================
[00:45:27] [PASSED] demo_cper
[00:45:27] [PASSED] demo_dmesg
[00:45:27] [PASSED] test_cper_null_xe
[00:45:27] ======================= test_dmesg  ========================
[00:45:27] [PASSED] test_fatal
[00:45:27] [PASSED] test_fatal_tile
[00:45:27] [PASSED] test_fatal_gt
[00:45:27] [PASSED] test_fatal_comp
[00:45:27] [PASSED] test_fatal_comp_tile
[00:45:27] [PASSED] test_fatal_comp_gt
[00:45:27] [PASSED] test_fatal_all
[00:45:27] [PASSED] test_recoverable
[00:45:27] [PASSED] test_recoverable_tile
[00:45:27] [PASSED] test_recoverable_gt
[00:45:27] [PASSED] test_recoverable_comp
[00:45:27] [PASSED] test_recoverable_comp_tile
[00:45:27] [PASSED] test_recoverable_comp_gt
[00:45:27] [PASSED] test_recoverable_all
[00:45:27] [PASSED] test_info
[00:45:27] [PASSED] test_info_tile
[00:45:27] [PASSED] test_info_gt
[00:45:27] [PASSED] test_info_err
[00:45:27] [PASSED] test_info_comp
[00:45:27] [PASSED] test_info_comp_tile
[00:45:27] [PASSED] test_info_comp_gt
[00:45:27] [PASSED] test_info_all
[00:45:27] [PASSED] test_hw_fatal
[00:45:27] [PASSED] test_hw_recoverable
[00:45:27] [PASSED] test_hw_corrected
[00:45:27] [PASSED] test_hw_informational
[00:45:27] =================== [PASSED] test_dmesg ====================
[00:45:27] ====================== test_sw_cper  =======================
[00:45:27] [PASSED] sw-fatal-errno
[00:45:27] [PASSED] sw-recoverable-errno
[00:45:27] [PASSED] sw-corrected
[00:45:27] [PASSED] sw-informational
[00:45:27] [PASSED] sw-with-error-class
[00:45:27] ================== [PASSED] test_sw_cper ===================
[00:45:27] ====================== test_invalid  =======================
[00:45:27] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[00:45:27] ================== [SKIPPED] test_invalid ==================
[00:45:27] ===================== [PASSED] xe_log ======================
[00:45:27] ================== no_relay (3 subtests) ===================
[00:45:27] [PASSED] xe_drops_guc2pf_if_not_ready
[00:45:27] [PASSED] xe_drops_guc2vf_if_not_ready
[00:45:27] [PASSED] xe_rejects_send_if_not_ready
[00:45:27] ==================== [PASSED] no_relay =====================
[00:45:27] ================== pf_relay (14 subtests) ==================
[00:45:27] [PASSED] pf_rejects_guc2pf_too_short
[00:45:27] [PASSED] pf_rejects_guc2pf_too_long
[00:45:27] [PASSED] pf_rejects_guc2pf_no_payload
[00:45:27] [PASSED] pf_fails_no_payload
[00:45:27] [PASSED] pf_fails_bad_origin
[00:45:27] [PASSED] pf_fails_bad_type
[00:45:27] [PASSED] pf_txn_reports_error
[00:45:27] [PASSED] pf_txn_sends_pf2guc
[00:45:27] [PASSED] pf_sends_pf2guc
[00:45:27] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[00:45:27] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[00:45:27] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[00:45:27] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[00:45:27] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[00:45:27] ==================== [PASSED] pf_relay =====================
[00:45:27] ================== vf_relay (3 subtests) ===================
[00:45:27] [PASSED] vf_rejects_guc2vf_too_short
[00:45:27] [PASSED] vf_rejects_guc2vf_too_long
[00:45:27] [PASSED] vf_rejects_guc2vf_no_payload
[00:45:27] ==================== [PASSED] vf_relay =====================
[00:45:27] ================ pf_gt_config (9 subtests) =================
[00:45:27] [PASSED] fair_contexts_1vf
[00:45:27] [PASSED] fair_doorbells_1vf
[00:45:27] [PASSED] fair_ggtt_1vf
[00:45:27] ====================== fair_vram_1vf  ======================
[00:45:27] [PASSED] 3.50 GiB
[00:45:27] [PASSED] 11.5 GiB
[00:45:27] [PASSED] 15.5 GiB
[00:45:27] [PASSED] 31.5 GiB
[00:45:27] [PASSED] 63.5 GiB
[00:45:27] [PASSED] 1.91 GiB
[00:45:27] ================== [PASSED] fair_vram_1vf ==================
[00:45:27] ================ fair_vram_1vf_admin_only  =================
[00:45:27] [PASSED] 3.50 GiB
[00:45:27] [PASSED] 11.5 GiB
[00:45:27] [PASSED] 15.5 GiB
[00:45:27] [PASSED] 31.5 GiB
[00:45:27] [PASSED] 63.5 GiB
[00:45:27] [PASSED] 1.91 GiB
[00:45:27] ============ [PASSED] fair_vram_1vf_admin_only =============
[00:45:27] ====================== fair_contexts  ======================
[00:45:27] [PASSED] 1 VF
[00:45:27] [PASSED] 2 VFs
[00:45:27] [PASSED] 3 VFs
[00:45:27] [PASSED] 4 VFs
[00:45:27] [PASSED] 5 VFs
[00:45:27] [PASSED] 6 VFs
[00:45:27] [PASSED] 7 VFs
[00:45:27] [PASSED] 8 VFs
[00:45:27] [PASSED] 9 VFs
[00:45:27] [PASSED] 10 VFs
[00:45:27] [PASSED] 11 VFs
[00:45:27] [PASSED] 12 VFs
[00:45:27] [PASSED] 13 VFs
[00:45:27] [PASSED] 14 VFs
[00:45:27] [PASSED] 15 VFs
[00:45:27] [PASSED] 16 VFs
[00:45:27] [PASSED] 17 VFs
[00:45:27] [PASSED] 18 VFs
[00:45:27] [PASSED] 19 VFs
[00:45:27] [PASSED] 20 VFs
[00:45:27] [PASSED] 21 VFs
[00:45:27] [PASSED] 22 VFs
[00:45:27] [PASSED] 23 VFs
[00:45:27] [PASSED] 24 VFs
[00:45:27] [PASSED] 25 VFs
[00:45:27] [PASSED] 26 VFs
[00:45:27] [PASSED] 27 VFs
[00:45:27] [PASSED] 28 VFs
[00:45:27] [PASSED] 29 VFs
[00:45:27] [PASSED] 30 VFs
[00:45:27] [PASSED] 31 VFs
[00:45:27] [PASSED] 32 VFs
[00:45:27] [PASSED] 33 VFs
[00:45:27] [PASSED] 34 VFs
[00:45:27] [PASSED] 35 VFs
[00:45:27] [PASSED] 36 VFs
[00:45:27] [PASSED] 37 VFs
[00:45:27] [PASSED] 38 VFs
[00:45:27] [PASSED] 39 VFs
[00:45:27] [PASSED] 40 VFs
[00:45:27] [PASSED] 41 VFs
[00:45:27] [PASSED] 42 VFs
[00:45:27] [PASSED] 43 VFs
[00:45:27] [PASSED] 44 VFs
[00:45:27] [PASSED] 45 VFs
[00:45:27] [PASSED] 46 VFs
[00:45:27] [PASSED] 47 VFs
[00:45:27] [PASSED] 48 VFs
[00:45:27] [PASSED] 49 VFs
[00:45:27] [PASSED] 50 VFs
[00:45:27] [PASSED] 51 VFs
[00:45:27] [PASSED] 52 VFs
[00:45:27] [PASSED] 53 VFs
[00:45:27] [PASSED] 54 VFs
[00:45:27] [PASSED] 55 VFs
[00:45:27] [PASSED] 56 VFs
[00:45:27] [PASSED] 57 VFs
[00:45:27] [PASSED] 58 VFs
[00:45:27] [PASSED] 59 VFs
[00:45:27] [PASSED] 60 VFs
[00:45:27] [PASSED] 61 VFs
[00:45:27] [PASSED] 62 VFs
[00:45:27] [PASSED] 63 VFs
[00:45:27] ================== [PASSED] fair_contexts ==================
[00:45:27] ===================== fair_doorbells  ======================
[00:45:27] [PASSED] 1 VF
[00:45:27] [PASSED] 2 VFs
[00:45:27] [PASSED] 3 VFs
[00:45:27] [PASSED] 4 VFs
[00:45:27] [PASSED] 5 VFs
[00:45:27] [PASSED] 6 VFs
[00:45:27] [PASSED] 7 VFs
[00:45:27] [PASSED] 8 VFs
[00:45:27] [PASSED] 9 VFs
[00:45:27] [PASSED] 10 VFs
[00:45:27] [PASSED] 11 VFs
[00:45:27] [PASSED] 12 VFs
[00:45:27] [PASSED] 13 VFs
[00:45:27] [PASSED] 14 VFs
[00:45:27] [PASSED] 15 VFs
[00:45:27] [PASSED] 16 VFs
[00:45:27] [PASSED] 17 VFs
[00:45:27] [PASSED] 18 VFs
[00:45:27] [PASSED] 19 VFs
[00:45:27] [PASSED] 20 VFs
[00:45:27] [PASSED] 21 VFs
[00:45:27] [PASSED] 22 VFs
[00:45:27] [PASSED] 23 VFs
[00:45:27] [PASSED] 24 VFs
[00:45:27] [PASSED] 25 VFs
[00:45:27] [PASSED] 26 VFs
[00:45:27] [PASSED] 27 VFs
[00:45:27] [PASSED] 28 VFs
[00:45:27] [PASSED] 29 VFs
[00:45:27] [PASSED] 30 VFs
[00:45:27] [PASSED] 31 VFs
[00:45:27] [PASSED] 32 VFs
[00:45:27] [PASSED] 33 VFs
[00:45:27] [PASSED] 34 VFs
[00:45:27] [PASSED] 35 VFs
[00:45:27] [PASSED] 36 VFs
[00:45:27] [PASSED] 37 VFs
[00:45:27] [PASSED] 38 VFs
[00:45:27] [PASSED] 39 VFs
[00:45:27] [PASSED] 40 VFs
[00:45:27] [PASSED] 41 VFs
[00:45:27] [PASSED] 42 VFs
[00:45:27] [PASSED] 43 VFs
[00:45:27] [PASSED] 44 VFs
[00:45:27] [PASSED] 45 VFs
[00:45:27] [PASSED] 46 VFs
[00:45:27] [PASSED] 47 VFs
[00:45:27] [PASSED] 48 VFs
[00:45:27] [PASSED] 49 VFs
[00:45:27] [PASSED] 50 VFs
[00:45:27] [PASSED] 51 VFs
[00:45:27] [PASSED] 52 VFs
[00:45:27] [PASSED] 53 VFs
[00:45:27] [PASSED] 54 VFs
[00:45:27] [PASSED] 55 VFs
[00:45:27] [PASSED] 56 VFs
[00:45:27] [PASSED] 57 VFs
[00:45:27] [PASSED] 58 VFs
[00:45:27] [PASSED] 59 VFs
[00:45:27] [PASSED] 60 VFs
[00:45:27] [PASSED] 61 VFs
[00:45:27] [PASSED] 62 VFs
[00:45:27] [PASSED] 63 VFs
[00:45:27] ================= [PASSED] fair_doorbells ==================
[00:45:27] ======================== fair_ggtt  ========================
[00:45:27] [PASSED] 1 VF
[00:45:27] [PASSED] 2 VFs
[00:45:27] [PASSED] 3 VFs
[00:45:27] [PASSED] 4 VFs
[00:45:27] [PASSED] 5 VFs
[00:45:27] [PASSED] 6 VFs
[00:45:27] [PASSED] 7 VFs
[00:45:27] [PASSED] 8 VFs
[00:45:27] [PASSED] 9 VFs
[00:45:27] [PASSED] 10 VFs
[00:45:27] [PASSED] 11 VFs
[00:45:27] [PASSED] 12 VFs
[00:45:27] [PASSED] 13 VFs
[00:45:27] [PASSED] 14 VFs
[00:45:27] [PASSED] 15 VFs
[00:45:27] [PASSED] 16 VFs
[00:45:27] [PASSED] 17 VFs
[00:45:27] [PASSED] 18 VFs
[00:45:27] [PASSED] 19 VFs
[00:45:27] [PASSED] 20 VFs
[00:45:27] [PASSED] 21 VFs
[00:45:27] [PASSED] 22 VFs
[00:45:27] [PASSED] 23 VFs
[00:45:27] [PASSED] 24 VFs
[00:45:27] [PASSED] 25 VFs
[00:45:27] [PASSED] 26 VFs
[00:45:27] [PASSED] 27 VFs
[00:45:27] [PASSED] 28 VFs
[00:45:27] [PASSED] 29 VFs
[00:45:27] [PASSED] 30 VFs
[00:45:27] [PASSED] 31 VFs
[00:45:27] [PASSED] 32 VFs
[00:45:27] [PASSED] 33 VFs
[00:45:27] [PASSED] 34 VFs
[00:45:27] [PASSED] 35 VFs
[00:45:27] [PASSED] 36 VFs
[00:45:27] [PASSED] 37 VFs
[00:45:27] [PASSED] 38 VFs
[00:45:27] [PASSED] 39 VFs
[00:45:27] [PASSED] 40 VFs
[00:45:27] [PASSED] 41 VFs
[00:45:27] [PASSED] 42 VFs
[00:45:27] [PASSED] 43 VFs
[00:45:27] [PASSED] 44 VFs
[00:45:27] [PASSED] 45 VFs
[00:45:27] [PASSED] 46 VFs
[00:45:27] [PASSED] 47 VFs
[00:45:27] [PASSED] 48 VFs
[00:45:27] [PASSED] 49 VFs
[00:45:27] [PASSED] 50 VFs
[00:45:27] [PASSED] 51 VFs
[00:45:27] [PASSED] 52 VFs
[00:45:27] [PASSED] 53 VFs
[00:45:27] [PASSED] 54 VFs
[00:45:27] [PASSED] 55 VFs
[00:45:27] [PASSED] 56 VFs
[00:45:27] [PASSED] 57 VFs
[00:45:27] [PASSED] 58 VFs
[00:45:27] [PASSED] 59 VFs
[00:45:27] [PASSED] 60 VFs
[00:45:27] [PASSED] 61 VFs
[00:45:27] [PASSED] 62 VFs
[00:45:27] [PASSED] 63 VFs
[00:45:27] ==================== [PASSED] fair_ggtt ====================
[00:45:27] ======================== fair_vram  ========================
[00:45:27] [PASSED] 1 VF
[00:45:27] [PASSED] 2 VFs
[00:45:27] [PASSED] 3 VFs
[00:45:27] [PASSED] 4 VFs
[00:45:27] [PASSED] 5 VFs
[00:45:27] [PASSED] 6 VFs
[00:45:27] [PASSED] 7 VFs
[00:45:27] [PASSED] 8 VFs
[00:45:27] [PASSED] 9 VFs
[00:45:27] [PASSED] 10 VFs
[00:45:27] [PASSED] 11 VFs
[00:45:27] [PASSED] 12 VFs
[00:45:27] [PASSED] 13 VFs
[00:45:27] [PASSED] 14 VFs
[00:45:27] [PASSED] 15 VFs
[00:45:27] [PASSED] 16 VFs
[00:45:27] [PASSED] 17 VFs
[00:45:27] [PASSED] 18 VFs
[00:45:27] [PASSED] 19 VFs
[00:45:27] [PASSED] 20 VFs
[00:45:27] [PASSED] 21 VFs
[00:45:27] [PASSED] 22 VFs
[00:45:27] [PASSED] 23 VFs
[00:45:27] [PASSED] 24 VFs
[00:45:27] [PASSED] 25 VFs
[00:45:27] [PASSED] 26 VFs
[00:45:27] [PASSED] 27 VFs
[00:45:27] [PASSED] 28 VFs
[00:45:27] [PASSED] 29 VFs
[00:45:27] [PASSED] 30 VFs
[00:45:27] [PASSED] 31 VFs
[00:45:27] [PASSED] 32 VFs
[00:45:27] [PASSED] 33 VFs
[00:45:27] [PASSED] 34 VFs
[00:45:27] [PASSED] 35 VFs
[00:45:27] [PASSED] 36 VFs
[00:45:27] [PASSED] 37 VFs
[00:45:27] [PASSED] 38 VFs
[00:45:27] [PASSED] 39 VFs
[00:45:27] [PASSED] 40 VFs
[00:45:27] [PASSED] 41 VFs
[00:45:27] [PASSED] 42 VFs
[00:45:27] [PASSED] 43 VFs
[00:45:27] [PASSED] 44 VFs
[00:45:27] [PASSED] 45 VFs
[00:45:27] [PASSED] 46 VFs
[00:45:27] [PASSED] 47 VFs
[00:45:27] [PASSED] 48 VFs
[00:45:27] [PASSED] 49 VFs
[00:45:27] [PASSED] 50 VFs
[00:45:27] [PASSED] 51 VFs
[00:45:27] [PASSED] 52 VFs
[00:45:27] [PASSED] 53 VFs
[00:45:27] [PASSED] 54 VFs
[00:45:27] [PASSED] 55 VFs
[00:45:27] [PASSED] 56 VFs
[00:45:27] [PASSED] 57 VFs
[00:45:27] [PASSED] 58 VFs
[00:45:27] [PASSED] 59 VFs
[00:45:27] [PASSED] 60 VFs
[00:45:27] [PASSED] 61 VFs
[00:45:27] [PASSED] 62 VFs
[00:45:27] [PASSED] 63 VFs
[00:45:27] ==================== [PASSED] fair_vram ====================
[00:45:27] ================== [PASSED] pf_gt_config ===================
[00:45:27] ===================== lmtt (1 subtest) =====================
[00:45:27] ======================== test_ops  =========================
[00:45:27] [PASSED] 2-level
[00:45:27] [PASSED] multi-level
[00:45:27] ==================== [PASSED] test_ops =====================
[00:45:27] ====================== [PASSED] lmtt =======================
[00:45:27] ================= sriov_packet (1 subtest) =================
[00:45:27] [PASSED] test_descriptor_init
[00:45:27] ================== [PASSED] sriov_packet ===================
[00:45:27] ================ pf_profiles (30 subtests) =================
[00:45:27] [PASSED] import_valid
[00:45:27] [PASSED] import_without_version
[00:45:27] [PASSED] import_version_not_first
[00:45:27] [PASSED] import_concatenated
[00:45:27] [PASSED] import_concatenated_is_atomic
[00:45:27] [PASSED] import_unsupported_major
[00:45:27] [PASSED] import_newer_minor
[00:45:27] [PASSED] import_other_device
[00:45:27] [PASSED] import_same_name_other_device
[00:45:27] [PASSED] import_duplicate_is_atomic
[00:45:27] [PASSED] import_already_imported
[00:45:27] [PASSED] import_duplicate_keys
[00:45:27] [PASSED] import_missing_keys
[00:45:27] [PASSED] import_zero_values
[00:45:27] [PASSED] import_invalid_num_vfs
[00:45:27] [PASSED] import_over_max_vfs
[00:45:27] [PASSED] import_invalid_pf_priority
[00:45:27] [PASSED] import_invalid_vf_priority
[00:45:27] [PASSED] import_invalid_name
[00:45:27] [PASSED] import_invalid_description
[00:45:27] [PASSED] import_invalid_devids
[00:45:27] [PASSED] import_too_many_profiles
[00:45:27] [PASSED] import_invalid_blob_size
[00:45:27] [PASSED] replace_profiles
[00:45:27] [PASSED] replace_invalid_keeps_profiles
[00:45:27] [PASSED] replace_other_device_keeps_profiles
[00:45:27] [PASSED] replace_empty_deletes_all
[00:45:27] [PASSED] replace_frees_space
[00:45:27] [PASSED] replace_busy
[00:45:27] [PASSED] replace_held
[00:45:27] =================== [PASSED] pf_profiles ===================
[00:45:27] ================= pf_service (11 subtests) =================
[00:45:27] [PASSED] pf_negotiate_any
[00:45:27] [PASSED] pf_negotiate_base_match
[00:45:27] [PASSED] pf_negotiate_base_newer
[00:45:27] [PASSED] pf_negotiate_base_next
[00:45:27] [SKIPPED] pf_negotiate_base_older (no older minor)
[00:45:27] [PASSED] pf_negotiate_base_prev
[00:45:27] [PASSED] pf_negotiate_latest_match
[00:45:27] [PASSED] pf_negotiate_latest_newer
[00:45:27] [PASSED] pf_negotiate_latest_next
[00:45:27] [SKIPPED] pf_negotiate_latest_older (no older minor)
[00:45:27] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[00:45:27] =================== [PASSED] pf_service ====================
[00:45:27] ================= xe_guc_g2g (2 subtests) ==================
[00:45:27] ============== xe_live_guc_g2g_kunit_default  ==============
[00:45:27] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[00:45:27] ============== xe_live_guc_g2g_kunit_allmem  ===============
[00:45:27] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[00:45:27] =================== [SKIPPED] xe_guc_g2g ===================
[00:45:27] =================== xe_mocs (2 subtests) ===================
[00:45:27] ================ xe_live_mocs_kernel_kunit  ================
[00:45:27] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[00:45:27] ================ xe_live_mocs_reset_kunit  =================
[00:45:27] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[00:45:27] ==================== [SKIPPED] xe_mocs =====================
[00:45:27] ================= xe_migrate (3 subtests) ==================
[00:45:27] ================= xe_migrate_sanity_kunit  =================
[00:45:27] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[00:45:27] ================== xe_validate_ccs_kunit  ==================
[00:45:27] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[00:45:27] ============= xe_migrate_access_memory_kunit  ==============
[00:45:27] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[00:45:27] =================== [SKIPPED] xe_migrate ===================
[00:45:27] ================== xe_dma_buf (1 subtest) ==================
[00:45:27] ==================== xe_dma_buf_kunit  =====================
[00:45:27] ================ [SKIPPED] xe_dma_buf_kunit ================
[00:45:27] =================== [SKIPPED] xe_dma_buf ===================
[00:45:27] ================= xe_bo_shrink (1 subtest) =================
[00:45:27] =================== xe_bo_shrink_kunit  ====================
[00:45:27] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[00:45:27] ================== [SKIPPED] xe_bo_shrink ==================
[00:45:27] ==================== xe_bo (2 subtests) ====================
[00:45:27] ================== xe_ccs_migrate_kunit  ===================
[00:45:27] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[00:45:27] ==================== xe_bo_evict_kunit  ====================
[00:45:27] =============== [SKIPPED] xe_bo_evict_kunit ================
[00:45:27] ===================== [SKIPPED] xe_bo ======================
[00:45:27] =================== xe_any (9 subtests) ====================
[00:45:27] [PASSED] test_to_xe
[00:45:27] [PASSED] test_to_dev
[00:45:27] [PASSED] test_to_pdev
[00:45:27] [PASSED] test_to_drm
[00:45:27] [PASSED] test_if_pdev
[00:45:27] [PASSED] test_if_xe
[00:45:27] [PASSED] test_if_tile
[00:45:27] [PASSED] test_if_gt
[00:45:27] [PASSED] test_to_id
[00:45:27] ===================== [PASSED] xe_any ======================
[00:45:27] ==================== args (13 subtests) ====================
[00:45:27] [PASSED] count_args_test
[00:45:27] [PASSED] call_args_example
[00:45:27] [PASSED] call_args_test
[00:45:27] [PASSED] drop_first_arg_example
[00:45:27] [PASSED] drop_first_arg_test
[00:45:27] [PASSED] first_arg_example
[00:45:27] [PASSED] first_arg_test
[00:45:27] [PASSED] last_arg_example
[00:45:27] [PASSED] last_arg_test
[00:45:27] [PASSED] pick_arg_example
[00:45:27] [PASSED] if_args_example
[00:45:27] [PASSED] if_args_test
[00:45:27] [PASSED] sep_comma_example
[00:45:27] ====================== [PASSED] args =======================
[00:45:27] =================== xe_pci (3 subtests) ====================
[00:45:27] ==================== check_graphics_ip  ====================
[00:45:27] [PASSED] 12.00 Xe_LP
[00:45:27] [PASSED] 12.10 Xe_LP+
[00:45:27] [PASSED] 12.55 Xe_HPG
[00:45:27] [PASSED] 12.60 Xe_HPC
[00:45:27] [PASSED] 12.70 Xe_LPG
[00:45:27] [PASSED] 12.71 Xe_LPG
[00:45:27] [PASSED] 12.74 Xe_LPG+
[00:45:27] [PASSED] 20.01 Xe2_HPG
[00:45:27] [PASSED] 20.02 Xe2_HPG
[00:45:27] [PASSED] 20.04 Xe2_LPG
[00:45:27] [PASSED] 30.00 Xe3_LPG
[00:45:27] [PASSED] 30.01 Xe3_LPG
[00:45:27] [PASSED] 30.03 Xe3_LPG
[00:45:27] [PASSED] 30.04 Xe3_LPG
[00:45:27] [PASSED] 30.05 Xe3_LPG
[00:45:27] [PASSED] 35.10 Xe3p_LPG
[00:45:27] [PASSED] 35.11 Xe3p_XPC
[00:45:27] ================ [PASSED] check_graphics_ip ================
[00:45:27] ===================== check_media_ip  ======================
[00:45:27] [PASSED] 12.00 Xe_M
[00:45:27] [PASSED] 12.55 Xe_HPM
[00:45:27] [PASSED] 13.00 Xe_LPM+
[00:45:27] [PASSED] 13.01 Xe2_HPM
[00:45:27] [PASSED] 20.00 Xe2_LPM
[00:45:27] [PASSED] 30.00 Xe3_LPM
[00:45:27] [PASSED] 30.02 Xe3_LPM
[00:45:27] [PASSED] 35.00 Xe3p_LPM
[00:45:27] [PASSED] 35.03 Xe3p_HPM
[00:45:27] ================= [PASSED] check_media_ip ==================
[00:45:27] =================== check_platform_desc  ===================
[00:45:27] [PASSED] 0x9A60 (TIGERLAKE)
[00:45:27] [PASSED] 0x9A68 (TIGERLAKE)
[00:45:27] [PASSED] 0x9A70 (TIGERLAKE)
[00:45:27] [PASSED] 0x9A40 (TIGERLAKE)
[00:45:27] [PASSED] 0x9A49 (TIGERLAKE)
[00:45:27] [PASSED] 0x9A59 (TIGERLAKE)
[00:45:27] [PASSED] 0x9A78 (TIGERLAKE)
[00:45:27] [PASSED] 0x9AC0 (TIGERLAKE)
[00:45:27] [PASSED] 0x9AC9 (TIGERLAKE)
[00:45:27] [PASSED] 0x9AD9 (TIGERLAKE)
[00:45:27] [PASSED] 0x9AF8 (TIGERLAKE)
[00:45:27] [PASSED] 0x4C80 (ROCKETLAKE)
[00:45:27] [PASSED] 0x4C8A (ROCKETLAKE)
[00:45:27] [PASSED] 0x4C8B (ROCKETLAKE)
[00:45:27] [PASSED] 0x4C8C (ROCKETLAKE)
[00:45:27] [PASSED] 0x4C90 (ROCKETLAKE)
[00:45:27] [PASSED] 0x4C9A (ROCKETLAKE)
[00:45:27] [PASSED] 0x4680 (ALDERLAKE_S)
[00:45:27] [PASSED] 0x4682 (ALDERLAKE_S)
[00:45:27] [PASSED] 0x4688 (ALDERLAKE_S)
[00:45:27] [PASSED] 0x468A (ALDERLAKE_S)
[00:45:27] [PASSED] 0x468B (ALDERLAKE_S)
[00:45:27] [PASSED] 0x4690 (ALDERLAKE_S)
[00:45:27] [PASSED] 0x4692 (ALDERLAKE_S)
[00:45:27] [PASSED] 0x4693 (ALDERLAKE_S)
[00:45:27] [PASSED] 0x46A0 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46A1 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46A2 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46A3 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46A6 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46A8 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46AA (ALDERLAKE_P)
[00:45:27] [PASSED] 0x462A (ALDERLAKE_P)
[00:45:27] [PASSED] 0x4626 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x4628 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46B0 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46B1 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46B2 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46B3 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46C0 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46C1 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46C2 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46C3 (ALDERLAKE_P)
[00:45:27] [PASSED] 0x46D0 (ALDERLAKE_N)
[00:45:27] [PASSED] 0x46D1 (ALDERLAKE_N)
[00:45:27] [PASSED] 0x46D2 (ALDERLAKE_N)
[00:45:27] [PASSED] 0x46D3 (ALDERLAKE_N)
[00:45:27] [PASSED] 0x46D4 (ALDERLAKE_N)
[00:45:27] [PASSED] 0xA721 (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7A1 (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7A9 (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7AC (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7AD (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA720 (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7A0 (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7A8 (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7AA (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA7AB (ALDERLAKE_P)
[00:45:27] [PASSED] 0xA780 (ALDERLAKE_S)
[00:45:27] [PASSED] 0xA781 (ALDERLAKE_S)
[00:45:27] [PASSED] 0xA782 (ALDERLAKE_S)
[00:45:27] [PASSED] 0xA783 (ALDERLAKE_S)
[00:45:27] [PASSED] 0xA788 (ALDERLAKE_S)
[00:45:27] [PASSED] 0xA789 (ALDERLAKE_S)
[00:45:27] [PASSED] 0xA78A (ALDERLAKE_S)
[00:45:27] [PASSED] 0xA78B (ALDERLAKE_S)
[00:45:27] [PASSED] 0x4905 (DG1)
[00:45:27] [PASSED] 0x4906 (DG1)
[00:45:27] [PASSED] 0x4907 (DG1)
[00:45:27] [PASSED] 0x4908 (DG1)
[00:45:27] [PASSED] 0x4909 (DG1)
[00:45:27] [PASSED] 0x56C0 (DG2)
[00:45:27] [PASSED] 0x56C2 (DG2)
[00:45:27] [PASSED] 0x56C1 (DG2)
[00:45:27] [PASSED] 0x7D51 (METEORLAKE)
[00:45:27] [PASSED] 0x7DD1 (METEORLAKE)
[00:45:27] [PASSED] 0x7D41 (METEORLAKE)
[00:45:27] [PASSED] 0x7D67 (METEORLAKE)
[00:45:27] [PASSED] 0xB640 (METEORLAKE)
[00:45:27] [PASSED] 0x56A0 (DG2)
[00:45:27] [PASSED] 0x56A1 (DG2)
[00:45:27] [PASSED] 0x56A2 (DG2)
[00:45:27] [PASSED] 0x56BE (DG2)
[00:45:27] [PASSED] 0x56BF (DG2)
[00:45:27] [PASSED] 0x5690 (DG2)
[00:45:27] [PASSED] 0x5691 (DG2)
[00:45:27] [PASSED] 0x5692 (DG2)
[00:45:27] [PASSED] 0x56A5 (DG2)
[00:45:27] [PASSED] 0x56A6 (DG2)
[00:45:27] [PASSED] 0x56B0 (DG2)
[00:45:27] [PASSED] 0x56B1 (DG2)
[00:45:27] [PASSED] 0x56BA (DG2)
[00:45:27] [PASSED] 0x56BB (DG2)
[00:45:27] [PASSED] 0x56BC (DG2)
[00:45:27] [PASSED] 0x56BD (DG2)
[00:45:27] [PASSED] 0x5693 (DG2)
[00:45:27] [PASSED] 0x5694 (DG2)
[00:45:27] [PASSED] 0x5695 (DG2)
[00:45:27] [PASSED] 0x56A3 (DG2)
[00:45:27] [PASSED] 0x56A4 (DG2)
[00:45:27] [PASSED] 0x56B2 (DG2)
[00:45:27] [PASSED] 0x56B3 (DG2)
[00:45:27] [PASSED] 0x5696 (DG2)
[00:45:27] [PASSED] 0x5697 (DG2)
[00:45:27] [PASSED] 0xB69 (PVC)
[00:45:27] [PASSED] 0xB6E (PVC)
[00:45:27] [PASSED] 0xBD4 (PVC)
[00:45:27] [PASSED] 0xBD5 (PVC)
[00:45:27] [PASSED] 0xBD6 (PVC)
[00:45:27] [PASSED] 0xBD7 (PVC)
[00:45:27] [PASSED] 0xBD8 (PVC)
[00:45:27] [PASSED] 0xBD9 (PVC)
[00:45:27] [PASSED] 0xBDA (PVC)
[00:45:27] [PASSED] 0xBDB (PVC)
[00:45:27] [PASSED] 0xBE0 (PVC)
[00:45:27] [PASSED] 0xBE1 (PVC)
[00:45:27] [PASSED] 0xBE5 (PVC)
[00:45:27] [PASSED] 0x7D40 (METEORLAKE)
[00:45:27] [PASSED] 0x7D45 (METEORLAKE)
[00:45:27] [PASSED] 0x7D55 (METEORLAKE)
[00:45:27] [PASSED] 0x7D60 (METEORLAKE)
[00:45:27] [PASSED] 0x7DD5 (METEORLAKE)
[00:45:27] [PASSED] 0x6420 (LUNARLAKE)
[00:45:27] [PASSED] 0x64A0 (LUNARLAKE)
[00:45:27] [PASSED] 0x64B0 (LUNARLAKE)
[00:45:27] [PASSED] 0xE202 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE209 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE20B (BATTLEMAGE)
[00:45:27] [PASSED] 0xE20C (BATTLEMAGE)
[00:45:27] [PASSED] 0xE20D (BATTLEMAGE)
[00:45:27] [PASSED] 0xE210 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE211 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE212 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE216 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE220 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE221 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE222 (BATTLEMAGE)
[00:45:27] [PASSED] 0xE223 (BATTLEMAGE)
[00:45:27] [PASSED] 0xB080 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB081 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB082 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB083 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB084 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB085 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB086 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB087 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB08F (PANTHERLAKE)
[00:45:27] [PASSED] 0xB090 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB0A0 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB0A1 (PANTHERLAKE)
[00:45:27] [PASSED] 0xB0B0 (PANTHERLAKE)
[00:45:27] [PASSED] 0xFD80 (PANTHERLAKE)
[00:45:27] [PASSED] 0xFD81 (PANTHERLAKE)
[00:45:27] [PASSED] 0xD740 (NOVALAKE_S)
[00:45:27] [PASSED] 0xD741 (NOVALAKE_S)
[00:45:27] [PASSED] 0xD742 (NOVALAKE_S)
[00:45:27] [PASSED] 0xD743 (NOVALAKE_S)
[00:45:27] [PASSED] 0xD745 (NOVALAKE_S)
[00:45:27] [PASSED] 0xD74A (NOVALAKE_S)
[00:45:27] [PASSED] 0xD74B (NOVALAKE_S)
[00:45:27] [PASSED] 0x674C (CRESCENTISLAND)
[00:45:27] [PASSED] 0x674D (CRESCENTISLAND)
[00:45:27] [PASSED] 0x674E (CRESCENTISLAND)
[00:45:27] [PASSED] 0x674F (CRESCENTISLAND)
[00:45:27] [PASSED] 0x6750 (CRESCENTISLAND)
[00:45:27] [PASSED] 0x6751 (CRESCENTISLAND)
[00:45:27] [PASSED] 0x6752 (CRESCENTISLAND)
[00:45:27] [PASSED] 0x6753 (CRESCENTISLAND)
[00:45:27] [PASSED] 0x6754 (CRESCENTISLAND)
[00:45:27] [PASSED] 0x6755 (CRESCENTISLAND)
[00:45:27] [PASSED] 0x6756 (CRESCENTISLAND)
[00:45:27] [PASSED] 0xD74F (NOVALAKE_P)
[00:45:27] [PASSED] 0xD750 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD751 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD752 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD753 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD754 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD755 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD756 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD757 (NOVALAKE_P)
[00:45:27] [PASSED] 0xD75F (NOVALAKE_P)
[00:45:27] =============== [PASSED] check_platform_desc ===============
[00:45:27] ===================== [PASSED] xe_pci ======================
[00:45:27] ============= xe_rtp_tables_test (5 subtests) ==============
[00:45:27] ================== xe_rtp_table_gt_test  ===================
[00:45:27] [PASSED] gt_was/14011060649
[00:45:27] [PASSED] gt_was/14011059788
[00:45:27] [PASSED] gt_was/14015795083
[00:45:27] [PASSED] gt_was/16021867713
[00:45:27] [PASSED] gt_was/14019449301
[00:45:27] [PASSED] gt_was/16028005424
[00:45:27] [PASSED] gt_was/14026578760
[00:45:27] [PASSED] gt_was/1409420604
[00:45:27] [PASSED] gt_was/1408615072
[00:45:27] [PASSED] gt_was/22010523718
[00:45:27] [PASSED] gt_was/14011006942
[00:45:27] [PASSED] gt_was/14014830051
[00:45:27] [PASSED] gt_was/18018781329
[00:45:27] [PASSED] gt_was/1509235366
[00:45:27] [PASSED] gt_was/18018781329
[00:45:27] [PASSED] gt_was/16016694945
[00:45:27] [PASSED] gt_was/14018575942
[00:45:27] [PASSED] gt_was/22016670082
[00:45:27] [PASSED] gt_was/22016670082
[00:45:27] [PASSED] gt_was/14017421178
[00:45:27] [PASSED] gt_was/16025250150
[00:45:27] [PASSED] gt_was/14021871409
[00:45:27] [PASSED] gt_was/16021865536
[00:45:27] [PASSED] gt_was/14021486841
[00:45:27] [PASSED] gt_was/14025160223
[00:45:27] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[00:45:27] [PASSED] gt_was/14025635424
[00:45:27] [PASSED] gt_was/16028005424
[00:45:27] [PASSED] gt_was/15019958655
[00:45:27] ============== [PASSED] xe_rtp_table_gt_test ===============
[00:45:27] ================== xe_rtp_table_gt_test  ===================
[00:45:27] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[00:45:27] [PASSED] gt_tunings/Tuning: 32B Access Enable
[00:45:27] [PASSED] gt_tunings/Tuning: L3 cache
[00:45:27] [PASSED] gt_tunings/Tuning: L3 cache - media
[00:45:27] [PASSED] gt_tunings/Tuning: Compression Overfetch
[00:45:27] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[00:45:27] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[00:45:27] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[00:45:27] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[00:45:27] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[00:45:27] [PASSED] gt_tunings/Tuning: Stateless compression control
[00:45:27] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[00:45:27] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[00:45:27] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[00:45:27] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[00:45:27] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[00:45:27] ============== [PASSED] xe_rtp_table_gt_test ===============
[00:45:27] ================== xe_rtp_table_oob_test  ==================
[00:45:27] [PASSED] oob_was/1607983814
[00:45:27] [PASSED] oob_was/16010904313
[00:45:27] [PASSED] oob_was/18022495364
[00:45:27] [PASSED] oob_was/22012773006
[00:45:27] [PASSED] oob_was/14014475959
[00:45:27] [PASSED] oob_was/22011391025
[00:45:27] [PASSED] oob_was/22012727170
[00:45:27] [PASSED] oob_was/22012727685
[00:45:27] [PASSED] oob_was/22016596838
[00:45:27] [PASSED] oob_was/18020744125
[00:45:27] [PASSED] oob_was/1409600907
[00:45:27] [PASSED] oob_was/22014953428
[00:45:27] [PASSED] oob_was/16017236439
[00:45:27] [PASSED] oob_was/14019821291
[00:45:27] [PASSED] oob_was/14015076503
[00:45:27] [PASSED] oob_was/22016122933
[00:45:27] [PASSED] oob_was/14018913170
[00:45:27] [PASSED] oob_was/14018094691
[00:45:27] [PASSED] oob_was/18024947630
[00:45:27] [PASSED] oob_was/16022287689
[00:45:27] [PASSED] oob_was/13011645652
[00:45:27] [PASSED] oob_was/14022293748
[00:45:27] [PASSED] oob_was/22019794406
[00:45:27] [PASSED] oob_was/22019338487
[00:45:27] [PASSED] oob_was/16023588340
[00:45:27] [PASSED] oob_was/14019789679
[00:45:27] [PASSED] oob_was/14022866841
[00:45:27] [PASSED] oob_was/16021333562
[00:45:27] [PASSED] oob_was/14016712196
[00:45:27] [PASSED] oob_was/14015568240
[00:45:27] [PASSED] oob_was/18013179988
[00:45:27] [PASSED] oob_was/1508761755
[00:45:27] [PASSED] oob_was/16023105232
[00:45:27] [PASSED] oob_was/16026508708
[00:45:27] [PASSED] oob_was/14020001231
[00:45:27] [PASSED] oob_was/16023683509
[00:45:27] [PASSED] oob_was/14025515070
[00:45:27] [PASSED] oob_was/15015404425_disable
[00:45:27] [PASSED] oob_was/16026007364
[00:45:27] [PASSED] oob_was/14020316580
[00:45:27] [PASSED] oob_was/14025883347
[00:45:27] [PASSED] oob_was/16029380221
[00:45:27] [PASSED] oob_was/22022079272
[00:45:27] [PASSED] oob_was/16029897822
[00:45:27] [PASSED] oob_was/14026539277
[00:45:27] [PASSED] oob_was/14028564128
[00:45:27] [PASSED] oob_was/14027054324
[00:45:27] [PASSED] oob_was/14025941587
[00:45:27] [PASSED] oob_was/16030224309
[00:45:27] [PASSED] oob_was/14028709524
[00:45:27] [PASSED] oob_was/14028250015
[00:45:27] [PASSED] oob_was/16031259911
[00:45:27] [PASSED] oob_was/14028597154
[00:45:27] ============== [PASSED] xe_rtp_table_oob_test ==============
[00:45:27] ================ xe_rtp_table_dev_oob_test  ================
[00:45:27] [PASSED] device_oob_was/22010954014
[00:45:27] [PASSED] device_oob_was/15015404425
[00:45:27] [PASSED] device_oob_was/22019338487_display
[00:45:27] [PASSED] device_oob_was/14022085890
[00:45:27] [PASSED] device_oob_was/14026633728
[00:45:27] [PASSED] device_oob_was/14026746987
[00:45:27] [PASSED] device_oob_was/14026779378
[00:45:27] [PASSED] device_oob_was/14028586678
[00:45:27] [PASSED] device_oob_was/14028434957
[00:45:27] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[00:45:27] ========== xe_rtp_table_missing_upper_bound_test  ==========
[00:45:27] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[00:45:27] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[00:45:27] [PASSED] register_whitelist/1806527549
[00:45:27] [PASSED] register_whitelist/allow_read_ctx_timestamp
[00:45:27] [PASSED] register_whitelist/allow_read_queue_timestamp
[00:45:27] [PASSED] register_whitelist/16014440446
[00:45:27] [PASSED] register_whitelist/16017236439
[00:45:27] [PASSED] register_whitelist/16020183090
[00:45:27] [PASSED] register_whitelist/14024997852
[00:45:27] [PASSED] register_whitelist/14024997852
[00:45:27] [PASSED] register_whitelist/16032579288
[00:45:27] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[00:45:27] =============== [PASSED] xe_rtp_tables_test ================
[00:45:27] =================== xe_rtp (3 subtests) ====================
[00:45:27] =================== xe_rtp_rules_tests  ====================
[00:45:27] [PASSED] no
[00:45:27] [PASSED] yes
[00:45:27] [PASSED] no-and-no
[00:45:27] [PASSED] no-and-yes
[00:45:27] [PASSED] yes-and-no
[00:45:27] [PASSED] yes-and-yes
[00:45:27] [PASSED] no-or-no
[00:45:27] [PASSED] no-or-yes
[00:45:27] [PASSED] yes-or-no
[00:45:27] [PASSED] yes-or-yes
[00:45:27] [PASSED] no-yes-or-yes-no
[00:45:27] [PASSED] no-yes-or-yes-yes
[00:45:27] [PASSED] yes-yes-or-no-yes
[00:45:27] [PASSED] yes-yes-or-yes-yes
[00:45:27] [PASSED] no-no-or-yes-or-no
[00:45:27] [PASSED] or
[00:45:27] [PASSED] or-yes
[00:45:27] [PASSED] or-no
[00:45:27] [PASSED] yes-or
[00:45:27] [PASSED] no-or
[00:45:27] [PASSED] no-or-or-yes
[00:45:27] [PASSED] yes-or-or-no
[00:45:27] [PASSED] no-or-or-no
[00:45:27] [PASSED] missing-context-engine-class
[00:45:27] [PASSED] missing-context-engine-class-or-yes
[00:45:27] [PASSED] missing-context-engine-class-or-or-yes
[00:45:27] =============== [PASSED] xe_rtp_rules_tests ================
[00:45:27] =============== xe_rtp_process_to_sr_tests  ================
[00:45:27] [PASSED] coalesce-same-reg
[00:45:27] [PASSED] coalesce-same-reg-literal-and-func
[00:45:27] [PASSED] no-match-no-add
[00:45:27] [PASSED] two-regs-two-entries
[00:45:27] [PASSED] clr-one-set-other
[00:45:27] [PASSED] set-field
[00:45:27] [PASSED] conflict-duplicate
[00:45:27] [PASSED] conflict-not-disjoint
[00:45:27] [PASSED] conflict-not-disjoint-literal-and-func
[00:45:27] [PASSED] conflict-reg-type
[00:45:27] [PASSED] bad-mcr-reg-forced-to-regular
[00:45:27] [PASSED] bad-regular-reg-forced-to-mcr
[00:45:27] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[00:45:27] ================== xe_rtp_process_tests  ===================
[00:45:27] [PASSED] active1
[00:45:27] [PASSED] active2
[00:45:27] [PASSED] active-inactive
[00:45:27] [PASSED] inactive-active
[00:45:27] [PASSED] inactive-active-inactive
[00:45:27] [PASSED] inactive-inactive-inactive
[00:45:27] ============== [PASSED] xe_rtp_process_tests ===============
[00:45:27] ===================== [PASSED] xe_rtp ======================
[00:45:27] ==================== xe_wa (1 subtest) =====================
[00:45:27] ======================== xe_wa_gt  =========================
[00:45:27] [PASSED] TIGERLAKE B0
[00:45:27] [PASSED] DG1 A0
[00:45:27] [PASSED] DG1 B0
[00:45:27] [PASSED] ALDERLAKE_S A0
[00:45:27] [PASSED] ALDERLAKE_S B0
[00:45:27] [PASSED] ALDERLAKE_S C0
[00:45:27] [PASSED] ALDERLAKE_S D0
[00:45:27] [PASSED] ALDERLAKE_P A0
[00:45:27] [PASSED] ALDERLAKE_P B0
[00:45:27] [PASSED] ALDERLAKE_P C0
[00:45:27] [PASSED] ALDERLAKE_S RPLS D0
[00:45:27] [PASSED] ALDERLAKE_P RPLU E0
[00:45:27] [PASSED] DG2 G10 C0
[00:45:27] [PASSED] DG2 G11 B1
[00:45:27] [PASSED] DG2 G12 A1
[00:45:27] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[00:45:27] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[00:45:27] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[00:45:27] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[00:45:27] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[00:45:27] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[00:45:27] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[00:45:27] ==================== [PASSED] xe_wa_gt =====================
[00:45:27] ====================== [PASSED] xe_wa ======================
[00:45:27] ============================================================
[00:45:27] Testing complete. Ran 929 tests: passed: 900, skipped: 29
[00:45:27] Elapsed time: 42.566s total, 2.461s configuring, 39.288s building, 0.765s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[00:45:27] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[00:45:30] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[00:45:55] Starting KUnit Kernel (1/1)...
[00:45:55] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[00:45:55] ============ drm_test_pick_cmdline (2 subtests) ============
[00:45:55] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[00:45:55] =============== drm_test_pick_cmdline_named  ===============
[00:45:55] [PASSED] NTSC
[00:45:55] [PASSED] NTSC-J
[00:45:55] [PASSED] PAL
[00:45:55] [PASSED] PAL-M
[00:45:55] =========== [PASSED] drm_test_pick_cmdline_named ===========
[00:45:55] ============== [PASSED] drm_test_pick_cmdline ==============
[00:45:55] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[00:45:55] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[00:45:55] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[00:45:55] =========== drm_validate_clone_mode (2 subtests) ===========
[00:45:55] ============== drm_test_check_in_clone_mode  ===============
[00:45:55] [PASSED] in_clone_mode
[00:45:55] [PASSED] not_in_clone_mode
[00:45:55] ========== [PASSED] drm_test_check_in_clone_mode ===========
[00:45:55] =============== drm_test_check_valid_clones  ===============
[00:45:55] [PASSED] not_in_clone_mode
[00:45:55] [PASSED] valid_clone
[00:45:55] [PASSED] invalid_clone
[00:45:55] =========== [PASSED] drm_test_check_valid_clones ===========
[00:45:55] ============= [PASSED] drm_validate_clone_mode =============
[00:45:55] ============= drm_validate_modeset (1 subtest) =============
[00:45:55] [PASSED] drm_test_check_connector_changed_modeset
[00:45:55] ============== [PASSED] drm_validate_modeset ===============
[00:45:55] ====== drm_test_bridge_get_current_state (1 subtest) =======
[00:45:55] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[00:45:55] ======== [PASSED] drm_test_bridge_get_current_state ========
[00:45:55] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[00:45:55] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[00:45:55] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[00:45:55] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[00:45:55] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[00:45:55] ============== drm_bridge_alloc (2 subtests) ===============
[00:45:55] [PASSED] drm_test_drm_bridge_alloc_basic
[00:45:55] [PASSED] drm_test_drm_bridge_alloc_get_put
[00:45:55] ================ [PASSED] drm_bridge_alloc =================
[00:45:55] ============= drm_bridge_bus_fmt (5 subtests) ==============
[00:45:55] [PASSED] drm_test_bridge_rgb_yuv_rgb
[00:45:55] [PASSED] drm_test_bridge_must_convert_to_yuv444
[00:45:55] [PASSED] drm_test_bridge_hdmi_auto_rgb
[00:45:55] [PASSED] drm_test_bridge_auto_first
[00:45:55] [PASSED] drm_test_bridge_rgb_yuv_no_path
[00:45:55] =============== [PASSED] drm_bridge_bus_fmt ================
[00:45:55] ============== drm_bridge_chain (2 subtests) ===============
[00:45:55] [PASSED] drm_test_bridge_chain_callback_order
[00:45:55] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[00:45:55] ================ [PASSED] drm_bridge_chain =================
[00:45:55] ============= drm_cmdline_parser (40 subtests) =============
[00:45:55] [PASSED] drm_test_cmdline_force_d_only
[00:45:55] [PASSED] drm_test_cmdline_force_D_only_dvi
[00:45:55] [PASSED] drm_test_cmdline_force_D_only_hdmi
[00:45:55] [PASSED] drm_test_cmdline_force_D_only_not_digital
[00:45:55] [PASSED] drm_test_cmdline_force_e_only
[00:45:55] [PASSED] drm_test_cmdline_res
[00:45:55] [PASSED] drm_test_cmdline_res_vesa
[00:45:55] [PASSED] drm_test_cmdline_res_vesa_rblank
[00:45:55] [PASSED] drm_test_cmdline_res_rblank
[00:45:55] [PASSED] drm_test_cmdline_res_bpp
[00:45:55] [PASSED] drm_test_cmdline_res_refresh
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[00:45:55] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[00:45:55] [PASSED] drm_test_cmdline_res_margins_force_on
[00:45:55] [PASSED] drm_test_cmdline_res_vesa_margins
[00:45:55] [PASSED] drm_test_cmdline_name
[00:45:55] [PASSED] drm_test_cmdline_name_bpp
[00:45:55] [PASSED] drm_test_cmdline_name_option
[00:45:55] [PASSED] drm_test_cmdline_name_bpp_option
[00:45:55] [PASSED] drm_test_cmdline_rotate_0
[00:45:55] [PASSED] drm_test_cmdline_rotate_90
[00:45:55] [PASSED] drm_test_cmdline_rotate_180
[00:45:55] [PASSED] drm_test_cmdline_rotate_270
[00:45:55] [PASSED] drm_test_cmdline_hmirror
[00:45:55] [PASSED] drm_test_cmdline_vmirror
[00:45:55] [PASSED] drm_test_cmdline_margin_options
[00:45:55] [PASSED] drm_test_cmdline_multiple_options
[00:45:55] [PASSED] drm_test_cmdline_bpp_extra_and_option
[00:45:55] [PASSED] drm_test_cmdline_extra_and_option
[00:45:55] [PASSED] drm_test_cmdline_freestanding_options
[00:45:55] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[00:45:55] [PASSED] drm_test_cmdline_panel_orientation
[00:45:55] ================ drm_test_cmdline_invalid  =================
[00:45:55] [PASSED] margin_only
[00:45:55] [PASSED] interlace_only
[00:45:55] [PASSED] res_missing_x
[00:45:55] [PASSED] res_missing_y
[00:45:55] [PASSED] res_bad_y
[00:45:55] [PASSED] res_missing_y_bpp
[00:45:55] [PASSED] res_bad_bpp
[00:45:55] [PASSED] res_bad_refresh
[00:45:55] [PASSED] res_bpp_refresh_force_on_off
[00:45:55] [PASSED] res_invalid_mode
[00:45:55] [PASSED] res_bpp_wrong_place_mode
[00:45:55] [PASSED] name_bpp_refresh
[00:45:55] [PASSED] name_refresh
[00:45:55] [PASSED] name_refresh_wrong_mode
[00:45:55] [PASSED] name_refresh_invalid_mode
[00:45:55] [PASSED] rotate_multiple
[00:45:55] [PASSED] rotate_invalid_val
[00:45:55] [PASSED] rotate_truncated
[00:45:55] [PASSED] invalid_option
[00:45:55] [PASSED] invalid_tv_option
[00:45:55] [PASSED] truncated_tv_option
[00:45:55] ============ [PASSED] drm_test_cmdline_invalid =============
[00:45:55] =============== drm_test_cmdline_tv_options  ===============
[00:45:55] [PASSED] NTSC
[00:45:55] [PASSED] NTSC_443
[00:45:55] [PASSED] NTSC_J
[00:45:55] [PASSED] PAL
[00:45:55] [PASSED] PAL_M
[00:45:55] [PASSED] PAL_N
[00:45:55] [PASSED] SECAM
[00:45:55] [PASSED] MONO_525
[00:45:55] [PASSED] MONO_625
[00:45:55] =========== [PASSED] drm_test_cmdline_tv_options ===========
[00:45:55] =============== [PASSED] drm_cmdline_parser ================
[00:45:55] ========== drmm_connector_hdmi_init (31 subtests) ==========
[00:45:55] [PASSED] drm_test_connector_hdmi_init_valid
[00:45:55] [PASSED] drm_test_connector_hdmi_init_bpc_8
[00:45:55] [PASSED] drm_test_connector_hdmi_init_bpc_10
[00:45:55] [PASSED] drm_test_connector_hdmi_init_bpc_12
[00:45:55] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[00:45:55] [PASSED] drm_test_connector_hdmi_init_bpc_null
[00:45:55] [PASSED] drm_test_connector_hdmi_init_formats_empty
[00:45:55] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[00:45:55] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[00:45:55] [PASSED] supported_formats=0x9 yuv420_allowed=1
[00:45:55] [PASSED] supported_formats=0x9 yuv420_allowed=0
[00:45:55] [PASSED] supported_formats=0x5 yuv420_allowed=1
[00:45:55] [PASSED] supported_formats=0x5 yuv420_allowed=0
[00:45:55] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[00:45:55] [PASSED] drm_test_connector_hdmi_init_null_ddc
[00:45:55] [PASSED] drm_test_connector_hdmi_init_null_hdmi_funcs
[00:45:55] [PASSED] drm_test_connector_hdmi_init_null_product
[00:45:55] [PASSED] drm_test_connector_hdmi_init_null_vendor
[00:45:55] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[00:45:55] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[00:45:55] [PASSED] drm_test_connector_hdmi_init_product_valid
[00:45:55] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[00:45:55] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[00:45:55] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[00:45:55] ========= drm_test_connector_hdmi_init_type_valid  =========
[00:45:55] [PASSED] HDMI-A
[00:45:55] [PASSED] HDMI-B
[00:45:55] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[00:45:55] ======== drm_test_connector_hdmi_init_type_invalid  ========
[00:45:55] [PASSED] Unknown
[00:45:55] [PASSED] VGA
[00:45:55] [PASSED] DVI-I
[00:45:55] [PASSED] DVI-D
[00:45:55] [PASSED] DVI-A
[00:45:55] [PASSED] Composite
[00:45:55] [PASSED] SVIDEO
[00:45:55] [PASSED] LVDS
[00:45:55] [PASSED] Component
[00:45:55] [PASSED] DIN
[00:45:55] [PASSED] DP
[00:45:55] [PASSED] TV
[00:45:55] [PASSED] eDP
[00:45:55] [PASSED] Virtual
[00:45:55] [PASSED] DSI
[00:45:55] [PASSED] DPI
[00:45:55] [PASSED] Writeback
[00:45:55] [PASSED] SPI
[00:45:55] [PASSED] USB
[00:45:55] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[00:45:55] === drm_test_connector_hdmi_init_max_tmds_rate_inferred  ===
[00:45:55] [PASSED] unknown
[00:45:55] [PASSED] 1.0
[00:45:55] [PASSED] 1.1
[00:45:55] [PASSED] 1.2
[00:45:55] [PASSED] 1.3
[00:45:55] [PASSED] 1.4
[00:45:55] [PASSED] 2.0
[00:45:55] [PASSED] 2.1
[00:45:55] [PASSED] 2.2
[00:45:55] === [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_inferred ===
[00:45:55] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override
[00:45:55] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override_hdmi20
[00:45:55] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_at_limit
[00:45:55] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_off_limit
[00:45:55] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_no_version
[00:45:55] [PASSED] drm_test_connector_hdmi_init_scrambler_valid
[00:45:55] [PASSED] drm_test_connector_hdmi_init_scrambler_unsupported
[00:45:55] [PASSED] drm_test_connector_hdmi_init_scrambler_cb_ignored
[00:45:55] ==== drm_test_connector_hdmi_init_scrambler_missing_cb  ====
[00:45:55] [PASSED] scrambler_enable
[00:45:55] [PASSED] scrambler_disable
[00:45:55] [PASSED] scrambler_*
[00:45:55] === [PASSED] drm_test_connector_hdmi_init_scrambler_missing_cb ===
[00:45:55] ============ [PASSED] drmm_connector_hdmi_init =============
[00:45:55] ============= drmm_connector_init (3 subtests) =============
[00:45:55] [PASSED] drm_test_drmm_connector_init
[00:45:55] [PASSED] drm_test_drmm_connector_init_null_ddc
[00:45:55] ========= drm_test_drmm_connector_init_type_valid  =========
[00:45:55] [PASSED] Unknown
[00:45:55] [PASSED] VGA
[00:45:55] [PASSED] DVI-I
[00:45:55] [PASSED] DVI-D
[00:45:55] [PASSED] DVI-A
[00:45:55] [PASSED] Composite
[00:45:55] [PASSED] SVIDEO
[00:45:55] [PASSED] LVDS
[00:45:55] [PASSED] Component
[00:45:55] [PASSED] DIN
[00:45:55] [PASSED] DP
[00:45:55] [PASSED] HDMI-A
[00:45:55] [PASSED] HDMI-B
[00:45:55] [PASSED] TV
[00:45:55] [PASSED] eDP
[00:45:55] [PASSED] Virtual
[00:45:55] [PASSED] DSI
[00:45:55] [PASSED] DPI
[00:45:55] [PASSED] Writeback
[00:45:55] [PASSED] SPI
[00:45:55] [PASSED] USB
[00:45:55] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[00:45:55] =============== [PASSED] drmm_connector_init ===============
[00:45:55] ========= drm_connector_dynamic_init (6 subtests) ==========
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_init
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_init_properties
[00:45:55] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[00:45:55] [PASSED] Unknown
[00:45:55] [PASSED] VGA
[00:45:55] [PASSED] DVI-I
[00:45:55] [PASSED] DVI-D
[00:45:55] [PASSED] DVI-A
[00:45:55] [PASSED] Composite
[00:45:55] [PASSED] SVIDEO
[00:45:55] [PASSED] LVDS
[00:45:55] [PASSED] Component
[00:45:55] [PASSED] DIN
[00:45:55] [PASSED] DP
[00:45:55] [PASSED] HDMI-A
[00:45:55] [PASSED] HDMI-B
[00:45:55] [PASSED] TV
[00:45:55] [PASSED] eDP
[00:45:55] [PASSED] Virtual
[00:45:55] [PASSED] DSI
[00:45:55] [PASSED] DPI
[00:45:55] [PASSED] Writeback
[00:45:55] [PASSED] SPI
[00:45:55] [PASSED] USB
[00:45:55] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[00:45:55] ======== drm_test_drm_connector_dynamic_init_name  =========
[00:45:55] [PASSED] Unknown
[00:45:55] [PASSED] VGA
[00:45:55] [PASSED] DVI-I
[00:45:55] [PASSED] DVI-D
[00:45:55] [PASSED] DVI-A
[00:45:55] [PASSED] Composite
[00:45:55] [PASSED] SVIDEO
[00:45:55] [PASSED] LVDS
[00:45:55] [PASSED] Component
[00:45:55] [PASSED] DIN
[00:45:55] [PASSED] DP
[00:45:55] [PASSED] HDMI-A
[00:45:55] [PASSED] HDMI-B
[00:45:55] [PASSED] TV
[00:45:55] [PASSED] eDP
[00:45:55] [PASSED] Virtual
[00:45:55] [PASSED] DSI
[00:45:55] [PASSED] DPI
[00:45:55] [PASSED] Writeback
[00:45:55] [PASSED] SPI
[00:45:55] [PASSED] USB
[00:45:55] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[00:45:55] =========== [PASSED] drm_connector_dynamic_init ============
[00:45:55] ==== drm_connector_dynamic_register_early (4 subtests) =====
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[00:45:55] ====== [PASSED] drm_connector_dynamic_register_early =======
[00:45:55] ======= drm_connector_dynamic_register (7 subtests) ========
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[00:45:55] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[00:45:55] ========= [PASSED] drm_connector_dynamic_register ==========
[00:45:55] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[00:45:55] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[00:45:55] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[00:45:55] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[00:45:55] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[00:45:55] ========== drm_test_get_tv_mode_from_name_valid  ===========
[00:45:55] [PASSED] NTSC
[00:45:55] [PASSED] NTSC-443
[00:45:55] [PASSED] NTSC-J
[00:45:55] [PASSED] PAL
[00:45:55] [PASSED] PAL-M
[00:45:55] [PASSED] PAL-N
[00:45:55] [PASSED] SECAM
[00:45:55] [PASSED] Mono
[00:45:55] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[00:45:55] [PASSED] drm_test_get_tv_mode_from_name_truncated
[00:45:55] ============ [PASSED] drm_get_tv_mode_from_name ============
[00:45:55] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[00:45:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[00:45:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[00:45:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[00:45:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[00:45:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[00:45:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[00:45:55] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[00:45:55] [PASSED] VIC 96
[00:45:55] [PASSED] VIC 97
[00:45:55] [PASSED] VIC 101
[00:45:55] [PASSED] VIC 102
[00:45:55] [PASSED] VIC 106
[00:45:55] [PASSED] VIC 107
[00:45:55] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[00:45:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[00:45:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[00:45:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[00:45:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[00:45:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[00:45:55] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[00:45:55] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[00:45:55] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[00:45:55] [PASSED] Automatic
[00:45:55] [PASSED] Full
[00:45:55] [PASSED] Limited 16:235
[00:45:55] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[00:45:55] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[00:45:55] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[00:45:55] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[00:45:55] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[00:45:55] [PASSED] RGB
[00:45:55] [PASSED] YUV 4:2:0
[00:45:55] [PASSED] YUV 4:2:2
[00:45:55] [PASSED] YUV 4:4:4
[00:45:55] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[00:45:55] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[00:45:55] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[00:45:55] ============= drm_damage_helper (21 subtests) ==============
[00:45:55] [PASSED] drm_test_damage_iter_no_damage
[00:45:55] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[00:45:55] [PASSED] drm_test_damage_iter_no_damage_src_moved
[00:45:55] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[00:45:55] [PASSED] drm_test_damage_iter_no_damage_not_visible
[00:45:55] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[00:45:55] [PASSED] drm_test_damage_iter_no_damage_no_fb
[00:45:55] [PASSED] drm_test_damage_iter_simple_damage
[00:45:55] [PASSED] drm_test_damage_iter_single_damage
[00:45:55] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[00:45:55] [PASSED] drm_test_damage_iter_single_damage_outside_src
[00:45:55] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[00:45:55] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[00:45:55] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[00:45:55] [PASSED] drm_test_damage_iter_single_damage_src_moved
[00:45:55] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[00:45:55] [PASSED] drm_test_damage_iter_damage
[00:45:55] [PASSED] drm_test_damage_iter_damage_one_intersect
[00:45:55] [PASSED] drm_test_damage_iter_damage_one_outside
[00:45:55] [PASSED] drm_test_damage_iter_damage_src_moved
[00:45:55] [PASSED] drm_test_damage_iter_damage_not_visible
[00:45:55] ================ [PASSED] drm_damage_helper ================
[00:45:55] ============== drm_dp_mst_helper (3 subtests) ==============
[00:45:55] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[00:45:55] [PASSED] Clock 154000 BPP 30 DSC disabled
[00:45:55] [PASSED] Clock 234000 BPP 30 DSC disabled
[00:45:55] [PASSED] Clock 297000 BPP 24 DSC disabled
[00:45:55] [PASSED] Clock 332880 BPP 24 DSC enabled
[00:45:55] [PASSED] Clock 324540 BPP 24 DSC enabled
[00:45:55] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[00:45:55] ============== drm_test_dp_mst_calc_pbn_div  ===============
[00:45:55] [PASSED] Link rate 2000000 lane count 4
[00:45:55] [PASSED] Link rate 2000000 lane count 2
[00:45:55] [PASSED] Link rate 2000000 lane count 1
[00:45:55] [PASSED] Link rate 1350000 lane count 4
[00:45:55] [PASSED] Link rate 1350000 lane count 2
[00:45:55] [PASSED] Link rate 1350000 lane count 1
[00:45:55] [PASSED] Link rate 1000000 lane count 4
[00:45:55] [PASSED] Link rate 1000000 lane count 2
[00:45:55] [PASSED] Link rate 1000000 lane count 1
[00:45:55] [PASSED] Link rate 810000 lane count 4
[00:45:55] [PASSED] Link rate 810000 lane count 2
[00:45:55] [PASSED] Link rate 810000 lane count 1
[00:45:55] [PASSED] Link rate 540000 lane count 4
[00:45:55] [PASSED] Link rate 540000 lane count 2
[00:45:55] [PASSED] Link rate 540000 lane count 1
[00:45:55] [PASSED] Link rate 270000 lane count 4
[00:45:55] [PASSED] Link rate 270000 lane count 2
[00:45:55] [PASSED] Link rate 270000 lane count 1
[00:45:55] [PASSED] Link rate 162000 lane count 4
[00:45:55] [PASSED] Link rate 162000 lane count 2
[00:45:55] [PASSED] Link rate 162000 lane count 1
[00:45:55] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[00:45:55] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[00:45:55] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[00:45:55] [PASSED] DP_POWER_UP_PHY with port number
[00:45:55] [PASSED] DP_POWER_DOWN_PHY with port number
[00:45:55] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[00:45:55] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[00:45:55] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[00:45:55] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[00:45:55] [PASSED] DP_QUERY_PAYLOAD with port number
[00:45:55] [PASSED] DP_QUERY_PAYLOAD with VCPI
[00:45:55] [PASSED] DP_REMOTE_DPCD_READ with port number
[00:45:55] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[00:45:55] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[00:45:55] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[00:45:55] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[00:45:55] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[00:45:55] [PASSED] DP_REMOTE_I2C_READ with port number
[00:45:55] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[00:45:55] [PASSED] DP_REMOTE_I2C_READ with transactions array
[00:45:55] [PASSED] DP_REMOTE_I2C_WRITE with port number
[00:45:55] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[00:45:55] [PASSED] DP_REMOTE_I2C_WRITE with data array
[00:45:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[00:45:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[00:45:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[00:45:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[00:45:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[00:45:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[00:45:55] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[00:45:55] ================ [PASSED] drm_dp_mst_helper ================
[00:45:55] ================== drm_exec (7 subtests) ===================
[00:45:55] [PASSED] sanitycheck
[00:45:55] [PASSED] test_lock
[00:45:55] [PASSED] test_lock_unlock
[00:45:55] [PASSED] test_duplicates
[00:45:55] [PASSED] test_prepare
[00:45:55] [PASSED] test_prepare_array
[00:45:55] [PASSED] test_multiple_loops
[00:45:55] ==================== [PASSED] drm_exec =====================
[00:45:55] =========== drm_format_helper_test (17 subtests) ===========
[00:45:55] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[00:45:55] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[00:45:55] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[00:45:55] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[00:45:55] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[00:45:55] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[00:45:55] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[00:45:55] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[00:45:55] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[00:45:55] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[00:45:55] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[00:45:55] ============== drm_test_fb_xrgb8888_to_mono  ===============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[00:45:55] ==================== drm_test_fb_swab  =====================
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ================ [PASSED] drm_test_fb_swab =================
[00:45:55] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[00:45:55] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[00:45:55] [PASSED] single_pixel_source_buffer
[00:45:55] [PASSED] single_pixel_clip_rectangle
[00:45:55] [PASSED] well_known_colors
[00:45:55] [PASSED] destination_pitch
[00:45:55] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[00:45:55] ================= drm_test_fb_clip_offset  =================
[00:45:55] [PASSED] pass through
[00:45:55] [PASSED] horizontal offset
[00:45:55] [PASSED] vertical offset
[00:45:55] [PASSED] horizontal and vertical offset
[00:45:55] [PASSED] horizontal offset (custom pitch)
[00:45:55] [PASSED] vertical offset (custom pitch)
[00:45:55] [PASSED] horizontal and vertical offset (custom pitch)
[00:45:55] ============= [PASSED] drm_test_fb_clip_offset =============
[00:45:55] =================== drm_test_fb_memcpy  ====================
[00:45:55] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[00:45:55] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[00:45:55] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[00:45:55] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[00:45:55] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[00:45:55] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[00:45:55] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[00:45:55] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[00:45:55] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[00:45:55] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[00:45:55] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[00:45:55] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[00:45:55] =============== [PASSED] drm_test_fb_memcpy ================
[00:45:55] ============= [PASSED] drm_format_helper_test ==============
[00:45:55] ================= drm_format (18 subtests) =================
[00:45:55] [PASSED] drm_test_format_block_width_invalid
[00:45:55] [PASSED] drm_test_format_block_width_one_plane
[00:45:55] [PASSED] drm_test_format_block_width_two_plane
[00:45:55] [PASSED] drm_test_format_block_width_three_plane
[00:45:55] [PASSED] drm_test_format_block_width_tiled
[00:45:55] [PASSED] drm_test_format_block_height_invalid
[00:45:55] [PASSED] drm_test_format_block_height_one_plane
[00:45:55] [PASSED] drm_test_format_block_height_two_plane
[00:45:55] [PASSED] drm_test_format_block_height_three_plane
[00:45:55] [PASSED] drm_test_format_block_height_tiled
[00:45:55] [PASSED] drm_test_format_min_pitch_invalid
[00:45:55] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[00:45:55] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[00:45:55] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[00:45:55] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[00:45:55] [PASSED] drm_test_format_min_pitch_two_plane
[00:45:55] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[00:45:55] [PASSED] drm_test_format_min_pitch_tiled
[00:45:55] =================== [PASSED] drm_format ====================
[00:45:55] ============== drm_framebuffer (10 subtests) ===============
[00:45:55] ========== drm_test_framebuffer_check_src_coords  ==========
[00:45:55] [PASSED] Success: source fits into fb
[00:45:55] [PASSED] Fail: overflowing fb with x-axis coordinate
[00:45:55] [PASSED] Fail: overflowing fb with y-axis coordinate
[00:45:55] [PASSED] Fail: overflowing fb with source width
[00:45:55] [PASSED] Fail: overflowing fb with source height
[00:45:55] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[00:45:55] [PASSED] drm_test_framebuffer_cleanup
[00:45:55] =============== drm_test_framebuffer_create  ===============
[00:45:55] [PASSED] ABGR8888 normal sizes
[00:45:55] [PASSED] ABGR8888 max sizes
[00:45:55] [PASSED] ABGR8888 pitch greater than min required
[00:45:55] [PASSED] ABGR8888 pitch less than min required
[00:45:55] [PASSED] ABGR8888 Invalid width
[00:45:55] [PASSED] ABGR8888 Invalid buffer handle
[00:45:55] [PASSED] No pixel format
[00:45:55] [PASSED] ABGR8888 Width 0
[00:45:55] [PASSED] ABGR8888 Height 0
[00:45:55] [PASSED] ABGR8888 Out of bound height * pitch combination
[00:45:55] [PASSED] ABGR8888 Large buffer offset
[00:45:55] [PASSED] ABGR8888 Buffer offset for inexistent plane
[00:45:55] [PASSED] ABGR8888 Invalid flag
[00:45:55] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[00:45:55] [PASSED] ABGR8888 Valid buffer modifier
[00:45:55] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[00:45:55] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[00:45:55] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[00:45:55] [PASSED] NV12 Normal sizes
[00:45:55] [PASSED] NV12 Max sizes
[00:45:55] [PASSED] NV12 Invalid pitch
[00:45:55] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[00:45:55] [PASSED] NV12 different  modifier per-plane
[00:45:55] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[00:45:55] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[00:45:55] [PASSED] NV12 Modifier for inexistent plane
[00:45:55] [PASSED] NV12 Handle for inexistent plane
[00:45:55] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[00:45:55] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[00:45:55] [PASSED] YVU420 Normal sizes
[00:45:55] [PASSED] YVU420 Max sizes
[00:45:55] [PASSED] YVU420 Invalid pitch
[00:45:55] [PASSED] YVU420 Different pitches
[00:45:55] [PASSED] YVU420 Different buffer offsets/pitches
[00:45:55] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[00:45:55] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[00:45:55] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[00:45:55] [PASSED] YVU420 Valid modifier
[00:45:55] [PASSED] YVU420 Different modifiers per plane
[00:45:55] [PASSED] YVU420 Modifier for inexistent plane
[00:45:55] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[00:45:55] [PASSED] X0L2 Normal sizes
[00:45:55] [PASSED] X0L2 Max sizes
[00:45:55] [PASSED] X0L2 Invalid pitch
[00:45:55] [PASSED] X0L2 Pitch greater than minimum required
[00:45:55] [PASSED] X0L2 Handle for inexistent plane
[00:45:55] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[00:45:55] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[00:45:55] [PASSED] X0L2 Valid modifier
[00:45:55] [PASSED] X0L2 Modifier for inexistent plane
[00:45:55] =========== [PASSED] drm_test_framebuffer_create ===========
[00:45:55] [PASSED] drm_test_framebuffer_free
[00:45:55] [PASSED] drm_test_framebuffer_init
[00:45:55] [PASSED] drm_test_framebuffer_init_bad_format
[00:45:55] [PASSED] drm_test_framebuffer_init_dev_mismatch
[00:45:55] [PASSED] drm_test_framebuffer_lookup
[00:45:55] [PASSED] drm_test_framebuffer_lookup_inexistent
[00:45:55] [PASSED] drm_test_framebuffer_modifiers_not_supported
[00:45:55] ================= [PASSED] drm_framebuffer =================
[00:45:55] ================ drm_gem_shmem (8 subtests) ================
[00:45:55] [PASSED] drm_gem_shmem_test_obj_create
[00:45:55] [PASSED] drm_gem_shmem_test_obj_create_private
[00:45:55] [PASSED] drm_gem_shmem_test_pin_pages
[00:45:55] [PASSED] drm_gem_shmem_test_vmap
[00:45:55] [PASSED] drm_gem_shmem_test_get_sg_table
[00:45:55] [PASSED] drm_gem_shmem_test_get_pages_sgt
[00:45:55] [PASSED] drm_gem_shmem_test_madvise
[00:45:55] [PASSED] drm_gem_shmem_test_purge
[00:45:55] ================== [PASSED] drm_gem_shmem ==================
[00:45:55] === drm_atomic_helper_connector_hdmi_check (34 subtests) ===
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[00:45:55] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[00:45:55] [PASSED] Automatic
[00:45:55] [PASSED] Full
[00:45:55] [PASSED] Limited 16:235
[00:45:55] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[00:45:55] [PASSED] drm_test_check_disable_connector
[00:45:55] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[00:45:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[00:45:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[00:45:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[00:45:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[00:45:55] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[00:45:55] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[00:45:55] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[00:45:55] [PASSED] drm_test_check_output_bpc_dvi
[00:45:55] [PASSED] drm_test_check_output_bpc_format_vic_1
[00:45:55] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[00:45:55] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[00:45:55] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[00:45:55] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[00:45:55] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[00:45:55] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[00:45:55] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[00:45:55] [PASSED] drm_test_check_scrambler_needed_low_rate
[00:45:55] [PASSED] drm_test_check_scrambler_needed_high_rate
[00:45:55] [PASSED] drm_test_check_scrambler_needed_yuv420
[00:45:55] [PASSED] drm_test_check_scrambler_needed_deep_color
[00:45:55] [PASSED] drm_test_check_scrambler_needed_cleared
[00:45:55] ============ drm_test_check_hdmi_color_format  =============
[00:45:55] [PASSED] AUTO -> RGB
[00:45:55] [PASSED] YCBCR422 -> YUV422
[00:45:55] [PASSED] YCBCR420 -> YUV420
[00:45:55] [PASSED] YCBCR444 -> YUV444
[00:45:55] [PASSED] RGB -> RGB
[00:45:55] ======== [PASSED] drm_test_check_hdmi_color_format =========
[00:45:55] ======== drm_test_check_hdmi_color_format_420_only  ========
[00:45:55] [PASSED] RGB should fail
[00:45:55] [PASSED] YUV444 should fail
[00:45:55] [PASSED] YUV422 should fail
[00:45:55] [PASSED] YUV420 should work
[00:45:55] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[00:45:55] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[00:45:55] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[00:45:55] [PASSED] drm_test_check_broadcast_rgb_value
[00:45:55] [PASSED] drm_test_check_bpc_8_value
[00:45:55] [PASSED] drm_test_check_bpc_10_value
[00:45:55] [PASSED] drm_test_check_bpc_12_value
[00:45:55] [PASSED] drm_test_check_format_value
[00:45:55] [PASSED] drm_test_check_tmds_char_value
[00:45:55] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[00:45:55]  drm_atomic_helper_connector_hdmi_mode_valid (10 subtests) =
[00:45:55] [PASSED] drm_test_check_mode_valid
[00:45:55] [PASSED] drm_test_check_mode_valid_reject
[00:45:55] [PASSED] drm_test_check_mode_valid_reject_rate
[00:45:55] [PASSED] drm_test_check_mode_valid_reject_max_clock
[00:45:55] [PASSED] drm_test_check_mode_valid_reject_inferred_max_tmds_char_rate
[00:45:55] [PASSED] drm_test_check_mode_valid_connector_max_tmds_char_rate_precedes_driver_hook
[00:45:55] [PASSED] drm_test_check_mode_valid_driver_hook_limits_connector_max_tmds_char_rate
[00:45:55] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[00:45:55] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[00:45:55] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[00:45:55] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[00:45:55] = drm_atomic_helper_connector_hdmi_infoframes (6 subtests) =
[00:45:55] [PASSED] drm_test_check_infoframes
[00:45:55] ============== drm_test_check_spd_infoframe  ===============
[00:45:55] [PASSED] shorter-than-field
[00:45:55] [PASSED] whole-field
[00:45:55] ========== [PASSED] drm_test_check_spd_infoframe ===========
[00:45:55] [PASSED] drm_test_check_reject_avi_infoframe
[00:45:55] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[00:45:55] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[00:45:55] [PASSED] drm_test_check_reject_audio_infoframe
[00:45:55] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[00:45:55] ================= drm_managed (2 subtests) =================
[00:45:55] [PASSED] drm_test_managed_release_action
[00:45:55] [PASSED] drm_test_managed_run_action
[00:45:55] =================== [PASSED] drm_managed ===================
[00:45:55] =================== drm_mm (6 subtests) ====================
[00:45:55] [PASSED] drm_test_mm_init
[00:45:55] [PASSED] drm_test_mm_debug
[00:45:55] [PASSED] drm_test_mm_align32
[00:45:55] [PASSED] drm_test_mm_align64
[00:45:55] [PASSED] drm_test_mm_lowest
[00:45:55] [PASSED] drm_test_mm_highest
[00:45:55] ===================== [PASSED] drm_mm ======================
[00:45:55] ============= drm_modes_analog_tv (5 subtests) =============
[00:45:55] [PASSED] drm_test_modes_analog_tv_mono_576i
[00:45:55] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[00:45:55] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[00:45:55] [PASSED] drm_test_modes_analog_tv_pal_576i
[00:45:55] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[00:45:55] =============== [PASSED] drm_modes_analog_tv ===============
[00:45:55] ============== drm_panic_helper (3 subtests) ===============
[00:45:55] ============= drm_test_panic_screen_user_map  ==============
[00:45:55] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[00:45:55] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[00:45:55] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[00:45:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[00:45:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[00:45:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[00:45:56] ========= [PASSED] drm_test_panic_screen_user_map ==========
[00:45:56] ============= drm_test_panic_screen_user_page  =============
[00:45:56] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[00:45:56] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[00:45:56] ========= [PASSED] drm_test_panic_screen_user_page =========
[00:45:56] ========== drm_test_panic_screen_user_set_pixel  ===========
[00:45:56] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[00:45:56] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[00:45:56] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[00:45:56] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[00:45:56] ================ [PASSED] drm_panic_helper =================
[00:45:56] ============== drm_plane_helper (2 subtests) ===============
[00:45:56] =============== drm_test_check_plane_state  ================
[00:45:56] [PASSED] clipping_simple
[00:45:56] [PASSED] clipping_rotate_reflect
[00:45:56] [PASSED] positioning_simple
[00:45:56] [PASSED] upscaling
[00:45:56] [PASSED] downscaling
[00:45:56] [PASSED] rounding1
[00:45:56] [PASSED] rounding2
[00:45:56] [PASSED] rounding3
[00:45:56] [PASSED] rounding4
[00:45:56] =========== [PASSED] drm_test_check_plane_state ============
[00:45:56] =========== drm_test_check_invalid_plane_state  ============
[00:45:56] [PASSED] positioning_invalid
[00:45:56] [PASSED] upscaling_invalid
[00:45:56] [PASSED] downscaling_invalid
[00:45:56] ======= [PASSED] drm_test_check_invalid_plane_state ========
[00:45:56] ================ [PASSED] drm_plane_helper =================
[00:45:56] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[00:45:56] ====== drm_test_connector_helper_tv_get_modes_check  =======
[00:45:56] [PASSED] None
[00:45:56] [PASSED] PAL
[00:45:56] [PASSED] NTSC
[00:45:56] [PASSED] Both, NTSC Default
[00:45:56] [PASSED] Both, PAL Default
[00:45:56] [PASSED] Both, NTSC Default, with PAL on command-line
[00:45:56] [PASSED] Both, PAL Default, with NTSC on command-line
[00:45:56] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[00:45:56] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[00:45:56] ================== drm_rect (10 subtests) ==================
[00:45:56] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[00:45:56] [PASSED] drm_test_rect_clip_scaled_not_clipped
[00:45:56] [PASSED] drm_test_rect_clip_scaled_clipped
[00:45:56] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[00:45:56] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[00:45:56] ================= drm_test_rect_intersect  =================
[00:45:56] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[00:45:56] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[00:45:56] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[00:45:56] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[00:45:56] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[00:45:56] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[00:45:56] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[00:45:56] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[00:45:56] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[00:45:56] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[00:45:56] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[00:45:56] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[00:45:56] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[00:45:56] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[00:45:56] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[00:45:56] ============= [PASSED] drm_test_rect_intersect =============
[00:45:56] ================ drm_test_rect_calc_hscale  ================
[00:45:56] [PASSED] normal use
[00:45:56] [PASSED] out of max range
[00:45:56] [PASSED] out of min range
[00:45:56] [PASSED] zero dst
[00:45:56] [PASSED] negative src
[00:45:56] [PASSED] negative dst
[00:45:56] ============ [PASSED] drm_test_rect_calc_hscale ============
[00:45:56] ================ drm_test_rect_calc_vscale  ================
[00:45:56] [PASSED] normal use
[00:45:56] [PASSED] out of max range
[00:45:56] [PASSED] out of min range
[00:45:56] [PASSED] zero dst
[00:45:56] [PASSED] negative src
[00:45:56] [PASSED] negative dst
[00:45:56] ============ [PASSED] drm_test_rect_calc_vscale ============
[00:45:56] ================== drm_test_rect_rotate  ===================
[00:45:56] [PASSED] reflect-x
[00:45:56] [PASSED] reflect-y
[00:45:56] [PASSED] rotate-0
[00:45:56] [PASSED] rotate-90
[00:45:56] [PASSED] rotate-180
[00:45:56] [PASSED] rotate-270
[00:45:56] ============== [PASSED] drm_test_rect_rotate ===============
[00:45:56] ================ drm_test_rect_rotate_inv  =================
[00:45:56] [PASSED] reflect-x
[00:45:56] [PASSED] reflect-y
[00:45:56] [PASSED] rotate-0
[00:45:56] [PASSED] rotate-90
[00:45:56] [PASSED] rotate-180
[00:45:56] [PASSED] rotate-270
[00:45:56] ============ [PASSED] drm_test_rect_rotate_inv =============
[00:45:56] ==================== [PASSED] drm_rect =====================
[00:45:56] ============ drm_sysfb_modeset_test (1 subtest) ============
[00:45:56] ============ drm_test_sysfb_build_fourcc_list  =============
[00:45:56] [PASSED] no native formats
[00:45:56] [PASSED] XRGB8888 as native format
[00:45:56] [PASSED] remove duplicates
[00:45:56] [PASSED] convert alpha formats
[00:45:56] [PASSED] random formats
[00:45:56] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[00:45:56] ============= [PASSED] drm_sysfb_modeset_test ==============
[00:45:56] ================== drm_fixp (2 subtests) ===================
[00:45:56] [PASSED] drm_test_int2fixp
[00:45:56] [PASSED] drm_test_sm2fixp
[00:45:56] ==================== [PASSED] drm_fixp =====================
[00:45:56] ============================================================
[00:45:56] Testing complete. Ran 701 tests: passed: 701
[00:45:56] Elapsed time: 28.456s total, 2.599s configuring, 25.541s building, 0.312s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[00:45:56] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[00:45:58] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[00:46:09] Starting KUnit Kernel (1/1)...
[00:46:09] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[00:46:09] ================= ttm_device (5 subtests) ==================
[00:46:09] [PASSED] ttm_device_init_basic
[00:46:09] [PASSED] ttm_device_init_multiple
[00:46:09] [PASSED] ttm_device_fini_basic
[00:46:09] [PASSED] ttm_device_init_no_vma_man
[00:46:09] ================== ttm_device_init_pools  ==================
[00:46:09] [PASSED] No DMA allocations, no DMA32 required
[00:46:09] [PASSED] DMA allocations, DMA32 required
[00:46:09] [PASSED] No DMA allocations, DMA32 required
[00:46:09] [PASSED] DMA allocations, no DMA32 required
[00:46:09] ============== [PASSED] ttm_device_init_pools ==============
[00:46:09] =================== [PASSED] ttm_device ====================
[00:46:09] ================== ttm_pool (8 subtests) ===================
[00:46:09] ================== ttm_pool_alloc_basic  ===================
[00:46:09] [PASSED] One page
[00:46:09] [PASSED] More than one page
[00:46:09] [PASSED] Above the allocation limit
[00:46:09] [PASSED] One page, with coherent DMA mappings enabled
[00:46:09] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[00:46:09] ============== [PASSED] ttm_pool_alloc_basic ===============
[00:46:09] ============== ttm_pool_alloc_basic_dma_addr  ==============
[00:46:09] [PASSED] One page
[00:46:09] [PASSED] More than one page
[00:46:09] [PASSED] Above the allocation limit
[00:46:09] [PASSED] One page, with coherent DMA mappings enabled
[00:46:09] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[00:46:09] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[00:46:09] [PASSED] ttm_pool_alloc_order_caching_match
[00:46:09] [PASSED] ttm_pool_alloc_caching_mismatch
[00:46:09] [PASSED] ttm_pool_alloc_order_mismatch
[00:46:09] [PASSED] ttm_pool_free_dma_alloc
[00:46:09] [PASSED] ttm_pool_free_no_dma_alloc
[00:46:09] [PASSED] ttm_pool_fini_basic
[00:46:09] ==================== [PASSED] ttm_pool =====================
[00:46:09] ================ ttm_resource (8 subtests) =================
[00:46:09] ================= ttm_resource_init_basic  =================
[00:46:09] [PASSED] Init resource in TTM_PL_SYSTEM
[00:46:09] [PASSED] Init resource in TTM_PL_VRAM
[00:46:09] [PASSED] Init resource in a private placement
[00:46:09] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[00:46:09] ============= [PASSED] ttm_resource_init_basic =============
[00:46:09] [PASSED] ttm_resource_init_pinned
[00:46:09] [PASSED] ttm_resource_fini_basic
[00:46:09] [PASSED] ttm_resource_manager_init_basic
[00:46:09] [PASSED] ttm_resource_manager_usage_basic
[00:46:09] [PASSED] ttm_resource_manager_set_used_basic
[00:46:09] [PASSED] ttm_sys_man_alloc_basic
[00:46:09] [PASSED] ttm_sys_man_free_basic
[00:46:09] ================== [PASSED] ttm_resource ===================
[00:46:09] =================== ttm_tt (15 subtests) ===================
[00:46:09] ==================== ttm_tt_init_basic  ====================
[00:46:09] [PASSED] Page-aligned size
[00:46:09] [PASSED] Extra pages requested
[00:46:09] ================ [PASSED] ttm_tt_init_basic ================
[00:46:09] [PASSED] ttm_tt_init_misaligned
[00:46:09] [PASSED] ttm_tt_fini_basic
[00:46:09] [PASSED] ttm_tt_fini_sg
[00:46:09] [PASSED] ttm_tt_fini_shmem
[00:46:09] [PASSED] ttm_tt_create_basic
[00:46:09] [PASSED] ttm_tt_create_invalid_bo_type
[00:46:09] [PASSED] ttm_tt_create_ttm_exists
[00:46:09] [PASSED] ttm_tt_create_failed
[00:46:09] [PASSED] ttm_tt_destroy_basic
[00:46:09] [PASSED] ttm_tt_populate_null_ttm
[00:46:09] [PASSED] ttm_tt_populate_populated_ttm
[00:46:09] [PASSED] ttm_tt_unpopulate_basic
[00:46:09] [PASSED] ttm_tt_unpopulate_empty_ttm
[00:46:09] [PASSED] ttm_tt_swapin_basic
[00:46:09] ===================== [PASSED] ttm_tt ======================
[00:46:09] =================== ttm_bo (14 subtests) ===================
[00:46:09] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[00:46:09] [PASSED] Cannot be interrupted and sleeps
[00:46:09] [PASSED] Cannot be interrupted, locks straight away
[00:46:09] [PASSED] Can be interrupted, sleeps
[00:46:09] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[00:46:09] [PASSED] ttm_bo_reserve_locked_no_sleep
[00:46:09] [PASSED] ttm_bo_reserve_no_wait_ticket
[00:46:09] [PASSED] ttm_bo_reserve_double_resv
[00:46:09] [PASSED] ttm_bo_reserve_interrupted
[00:46:09] [PASSED] ttm_bo_reserve_deadlock
[00:46:09] [PASSED] ttm_bo_unreserve_basic
[00:46:09] [PASSED] ttm_bo_unreserve_pinned
[00:46:09] [PASSED] ttm_bo_unreserve_bulk
[00:46:09] [PASSED] ttm_bo_fini_basic
[00:46:09] [PASSED] ttm_bo_fini_shared_resv
[00:46:09] [PASSED] ttm_bo_pin_basic
[00:46:09] [PASSED] ttm_bo_pin_unpin_resource
[00:46:09] [PASSED] ttm_bo_multiple_pin_one_unpin
[00:46:09] ===================== [PASSED] ttm_bo ======================
[00:46:09] ============== ttm_bo_validate (22 subtests) ===============
[00:46:09] ============== ttm_bo_init_reserved_sys_man  ===============
[00:46:09] [PASSED] Buffer object for userspace
[00:46:09] [PASSED] Kernel buffer object
[00:46:09] [PASSED] Shared buffer object
[00:46:09] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[00:46:09] ============== ttm_bo_init_reserved_mock_man  ==============
[00:46:09] [PASSED] Buffer object for userspace
[00:46:09] [PASSED] Kernel buffer object
[00:46:09] [PASSED] Shared buffer object
[00:46:09] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[00:46:09] [PASSED] ttm_bo_init_reserved_resv
[00:46:09] ================== ttm_bo_validate_basic  ==================
[00:46:09] [PASSED] Buffer object for userspace
[00:46:09] [PASSED] Kernel buffer object
[00:46:09] [PASSED] Shared buffer object
[00:46:09] ============== [PASSED] ttm_bo_validate_basic ==============
[00:46:09] [PASSED] ttm_bo_validate_invalid_placement
[00:46:09] ============= ttm_bo_validate_same_placement  ==============
[00:46:09] [PASSED] System manager
[00:46:09] [PASSED] VRAM manager
[00:46:09] ========= [PASSED] ttm_bo_validate_same_placement ==========
[00:46:09] [PASSED] ttm_bo_validate_failed_alloc
[00:46:09] [PASSED] ttm_bo_validate_pinned
[00:46:09] [PASSED] ttm_bo_validate_busy_placement
[00:46:09] ================ ttm_bo_validate_multihop  =================
[00:46:09] [PASSED] Buffer object for userspace
[00:46:09] [PASSED] Kernel buffer object
[00:46:09] [PASSED] Shared buffer object
[00:46:09] ============ [PASSED] ttm_bo_validate_multihop =============
[00:46:09] ========== ttm_bo_validate_no_placement_signaled  ==========
[00:46:09] [PASSED] Buffer object in system domain, no page vector
[00:46:09] [PASSED] Buffer object in system domain with an existing page vector
[00:46:09] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[00:46:09] ======== ttm_bo_validate_no_placement_not_signaled  ========
[00:46:09] [PASSED] Buffer object for userspace
[00:46:09] [PASSED] Kernel buffer object
[00:46:09] [PASSED] Shared buffer object
[00:46:09] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[00:46:09] [PASSED] ttm_bo_validate_move_fence_signaled
[00:46:09] ========= ttm_bo_validate_move_fence_not_signaled  =========
[00:46:09] [PASSED] Waits for GPU
[00:46:09] [PASSED] Tries to lock straight away
[00:46:09] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[00:46:09] [PASSED] ttm_bo_validate_swapout
[00:46:09] [PASSED] ttm_bo_validate_happy_evict
[00:46:09] [PASSED] ttm_bo_validate_all_pinned_evict
[00:46:09] [PASSED] ttm_bo_validate_allowed_only_evict
[00:46:09] [PASSED] ttm_bo_validate_deleted_evict
[00:46:09] [PASSED] ttm_bo_validate_busy_domain_evict
[00:46:09] [PASSED] ttm_bo_validate_evict_gutting
[00:46:09] [PASSED] ttm_bo_validate_recursive_evict
[00:46:09] ================= [PASSED] ttm_bo_validate =================
[00:46:09] ============================================================
[00:46:09] Testing complete. Ran 102 tests: passed: 102
[00:46:09] Elapsed time: 13.202s total, 2.514s configuring, 10.474s building, 0.188s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[00:46:09] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[00:46:12] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[00:46:21] Starting KUnit Kernel (1/1)...
[00:46:21] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[00:46:21] =============== dma-buf-fence (12 subtests) ================
[00:46:21] [PASSED] test_sanitycheck
[00:46:21] [PASSED] test_signaling
[00:46:21] [PASSED] test_add_callback
[00:46:21] [PASSED] test_late_add_callback
[00:46:21] [PASSED] test_rm_callback
[00:46:21] [PASSED] test_late_rm_callback
[00:46:21] [PASSED] test_status
[00:46:21] [PASSED] test_error
[00:46:21] [PASSED] test_wait
[00:46:21] [PASSED] test_wait_timeout
[00:46:21] [PASSED] test_stub
[00:46:21] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[00:46:21] ================== [PASSED] dma-buf-fence ==================
[00:46:21] ============ dma-buf-fence-chain (11 subtests) =============
[00:46:21] [PASSED] test_sanitycheck
[00:46:21] [PASSED] test_find_seqno
[00:46:21] [PASSED] test_find_signaled
[00:46:21] [PASSED] test_find_out_of_order
[00:46:26] [PASSED] test_find_gap
[00:46:26] [PASSED] test_find_race
[00:46:26] [PASSED] test_signal_forward
[00:46:26] [PASSED] test_signal_backward
[00:46:26] [PASSED] test_wait_forward
[00:46:26] [PASSED] test_wait_backward
[00:46:26] [PASSED] test_wait_random
[00:46:26] =============== [PASSED] dma-buf-fence-chain ===============
[00:46:26] ============ dma-buf-fence-unwrap (11 subtests) ============
[00:46:26] [PASSED] test_sanitycheck
[00:46:26] [PASSED] test_unwrap_array
[00:46:26] [PASSED] test_unwrap_chain
[00:46:26] [PASSED] test_unwrap_chain_array
[00:46:26] [PASSED] test_unwrap_merge
[00:46:26] [PASSED] test_unwrap_merge_duplicate
[00:46:26] [PASSED] test_unwrap_merge_seqno
[00:46:26] [PASSED] test_unwrap_merge_order
[00:46:26] [PASSED] test_unwrap_merge_complex
[00:46:26] [PASSED] test_unwrap_merge_complex_seqno
[00:46:26] [PASSED] test_dedup_empty
[00:46:26] ============== [PASSED] dma-buf-fence-unwrap ===============
[00:46:26] ================ dma-buf-resv (5 subtests) =================
[00:46:26] [PASSED] test_sanitycheck
[00:46:26] ===================== test_signaling  ======================
[00:46:26] [PASSED] kernel
[00:46:26] [PASSED] write
[00:46:26] [PASSED] read
[00:46:26] [PASSED] bookkeep
[00:46:26] ================= [PASSED] test_signaling ==================
[00:46:26] ====================== test_for_each  ======================
[00:46:26] [PASSED] kernel
[00:46:26] [PASSED] write
[00:46:26] [PASSED] read
[00:46:26] [PASSED] bookkeep
[00:46:26] ================== [PASSED] test_for_each ==================
[00:46:26] ================= test_for_each_unlocked  ==================
[00:46:26] [PASSED] kernel
[00:46:26] [PASSED] write
[00:46:26] [PASSED] read
[00:46:26] [PASSED] bookkeep
[00:46:26] ============= [PASSED] test_for_each_unlocked ==============
[00:46:26] ===================== test_get_fences  =====================
[00:46:26] [PASSED] kernel
[00:46:26] [PASSED] write
[00:46:26] [PASSED] read
[00:46:26] [PASSED] bookkeep
[00:46:26] ================= [PASSED] test_get_fences =================
[00:46:26] ================== [PASSED] dma-buf-resv ===================
[00:46:26] ============================================================
[00:46:26] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[00:46:26] Elapsed time: 16.919s total, 2.587s configuring, 9.060s building, 5.261s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


