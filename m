Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE321606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:25:51 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3279113191;
	Thu, 17 Dec 2026 15:25:51 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56B28113191;
 Thu, 17 Dec 2026 15:25:50 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_series_starting_with_=5B1/1=5D?=
 =?utf-8?q?_drm/xe/wa=3A_Implement_Wa=5F15019958655?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Harish Chegondi" <harish.chegondi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 15:25:50 -0000
Message-ID: <179752115034.22591.11539528725563854191@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <6aaf2269718eaba767179a39ffaa01b9af554309.1797518333.git.harish.chegondi@intel.com>
In-Reply-To: <6aaf2269718eaba767179a39ffaa01b9af554309.1797518333.git.harish.chegondi@intel.com>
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

Series: series starting with [1/1] drm/xe/wa: Implement Wa_15019958655
URL   : https://patchwork.freedesktop.org/series/182027/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[15:23:36] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:23:41] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:24:02] Starting KUnit Kernel (1/1)...
[15:24:02] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:24:02] ================= gpu_buddy (15 subtests) ==================
[15:24:02] [PASSED] gpu_test_buddy_alloc_limit
[15:24:02] [PASSED] gpu_test_buddy_alloc_optimistic
[15:24:02] [PASSED] gpu_test_buddy_alloc_pessimistic
[15:24:02] [PASSED] gpu_test_buddy_alloc_pathological
[15:24:02] [PASSED] gpu_test_buddy_alloc_contiguous
[15:24:02] [PASSED] gpu_test_buddy_alloc_clear
[15:24:02] [PASSED] gpu_test_buddy_alloc_range
[15:24:02] [PASSED] gpu_test_buddy_alloc_range_bias
[15:24:03] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[15:24:04] [PASSED] gpu_test_buddy_fragmentation_performance
[15:24:05] [PASSED] gpu_test_buddy_dirty_tracker_performance
[15:24:05] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[15:24:05] [PASSED] gpu_test_buddy_offset_aligned_allocation
[15:24:05] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[15:24:05] [PASSED] gpu_test_buddy_addr_to_block
[15:24:05] ==================== [PASSED] gpu_buddy ====================
[15:24:05] ============================================================
[15:24:05] Testing complete. Ran 15 tests: passed: 15
[15:24:05] Elapsed time: 28.440s total, 5.144s configuring, 20.978s building, 2.257s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[15:24:05] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:24:07] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:24:46] Starting KUnit Kernel (1/1)...
[15:24:46] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:24:46] ================ xe_ggtt_iov (10 subtests) =================
[15:24:46] [PASSED] init_shared_pf
[15:24:46] [PASSED] init_partial_overlap
[15:24:46] [PASSED] alloc_usable_pool_low
[15:24:46] [PASSED] alloc_shareable_pool_high
[15:24:46] [PASSED] alloc_partial_overlap
[15:24:46] [PASSED] alloc_partial_overlap_usable_full
[15:24:46] [PASSED] alloc_partial_overlap_shareable_full
[15:24:46] [PASSED] alloc_shareable_pool_unavailable
[15:24:46] [PASSED] alloc_shareable_pool_oversized
[15:24:46] [PASSED] alloc_shareable_aligned_addr
[15:24:46] =================== [PASSED] xe_ggtt_iov ===================
[15:24:46] =================== xe_ggtt (3 subtests) ===================
[15:24:46] [PASSED] init_native
[15:24:46] [PASSED] alloc_usable_pool_native
[15:24:46] [PASSED] alloc_usable_pool_oversized
[15:24:46] ===================== [PASSED] xe_ggtt =====================
[15:24:46] ================== guc_buf (11 subtests) ===================
[15:24:46] [PASSED] test_smallest
[15:24:46] [PASSED] test_largest
[15:24:46] [PASSED] test_granular
[15:24:46] [PASSED] test_unique
[15:24:46] [PASSED] test_overlap
[15:24:46] [PASSED] test_reusable
[15:24:46] [PASSED] test_too_big
[15:24:46] [PASSED] test_flush
[15:24:46] [PASSED] test_lookup
[15:24:46] [PASSED] test_data
[15:24:46] [PASSED] test_class
[15:24:46] ===================== [PASSED] guc_buf =====================
[15:24:46] =================== guc_dbm (9 subtests) ===================
[15:24:46] [PASSED] test_init_out_of_range
[15:24:46] [PASSED] test_empty
[15:24:46] [PASSED] test_default
[15:24:46] ======================== test_size  ========================
[15:24:46] [PASSED] 4
[15:24:46] [PASSED] 8
[15:24:46] [PASSED] 32
[15:24:46] [PASSED] 256
[15:24:46] ==================== [PASSED] test_size ====================
[15:24:46] ======================= test_reuse  ========================
[15:24:46] [PASSED] 4
[15:24:46] [PASSED] 8
[15:24:46] [PASSED] 32
[15:24:46] [PASSED] 256
[15:24:46] =================== [PASSED] test_reuse ====================
[15:24:46] =================== test_range_overlap  ====================
[15:24:46] [PASSED] 4
[15:24:46] [PASSED] 8
[15:24:46] [PASSED] 32
[15:24:46] [PASSED] 256
[15:24:46] =============== [PASSED] test_range_overlap ================
[15:24:46] =================== test_range_compact  ====================
[15:24:46] [PASSED] 4
[15:24:46] [PASSED] 8
[15:24:46] [PASSED] 32
[15:24:46] [PASSED] 256
[15:24:46] =============== [PASSED] test_range_compact ================
[15:24:46] [PASSED] test_used_usable
[15:24:46] [PASSED] test_release_usable_range
[15:24:46] ===================== [PASSED] guc_dbm =====================
[15:24:46] ================= guc_dbm_pf (15 subtests) =================
[15:24:46] [PASSED] test_init_shared
[15:24:46] ==================== test_range_spare  =====================
[15:24:46] [PASSED] 4
[15:24:46] [PASSED] 8
[15:24:46] [PASSED] 32
[15:24:46] [PASSED] 256
[15:24:46] ================ [PASSED] test_range_spare =================
[15:24:46] [PASSED] test_limits
[15:24:46] [PASSED] test_overlap
[15:24:46] [PASSED] test_overlap_alloc
[15:24:46] [PASSED] test_overlap_release
[15:24:46] [PASSED] test_overlap_partial_init
[15:24:46] [PASSED] test_overlap_partial_shared_range_blocking
[15:24:46] [PASSED] test_used_shareable
[15:24:46] [PASSED] test_used_mixed
[15:24:46] [PASSED] test_release_shareable_range
[15:24:46] [PASSED] test_split_boundaries
[15:24:46] [PASSED] test_shareable_quota
[15:24:46] [PASSED] test_shareable_spare
[15:24:46] [PASSED] test_shareable_spare_fragmented_tail
[15:24:46] =================== [PASSED] guc_dbm_pf ====================
[15:24:46] ================== guc_idm (22 subtests) ===================
[15:24:46] [PASSED] bad_init
[15:24:46] [PASSED] no_init
[15:24:46] [PASSED] init_fini
[15:24:46] [PASSED] check_init_small
[15:24:46] [PASSED] check_init_shared
[15:24:46] [PASSED] check_used
[15:24:46] [PASSED] check_quota
[15:24:46] [PASSED] check_all
[15:24:46] [PASSED] check_limits
[15:24:46] [PASSED] check_overlap
[15:24:46] [PASSED] check_overlap_alloc
[15:24:46] [PASSED] check_overlap_release
[15:24:46] [PASSED] check_overlap_partial_init
[15:24:46] [PASSED] check_overlap_partial_shared_range_blocking
[15:24:46] [PASSED] check_used_usable
[15:24:46] [PASSED] check_used_shareable
[15:24:46] [PASSED] check_used_mixed
[15:24:46] [PASSED] check_release_usable_range
[15:24:46] [PASSED] check_release_shareable_range
[15:24:46] [PASSED] check_split_boundaries
[15:24:46] [PASSED] check_shareable_spare
[15:24:46] [PASSED] check_shareable_spare_fragmented_tail
[15:24:46] ===================== [PASSED] guc_idm =====================
[15:24:46] ============== guc_klv_helpers (13 subtests) ===============
[15:24:46] [PASSED] test_count
[15:24:46] [PASSED] test_encode_u32
[15:24:46] [PASSED] test_encode_u64
[15:24:46] [PASSED] test_encode_string
[15:24:46] [PASSED] test_encode_object_raw
[15:24:46] [PASSED] test_encode_object_klv
[15:24:46] [PASSED] test_encode_object_nested
[15:24:46] [PASSED] test_encode_object_basic
[15:24:46] ===================== test_decode_u16  =====================
[15:24:46] [PASSED] empty
[15:24:46] [PASSED] valid
[15:24:46] [PASSED] max
[15:24:46] [PASSED] big
[15:24:46] [PASSED] long
[15:24:46] ================= [PASSED] test_decode_u16 =================
[15:24:46] ===================== test_decode_u32  =====================
[15:24:46] [PASSED] empty
[15:24:46] [PASSED] valid
[15:24:46] [PASSED] max
[15:24:46] [PASSED] long
[15:24:46] ================= [PASSED] test_decode_u32 =================
[15:24:46] ===================== test_decode_u64  =====================
[15:24:46] [PASSED] empty
[15:24:46] [PASSED] short
[15:24:46] [PASSED] valid
[15:24:46] [PASSED] max
[15:24:46] [PASSED] long
[15:24:46] ================= [PASSED] test_decode_u64 =================
[15:24:46] ===================== test_decode_str  =====================
[15:24:46] [PASSED] empty
[15:24:46] [PASSED] one
[15:24:46] [PASSED] one_trash
[15:24:46] [PASSED] two
[15:24:46] [PASSED] two_trash
[15:24:46] [PASSED] three
[15:24:46] [PASSED] dword
[15:24:46] [PASSED] four
[15:24:46] [PASSED] five
[15:24:46] [PASSED] six
[15:24:46] [PASSED] seven
[15:24:46] [PASSED] qword
[15:24:46] ================= [PASSED] test_decode_str =================
[15:24:46] [PASSED] test_print
[15:24:46] ================= [PASSED] guc_klv_helpers =================
[15:24:46] ================== xe_guc_log (1 subtest) ==================
[15:24:46] =================== test_add_crash_dump  ===================
[15:24:46] [PASSED] zero_size
[15:24:46] [PASSED] single_chunk_all_zero
[15:24:46] [PASSED] single_chunk_nonzero
[15:24:46] [PASSED] span_two_chunks_all_zero
[15:24:46] [PASSED] span_two_chunks_nonzero_in_first
[15:24:46] [PASSED] span_two_chunks_nonzero_in_second
[15:24:46] [PASSED] span_three_chunks_nonzero_last_byte
[15:24:46] [PASSED] end_at_snapshot_size_all_zero
[15:24:46] [PASSED] end_at_snapshot_size_nonzero
[15:24:46] =============== [PASSED] test_add_crash_dump ===============
[15:24:46] =================== [PASSED] xe_guc_log ====================
[15:24:46] =================== xe_log (6 subtests) ====================
[15:24:46] [PASSED] demo_cper
[15:24:46] [PASSED] demo_dmesg
[15:24:46] [PASSED] test_cper_null_xe
[15:24:46] ======================= test_dmesg  ========================
[15:24:46] [PASSED] test_fatal
[15:24:46] [PASSED] test_fatal_tile
[15:24:46] [PASSED] test_fatal_gt
[15:24:46] [PASSED] test_fatal_comp
[15:24:46] [PASSED] test_fatal_comp_tile
[15:24:46] [PASSED] test_fatal_comp_gt
[15:24:46] [PASSED] test_fatal_all
[15:24:46] [PASSED] test_recoverable
[15:24:46] [PASSED] test_recoverable_tile
[15:24:46] [PASSED] test_recoverable_gt
[15:24:46] [PASSED] test_recoverable_comp
[15:24:46] [PASSED] test_recoverable_comp_tile
[15:24:46] [PASSED] test_recoverable_comp_gt
[15:24:46] [PASSED] test_recoverable_all
[15:24:46] [PASSED] test_info
[15:24:46] [PASSED] test_info_tile
[15:24:46] [PASSED] test_info_gt
[15:24:46] [PASSED] test_info_err
[15:24:46] [PASSED] test_info_comp
[15:24:46] [PASSED] test_info_comp_tile
[15:24:46] [PASSED] test_info_comp_gt
[15:24:46] [PASSED] test_info_all
[15:24:46] [PASSED] test_hw_fatal
[15:24:46] [PASSED] test_hw_recoverable
[15:24:46] [PASSED] test_hw_corrected
[15:24:46] [PASSED] test_hw_informational
[15:24:46] =================== [PASSED] test_dmesg ====================
[15:24:46] ====================== test_sw_cper  =======================
[15:24:46] [PASSED] sw-fatal-errno
[15:24:46] [PASSED] sw-recoverable-errno
[15:24:46] [PASSED] sw-corrected
[15:24:46] [PASSED] sw-informational
[15:24:46] [PASSED] sw-with-error-class
[15:24:46] ================== [PASSED] test_sw_cper ===================
[15:24:46] ====================== test_invalid  =======================
[15:24:46] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[15:24:46] ================== [SKIPPED] test_invalid ==================
[15:24:46] ===================== [PASSED] xe_log ======================
[15:24:46] ================== no_relay (3 subtests) ===================
[15:24:46] [PASSED] xe_drops_guc2pf_if_not_ready
[15:24:46] [PASSED] xe_drops_guc2vf_if_not_ready
[15:24:46] [PASSED] xe_rejects_send_if_not_ready
[15:24:46] ==================== [PASSED] no_relay =====================
[15:24:46] ================== pf_relay (14 subtests) ==================
[15:24:46] [PASSED] pf_rejects_guc2pf_too_short
[15:24:46] [PASSED] pf_rejects_guc2pf_too_long
[15:24:46] [PASSED] pf_rejects_guc2pf_no_payload
[15:24:46] [PASSED] pf_fails_no_payload
[15:24:46] [PASSED] pf_fails_bad_origin
[15:24:46] [PASSED] pf_fails_bad_type
[15:24:46] [PASSED] pf_txn_reports_error
[15:24:46] [PASSED] pf_txn_sends_pf2guc
[15:24:46] [PASSED] pf_sends_pf2guc
[15:24:46] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:24:46] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:24:46] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:24:46] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:24:46] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:24:46] ==================== [PASSED] pf_relay =====================
[15:24:46] ================== vf_relay (3 subtests) ===================
[15:24:46] [PASSED] vf_rejects_guc2vf_too_short
[15:24:46] [PASSED] vf_rejects_guc2vf_too_long
[15:24:46] [PASSED] vf_rejects_guc2vf_no_payload
[15:24:46] ==================== [PASSED] vf_relay =====================
[15:24:46] ================ pf_gt_config (9 subtests) =================
[15:24:46] [PASSED] fair_contexts_1vf
[15:24:46] [PASSED] fair_doorbells_1vf
[15:24:46] [PASSED] fair_ggtt_1vf
[15:24:46] ====================== fair_vram_1vf  ======================
[15:24:46] [PASSED] 3.50 GiB
[15:24:46] [PASSED] 11.5 GiB
[15:24:46] [PASSED] 15.5 GiB
[15:24:46] [PASSED] 31.5 GiB
[15:24:47] [PASSED] 63.5 GiB
[15:24:47] [PASSED] 1.91 GiB
[15:24:47] ================== [PASSED] fair_vram_1vf ==================
[15:24:47] ================ fair_vram_1vf_admin_only  =================
[15:24:47] [PASSED] 3.50 GiB
[15:24:47] [PASSED] 11.5 GiB
[15:24:47] [PASSED] 15.5 GiB
[15:24:47] [PASSED] 31.5 GiB
[15:24:47] [PASSED] 63.5 GiB
[15:24:47] [PASSED] 1.91 GiB
[15:24:47] ============ [PASSED] fair_vram_1vf_admin_only =============
[15:24:47] ====================== fair_contexts  ======================
[15:24:47] [PASSED] 1 VF
[15:24:47] [PASSED] 2 VFs
[15:24:47] [PASSED] 3 VFs
[15:24:47] [PASSED] 4 VFs
[15:24:47] [PASSED] 5 VFs
[15:24:47] [PASSED] 6 VFs
[15:24:47] [PASSED] 7 VFs
[15:24:47] [PASSED] 8 VFs
[15:24:47] [PASSED] 9 VFs
[15:24:47] [PASSED] 10 VFs
[15:24:47] [PASSED] 11 VFs
[15:24:47] [PASSED] 12 VFs
[15:24:47] [PASSED] 13 VFs
[15:24:47] [PASSED] 14 VFs
[15:24:47] [PASSED] 15 VFs
[15:24:47] [PASSED] 16 VFs
[15:24:47] [PASSED] 17 VFs
[15:24:47] [PASSED] 18 VFs
[15:24:47] [PASSED] 19 VFs
[15:24:47] [PASSED] 20 VFs
[15:24:47] [PASSED] 21 VFs
[15:24:47] [PASSED] 22 VFs
[15:24:47] [PASSED] 23 VFs
[15:24:47] [PASSED] 24 VFs
[15:24:47] [PASSED] 25 VFs
[15:24:47] [PASSED] 26 VFs
[15:24:47] [PASSED] 27 VFs
[15:24:47] [PASSED] 28 VFs
[15:24:47] [PASSED] 29 VFs
[15:24:47] [PASSED] 30 VFs
[15:24:47] [PASSED] 31 VFs
[15:24:47] [PASSED] 32 VFs
[15:24:47] [PASSED] 33 VFs
[15:24:47] [PASSED] 34 VFs
[15:24:47] [PASSED] 35 VFs
[15:24:47] [PASSED] 36 VFs
[15:24:47] [PASSED] 37 VFs
[15:24:47] [PASSED] 38 VFs
[15:24:47] [PASSED] 39 VFs
[15:24:47] [PASSED] 40 VFs
[15:24:47] [PASSED] 41 VFs
[15:24:47] [PASSED] 42 VFs
[15:24:47] [PASSED] 43 VFs
[15:24:47] [PASSED] 44 VFs
[15:24:47] [PASSED] 45 VFs
[15:24:47] [PASSED] 46 VFs
[15:24:47] [PASSED] 47 VFs
[15:24:47] [PASSED] 48 VFs
[15:24:47] [PASSED] 49 VFs
[15:24:47] [PASSED] 50 VFs
[15:24:47] [PASSED] 51 VFs
[15:24:47] [PASSED] 52 VFs
[15:24:47] [PASSED] 53 VFs
[15:24:47] [PASSED] 54 VFs
[15:24:47] [PASSED] 55 VFs
[15:24:47] [PASSED] 56 VFs
[15:24:47] [PASSED] 57 VFs
[15:24:47] [PASSED] 58 VFs
[15:24:47] [PASSED] 59 VFs
[15:24:47] [PASSED] 60 VFs
[15:24:47] [PASSED] 61 VFs
[15:24:47] [PASSED] 62 VFs
[15:24:47] [PASSED] 63 VFs
[15:24:47] ================== [PASSED] fair_contexts ==================
[15:24:47] ===================== fair_doorbells  ======================
[15:24:47] [PASSED] 1 VF
[15:24:47] [PASSED] 2 VFs
[15:24:47] [PASSED] 3 VFs
[15:24:47] [PASSED] 4 VFs
[15:24:47] [PASSED] 5 VFs
[15:24:47] [PASSED] 6 VFs
[15:24:47] [PASSED] 7 VFs
[15:24:47] [PASSED] 8 VFs
[15:24:47] [PASSED] 9 VFs
[15:24:47] [PASSED] 10 VFs
[15:24:47] [PASSED] 11 VFs
[15:24:47] [PASSED] 12 VFs
[15:24:47] [PASSED] 13 VFs
[15:24:47] [PASSED] 14 VFs
[15:24:47] [PASSED] 15 VFs
[15:24:47] [PASSED] 16 VFs
[15:24:47] [PASSED] 17 VFs
[15:24:47] [PASSED] 18 VFs
[15:24:47] [PASSED] 19 VFs
[15:24:47] [PASSED] 20 VFs
[15:24:47] [PASSED] 21 VFs
[15:24:47] [PASSED] 22 VFs
[15:24:47] [PASSED] 23 VFs
[15:24:47] [PASSED] 24 VFs
[15:24:47] [PASSED] 25 VFs
[15:24:47] [PASSED] 26 VFs
[15:24:47] [PASSED] 27 VFs
[15:24:47] [PASSED] 28 VFs
[15:24:47] [PASSED] 29 VFs
[15:24:47] [PASSED] 30 VFs
[15:24:47] [PASSED] 31 VFs
[15:24:47] [PASSED] 32 VFs
[15:24:47] [PASSED] 33 VFs
[15:24:47] [PASSED] 34 VFs
[15:24:47] [PASSED] 35 VFs
[15:24:47] [PASSED] 36 VFs
[15:24:47] [PASSED] 37 VFs
[15:24:47] [PASSED] 38 VFs
[15:24:47] [PASSED] 39 VFs
[15:24:47] [PASSED] 40 VFs
[15:24:47] [PASSED] 41 VFs
[15:24:47] [PASSED] 42 VFs
[15:24:47] [PASSED] 43 VFs
[15:24:47] [PASSED] 44 VFs
[15:24:47] [PASSED] 45 VFs
[15:24:47] [PASSED] 46 VFs
[15:24:47] [PASSED] 47 VFs
[15:24:47] [PASSED] 48 VFs
[15:24:47] [PASSED] 49 VFs
[15:24:47] [PASSED] 50 VFs
[15:24:47] [PASSED] 51 VFs
[15:24:47] [PASSED] 52 VFs
[15:24:47] [PASSED] 53 VFs
[15:24:47] [PASSED] 54 VFs
[15:24:47] [PASSED] 55 VFs
[15:24:47] [PASSED] 56 VFs
[15:24:47] [PASSED] 57 VFs
[15:24:47] [PASSED] 58 VFs
[15:24:47] [PASSED] 59 VFs
[15:24:47] [PASSED] 60 VFs
[15:24:47] [PASSED] 61 VFs
[15:24:47] [PASSED] 62 VFs
[15:24:47] [PASSED] 63 VFs
[15:24:47] ================= [PASSED] fair_doorbells ==================
[15:24:47] ======================== fair_ggtt  ========================
[15:24:47] [PASSED] 1 VF
[15:24:47] [PASSED] 2 VFs
[15:24:47] [PASSED] 3 VFs
[15:24:47] [PASSED] 4 VFs
[15:24:47] [PASSED] 5 VFs
[15:24:47] [PASSED] 6 VFs
[15:24:47] [PASSED] 7 VFs
[15:24:47] [PASSED] 8 VFs
[15:24:47] [PASSED] 9 VFs
[15:24:47] [PASSED] 10 VFs
[15:24:47] [PASSED] 11 VFs
[15:24:47] [PASSED] 12 VFs
[15:24:47] [PASSED] 13 VFs
[15:24:47] [PASSED] 14 VFs
[15:24:47] [PASSED] 15 VFs
[15:24:47] [PASSED] 16 VFs
[15:24:47] [PASSED] 17 VFs
[15:24:47] [PASSED] 18 VFs
[15:24:47] [PASSED] 19 VFs
[15:24:47] [PASSED] 20 VFs
[15:24:47] [PASSED] 21 VFs
[15:24:47] [PASSED] 22 VFs
[15:24:47] [PASSED] 23 VFs
[15:24:47] [PASSED] 24 VFs
[15:24:47] [PASSED] 25 VFs
[15:24:47] [PASSED] 26 VFs
[15:24:47] [PASSED] 27 VFs
[15:24:47] [PASSED] 28 VFs
[15:24:47] [PASSED] 29 VFs
[15:24:47] [PASSED] 30 VFs
[15:24:47] [PASSED] 31 VFs
[15:24:47] [PASSED] 32 VFs
[15:24:47] [PASSED] 33 VFs
[15:24:47] [PASSED] 34 VFs
[15:24:47] [PASSED] 35 VFs
[15:24:47] [PASSED] 36 VFs
[15:24:47] [PASSED] 37 VFs
[15:24:47] [PASSED] 38 VFs
[15:24:47] [PASSED] 39 VFs
[15:24:47] [PASSED] 40 VFs
[15:24:47] [PASSED] 41 VFs
[15:24:47] [PASSED] 42 VFs
[15:24:47] [PASSED] 43 VFs
[15:24:47] [PASSED] 44 VFs
[15:24:47] [PASSED] 45 VFs
[15:24:47] [PASSED] 46 VFs
[15:24:47] [PASSED] 47 VFs
[15:24:47] [PASSED] 48 VFs
[15:24:47] [PASSED] 49 VFs
[15:24:47] [PASSED] 50 VFs
[15:24:47] [PASSED] 51 VFs
[15:24:47] [PASSED] 52 VFs
[15:24:47] [PASSED] 53 VFs
[15:24:47] [PASSED] 54 VFs
[15:24:47] [PASSED] 55 VFs
[15:24:47] [PASSED] 56 VFs
[15:24:47] [PASSED] 57 VFs
[15:24:47] [PASSED] 58 VFs
[15:24:47] [PASSED] 59 VFs
[15:24:47] [PASSED] 60 VFs
[15:24:47] [PASSED] 61 VFs
[15:24:47] [PASSED] 62 VFs
[15:24:47] [PASSED] 63 VFs
[15:24:47] ==================== [PASSED] fair_ggtt ====================
[15:24:47] ======================== fair_vram  ========================
[15:24:47] [PASSED] 1 VF
[15:24:47] [PASSED] 2 VFs
[15:24:47] [PASSED] 3 VFs
[15:24:47] [PASSED] 4 VFs
[15:24:47] [PASSED] 5 VFs
[15:24:47] [PASSED] 6 VFs
[15:24:47] [PASSED] 7 VFs
[15:24:47] [PASSED] 8 VFs
[15:24:47] [PASSED] 9 VFs
[15:24:47] [PASSED] 10 VFs
[15:24:47] [PASSED] 11 VFs
[15:24:47] [PASSED] 12 VFs
[15:24:47] [PASSED] 13 VFs
[15:24:47] [PASSED] 14 VFs
[15:24:47] [PASSED] 15 VFs
[15:24:47] [PASSED] 16 VFs
[15:24:47] [PASSED] 17 VFs
[15:24:47] [PASSED] 18 VFs
[15:24:47] [PASSED] 19 VFs
[15:24:47] [PASSED] 20 VFs
[15:24:47] [PASSED] 21 VFs
[15:24:47] [PASSED] 22 VFs
[15:24:47] [PASSED] 23 VFs
[15:24:47] [PASSED] 24 VFs
[15:24:47] [PASSED] 25 VFs
[15:24:47] [PASSED] 26 VFs
[15:24:47] [PASSED] 27 VFs
[15:24:47] [PASSED] 28 VFs
[15:24:47] [PASSED] 29 VFs
[15:24:47] [PASSED] 30 VFs
[15:24:47] [PASSED] 31 VFs
[15:24:47] [PASSED] 32 VFs
[15:24:47] [PASSED] 33 VFs
[15:24:47] [PASSED] 34 VFs
[15:24:47] [PASSED] 35 VFs
[15:24:47] [PASSED] 36 VFs
[15:24:47] [PASSED] 37 VFs
[15:24:47] [PASSED] 38 VFs
[15:24:47] [PASSED] 39 VFs
[15:24:47] [PASSED] 40 VFs
[15:24:47] [PASSED] 41 VFs
[15:24:47] [PASSED] 42 VFs
[15:24:47] [PASSED] 43 VFs
[15:24:47] [PASSED] 44 VFs
[15:24:47] [PASSED] 45 VFs
[15:24:47] [PASSED] 46 VFs
[15:24:47] [PASSED] 47 VFs
[15:24:47] [PASSED] 48 VFs
[15:24:47] [PASSED] 49 VFs
[15:24:47] [PASSED] 50 VFs
[15:24:47] [PASSED] 51 VFs
[15:24:47] [PASSED] 52 VFs
[15:24:47] [PASSED] 53 VFs
[15:24:47] [PASSED] 54 VFs
[15:24:47] [PASSED] 55 VFs
[15:24:47] [PASSED] 56 VFs
[15:24:47] [PASSED] 57 VFs
[15:24:47] [PASSED] 58 VFs
[15:24:47] [PASSED] 59 VFs
[15:24:47] [PASSED] 60 VFs
[15:24:47] [PASSED] 61 VFs
[15:24:47] [PASSED] 62 VFs
[15:24:47] [PASSED] 63 VFs
[15:24:47] ==================== [PASSED] fair_vram ====================
[15:24:47] ================== [PASSED] pf_gt_config ===================
[15:24:47] ===================== lmtt (1 subtest) =====================
[15:24:47] ======================== test_ops  =========================
[15:24:47] [PASSED] 2-level
[15:24:47] [PASSED] multi-level
[15:24:47] ==================== [PASSED] test_ops =====================
[15:24:47] ====================== [PASSED] lmtt =======================
[15:24:47] ================= sriov_packet (1 subtest) =================
[15:24:47] [PASSED] test_descriptor_init
[15:24:47] ================== [PASSED] sriov_packet ===================
[15:24:47] ================= pf_service (11 subtests) =================
[15:24:47] [PASSED] pf_negotiate_any
[15:24:47] [PASSED] pf_negotiate_base_match
[15:24:47] [PASSED] pf_negotiate_base_newer
[15:24:47] [PASSED] pf_negotiate_base_next
[15:24:47] [SKIPPED] pf_negotiate_base_older (no older minor)
[15:24:47] [PASSED] pf_negotiate_base_prev
[15:24:47] [PASSED] pf_negotiate_latest_match
[15:24:47] [PASSED] pf_negotiate_latest_newer
[15:24:47] [PASSED] pf_negotiate_latest_next
[15:24:47] [SKIPPED] pf_negotiate_latest_older (no older minor)
[15:24:47] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[15:24:47] =================== [PASSED] pf_service ====================
[15:24:47] ================= xe_guc_g2g (2 subtests) ==================
[15:24:47] ============== xe_live_guc_g2g_kunit_default  ==============
[15:24:47] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[15:24:47] ============== xe_live_guc_g2g_kunit_allmem  ===============
[15:24:47] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[15:24:47] =================== [SKIPPED] xe_guc_g2g ===================
[15:24:47] =================== xe_mocs (2 subtests) ===================
[15:24:47] ================ xe_live_mocs_kernel_kunit  ================
[15:24:47] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[15:24:47] ================ xe_live_mocs_reset_kunit  =================
[15:24:47] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[15:24:47] ==================== [SKIPPED] xe_mocs =====================
[15:24:47] ================= xe_migrate (3 subtests) ==================
[15:24:47] ================= xe_migrate_sanity_kunit  =================
[15:24:47] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[15:24:47] ================== xe_validate_ccs_kunit  ==================
[15:24:47] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[15:24:47] ============= xe_migrate_access_memory_kunit  ==============
[15:24:47] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[15:24:47] =================== [SKIPPED] xe_migrate ===================
[15:24:47] ================== xe_dma_buf (1 subtest) ==================
[15:24:47] ==================== xe_dma_buf_kunit  =====================
[15:24:47] ================ [SKIPPED] xe_dma_buf_kunit ================
[15:24:47] =================== [SKIPPED] xe_dma_buf ===================
[15:24:47] ================= xe_bo_shrink (1 subtest) =================
[15:24:47] =================== xe_bo_shrink_kunit  ====================
[15:24:47] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[15:24:47] ================== [SKIPPED] xe_bo_shrink ==================
[15:24:47] ==================== xe_bo (2 subtests) ====================
[15:24:47] ================== xe_ccs_migrate_kunit  ===================
[15:24:47] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[15:24:47] ==================== xe_bo_evict_kunit  ====================
[15:24:47] =============== [SKIPPED] xe_bo_evict_kunit ================
[15:24:47] ===================== [SKIPPED] xe_bo ======================
[15:24:47] =================== xe_any (9 subtests) ====================
[15:24:47] [PASSED] test_to_xe
[15:24:47] [PASSED] test_to_dev
[15:24:47] [PASSED] test_to_pdev
[15:24:47] [PASSED] test_to_drm
[15:24:47] [PASSED] test_if_pdev
[15:24:47] [PASSED] test_if_xe
[15:24:47] [PASSED] test_if_tile
[15:24:47] [PASSED] test_if_gt
[15:24:47] [PASSED] test_to_id
[15:24:47] ===================== [PASSED] xe_any ======================
[15:24:47] ==================== args (13 subtests) ====================
[15:24:47] [PASSED] count_args_test
[15:24:47] [PASSED] call_args_example
[15:24:47] [PASSED] call_args_test
[15:24:47] [PASSED] drop_first_arg_example
[15:24:47] [PASSED] drop_first_arg_test
[15:24:47] [PASSED] first_arg_example
[15:24:47] [PASSED] first_arg_test
[15:24:47] [PASSED] last_arg_example
[15:24:47] [PASSED] last_arg_test
[15:24:47] [PASSED] pick_arg_example
[15:24:47] [PASSED] if_args_example
[15:24:47] [PASSED] if_args_test
[15:24:47] [PASSED] sep_comma_example
[15:24:47] ====================== [PASSED] args =======================
[15:24:47] =================== xe_pci (3 subtests) ====================
[15:24:47] ==================== check_graphics_ip  ====================
[15:24:47] [PASSED] 12.00 Xe_LP
[15:24:47] [PASSED] 12.10 Xe_LP+
[15:24:47] [PASSED] 12.55 Xe_HPG
[15:24:47] [PASSED] 12.60 Xe_HPC
[15:24:47] [PASSED] 12.70 Xe_LPG
[15:24:47] [PASSED] 12.71 Xe_LPG
[15:24:47] [PASSED] 12.74 Xe_LPG+
[15:24:47] [PASSED] 20.01 Xe2_HPG
[15:24:47] [PASSED] 20.02 Xe2_HPG
[15:24:47] [PASSED] 20.04 Xe2_LPG
[15:24:47] [PASSED] 30.00 Xe3_LPG
[15:24:47] [PASSED] 30.01 Xe3_LPG
[15:24:47] [PASSED] 30.03 Xe3_LPG
[15:24:47] [PASSED] 30.04 Xe3_LPG
[15:24:47] [PASSED] 30.05 Xe3_LPG
[15:24:47] [PASSED] 35.10 Xe3p_LPG
[15:24:47] [PASSED] 35.11 Xe3p_XPC
[15:24:47] ================ [PASSED] check_graphics_ip ================
[15:24:47] ===================== check_media_ip  ======================
[15:24:47] [PASSED] 12.00 Xe_M
[15:24:47] [PASSED] 12.55 Xe_HPM
[15:24:47] [PASSED] 13.00 Xe_LPM+
[15:24:47] [PASSED] 13.01 Xe2_HPM
[15:24:47] [PASSED] 20.00 Xe2_LPM
[15:24:47] [PASSED] 30.00 Xe3_LPM
[15:24:47] [PASSED] 30.02 Xe3_LPM
[15:24:47] [PASSED] 35.00 Xe3p_LPM
[15:24:47] [PASSED] 35.03 Xe3p_HPM
[15:24:47] ================= [PASSED] check_media_ip ==================
[15:24:47] =================== check_platform_desc  ===================
[15:24:47] [PASSED] 0x9A60 (TIGERLAKE)
[15:24:47] [PASSED] 0x9A68 (TIGERLAKE)
[15:24:47] [PASSED] 0x9A70 (TIGERLAKE)
[15:24:47] [PASSED] 0x9A40 (TIGERLAKE)
[15:24:47] [PASSED] 0x9A49 (TIGERLAKE)
[15:24:47] [PASSED] 0x9A59 (TIGERLAKE)
[15:24:47] [PASSED] 0x9A78 (TIGERLAKE)
[15:24:47] [PASSED] 0x9AC0 (TIGERLAKE)
[15:24:47] [PASSED] 0x9AC9 (TIGERLAKE)
[15:24:47] [PASSED] 0x9AD9 (TIGERLAKE)
[15:24:47] [PASSED] 0x9AF8 (TIGERLAKE)
[15:24:47] [PASSED] 0x4C80 (ROCKETLAKE)
[15:24:47] [PASSED] 0x4C8A (ROCKETLAKE)
[15:24:47] [PASSED] 0x4C8B (ROCKETLAKE)
[15:24:47] [PASSED] 0x4C8C (ROCKETLAKE)
[15:24:47] [PASSED] 0x4C90 (ROCKETLAKE)
[15:24:47] [PASSED] 0x4C9A (ROCKETLAKE)
[15:24:47] [PASSED] 0x4680 (ALDERLAKE_S)
[15:24:47] [PASSED] 0x4682 (ALDERLAKE_S)
[15:24:47] [PASSED] 0x4688 (ALDERLAKE_S)
[15:24:47] [PASSED] 0x468A (ALDERLAKE_S)
[15:24:47] [PASSED] 0x468B (ALDERLAKE_S)
[15:24:47] [PASSED] 0x4690 (ALDERLAKE_S)
[15:24:47] [PASSED] 0x4692 (ALDERLAKE_S)
[15:24:47] [PASSED] 0x4693 (ALDERLAKE_S)
[15:24:47] [PASSED] 0x46A0 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46A1 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46A2 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46A3 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46A6 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46A8 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46AA (ALDERLAKE_P)
[15:24:47] [PASSED] 0x462A (ALDERLAKE_P)
[15:24:47] [PASSED] 0x4626 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x4628 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46B0 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46B1 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46B2 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46B3 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46C0 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46C1 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46C2 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46C3 (ALDERLAKE_P)
[15:24:47] [PASSED] 0x46D0 (ALDERLAKE_N)
[15:24:47] [PASSED] 0x46D1 (ALDERLAKE_N)
[15:24:47] [PASSED] 0x46D2 (ALDERLAKE_N)
[15:24:47] [PASSED] 0x46D3 (ALDERLAKE_N)
[15:24:47] [PASSED] 0x46D4 (ALDERLAKE_N)
[15:24:47] [PASSED] 0xA721 (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7A1 (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7A9 (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7AC (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7AD (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA720 (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7A0 (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7A8 (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7AA (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA7AB (ALDERLAKE_P)
[15:24:47] [PASSED] 0xA780 (ALDERLAKE_S)
[15:24:47] [PASSED] 0xA781 (ALDERLAKE_S)
[15:24:47] [PASSED] 0xA782 (ALDERLAKE_S)
[15:24:47] [PASSED] 0xA783 (ALDERLAKE_S)
[15:24:47] [PASSED] 0xA788 (ALDERLAKE_S)
[15:24:47] [PASSED] 0xA789 (ALDERLAKE_S)
[15:24:47] [PASSED] 0xA78A (ALDERLAKE_S)
[15:24:47] [PASSED] 0xA78B (ALDERLAKE_S)
[15:24:47] [PASSED] 0x4905 (DG1)
[15:24:47] [PASSED] 0x4906 (DG1)
[15:24:47] [PASSED] 0x4907 (DG1)
[15:24:47] [PASSED] 0x4908 (DG1)
[15:24:47] [PASSED] 0x4909 (DG1)
[15:24:47] [PASSED] 0x56C0 (DG2)
[15:24:47] [PASSED] 0x56C2 (DG2)
[15:24:47] [PASSED] 0x56C1 (DG2)
[15:24:47] [PASSED] 0x7D51 (METEORLAKE)
[15:24:47] [PASSED] 0x7DD1 (METEORLAKE)
[15:24:47] [PASSED] 0x7D41 (METEORLAKE)
[15:24:47] [PASSED] 0x7D67 (METEORLAKE)
[15:24:47] [PASSED] 0xB640 (METEORLAKE)
[15:24:47] [PASSED] 0x56A0 (DG2)
[15:24:47] [PASSED] 0x56A1 (DG2)
[15:24:47] [PASSED] 0x56A2 (DG2)
[15:24:47] [PASSED] 0x56BE (DG2)
[15:24:47] [PASSED] 0x56BF (DG2)
[15:24:47] [PASSED] 0x5690 (DG2)
[15:24:47] [PASSED] 0x5691 (DG2)
[15:24:47] [PASSED] 0x5692 (DG2)
[15:24:47] [PASSED] 0x56A5 (DG2)
[15:24:47] [PASSED] 0x56A6 (DG2)
[15:24:47] [PASSED] 0x56B0 (DG2)
[15:24:47] [PASSED] 0x56B1 (DG2)
[15:24:47] [PASSED] 0x56BA (DG2)
[15:24:47] [PASSED] 0x56BB (DG2)
[15:24:47] [PASSED] 0x56BC (DG2)
[15:24:47] [PASSED] 0x56BD (DG2)
[15:24:47] [PASSED] 0x5693 (DG2)
[15:24:47] [PASSED] 0x5694 (DG2)
[15:24:47] [PASSED] 0x5695 (DG2)
[15:24:47] [PASSED] 0x56A3 (DG2)
[15:24:47] [PASSED] 0x56A4 (DG2)
[15:24:47] [PASSED] 0x56B2 (DG2)
[15:24:47] [PASSED] 0x56B3 (DG2)
[15:24:47] [PASSED] 0x5696 (DG2)
[15:24:47] [PASSED] 0x5697 (DG2)
[15:24:47] [PASSED] 0xB69 (PVC)
[15:24:47] [PASSED] 0xB6E (PVC)
[15:24:47] [PASSED] 0xBD4 (PVC)
[15:24:47] [PASSED] 0xBD5 (PVC)
[15:24:47] [PASSED] 0xBD6 (PVC)
[15:24:47] [PASSED] 0xBD7 (PVC)
[15:24:47] [PASSED] 0xBD8 (PVC)
[15:24:47] [PASSED] 0xBD9 (PVC)
[15:24:47] [PASSED] 0xBDA (PVC)
[15:24:47] [PASSED] 0xBDB (PVC)
[15:24:47] [PASSED] 0xBE0 (PVC)
[15:24:47] [PASSED] 0xBE1 (PVC)
[15:24:47] [PASSED] 0xBE5 (PVC)
[15:24:47] [PASSED] 0x7D40 (METEORLAKE)
[15:24:47] [PASSED] 0x7D45 (METEORLAKE)
[15:24:47] [PASSED] 0x7D55 (METEORLAKE)
[15:24:47] [PASSED] 0x7D60 (METEORLAKE)
[15:24:47] [PASSED] 0x7DD5 (METEORLAKE)
[15:24:47] [PASSED] 0x6420 (LUNARLAKE)
[15:24:47] [PASSED] 0x64A0 (LUNARLAKE)
[15:24:47] [PASSED] 0x64B0 (LUNARLAKE)
[15:24:47] [PASSED] 0xE202 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE209 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE20B (BATTLEMAGE)
[15:24:47] [PASSED] 0xE20C (BATTLEMAGE)
[15:24:47] [PASSED] 0xE20D (BATTLEMAGE)
[15:24:47] [PASSED] 0xE210 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE211 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE212 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE216 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE220 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE221 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE222 (BATTLEMAGE)
[15:24:47] [PASSED] 0xE223 (BATTLEMAGE)
[15:24:47] [PASSED] 0xB080 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB081 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB082 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB083 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB084 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB085 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB086 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB087 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB08F (PANTHERLAKE)
[15:24:47] [PASSED] 0xB090 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB0A0 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB0A1 (PANTHERLAKE)
[15:24:47] [PASSED] 0xB0B0 (PANTHERLAKE)
[15:24:47] [PASSED] 0xFD80 (PANTHERLAKE)
[15:24:47] [PASSED] 0xFD81 (PANTHERLAKE)
[15:24:47] [PASSED] 0xD740 (NOVALAKE_S)
[15:24:47] [PASSED] 0xD741 (NOVALAKE_S)
[15:24:47] [PASSED] 0xD742 (NOVALAKE_S)
[15:24:47] [PASSED] 0xD743 (NOVALAKE_S)
[15:24:47] [PASSED] 0xD745 (NOVALAKE_S)
[15:24:47] [PASSED] 0xD74A (NOVALAKE_S)
[15:24:47] [PASSED] 0xD74B (NOVALAKE_S)
[15:24:47] [PASSED] 0x674C (CRESCENTISLAND)
[15:24:47] [PASSED] 0x674D (CRESCENTISLAND)
[15:24:47] [PASSED] 0x674E (CRESCENTISLAND)
[15:24:47] [PASSED] 0x674F (CRESCENTISLAND)
[15:24:47] [PASSED] 0x6750 (CRESCENTISLAND)
[15:24:47] [PASSED] 0x6751 (CRESCENTISLAND)
[15:24:47] [PASSED] 0x6752 (CRESCENTISLAND)
[15:24:47] [PASSED] 0x6753 (CRESCENTISLAND)
[15:24:47] [PASSED] 0x6754 (CRESCENTISLAND)
[15:24:47] [PASSED] 0x6755 (CRESCENTISLAND)
[15:24:47] [PASSED] 0x6756 (CRESCENTISLAND)
[15:24:47] [PASSED] 0xD74F (NOVALAKE_P)
[15:24:47] [PASSED] 0xD750 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD751 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD752 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD753 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD754 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD755 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD756 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD757 (NOVALAKE_P)
[15:24:47] [PASSED] 0xD75F (NOVALAKE_P)
[15:24:47] =============== [PASSED] check_platform_desc ===============
[15:24:47] ===================== [PASSED] xe_pci ======================
[15:24:47] ============= xe_rtp_tables_test (5 subtests) ==============
[15:24:47] ================== xe_rtp_table_gt_test  ===================
[15:24:47] [PASSED] gt_was/14011060649
[15:24:47] [PASSED] gt_was/14011059788
[15:24:47] [PASSED] gt_was/14015795083
[15:24:47] [PASSED] gt_was/16021867713
[15:24:47] [PASSED] gt_was/14019449301
[15:24:47] [PASSED] gt_was/16028005424
[15:24:47] [PASSED] gt_was/14026578760
[15:24:47] [PASSED] gt_was/1409420604
[15:24:47] [PASSED] gt_was/1408615072
[15:24:47] [PASSED] gt_was/22010523718
[15:24:47] [PASSED] gt_was/14011006942
[15:24:47] [PASSED] gt_was/14014830051
[15:24:47] [PASSED] gt_was/18018781329
[15:24:47] [PASSED] gt_was/1509235366
[15:24:47] [PASSED] gt_was/18018781329
[15:24:47] [PASSED] gt_was/16016694945
[15:24:47] [PASSED] gt_was/14018575942
[15:24:47] [PASSED] gt_was/22016670082
[15:24:47] [PASSED] gt_was/22016670082
[15:24:47] [PASSED] gt_was/14017421178
[15:24:47] [PASSED] gt_was/16025250150
[15:24:47] [PASSED] gt_was/14021871409
[15:24:47] [PASSED] gt_was/16021865536
[15:24:47] [PASSED] gt_was/14021486841
[15:24:47] [PASSED] gt_was/14025160223
[15:24:47] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[15:24:47] [PASSED] gt_was/14025635424
[15:24:47] [PASSED] gt_was/16028005424
[15:24:47] [PASSED] gt_was/15019958655
[15:24:47] ============== [PASSED] xe_rtp_table_gt_test ===============
[15:24:47] ================== xe_rtp_table_gt_test  ===================
[15:24:47] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[15:24:47] [PASSED] gt_tunings/Tuning: 32B Access Enable
[15:24:47] [PASSED] gt_tunings/Tuning: L3 cache
[15:24:47] [PASSED] gt_tunings/Tuning: L3 cache - media
[15:24:47] [PASSED] gt_tunings/Tuning: Compression Overfetch
[15:24:47] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[15:24:47] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[15:24:47] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[15:24:47] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[15:24:47] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[15:24:47] [PASSED] gt_tunings/Tuning: Stateless compression control
[15:24:47] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[15:24:47] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[15:24:47] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[15:24:47] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[15:24:47] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[15:24:47] ============== [PASSED] xe_rtp_table_gt_test ===============
[15:24:47] ================== xe_rtp_table_oob_test  ==================
[15:24:47] [PASSED] oob_was/1607983814
[15:24:47] [PASSED] oob_was/16010904313
[15:24:47] [PASSED] oob_was/18022495364
[15:24:47] [PASSED] oob_was/22012773006
[15:24:47] [PASSED] oob_was/14014475959
[15:24:47] [PASSED] oob_was/22011391025
[15:24:47] [PASSED] oob_was/22012727170
[15:24:47] [PASSED] oob_was/22012727685
[15:24:47] [PASSED] oob_was/22016596838
[15:24:47] [PASSED] oob_was/18020744125
[15:24:47] [PASSED] oob_was/1409600907
[15:24:47] [PASSED] oob_was/22014953428
[15:24:47] [PASSED] oob_was/16017236439
[15:24:47] [PASSED] oob_was/14019821291
[15:24:47] [PASSED] oob_was/14015076503
[15:24:47] [PASSED] oob_was/22016122933
[15:24:47] [PASSED] oob_was/14018913170
[15:24:47] [PASSED] oob_was/14018094691
[15:24:47] [PASSED] oob_was/18024947630
[15:24:47] [PASSED] oob_was/16022287689
[15:24:47] [PASSED] oob_was/13011645652
[15:24:47] [PASSED] oob_was/14022293748
[15:24:47] [PASSED] oob_was/22019794406
[15:24:47] [PASSED] oob_was/22019338487
[15:24:47] [PASSED] oob_was/16023588340
[15:24:47] [PASSED] oob_was/14019789679
[15:24:47] [PASSED] oob_was/14022866841
[15:24:47] [PASSED] oob_was/16021333562
[15:24:47] [PASSED] oob_was/14016712196
[15:24:47] [PASSED] oob_was/14015568240
[15:24:47] [PASSED] oob_was/18013179988
[15:24:47] [PASSED] oob_was/1508761755
[15:24:47] [PASSED] oob_was/16023105232
[15:24:47] [PASSED] oob_was/16026508708
[15:24:47] [PASSED] oob_was/14020001231
[15:24:47] [PASSED] oob_was/16023683509
[15:24:47] [PASSED] oob_was/14025515070
[15:24:47] [PASSED] oob_was/15015404425_disable
[15:24:47] [PASSED] oob_was/16026007364
[15:24:47] [PASSED] oob_was/14020316580
[15:24:47] [PASSED] oob_was/14025883347
[15:24:47] [PASSED] oob_was/16029380221
[15:24:47] [PASSED] oob_was/22022079272
[15:24:47] [PASSED] oob_was/16029897822
[15:24:47] [PASSED] oob_was/14026539277
[15:24:47] [PASSED] oob_was/14028564128
[15:24:47] [PASSED] oob_was/14027054324
[15:24:47] [PASSED] oob_was/14025941587
[15:24:47] [PASSED] oob_was/16030224309
[15:24:47] [PASSED] oob_was/14028709524
[15:24:47] [PASSED] oob_was/14028250015
[15:24:47] [PASSED] oob_was/16031259911
[15:24:47] [PASSED] oob_was/14028597154
[15:24:47] ============== [PASSED] xe_rtp_table_oob_test ==============
[15:24:47] ================ xe_rtp_table_dev_oob_test  ================
[15:24:47] [PASSED] device_oob_was/22010954014
[15:24:47] [PASSED] device_oob_was/15015404425
[15:24:47] [PASSED] device_oob_was/22019338487_display
[15:24:47] [PASSED] device_oob_was/14022085890
[15:24:47] [PASSED] device_oob_was/14026633728
[15:24:47] [PASSED] device_oob_was/14026746987
[15:24:47] [PASSED] device_oob_was/14026779378
[15:24:47] [PASSED] device_oob_was/14028586678
[15:24:47] [PASSED] device_oob_was/14028434957
[15:24:47] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[15:24:47] ========== xe_rtp_table_missing_upper_bound_test  ==========
[15:24:47] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[15:24:47] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[15:24:47] [PASSED] register_whitelist/1806527549
[15:24:47] [PASSED] register_whitelist/allow_read_ctx_timestamp
[15:24:47] [PASSED] register_whitelist/allow_read_queue_timestamp
[15:24:47] [PASSED] register_whitelist/16014440446
[15:24:47] [PASSED] register_whitelist/16017236439
[15:24:47] [PASSED] register_whitelist/16020183090
[15:24:47] [PASSED] register_whitelist/14024997852
[15:24:47] [PASSED] register_whitelist/14024997852
[15:24:47] [PASSED] register_whitelist/16032579288
[15:24:47] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[15:24:47] =============== [PASSED] xe_rtp_tables_test ================
[15:24:47] =================== xe_rtp (3 subtests) ====================
[15:24:47] =================== xe_rtp_rules_tests  ====================
[15:24:47] [PASSED] no
[15:24:47] [PASSED] yes
[15:24:47] [PASSED] no-and-no
[15:24:47] [PASSED] no-and-yes
[15:24:47] [PASSED] yes-and-no
[15:24:47] [PASSED] yes-and-yes
[15:24:47] [PASSED] no-or-no
[15:24:47] [PASSED] no-or-yes
[15:24:47] [PASSED] yes-or-no
[15:24:47] [PASSED] yes-or-yes
[15:24:47] [PASSED] no-yes-or-yes-no
[15:24:47] [PASSED] no-yes-or-yes-yes
[15:24:47] [PASSED] yes-yes-or-no-yes
[15:24:47] [PASSED] yes-yes-or-yes-yes
[15:24:47] [PASSED] no-no-or-yes-or-no
[15:24:47] [PASSED] or
[15:24:47] [PASSED] or-yes
[15:24:47] [PASSED] or-no
[15:24:47] [PASSED] yes-or
[15:24:47] [PASSED] no-or
[15:24:47] [PASSED] no-or-or-yes
[15:24:47] [PASSED] yes-or-or-no
[15:24:47] [PASSED] no-or-or-no
[15:24:47] [PASSED] missing-context-engine-class
[15:24:47] [PASSED] missing-context-engine-class-or-yes
[15:24:47] [PASSED] missing-context-engine-class-or-or-yes
[15:24:47] =============== [PASSED] xe_rtp_rules_tests ================
[15:24:47] =============== xe_rtp_process_to_sr_tests  ================
[15:24:47] [PASSED] coalesce-same-reg
[15:24:47] [PASSED] coalesce-same-reg-literal-and-func
[15:24:47] [PASSED] no-match-no-add
[15:24:47] [PASSED] two-regs-two-entries
[15:24:47] [PASSED] clr-one-set-other
[15:24:47] [PASSED] set-field
[15:24:47] [PASSED] conflict-duplicate
[15:24:47] [PASSED] conflict-not-disjoint
[15:24:47] [PASSED] conflict-not-disjoint-literal-and-func
[15:24:47] [PASSED] conflict-reg-type
[15:24:47] [PASSED] bad-mcr-reg-forced-to-regular
[15:24:47] [PASSED] bad-regular-reg-forced-to-mcr
[15:24:47] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[15:24:47] ================== xe_rtp_process_tests  ===================
[15:24:47] [PASSED] active1
[15:24:47] [PASSED] active2
[15:24:47] [PASSED] active-inactive
[15:24:47] [PASSED] inactive-active
[15:24:47] [PASSED] inactive-active-inactive
[15:24:47] [PASSED] inactive-inactive-inactive
[15:24:47] ============== [PASSED] xe_rtp_process_tests ===============
[15:24:47] ===================== [PASSED] xe_rtp ======================
[15:24:47] ==================== xe_wa (1 subtest) =====================
[15:24:47] ======================== xe_wa_gt  =========================
[15:24:47] [PASSED] TIGERLAKE B0
[15:24:47] [PASSED] DG1 A0
[15:24:47] [PASSED] DG1 B0
[15:24:47] [PASSED] ALDERLAKE_S A0
[15:24:47] [PASSED] ALDERLAKE_S B0
[15:24:47] [PASSED] ALDERLAKE_S C0
[15:24:47] [PASSED] ALDERLAKE_S D0
[15:24:47] [PASSED] ALDERLAKE_P A0
[15:24:47] [PASSED] ALDERLAKE_P B0
[15:24:47] [PASSED] ALDERLAKE_P C0
[15:24:47] [PASSED] ALDERLAKE_S RPLS D0
[15:24:47] [PASSED] ALDERLAKE_P RPLU E0
[15:24:47] [PASSED] DG2 G10 C0
[15:24:47] [PASSED] DG2 G11 B1
[15:24:47] [PASSED] DG2 G12 A1
[15:24:47] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[15:24:47] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[15:24:47] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[15:24:47] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[15:24:47] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[15:24:47] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[15:24:47] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[15:24:47] ==================== [PASSED] xe_wa_gt =====================
[15:24:47] ====================== [PASSED] xe_wa ======================
[15:24:47] ============================================================
[15:24:47] Testing complete. Ran 898 tests: passed: 869, skipped: 29
[15:24:47] Elapsed time: 42.077s total, 2.579s configuring, 38.732s building, 0.722s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[15:24:47] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:24:50] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:25:16] Starting KUnit Kernel (1/1)...
[15:25:16] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:25:16] ============ drm_test_pick_cmdline (2 subtests) ============
[15:25:16] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[15:25:16] =============== drm_test_pick_cmdline_named  ===============
[15:25:16] [PASSED] NTSC
[15:25:16] [PASSED] NTSC-J
[15:25:16] [PASSED] PAL
[15:25:16] [PASSED] PAL-M
[15:25:16] =========== [PASSED] drm_test_pick_cmdline_named ===========
[15:25:16] ============== [PASSED] drm_test_pick_cmdline ==============
[15:25:16] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[15:25:16] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[15:25:16] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[15:25:16] =========== drm_validate_clone_mode (2 subtests) ===========
[15:25:16] ============== drm_test_check_in_clone_mode  ===============
[15:25:16] [PASSED] in_clone_mode
[15:25:16] [PASSED] not_in_clone_mode
[15:25:16] ========== [PASSED] drm_test_check_in_clone_mode ===========
[15:25:16] =============== drm_test_check_valid_clones  ===============
[15:25:16] [PASSED] not_in_clone_mode
[15:25:16] [PASSED] valid_clone
[15:25:16] [PASSED] invalid_clone
[15:25:16] =========== [PASSED] drm_test_check_valid_clones ===========
[15:25:16] ============= [PASSED] drm_validate_clone_mode =============
[15:25:16] ============= drm_validate_modeset (1 subtest) =============
[15:25:16] [PASSED] drm_test_check_connector_changed_modeset
[15:25:16] ============== [PASSED] drm_validate_modeset ===============
[15:25:16] ====== drm_test_bridge_get_current_state (1 subtest) =======
[15:25:16] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[15:25:16] ======== [PASSED] drm_test_bridge_get_current_state ========
[15:25:16] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[15:25:16] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[15:25:16] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[15:25:16] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[15:25:16] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[15:25:16] ============== drm_bridge_alloc (2 subtests) ===============
[15:25:16] [PASSED] drm_test_drm_bridge_alloc_basic
[15:25:16] [PASSED] drm_test_drm_bridge_alloc_get_put
[15:25:16] ================ [PASSED] drm_bridge_alloc =================
[15:25:16] ============= drm_bridge_bus_fmt (5 subtests) ==============
[15:25:16] [PASSED] drm_test_bridge_rgb_yuv_rgb
[15:25:16] [PASSED] drm_test_bridge_must_convert_to_yuv444
[15:25:16] [PASSED] drm_test_bridge_hdmi_auto_rgb
[15:25:16] [PASSED] drm_test_bridge_auto_first
[15:25:16] [PASSED] drm_test_bridge_rgb_yuv_no_path
[15:25:16] =============== [PASSED] drm_bridge_bus_fmt ================
[15:25:16] ============= drm_cmdline_parser (40 subtests) =============
[15:25:16] [PASSED] drm_test_cmdline_force_d_only
[15:25:16] [PASSED] drm_test_cmdline_force_D_only_dvi
[15:25:16] [PASSED] drm_test_cmdline_force_D_only_hdmi
[15:25:16] [PASSED] drm_test_cmdline_force_D_only_not_digital
[15:25:16] [PASSED] drm_test_cmdline_force_e_only
[15:25:16] [PASSED] drm_test_cmdline_res
[15:25:16] [PASSED] drm_test_cmdline_res_vesa
[15:25:16] [PASSED] drm_test_cmdline_res_vesa_rblank
[15:25:16] [PASSED] drm_test_cmdline_res_rblank
[15:25:16] [PASSED] drm_test_cmdline_res_bpp
[15:25:16] [PASSED] drm_test_cmdline_res_refresh
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[15:25:16] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[15:25:16] [PASSED] drm_test_cmdline_res_margins_force_on
[15:25:16] [PASSED] drm_test_cmdline_res_vesa_margins
[15:25:16] [PASSED] drm_test_cmdline_name
[15:25:16] [PASSED] drm_test_cmdline_name_bpp
[15:25:16] [PASSED] drm_test_cmdline_name_option
[15:25:16] [PASSED] drm_test_cmdline_name_bpp_option
[15:25:16] [PASSED] drm_test_cmdline_rotate_0
[15:25:16] [PASSED] drm_test_cmdline_rotate_90
[15:25:16] [PASSED] drm_test_cmdline_rotate_180
[15:25:16] [PASSED] drm_test_cmdline_rotate_270
[15:25:16] [PASSED] drm_test_cmdline_hmirror
[15:25:16] [PASSED] drm_test_cmdline_vmirror
[15:25:16] [PASSED] drm_test_cmdline_margin_options
[15:25:16] [PASSED] drm_test_cmdline_multiple_options
[15:25:16] [PASSED] drm_test_cmdline_bpp_extra_and_option
[15:25:16] [PASSED] drm_test_cmdline_extra_and_option
[15:25:16] [PASSED] drm_test_cmdline_freestanding_options
[15:25:16] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[15:25:16] [PASSED] drm_test_cmdline_panel_orientation
[15:25:16] ================ drm_test_cmdline_invalid  =================
[15:25:16] [PASSED] margin_only
[15:25:16] [PASSED] interlace_only
[15:25:16] [PASSED] res_missing_x
[15:25:16] [PASSED] res_missing_y
[15:25:16] [PASSED] res_bad_y
[15:25:16] [PASSED] res_missing_y_bpp
[15:25:16] [PASSED] res_bad_bpp
[15:25:16] [PASSED] res_bad_refresh
[15:25:16] [PASSED] res_bpp_refresh_force_on_off
[15:25:16] [PASSED] res_invalid_mode
[15:25:16] [PASSED] res_bpp_wrong_place_mode
[15:25:16] [PASSED] name_bpp_refresh
[15:25:16] [PASSED] name_refresh
[15:25:16] [PASSED] name_refresh_wrong_mode
[15:25:16] [PASSED] name_refresh_invalid_mode
[15:25:16] [PASSED] rotate_multiple
[15:25:16] [PASSED] rotate_invalid_val
[15:25:16] [PASSED] rotate_truncated
[15:25:16] [PASSED] invalid_option
[15:25:16] [PASSED] invalid_tv_option
[15:25:16] [PASSED] truncated_tv_option
[15:25:16] ============ [PASSED] drm_test_cmdline_invalid =============
[15:25:16] =============== drm_test_cmdline_tv_options  ===============
[15:25:16] [PASSED] NTSC
[15:25:16] [PASSED] NTSC_443
[15:25:16] [PASSED] NTSC_J
[15:25:16] [PASSED] PAL
[15:25:16] [PASSED] PAL_M
[15:25:16] [PASSED] PAL_N
[15:25:16] [PASSED] SECAM
[15:25:16] [PASSED] MONO_525
[15:25:16] [PASSED] MONO_625
[15:25:16] =========== [PASSED] drm_test_cmdline_tv_options ===========
[15:25:16] =============== [PASSED] drm_cmdline_parser ================
[15:25:16] ========== drmm_connector_hdmi_init (20 subtests) ==========
[15:25:16] [PASSED] drm_test_connector_hdmi_init_valid
[15:25:16] [PASSED] drm_test_connector_hdmi_init_bpc_8
[15:25:16] [PASSED] drm_test_connector_hdmi_init_bpc_10
[15:25:16] [PASSED] drm_test_connector_hdmi_init_bpc_12
[15:25:16] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[15:25:16] [PASSED] drm_test_connector_hdmi_init_bpc_null
[15:25:16] [PASSED] drm_test_connector_hdmi_init_formats_empty
[15:25:16] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[15:25:16] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[15:25:16] [PASSED] supported_formats=0x9 yuv420_allowed=1
[15:25:16] [PASSED] supported_formats=0x9 yuv420_allowed=0
[15:25:16] [PASSED] supported_formats=0x5 yuv420_allowed=1
[15:25:16] [PASSED] supported_formats=0x5 yuv420_allowed=0
[15:25:16] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[15:25:16] [PASSED] drm_test_connector_hdmi_init_null_ddc
[15:25:16] [PASSED] drm_test_connector_hdmi_init_null_product
[15:25:16] [PASSED] drm_test_connector_hdmi_init_null_vendor
[15:25:16] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[15:25:16] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[15:25:16] [PASSED] drm_test_connector_hdmi_init_product_valid
[15:25:16] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[15:25:16] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[15:25:16] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[15:25:16] ========= drm_test_connector_hdmi_init_type_valid  =========
[15:25:16] [PASSED] HDMI-A
[15:25:16] [PASSED] HDMI-B
[15:25:16] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[15:25:16] ======== drm_test_connector_hdmi_init_type_invalid  ========
[15:25:16] [PASSED] Unknown
[15:25:16] [PASSED] VGA
[15:25:16] [PASSED] DVI-I
[15:25:16] [PASSED] DVI-D
[15:25:16] [PASSED] DVI-A
[15:25:16] [PASSED] Composite
[15:25:16] [PASSED] SVIDEO
[15:25:16] [PASSED] LVDS
[15:25:16] [PASSED] Component
[15:25:16] [PASSED] DIN
[15:25:16] [PASSED] DP
[15:25:16] [PASSED] TV
[15:25:16] [PASSED] eDP
[15:25:16] [PASSED] Virtual
[15:25:16] [PASSED] DSI
[15:25:16] [PASSED] DPI
[15:25:16] [PASSED] Writeback
[15:25:16] [PASSED] SPI
[15:25:16] [PASSED] USB
[15:25:16] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[15:25:16] ============ [PASSED] drmm_connector_hdmi_init =============
[15:25:16] ============= drmm_connector_init (3 subtests) =============
[15:25:16] [PASSED] drm_test_drmm_connector_init
[15:25:16] [PASSED] drm_test_drmm_connector_init_null_ddc
[15:25:16] ========= drm_test_drmm_connector_init_type_valid  =========
[15:25:16] [PASSED] Unknown
[15:25:16] [PASSED] VGA
[15:25:16] [PASSED] DVI-I
[15:25:16] [PASSED] DVI-D
[15:25:16] [PASSED] DVI-A
[15:25:16] [PASSED] Composite
[15:25:16] [PASSED] SVIDEO
[15:25:16] [PASSED] LVDS
[15:25:16] [PASSED] Component
[15:25:16] [PASSED] DIN
[15:25:16] [PASSED] DP
[15:25:16] [PASSED] HDMI-A
[15:25:16] [PASSED] HDMI-B
[15:25:16] [PASSED] TV
[15:25:16] [PASSED] eDP
[15:25:16] [PASSED] Virtual
[15:25:16] [PASSED] DSI
[15:25:16] [PASSED] DPI
[15:25:16] [PASSED] Writeback
[15:25:16] [PASSED] SPI
[15:25:16] [PASSED] USB
[15:25:16] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[15:25:16] =============== [PASSED] drmm_connector_init ===============
[15:25:16] ========= drm_connector_dynamic_init (6 subtests) ==========
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_init
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_init_properties
[15:25:16] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[15:25:16] [PASSED] Unknown
[15:25:16] [PASSED] VGA
[15:25:16] [PASSED] DVI-I
[15:25:16] [PASSED] DVI-D
[15:25:16] [PASSED] DVI-A
[15:25:16] [PASSED] Composite
[15:25:16] [PASSED] SVIDEO
[15:25:16] [PASSED] LVDS
[15:25:16] [PASSED] Component
[15:25:16] [PASSED] DIN
[15:25:16] [PASSED] DP
[15:25:16] [PASSED] HDMI-A
[15:25:16] [PASSED] HDMI-B
[15:25:16] [PASSED] TV
[15:25:16] [PASSED] eDP
[15:25:16] [PASSED] Virtual
[15:25:16] [PASSED] DSI
[15:25:16] [PASSED] DPI
[15:25:16] [PASSED] Writeback
[15:25:16] [PASSED] SPI
[15:25:16] [PASSED] USB
[15:25:16] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[15:25:16] ======== drm_test_drm_connector_dynamic_init_name  =========
[15:25:16] [PASSED] Unknown
[15:25:16] [PASSED] VGA
[15:25:16] [PASSED] DVI-I
[15:25:16] [PASSED] DVI-D
[15:25:16] [PASSED] DVI-A
[15:25:16] [PASSED] Composite
[15:25:16] [PASSED] SVIDEO
[15:25:16] [PASSED] LVDS
[15:25:16] [PASSED] Component
[15:25:16] [PASSED] DIN
[15:25:16] [PASSED] DP
[15:25:16] [PASSED] HDMI-A
[15:25:16] [PASSED] HDMI-B
[15:25:16] [PASSED] TV
[15:25:16] [PASSED] eDP
[15:25:16] [PASSED] Virtual
[15:25:16] [PASSED] DSI
[15:25:16] [PASSED] DPI
[15:25:16] [PASSED] Writeback
[15:25:16] [PASSED] SPI
[15:25:16] [PASSED] USB
[15:25:16] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[15:25:16] =========== [PASSED] drm_connector_dynamic_init ============
[15:25:16] ==== drm_connector_dynamic_register_early (4 subtests) =====
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[15:25:16] ====== [PASSED] drm_connector_dynamic_register_early =======
[15:25:16] ======= drm_connector_dynamic_register (7 subtests) ========
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[15:25:16] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[15:25:16] ========= [PASSED] drm_connector_dynamic_register ==========
[15:25:16] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[15:25:16] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[15:25:16] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[15:25:16] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[15:25:16] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[15:25:16] ========== drm_test_get_tv_mode_from_name_valid  ===========
[15:25:16] [PASSED] NTSC
[15:25:16] [PASSED] NTSC-443
[15:25:16] [PASSED] NTSC-J
[15:25:16] [PASSED] PAL
[15:25:16] [PASSED] PAL-M
[15:25:16] [PASSED] PAL-N
[15:25:16] [PASSED] SECAM
[15:25:16] [PASSED] Mono
[15:25:16] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[15:25:16] [PASSED] drm_test_get_tv_mode_from_name_truncated
[15:25:16] ============ [PASSED] drm_get_tv_mode_from_name ============
[15:25:16] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[15:25:16] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[15:25:16] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[15:25:16] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[15:25:16] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[15:25:16] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[15:25:16] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[15:25:16] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[15:25:16] [PASSED] VIC 96
[15:25:16] [PASSED] VIC 97
[15:25:16] [PASSED] VIC 101
[15:25:16] [PASSED] VIC 102
[15:25:16] [PASSED] VIC 106
[15:25:16] [PASSED] VIC 107
[15:25:16] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[15:25:16] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[15:25:16] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[15:25:16] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[15:25:16] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[15:25:16] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[15:25:16] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[15:25:16] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[15:25:16] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[15:25:16] [PASSED] Automatic
[15:25:16] [PASSED] Full
[15:25:16] [PASSED] Limited 16:235
[15:25:16] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[15:25:16] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[15:25:16] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[15:25:16] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[15:25:16] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[15:25:16] [PASSED] RGB
[15:25:16] [PASSED] YUV 4:2:0
[15:25:16] [PASSED] YUV 4:2:2
[15:25:16] [PASSED] YUV 4:4:4
[15:25:16] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[15:25:16] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[15:25:16] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[15:25:16] ============= drm_damage_helper (21 subtests) ==============
[15:25:16] [PASSED] drm_test_damage_iter_no_damage
[15:25:16] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[15:25:16] [PASSED] drm_test_damage_iter_no_damage_src_moved
[15:25:16] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[15:25:16] [PASSED] drm_test_damage_iter_no_damage_not_visible
[15:25:16] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[15:25:16] [PASSED] drm_test_damage_iter_no_damage_no_fb
[15:25:16] [PASSED] drm_test_damage_iter_simple_damage
[15:25:16] [PASSED] drm_test_damage_iter_single_damage
[15:25:16] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[15:25:16] [PASSED] drm_test_damage_iter_single_damage_outside_src
[15:25:16] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[15:25:16] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[15:25:16] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[15:25:16] [PASSED] drm_test_damage_iter_single_damage_src_moved
[15:25:16] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[15:25:16] [PASSED] drm_test_damage_iter_damage
[15:25:16] [PASSED] drm_test_damage_iter_damage_one_intersect
[15:25:16] [PASSED] drm_test_damage_iter_damage_one_outside
[15:25:16] [PASSED] drm_test_damage_iter_damage_src_moved
[15:25:16] [PASSED] drm_test_damage_iter_damage_not_visible
[15:25:16] ================ [PASSED] drm_damage_helper ================
[15:25:16] ============== drm_dp_mst_helper (3 subtests) ==============
[15:25:16] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[15:25:16] [PASSED] Clock 154000 BPP 30 DSC disabled
[15:25:16] [PASSED] Clock 234000 BPP 30 DSC disabled
[15:25:16] [PASSED] Clock 297000 BPP 24 DSC disabled
[15:25:16] [PASSED] Clock 332880 BPP 24 DSC enabled
[15:25:16] [PASSED] Clock 324540 BPP 24 DSC enabled
[15:25:16] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[15:25:16] ============== drm_test_dp_mst_calc_pbn_div  ===============
[15:25:16] [PASSED] Link rate 2000000 lane count 4
[15:25:16] [PASSED] Link rate 2000000 lane count 2
[15:25:16] [PASSED] Link rate 2000000 lane count 1
[15:25:16] [PASSED] Link rate 1350000 lane count 4
[15:25:16] [PASSED] Link rate 1350000 lane count 2
[15:25:16] [PASSED] Link rate 1350000 lane count 1
[15:25:16] [PASSED] Link rate 1000000 lane count 4
[15:25:16] [PASSED] Link rate 1000000 lane count 2
[15:25:16] [PASSED] Link rate 1000000 lane count 1
[15:25:16] [PASSED] Link rate 810000 lane count 4
[15:25:16] [PASSED] Link rate 810000 lane count 2
[15:25:16] [PASSED] Link rate 810000 lane count 1
[15:25:16] [PASSED] Link rate 540000 lane count 4
[15:25:16] [PASSED] Link rate 540000 lane count 2
[15:25:16] [PASSED] Link rate 540000 lane count 1
[15:25:16] [PASSED] Link rate 270000 lane count 4
[15:25:16] [PASSED] Link rate 270000 lane count 2
[15:25:16] [PASSED] Link rate 270000 lane count 1
[15:25:16] [PASSED] Link rate 162000 lane count 4
[15:25:16] [PASSED] Link rate 162000 lane count 2
[15:25:16] [PASSED] Link rate 162000 lane count 1
[15:25:16] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[15:25:16] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[15:25:16] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[15:25:16] [PASSED] DP_POWER_UP_PHY with port number
[15:25:16] [PASSED] DP_POWER_DOWN_PHY with port number
[15:25:16] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[15:25:16] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[15:25:16] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[15:25:16] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[15:25:16] [PASSED] DP_QUERY_PAYLOAD with port number
[15:25:16] [PASSED] DP_QUERY_PAYLOAD with VCPI
[15:25:16] [PASSED] DP_REMOTE_DPCD_READ with port number
[15:25:16] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[15:25:16] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[15:25:16] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[15:25:16] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[15:25:16] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[15:25:16] [PASSED] DP_REMOTE_I2C_READ with port number
[15:25:16] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[15:25:16] [PASSED] DP_REMOTE_I2C_READ with transactions array
[15:25:16] [PASSED] DP_REMOTE_I2C_WRITE with port number
[15:25:16] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[15:25:16] [PASSED] DP_REMOTE_I2C_WRITE with data array
[15:25:16] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[15:25:16] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[15:25:16] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[15:25:16] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[15:25:16] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[15:25:16] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[15:25:16] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[15:25:16] ================ [PASSED] drm_dp_mst_helper ================
[15:25:16] ================== drm_exec (7 subtests) ===================
[15:25:16] [PASSED] sanitycheck
[15:25:16] [PASSED] test_lock
[15:25:16] [PASSED] test_lock_unlock
[15:25:16] [PASSED] test_duplicates
[15:25:16] [PASSED] test_prepare
[15:25:16] [PASSED] test_prepare_array
[15:25:16] [PASSED] test_multiple_loops
[15:25:16] ==================== [PASSED] drm_exec =====================
[15:25:16] =========== drm_format_helper_test (17 subtests) ===========
[15:25:16] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[15:25:16] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[15:25:16] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[15:25:16] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[15:25:16] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[15:25:16] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[15:25:16] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[15:25:16] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[15:25:16] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[15:25:16] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[15:25:16] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[15:25:16] ============== drm_test_fb_xrgb8888_to_mono  ===============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[15:25:16] ==================== drm_test_fb_swab  =====================
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ================ [PASSED] drm_test_fb_swab =================
[15:25:16] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[15:25:16] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[15:25:16] [PASSED] single_pixel_source_buffer
[15:25:16] [PASSED] single_pixel_clip_rectangle
[15:25:16] [PASSED] well_known_colors
[15:25:16] [PASSED] destination_pitch
[15:25:16] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[15:25:16] ================= drm_test_fb_clip_offset  =================
[15:25:16] [PASSED] pass through
[15:25:16] [PASSED] horizontal offset
[15:25:16] [PASSED] vertical offset
[15:25:16] [PASSED] horizontal and vertical offset
[15:25:16] [PASSED] horizontal offset (custom pitch)
[15:25:16] [PASSED] vertical offset (custom pitch)
[15:25:16] [PASSED] horizontal and vertical offset (custom pitch)
[15:25:16] ============= [PASSED] drm_test_fb_clip_offset =============
[15:25:16] =================== drm_test_fb_memcpy  ====================
[15:25:16] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[15:25:16] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[15:25:16] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[15:25:16] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[15:25:16] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[15:25:16] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[15:25:16] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[15:25:16] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[15:25:16] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[15:25:16] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[15:25:16] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[15:25:16] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[15:25:16] =============== [PASSED] drm_test_fb_memcpy ================
[15:25:16] ============= [PASSED] drm_format_helper_test ==============
[15:25:16] ================= drm_format (18 subtests) =================
[15:25:16] [PASSED] drm_test_format_block_width_invalid
[15:25:16] [PASSED] drm_test_format_block_width_one_plane
[15:25:16] [PASSED] drm_test_format_block_width_two_plane
[15:25:16] [PASSED] drm_test_format_block_width_three_plane
[15:25:16] [PASSED] drm_test_format_block_width_tiled
[15:25:16] [PASSED] drm_test_format_block_height_invalid
[15:25:16] [PASSED] drm_test_format_block_height_one_plane
[15:25:16] [PASSED] drm_test_format_block_height_two_plane
[15:25:16] [PASSED] drm_test_format_block_height_three_plane
[15:25:16] [PASSED] drm_test_format_block_height_tiled
[15:25:16] [PASSED] drm_test_format_min_pitch_invalid
[15:25:16] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[15:25:16] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[15:25:16] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[15:25:16] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[15:25:16] [PASSED] drm_test_format_min_pitch_two_plane
[15:25:16] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[15:25:16] [PASSED] drm_test_format_min_pitch_tiled
[15:25:16] =================== [PASSED] drm_format ====================
[15:25:16] ============== drm_framebuffer (10 subtests) ===============
[15:25:16] ========== drm_test_framebuffer_check_src_coords  ==========
[15:25:16] [PASSED] Success: source fits into fb
[15:25:16] [PASSED] Fail: overflowing fb with x-axis coordinate
[15:25:16] [PASSED] Fail: overflowing fb with y-axis coordinate
[15:25:16] [PASSED] Fail: overflowing fb with source width
[15:25:16] [PASSED] Fail: overflowing fb with source height
[15:25:16] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[15:25:16] [PASSED] drm_test_framebuffer_cleanup
[15:25:16] =============== drm_test_framebuffer_create  ===============
[15:25:16] [PASSED] ABGR8888 normal sizes
[15:25:16] [PASSED] ABGR8888 max sizes
[15:25:16] [PASSED] ABGR8888 pitch greater than min required
[15:25:16] [PASSED] ABGR8888 pitch less than min required
[15:25:16] [PASSED] ABGR8888 Invalid width
[15:25:16] [PASSED] ABGR8888 Invalid buffer handle
[15:25:16] [PASSED] No pixel format
[15:25:16] [PASSED] ABGR8888 Width 0
[15:25:16] [PASSED] ABGR8888 Height 0
[15:25:16] [PASSED] ABGR8888 Out of bound height * pitch combination
[15:25:16] [PASSED] ABGR8888 Large buffer offset
[15:25:16] [PASSED] ABGR8888 Buffer offset for inexistent plane
[15:25:16] [PASSED] ABGR8888 Invalid flag
[15:25:16] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[15:25:16] [PASSED] ABGR8888 Valid buffer modifier
[15:25:16] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[15:25:16] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[15:25:16] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[15:25:16] [PASSED] NV12 Normal sizes
[15:25:16] [PASSED] NV12 Max sizes
[15:25:16] [PASSED] NV12 Invalid pitch
[15:25:16] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[15:25:16] [PASSED] NV12 different  modifier per-plane
[15:25:16] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[15:25:16] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[15:25:16] [PASSED] NV12 Modifier for inexistent plane
[15:25:16] [PASSED] NV12 Handle for inexistent plane
[15:25:16] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[15:25:16] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[15:25:16] [PASSED] YVU420 Normal sizes
[15:25:16] [PASSED] YVU420 Max sizes
[15:25:16] [PASSED] YVU420 Invalid pitch
[15:25:16] [PASSED] YVU420 Different pitches
[15:25:16] [PASSED] YVU420 Different buffer offsets/pitches
[15:25:16] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[15:25:16] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[15:25:16] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[15:25:16] [PASSED] YVU420 Valid modifier
[15:25:16] [PASSED] YVU420 Different modifiers per plane
[15:25:16] [PASSED] YVU420 Modifier for inexistent plane
[15:25:16] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[15:25:16] [PASSED] X0L2 Normal sizes
[15:25:16] [PASSED] X0L2 Max sizes
[15:25:16] [PASSED] X0L2 Invalid pitch
[15:25:16] [PASSED] X0L2 Pitch greater than minimum required
[15:25:16] [PASSED] X0L2 Handle for inexistent plane
[15:25:16] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[15:25:16] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[15:25:16] [PASSED] X0L2 Valid modifier
[15:25:16] [PASSED] X0L2 Modifier for inexistent plane
[15:25:16] =========== [PASSED] drm_test_framebuffer_create ===========
[15:25:16] [PASSED] drm_test_framebuffer_free
[15:25:16] [PASSED] drm_test_framebuffer_init
[15:25:16] [PASSED] drm_test_framebuffer_init_bad_format
[15:25:16] [PASSED] drm_test_framebuffer_init_dev_mismatch
[15:25:16] [PASSED] drm_test_framebuffer_lookup
[15:25:16] [PASSED] drm_test_framebuffer_lookup_inexistent
[15:25:16] [PASSED] drm_test_framebuffer_modifiers_not_supported
[15:25:16] ================= [PASSED] drm_framebuffer =================
[15:25:16] ================ drm_gem_shmem (8 subtests) ================
[15:25:16] [PASSED] drm_gem_shmem_test_obj_create
[15:25:16] [PASSED] drm_gem_shmem_test_obj_create_private
[15:25:16] [PASSED] drm_gem_shmem_test_pin_pages
[15:25:16] [PASSED] drm_gem_shmem_test_vmap
[15:25:16] [PASSED] drm_gem_shmem_test_get_sg_table
[15:25:16] [PASSED] drm_gem_shmem_test_get_pages_sgt
[15:25:16] [PASSED] drm_gem_shmem_test_madvise
[15:25:16] [PASSED] drm_gem_shmem_test_purge
[15:25:16] ================== [PASSED] drm_gem_shmem ==================
[15:25:16] === drm_atomic_helper_connector_hdmi_check (29 subtests) ===
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[15:25:16] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[15:25:16] [PASSED] Automatic
[15:25:16] [PASSED] Full
[15:25:16] [PASSED] Limited 16:235
[15:25:16] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[15:25:16] [PASSED] drm_test_check_disable_connector
[15:25:16] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[15:25:16] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[15:25:16] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[15:25:16] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[15:25:16] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[15:25:16] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[15:25:16] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[15:25:16] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[15:25:16] [PASSED] drm_test_check_output_bpc_dvi
[15:25:16] [PASSED] drm_test_check_output_bpc_format_vic_1
[15:25:16] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[15:25:16] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[15:25:16] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[15:25:16] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[15:25:16] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[15:25:16] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[15:25:16] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[15:25:16] ============ drm_test_check_hdmi_color_format  =============
[15:25:16] [PASSED] AUTO -> RGB
[15:25:16] [PASSED] YCBCR422 -> YUV422
[15:25:16] [PASSED] YCBCR420 -> YUV420
[15:25:16] [PASSED] YCBCR444 -> YUV444
[15:25:16] [PASSED] RGB -> RGB
[15:25:16] ======== [PASSED] drm_test_check_hdmi_color_format =========
[15:25:16] ======== drm_test_check_hdmi_color_format_420_only  ========
[15:25:16] [PASSED] RGB should fail
[15:25:16] [PASSED] YUV444 should fail
[15:25:16] [PASSED] YUV422 should fail
[15:25:16] [PASSED] YUV420 should work
[15:25:16] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[15:25:16] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[15:25:16] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[15:25:16] [PASSED] drm_test_check_broadcast_rgb_value
[15:25:16] [PASSED] drm_test_check_bpc_8_value
[15:25:16] [PASSED] drm_test_check_bpc_10_value
[15:25:16] [PASSED] drm_test_check_bpc_12_value
[15:25:16] [PASSED] drm_test_check_format_value
[15:25:16] [PASSED] drm_test_check_tmds_char_value
[15:25:16] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[15:25:16] = drm_atomic_helper_connector_hdmi_mode_valid (7 subtests) =
[15:25:16] [PASSED] drm_test_check_mode_valid
[15:25:16] [PASSED] drm_test_check_mode_valid_reject
[15:25:16] [PASSED] drm_test_check_mode_valid_reject_rate
[15:25:16] [PASSED] drm_test_check_mode_valid_reject_max_clock
[15:25:16] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[15:25:16] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[15:25:16] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[15:25:16] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[15:25:16] = drm_atomic_helper_connector_hdmi_infoframes (5 subtests) =
[15:25:16] [PASSED] drm_test_check_infoframes
[15:25:16] [PASSED] drm_test_check_reject_avi_infoframe
[15:25:16] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[15:25:16] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[15:25:16] [PASSED] drm_test_check_reject_audio_infoframe
[15:25:16] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[15:25:16] ================= drm_managed (2 subtests) =================
[15:25:16] [PASSED] drm_test_managed_release_action
[15:25:16] [PASSED] drm_test_managed_run_action
[15:25:16] =================== [PASSED] drm_managed ===================
[15:25:16] =================== drm_mm (6 subtests) ====================
[15:25:16] [PASSED] drm_test_mm_init
[15:25:16] [PASSED] drm_test_mm_debug
[15:25:16] [PASSED] drm_test_mm_align32
[15:25:16] [PASSED] drm_test_mm_align64
[15:25:16] [PASSED] drm_test_mm_lowest
[15:25:16] [PASSED] drm_test_mm_highest
[15:25:16] ===================== [PASSED] drm_mm ======================
[15:25:16] ============= drm_modes_analog_tv (5 subtests) =============
[15:25:16] [PASSED] drm_test_modes_analog_tv_mono_576i
[15:25:16] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[15:25:16] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[15:25:16] [PASSED] drm_test_modes_analog_tv_pal_576i
[15:25:16] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[15:25:16] =============== [PASSED] drm_modes_analog_tv ===============
[15:25:16] ============== drm_panic_helper (3 subtests) ===============
[15:25:16] ============= drm_test_panic_screen_user_map  ==============
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:25:16] ========= [PASSED] drm_test_panic_screen_user_map ==========
[15:25:16] ============= drm_test_panic_screen_user_page  =============
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:25:16] ========= [PASSED] drm_test_panic_screen_user_page =========
[15:25:16] ========== drm_test_panic_screen_user_set_pixel  ===========
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:25:16] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:25:16] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:25:16] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[15:25:16] ================ [PASSED] drm_panic_helper =================
[15:25:16] ============== drm_plane_helper (2 subtests) ===============
[15:25:16] =============== drm_test_check_plane_state  ================
[15:25:16] [PASSED] clipping_simple
[15:25:16] [PASSED] clipping_rotate_reflect
[15:25:16] [PASSED] positioning_simple
[15:25:16] [PASSED] upscaling
[15:25:16] [PASSED] downscaling
[15:25:16] [PASSED] rounding1
[15:25:16] [PASSED] rounding2
[15:25:16] [PASSED] rounding3
[15:25:16] [PASSED] rounding4
[15:25:16] =========== [PASSED] drm_test_check_plane_state ============
[15:25:16] =========== drm_test_check_invalid_plane_state  ============
[15:25:16] [PASSED] positioning_invalid
[15:25:16] [PASSED] upscaling_invalid
[15:25:16] [PASSED] downscaling_invalid
[15:25:16] ======= [PASSED] drm_test_check_invalid_plane_state ========
[15:25:16] ================ [PASSED] drm_plane_helper =================
[15:25:16] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[15:25:16] ====== drm_test_connector_helper_tv_get_modes_check  =======
[15:25:16] [PASSED] None
[15:25:16] [PASSED] PAL
[15:25:16] [PASSED] NTSC
[15:25:16] [PASSED] Both, NTSC Default
[15:25:16] [PASSED] Both, PAL Default
[15:25:16] [PASSED] Both, NTSC Default, with PAL on command-line
[15:25:16] [PASSED] Both, PAL Default, with NTSC on command-line
[15:25:16] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[15:25:16] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[15:25:16] ================== drm_rect (10 subtests) ==================
[15:25:16] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[15:25:16] [PASSED] drm_test_rect_clip_scaled_not_clipped
[15:25:16] [PASSED] drm_test_rect_clip_scaled_clipped
[15:25:16] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[15:25:16] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[15:25:16] ================= drm_test_rect_intersect  =================
[15:25:16] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[15:25:16] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[15:25:16] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[15:25:16] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[15:25:16] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[15:25:16] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[15:25:16] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[15:25:16] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[15:25:16] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[15:25:16] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[15:25:16] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[15:25:16] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[15:25:16] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[15:25:16] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[15:25:16] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[15:25:16] ============= [PASSED] drm_test_rect_intersect =============
[15:25:16] ================ drm_test_rect_calc_hscale  ================
[15:25:16] [PASSED] normal use
[15:25:16] [PASSED] out of max range
[15:25:16] [PASSED] out of min range
[15:25:16] [PASSED] zero dst
[15:25:16] [PASSED] negative src
[15:25:16] [PASSED] negative dst
[15:25:16] ============ [PASSED] drm_test_rect_calc_hscale ============
[15:25:16] ================ drm_test_rect_calc_vscale  ================
[15:25:16] [PASSED] normal use
[15:25:16] [PASSED] out of max range
[15:25:16] [PASSED] out of min range
[15:25:16] [PASSED] zero dst
[15:25:16] [PASSED] negative src
[15:25:16] [PASSED] negative dst
[15:25:16] ============ [PASSED] drm_test_rect_calc_vscale ============
[15:25:16] ================== drm_test_rect_rotate  ===================
[15:25:16] [PASSED] reflect-x
[15:25:16] [PASSED] reflect-y
[15:25:16] [PASSED] rotate-0
[15:25:16] [PASSED] rotate-90
[15:25:16] [PASSED] rotate-180
[15:25:16] [PASSED] rotate-270
[15:25:16] ============== [PASSED] drm_test_rect_rotate ===============
[15:25:16] ================ drm_test_rect_rotate_inv  =================
[15:25:16] [PASSED] reflect-x
[15:25:16] [PASSED] reflect-y
[15:25:16] [PASSED] rotate-0
[15:25:16] [PASSED] rotate-90
[15:25:16] [PASSED] rotate-180
[15:25:16] [PASSED] rotate-270
[15:25:16] ============ [PASSED] drm_test_rect_rotate_inv =============
[15:25:16] ==================== [PASSED] drm_rect =====================
[15:25:16] ============ drm_sysfb_modeset_test (1 subtest) ============
[15:25:16] ============ drm_test_sysfb_build_fourcc_list  =============
[15:25:16] [PASSED] no native formats
[15:25:16] [PASSED] XRGB8888 as native format
[15:25:16] [PASSED] remove duplicates
[15:25:16] [PASSED] convert alpha formats
[15:25:16] [PASSED] random formats
[15:25:16] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[15:25:16] ============= [PASSED] drm_sysfb_modeset_test ==============
[15:25:16] ================== drm_fixp (2 subtests) ===================
[15:25:16] [PASSED] drm_test_int2fixp
[15:25:16] [PASSED] drm_test_sm2fixp
[15:25:16] ==================== [PASSED] drm_fixp =====================
[15:25:16] ============================================================
[15:25:16] Testing complete. Ran 668 tests: passed: 668
[15:25:16] Elapsed time: 28.964s total, 2.586s configuring, 25.957s building, 0.396s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[15:25:16] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:25:19] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:25:29] Starting KUnit Kernel (1/1)...
[15:25:29] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:25:29] ================= ttm_device (5 subtests) ==================
[15:25:29] [PASSED] ttm_device_init_basic
[15:25:29] [PASSED] ttm_device_init_multiple
[15:25:29] [PASSED] ttm_device_fini_basic
[15:25:29] [PASSED] ttm_device_init_no_vma_man
[15:25:29] ================== ttm_device_init_pools  ==================
[15:25:29] [PASSED] No DMA allocations, no DMA32 required
[15:25:29] [PASSED] DMA allocations, DMA32 required
[15:25:29] [PASSED] No DMA allocations, DMA32 required
[15:25:29] [PASSED] DMA allocations, no DMA32 required
[15:25:29] ============== [PASSED] ttm_device_init_pools ==============
[15:25:29] =================== [PASSED] ttm_device ====================
[15:25:29] ================== ttm_pool (8 subtests) ===================
[15:25:29] ================== ttm_pool_alloc_basic  ===================
[15:25:29] [PASSED] One page
[15:25:29] [PASSED] More than one page
[15:25:29] [PASSED] Above the allocation limit
[15:25:29] [PASSED] One page, with coherent DMA mappings enabled
[15:25:29] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[15:25:29] ============== [PASSED] ttm_pool_alloc_basic ===============
[15:25:29] ============== ttm_pool_alloc_basic_dma_addr  ==============
[15:25:29] [PASSED] One page
[15:25:29] [PASSED] More than one page
[15:25:29] [PASSED] Above the allocation limit
[15:25:29] [PASSED] One page, with coherent DMA mappings enabled
[15:25:29] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[15:25:29] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[15:25:29] [PASSED] ttm_pool_alloc_order_caching_match
[15:25:29] [PASSED] ttm_pool_alloc_caching_mismatch
[15:25:29] [PASSED] ttm_pool_alloc_order_mismatch
[15:25:29] [PASSED] ttm_pool_free_dma_alloc
[15:25:29] [PASSED] ttm_pool_free_no_dma_alloc
[15:25:29] [PASSED] ttm_pool_fini_basic
[15:25:29] ==================== [PASSED] ttm_pool =====================
[15:25:29] ================ ttm_resource (8 subtests) =================
[15:25:29] ================= ttm_resource_init_basic  =================
[15:25:29] [PASSED] Init resource in TTM_PL_SYSTEM
[15:25:29] [PASSED] Init resource in TTM_PL_VRAM
[15:25:29] [PASSED] Init resource in a private placement
[15:25:29] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[15:25:29] ============= [PASSED] ttm_resource_init_basic =============
[15:25:29] [PASSED] ttm_resource_init_pinned
[15:25:29] [PASSED] ttm_resource_fini_basic
[15:25:29] [PASSED] ttm_resource_manager_init_basic
[15:25:29] [PASSED] ttm_resource_manager_usage_basic
[15:25:29] [PASSED] ttm_resource_manager_set_used_basic
[15:25:29] [PASSED] ttm_sys_man_alloc_basic
[15:25:29] [PASSED] ttm_sys_man_free_basic
[15:25:29] ================== [PASSED] ttm_resource ===================
[15:25:29] =================== ttm_tt (15 subtests) ===================
[15:25:29] ==================== ttm_tt_init_basic  ====================
[15:25:29] [PASSED] Page-aligned size
[15:25:29] [PASSED] Extra pages requested
[15:25:29] ================ [PASSED] ttm_tt_init_basic ================
[15:25:29] [PASSED] ttm_tt_init_misaligned
[15:25:29] [PASSED] ttm_tt_fini_basic
[15:25:29] [PASSED] ttm_tt_fini_sg
[15:25:29] [PASSED] ttm_tt_fini_shmem
[15:25:29] [PASSED] ttm_tt_create_basic
[15:25:29] [PASSED] ttm_tt_create_invalid_bo_type
[15:25:29] [PASSED] ttm_tt_create_ttm_exists
[15:25:29] [PASSED] ttm_tt_create_failed
[15:25:29] [PASSED] ttm_tt_destroy_basic
[15:25:29] [PASSED] ttm_tt_populate_null_ttm
[15:25:29] [PASSED] ttm_tt_populate_populated_ttm
[15:25:29] [PASSED] ttm_tt_unpopulate_basic
[15:25:29] [PASSED] ttm_tt_unpopulate_empty_ttm
[15:25:29] [PASSED] ttm_tt_swapin_basic
[15:25:29] ===================== [PASSED] ttm_tt ======================
[15:25:29] =================== ttm_bo (14 subtests) ===================
[15:25:29] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[15:25:29] [PASSED] Cannot be interrupted and sleeps
[15:25:29] [PASSED] Cannot be interrupted, locks straight away
[15:25:29] [PASSED] Can be interrupted, sleeps
[15:25:29] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[15:25:29] [PASSED] ttm_bo_reserve_locked_no_sleep
[15:25:29] [PASSED] ttm_bo_reserve_no_wait_ticket
[15:25:29] [PASSED] ttm_bo_reserve_double_resv
[15:25:29] [PASSED] ttm_bo_reserve_interrupted
[15:25:29] [PASSED] ttm_bo_reserve_deadlock
[15:25:29] [PASSED] ttm_bo_unreserve_basic
[15:25:29] [PASSED] ttm_bo_unreserve_pinned
[15:25:29] [PASSED] ttm_bo_unreserve_bulk
[15:25:29] [PASSED] ttm_bo_fini_basic
[15:25:29] [PASSED] ttm_bo_fini_shared_resv
[15:25:29] [PASSED] ttm_bo_pin_basic
[15:25:29] [PASSED] ttm_bo_pin_unpin_resource
[15:25:29] [PASSED] ttm_bo_multiple_pin_one_unpin
[15:25:29] ===================== [PASSED] ttm_bo ======================
[15:25:29] ============== ttm_bo_validate (22 subtests) ===============
[15:25:29] ============== ttm_bo_init_reserved_sys_man  ===============
[15:25:29] [PASSED] Buffer object for userspace
[15:25:29] [PASSED] Kernel buffer object
[15:25:29] [PASSED] Shared buffer object
[15:25:29] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[15:25:29] ============== ttm_bo_init_reserved_mock_man  ==============
[15:25:29] [PASSED] Buffer object for userspace
[15:25:29] [PASSED] Kernel buffer object
[15:25:29] [PASSED] Shared buffer object
[15:25:29] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[15:25:29] [PASSED] ttm_bo_init_reserved_resv
[15:25:29] ================== ttm_bo_validate_basic  ==================
[15:25:29] [PASSED] Buffer object for userspace
[15:25:29] [PASSED] Kernel buffer object
[15:25:29] [PASSED] Shared buffer object
[15:25:29] ============== [PASSED] ttm_bo_validate_basic ==============
[15:25:29] [PASSED] ttm_bo_validate_invalid_placement
[15:25:29] ============= ttm_bo_validate_same_placement  ==============
[15:25:29] [PASSED] System manager
[15:25:29] [PASSED] VRAM manager
[15:25:29] ========= [PASSED] ttm_bo_validate_same_placement ==========
[15:25:29] [PASSED] ttm_bo_validate_failed_alloc
[15:25:29] [PASSED] ttm_bo_validate_pinned
[15:25:29] [PASSED] ttm_bo_validate_busy_placement
[15:25:29] ================ ttm_bo_validate_multihop  =================
[15:25:29] [PASSED] Buffer object for userspace
[15:25:29] [PASSED] Kernel buffer object
[15:25:29] [PASSED] Shared buffer object
[15:25:29] ============ [PASSED] ttm_bo_validate_multihop =============
[15:25:29] ========== ttm_bo_validate_no_placement_signaled  ==========
[15:25:29] [PASSED] Buffer object in system domain, no page vector
[15:25:29] [PASSED] Buffer object in system domain with an existing page vector
[15:25:29] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[15:25:29] ======== ttm_bo_validate_no_placement_not_signaled  ========
[15:25:29] [PASSED] Buffer object for userspace
[15:25:29] [PASSED] Kernel buffer object
[15:25:29] [PASSED] Shared buffer object
[15:25:29] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[15:25:29] [PASSED] ttm_bo_validate_move_fence_signaled
[15:25:29] ========= ttm_bo_validate_move_fence_not_signaled  =========
[15:25:29] [PASSED] Waits for GPU
[15:25:29] [PASSED] Tries to lock straight away
[15:25:29] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[15:25:29] [PASSED] ttm_bo_validate_swapout
[15:25:29] [PASSED] ttm_bo_validate_happy_evict
[15:25:29] [PASSED] ttm_bo_validate_all_pinned_evict
[15:25:29] [PASSED] ttm_bo_validate_allowed_only_evict
[15:25:29] [PASSED] ttm_bo_validate_deleted_evict
[15:25:29] [PASSED] ttm_bo_validate_busy_domain_evict
[15:25:29] [PASSED] ttm_bo_validate_evict_gutting
[15:25:29] [PASSED] ttm_bo_validate_recursive_evict
[15:25:29] ================= [PASSED] ttm_bo_validate =================
[15:25:29] ============================================================
[15:25:29] Testing complete. Ran 102 tests: passed: 102
[15:25:29] Elapsed time: 13.139s total, 2.567s configuring, 10.357s building, 0.182s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[15:25:29] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:25:32] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:25:41] Starting KUnit Kernel (1/1)...
[15:25:41] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:25:41] =============== dma-buf-fence (12 subtests) ================
[15:25:41] [PASSED] test_sanitycheck
[15:25:41] [PASSED] test_signaling
[15:25:41] [PASSED] test_add_callback
[15:25:41] [PASSED] test_late_add_callback
[15:25:41] [PASSED] test_rm_callback
[15:25:41] [PASSED] test_late_rm_callback
[15:25:41] [PASSED] test_status
[15:25:41] [PASSED] test_error
[15:25:41] [PASSED] test_wait
[15:25:41] [PASSED] test_wait_timeout
[15:25:41] [PASSED] test_stub
[15:25:41] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[15:25:41] ================== [PASSED] dma-buf-fence ==================
[15:25:41] ============ dma-buf-fence-chain (11 subtests) =============
[15:25:41] [PASSED] test_sanitycheck
[15:25:41] [PASSED] test_find_seqno
[15:25:41] [PASSED] test_find_signaled
[15:25:41] [PASSED] test_find_out_of_order
[15:25:46] [PASSED] test_find_gap
[15:25:46] [PASSED] test_find_race
[15:25:46] [PASSED] test_signal_forward
[15:25:46] [PASSED] test_signal_backward
[15:25:46] [PASSED] test_wait_forward
[15:25:46] [PASSED] test_wait_backward
[15:25:46] [PASSED] test_wait_random
[15:25:46] =============== [PASSED] dma-buf-fence-chain ===============
[15:25:46] ============ dma-buf-fence-unwrap (11 subtests) ============
[15:25:46] [PASSED] test_sanitycheck
[15:25:46] [PASSED] test_unwrap_array
[15:25:46] [PASSED] test_unwrap_chain
[15:25:46] [PASSED] test_unwrap_chain_array
[15:25:46] [PASSED] test_unwrap_merge
[15:25:46] [PASSED] test_unwrap_merge_duplicate
[15:25:46] [PASSED] test_unwrap_merge_seqno
[15:25:46] [PASSED] test_unwrap_merge_order
[15:25:46] [PASSED] test_unwrap_merge_complex
[15:25:46] [PASSED] test_unwrap_merge_complex_seqno
[15:25:46] [PASSED] test_dedup_empty
[15:25:46] ============== [PASSED] dma-buf-fence-unwrap ===============
[15:25:46] ================ dma-buf-resv (5 subtests) =================
[15:25:46] [PASSED] test_sanitycheck
[15:25:46] ===================== test_signaling  ======================
[15:25:46] [PASSED] kernel
[15:25:46] [PASSED] write
[15:25:46] [PASSED] read
[15:25:46] [PASSED] bookkeep
[15:25:46] ================= [PASSED] test_signaling ==================
[15:25:46] ====================== test_for_each  ======================
[15:25:46] [PASSED] kernel
[15:25:46] [PASSED] write
[15:25:46] [PASSED] read
[15:25:46] [PASSED] bookkeep
[15:25:46] ================== [PASSED] test_for_each ==================
[15:25:46] ================= test_for_each_unlocked  ==================
[15:25:46] [PASSED] kernel
[15:25:46] [PASSED] write
[15:25:46] [PASSED] read
[15:25:46] [PASSED] bookkeep
[15:25:46] ============= [PASSED] test_for_each_unlocked ==============
[15:25:46] ===================== test_get_fences  =====================
[15:25:46] [PASSED] kernel
[15:25:46] [PASSED] write
[15:25:46] [PASSED] read
[15:25:46] [PASSED] bookkeep
[15:25:46] ================= [PASSED] test_get_fences =================
[15:25:46] ================== [PASSED] dma-buf-resv ===================
[15:25:46] ============================================================
[15:25:46] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[15:25:46] Elapsed time: 16.796s total, 2.579s configuring, 8.946s building, 5.264s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


