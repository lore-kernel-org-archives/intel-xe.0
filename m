Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8983606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 15:54:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 929B110F7A9;
	Tue, 29 Dec 2026 15:54:01 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5160110F7A0;
 Tue, 29 Dec 2026 15:54:00 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/i915/dp=3A_Add_support_for?=
 =?utf-8?q?_the_DP_symbol_based_timing_generator_=28rev11=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arun R Murthy" <arun.r.murthy@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 29 Dec 2026 15:54:00 -0000
Message-ID: <179855964032.69508.6201794368107017974@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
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

Series: drm/i915/dp: Add support for the DP symbol based timing generator (rev11)
URL   : https://patchwork.freedesktop.org/series/177001/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[15:51:44] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:51:49] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:52:10] Starting KUnit Kernel (1/1)...
[15:52:10] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:52:10] ================= gpu_buddy (15 subtests) ==================
[15:52:10] [PASSED] gpu_test_buddy_alloc_limit
[15:52:10] [PASSED] gpu_test_buddy_alloc_optimistic
[15:52:10] [PASSED] gpu_test_buddy_alloc_pessimistic
[15:52:10] [PASSED] gpu_test_buddy_alloc_pathological
[15:52:10] [PASSED] gpu_test_buddy_alloc_contiguous
[15:52:10] [PASSED] gpu_test_buddy_alloc_clear
[15:52:10] [PASSED] gpu_test_buddy_alloc_range
[15:52:10] [PASSED] gpu_test_buddy_alloc_range_bias
[15:52:10] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[15:52:11] [PASSED] gpu_test_buddy_fragmentation_performance
[15:52:11] [PASSED] gpu_test_buddy_dirty_tracker_performance
[15:52:11] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[15:52:11] [PASSED] gpu_test_buddy_offset_aligned_allocation
[15:52:11] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[15:52:11] [PASSED] gpu_test_buddy_addr_to_block
[15:52:11] ==================== [PASSED] gpu_buddy ====================
[15:52:11] ============================================================
[15:52:11] Testing complete. Ran 15 tests: passed: 15
[15:52:12] Elapsed time: 27.888s total, 5.201s configuring, 20.669s building, 1.941s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[15:52:12] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:52:14] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:52:53] Starting KUnit Kernel (1/1)...
[15:52:53] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:52:53] ================ xe_ggtt_iov (10 subtests) =================
[15:52:53] [PASSED] init_shared_pf
[15:52:53] [PASSED] init_partial_overlap
[15:52:53] [PASSED] alloc_usable_pool_low
[15:52:53] [PASSED] alloc_shareable_pool_high
[15:52:53] [PASSED] alloc_partial_overlap
[15:52:53] [PASSED] alloc_partial_overlap_usable_full
[15:52:53] [PASSED] alloc_partial_overlap_shareable_full
[15:52:53] [PASSED] alloc_shareable_pool_unavailable
[15:52:53] [PASSED] alloc_shareable_pool_oversized
[15:52:53] [PASSED] alloc_shareable_aligned_addr
[15:52:53] =================== [PASSED] xe_ggtt_iov ===================
[15:52:53] =================== xe_ggtt (3 subtests) ===================
[15:52:53] [PASSED] init_native
[15:52:53] [PASSED] alloc_usable_pool_native
[15:52:53] [PASSED] alloc_usable_pool_oversized
[15:52:53] ===================== [PASSED] xe_ggtt =====================
[15:52:53] ================== guc_buf (11 subtests) ===================
[15:52:53] [PASSED] test_smallest
[15:52:53] [PASSED] test_largest
[15:52:53] [PASSED] test_granular
[15:52:53] [PASSED] test_unique
[15:52:53] [PASSED] test_overlap
[15:52:53] [PASSED] test_reusable
[15:52:53] [PASSED] test_too_big
[15:52:53] [PASSED] test_flush
[15:52:53] [PASSED] test_lookup
[15:52:53] [PASSED] test_data
[15:52:53] [PASSED] test_class
[15:52:53] ===================== [PASSED] guc_buf =====================
[15:52:53] =================== guc_dbm (9 subtests) ===================
[15:52:53] [PASSED] test_init_out_of_range
[15:52:53] [PASSED] test_empty
[15:52:53] [PASSED] test_default
[15:52:53] ======================== test_size  ========================
[15:52:53] [PASSED] 4
[15:52:53] [PASSED] 8
[15:52:53] [PASSED] 32
[15:52:53] [PASSED] 256
[15:52:53] ==================== [PASSED] test_size ====================
[15:52:53] ======================= test_reuse  ========================
[15:52:53] [PASSED] 4
[15:52:53] [PASSED] 8
[15:52:53] [PASSED] 32
[15:52:53] [PASSED] 256
[15:52:53] =================== [PASSED] test_reuse ====================
[15:52:53] =================== test_range_overlap  ====================
[15:52:53] [PASSED] 4
[15:52:53] [PASSED] 8
[15:52:53] [PASSED] 32
[15:52:53] [PASSED] 256
[15:52:53] =============== [PASSED] test_range_overlap ================
[15:52:53] =================== test_range_compact  ====================
[15:52:53] [PASSED] 4
[15:52:53] [PASSED] 8
[15:52:53] [PASSED] 32
[15:52:53] [PASSED] 256
[15:52:53] =============== [PASSED] test_range_compact ================
[15:52:53] [PASSED] test_used_usable
[15:52:53] [PASSED] test_release_usable_range
[15:52:53] ===================== [PASSED] guc_dbm =====================
[15:52:53] ================= guc_dbm_pf (15 subtests) =================
[15:52:53] [PASSED] test_init_shared
[15:52:53] ==================== test_range_spare  =====================
[15:52:53] [PASSED] 4
[15:52:53] [PASSED] 8
[15:52:53] [PASSED] 32
[15:52:53] [PASSED] 256
[15:52:53] ================ [PASSED] test_range_spare =================
[15:52:53] [PASSED] test_limits
[15:52:53] [PASSED] test_overlap
[15:52:53] [PASSED] test_overlap_alloc
[15:52:53] [PASSED] test_overlap_release
[15:52:53] [PASSED] test_overlap_partial_init
[15:52:53] [PASSED] test_overlap_partial_shared_range_blocking
[15:52:53] [PASSED] test_used_shareable
[15:52:53] [PASSED] test_used_mixed
[15:52:53] [PASSED] test_release_shareable_range
[15:52:53] [PASSED] test_split_boundaries
[15:52:53] [PASSED] test_shareable_quota
[15:52:53] [PASSED] test_shareable_spare
[15:52:53] [PASSED] test_shareable_spare_fragmented_tail
[15:52:53] =================== [PASSED] guc_dbm_pf ====================
[15:52:53] ================== guc_idm (22 subtests) ===================
[15:52:54] [PASSED] bad_init
[15:52:54] [PASSED] no_init
[15:52:54] [PASSED] init_fini
[15:52:54] [PASSED] check_init_small
[15:52:54] [PASSED] check_init_shared
[15:52:54] [PASSED] check_used
[15:52:54] [PASSED] check_quota
[15:52:54] [PASSED] check_all
[15:52:54] [PASSED] check_limits
[15:52:54] [PASSED] check_overlap
[15:52:54] [PASSED] check_overlap_alloc
[15:52:54] [PASSED] check_overlap_release
[15:52:54] [PASSED] check_overlap_partial_init
[15:52:54] [PASSED] check_overlap_partial_shared_range_blocking
[15:52:54] [PASSED] check_used_usable
[15:52:54] [PASSED] check_used_shareable
[15:52:54] [PASSED] check_used_mixed
[15:52:54] [PASSED] check_release_usable_range
[15:52:54] [PASSED] check_release_shareable_range
[15:52:54] [PASSED] check_split_boundaries
[15:52:54] [PASSED] check_shareable_spare
[15:52:54] [PASSED] check_shareable_spare_fragmented_tail
[15:52:54] ===================== [PASSED] guc_idm =====================
[15:52:54] ============== guc_klv_helpers (14 subtests) ===============
[15:52:54] [PASSED] test_count
[15:52:54] [PASSED] test_print_nested
[15:52:54] [PASSED] test_encode_u32
[15:52:54] [PASSED] test_encode_u64
[15:52:54] [PASSED] test_encode_string
[15:52:54] [PASSED] test_encode_object_raw
[15:52:54] [PASSED] test_encode_object_klv
[15:52:54] [PASSED] test_encode_object_nested
[15:52:54] [PASSED] test_encode_object_basic
[15:52:54] ===================== test_decode_u16  =====================
[15:52:54] [PASSED] empty
[15:52:54] [PASSED] valid
[15:52:54] [PASSED] max
[15:52:54] [PASSED] big
[15:52:54] [PASSED] long
[15:52:54] ================= [PASSED] test_decode_u16 =================
[15:52:54] ===================== test_decode_u32  =====================
[15:52:54] [PASSED] empty
[15:52:54] [PASSED] valid
[15:52:54] [PASSED] max
[15:52:54] [PASSED] long
[15:52:54] ================= [PASSED] test_decode_u32 =================
[15:52:54] ===================== test_decode_u64  =====================
[15:52:54] [PASSED] empty
[15:52:54] [PASSED] short
[15:52:54] [PASSED] valid
[15:52:54] [PASSED] max
[15:52:54] [PASSED] long
[15:52:54] ================= [PASSED] test_decode_u64 =================
[15:52:54] ===================== test_decode_str  =====================
[15:52:54] [PASSED] empty
[15:52:54] [PASSED] one
[15:52:54] [PASSED] one_trash
[15:52:54] [PASSED] two
[15:52:54] [PASSED] two_trash
[15:52:54] [PASSED] three
[15:52:54] [PASSED] dword
[15:52:54] [PASSED] four
[15:52:54] [PASSED] five
[15:52:54] [PASSED] six
[15:52:54] [PASSED] seven
[15:52:54] [PASSED] qword
[15:52:54] ================= [PASSED] test_decode_str =================
[15:52:54] [PASSED] test_print
[15:52:54] ================= [PASSED] guc_klv_helpers =================
[15:52:54] ================== xe_guc_log (1 subtest) ==================
[15:52:54] =================== test_add_crash_dump  ===================
[15:52:54] [PASSED] zero_size
[15:52:54] [PASSED] single_chunk_all_zero
[15:52:54] [PASSED] single_chunk_nonzero
[15:52:54] [PASSED] span_two_chunks_all_zero
[15:52:54] [PASSED] span_two_chunks_nonzero_in_first
[15:52:54] [PASSED] span_two_chunks_nonzero_in_second
[15:52:54] [PASSED] span_three_chunks_nonzero_last_byte
[15:52:54] [PASSED] end_at_snapshot_size_all_zero
[15:52:54] [PASSED] end_at_snapshot_size_nonzero
[15:52:54] =============== [PASSED] test_add_crash_dump ===============
[15:52:54] =================== [PASSED] xe_guc_log ====================
[15:52:54] =================== xe_log (6 subtests) ====================
[15:52:54] [PASSED] demo_cper
[15:52:54] [PASSED] demo_dmesg
[15:52:54] [PASSED] test_cper_null_xe
[15:52:54] ======================= test_dmesg  ========================
[15:52:54] [PASSED] test_fatal
[15:52:54] [PASSED] test_fatal_tile
[15:52:54] [PASSED] test_fatal_gt
[15:52:54] [PASSED] test_fatal_comp
[15:52:54] [PASSED] test_fatal_comp_tile
[15:52:54] [PASSED] test_fatal_comp_gt
[15:52:54] [PASSED] test_fatal_all
[15:52:54] [PASSED] test_recoverable
[15:52:54] [PASSED] test_recoverable_tile
[15:52:54] [PASSED] test_recoverable_gt
[15:52:54] [PASSED] test_recoverable_comp
[15:52:54] [PASSED] test_recoverable_comp_tile
[15:52:54] [PASSED] test_recoverable_comp_gt
[15:52:54] [PASSED] test_recoverable_all
[15:52:54] [PASSED] test_info
[15:52:54] [PASSED] test_info_tile
[15:52:54] [PASSED] test_info_gt
[15:52:54] [PASSED] test_info_err
[15:52:54] [PASSED] test_info_comp
[15:52:54] [PASSED] test_info_comp_tile
[15:52:54] [PASSED] test_info_comp_gt
[15:52:54] [PASSED] test_info_all
[15:52:54] [PASSED] test_hw_fatal
[15:52:54] [PASSED] test_hw_recoverable
[15:52:54] [PASSED] test_hw_corrected
[15:52:54] [PASSED] test_hw_informational
[15:52:54] =================== [PASSED] test_dmesg ====================
[15:52:54] ====================== test_sw_cper  =======================
[15:52:54] [PASSED] sw-fatal-errno
[15:52:54] [PASSED] sw-recoverable-errno
[15:52:54] [PASSED] sw-corrected
[15:52:54] [PASSED] sw-informational
[15:52:54] [PASSED] sw-with-error-class
[15:52:54] ================== [PASSED] test_sw_cper ===================
[15:52:54] ====================== test_invalid  =======================
[15:52:54] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[15:52:54] ================== [SKIPPED] test_invalid ==================
[15:52:54] ===================== [PASSED] xe_log ======================
[15:52:54] ================== no_relay (3 subtests) ===================
[15:52:54] [PASSED] xe_drops_guc2pf_if_not_ready
[15:52:54] [PASSED] xe_drops_guc2vf_if_not_ready
[15:52:54] [PASSED] xe_rejects_send_if_not_ready
[15:52:54] ==================== [PASSED] no_relay =====================
[15:52:54] ================== pf_relay (14 subtests) ==================
[15:52:54] [PASSED] pf_rejects_guc2pf_too_short
[15:52:54] [PASSED] pf_rejects_guc2pf_too_long
[15:52:54] [PASSED] pf_rejects_guc2pf_no_payload
[15:52:54] [PASSED] pf_fails_no_payload
[15:52:54] [PASSED] pf_fails_bad_origin
[15:52:54] [PASSED] pf_fails_bad_type
[15:52:54] [PASSED] pf_txn_reports_error
[15:52:54] [PASSED] pf_txn_sends_pf2guc
[15:52:54] [PASSED] pf_sends_pf2guc
[15:52:54] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:52:54] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:52:54] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:52:54] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:52:54] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[15:52:54] ==================== [PASSED] pf_relay =====================
[15:52:54] ================== vf_relay (3 subtests) ===================
[15:52:54] [PASSED] vf_rejects_guc2vf_too_short
[15:52:54] [PASSED] vf_rejects_guc2vf_too_long
[15:52:54] [PASSED] vf_rejects_guc2vf_no_payload
[15:52:54] ==================== [PASSED] vf_relay =====================
[15:52:54] ================ pf_gt_config (9 subtests) =================
[15:52:54] [PASSED] fair_contexts_1vf
[15:52:54] [PASSED] fair_doorbells_1vf
[15:52:54] [PASSED] fair_ggtt_1vf
[15:52:54] ====================== fair_vram_1vf  ======================
[15:52:54] [PASSED] 3.50 GiB
[15:52:54] [PASSED] 11.5 GiB
[15:52:54] [PASSED] 15.5 GiB
[15:52:54] [PASSED] 31.5 GiB
[15:52:54] [PASSED] 63.5 GiB
[15:52:54] [PASSED] 1.91 GiB
[15:52:54] ================== [PASSED] fair_vram_1vf ==================
[15:52:54] ================ fair_vram_1vf_admin_only  =================
[15:52:54] [PASSED] 3.50 GiB
[15:52:54] [PASSED] 11.5 GiB
[15:52:54] [PASSED] 15.5 GiB
[15:52:54] [PASSED] 31.5 GiB
[15:52:54] [PASSED] 63.5 GiB
[15:52:54] [PASSED] 1.91 GiB
[15:52:54] ============ [PASSED] fair_vram_1vf_admin_only =============
[15:52:54] ====================== fair_contexts  ======================
[15:52:54] [PASSED] 1 VF
[15:52:54] [PASSED] 2 VFs
[15:52:54] [PASSED] 3 VFs
[15:52:54] [PASSED] 4 VFs
[15:52:54] [PASSED] 5 VFs
[15:52:54] [PASSED] 6 VFs
[15:52:54] [PASSED] 7 VFs
[15:52:54] [PASSED] 8 VFs
[15:52:54] [PASSED] 9 VFs
[15:52:54] [PASSED] 10 VFs
[15:52:54] [PASSED] 11 VFs
[15:52:54] [PASSED] 12 VFs
[15:52:54] [PASSED] 13 VFs
[15:52:54] [PASSED] 14 VFs
[15:52:54] [PASSED] 15 VFs
[15:52:54] [PASSED] 16 VFs
[15:52:54] [PASSED] 17 VFs
[15:52:54] [PASSED] 18 VFs
[15:52:54] [PASSED] 19 VFs
[15:52:54] [PASSED] 20 VFs
[15:52:54] [PASSED] 21 VFs
[15:52:54] [PASSED] 22 VFs
[15:52:54] [PASSED] 23 VFs
[15:52:54] [PASSED] 24 VFs
[15:52:54] [PASSED] 25 VFs
[15:52:54] [PASSED] 26 VFs
[15:52:54] [PASSED] 27 VFs
[15:52:54] [PASSED] 28 VFs
[15:52:54] [PASSED] 29 VFs
[15:52:54] [PASSED] 30 VFs
[15:52:54] [PASSED] 31 VFs
[15:52:54] [PASSED] 32 VFs
[15:52:54] [PASSED] 33 VFs
[15:52:54] [PASSED] 34 VFs
[15:52:54] [PASSED] 35 VFs
[15:52:54] [PASSED] 36 VFs
[15:52:54] [PASSED] 37 VFs
[15:52:54] [PASSED] 38 VFs
[15:52:54] [PASSED] 39 VFs
[15:52:54] [PASSED] 40 VFs
[15:52:54] [PASSED] 41 VFs
[15:52:54] [PASSED] 42 VFs
[15:52:54] [PASSED] 43 VFs
[15:52:54] [PASSED] 44 VFs
[15:52:54] [PASSED] 45 VFs
[15:52:54] [PASSED] 46 VFs
[15:52:54] [PASSED] 47 VFs
[15:52:54] [PASSED] 48 VFs
[15:52:54] [PASSED] 49 VFs
[15:52:54] [PASSED] 50 VFs
[15:52:54] [PASSED] 51 VFs
[15:52:54] [PASSED] 52 VFs
[15:52:54] [PASSED] 53 VFs
[15:52:54] [PASSED] 54 VFs
[15:52:54] [PASSED] 55 VFs
[15:52:54] [PASSED] 56 VFs
[15:52:54] [PASSED] 57 VFs
[15:52:54] [PASSED] 58 VFs
[15:52:54] [PASSED] 59 VFs
[15:52:54] [PASSED] 60 VFs
[15:52:54] [PASSED] 61 VFs
[15:52:54] [PASSED] 62 VFs
[15:52:54] [PASSED] 63 VFs
[15:52:54] ================== [PASSED] fair_contexts ==================
[15:52:54] ===================== fair_doorbells  ======================
[15:52:54] [PASSED] 1 VF
[15:52:54] [PASSED] 2 VFs
[15:52:54] [PASSED] 3 VFs
[15:52:54] [PASSED] 4 VFs
[15:52:54] [PASSED] 5 VFs
[15:52:54] [PASSED] 6 VFs
[15:52:54] [PASSED] 7 VFs
[15:52:54] [PASSED] 8 VFs
[15:52:54] [PASSED] 9 VFs
[15:52:54] [PASSED] 10 VFs
[15:52:54] [PASSED] 11 VFs
[15:52:54] [PASSED] 12 VFs
[15:52:54] [PASSED] 13 VFs
[15:52:54] [PASSED] 14 VFs
[15:52:54] [PASSED] 15 VFs
[15:52:54] [PASSED] 16 VFs
[15:52:54] [PASSED] 17 VFs
[15:52:54] [PASSED] 18 VFs
[15:52:54] [PASSED] 19 VFs
[15:52:54] [PASSED] 20 VFs
[15:52:54] [PASSED] 21 VFs
[15:52:54] [PASSED] 22 VFs
[15:52:54] [PASSED] 23 VFs
[15:52:54] [PASSED] 24 VFs
[15:52:54] [PASSED] 25 VFs
[15:52:54] [PASSED] 26 VFs
[15:52:54] [PASSED] 27 VFs
[15:52:54] [PASSED] 28 VFs
[15:52:54] [PASSED] 29 VFs
[15:52:54] [PASSED] 30 VFs
[15:52:54] [PASSED] 31 VFs
[15:52:54] [PASSED] 32 VFs
[15:52:54] [PASSED] 33 VFs
[15:52:54] [PASSED] 34 VFs
[15:52:54] [PASSED] 35 VFs
[15:52:54] [PASSED] 36 VFs
[15:52:54] [PASSED] 37 VFs
[15:52:54] [PASSED] 38 VFs
[15:52:54] [PASSED] 39 VFs
[15:52:54] [PASSED] 40 VFs
[15:52:54] [PASSED] 41 VFs
[15:52:54] [PASSED] 42 VFs
[15:52:54] [PASSED] 43 VFs
[15:52:54] [PASSED] 44 VFs
[15:52:54] [PASSED] 45 VFs
[15:52:54] [PASSED] 46 VFs
[15:52:54] [PASSED] 47 VFs
[15:52:54] [PASSED] 48 VFs
[15:52:54] [PASSED] 49 VFs
[15:52:54] [PASSED] 50 VFs
[15:52:54] [PASSED] 51 VFs
[15:52:54] [PASSED] 52 VFs
[15:52:54] [PASSED] 53 VFs
[15:52:54] [PASSED] 54 VFs
[15:52:54] [PASSED] 55 VFs
[15:52:54] [PASSED] 56 VFs
[15:52:54] [PASSED] 57 VFs
[15:52:54] [PASSED] 58 VFs
[15:52:54] [PASSED] 59 VFs
[15:52:54] [PASSED] 60 VFs
[15:52:54] [PASSED] 61 VFs
[15:52:54] [PASSED] 62 VFs
[15:52:54] [PASSED] 63 VFs
[15:52:54] ================= [PASSED] fair_doorbells ==================
[15:52:54] ======================== fair_ggtt  ========================
[15:52:54] [PASSED] 1 VF
[15:52:54] [PASSED] 2 VFs
[15:52:54] [PASSED] 3 VFs
[15:52:54] [PASSED] 4 VFs
[15:52:54] [PASSED] 5 VFs
[15:52:54] [PASSED] 6 VFs
[15:52:54] [PASSED] 7 VFs
[15:52:54] [PASSED] 8 VFs
[15:52:54] [PASSED] 9 VFs
[15:52:54] [PASSED] 10 VFs
[15:52:54] [PASSED] 11 VFs
[15:52:54] [PASSED] 12 VFs
[15:52:54] [PASSED] 13 VFs
[15:52:54] [PASSED] 14 VFs
[15:52:54] [PASSED] 15 VFs
[15:52:54] [PASSED] 16 VFs
[15:52:54] [PASSED] 17 VFs
[15:52:54] [PASSED] 18 VFs
[15:52:54] [PASSED] 19 VFs
[15:52:54] [PASSED] 20 VFs
[15:52:54] [PASSED] 21 VFs
[15:52:54] [PASSED] 22 VFs
[15:52:54] [PASSED] 23 VFs
[15:52:54] [PASSED] 24 VFs
[15:52:54] [PASSED] 25 VFs
[15:52:54] [PASSED] 26 VFs
[15:52:54] [PASSED] 27 VFs
[15:52:54] [PASSED] 28 VFs
[15:52:54] [PASSED] 29 VFs
[15:52:54] [PASSED] 30 VFs
[15:52:54] [PASSED] 31 VFs
[15:52:54] [PASSED] 32 VFs
[15:52:54] [PASSED] 33 VFs
[15:52:54] [PASSED] 34 VFs
[15:52:54] [PASSED] 35 VFs
[15:52:54] [PASSED] 36 VFs
[15:52:54] [PASSED] 37 VFs
[15:52:54] [PASSED] 38 VFs
[15:52:54] [PASSED] 39 VFs
[15:52:54] [PASSED] 40 VFs
[15:52:54] [PASSED] 41 VFs
[15:52:54] [PASSED] 42 VFs
[15:52:54] [PASSED] 43 VFs
[15:52:54] [PASSED] 44 VFs
[15:52:54] [PASSED] 45 VFs
[15:52:54] [PASSED] 46 VFs
[15:52:54] [PASSED] 47 VFs
[15:52:54] [PASSED] 48 VFs
[15:52:54] [PASSED] 49 VFs
[15:52:54] [PASSED] 50 VFs
[15:52:54] [PASSED] 51 VFs
[15:52:54] [PASSED] 52 VFs
[15:52:54] [PASSED] 53 VFs
[15:52:54] [PASSED] 54 VFs
[15:52:54] [PASSED] 55 VFs
[15:52:54] [PASSED] 56 VFs
[15:52:54] [PASSED] 57 VFs
[15:52:54] [PASSED] 58 VFs
[15:52:54] [PASSED] 59 VFs
[15:52:54] [PASSED] 60 VFs
[15:52:54] [PASSED] 61 VFs
[15:52:54] [PASSED] 62 VFs
[15:52:54] [PASSED] 63 VFs
[15:52:54] ==================== [PASSED] fair_ggtt ====================
[15:52:54] ======================== fair_vram  ========================
[15:52:54] [PASSED] 1 VF
[15:52:54] [PASSED] 2 VFs
[15:52:54] [PASSED] 3 VFs
[15:52:54] [PASSED] 4 VFs
[15:52:54] [PASSED] 5 VFs
[15:52:54] [PASSED] 6 VFs
[15:52:54] [PASSED] 7 VFs
[15:52:54] [PASSED] 8 VFs
[15:52:54] [PASSED] 9 VFs
[15:52:54] [PASSED] 10 VFs
[15:52:54] [PASSED] 11 VFs
[15:52:54] [PASSED] 12 VFs
[15:52:54] [PASSED] 13 VFs
[15:52:54] [PASSED] 14 VFs
[15:52:54] [PASSED] 15 VFs
[15:52:54] [PASSED] 16 VFs
[15:52:54] [PASSED] 17 VFs
[15:52:54] [PASSED] 18 VFs
[15:52:54] [PASSED] 19 VFs
[15:52:54] [PASSED] 20 VFs
[15:52:54] [PASSED] 21 VFs
[15:52:54] [PASSED] 22 VFs
[15:52:54] [PASSED] 23 VFs
[15:52:54] [PASSED] 24 VFs
[15:52:54] [PASSED] 25 VFs
[15:52:54] [PASSED] 26 VFs
[15:52:54] [PASSED] 27 VFs
[15:52:54] [PASSED] 28 VFs
[15:52:54] [PASSED] 29 VFs
[15:52:54] [PASSED] 30 VFs
[15:52:54] [PASSED] 31 VFs
[15:52:54] [PASSED] 32 VFs
[15:52:54] [PASSED] 33 VFs
[15:52:54] [PASSED] 34 VFs
[15:52:54] [PASSED] 35 VFs
[15:52:54] [PASSED] 36 VFs
[15:52:54] [PASSED] 37 VFs
[15:52:54] [PASSED] 38 VFs
[15:52:54] [PASSED] 39 VFs
[15:52:54] [PASSED] 40 VFs
[15:52:54] [PASSED] 41 VFs
[15:52:54] [PASSED] 42 VFs
[15:52:54] [PASSED] 43 VFs
[15:52:54] [PASSED] 44 VFs
[15:52:54] [PASSED] 45 VFs
[15:52:54] [PASSED] 46 VFs
[15:52:54] [PASSED] 47 VFs
[15:52:54] [PASSED] 48 VFs
[15:52:54] [PASSED] 49 VFs
[15:52:54] [PASSED] 50 VFs
[15:52:54] [PASSED] 51 VFs
[15:52:54] [PASSED] 52 VFs
[15:52:54] [PASSED] 53 VFs
[15:52:54] [PASSED] 54 VFs
[15:52:54] [PASSED] 55 VFs
[15:52:54] [PASSED] 56 VFs
[15:52:54] [PASSED] 57 VFs
[15:52:54] [PASSED] 58 VFs
[15:52:54] [PASSED] 59 VFs
[15:52:54] [PASSED] 60 VFs
[15:52:54] [PASSED] 61 VFs
[15:52:54] [PASSED] 62 VFs
[15:52:54] [PASSED] 63 VFs
[15:52:54] ==================== [PASSED] fair_vram ====================
[15:52:54] ================== [PASSED] pf_gt_config ===================
[15:52:54] ===================== lmtt (1 subtest) =====================
[15:52:54] ======================== test_ops  =========================
[15:52:54] [PASSED] 2-level
[15:52:54] [PASSED] multi-level
[15:52:54] ==================== [PASSED] test_ops =====================
[15:52:54] ====================== [PASSED] lmtt =======================
[15:52:54] ================= sriov_packet (1 subtest) =================
[15:52:54] [PASSED] test_descriptor_init
[15:52:54] ================== [PASSED] sriov_packet ===================
[15:52:54] ================ pf_profiles (30 subtests) =================
[15:52:54] [PASSED] import_valid
[15:52:54] [PASSED] import_without_version
[15:52:54] [PASSED] import_version_not_first
[15:52:54] [PASSED] import_concatenated
[15:52:54] [PASSED] import_concatenated_is_atomic
[15:52:54] [PASSED] import_unsupported_major
[15:52:54] [PASSED] import_newer_minor
[15:52:54] [PASSED] import_other_device
[15:52:54] [PASSED] import_same_name_other_device
[15:52:54] [PASSED] import_duplicate_is_atomic
[15:52:54] [PASSED] import_already_imported
[15:52:54] [PASSED] import_duplicate_keys
[15:52:54] [PASSED] import_missing_keys
[15:52:54] [PASSED] import_zero_values
[15:52:54] [PASSED] import_invalid_num_vfs
[15:52:54] [PASSED] import_over_max_vfs
[15:52:54] [PASSED] import_invalid_pf_priority
[15:52:54] [PASSED] import_invalid_vf_priority
[15:52:54] [PASSED] import_invalid_name
[15:52:54] [PASSED] import_invalid_description
[15:52:54] [PASSED] import_invalid_devids
[15:52:54] [PASSED] import_too_many_profiles
[15:52:54] [PASSED] import_invalid_blob_size
[15:52:54] [PASSED] replace_profiles
[15:52:54] [PASSED] replace_invalid_keeps_profiles
[15:52:54] [PASSED] replace_other_device_keeps_profiles
[15:52:54] [PASSED] replace_empty_deletes_all
[15:52:54] [PASSED] replace_frees_space
[15:52:54] [PASSED] replace_busy
[15:52:54] [PASSED] replace_held
[15:52:54] =================== [PASSED] pf_profiles ===================
[15:52:54] ================= pf_service (11 subtests) =================
[15:52:54] [PASSED] pf_negotiate_any
[15:52:54] [PASSED] pf_negotiate_base_match
[15:52:54] [PASSED] pf_negotiate_base_newer
[15:52:54] [PASSED] pf_negotiate_base_next
[15:52:54] [SKIPPED] pf_negotiate_base_older (no older minor)
[15:52:54] [PASSED] pf_negotiate_base_prev
[15:52:54] [PASSED] pf_negotiate_latest_match
[15:52:54] [PASSED] pf_negotiate_latest_newer
[15:52:54] [PASSED] pf_negotiate_latest_next
[15:52:54] [SKIPPED] pf_negotiate_latest_older (no older minor)
[15:52:54] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[15:52:54] =================== [PASSED] pf_service ====================
[15:52:54] ================= xe_guc_g2g (2 subtests) ==================
[15:52:54] ============== xe_live_guc_g2g_kunit_default  ==============
[15:52:54] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[15:52:54] ============== xe_live_guc_g2g_kunit_allmem  ===============
[15:52:54] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[15:52:54] =================== [SKIPPED] xe_guc_g2g ===================
[15:52:54] =================== xe_mocs (2 subtests) ===================
[15:52:54] ================ xe_live_mocs_kernel_kunit  ================
[15:52:54] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[15:52:54] ================ xe_live_mocs_reset_kunit  =================
[15:52:54] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[15:52:54] ==================== [SKIPPED] xe_mocs =====================
[15:52:54] ================= xe_migrate (3 subtests) ==================
[15:52:54] ================= xe_migrate_sanity_kunit  =================
[15:52:54] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[15:52:54] ================== xe_validate_ccs_kunit  ==================
[15:52:54] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[15:52:54] ============= xe_migrate_access_memory_kunit  ==============
[15:52:54] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[15:52:54] =================== [SKIPPED] xe_migrate ===================
[15:52:54] ================== xe_dma_buf (1 subtest) ==================
[15:52:54] ==================== xe_dma_buf_kunit  =====================
[15:52:54] ================ [SKIPPED] xe_dma_buf_kunit ================
[15:52:54] =================== [SKIPPED] xe_dma_buf ===================
[15:52:54] ================= xe_bo_shrink (1 subtest) =================
[15:52:54] =================== xe_bo_shrink_kunit  ====================
[15:52:54] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[15:52:54] ================== [SKIPPED] xe_bo_shrink ==================
[15:52:54] ==================== xe_bo (2 subtests) ====================
[15:52:54] ================== xe_ccs_migrate_kunit  ===================
[15:52:54] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[15:52:54] ==================== xe_bo_evict_kunit  ====================
[15:52:54] =============== [SKIPPED] xe_bo_evict_kunit ================
[15:52:54] ===================== [SKIPPED] xe_bo ======================
[15:52:54] =================== xe_any (9 subtests) ====================
[15:52:54] [PASSED] test_to_xe
[15:52:54] [PASSED] test_to_dev
[15:52:54] [PASSED] test_to_pdev
[15:52:54] [PASSED] test_to_drm
[15:52:54] [PASSED] test_if_pdev
[15:52:54] [PASSED] test_if_xe
[15:52:54] [PASSED] test_if_tile
[15:52:54] [PASSED] test_if_gt
[15:52:54] [PASSED] test_to_id
[15:52:54] ===================== [PASSED] xe_any ======================
[15:52:54] ==================== args (13 subtests) ====================
[15:52:54] [PASSED] count_args_test
[15:52:54] [PASSED] call_args_example
[15:52:54] [PASSED] call_args_test
[15:52:54] [PASSED] drop_first_arg_example
[15:52:54] [PASSED] drop_first_arg_test
[15:52:54] [PASSED] first_arg_example
[15:52:54] [PASSED] first_arg_test
[15:52:54] [PASSED] last_arg_example
[15:52:54] [PASSED] last_arg_test
[15:52:54] [PASSED] pick_arg_example
[15:52:54] [PASSED] if_args_example
[15:52:54] [PASSED] if_args_test
[15:52:54] [PASSED] sep_comma_example
[15:52:54] ====================== [PASSED] args =======================
[15:52:54] =================== xe_pci (3 subtests) ====================
[15:52:54] ==================== check_graphics_ip  ====================
[15:52:54] [PASSED] 12.00 Xe_LP
[15:52:54] [PASSED] 12.10 Xe_LP+
[15:52:54] [PASSED] 12.55 Xe_HPG
[15:52:54] [PASSED] 12.60 Xe_HPC
[15:52:54] [PASSED] 12.70 Xe_LPG
[15:52:54] [PASSED] 12.71 Xe_LPG
[15:52:54] [PASSED] 12.74 Xe_LPG+
[15:52:54] [PASSED] 20.01 Xe2_HPG
[15:52:54] [PASSED] 20.02 Xe2_HPG
[15:52:54] [PASSED] 20.04 Xe2_LPG
[15:52:54] [PASSED] 30.00 Xe3_LPG
[15:52:54] [PASSED] 30.01 Xe3_LPG
[15:52:54] [PASSED] 30.03 Xe3_LPG
[15:52:54] [PASSED] 30.04 Xe3_LPG
[15:52:54] [PASSED] 30.05 Xe3_LPG
[15:52:54] [PASSED] 35.10 Xe3p_LPG
[15:52:54] [PASSED] 35.11 Xe3p_XPC
[15:52:54] ================ [PASSED] check_graphics_ip ================
[15:52:54] ===================== check_media_ip  ======================
[15:52:54] [PASSED] 12.00 Xe_M
[15:52:54] [PASSED] 12.55 Xe_HPM
[15:52:54] [PASSED] 13.00 Xe_LPM+
[15:52:54] [PASSED] 13.01 Xe2_HPM
[15:52:54] [PASSED] 20.00 Xe2_LPM
[15:52:54] [PASSED] 30.00 Xe3_LPM
[15:52:54] [PASSED] 30.02 Xe3_LPM
[15:52:54] [PASSED] 35.00 Xe3p_LPM
[15:52:54] [PASSED] 35.03 Xe3p_HPM
[15:52:54] ================= [PASSED] check_media_ip ==================
[15:52:54] =================== check_platform_desc  ===================
[15:52:54] [PASSED] 0x9A60 (TIGERLAKE)
[15:52:54] [PASSED] 0x9A68 (TIGERLAKE)
[15:52:54] [PASSED] 0x9A70 (TIGERLAKE)
[15:52:54] [PASSED] 0x9A40 (TIGERLAKE)
[15:52:54] [PASSED] 0x9A49 (TIGERLAKE)
[15:52:54] [PASSED] 0x9A59 (TIGERLAKE)
[15:52:54] [PASSED] 0x9A78 (TIGERLAKE)
[15:52:54] [PASSED] 0x9AC0 (TIGERLAKE)
[15:52:54] [PASSED] 0x9AC9 (TIGERLAKE)
[15:52:54] [PASSED] 0x9AD9 (TIGERLAKE)
[15:52:54] [PASSED] 0x9AF8 (TIGERLAKE)
[15:52:54] [PASSED] 0x4C80 (ROCKETLAKE)
[15:52:54] [PASSED] 0x4C8A (ROCKETLAKE)
[15:52:54] [PASSED] 0x4C8B (ROCKETLAKE)
[15:52:54] [PASSED] 0x4C8C (ROCKETLAKE)
[15:52:54] [PASSED] 0x4C90 (ROCKETLAKE)
[15:52:54] [PASSED] 0x4C9A (ROCKETLAKE)
[15:52:54] [PASSED] 0x4680 (ALDERLAKE_S)
[15:52:54] [PASSED] 0x4682 (ALDERLAKE_S)
[15:52:54] [PASSED] 0x4688 (ALDERLAKE_S)
[15:52:54] [PASSED] 0x468A (ALDERLAKE_S)
[15:52:54] [PASSED] 0x468B (ALDERLAKE_S)
[15:52:54] [PASSED] 0x4690 (ALDERLAKE_S)
[15:52:54] [PASSED] 0x4692 (ALDERLAKE_S)
[15:52:54] [PASSED] 0x4693 (ALDERLAKE_S)
[15:52:54] [PASSED] 0x46A0 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46A1 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46A2 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46A3 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46A6 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46A8 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46AA (ALDERLAKE_P)
[15:52:54] [PASSED] 0x462A (ALDERLAKE_P)
[15:52:54] [PASSED] 0x4626 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x4628 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46B0 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46B1 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46B2 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46B3 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46C0 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46C1 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46C2 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46C3 (ALDERLAKE_P)
[15:52:54] [PASSED] 0x46D0 (ALDERLAKE_N)
[15:52:54] [PASSED] 0x46D1 (ALDERLAKE_N)
[15:52:54] [PASSED] 0x46D2 (ALDERLAKE_N)
[15:52:54] [PASSED] 0x46D3 (ALDERLAKE_N)
[15:52:54] [PASSED] 0x46D4 (ALDERLAKE_N)
[15:52:54] [PASSED] 0xA721 (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7A1 (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7A9 (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7AC (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7AD (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA720 (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7A0 (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7A8 (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7AA (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA7AB (ALDERLAKE_P)
[15:52:54] [PASSED] 0xA780 (ALDERLAKE_S)
[15:52:54] [PASSED] 0xA781 (ALDERLAKE_S)
[15:52:54] [PASSED] 0xA782 (ALDERLAKE_S)
[15:52:54] [PASSED] 0xA783 (ALDERLAKE_S)
[15:52:54] [PASSED] 0xA788 (ALDERLAKE_S)
[15:52:54] [PASSED] 0xA789 (ALDERLAKE_S)
[15:52:54] [PASSED] 0xA78A (ALDERLAKE_S)
[15:52:54] [PASSED] 0xA78B (ALDERLAKE_S)
[15:52:54] [PASSED] 0x4905 (DG1)
[15:52:54] [PASSED] 0x4906 (DG1)
[15:52:54] [PASSED] 0x4907 (DG1)
[15:52:54] [PASSED] 0x4908 (DG1)
[15:52:54] [PASSED] 0x4909 (DG1)
[15:52:54] [PASSED] 0x56C0 (DG2)
[15:52:54] [PASSED] 0x56C2 (DG2)
[15:52:54] [PASSED] 0x56C1 (DG2)
[15:52:54] [PASSED] 0x7D51 (METEORLAKE)
[15:52:54] [PASSED] 0x7DD1 (METEORLAKE)
[15:52:54] [PASSED] 0x7D41 (METEORLAKE)
[15:52:54] [PASSED] 0x7D67 (METEORLAKE)
[15:52:54] [PASSED] 0xB640 (METEORLAKE)
[15:52:54] [PASSED] 0x56A0 (DG2)
[15:52:54] [PASSED] 0x56A1 (DG2)
[15:52:54] [PASSED] 0x56A2 (DG2)
[15:52:54] [PASSED] 0x56BE (DG2)
[15:52:54] [PASSED] 0x56BF (DG2)
[15:52:54] [PASSED] 0x5690 (DG2)
[15:52:54] [PASSED] 0x5691 (DG2)
[15:52:54] [PASSED] 0x5692 (DG2)
[15:52:54] [PASSED] 0x56A5 (DG2)
[15:52:54] [PASSED] 0x56A6 (DG2)
[15:52:54] [PASSED] 0x56B0 (DG2)
[15:52:54] [PASSED] 0x56B1 (DG2)
[15:52:54] [PASSED] 0x56BA (DG2)
[15:52:54] [PASSED] 0x56BB (DG2)
[15:52:54] [PASSED] 0x56BC (DG2)
[15:52:54] [PASSED] 0x56BD (DG2)
[15:52:54] [PASSED] 0x5693 (DG2)
[15:52:54] [PASSED] 0x5694 (DG2)
[15:52:54] [PASSED] 0x5695 (DG2)
[15:52:54] [PASSED] 0x56A3 (DG2)
[15:52:54] [PASSED] 0x56A4 (DG2)
[15:52:54] [PASSED] 0x56B2 (DG2)
[15:52:54] [PASSED] 0x56B3 (DG2)
[15:52:54] [PASSED] 0x5696 (DG2)
[15:52:54] [PASSED] 0x5697 (DG2)
[15:52:54] [PASSED] 0xB69 (PVC)
[15:52:54] [PASSED] 0xB6E (PVC)
[15:52:54] [PASSED] 0xBD4 (PVC)
[15:52:54] [PASSED] 0xBD5 (PVC)
[15:52:54] [PASSED] 0xBD6 (PVC)
[15:52:54] [PASSED] 0xBD7 (PVC)
[15:52:54] [PASSED] 0xBD8 (PVC)
[15:52:54] [PASSED] 0xBD9 (PVC)
[15:52:54] [PASSED] 0xBDA (PVC)
[15:52:54] [PASSED] 0xBDB (PVC)
[15:52:54] [PASSED] 0xBE0 (PVC)
[15:52:54] [PASSED] 0xBE1 (PVC)
[15:52:54] [PASSED] 0xBE5 (PVC)
[15:52:54] [PASSED] 0x7D40 (METEORLAKE)
[15:52:54] [PASSED] 0x7D45 (METEORLAKE)
[15:52:54] [PASSED] 0x7D55 (METEORLAKE)
[15:52:54] [PASSED] 0x7D60 (METEORLAKE)
[15:52:54] [PASSED] 0x7DD5 (METEORLAKE)
[15:52:54] [PASSED] 0x6420 (LUNARLAKE)
[15:52:54] [PASSED] 0x64A0 (LUNARLAKE)
[15:52:54] [PASSED] 0x64B0 (LUNARLAKE)
[15:52:54] [PASSED] 0xE202 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE209 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE20B (BATTLEMAGE)
[15:52:54] [PASSED] 0xE20C (BATTLEMAGE)
[15:52:54] [PASSED] 0xE20D (BATTLEMAGE)
[15:52:54] [PASSED] 0xE210 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE211 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE212 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE216 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE220 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE221 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE222 (BATTLEMAGE)
[15:52:54] [PASSED] 0xE223 (BATTLEMAGE)
[15:52:54] [PASSED] 0xB080 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB081 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB082 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB083 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB084 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB085 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB086 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB087 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB08F (PANTHERLAKE)
[15:52:54] [PASSED] 0xB090 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB0A0 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB0A1 (PANTHERLAKE)
[15:52:54] [PASSED] 0xB0B0 (PANTHERLAKE)
[15:52:54] [PASSED] 0xFD80 (PANTHERLAKE)
[15:52:54] [PASSED] 0xFD81 (PANTHERLAKE)
[15:52:54] [PASSED] 0xD740 (NOVALAKE_S)
[15:52:54] [PASSED] 0xD741 (NOVALAKE_S)
[15:52:54] [PASSED] 0xD742 (NOVALAKE_S)
[15:52:54] [PASSED] 0xD743 (NOVALAKE_S)
[15:52:54] [PASSED] 0xD745 (NOVALAKE_S)
[15:52:54] [PASSED] 0xD74A (NOVALAKE_S)
[15:52:54] [PASSED] 0xD74B (NOVALAKE_S)
[15:52:54] [PASSED] 0x674C (CRESCENTISLAND)
[15:52:54] [PASSED] 0x674D (CRESCENTISLAND)
[15:52:54] [PASSED] 0x674E (CRESCENTISLAND)
[15:52:54] [PASSED] 0x674F (CRESCENTISLAND)
[15:52:54] [PASSED] 0x6750 (CRESCENTISLAND)
[15:52:54] [PASSED] 0x6751 (CRESCENTISLAND)
[15:52:54] [PASSED] 0x6752 (CRESCENTISLAND)
[15:52:54] [PASSED] 0x6753 (CRESCENTISLAND)
[15:52:54] [PASSED] 0x6754 (CRESCENTISLAND)
[15:52:54] [PASSED] 0x6755 (CRESCENTISLAND)
[15:52:54] [PASSED] 0x6756 (CRESCENTISLAND)
[15:52:54] [PASSED] 0xD74F (NOVALAKE_P)
[15:52:54] [PASSED] 0xD750 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD751 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD752 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD753 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD754 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD755 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD756 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD757 (NOVALAKE_P)
[15:52:54] [PASSED] 0xD75F (NOVALAKE_P)
[15:52:54] =============== [PASSED] check_platform_desc ===============
[15:52:54] ===================== [PASSED] xe_pci ======================
[15:52:54] ============= xe_rtp_tables_test (5 subtests) ==============
[15:52:54] ================== xe_rtp_table_gt_test  ===================
[15:52:54] [PASSED] gt_was/14011060649
[15:52:54] [PASSED] gt_was/14011059788
[15:52:54] [PASSED] gt_was/14015795083
[15:52:54] [PASSED] gt_was/16021867713
[15:52:54] [PASSED] gt_was/14019449301
[15:52:54] [PASSED] gt_was/16028005424
[15:52:54] [PASSED] gt_was/14026578760
[15:52:54] [PASSED] gt_was/1409420604
[15:52:54] [PASSED] gt_was/1408615072
[15:52:54] [PASSED] gt_was/22010523718
[15:52:54] [PASSED] gt_was/14011006942
[15:52:54] [PASSED] gt_was/14014830051
[15:52:54] [PASSED] gt_was/18018781329
[15:52:54] [PASSED] gt_was/1509235366
[15:52:54] [PASSED] gt_was/18018781329
[15:52:54] [PASSED] gt_was/16016694945
[15:52:54] [PASSED] gt_was/14018575942
[15:52:54] [PASSED] gt_was/22016670082
[15:52:54] [PASSED] gt_was/22016670082
[15:52:54] [PASSED] gt_was/14017421178
[15:52:54] [PASSED] gt_was/16025250150
[15:52:54] [PASSED] gt_was/14021871409
[15:52:54] [PASSED] gt_was/16021865536
[15:52:54] [PASSED] gt_was/14021486841
[15:52:54] [PASSED] gt_was/14025160223
[15:52:54] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[15:52:54] [PASSED] gt_was/14025635424
[15:52:54] [PASSED] gt_was/16028005424
[15:52:54] [PASSED] gt_was/15019958655
[15:52:54] ============== [PASSED] xe_rtp_table_gt_test ===============
[15:52:54] ================== xe_rtp_table_gt_test  ===================
[15:52:54] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[15:52:54] [PASSED] gt_tunings/Tuning: 32B Access Enable
[15:52:54] [PASSED] gt_tunings/Tuning: L3 cache
[15:52:54] [PASSED] gt_tunings/Tuning: L3 cache - media
[15:52:54] [PASSED] gt_tunings/Tuning: Compression Overfetch
[15:52:54] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[15:52:54] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[15:52:54] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[15:52:54] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[15:52:54] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[15:52:54] [PASSED] gt_tunings/Tuning: Stateless compression control
[15:52:54] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[15:52:54] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[15:52:54] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[15:52:54] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[15:52:54] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[15:52:54] ============== [PASSED] xe_rtp_table_gt_test ===============
[15:52:54] ================== xe_rtp_table_oob_test  ==================
[15:52:54] [PASSED] oob_was/1607983814
[15:52:54] [PASSED] oob_was/16010904313
[15:52:54] [PASSED] oob_was/18022495364
[15:52:54] [PASSED] oob_was/22012773006
[15:52:54] [PASSED] oob_was/14014475959
[15:52:54] [PASSED] oob_was/22011391025
[15:52:54] [PASSED] oob_was/22012727170
[15:52:54] [PASSED] oob_was/22012727685
[15:52:54] [PASSED] oob_was/22016596838
[15:52:54] [PASSED] oob_was/18020744125
[15:52:54] [PASSED] oob_was/1409600907
[15:52:54] [PASSED] oob_was/22014953428
[15:52:54] [PASSED] oob_was/16017236439
[15:52:54] [PASSED] oob_was/14019821291
[15:52:54] [PASSED] oob_was/14015076503
[15:52:54] [PASSED] oob_was/22016122933
[15:52:54] [PASSED] oob_was/14018913170
[15:52:54] [PASSED] oob_was/14018094691
[15:52:54] [PASSED] oob_was/18024947630
[15:52:54] [PASSED] oob_was/16022287689
[15:52:54] [PASSED] oob_was/13011645652
[15:52:54] [PASSED] oob_was/14022293748
[15:52:54] [PASSED] oob_was/22019794406
[15:52:54] [PASSED] oob_was/22019338487
[15:52:54] [PASSED] oob_was/16023588340
[15:52:54] [PASSED] oob_was/14019789679
[15:52:54] [PASSED] oob_was/14022866841
[15:52:54] [PASSED] oob_was/16021333562
[15:52:54] [PASSED] oob_was/14016712196
[15:52:54] [PASSED] oob_was/14015568240
[15:52:54] [PASSED] oob_was/18013179988
[15:52:54] [PASSED] oob_was/1508761755
[15:52:54] [PASSED] oob_was/16023105232
[15:52:54] [PASSED] oob_was/16026508708
[15:52:54] [PASSED] oob_was/14020001231
[15:52:54] [PASSED] oob_was/16023683509
[15:52:54] [PASSED] oob_was/14025515070
[15:52:54] [PASSED] oob_was/15015404425_disable
[15:52:54] [PASSED] oob_was/16026007364
[15:52:54] [PASSED] oob_was/14020316580
[15:52:54] [PASSED] oob_was/14025883347
[15:52:54] [PASSED] oob_was/16029380221
[15:52:54] [PASSED] oob_was/22022079272
[15:52:54] [PASSED] oob_was/16029897822
[15:52:54] [PASSED] oob_was/14026539277
[15:52:54] [PASSED] oob_was/14028564128
[15:52:54] [PASSED] oob_was/14027054324
[15:52:54] [PASSED] oob_was/14025941587
[15:52:54] [PASSED] oob_was/16030224309
[15:52:54] [PASSED] oob_was/14028709524
[15:52:54] [PASSED] oob_was/14028250015
[15:52:54] [PASSED] oob_was/16031259911
[15:52:54] [PASSED] oob_was/14028597154
[15:52:54] ============== [PASSED] xe_rtp_table_oob_test ==============
[15:52:54] ================ xe_rtp_table_dev_oob_test  ================
[15:52:54] [PASSED] device_oob_was/22010954014
[15:52:54] [PASSED] device_oob_was/15015404425
[15:52:54] [PASSED] device_oob_was/22019338487_display
[15:52:54] [PASSED] device_oob_was/14022085890
[15:52:54] [PASSED] device_oob_was/14026633728
[15:52:54] [PASSED] device_oob_was/14026746987
[15:52:54] [PASSED] device_oob_was/14026779378
[15:52:54] [PASSED] device_oob_was/14028586678
[15:52:54] [PASSED] device_oob_was/14028434957
[15:52:54] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[15:52:54] ========== xe_rtp_table_missing_upper_bound_test  ==========
[15:52:54] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[15:52:54] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[15:52:54] [PASSED] register_whitelist/1806527549
[15:52:54] [PASSED] register_whitelist/allow_read_ctx_timestamp
[15:52:54] [PASSED] register_whitelist/allow_read_queue_timestamp
[15:52:54] [PASSED] register_whitelist/16014440446
[15:52:54] [PASSED] register_whitelist/16017236439
[15:52:54] [PASSED] register_whitelist/16020183090
[15:52:54] [PASSED] register_whitelist/14024997852
[15:52:54] [PASSED] register_whitelist/14024997852
[15:52:54] [PASSED] register_whitelist/16032579288
[15:52:54] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[15:52:54] =============== [PASSED] xe_rtp_tables_test ================
[15:52:54] =================== xe_rtp (3 subtests) ====================
[15:52:54] =================== xe_rtp_rules_tests  ====================
[15:52:54] [PASSED] no
[15:52:54] [PASSED] yes
[15:52:54] [PASSED] no-and-no
[15:52:54] [PASSED] no-and-yes
[15:52:54] [PASSED] yes-and-no
[15:52:54] [PASSED] yes-and-yes
[15:52:54] [PASSED] no-or-no
[15:52:54] [PASSED] no-or-yes
[15:52:54] [PASSED] yes-or-no
[15:52:54] [PASSED] yes-or-yes
[15:52:54] [PASSED] no-yes-or-yes-no
[15:52:54] [PASSED] no-yes-or-yes-yes
[15:52:54] [PASSED] yes-yes-or-no-yes
[15:52:54] [PASSED] yes-yes-or-yes-yes
[15:52:54] [PASSED] no-no-or-yes-or-no
[15:52:54] [PASSED] or
[15:52:54] [PASSED] or-yes
[15:52:54] [PASSED] or-no
[15:52:54] [PASSED] yes-or
[15:52:54] [PASSED] no-or
[15:52:54] [PASSED] no-or-or-yes
[15:52:54] [PASSED] yes-or-or-no
[15:52:54] [PASSED] no-or-or-no
[15:52:54] [PASSED] missing-context-engine-class
[15:52:54] [PASSED] missing-context-engine-class-or-yes
[15:52:54] [PASSED] missing-context-engine-class-or-or-yes
[15:52:54] =============== [PASSED] xe_rtp_rules_tests ================
[15:52:54] =============== xe_rtp_process_to_sr_tests  ================
[15:52:54] [PASSED] coalesce-same-reg
[15:52:54] [PASSED] coalesce-same-reg-literal-and-func
[15:52:54] [PASSED] no-match-no-add
[15:52:54] [PASSED] two-regs-two-entries
[15:52:54] [PASSED] clr-one-set-other
[15:52:54] [PASSED] set-field
[15:52:54] [PASSED] conflict-duplicate
[15:52:54] [PASSED] conflict-not-disjoint
[15:52:54] [PASSED] conflict-not-disjoint-literal-and-func
[15:52:54] [PASSED] conflict-reg-type
[15:52:54] [PASSED] bad-mcr-reg-forced-to-regular
[15:52:54] [PASSED] bad-regular-reg-forced-to-mcr
[15:52:54] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[15:52:54] ================== xe_rtp_process_tests  ===================
[15:52:54] [PASSED] active1
[15:52:54] [PASSED] active2
[15:52:54] [PASSED] active-inactive
[15:52:54] [PASSED] inactive-active
[15:52:54] [PASSED] inactive-active-inactive
[15:52:54] [PASSED] inactive-inactive-inactive
[15:52:54] ============== [PASSED] xe_rtp_process_tests ===============
[15:52:54] ===================== [PASSED] xe_rtp ======================
[15:52:54] ==================== xe_wa (1 subtest) =====================
[15:52:54] ======================== xe_wa_gt  =========================
[15:52:54] [PASSED] TIGERLAKE B0
[15:52:54] [PASSED] DG1 A0
[15:52:54] [PASSED] DG1 B0
[15:52:54] [PASSED] ALDERLAKE_S A0
[15:52:54] [PASSED] ALDERLAKE_S B0
[15:52:54] [PASSED] ALDERLAKE_S C0
[15:52:54] [PASSED] ALDERLAKE_S D0
[15:52:54] [PASSED] ALDERLAKE_P A0
[15:52:54] [PASSED] ALDERLAKE_P B0
[15:52:54] [PASSED] ALDERLAKE_P C0
[15:52:54] [PASSED] ALDERLAKE_S RPLS D0
[15:52:54] [PASSED] ALDERLAKE_P RPLU E0
[15:52:54] [PASSED] DG2 G10 C0
[15:52:54] [PASSED] DG2 G11 B1
[15:52:54] [PASSED] DG2 G12 A1
[15:52:54] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[15:52:54] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[15:52:54] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[15:52:54] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[15:52:54] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[15:52:54] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[15:52:54] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[15:52:54] ==================== [PASSED] xe_wa_gt =====================
[15:52:54] ====================== [PASSED] xe_wa ======================
[15:52:54] ============================================================
[15:52:54] Testing complete. Ran 929 tests: passed: 900, skipped: 29
[15:52:54] Elapsed time: 42.360s total, 2.612s configuring, 38.931s building, 0.767s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[15:52:54] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:52:57] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:53:23] Starting KUnit Kernel (1/1)...
[15:53:23] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:53:23] ============ drm_test_pick_cmdline (2 subtests) ============
[15:53:23] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[15:53:23] =============== drm_test_pick_cmdline_named  ===============
[15:53:23] [PASSED] NTSC
[15:53:23] [PASSED] NTSC-J
[15:53:23] [PASSED] PAL
[15:53:23] [PASSED] PAL-M
[15:53:23] =========== [PASSED] drm_test_pick_cmdline_named ===========
[15:53:23] ============== [PASSED] drm_test_pick_cmdline ==============
[15:53:23] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[15:53:23] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[15:53:23] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[15:53:23] =========== drm_validate_clone_mode (2 subtests) ===========
[15:53:23] ============== drm_test_check_in_clone_mode  ===============
[15:53:23] [PASSED] in_clone_mode
[15:53:23] [PASSED] not_in_clone_mode
[15:53:23] ========== [PASSED] drm_test_check_in_clone_mode ===========
[15:53:23] =============== drm_test_check_valid_clones  ===============
[15:53:23] [PASSED] not_in_clone_mode
[15:53:23] [PASSED] valid_clone
[15:53:23] [PASSED] invalid_clone
[15:53:23] =========== [PASSED] drm_test_check_valid_clones ===========
[15:53:23] ============= [PASSED] drm_validate_clone_mode =============
[15:53:23] ============= drm_validate_modeset (1 subtest) =============
[15:53:23] [PASSED] drm_test_check_connector_changed_modeset
[15:53:23] ============== [PASSED] drm_validate_modeset ===============
[15:53:23] ====== drm_test_bridge_get_current_state (1 subtest) =======
[15:53:23] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[15:53:23] ======== [PASSED] drm_test_bridge_get_current_state ========
[15:53:23] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[15:53:23] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[15:53:23] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[15:53:23] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[15:53:23] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[15:53:23] ============== drm_bridge_alloc (2 subtests) ===============
[15:53:23] [PASSED] drm_test_drm_bridge_alloc_basic
[15:53:23] [PASSED] drm_test_drm_bridge_alloc_get_put
[15:53:23] ================ [PASSED] drm_bridge_alloc =================
[15:53:23] ============= drm_bridge_bus_fmt (5 subtests) ==============
[15:53:23] [PASSED] drm_test_bridge_rgb_yuv_rgb
[15:53:23] [PASSED] drm_test_bridge_must_convert_to_yuv444
[15:53:23] [PASSED] drm_test_bridge_hdmi_auto_rgb
[15:53:23] [PASSED] drm_test_bridge_auto_first
[15:53:23] [PASSED] drm_test_bridge_rgb_yuv_no_path
[15:53:23] =============== [PASSED] drm_bridge_bus_fmt ================
[15:53:23] ============== drm_bridge_chain (2 subtests) ===============
[15:53:23] [PASSED] drm_test_bridge_chain_callback_order
[15:53:23] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[15:53:23] ================ [PASSED] drm_bridge_chain =================
[15:53:23] ============= drm_cmdline_parser (40 subtests) =============
[15:53:23] [PASSED] drm_test_cmdline_force_d_only
[15:53:23] [PASSED] drm_test_cmdline_force_D_only_dvi
[15:53:23] [PASSED] drm_test_cmdline_force_D_only_hdmi
[15:53:23] [PASSED] drm_test_cmdline_force_D_only_not_digital
[15:53:23] [PASSED] drm_test_cmdline_force_e_only
[15:53:23] [PASSED] drm_test_cmdline_res
[15:53:23] [PASSED] drm_test_cmdline_res_vesa
[15:53:23] [PASSED] drm_test_cmdline_res_vesa_rblank
[15:53:23] [PASSED] drm_test_cmdline_res_rblank
[15:53:23] [PASSED] drm_test_cmdline_res_bpp
[15:53:23] [PASSED] drm_test_cmdline_res_refresh
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[15:53:23] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[15:53:23] [PASSED] drm_test_cmdline_res_margins_force_on
[15:53:23] [PASSED] drm_test_cmdline_res_vesa_margins
[15:53:23] [PASSED] drm_test_cmdline_name
[15:53:23] [PASSED] drm_test_cmdline_name_bpp
[15:53:23] [PASSED] drm_test_cmdline_name_option
[15:53:23] [PASSED] drm_test_cmdline_name_bpp_option
[15:53:23] [PASSED] drm_test_cmdline_rotate_0
[15:53:23] [PASSED] drm_test_cmdline_rotate_90
[15:53:23] [PASSED] drm_test_cmdline_rotate_180
[15:53:23] [PASSED] drm_test_cmdline_rotate_270
[15:53:23] [PASSED] drm_test_cmdline_hmirror
[15:53:23] [PASSED] drm_test_cmdline_vmirror
[15:53:23] [PASSED] drm_test_cmdline_margin_options
[15:53:23] [PASSED] drm_test_cmdline_multiple_options
[15:53:23] [PASSED] drm_test_cmdline_bpp_extra_and_option
[15:53:23] [PASSED] drm_test_cmdline_extra_and_option
[15:53:23] [PASSED] drm_test_cmdline_freestanding_options
[15:53:23] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[15:53:23] [PASSED] drm_test_cmdline_panel_orientation
[15:53:23] ================ drm_test_cmdline_invalid  =================
[15:53:23] [PASSED] margin_only
[15:53:23] [PASSED] interlace_only
[15:53:23] [PASSED] res_missing_x
[15:53:23] [PASSED] res_missing_y
[15:53:23] [PASSED] res_bad_y
[15:53:23] [PASSED] res_missing_y_bpp
[15:53:23] [PASSED] res_bad_bpp
[15:53:23] [PASSED] res_bad_refresh
[15:53:23] [PASSED] res_bpp_refresh_force_on_off
[15:53:23] [PASSED] res_invalid_mode
[15:53:23] [PASSED] res_bpp_wrong_place_mode
[15:53:23] [PASSED] name_bpp_refresh
[15:53:23] [PASSED] name_refresh
[15:53:23] [PASSED] name_refresh_wrong_mode
[15:53:23] [PASSED] name_refresh_invalid_mode
[15:53:23] [PASSED] rotate_multiple
[15:53:23] [PASSED] rotate_invalid_val
[15:53:23] [PASSED] rotate_truncated
[15:53:23] [PASSED] invalid_option
[15:53:23] [PASSED] invalid_tv_option
[15:53:23] [PASSED] truncated_tv_option
[15:53:23] ============ [PASSED] drm_test_cmdline_invalid =============
[15:53:23] =============== drm_test_cmdline_tv_options  ===============
[15:53:23] [PASSED] NTSC
[15:53:23] [PASSED] NTSC_443
[15:53:23] [PASSED] NTSC_J
[15:53:23] [PASSED] PAL
[15:53:23] [PASSED] PAL_M
[15:53:23] [PASSED] PAL_N
[15:53:23] [PASSED] SECAM
[15:53:23] [PASSED] MONO_525
[15:53:23] [PASSED] MONO_625
[15:53:23] =========== [PASSED] drm_test_cmdline_tv_options ===========
[15:53:23] =============== [PASSED] drm_cmdline_parser ================
[15:53:23] ========== drmm_connector_hdmi_init (31 subtests) ==========
[15:53:23] [PASSED] drm_test_connector_hdmi_init_valid
[15:53:23] [PASSED] drm_test_connector_hdmi_init_bpc_8
[15:53:23] [PASSED] drm_test_connector_hdmi_init_bpc_10
[15:53:23] [PASSED] drm_test_connector_hdmi_init_bpc_12
[15:53:23] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[15:53:23] [PASSED] drm_test_connector_hdmi_init_bpc_null
[15:53:23] [PASSED] drm_test_connector_hdmi_init_formats_empty
[15:53:23] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[15:53:23] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[15:53:23] [PASSED] supported_formats=0x9 yuv420_allowed=1
[15:53:23] [PASSED] supported_formats=0x9 yuv420_allowed=0
[15:53:23] [PASSED] supported_formats=0x5 yuv420_allowed=1
[15:53:23] [PASSED] supported_formats=0x5 yuv420_allowed=0
[15:53:23] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[15:53:23] [PASSED] drm_test_connector_hdmi_init_null_ddc
[15:53:23] [PASSED] drm_test_connector_hdmi_init_null_hdmi_funcs
[15:53:23] [PASSED] drm_test_connector_hdmi_init_null_product
[15:53:23] [PASSED] drm_test_connector_hdmi_init_null_vendor
[15:53:23] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[15:53:23] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[15:53:23] [PASSED] drm_test_connector_hdmi_init_product_valid
[15:53:23] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[15:53:23] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[15:53:23] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[15:53:23] ========= drm_test_connector_hdmi_init_type_valid  =========
[15:53:23] [PASSED] HDMI-A
[15:53:23] [PASSED] HDMI-B
[15:53:23] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[15:53:23] ======== drm_test_connector_hdmi_init_type_invalid  ========
[15:53:23] [PASSED] Unknown
[15:53:23] [PASSED] VGA
[15:53:23] [PASSED] DVI-I
[15:53:23] [PASSED] DVI-D
[15:53:23] [PASSED] DVI-A
[15:53:23] [PASSED] Composite
[15:53:23] [PASSED] SVIDEO
[15:53:23] [PASSED] LVDS
[15:53:23] [PASSED] Component
[15:53:23] [PASSED] DIN
[15:53:23] [PASSED] DP
[15:53:23] [PASSED] TV
[15:53:23] [PASSED] eDP
[15:53:23] [PASSED] Virtual
[15:53:23] [PASSED] DSI
[15:53:23] [PASSED] DPI
[15:53:23] [PASSED] Writeback
[15:53:23] [PASSED] SPI
[15:53:23] [PASSED] USB
[15:53:23] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[15:53:23] === drm_test_connector_hdmi_init_max_tmds_rate_inferred  ===
[15:53:23] [PASSED] unknown
[15:53:23] [PASSED] 1.0
[15:53:23] [PASSED] 1.1
[15:53:23] [PASSED] 1.2
[15:53:23] [PASSED] 1.3
[15:53:23] [PASSED] 1.4
[15:53:23] [PASSED] 2.0
[15:53:23] [PASSED] 2.1
[15:53:23] [PASSED] 2.2
[15:53:23] === [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_inferred ===
[15:53:23] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override
[15:53:23] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override_hdmi20
[15:53:23] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_at_limit
[15:53:23] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_off_limit
[15:53:23] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_no_version
[15:53:23] [PASSED] drm_test_connector_hdmi_init_scrambler_valid
[15:53:23] [PASSED] drm_test_connector_hdmi_init_scrambler_unsupported
[15:53:23] [PASSED] drm_test_connector_hdmi_init_scrambler_cb_ignored
[15:53:23] ==== drm_test_connector_hdmi_init_scrambler_missing_cb  ====
[15:53:23] [PASSED] scrambler_enable
[15:53:23] [PASSED] scrambler_disable
[15:53:23] [PASSED] scrambler_*
[15:53:23] === [PASSED] drm_test_connector_hdmi_init_scrambler_missing_cb ===
[15:53:23] ============ [PASSED] drmm_connector_hdmi_init =============
[15:53:23] ============= drmm_connector_init (3 subtests) =============
[15:53:23] [PASSED] drm_test_drmm_connector_init
[15:53:23] [PASSED] drm_test_drmm_connector_init_null_ddc
[15:53:23] ========= drm_test_drmm_connector_init_type_valid  =========
[15:53:23] [PASSED] Unknown
[15:53:23] [PASSED] VGA
[15:53:23] [PASSED] DVI-I
[15:53:23] [PASSED] DVI-D
[15:53:23] [PASSED] DVI-A
[15:53:23] [PASSED] Composite
[15:53:23] [PASSED] SVIDEO
[15:53:23] [PASSED] LVDS
[15:53:23] [PASSED] Component
[15:53:23] [PASSED] DIN
[15:53:23] [PASSED] DP
[15:53:23] [PASSED] HDMI-A
[15:53:23] [PASSED] HDMI-B
[15:53:23] [PASSED] TV
[15:53:23] [PASSED] eDP
[15:53:23] [PASSED] Virtual
[15:53:23] [PASSED] DSI
[15:53:23] [PASSED] DPI
[15:53:23] [PASSED] Writeback
[15:53:23] [PASSED] SPI
[15:53:23] [PASSED] USB
[15:53:23] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[15:53:23] =============== [PASSED] drmm_connector_init ===============
[15:53:23] ========= drm_connector_dynamic_init (6 subtests) ==========
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_init
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_init_properties
[15:53:23] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[15:53:23] [PASSED] Unknown
[15:53:23] [PASSED] VGA
[15:53:23] [PASSED] DVI-I
[15:53:23] [PASSED] DVI-D
[15:53:23] [PASSED] DVI-A
[15:53:23] [PASSED] Composite
[15:53:23] [PASSED] SVIDEO
[15:53:23] [PASSED] LVDS
[15:53:23] [PASSED] Component
[15:53:23] [PASSED] DIN
[15:53:23] [PASSED] DP
[15:53:23] [PASSED] HDMI-A
[15:53:23] [PASSED] HDMI-B
[15:53:23] [PASSED] TV
[15:53:23] [PASSED] eDP
[15:53:23] [PASSED] Virtual
[15:53:23] [PASSED] DSI
[15:53:23] [PASSED] DPI
[15:53:23] [PASSED] Writeback
[15:53:23] [PASSED] SPI
[15:53:23] [PASSED] USB
[15:53:23] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[15:53:23] ======== drm_test_drm_connector_dynamic_init_name  =========
[15:53:23] [PASSED] Unknown
[15:53:23] [PASSED] VGA
[15:53:23] [PASSED] DVI-I
[15:53:23] [PASSED] DVI-D
[15:53:23] [PASSED] DVI-A
[15:53:23] [PASSED] Composite
[15:53:23] [PASSED] SVIDEO
[15:53:23] [PASSED] LVDS
[15:53:23] [PASSED] Component
[15:53:23] [PASSED] DIN
[15:53:23] [PASSED] DP
[15:53:23] [PASSED] HDMI-A
[15:53:23] [PASSED] HDMI-B
[15:53:23] [PASSED] TV
[15:53:23] [PASSED] eDP
[15:53:23] [PASSED] Virtual
[15:53:23] [PASSED] DSI
[15:53:23] [PASSED] DPI
[15:53:23] [PASSED] Writeback
[15:53:23] [PASSED] SPI
[15:53:23] [PASSED] USB
[15:53:23] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[15:53:23] =========== [PASSED] drm_connector_dynamic_init ============
[15:53:23] ==== drm_connector_dynamic_register_early (4 subtests) =====
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[15:53:23] ====== [PASSED] drm_connector_dynamic_register_early =======
[15:53:23] ======= drm_connector_dynamic_register (7 subtests) ========
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[15:53:23] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[15:53:23] ========= [PASSED] drm_connector_dynamic_register ==========
[15:53:23] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[15:53:23] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[15:53:23] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[15:53:23] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[15:53:23] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[15:53:23] ========== drm_test_get_tv_mode_from_name_valid  ===========
[15:53:23] [PASSED] NTSC
[15:53:23] [PASSED] NTSC-443
[15:53:23] [PASSED] NTSC-J
[15:53:23] [PASSED] PAL
[15:53:23] [PASSED] PAL-M
[15:53:23] [PASSED] PAL-N
[15:53:23] [PASSED] SECAM
[15:53:23] [PASSED] Mono
[15:53:23] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[15:53:23] [PASSED] drm_test_get_tv_mode_from_name_truncated
[15:53:23] ============ [PASSED] drm_get_tv_mode_from_name ============
[15:53:23] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[15:53:23] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[15:53:23] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[15:53:23] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[15:53:23] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[15:53:23] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[15:53:23] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[15:53:23] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[15:53:23] [PASSED] VIC 96
[15:53:23] [PASSED] VIC 97
[15:53:23] [PASSED] VIC 101
[15:53:23] [PASSED] VIC 102
[15:53:23] [PASSED] VIC 106
[15:53:23] [PASSED] VIC 107
[15:53:23] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[15:53:23] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[15:53:23] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[15:53:23] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[15:53:23] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[15:53:23] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[15:53:23] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[15:53:23] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[15:53:23] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[15:53:23] [PASSED] Automatic
[15:53:23] [PASSED] Full
[15:53:23] [PASSED] Limited 16:235
[15:53:23] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[15:53:23] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[15:53:23] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[15:53:23] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[15:53:23] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[15:53:23] [PASSED] RGB
[15:53:23] [PASSED] YUV 4:2:0
[15:53:23] [PASSED] YUV 4:2:2
[15:53:23] [PASSED] YUV 4:4:4
[15:53:23] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[15:53:23] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[15:53:23] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[15:53:23] ============= drm_damage_helper (21 subtests) ==============
[15:53:23] [PASSED] drm_test_damage_iter_no_damage
[15:53:23] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[15:53:23] [PASSED] drm_test_damage_iter_no_damage_src_moved
[15:53:23] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[15:53:23] [PASSED] drm_test_damage_iter_no_damage_not_visible
[15:53:23] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[15:53:23] [PASSED] drm_test_damage_iter_no_damage_no_fb
[15:53:23] [PASSED] drm_test_damage_iter_simple_damage
[15:53:23] [PASSED] drm_test_damage_iter_single_damage
[15:53:23] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[15:53:23] [PASSED] drm_test_damage_iter_single_damage_outside_src
[15:53:23] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[15:53:23] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[15:53:23] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[15:53:23] [PASSED] drm_test_damage_iter_single_damage_src_moved
[15:53:23] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[15:53:23] [PASSED] drm_test_damage_iter_damage
[15:53:23] [PASSED] drm_test_damage_iter_damage_one_intersect
[15:53:23] [PASSED] drm_test_damage_iter_damage_one_outside
[15:53:23] [PASSED] drm_test_damage_iter_damage_src_moved
[15:53:23] [PASSED] drm_test_damage_iter_damage_not_visible
[15:53:23] ================ [PASSED] drm_damage_helper ================
[15:53:23] ============== drm_dp_mst_helper (3 subtests) ==============
[15:53:23] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[15:53:23] [PASSED] Clock 154000 BPP 30 DSC disabled
[15:53:23] [PASSED] Clock 234000 BPP 30 DSC disabled
[15:53:23] [PASSED] Clock 297000 BPP 24 DSC disabled
[15:53:23] [PASSED] Clock 332880 BPP 24 DSC enabled
[15:53:23] [PASSED] Clock 324540 BPP 24 DSC enabled
[15:53:23] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[15:53:23] ============== drm_test_dp_mst_calc_pbn_div  ===============
[15:53:23] [PASSED] Link rate 2000000 lane count 4
[15:53:23] [PASSED] Link rate 2000000 lane count 2
[15:53:23] [PASSED] Link rate 2000000 lane count 1
[15:53:23] [PASSED] Link rate 1350000 lane count 4
[15:53:23] [PASSED] Link rate 1350000 lane count 2
[15:53:23] [PASSED] Link rate 1350000 lane count 1
[15:53:23] [PASSED] Link rate 1000000 lane count 4
[15:53:23] [PASSED] Link rate 1000000 lane count 2
[15:53:23] [PASSED] Link rate 1000000 lane count 1
[15:53:23] [PASSED] Link rate 810000 lane count 4
[15:53:23] [PASSED] Link rate 810000 lane count 2
[15:53:23] [PASSED] Link rate 810000 lane count 1
[15:53:23] [PASSED] Link rate 540000 lane count 4
[15:53:23] [PASSED] Link rate 540000 lane count 2
[15:53:23] [PASSED] Link rate 540000 lane count 1
[15:53:23] [PASSED] Link rate 270000 lane count 4
[15:53:23] [PASSED] Link rate 270000 lane count 2
[15:53:23] [PASSED] Link rate 270000 lane count 1
[15:53:23] [PASSED] Link rate 162000 lane count 4
[15:53:23] [PASSED] Link rate 162000 lane count 2
[15:53:23] [PASSED] Link rate 162000 lane count 1
[15:53:23] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[15:53:23] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[15:53:23] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[15:53:23] [PASSED] DP_POWER_UP_PHY with port number
[15:53:23] [PASSED] DP_POWER_DOWN_PHY with port number
[15:53:23] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[15:53:23] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[15:53:23] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[15:53:23] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[15:53:23] [PASSED] DP_QUERY_PAYLOAD with port number
[15:53:23] [PASSED] DP_QUERY_PAYLOAD with VCPI
[15:53:23] [PASSED] DP_REMOTE_DPCD_READ with port number
[15:53:23] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[15:53:23] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[15:53:23] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[15:53:23] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[15:53:23] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[15:53:23] [PASSED] DP_REMOTE_I2C_READ with port number
[15:53:23] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[15:53:23] [PASSED] DP_REMOTE_I2C_READ with transactions array
[15:53:23] [PASSED] DP_REMOTE_I2C_WRITE with port number
[15:53:23] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[15:53:23] [PASSED] DP_REMOTE_I2C_WRITE with data array
[15:53:23] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[15:53:23] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[15:53:23] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[15:53:23] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[15:53:23] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[15:53:23] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[15:53:23] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[15:53:23] ================ [PASSED] drm_dp_mst_helper ================
[15:53:23] ================== drm_exec (7 subtests) ===================
[15:53:23] [PASSED] sanitycheck
[15:53:23] [PASSED] test_lock
[15:53:23] [PASSED] test_lock_unlock
[15:53:23] [PASSED] test_duplicates
[15:53:23] [PASSED] test_prepare
[15:53:23] [PASSED] test_prepare_array
[15:53:23] [PASSED] test_multiple_loops
[15:53:23] ==================== [PASSED] drm_exec =====================
[15:53:23] =========== drm_format_helper_test (17 subtests) ===========
[15:53:23] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[15:53:23] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[15:53:23] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[15:53:23] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[15:53:23] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[15:53:23] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[15:53:23] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[15:53:23] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[15:53:23] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[15:53:23] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[15:53:23] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[15:53:23] ============== drm_test_fb_xrgb8888_to_mono  ===============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[15:53:23] ==================== drm_test_fb_swab  =====================
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ================ [PASSED] drm_test_fb_swab =================
[15:53:23] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[15:53:23] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[15:53:23] [PASSED] single_pixel_source_buffer
[15:53:23] [PASSED] single_pixel_clip_rectangle
[15:53:23] [PASSED] well_known_colors
[15:53:23] [PASSED] destination_pitch
[15:53:23] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[15:53:23] ================= drm_test_fb_clip_offset  =================
[15:53:23] [PASSED] pass through
[15:53:23] [PASSED] horizontal offset
[15:53:23] [PASSED] vertical offset
[15:53:23] [PASSED] horizontal and vertical offset
[15:53:23] [PASSED] horizontal offset (custom pitch)
[15:53:23] [PASSED] vertical offset (custom pitch)
[15:53:23] [PASSED] horizontal and vertical offset (custom pitch)
[15:53:23] ============= [PASSED] drm_test_fb_clip_offset =============
[15:53:23] =================== drm_test_fb_memcpy  ====================
[15:53:23] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[15:53:23] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[15:53:23] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[15:53:23] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[15:53:23] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[15:53:23] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[15:53:23] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[15:53:23] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[15:53:23] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[15:53:23] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[15:53:23] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[15:53:23] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[15:53:23] =============== [PASSED] drm_test_fb_memcpy ================
[15:53:23] ============= [PASSED] drm_format_helper_test ==============
[15:53:23] ================= drm_format (18 subtests) =================
[15:53:23] [PASSED] drm_test_format_block_width_invalid
[15:53:23] [PASSED] drm_test_format_block_width_one_plane
[15:53:23] [PASSED] drm_test_format_block_width_two_plane
[15:53:23] [PASSED] drm_test_format_block_width_three_plane
[15:53:23] [PASSED] drm_test_format_block_width_tiled
[15:53:23] [PASSED] drm_test_format_block_height_invalid
[15:53:23] [PASSED] drm_test_format_block_height_one_plane
[15:53:23] [PASSED] drm_test_format_block_height_two_plane
[15:53:23] [PASSED] drm_test_format_block_height_three_plane
[15:53:23] [PASSED] drm_test_format_block_height_tiled
[15:53:23] [PASSED] drm_test_format_min_pitch_invalid
[15:53:23] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[15:53:23] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[15:53:23] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[15:53:23] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[15:53:23] [PASSED] drm_test_format_min_pitch_two_plane
[15:53:23] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[15:53:23] [PASSED] drm_test_format_min_pitch_tiled
[15:53:23] =================== [PASSED] drm_format ====================
[15:53:23] ============== drm_framebuffer (10 subtests) ===============
[15:53:23] ========== drm_test_framebuffer_check_src_coords  ==========
[15:53:23] [PASSED] Success: source fits into fb
[15:53:23] [PASSED] Fail: overflowing fb with x-axis coordinate
[15:53:23] [PASSED] Fail: overflowing fb with y-axis coordinate
[15:53:23] [PASSED] Fail: overflowing fb with source width
[15:53:23] [PASSED] Fail: overflowing fb with source height
[15:53:23] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[15:53:23] [PASSED] drm_test_framebuffer_cleanup
[15:53:23] =============== drm_test_framebuffer_create  ===============
[15:53:23] [PASSED] ABGR8888 normal sizes
[15:53:23] [PASSED] ABGR8888 max sizes
[15:53:23] [PASSED] ABGR8888 pitch greater than min required
[15:53:23] [PASSED] ABGR8888 pitch less than min required
[15:53:23] [PASSED] ABGR8888 Invalid width
[15:53:23] [PASSED] ABGR8888 Invalid buffer handle
[15:53:23] [PASSED] No pixel format
[15:53:23] [PASSED] ABGR8888 Width 0
[15:53:23] [PASSED] ABGR8888 Height 0
[15:53:23] [PASSED] ABGR8888 Out of bound height * pitch combination
[15:53:23] [PASSED] ABGR8888 Large buffer offset
[15:53:23] [PASSED] ABGR8888 Buffer offset for inexistent plane
[15:53:23] [PASSED] ABGR8888 Invalid flag
[15:53:23] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[15:53:23] [PASSED] ABGR8888 Valid buffer modifier
[15:53:23] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[15:53:23] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[15:53:23] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[15:53:23] [PASSED] NV12 Normal sizes
[15:53:23] [PASSED] NV12 Max sizes
[15:53:23] [PASSED] NV12 Invalid pitch
[15:53:23] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[15:53:23] [PASSED] NV12 different  modifier per-plane
[15:53:23] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[15:53:23] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[15:53:23] [PASSED] NV12 Modifier for inexistent plane
[15:53:23] [PASSED] NV12 Handle for inexistent plane
[15:53:23] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[15:53:23] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[15:53:23] [PASSED] YVU420 Normal sizes
[15:53:23] [PASSED] YVU420 Max sizes
[15:53:23] [PASSED] YVU420 Invalid pitch
[15:53:23] [PASSED] YVU420 Different pitches
[15:53:23] [PASSED] YVU420 Different buffer offsets/pitches
[15:53:23] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[15:53:23] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[15:53:23] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[15:53:23] [PASSED] YVU420 Valid modifier
[15:53:23] [PASSED] YVU420 Different modifiers per plane
[15:53:23] [PASSED] YVU420 Modifier for inexistent plane
[15:53:23] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[15:53:23] [PASSED] X0L2 Normal sizes
[15:53:23] [PASSED] X0L2 Max sizes
[15:53:23] [PASSED] X0L2 Invalid pitch
[15:53:23] [PASSED] X0L2 Pitch greater than minimum required
[15:53:23] [PASSED] X0L2 Handle for inexistent plane
[15:53:23] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[15:53:23] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[15:53:23] [PASSED] X0L2 Valid modifier
[15:53:23] [PASSED] X0L2 Modifier for inexistent plane
[15:53:23] =========== [PASSED] drm_test_framebuffer_create ===========
[15:53:23] [PASSED] drm_test_framebuffer_free
[15:53:23] [PASSED] drm_test_framebuffer_init
[15:53:23] [PASSED] drm_test_framebuffer_init_bad_format
[15:53:23] [PASSED] drm_test_framebuffer_init_dev_mismatch
[15:53:23] [PASSED] drm_test_framebuffer_lookup
[15:53:23] [PASSED] drm_test_framebuffer_lookup_inexistent
[15:53:23] [PASSED] drm_test_framebuffer_modifiers_not_supported
[15:53:23] ================= [PASSED] drm_framebuffer =================
[15:53:23] ================ drm_gem_shmem (8 subtests) ================
[15:53:23] [PASSED] drm_gem_shmem_test_obj_create
[15:53:23] [PASSED] drm_gem_shmem_test_obj_create_private
[15:53:23] [PASSED] drm_gem_shmem_test_pin_pages
[15:53:23] [PASSED] drm_gem_shmem_test_vmap
[15:53:23] [PASSED] drm_gem_shmem_test_get_sg_table
[15:53:23] [PASSED] drm_gem_shmem_test_get_pages_sgt
[15:53:23] [PASSED] drm_gem_shmem_test_madvise
[15:53:23] [PASSED] drm_gem_shmem_test_purge
[15:53:23] ================== [PASSED] drm_gem_shmem ==================
[15:53:23] === drm_atomic_helper_connector_hdmi_check (34 subtests) ===
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[15:53:23] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[15:53:23] [PASSED] Automatic
[15:53:23] [PASSED] Full
[15:53:23] [PASSED] Limited 16:235
[15:53:23] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[15:53:23] [PASSED] drm_test_check_disable_connector
[15:53:23] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[15:53:23] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[15:53:23] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[15:53:23] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[15:53:23] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[15:53:23] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[15:53:23] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[15:53:23] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[15:53:23] [PASSED] drm_test_check_output_bpc_dvi
[15:53:23] [PASSED] drm_test_check_output_bpc_format_vic_1
[15:53:23] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[15:53:23] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[15:53:23] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[15:53:23] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[15:53:23] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[15:53:23] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[15:53:23] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[15:53:23] [PASSED] drm_test_check_scrambler_needed_low_rate
[15:53:23] [PASSED] drm_test_check_scrambler_needed_high_rate
[15:53:23] [PASSED] drm_test_check_scrambler_needed_yuv420
[15:53:23] [PASSED] drm_test_check_scrambler_needed_deep_color
[15:53:23] [PASSED] drm_test_check_scrambler_needed_cleared
[15:53:23] ============ drm_test_check_hdmi_color_format  =============
[15:53:23] [PASSED] AUTO -> RGB
[15:53:23] [PASSED] YCBCR422 -> YUV422
[15:53:23] [PASSED] YCBCR420 -> YUV420
[15:53:23] [PASSED] YCBCR444 -> YUV444
[15:53:23] [PASSED] RGB -> RGB
[15:53:23] ======== [PASSED] drm_test_check_hdmi_color_format =========
[15:53:23] ======== drm_test_check_hdmi_color_format_420_only  ========
[15:53:23] [PASSED] RGB should fail
[15:53:23] [PASSED] YUV444 should fail
[15:53:23] [PASSED] YUV422 should fail
[15:53:23] [PASSED] YUV420 should work
[15:53:23] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[15:53:23] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[15:53:23] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[15:53:23] [PASSED] drm_test_check_broadcast_rgb_value
[15:53:23] [PASSED] drm_test_check_bpc_8_value
[15:53:23] [PASSED] drm_test_check_bpc_10_value
[15:53:23] [PASSED] drm_test_check_bpc_12_value
[15:53:23] [PASSED] drm_test_check_format_value
[15:53:23] [PASSED] drm_test_check_tmds_char_value
[15:53:23] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[15:53:23]  drm_atomic_helper_connector_hdmi_mode_valid (10 subtests) =
[15:53:23] [PASSED] drm_test_check_mode_valid
[15:53:23] [PASSED] drm_test_check_mode_valid_reject
[15:53:23] [PASSED] drm_test_check_mode_valid_reject_rate
[15:53:23] [PASSED] drm_test_check_mode_valid_reject_max_clock
[15:53:23] [PASSED] drm_test_check_mode_valid_reject_inferred_max_tmds_char_rate
[15:53:23] [PASSED] drm_test_check_mode_valid_connector_max_tmds_char_rate_precedes_driver_hook
[15:53:23] [PASSED] drm_test_check_mode_valid_driver_hook_limits_connector_max_tmds_char_rate
[15:53:23] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[15:53:23] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[15:53:23] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[15:53:23] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[15:53:23] = drm_atomic_helper_connector_hdmi_infoframes (6 subtests) =
[15:53:23] [PASSED] drm_test_check_infoframes
[15:53:23] ============== drm_test_check_spd_infoframe  ===============
[15:53:23] [PASSED] shorter-than-field
[15:53:23] [PASSED] whole-field
[15:53:23] ========== [PASSED] drm_test_check_spd_infoframe ===========
[15:53:23] [PASSED] drm_test_check_reject_avi_infoframe
[15:53:23] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[15:53:23] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[15:53:23] [PASSED] drm_test_check_reject_audio_infoframe
[15:53:23] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[15:53:23] ================= drm_managed (2 subtests) =================
[15:53:23] [PASSED] drm_test_managed_release_action
[15:53:23] [PASSED] drm_test_managed_run_action
[15:53:23] =================== [PASSED] drm_managed ===================
[15:53:23] =================== drm_mm (6 subtests) ====================
[15:53:23] [PASSED] drm_test_mm_init
[15:53:23] [PASSED] drm_test_mm_debug
[15:53:23] [PASSED] drm_test_mm_align32
[15:53:23] [PASSED] drm_test_mm_align64
[15:53:23] [PASSED] drm_test_mm_lowest
[15:53:23] [PASSED] drm_test_mm_highest
[15:53:23] ===================== [PASSED] drm_mm ======================
[15:53:23] ============= drm_modes_analog_tv (5 subtests) =============
[15:53:23] [PASSED] drm_test_modes_analog_tv_mono_576i
[15:53:23] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[15:53:23] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[15:53:23] [PASSED] drm_test_modes_analog_tv_pal_576i
[15:53:23] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[15:53:23] =============== [PASSED] drm_modes_analog_tv ===============
[15:53:23] ============== drm_panic_helper (3 subtests) ===============
[15:53:23] ============= drm_test_panic_screen_user_map  ==============
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:53:23] ========= [PASSED] drm_test_panic_screen_user_map ==========
[15:53:23] ============= drm_test_panic_screen_user_page  =============
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:53:23] ========= [PASSED] drm_test_panic_screen_user_page =========
[15:53:23] ========== drm_test_panic_screen_user_set_pixel  ===========
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:53:23] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[15:53:23] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[15:53:23] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[15:53:23] ================ [PASSED] drm_panic_helper =================
[15:53:23] ============== drm_plane_helper (2 subtests) ===============
[15:53:23] =============== drm_test_check_plane_state  ================
[15:53:23] [PASSED] clipping_simple
[15:53:23] [PASSED] clipping_rotate_reflect
[15:53:23] [PASSED] positioning_simple
[15:53:23] [PASSED] upscaling
[15:53:23] [PASSED] downscaling
[15:53:23] [PASSED] rounding1
[15:53:23] [PASSED] rounding2
[15:53:23] [PASSED] rounding3
[15:53:23] [PASSED] rounding4
[15:53:23] =========== [PASSED] drm_test_check_plane_state ============
[15:53:23] =========== drm_test_check_invalid_plane_state  ============
[15:53:23] [PASSED] positioning_invalid
[15:53:23] [PASSED] upscaling_invalid
[15:53:23] [PASSED] downscaling_invalid
[15:53:23] ======= [PASSED] drm_test_check_invalid_plane_state ========
[15:53:23] ================ [PASSED] drm_plane_helper =================
[15:53:23] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[15:53:23] ====== drm_test_connector_helper_tv_get_modes_check  =======
[15:53:23] [PASSED] None
[15:53:23] [PASSED] PAL
[15:53:23] [PASSED] NTSC
[15:53:23] [PASSED] Both, NTSC Default
[15:53:23] [PASSED] Both, PAL Default
[15:53:23] [PASSED] Both, NTSC Default, with PAL on command-line
[15:53:23] [PASSED] Both, PAL Default, with NTSC on command-line
[15:53:23] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[15:53:23] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[15:53:23] ================== drm_rect (10 subtests) ==================
[15:53:23] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[15:53:23] [PASSED] drm_test_rect_clip_scaled_not_clipped
[15:53:23] [PASSED] drm_test_rect_clip_scaled_clipped
[15:53:23] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[15:53:23] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[15:53:23] ================= drm_test_rect_intersect  =================
[15:53:23] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[15:53:23] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[15:53:23] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[15:53:23] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[15:53:23] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[15:53:23] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[15:53:23] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[15:53:23] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[15:53:23] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[15:53:23] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[15:53:23] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[15:53:23] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[15:53:23] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[15:53:23] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[15:53:23] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[15:53:23] ============= [PASSED] drm_test_rect_intersect =============
[15:53:23] ================ drm_test_rect_calc_hscale  ================
[15:53:23] [PASSED] normal use
[15:53:23] [PASSED] out of max range
[15:53:23] [PASSED] out of min range
[15:53:23] [PASSED] zero dst
[15:53:23] [PASSED] negative src
[15:53:23] [PASSED] negative dst
[15:53:23] ============ [PASSED] drm_test_rect_calc_hscale ============
[15:53:23] ================ drm_test_rect_calc_vscale  ================
[15:53:23] [PASSED] normal use
[15:53:23] [PASSED] out of max range
[15:53:23] [PASSED] out of min range
[15:53:23] [PASSED] zero dst
[15:53:23] [PASSED] negative src
[15:53:23] [PASSED] negative dst
[15:53:23] ============ [PASSED] drm_test_rect_calc_vscale ============
[15:53:23] ================== drm_test_rect_rotate  ===================
[15:53:23] [PASSED] reflect-x
[15:53:23] [PASSED] reflect-y
[15:53:23] [PASSED] rotate-0
[15:53:23] [PASSED] rotate-90
[15:53:23] [PASSED] rotate-180
[15:53:23] [PASSED] rotate-270
[15:53:23] ============== [PASSED] drm_test_rect_rotate ===============
[15:53:23] ================ drm_test_rect_rotate_inv  =================
[15:53:23] [PASSED] reflect-x
[15:53:23] [PASSED] reflect-y
[15:53:23] [PASSED] rotate-0
[15:53:23] [PASSED] rotate-90
[15:53:23] [PASSED] rotate-180
[15:53:23] [PASSED] rotate-270
[15:53:23] ============ [PASSED] drm_test_rect_rotate_inv =============
[15:53:23] ==================== [PASSED] drm_rect =====================
[15:53:23] ============ drm_sysfb_modeset_test (1 subtest) ============
[15:53:23] ============ drm_test_sysfb_build_fourcc_list  =============
[15:53:23] [PASSED] no native formats
[15:53:23] [PASSED] XRGB8888 as native format
[15:53:23] [PASSED] remove duplicates
[15:53:23] [PASSED] convert alpha formats
[15:53:23] [PASSED] random formats
[15:53:23] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[15:53:23] ============= [PASSED] drm_sysfb_modeset_test ==============
[15:53:23] ================== drm_fixp (2 subtests) ===================
[15:53:23] [PASSED] drm_test_int2fixp
[15:53:23] [PASSED] drm_test_sm2fixp
[15:53:23] ==================== [PASSED] drm_fixp =====================
[15:53:23] ============================================================
[15:53:23] Testing complete. Ran 701 tests: passed: 701
[15:53:23] Elapsed time: 29.086s total, 2.584s configuring, 26.031s building, 0.434s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[15:53:23] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:53:26] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:53:37] Starting KUnit Kernel (1/1)...
[15:53:37] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:53:37] ================= ttm_device (5 subtests) ==================
[15:53:37] [PASSED] ttm_device_init_basic
[15:53:37] [PASSED] ttm_device_init_multiple
[15:53:37] [PASSED] ttm_device_fini_basic
[15:53:37] [PASSED] ttm_device_init_no_vma_man
[15:53:37] ================== ttm_device_init_pools  ==================
[15:53:37] [PASSED] No DMA allocations, no DMA32 required
[15:53:37] [PASSED] DMA allocations, DMA32 required
[15:53:37] [PASSED] No DMA allocations, DMA32 required
[15:53:37] [PASSED] DMA allocations, no DMA32 required
[15:53:37] ============== [PASSED] ttm_device_init_pools ==============
[15:53:37] =================== [PASSED] ttm_device ====================
[15:53:37] ================== ttm_pool (8 subtests) ===================
[15:53:37] ================== ttm_pool_alloc_basic  ===================
[15:53:37] [PASSED] One page
[15:53:37] [PASSED] More than one page
[15:53:37] [PASSED] Above the allocation limit
[15:53:37] [PASSED] One page, with coherent DMA mappings enabled
[15:53:37] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[15:53:37] ============== [PASSED] ttm_pool_alloc_basic ===============
[15:53:37] ============== ttm_pool_alloc_basic_dma_addr  ==============
[15:53:37] [PASSED] One page
[15:53:37] [PASSED] More than one page
[15:53:37] [PASSED] Above the allocation limit
[15:53:37] [PASSED] One page, with coherent DMA mappings enabled
[15:53:37] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[15:53:37] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[15:53:37] [PASSED] ttm_pool_alloc_order_caching_match
[15:53:37] [PASSED] ttm_pool_alloc_caching_mismatch
[15:53:37] [PASSED] ttm_pool_alloc_order_mismatch
[15:53:37] [PASSED] ttm_pool_free_dma_alloc
[15:53:37] [PASSED] ttm_pool_free_no_dma_alloc
[15:53:37] [PASSED] ttm_pool_fini_basic
[15:53:37] ==================== [PASSED] ttm_pool =====================
[15:53:37] ================ ttm_resource (8 subtests) =================
[15:53:37] ================= ttm_resource_init_basic  =================
[15:53:37] [PASSED] Init resource in TTM_PL_SYSTEM
[15:53:37] [PASSED] Init resource in TTM_PL_VRAM
[15:53:37] [PASSED] Init resource in a private placement
[15:53:37] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[15:53:37] ============= [PASSED] ttm_resource_init_basic =============
[15:53:37] [PASSED] ttm_resource_init_pinned
[15:53:37] [PASSED] ttm_resource_fini_basic
[15:53:37] [PASSED] ttm_resource_manager_init_basic
[15:53:37] [PASSED] ttm_resource_manager_usage_basic
[15:53:37] [PASSED] ttm_resource_manager_set_used_basic
[15:53:37] [PASSED] ttm_sys_man_alloc_basic
[15:53:37] [PASSED] ttm_sys_man_free_basic
[15:53:37] ================== [PASSED] ttm_resource ===================
[15:53:37] =================== ttm_tt (15 subtests) ===================
[15:53:37] ==================== ttm_tt_init_basic  ====================
[15:53:37] [PASSED] Page-aligned size
[15:53:37] [PASSED] Extra pages requested
[15:53:37] ================ [PASSED] ttm_tt_init_basic ================
[15:53:37] [PASSED] ttm_tt_init_misaligned
[15:53:37] [PASSED] ttm_tt_fini_basic
[15:53:37] [PASSED] ttm_tt_fini_sg
[15:53:37] [PASSED] ttm_tt_fini_shmem
[15:53:37] [PASSED] ttm_tt_create_basic
[15:53:37] [PASSED] ttm_tt_create_invalid_bo_type
[15:53:37] [PASSED] ttm_tt_create_ttm_exists
[15:53:37] [PASSED] ttm_tt_create_failed
[15:53:37] [PASSED] ttm_tt_destroy_basic
[15:53:37] [PASSED] ttm_tt_populate_null_ttm
[15:53:37] [PASSED] ttm_tt_populate_populated_ttm
[15:53:37] [PASSED] ttm_tt_unpopulate_basic
[15:53:37] [PASSED] ttm_tt_unpopulate_empty_ttm
[15:53:37] [PASSED] ttm_tt_swapin_basic
[15:53:37] ===================== [PASSED] ttm_tt ======================
[15:53:37] =================== ttm_bo (14 subtests) ===================
[15:53:37] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[15:53:37] [PASSED] Cannot be interrupted and sleeps
[15:53:37] [PASSED] Cannot be interrupted, locks straight away
[15:53:37] [PASSED] Can be interrupted, sleeps
[15:53:37] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[15:53:37] [PASSED] ttm_bo_reserve_locked_no_sleep
[15:53:37] [PASSED] ttm_bo_reserve_no_wait_ticket
[15:53:37] [PASSED] ttm_bo_reserve_double_resv
[15:53:37] [PASSED] ttm_bo_reserve_interrupted
[15:53:37] [PASSED] ttm_bo_reserve_deadlock
[15:53:37] [PASSED] ttm_bo_unreserve_basic
[15:53:37] [PASSED] ttm_bo_unreserve_pinned
[15:53:37] [PASSED] ttm_bo_unreserve_bulk
[15:53:37] [PASSED] ttm_bo_fini_basic
[15:53:37] [PASSED] ttm_bo_fini_shared_resv
[15:53:37] [PASSED] ttm_bo_pin_basic
[15:53:37] [PASSED] ttm_bo_pin_unpin_resource
[15:53:37] [PASSED] ttm_bo_multiple_pin_one_unpin
[15:53:37] ===================== [PASSED] ttm_bo ======================
[15:53:37] ============== ttm_bo_validate (22 subtests) ===============
[15:53:37] ============== ttm_bo_init_reserved_sys_man  ===============
[15:53:37] [PASSED] Buffer object for userspace
[15:53:37] [PASSED] Kernel buffer object
[15:53:37] [PASSED] Shared buffer object
[15:53:37] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[15:53:37] ============== ttm_bo_init_reserved_mock_man  ==============
[15:53:37] [PASSED] Buffer object for userspace
[15:53:37] [PASSED] Kernel buffer object
[15:53:37] [PASSED] Shared buffer object
[15:53:37] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[15:53:37] [PASSED] ttm_bo_init_reserved_resv
[15:53:37] ================== ttm_bo_validate_basic  ==================
[15:53:37] [PASSED] Buffer object for userspace
[15:53:37] [PASSED] Kernel buffer object
[15:53:37] [PASSED] Shared buffer object
[15:53:37] ============== [PASSED] ttm_bo_validate_basic ==============
[15:53:37] [PASSED] ttm_bo_validate_invalid_placement
[15:53:37] ============= ttm_bo_validate_same_placement  ==============
[15:53:37] [PASSED] System manager
[15:53:37] [PASSED] VRAM manager
[15:53:37] ========= [PASSED] ttm_bo_validate_same_placement ==========
[15:53:37] [PASSED] ttm_bo_validate_failed_alloc
[15:53:37] [PASSED] ttm_bo_validate_pinned
[15:53:37] [PASSED] ttm_bo_validate_busy_placement
[15:53:37] ================ ttm_bo_validate_multihop  =================
[15:53:37] [PASSED] Buffer object for userspace
[15:53:37] [PASSED] Kernel buffer object
[15:53:37] [PASSED] Shared buffer object
[15:53:37] ============ [PASSED] ttm_bo_validate_multihop =============
[15:53:37] ========== ttm_bo_validate_no_placement_signaled  ==========
[15:53:37] [PASSED] Buffer object in system domain, no page vector
[15:53:37] [PASSED] Buffer object in system domain with an existing page vector
[15:53:37] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[15:53:37] ======== ttm_bo_validate_no_placement_not_signaled  ========
[15:53:37] [PASSED] Buffer object for userspace
[15:53:37] [PASSED] Kernel buffer object
[15:53:37] [PASSED] Shared buffer object
[15:53:37] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[15:53:37] [PASSED] ttm_bo_validate_move_fence_signaled
[15:53:37] ========= ttm_bo_validate_move_fence_not_signaled  =========
[15:53:37] [PASSED] Waits for GPU
[15:53:37] [PASSED] Tries to lock straight away
[15:53:37] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[15:53:37] [PASSED] ttm_bo_validate_swapout
[15:53:37] [PASSED] ttm_bo_validate_happy_evict
[15:53:37] [PASSED] ttm_bo_validate_all_pinned_evict
[15:53:37] [PASSED] ttm_bo_validate_allowed_only_evict
[15:53:37] [PASSED] ttm_bo_validate_deleted_evict
[15:53:37] [PASSED] ttm_bo_validate_busy_domain_evict
[15:53:37] [PASSED] ttm_bo_validate_evict_gutting
[15:53:37] [PASSED] ttm_bo_validate_recursive_evict
[15:53:37] ================= [PASSED] ttm_bo_validate =================
[15:53:37] ============================================================
[15:53:37] Testing complete. Ran 102 tests: passed: 102
[15:53:37] Elapsed time: 13.341s total, 2.619s configuring, 10.507s building, 0.186s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[15:53:37] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:53:39] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:53:49] Starting KUnit Kernel (1/1)...
[15:53:49] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:53:49] =============== dma-buf-fence (12 subtests) ================
[15:53:49] [PASSED] test_sanitycheck
[15:53:49] [PASSED] test_signaling
[15:53:49] [PASSED] test_add_callback
[15:53:49] [PASSED] test_late_add_callback
[15:53:49] [PASSED] test_rm_callback
[15:53:49] [PASSED] test_late_rm_callback
[15:53:49] [PASSED] test_status
[15:53:49] [PASSED] test_error
[15:53:49] [PASSED] test_wait
[15:53:49] [PASSED] test_wait_timeout
[15:53:49] [PASSED] test_stub
[15:53:49] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[15:53:49] ================== [PASSED] dma-buf-fence ==================
[15:53:49] ============ dma-buf-fence-chain (11 subtests) =============
[15:53:49] [PASSED] test_sanitycheck
[15:53:49] [PASSED] test_find_seqno
[15:53:49] [PASSED] test_find_signaled
[15:53:49] [PASSED] test_find_out_of_order
[15:53:54] [PASSED] test_find_gap
[15:53:54] [PASSED] test_find_race
[15:53:54] [PASSED] test_signal_forward
[15:53:54] [PASSED] test_signal_backward
[15:53:54] [PASSED] test_wait_forward
[15:53:54] [PASSED] test_wait_backward
[15:53:54] [PASSED] test_wait_random
[15:53:54] =============== [PASSED] dma-buf-fence-chain ===============
[15:53:54] ============ dma-buf-fence-unwrap (11 subtests) ============
[15:53:54] [PASSED] test_sanitycheck
[15:53:54] [PASSED] test_unwrap_array
[15:53:54] [PASSED] test_unwrap_chain
[15:53:54] [PASSED] test_unwrap_chain_array
[15:53:54] [PASSED] test_unwrap_merge
[15:53:54] [PASSED] test_unwrap_merge_duplicate
[15:53:54] [PASSED] test_unwrap_merge_seqno
[15:53:54] [PASSED] test_unwrap_merge_order
[15:53:54] [PASSED] test_unwrap_merge_complex
[15:53:54] [PASSED] test_unwrap_merge_complex_seqno
[15:53:54] [PASSED] test_dedup_empty
[15:53:54] ============== [PASSED] dma-buf-fence-unwrap ===============
[15:53:54] ================ dma-buf-resv (5 subtests) =================
[15:53:54] [PASSED] test_sanitycheck
[15:53:54] ===================== test_signaling  ======================
[15:53:54] [PASSED] kernel
[15:53:54] [PASSED] write
[15:53:54] [PASSED] read
[15:53:54] [PASSED] bookkeep
[15:53:54] ================= [PASSED] test_signaling ==================
[15:53:54] ====================== test_for_each  ======================
[15:53:54] [PASSED] kernel
[15:53:54] [PASSED] write
[15:53:54] [PASSED] read
[15:53:54] [PASSED] bookkeep
[15:53:54] ================== [PASSED] test_for_each ==================
[15:53:54] ================= test_for_each_unlocked  ==================
[15:53:54] [PASSED] kernel
[15:53:54] [PASSED] write
[15:53:54] [PASSED] read
[15:53:54] [PASSED] bookkeep
[15:53:54] ============= [PASSED] test_for_each_unlocked ==============
[15:53:54] ===================== test_get_fences  =====================
[15:53:54] [PASSED] kernel
[15:53:54] [PASSED] write
[15:53:54] [PASSED] read
[15:53:54] [PASSED] bookkeep
[15:53:54] ================= [PASSED] test_get_fences =================
[15:53:54] ================== [PASSED] dma-buf-resv ===================
[15:53:54] ============================================================
[15:53:54] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[15:53:54] Elapsed time: 16.924s total, 2.576s configuring, 9.076s building, 5.264s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


