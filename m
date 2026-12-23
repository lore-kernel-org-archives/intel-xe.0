Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C92606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:36:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA3E810F191;
	Wed, 23 Dec 2026 11:36:42 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5600610F0B2;
 Wed, 23 Dec 2026 11:36:41 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/xe/pagefault=3A_Wake_a_wor?=
 =?utf-8?q?ker_which_is_asleep_for_a_new_page_fault?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rahul Kumar Rai via B4 Relay"
 <devnull+learn.rahul.rai.gmail.com@kernel.org>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 23 Dec 2026 11:36:41 -0000
Message-ID: <179802580134.54229.9130605906060364277@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
In-Reply-To: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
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

Series: drm/xe/pagefault: Wake a worker which is asleep for a new page fault
URL   : https://patchwork.freedesktop.org/series/182572/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[11:34:27] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[11:34:32] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[11:34:53] Starting KUnit Kernel (1/1)...
[11:34:53] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[11:34:53] ================= gpu_buddy (15 subtests) ==================
[11:34:53] [PASSED] gpu_test_buddy_alloc_limit
[11:34:53] [PASSED] gpu_test_buddy_alloc_optimistic
[11:34:53] [PASSED] gpu_test_buddy_alloc_pessimistic
[11:34:53] [PASSED] gpu_test_buddy_alloc_pathological
[11:34:53] [PASSED] gpu_test_buddy_alloc_contiguous
[11:34:53] [PASSED] gpu_test_buddy_alloc_clear
[11:34:53] [PASSED] gpu_test_buddy_alloc_range
[11:34:53] [PASSED] gpu_test_buddy_alloc_range_bias
[11:34:53] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[11:34:54] [PASSED] gpu_test_buddy_fragmentation_performance
[11:34:55] [PASSED] gpu_test_buddy_dirty_tracker_performance
[11:34:55] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[11:34:55] [PASSED] gpu_test_buddy_offset_aligned_allocation
[11:34:55] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[11:34:55] [PASSED] gpu_test_buddy_addr_to_block
[11:34:55] ==================== [PASSED] gpu_buddy ====================
[11:34:55] ============================================================
[11:34:55] Testing complete. Ran 15 tests: passed: 15
[11:34:55] Elapsed time: 27.882s total, 5.075s configuring, 20.539s building, 2.185s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[11:34:55] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[11:34:58] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[11:35:36] Starting KUnit Kernel (1/1)...
[11:35:36] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[11:35:37] ================ xe_ggtt_iov (10 subtests) =================
[11:35:37] [PASSED] init_shared_pf
[11:35:37] [PASSED] init_partial_overlap
[11:35:37] [PASSED] alloc_usable_pool_low
[11:35:37] [PASSED] alloc_shareable_pool_high
[11:35:37] [PASSED] alloc_partial_overlap
[11:35:37] [PASSED] alloc_partial_overlap_usable_full
[11:35:37] [PASSED] alloc_partial_overlap_shareable_full
[11:35:37] [PASSED] alloc_shareable_pool_unavailable
[11:35:37] [PASSED] alloc_shareable_pool_oversized
[11:35:37] [PASSED] alloc_shareable_aligned_addr
[11:35:37] =================== [PASSED] xe_ggtt_iov ===================
[11:35:37] =================== xe_ggtt (3 subtests) ===================
[11:35:37] [PASSED] init_native
[11:35:37] [PASSED] alloc_usable_pool_native
[11:35:37] [PASSED] alloc_usable_pool_oversized
[11:35:37] ===================== [PASSED] xe_ggtt =====================
[11:35:37] ================== guc_buf (11 subtests) ===================
[11:35:37] [PASSED] test_smallest
[11:35:37] [PASSED] test_largest
[11:35:37] [PASSED] test_granular
[11:35:37] [PASSED] test_unique
[11:35:37] [PASSED] test_overlap
[11:35:37] [PASSED] test_reusable
[11:35:37] [PASSED] test_too_big
[11:35:37] [PASSED] test_flush
[11:35:37] [PASSED] test_lookup
[11:35:37] [PASSED] test_data
[11:35:37] [PASSED] test_class
[11:35:37] ===================== [PASSED] guc_buf =====================
[11:35:37] =================== guc_dbm (9 subtests) ===================
[11:35:37] [PASSED] test_init_out_of_range
[11:35:37] [PASSED] test_empty
[11:35:37] [PASSED] test_default
[11:35:37] ======================== test_size  ========================
[11:35:37] [PASSED] 4
[11:35:37] [PASSED] 8
[11:35:37] [PASSED] 32
[11:35:37] [PASSED] 256
[11:35:37] ==================== [PASSED] test_size ====================
[11:35:37] ======================= test_reuse  ========================
[11:35:37] [PASSED] 4
[11:35:37] [PASSED] 8
[11:35:37] [PASSED] 32
[11:35:37] [PASSED] 256
[11:35:37] =================== [PASSED] test_reuse ====================
[11:35:37] =================== test_range_overlap  ====================
[11:35:37] [PASSED] 4
[11:35:37] [PASSED] 8
[11:35:37] [PASSED] 32
[11:35:37] [PASSED] 256
[11:35:37] =============== [PASSED] test_range_overlap ================
[11:35:37] =================== test_range_compact  ====================
[11:35:37] [PASSED] 4
[11:35:37] [PASSED] 8
[11:35:37] [PASSED] 32
[11:35:37] [PASSED] 256
[11:35:37] =============== [PASSED] test_range_compact ================
[11:35:37] [PASSED] test_used_usable
[11:35:37] [PASSED] test_release_usable_range
[11:35:37] ===================== [PASSED] guc_dbm =====================
[11:35:37] ================= guc_dbm_pf (15 subtests) =================
[11:35:37] [PASSED] test_init_shared
[11:35:37] ==================== test_range_spare  =====================
[11:35:37] [PASSED] 4
[11:35:37] [PASSED] 8
[11:35:37] [PASSED] 32
[11:35:37] [PASSED] 256
[11:35:37] ================ [PASSED] test_range_spare =================
[11:35:37] [PASSED] test_limits
[11:35:37] [PASSED] test_overlap
[11:35:37] [PASSED] test_overlap_alloc
[11:35:37] [PASSED] test_overlap_release
[11:35:37] [PASSED] test_overlap_partial_init
[11:35:37] [PASSED] test_overlap_partial_shared_range_blocking
[11:35:37] [PASSED] test_used_shareable
[11:35:37] [PASSED] test_used_mixed
[11:35:37] [PASSED] test_release_shareable_range
[11:35:37] [PASSED] test_split_boundaries
[11:35:37] [PASSED] test_shareable_quota
[11:35:37] [PASSED] test_shareable_spare
[11:35:37] [PASSED] test_shareable_spare_fragmented_tail
[11:35:37] =================== [PASSED] guc_dbm_pf ====================
[11:35:37] ================== guc_idm (22 subtests) ===================
[11:35:37] [PASSED] bad_init
[11:35:37] [PASSED] no_init
[11:35:37] [PASSED] init_fini
[11:35:37] [PASSED] check_init_small
[11:35:37] [PASSED] check_init_shared
[11:35:37] [PASSED] check_used
[11:35:37] [PASSED] check_quota
[11:35:37] [PASSED] check_all
[11:35:37] [PASSED] check_limits
[11:35:37] [PASSED] check_overlap
[11:35:37] [PASSED] check_overlap_alloc
[11:35:37] [PASSED] check_overlap_release
[11:35:37] [PASSED] check_overlap_partial_init
[11:35:37] [PASSED] check_overlap_partial_shared_range_blocking
[11:35:37] [PASSED] check_used_usable
[11:35:37] [PASSED] check_used_shareable
[11:35:37] [PASSED] check_used_mixed
[11:35:37] [PASSED] check_release_usable_range
[11:35:37] [PASSED] check_release_shareable_range
[11:35:37] [PASSED] check_split_boundaries
[11:35:37] [PASSED] check_shareable_spare
[11:35:37] [PASSED] check_shareable_spare_fragmented_tail
[11:35:37] ===================== [PASSED] guc_idm =====================
[11:35:37] ============== guc_klv_helpers (14 subtests) ===============
[11:35:37] [PASSED] test_count
[11:35:37] [PASSED] test_print_nested
[11:35:37] [PASSED] test_encode_u32
[11:35:37] [PASSED] test_encode_u64
[11:35:37] [PASSED] test_encode_string
[11:35:37] [PASSED] test_encode_object_raw
[11:35:37] [PASSED] test_encode_object_klv
[11:35:37] [PASSED] test_encode_object_nested
[11:35:37] [PASSED] test_encode_object_basic
[11:35:37] ===================== test_decode_u16  =====================
[11:35:37] [PASSED] empty
[11:35:37] [PASSED] valid
[11:35:37] [PASSED] max
[11:35:37] [PASSED] big
[11:35:37] [PASSED] long
[11:35:37] ================= [PASSED] test_decode_u16 =================
[11:35:37] ===================== test_decode_u32  =====================
[11:35:37] [PASSED] empty
[11:35:37] [PASSED] valid
[11:35:37] [PASSED] max
[11:35:37] [PASSED] long
[11:35:37] ================= [PASSED] test_decode_u32 =================
[11:35:37] ===================== test_decode_u64  =====================
[11:35:37] [PASSED] empty
[11:35:37] [PASSED] short
[11:35:37] [PASSED] valid
[11:35:37] [PASSED] max
[11:35:37] [PASSED] long
[11:35:37] ================= [PASSED] test_decode_u64 =================
[11:35:37] ===================== test_decode_str  =====================
[11:35:37] [PASSED] empty
[11:35:37] [PASSED] one
[11:35:37] [PASSED] one_trash
[11:35:37] [PASSED] two
[11:35:37] [PASSED] two_trash
[11:35:37] [PASSED] three
[11:35:37] [PASSED] dword
[11:35:37] [PASSED] four
[11:35:37] [PASSED] five
[11:35:37] [PASSED] six
[11:35:37] [PASSED] seven
[11:35:37] [PASSED] qword
[11:35:37] ================= [PASSED] test_decode_str =================
[11:35:37] [PASSED] test_print
[11:35:37] ================= [PASSED] guc_klv_helpers =================
[11:35:37] ================== xe_guc_log (1 subtest) ==================
[11:35:37] =================== test_add_crash_dump  ===================
[11:35:37] [PASSED] zero_size
[11:35:37] [PASSED] single_chunk_all_zero
[11:35:37] [PASSED] single_chunk_nonzero
[11:35:37] [PASSED] span_two_chunks_all_zero
[11:35:37] [PASSED] span_two_chunks_nonzero_in_first
[11:35:37] [PASSED] span_two_chunks_nonzero_in_second
[11:35:37] [PASSED] span_three_chunks_nonzero_last_byte
[11:35:37] [PASSED] end_at_snapshot_size_all_zero
[11:35:37] [PASSED] end_at_snapshot_size_nonzero
[11:35:37] =============== [PASSED] test_add_crash_dump ===============
[11:35:37] =================== [PASSED] xe_guc_log ====================
[11:35:37] =================== xe_log (6 subtests) ====================
[11:35:37] [PASSED] demo_cper
[11:35:37] [PASSED] demo_dmesg
[11:35:37] [PASSED] test_cper_null_xe
[11:35:37] ======================= test_dmesg  ========================
[11:35:37] [PASSED] test_fatal
[11:35:37] [PASSED] test_fatal_tile
[11:35:37] [PASSED] test_fatal_gt
[11:35:37] [PASSED] test_fatal_comp
[11:35:37] [PASSED] test_fatal_comp_tile
[11:35:37] [PASSED] test_fatal_comp_gt
[11:35:37] [PASSED] test_fatal_all
[11:35:37] [PASSED] test_recoverable
[11:35:37] [PASSED] test_recoverable_tile
[11:35:37] [PASSED] test_recoverable_gt
[11:35:37] [PASSED] test_recoverable_comp
[11:35:37] [PASSED] test_recoverable_comp_tile
[11:35:37] [PASSED] test_recoverable_comp_gt
[11:35:37] [PASSED] test_recoverable_all
[11:35:37] [PASSED] test_info
[11:35:37] [PASSED] test_info_tile
[11:35:37] [PASSED] test_info_gt
[11:35:37] [PASSED] test_info_err
[11:35:37] [PASSED] test_info_comp
[11:35:37] [PASSED] test_info_comp_tile
[11:35:37] [PASSED] test_info_comp_gt
[11:35:37] [PASSED] test_info_all
[11:35:37] [PASSED] test_hw_fatal
[11:35:37] [PASSED] test_hw_recoverable
[11:35:37] [PASSED] test_hw_corrected
[11:35:37] [PASSED] test_hw_informational
[11:35:37] =================== [PASSED] test_dmesg ====================
[11:35:37] ====================== test_sw_cper  =======================
[11:35:37] [PASSED] sw-fatal-errno
[11:35:37] [PASSED] sw-recoverable-errno
[11:35:37] [PASSED] sw-corrected
[11:35:37] [PASSED] sw-informational
[11:35:37] [PASSED] sw-with-error-class
[11:35:37] ================== [PASSED] test_sw_cper ===================
[11:35:37] ====================== test_invalid  =======================
[11:35:37] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[11:35:37] ================== [SKIPPED] test_invalid ==================
[11:35:37] ===================== [PASSED] xe_log ======================
[11:35:37] ================== no_relay (3 subtests) ===================
[11:35:37] [PASSED] xe_drops_guc2pf_if_not_ready
[11:35:37] [PASSED] xe_drops_guc2vf_if_not_ready
[11:35:37] [PASSED] xe_rejects_send_if_not_ready
[11:35:37] ==================== [PASSED] no_relay =====================
[11:35:37] ================== pf_relay (14 subtests) ==================
[11:35:37] [PASSED] pf_rejects_guc2pf_too_short
[11:35:37] [PASSED] pf_rejects_guc2pf_too_long
[11:35:37] [PASSED] pf_rejects_guc2pf_no_payload
[11:35:37] [PASSED] pf_fails_no_payload
[11:35:37] [PASSED] pf_fails_bad_origin
[11:35:37] [PASSED] pf_fails_bad_type
[11:35:37] [PASSED] pf_txn_reports_error
[11:35:37] [PASSED] pf_txn_sends_pf2guc
[11:35:37] [PASSED] pf_sends_pf2guc
[11:35:37] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[11:35:37] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[11:35:37] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[11:35:37] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[11:35:37] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[11:35:37] ==================== [PASSED] pf_relay =====================
[11:35:37] ================== vf_relay (3 subtests) ===================
[11:35:37] [PASSED] vf_rejects_guc2vf_too_short
[11:35:37] [PASSED] vf_rejects_guc2vf_too_long
[11:35:37] [PASSED] vf_rejects_guc2vf_no_payload
[11:35:37] ==================== [PASSED] vf_relay =====================
[11:35:37] ================ pf_gt_config (9 subtests) =================
[11:35:37] [PASSED] fair_contexts_1vf
[11:35:37] [PASSED] fair_doorbells_1vf
[11:35:37] [PASSED] fair_ggtt_1vf
[11:35:37] ====================== fair_vram_1vf  ======================
[11:35:37] [PASSED] 3.50 GiB
[11:35:37] [PASSED] 11.5 GiB
[11:35:37] [PASSED] 15.5 GiB
[11:35:37] [PASSED] 31.5 GiB
[11:35:37] [PASSED] 63.5 GiB
[11:35:37] [PASSED] 1.91 GiB
[11:35:37] ================== [PASSED] fair_vram_1vf ==================
[11:35:37] ================ fair_vram_1vf_admin_only  =================
[11:35:37] [PASSED] 3.50 GiB
[11:35:37] [PASSED] 11.5 GiB
[11:35:37] [PASSED] 15.5 GiB
[11:35:37] [PASSED] 31.5 GiB
[11:35:37] [PASSED] 63.5 GiB
[11:35:37] [PASSED] 1.91 GiB
[11:35:37] ============ [PASSED] fair_vram_1vf_admin_only =============
[11:35:37] ====================== fair_contexts  ======================
[11:35:37] [PASSED] 1 VF
[11:35:37] [PASSED] 2 VFs
[11:35:37] [PASSED] 3 VFs
[11:35:37] [PASSED] 4 VFs
[11:35:37] [PASSED] 5 VFs
[11:35:37] [PASSED] 6 VFs
[11:35:37] [PASSED] 7 VFs
[11:35:37] [PASSED] 8 VFs
[11:35:37] [PASSED] 9 VFs
[11:35:37] [PASSED] 10 VFs
[11:35:37] [PASSED] 11 VFs
[11:35:37] [PASSED] 12 VFs
[11:35:37] [PASSED] 13 VFs
[11:35:37] [PASSED] 14 VFs
[11:35:37] [PASSED] 15 VFs
[11:35:37] [PASSED] 16 VFs
[11:35:37] [PASSED] 17 VFs
[11:35:37] [PASSED] 18 VFs
[11:35:37] [PASSED] 19 VFs
[11:35:37] [PASSED] 20 VFs
[11:35:37] [PASSED] 21 VFs
[11:35:37] [PASSED] 22 VFs
[11:35:37] [PASSED] 23 VFs
[11:35:37] [PASSED] 24 VFs
[11:35:37] [PASSED] 25 VFs
[11:35:37] [PASSED] 26 VFs
[11:35:37] [PASSED] 27 VFs
[11:35:37] [PASSED] 28 VFs
[11:35:37] [PASSED] 29 VFs
[11:35:37] [PASSED] 30 VFs
[11:35:37] [PASSED] 31 VFs
[11:35:37] [PASSED] 32 VFs
[11:35:37] [PASSED] 33 VFs
[11:35:37] [PASSED] 34 VFs
[11:35:37] [PASSED] 35 VFs
[11:35:37] [PASSED] 36 VFs
[11:35:37] [PASSED] 37 VFs
[11:35:37] [PASSED] 38 VFs
[11:35:37] [PASSED] 39 VFs
[11:35:37] [PASSED] 40 VFs
[11:35:37] [PASSED] 41 VFs
[11:35:37] [PASSED] 42 VFs
[11:35:37] [PASSED] 43 VFs
[11:35:37] [PASSED] 44 VFs
[11:35:37] [PASSED] 45 VFs
[11:35:37] [PASSED] 46 VFs
[11:35:37] [PASSED] 47 VFs
[11:35:37] [PASSED] 48 VFs
[11:35:37] [PASSED] 49 VFs
[11:35:37] [PASSED] 50 VFs
[11:35:37] [PASSED] 51 VFs
[11:35:37] [PASSED] 52 VFs
[11:35:37] [PASSED] 53 VFs
[11:35:37] [PASSED] 54 VFs
[11:35:37] [PASSED] 55 VFs
[11:35:37] [PASSED] 56 VFs
[11:35:37] [PASSED] 57 VFs
[11:35:37] [PASSED] 58 VFs
[11:35:37] [PASSED] 59 VFs
[11:35:37] [PASSED] 60 VFs
[11:35:37] [PASSED] 61 VFs
[11:35:37] [PASSED] 62 VFs
[11:35:37] [PASSED] 63 VFs
[11:35:37] ================== [PASSED] fair_contexts ==================
[11:35:37] ===================== fair_doorbells  ======================
[11:35:37] [PASSED] 1 VF
[11:35:37] [PASSED] 2 VFs
[11:35:37] [PASSED] 3 VFs
[11:35:37] [PASSED] 4 VFs
[11:35:37] [PASSED] 5 VFs
[11:35:37] [PASSED] 6 VFs
[11:35:37] [PASSED] 7 VFs
[11:35:37] [PASSED] 8 VFs
[11:35:37] [PASSED] 9 VFs
[11:35:37] [PASSED] 10 VFs
[11:35:37] [PASSED] 11 VFs
[11:35:37] [PASSED] 12 VFs
[11:35:37] [PASSED] 13 VFs
[11:35:37] [PASSED] 14 VFs
[11:35:37] [PASSED] 15 VFs
[11:35:37] [PASSED] 16 VFs
[11:35:37] [PASSED] 17 VFs
[11:35:37] [PASSED] 18 VFs
[11:35:37] [PASSED] 19 VFs
[11:35:37] [PASSED] 20 VFs
[11:35:37] [PASSED] 21 VFs
[11:35:37] [PASSED] 22 VFs
[11:35:37] [PASSED] 23 VFs
[11:35:37] [PASSED] 24 VFs
[11:35:37] [PASSED] 25 VFs
[11:35:37] [PASSED] 26 VFs
[11:35:37] [PASSED] 27 VFs
[11:35:37] [PASSED] 28 VFs
[11:35:37] [PASSED] 29 VFs
[11:35:37] [PASSED] 30 VFs
[11:35:37] [PASSED] 31 VFs
[11:35:37] [PASSED] 32 VFs
[11:35:37] [PASSED] 33 VFs
[11:35:37] [PASSED] 34 VFs
[11:35:37] [PASSED] 35 VFs
[11:35:37] [PASSED] 36 VFs
[11:35:37] [PASSED] 37 VFs
[11:35:37] [PASSED] 38 VFs
[11:35:37] [PASSED] 39 VFs
[11:35:37] [PASSED] 40 VFs
[11:35:37] [PASSED] 41 VFs
[11:35:37] [PASSED] 42 VFs
[11:35:37] [PASSED] 43 VFs
[11:35:37] [PASSED] 44 VFs
[11:35:37] [PASSED] 45 VFs
[11:35:37] [PASSED] 46 VFs
[11:35:37] [PASSED] 47 VFs
[11:35:37] [PASSED] 48 VFs
[11:35:37] [PASSED] 49 VFs
[11:35:37] [PASSED] 50 VFs
[11:35:37] [PASSED] 51 VFs
[11:35:37] [PASSED] 52 VFs
[11:35:37] [PASSED] 53 VFs
[11:35:37] [PASSED] 54 VFs
[11:35:37] [PASSED] 55 VFs
[11:35:37] [PASSED] 56 VFs
[11:35:37] [PASSED] 57 VFs
[11:35:37] [PASSED] 58 VFs
[11:35:37] [PASSED] 59 VFs
[11:35:37] [PASSED] 60 VFs
[11:35:37] [PASSED] 61 VFs
[11:35:37] [PASSED] 62 VFs
[11:35:37] [PASSED] 63 VFs
[11:35:37] ================= [PASSED] fair_doorbells ==================
[11:35:37] ======================== fair_ggtt  ========================
[11:35:37] [PASSED] 1 VF
[11:35:37] [PASSED] 2 VFs
[11:35:37] [PASSED] 3 VFs
[11:35:37] [PASSED] 4 VFs
[11:35:37] [PASSED] 5 VFs
[11:35:37] [PASSED] 6 VFs
[11:35:37] [PASSED] 7 VFs
[11:35:37] [PASSED] 8 VFs
[11:35:37] [PASSED] 9 VFs
[11:35:37] [PASSED] 10 VFs
[11:35:37] [PASSED] 11 VFs
[11:35:37] [PASSED] 12 VFs
[11:35:37] [PASSED] 13 VFs
[11:35:37] [PASSED] 14 VFs
[11:35:37] [PASSED] 15 VFs
[11:35:37] [PASSED] 16 VFs
[11:35:37] [PASSED] 17 VFs
[11:35:37] [PASSED] 18 VFs
[11:35:37] [PASSED] 19 VFs
[11:35:37] [PASSED] 20 VFs
[11:35:37] [PASSED] 21 VFs
[11:35:37] [PASSED] 22 VFs
[11:35:37] [PASSED] 23 VFs
[11:35:37] [PASSED] 24 VFs
[11:35:37] [PASSED] 25 VFs
[11:35:37] [PASSED] 26 VFs
[11:35:37] [PASSED] 27 VFs
[11:35:37] [PASSED] 28 VFs
[11:35:37] [PASSED] 29 VFs
[11:35:37] [PASSED] 30 VFs
[11:35:37] [PASSED] 31 VFs
[11:35:37] [PASSED] 32 VFs
[11:35:37] [PASSED] 33 VFs
[11:35:37] [PASSED] 34 VFs
[11:35:37] [PASSED] 35 VFs
[11:35:37] [PASSED] 36 VFs
[11:35:37] [PASSED] 37 VFs
[11:35:37] [PASSED] 38 VFs
[11:35:37] [PASSED] 39 VFs
[11:35:37] [PASSED] 40 VFs
[11:35:37] [PASSED] 41 VFs
[11:35:37] [PASSED] 42 VFs
[11:35:37] [PASSED] 43 VFs
[11:35:37] [PASSED] 44 VFs
[11:35:37] [PASSED] 45 VFs
[11:35:37] [PASSED] 46 VFs
[11:35:37] [PASSED] 47 VFs
[11:35:37] [PASSED] 48 VFs
[11:35:37] [PASSED] 49 VFs
[11:35:37] [PASSED] 50 VFs
[11:35:37] [PASSED] 51 VFs
[11:35:37] [PASSED] 52 VFs
[11:35:37] [PASSED] 53 VFs
[11:35:37] [PASSED] 54 VFs
[11:35:37] [PASSED] 55 VFs
[11:35:37] [PASSED] 56 VFs
[11:35:37] [PASSED] 57 VFs
[11:35:37] [PASSED] 58 VFs
[11:35:37] [PASSED] 59 VFs
[11:35:37] [PASSED] 60 VFs
[11:35:37] [PASSED] 61 VFs
[11:35:37] [PASSED] 62 VFs
[11:35:37] [PASSED] 63 VFs
[11:35:37] ==================== [PASSED] fair_ggtt ====================
[11:35:37] ======================== fair_vram  ========================
[11:35:37] [PASSED] 1 VF
[11:35:37] [PASSED] 2 VFs
[11:35:37] [PASSED] 3 VFs
[11:35:37] [PASSED] 4 VFs
[11:35:37] [PASSED] 5 VFs
[11:35:37] [PASSED] 6 VFs
[11:35:37] [PASSED] 7 VFs
[11:35:37] [PASSED] 8 VFs
[11:35:37] [PASSED] 9 VFs
[11:35:37] [PASSED] 10 VFs
[11:35:37] [PASSED] 11 VFs
[11:35:37] [PASSED] 12 VFs
[11:35:37] [PASSED] 13 VFs
[11:35:37] [PASSED] 14 VFs
[11:35:37] [PASSED] 15 VFs
[11:35:37] [PASSED] 16 VFs
[11:35:37] [PASSED] 17 VFs
[11:35:37] [PASSED] 18 VFs
[11:35:37] [PASSED] 19 VFs
[11:35:37] [PASSED] 20 VFs
[11:35:37] [PASSED] 21 VFs
[11:35:37] [PASSED] 22 VFs
[11:35:37] [PASSED] 23 VFs
[11:35:37] [PASSED] 24 VFs
[11:35:37] [PASSED] 25 VFs
[11:35:37] [PASSED] 26 VFs
[11:35:37] [PASSED] 27 VFs
[11:35:37] [PASSED] 28 VFs
[11:35:37] [PASSED] 29 VFs
[11:35:37] [PASSED] 30 VFs
[11:35:37] [PASSED] 31 VFs
[11:35:37] [PASSED] 32 VFs
[11:35:37] [PASSED] 33 VFs
[11:35:37] [PASSED] 34 VFs
[11:35:37] [PASSED] 35 VFs
[11:35:37] [PASSED] 36 VFs
[11:35:37] [PASSED] 37 VFs
[11:35:37] [PASSED] 38 VFs
[11:35:37] [PASSED] 39 VFs
[11:35:37] [PASSED] 40 VFs
[11:35:37] [PASSED] 41 VFs
[11:35:37] [PASSED] 42 VFs
[11:35:37] [PASSED] 43 VFs
[11:35:37] [PASSED] 44 VFs
[11:35:37] [PASSED] 45 VFs
[11:35:37] [PASSED] 46 VFs
[11:35:37] [PASSED] 47 VFs
[11:35:37] [PASSED] 48 VFs
[11:35:37] [PASSED] 49 VFs
[11:35:37] [PASSED] 50 VFs
[11:35:37] [PASSED] 51 VFs
[11:35:37] [PASSED] 52 VFs
[11:35:37] [PASSED] 53 VFs
[11:35:37] [PASSED] 54 VFs
[11:35:37] [PASSED] 55 VFs
[11:35:37] [PASSED] 56 VFs
[11:35:37] [PASSED] 57 VFs
[11:35:37] [PASSED] 58 VFs
[11:35:37] [PASSED] 59 VFs
[11:35:37] [PASSED] 60 VFs
[11:35:37] [PASSED] 61 VFs
[11:35:37] [PASSED] 62 VFs
[11:35:37] [PASSED] 63 VFs
[11:35:37] ==================== [PASSED] fair_vram ====================
[11:35:37] ================== [PASSED] pf_gt_config ===================
[11:35:37] ===================== lmtt (1 subtest) =====================
[11:35:37] ======================== test_ops  =========================
[11:35:37] [PASSED] 2-level
[11:35:37] [PASSED] multi-level
[11:35:37] ==================== [PASSED] test_ops =====================
[11:35:37] ====================== [PASSED] lmtt =======================
[11:35:37] ================= sriov_packet (1 subtest) =================
[11:35:37] [PASSED] test_descriptor_init
[11:35:37] ================== [PASSED] sriov_packet ===================
[11:35:37] ================ pf_profiles (30 subtests) =================
[11:35:37] [PASSED] import_valid
[11:35:37] [PASSED] import_without_version
[11:35:37] [PASSED] import_version_not_first
[11:35:37] [PASSED] import_concatenated
[11:35:37] [PASSED] import_concatenated_is_atomic
[11:35:37] [PASSED] import_unsupported_major
[11:35:37] [PASSED] import_newer_minor
[11:35:37] [PASSED] import_other_device
[11:35:37] [PASSED] import_same_name_other_device
[11:35:37] [PASSED] import_duplicate_is_atomic
[11:35:37] [PASSED] import_already_imported
[11:35:37] [PASSED] import_duplicate_keys
[11:35:37] [PASSED] import_missing_keys
[11:35:37] [PASSED] import_zero_values
[11:35:37] [PASSED] import_invalid_num_vfs
[11:35:37] [PASSED] import_over_max_vfs
[11:35:37] [PASSED] import_invalid_pf_priority
[11:35:37] [PASSED] import_invalid_vf_priority
[11:35:37] [PASSED] import_invalid_name
[11:35:37] [PASSED] import_invalid_description
[11:35:37] [PASSED] import_invalid_devids
[11:35:37] [PASSED] import_too_many_profiles
[11:35:37] [PASSED] import_invalid_blob_size
[11:35:37] [PASSED] replace_profiles
[11:35:37] [PASSED] replace_invalid_keeps_profiles
[11:35:37] [PASSED] replace_other_device_keeps_profiles
[11:35:37] [PASSED] replace_empty_deletes_all
[11:35:37] [PASSED] replace_frees_space
[11:35:37] [PASSED] replace_busy
[11:35:37] [PASSED] replace_held
[11:35:37] =================== [PASSED] pf_profiles ===================
[11:35:37] ================= pf_service (11 subtests) =================
[11:35:37] [PASSED] pf_negotiate_any
[11:35:37] [PASSED] pf_negotiate_base_match
[11:35:37] [PASSED] pf_negotiate_base_newer
[11:35:37] [PASSED] pf_negotiate_base_next
[11:35:37] [SKIPPED] pf_negotiate_base_older (no older minor)
[11:35:37] [PASSED] pf_negotiate_base_prev
[11:35:37] [PASSED] pf_negotiate_latest_match
[11:35:37] [PASSED] pf_negotiate_latest_newer
[11:35:37] [PASSED] pf_negotiate_latest_next
[11:35:37] [SKIPPED] pf_negotiate_latest_older (no older minor)
[11:35:37] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[11:35:37] =================== [PASSED] pf_service ====================
[11:35:37] ================= xe_guc_g2g (2 subtests) ==================
[11:35:37] ============== xe_live_guc_g2g_kunit_default  ==============
[11:35:37] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[11:35:37] ============== xe_live_guc_g2g_kunit_allmem  ===============
[11:35:37] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[11:35:37] =================== [SKIPPED] xe_guc_g2g ===================
[11:35:37] =================== xe_mocs (2 subtests) ===================
[11:35:37] ================ xe_live_mocs_kernel_kunit  ================
[11:35:37] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[11:35:37] ================ xe_live_mocs_reset_kunit  =================
[11:35:37] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[11:35:37] ==================== [SKIPPED] xe_mocs =====================
[11:35:37] ================= xe_migrate (3 subtests) ==================
[11:35:37] ================= xe_migrate_sanity_kunit  =================
[11:35:37] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[11:35:37] ================== xe_validate_ccs_kunit  ==================
[11:35:37] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[11:35:37] ============= xe_migrate_access_memory_kunit  ==============
[11:35:37] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[11:35:37] =================== [SKIPPED] xe_migrate ===================
[11:35:37] ================== xe_dma_buf (1 subtest) ==================
[11:35:37] ==================== xe_dma_buf_kunit  =====================
[11:35:37] ================ [SKIPPED] xe_dma_buf_kunit ================
[11:35:37] =================== [SKIPPED] xe_dma_buf ===================
[11:35:37] ================= xe_bo_shrink (1 subtest) =================
[11:35:37] =================== xe_bo_shrink_kunit  ====================
[11:35:37] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[11:35:37] ================== [SKIPPED] xe_bo_shrink ==================
[11:35:37] ==================== xe_bo (2 subtests) ====================
[11:35:37] ================== xe_ccs_migrate_kunit  ===================
[11:35:37] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[11:35:37] ==================== xe_bo_evict_kunit  ====================
[11:35:37] =============== [SKIPPED] xe_bo_evict_kunit ================
[11:35:37] ===================== [SKIPPED] xe_bo ======================
[11:35:37] =================== xe_any (9 subtests) ====================
[11:35:37] [PASSED] test_to_xe
[11:35:37] [PASSED] test_to_dev
[11:35:37] [PASSED] test_to_pdev
[11:35:37] [PASSED] test_to_drm
[11:35:37] [PASSED] test_if_pdev
[11:35:37] [PASSED] test_if_xe
[11:35:37] [PASSED] test_if_tile
[11:35:37] [PASSED] test_if_gt
[11:35:37] [PASSED] test_to_id
[11:35:37] ===================== [PASSED] xe_any ======================
[11:35:37] ==================== args (13 subtests) ====================
[11:35:37] [PASSED] count_args_test
[11:35:37] [PASSED] call_args_example
[11:35:37] [PASSED] call_args_test
[11:35:37] [PASSED] drop_first_arg_example
[11:35:37] [PASSED] drop_first_arg_test
[11:35:37] [PASSED] first_arg_example
[11:35:37] [PASSED] first_arg_test
[11:35:37] [PASSED] last_arg_example
[11:35:37] [PASSED] last_arg_test
[11:35:37] [PASSED] pick_arg_example
[11:35:37] [PASSED] if_args_example
[11:35:37] [PASSED] if_args_test
[11:35:37] [PASSED] sep_comma_example
[11:35:37] ====================== [PASSED] args =======================
[11:35:37] =================== xe_pci (3 subtests) ====================
[11:35:37] ==================== check_graphics_ip  ====================
[11:35:37] [PASSED] 12.00 Xe_LP
[11:35:37] [PASSED] 12.10 Xe_LP+
[11:35:37] [PASSED] 12.55 Xe_HPG
[11:35:37] [PASSED] 12.60 Xe_HPC
[11:35:37] [PASSED] 12.70 Xe_LPG
[11:35:37] [PASSED] 12.71 Xe_LPG
[11:35:37] [PASSED] 12.74 Xe_LPG+
[11:35:37] [PASSED] 20.01 Xe2_HPG
[11:35:37] [PASSED] 20.02 Xe2_HPG
[11:35:37] [PASSED] 20.04 Xe2_LPG
[11:35:37] [PASSED] 30.00 Xe3_LPG
[11:35:37] [PASSED] 30.01 Xe3_LPG
[11:35:37] [PASSED] 30.03 Xe3_LPG
[11:35:37] [PASSED] 30.04 Xe3_LPG
[11:35:37] [PASSED] 30.05 Xe3_LPG
[11:35:37] [PASSED] 35.10 Xe3p_LPG
[11:35:37] [PASSED] 35.11 Xe3p_XPC
[11:35:37] ================ [PASSED] check_graphics_ip ================
[11:35:37] ===================== check_media_ip  ======================
[11:35:37] [PASSED] 12.00 Xe_M
[11:35:37] [PASSED] 12.55 Xe_HPM
[11:35:37] [PASSED] 13.00 Xe_LPM+
[11:35:37] [PASSED] 13.01 Xe2_HPM
[11:35:37] [PASSED] 20.00 Xe2_LPM
[11:35:37] [PASSED] 30.00 Xe3_LPM
[11:35:37] [PASSED] 30.02 Xe3_LPM
[11:35:37] [PASSED] 35.00 Xe3p_LPM
[11:35:37] [PASSED] 35.03 Xe3p_HPM
[11:35:37] ================= [PASSED] check_media_ip ==================
[11:35:37] =================== check_platform_desc  ===================
[11:35:37] [PASSED] 0x9A60 (TIGERLAKE)
[11:35:37] [PASSED] 0x9A68 (TIGERLAKE)
[11:35:37] [PASSED] 0x9A70 (TIGERLAKE)
[11:35:37] [PASSED] 0x9A40 (TIGERLAKE)
[11:35:37] [PASSED] 0x9A49 (TIGERLAKE)
[11:35:37] [PASSED] 0x9A59 (TIGERLAKE)
[11:35:37] [PASSED] 0x9A78 (TIGERLAKE)
[11:35:37] [PASSED] 0x9AC0 (TIGERLAKE)
[11:35:37] [PASSED] 0x9AC9 (TIGERLAKE)
[11:35:37] [PASSED] 0x9AD9 (TIGERLAKE)
[11:35:37] [PASSED] 0x9AF8 (TIGERLAKE)
[11:35:37] [PASSED] 0x4C80 (ROCKETLAKE)
[11:35:37] [PASSED] 0x4C8A (ROCKETLAKE)
[11:35:37] [PASSED] 0x4C8B (ROCKETLAKE)
[11:35:37] [PASSED] 0x4C8C (ROCKETLAKE)
[11:35:37] [PASSED] 0x4C90 (ROCKETLAKE)
[11:35:37] [PASSED] 0x4C9A (ROCKETLAKE)
[11:35:37] [PASSED] 0x4680 (ALDERLAKE_S)
[11:35:37] [PASSED] 0x4682 (ALDERLAKE_S)
[11:35:37] [PASSED] 0x4688 (ALDERLAKE_S)
[11:35:37] [PASSED] 0x468A (ALDERLAKE_S)
[11:35:37] [PASSED] 0x468B (ALDERLAKE_S)
[11:35:37] [PASSED] 0x4690 (ALDERLAKE_S)
[11:35:37] [PASSED] 0x4692 (ALDERLAKE_S)
[11:35:37] [PASSED] 0x4693 (ALDERLAKE_S)
[11:35:37] [PASSED] 0x46A0 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46A1 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46A2 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46A3 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46A6 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46A8 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46AA (ALDERLAKE_P)
[11:35:37] [PASSED] 0x462A (ALDERLAKE_P)
[11:35:37] [PASSED] 0x4626 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x4628 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46B0 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46B1 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46B2 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46B3 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46C0 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46C1 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46C2 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46C3 (ALDERLAKE_P)
[11:35:37] [PASSED] 0x46D0 (ALDERLAKE_N)
[11:35:37] [PASSED] 0x46D1 (ALDERLAKE_N)
[11:35:37] [PASSED] 0x46D2 (ALDERLAKE_N)
[11:35:37] [PASSED] 0x46D3 (ALDERLAKE_N)
[11:35:37] [PASSED] 0x46D4 (ALDERLAKE_N)
[11:35:37] [PASSED] 0xA721 (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7A1 (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7A9 (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7AC (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7AD (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA720 (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7A0 (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7A8 (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7AA (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA7AB (ALDERLAKE_P)
[11:35:37] [PASSED] 0xA780 (ALDERLAKE_S)
[11:35:37] [PASSED] 0xA781 (ALDERLAKE_S)
[11:35:37] [PASSED] 0xA782 (ALDERLAKE_S)
[11:35:37] [PASSED] 0xA783 (ALDERLAKE_S)
[11:35:37] [PASSED] 0xA788 (ALDERLAKE_S)
[11:35:37] [PASSED] 0xA789 (ALDERLAKE_S)
[11:35:37] [PASSED] 0xA78A (ALDERLAKE_S)
[11:35:37] [PASSED] 0xA78B (ALDERLAKE_S)
[11:35:37] [PASSED] 0x4905 (DG1)
[11:35:37] [PASSED] 0x4906 (DG1)
[11:35:37] [PASSED] 0x4907 (DG1)
[11:35:37] [PASSED] 0x4908 (DG1)
[11:35:37] [PASSED] 0x4909 (DG1)
[11:35:37] [PASSED] 0x56C0 (DG2)
[11:35:37] [PASSED] 0x56C2 (DG2)
[11:35:37] [PASSED] 0x56C1 (DG2)
[11:35:37] [PASSED] 0x7D51 (METEORLAKE)
[11:35:37] [PASSED] 0x7DD1 (METEORLAKE)
[11:35:37] [PASSED] 0x7D41 (METEORLAKE)
[11:35:37] [PASSED] 0x7D67 (METEORLAKE)
[11:35:37] [PASSED] 0xB640 (METEORLAKE)
[11:35:37] [PASSED] 0x56A0 (DG2)
[11:35:37] [PASSED] 0x56A1 (DG2)
[11:35:37] [PASSED] 0x56A2 (DG2)
[11:35:37] [PASSED] 0x56BE (DG2)
[11:35:37] [PASSED] 0x56BF (DG2)
[11:35:37] [PASSED] 0x5690 (DG2)
[11:35:37] [PASSED] 0x5691 (DG2)
[11:35:37] [PASSED] 0x5692 (DG2)
[11:35:37] [PASSED] 0x56A5 (DG2)
[11:35:37] [PASSED] 0x56A6 (DG2)
[11:35:37] [PASSED] 0x56B0 (DG2)
[11:35:37] [PASSED] 0x56B1 (DG2)
[11:35:37] [PASSED] 0x56BA (DG2)
[11:35:37] [PASSED] 0x56BB (DG2)
[11:35:37] [PASSED] 0x56BC (DG2)
[11:35:37] [PASSED] 0x56BD (DG2)
[11:35:37] [PASSED] 0x5693 (DG2)
[11:35:37] [PASSED] 0x5694 (DG2)
[11:35:37] [PASSED] 0x5695 (DG2)
[11:35:37] [PASSED] 0x56A3 (DG2)
[11:35:37] [PASSED] 0x56A4 (DG2)
[11:35:37] [PASSED] 0x56B2 (DG2)
[11:35:37] [PASSED] 0x56B3 (DG2)
[11:35:37] [PASSED] 0x5696 (DG2)
[11:35:37] [PASSED] 0x5697 (DG2)
[11:35:37] [PASSED] 0xB69 (PVC)
[11:35:37] [PASSED] 0xB6E (PVC)
[11:35:37] [PASSED] 0xBD4 (PVC)
[11:35:37] [PASSED] 0xBD5 (PVC)
[11:35:37] [PASSED] 0xBD6 (PVC)
[11:35:37] [PASSED] 0xBD7 (PVC)
[11:35:37] [PASSED] 0xBD8 (PVC)
[11:35:37] [PASSED] 0xBD9 (PVC)
[11:35:37] [PASSED] 0xBDA (PVC)
[11:35:37] [PASSED] 0xBDB (PVC)
[11:35:37] [PASSED] 0xBE0 (PVC)
[11:35:37] [PASSED] 0xBE1 (PVC)
[11:35:37] [PASSED] 0xBE5 (PVC)
[11:35:37] [PASSED] 0x7D40 (METEORLAKE)
[11:35:37] [PASSED] 0x7D45 (METEORLAKE)
[11:35:37] [PASSED] 0x7D55 (METEORLAKE)
[11:35:37] [PASSED] 0x7D60 (METEORLAKE)
[11:35:37] [PASSED] 0x7DD5 (METEORLAKE)
[11:35:37] [PASSED] 0x6420 (LUNARLAKE)
[11:35:37] [PASSED] 0x64A0 (LUNARLAKE)
[11:35:37] [PASSED] 0x64B0 (LUNARLAKE)
[11:35:37] [PASSED] 0xE202 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE209 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE20B (BATTLEMAGE)
[11:35:37] [PASSED] 0xE20C (BATTLEMAGE)
[11:35:37] [PASSED] 0xE20D (BATTLEMAGE)
[11:35:37] [PASSED] 0xE210 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE211 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE212 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE216 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE220 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE221 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE222 (BATTLEMAGE)
[11:35:37] [PASSED] 0xE223 (BATTLEMAGE)
[11:35:37] [PASSED] 0xB080 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB081 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB082 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB083 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB084 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB085 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB086 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB087 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB08F (PANTHERLAKE)
[11:35:37] [PASSED] 0xB090 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB0A0 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB0A1 (PANTHERLAKE)
[11:35:37] [PASSED] 0xB0B0 (PANTHERLAKE)
[11:35:37] [PASSED] 0xFD80 (PANTHERLAKE)
[11:35:37] [PASSED] 0xFD81 (PANTHERLAKE)
[11:35:37] [PASSED] 0xD740 (NOVALAKE_S)
[11:35:37] [PASSED] 0xD741 (NOVALAKE_S)
[11:35:37] [PASSED] 0xD742 (NOVALAKE_S)
[11:35:37] [PASSED] 0xD743 (NOVALAKE_S)
[11:35:37] [PASSED] 0xD745 (NOVALAKE_S)
[11:35:37] [PASSED] 0xD74A (NOVALAKE_S)
[11:35:37] [PASSED] 0xD74B (NOVALAKE_S)
[11:35:37] [PASSED] 0x674C (CRESCENTISLAND)
[11:35:37] [PASSED] 0x674D (CRESCENTISLAND)
[11:35:37] [PASSED] 0x674E (CRESCENTISLAND)
[11:35:37] [PASSED] 0x674F (CRESCENTISLAND)
[11:35:37] [PASSED] 0x6750 (CRESCENTISLAND)
[11:35:37] [PASSED] 0x6751 (CRESCENTISLAND)
[11:35:37] [PASSED] 0x6752 (CRESCENTISLAND)
[11:35:37] [PASSED] 0x6753 (CRESCENTISLAND)
[11:35:37] [PASSED] 0x6754 (CRESCENTISLAND)
[11:35:37] [PASSED] 0x6755 (CRESCENTISLAND)
[11:35:37] [PASSED] 0x6756 (CRESCENTISLAND)
[11:35:37] [PASSED] 0xD74F (NOVALAKE_P)
[11:35:37] [PASSED] 0xD750 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD751 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD752 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD753 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD754 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD755 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD756 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD757 (NOVALAKE_P)
[11:35:37] [PASSED] 0xD75F (NOVALAKE_P)
[11:35:37] =============== [PASSED] check_platform_desc ===============
[11:35:37] ===================== [PASSED] xe_pci ======================
[11:35:37] ============= xe_rtp_tables_test (5 subtests) ==============
[11:35:37] ================== xe_rtp_table_gt_test  ===================
[11:35:37] [PASSED] gt_was/14011060649
[11:35:37] [PASSED] gt_was/14011059788
[11:35:37] [PASSED] gt_was/14015795083
[11:35:37] [PASSED] gt_was/16021867713
[11:35:37] [PASSED] gt_was/14019449301
[11:35:37] [PASSED] gt_was/16028005424
[11:35:37] [PASSED] gt_was/14026578760
[11:35:37] [PASSED] gt_was/1409420604
[11:35:37] [PASSED] gt_was/1408615072
[11:35:37] [PASSED] gt_was/22010523718
[11:35:37] [PASSED] gt_was/14011006942
[11:35:37] [PASSED] gt_was/14014830051
[11:35:37] [PASSED] gt_was/18018781329
[11:35:37] [PASSED] gt_was/1509235366
[11:35:37] [PASSED] gt_was/18018781329
[11:35:37] [PASSED] gt_was/16016694945
[11:35:37] [PASSED] gt_was/14018575942
[11:35:37] [PASSED] gt_was/22016670082
[11:35:37] [PASSED] gt_was/22016670082
[11:35:37] [PASSED] gt_was/14017421178
[11:35:37] [PASSED] gt_was/16025250150
[11:35:37] [PASSED] gt_was/14021871409
[11:35:37] [PASSED] gt_was/16021865536
[11:35:37] [PASSED] gt_was/14021486841
[11:35:37] [PASSED] gt_was/14025160223
[11:35:37] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[11:35:37] [PASSED] gt_was/14025635424
[11:35:37] [PASSED] gt_was/16028005424
[11:35:37] [PASSED] gt_was/15019958655
[11:35:37] ============== [PASSED] xe_rtp_table_gt_test ===============
[11:35:37] ================== xe_rtp_table_gt_test  ===================
[11:35:37] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[11:35:37] [PASSED] gt_tunings/Tuning: 32B Access Enable
[11:35:37] [PASSED] gt_tunings/Tuning: L3 cache
[11:35:37] [PASSED] gt_tunings/Tuning: L3 cache - media
[11:35:37] [PASSED] gt_tunings/Tuning: Compression Overfetch
[11:35:37] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[11:35:37] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[11:35:37] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[11:35:37] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[11:35:37] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[11:35:37] [PASSED] gt_tunings/Tuning: Stateless compression control
[11:35:37] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[11:35:37] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[11:35:37] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[11:35:37] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[11:35:37] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[11:35:37] ============== [PASSED] xe_rtp_table_gt_test ===============
[11:35:37] ================== xe_rtp_table_oob_test  ==================
[11:35:37] [PASSED] oob_was/1607983814
[11:35:37] [PASSED] oob_was/16010904313
[11:35:37] [PASSED] oob_was/18022495364
[11:35:37] [PASSED] oob_was/22012773006
[11:35:37] [PASSED] oob_was/14014475959
[11:35:37] [PASSED] oob_was/22011391025
[11:35:37] [PASSED] oob_was/22012727170
[11:35:37] [PASSED] oob_was/22012727685
[11:35:37] [PASSED] oob_was/22016596838
[11:35:37] [PASSED] oob_was/18020744125
[11:35:37] [PASSED] oob_was/1409600907
[11:35:37] [PASSED] oob_was/22014953428
[11:35:37] [PASSED] oob_was/16017236439
[11:35:37] [PASSED] oob_was/14019821291
[11:35:37] [PASSED] oob_was/14015076503
[11:35:37] [PASSED] oob_was/22016122933
[11:35:37] [PASSED] oob_was/14018913170
[11:35:37] [PASSED] oob_was/14018094691
[11:35:37] [PASSED] oob_was/18024947630
[11:35:37] [PASSED] oob_was/16022287689
[11:35:37] [PASSED] oob_was/13011645652
[11:35:37] [PASSED] oob_was/14022293748
[11:35:37] [PASSED] oob_was/22019794406
[11:35:37] [PASSED] oob_was/22019338487
[11:35:37] [PASSED] oob_was/16023588340
[11:35:37] [PASSED] oob_was/14019789679
[11:35:37] [PASSED] oob_was/14022866841
[11:35:37] [PASSED] oob_was/16021333562
[11:35:37] [PASSED] oob_was/14016712196
[11:35:37] [PASSED] oob_was/14015568240
[11:35:37] [PASSED] oob_was/18013179988
[11:35:37] [PASSED] oob_was/1508761755
[11:35:37] [PASSED] oob_was/16023105232
[11:35:37] [PASSED] oob_was/16026508708
[11:35:37] [PASSED] oob_was/14020001231
[11:35:37] [PASSED] oob_was/16023683509
[11:35:37] [PASSED] oob_was/14025515070
[11:35:37] [PASSED] oob_was/15015404425_disable
[11:35:37] [PASSED] oob_was/16026007364
[11:35:37] [PASSED] oob_was/14020316580
[11:35:37] [PASSED] oob_was/14025883347
[11:35:37] [PASSED] oob_was/16029380221
[11:35:37] [PASSED] oob_was/22022079272
[11:35:37] [PASSED] oob_was/16029897822
[11:35:37] [PASSED] oob_was/14026539277
[11:35:37] [PASSED] oob_was/14028564128
[11:35:37] [PASSED] oob_was/14027054324
[11:35:37] [PASSED] oob_was/14025941587
[11:35:37] [PASSED] oob_was/16030224309
[11:35:37] [PASSED] oob_was/14028709524
[11:35:37] [PASSED] oob_was/14028250015
[11:35:37] [PASSED] oob_was/16031259911
[11:35:37] [PASSED] oob_was/14028597154
[11:35:37] ============== [PASSED] xe_rtp_table_oob_test ==============
[11:35:37] ================ xe_rtp_table_dev_oob_test  ================
[11:35:37] [PASSED] device_oob_was/22010954014
[11:35:37] [PASSED] device_oob_was/15015404425
[11:35:37] [PASSED] device_oob_was/22019338487_display
[11:35:37] [PASSED] device_oob_was/14022085890
[11:35:37] [PASSED] device_oob_was/14026633728
[11:35:37] [PASSED] device_oob_was/14026746987
[11:35:37] [PASSED] device_oob_was/14026779378
[11:35:37] [PASSED] device_oob_was/14028586678
[11:35:37] [PASSED] device_oob_was/14028434957
[11:35:37] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[11:35:37] ========== xe_rtp_table_missing_upper_bound_test  ==========
[11:35:37] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[11:35:37] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[11:35:37] [PASSED] register_whitelist/1806527549
[11:35:37] [PASSED] register_whitelist/allow_read_ctx_timestamp
[11:35:37] [PASSED] register_whitelist/allow_read_queue_timestamp
[11:35:37] [PASSED] register_whitelist/16014440446
[11:35:37] [PASSED] register_whitelist/16017236439
[11:35:37] [PASSED] register_whitelist/16020183090
[11:35:37] [PASSED] register_whitelist/14024997852
[11:35:37] [PASSED] register_whitelist/14024997852
[11:35:37] [PASSED] register_whitelist/16032579288
[11:35:37] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[11:35:37] =============== [PASSED] xe_rtp_tables_test ================
[11:35:37] =================== xe_rtp (3 subtests) ====================
[11:35:37] =================== xe_rtp_rules_tests  ====================
[11:35:37] [PASSED] no
[11:35:37] [PASSED] yes
[11:35:37] [PASSED] no-and-no
[11:35:37] [PASSED] no-and-yes
[11:35:37] [PASSED] yes-and-no
[11:35:37] [PASSED] yes-and-yes
[11:35:37] [PASSED] no-or-no
[11:35:37] [PASSED] no-or-yes
[11:35:37] [PASSED] yes-or-no
[11:35:37] [PASSED] yes-or-yes
[11:35:37] [PASSED] no-yes-or-yes-no
[11:35:37] [PASSED] no-yes-or-yes-yes
[11:35:37] [PASSED] yes-yes-or-no-yes
[11:35:37] [PASSED] yes-yes-or-yes-yes
[11:35:37] [PASSED] no-no-or-yes-or-no
[11:35:37] [PASSED] or
[11:35:37] [PASSED] or-yes
[11:35:37] [PASSED] or-no
[11:35:37] [PASSED] yes-or
[11:35:37] [PASSED] no-or
[11:35:37] [PASSED] no-or-or-yes
[11:35:37] [PASSED] yes-or-or-no
[11:35:37] [PASSED] no-or-or-no
[11:35:37] [PASSED] missing-context-engine-class
[11:35:37] [PASSED] missing-context-engine-class-or-yes
[11:35:37] [PASSED] missing-context-engine-class-or-or-yes
[11:35:37] =============== [PASSED] xe_rtp_rules_tests ================
[11:35:37] =============== xe_rtp_process_to_sr_tests  ================
[11:35:37] [PASSED] coalesce-same-reg
[11:35:37] [PASSED] coalesce-same-reg-literal-and-func
[11:35:37] [PASSED] no-match-no-add
[11:35:37] [PASSED] two-regs-two-entries
[11:35:37] [PASSED] clr-one-set-other
[11:35:37] [PASSED] set-field
[11:35:37] [PASSED] conflict-duplicate
[11:35:37] [PASSED] conflict-not-disjoint
[11:35:37] [PASSED] conflict-not-disjoint-literal-and-func
[11:35:37] [PASSED] conflict-reg-type
[11:35:37] [PASSED] bad-mcr-reg-forced-to-regular
[11:35:37] [PASSED] bad-regular-reg-forced-to-mcr
[11:35:37] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[11:35:37] ================== xe_rtp_process_tests  ===================
[11:35:37] [PASSED] active1
[11:35:37] [PASSED] active2
[11:35:37] [PASSED] active-inactive
[11:35:37] [PASSED] inactive-active
[11:35:37] [PASSED] inactive-active-inactive
[11:35:37] [PASSED] inactive-inactive-inactive
[11:35:37] ============== [PASSED] xe_rtp_process_tests ===============
[11:35:37] ===================== [PASSED] xe_rtp ======================
[11:35:37] ==================== xe_wa (1 subtest) =====================
[11:35:37] ======================== xe_wa_gt  =========================
[11:35:37] [PASSED] TIGERLAKE B0
[11:35:37] [PASSED] DG1 A0
[11:35:37] [PASSED] DG1 B0
[11:35:37] [PASSED] ALDERLAKE_S A0
[11:35:37] [PASSED] ALDERLAKE_S B0
[11:35:37] [PASSED] ALDERLAKE_S C0
[11:35:37] [PASSED] ALDERLAKE_S D0
[11:35:37] [PASSED] ALDERLAKE_P A0
[11:35:37] [PASSED] ALDERLAKE_P B0
[11:35:37] [PASSED] ALDERLAKE_P C0
[11:35:37] [PASSED] ALDERLAKE_S RPLS D0
[11:35:37] [PASSED] ALDERLAKE_P RPLU E0
[11:35:37] [PASSED] DG2 G10 C0
[11:35:37] [PASSED] DG2 G11 B1
[11:35:37] [PASSED] DG2 G12 A1
[11:35:37] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[11:35:37] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[11:35:37] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[11:35:37] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[11:35:37] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[11:35:37] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[11:35:37] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[11:35:37] ==================== [PASSED] xe_wa_gt =====================
[11:35:37] ====================== [PASSED] xe_wa ======================
[11:35:37] ============================================================
[11:35:37] Testing complete. Ran 929 tests: passed: 900, skipped: 29
[11:35:37] Elapsed time: 41.767s total, 2.612s configuring, 38.339s building, 0.772s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[11:35:37] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[11:35:40] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[11:36:06] Starting KUnit Kernel (1/1)...
[11:36:06] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[11:36:06] ============ drm_test_pick_cmdline (2 subtests) ============
[11:36:06] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[11:36:06] =============== drm_test_pick_cmdline_named  ===============
[11:36:06] [PASSED] NTSC
[11:36:06] [PASSED] NTSC-J
[11:36:06] [PASSED] PAL
[11:36:06] [PASSED] PAL-M
[11:36:06] =========== [PASSED] drm_test_pick_cmdline_named ===========
[11:36:06] ============== [PASSED] drm_test_pick_cmdline ==============
[11:36:06] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[11:36:06] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[11:36:06] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[11:36:06] =========== drm_validate_clone_mode (2 subtests) ===========
[11:36:06] ============== drm_test_check_in_clone_mode  ===============
[11:36:06] [PASSED] in_clone_mode
[11:36:06] [PASSED] not_in_clone_mode
[11:36:06] ========== [PASSED] drm_test_check_in_clone_mode ===========
[11:36:06] =============== drm_test_check_valid_clones  ===============
[11:36:06] [PASSED] not_in_clone_mode
[11:36:06] [PASSED] valid_clone
[11:36:06] [PASSED] invalid_clone
[11:36:06] =========== [PASSED] drm_test_check_valid_clones ===========
[11:36:06] ============= [PASSED] drm_validate_clone_mode =============
[11:36:06] ============= drm_validate_modeset (1 subtest) =============
[11:36:06] [PASSED] drm_test_check_connector_changed_modeset
[11:36:06] ============== [PASSED] drm_validate_modeset ===============
[11:36:06] ====== drm_test_bridge_get_current_state (1 subtest) =======
[11:36:06] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[11:36:06] ======== [PASSED] drm_test_bridge_get_current_state ========
[11:36:06] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[11:36:06] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[11:36:06] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[11:36:06] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[11:36:06] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[11:36:06] ============== drm_bridge_alloc (2 subtests) ===============
[11:36:06] [PASSED] drm_test_drm_bridge_alloc_basic
[11:36:06] [PASSED] drm_test_drm_bridge_alloc_get_put
[11:36:06] ================ [PASSED] drm_bridge_alloc =================
[11:36:06] ============= drm_bridge_bus_fmt (5 subtests) ==============
[11:36:06] [PASSED] drm_test_bridge_rgb_yuv_rgb
[11:36:06] [PASSED] drm_test_bridge_must_convert_to_yuv444
[11:36:06] [PASSED] drm_test_bridge_hdmi_auto_rgb
[11:36:06] [PASSED] drm_test_bridge_auto_first
[11:36:06] [PASSED] drm_test_bridge_rgb_yuv_no_path
[11:36:06] =============== [PASSED] drm_bridge_bus_fmt ================
[11:36:06] ============== drm_bridge_chain (2 subtests) ===============
[11:36:06] [PASSED] drm_test_bridge_chain_callback_order
[11:36:06] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[11:36:06] ================ [PASSED] drm_bridge_chain =================
[11:36:06] ============= drm_cmdline_parser (40 subtests) =============
[11:36:06] [PASSED] drm_test_cmdline_force_d_only
[11:36:06] [PASSED] drm_test_cmdline_force_D_only_dvi
[11:36:06] [PASSED] drm_test_cmdline_force_D_only_hdmi
[11:36:06] [PASSED] drm_test_cmdline_force_D_only_not_digital
[11:36:06] [PASSED] drm_test_cmdline_force_e_only
[11:36:06] [PASSED] drm_test_cmdline_res
[11:36:06] [PASSED] drm_test_cmdline_res_vesa
[11:36:06] [PASSED] drm_test_cmdline_res_vesa_rblank
[11:36:06] [PASSED] drm_test_cmdline_res_rblank
[11:36:06] [PASSED] drm_test_cmdline_res_bpp
[11:36:06] [PASSED] drm_test_cmdline_res_refresh
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[11:36:06] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[11:36:06] [PASSED] drm_test_cmdline_res_margins_force_on
[11:36:06] [PASSED] drm_test_cmdline_res_vesa_margins
[11:36:06] [PASSED] drm_test_cmdline_name
[11:36:06] [PASSED] drm_test_cmdline_name_bpp
[11:36:06] [PASSED] drm_test_cmdline_name_option
[11:36:06] [PASSED] drm_test_cmdline_name_bpp_option
[11:36:06] [PASSED] drm_test_cmdline_rotate_0
[11:36:06] [PASSED] drm_test_cmdline_rotate_90
[11:36:06] [PASSED] drm_test_cmdline_rotate_180
[11:36:06] [PASSED] drm_test_cmdline_rotate_270
[11:36:06] [PASSED] drm_test_cmdline_hmirror
[11:36:06] [PASSED] drm_test_cmdline_vmirror
[11:36:06] [PASSED] drm_test_cmdline_margin_options
[11:36:06] [PASSED] drm_test_cmdline_multiple_options
[11:36:06] [PASSED] drm_test_cmdline_bpp_extra_and_option
[11:36:06] [PASSED] drm_test_cmdline_extra_and_option
[11:36:06] [PASSED] drm_test_cmdline_freestanding_options
[11:36:06] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[11:36:06] [PASSED] drm_test_cmdline_panel_orientation
[11:36:06] ================ drm_test_cmdline_invalid  =================
[11:36:06] [PASSED] margin_only
[11:36:06] [PASSED] interlace_only
[11:36:06] [PASSED] res_missing_x
[11:36:06] [PASSED] res_missing_y
[11:36:06] [PASSED] res_bad_y
[11:36:06] [PASSED] res_missing_y_bpp
[11:36:06] [PASSED] res_bad_bpp
[11:36:06] [PASSED] res_bad_refresh
[11:36:06] [PASSED] res_bpp_refresh_force_on_off
[11:36:06] [PASSED] res_invalid_mode
[11:36:06] [PASSED] res_bpp_wrong_place_mode
[11:36:06] [PASSED] name_bpp_refresh
[11:36:06] [PASSED] name_refresh
[11:36:06] [PASSED] name_refresh_wrong_mode
[11:36:06] [PASSED] name_refresh_invalid_mode
[11:36:06] [PASSED] rotate_multiple
[11:36:06] [PASSED] rotate_invalid_val
[11:36:06] [PASSED] rotate_truncated
[11:36:06] [PASSED] invalid_option
[11:36:06] [PASSED] invalid_tv_option
[11:36:06] [PASSED] truncated_tv_option
[11:36:06] ============ [PASSED] drm_test_cmdline_invalid =============
[11:36:06] =============== drm_test_cmdline_tv_options  ===============
[11:36:06] [PASSED] NTSC
[11:36:06] [PASSED] NTSC_443
[11:36:06] [PASSED] NTSC_J
[11:36:06] [PASSED] PAL
[11:36:06] [PASSED] PAL_M
[11:36:06] [PASSED] PAL_N
[11:36:06] [PASSED] SECAM
[11:36:06] [PASSED] MONO_525
[11:36:06] [PASSED] MONO_625
[11:36:06] =========== [PASSED] drm_test_cmdline_tv_options ===========
[11:36:06] =============== [PASSED] drm_cmdline_parser ================
[11:36:06] ========== drmm_connector_hdmi_init (31 subtests) ==========
[11:36:06] [PASSED] drm_test_connector_hdmi_init_valid
[11:36:06] [PASSED] drm_test_connector_hdmi_init_bpc_8
[11:36:06] [PASSED] drm_test_connector_hdmi_init_bpc_10
[11:36:06] [PASSED] drm_test_connector_hdmi_init_bpc_12
[11:36:06] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[11:36:06] [PASSED] drm_test_connector_hdmi_init_bpc_null
[11:36:06] [PASSED] drm_test_connector_hdmi_init_formats_empty
[11:36:06] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[11:36:06] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[11:36:06] [PASSED] supported_formats=0x9 yuv420_allowed=1
[11:36:06] [PASSED] supported_formats=0x9 yuv420_allowed=0
[11:36:06] [PASSED] supported_formats=0x5 yuv420_allowed=1
[11:36:06] [PASSED] supported_formats=0x5 yuv420_allowed=0
[11:36:06] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[11:36:06] [PASSED] drm_test_connector_hdmi_init_null_ddc
[11:36:06] [PASSED] drm_test_connector_hdmi_init_null_hdmi_funcs
[11:36:06] [PASSED] drm_test_connector_hdmi_init_null_product
[11:36:06] [PASSED] drm_test_connector_hdmi_init_null_vendor
[11:36:06] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[11:36:06] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[11:36:06] [PASSED] drm_test_connector_hdmi_init_product_valid
[11:36:06] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[11:36:06] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[11:36:06] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[11:36:06] ========= drm_test_connector_hdmi_init_type_valid  =========
[11:36:06] [PASSED] HDMI-A
[11:36:06] [PASSED] HDMI-B
[11:36:06] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[11:36:06] ======== drm_test_connector_hdmi_init_type_invalid  ========
[11:36:06] [PASSED] Unknown
[11:36:06] [PASSED] VGA
[11:36:06] [PASSED] DVI-I
[11:36:06] [PASSED] DVI-D
[11:36:06] [PASSED] DVI-A
[11:36:06] [PASSED] Composite
[11:36:06] [PASSED] SVIDEO
[11:36:06] [PASSED] LVDS
[11:36:06] [PASSED] Component
[11:36:06] [PASSED] DIN
[11:36:06] [PASSED] DP
[11:36:06] [PASSED] TV
[11:36:06] [PASSED] eDP
[11:36:06] [PASSED] Virtual
[11:36:06] [PASSED] DSI
[11:36:06] [PASSED] DPI
[11:36:06] [PASSED] Writeback
[11:36:06] [PASSED] SPI
[11:36:06] [PASSED] USB
[11:36:06] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[11:36:06] === drm_test_connector_hdmi_init_max_tmds_rate_inferred  ===
[11:36:06] [PASSED] unknown
[11:36:06] [PASSED] 1.0
[11:36:06] [PASSED] 1.1
[11:36:06] [PASSED] 1.2
[11:36:06] [PASSED] 1.3
[11:36:06] [PASSED] 1.4
[11:36:06] [PASSED] 2.0
[11:36:06] [PASSED] 2.1
[11:36:06] [PASSED] 2.2
[11:36:06] === [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_inferred ===
[11:36:06] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override
[11:36:06] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override_hdmi20
[11:36:06] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_at_limit
[11:36:06] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_off_limit
[11:36:06] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_no_version
[11:36:06] [PASSED] drm_test_connector_hdmi_init_scrambler_valid
[11:36:06] [PASSED] drm_test_connector_hdmi_init_scrambler_unsupported
[11:36:06] [PASSED] drm_test_connector_hdmi_init_scrambler_cb_ignored
[11:36:06] ==== drm_test_connector_hdmi_init_scrambler_missing_cb  ====
[11:36:06] [PASSED] scrambler_enable
[11:36:06] [PASSED] scrambler_disable
[11:36:06] [PASSED] scrambler_*
[11:36:06] === [PASSED] drm_test_connector_hdmi_init_scrambler_missing_cb ===
[11:36:06] ============ [PASSED] drmm_connector_hdmi_init =============
[11:36:06] ============= drmm_connector_init (3 subtests) =============
[11:36:06] [PASSED] drm_test_drmm_connector_init
[11:36:06] [PASSED] drm_test_drmm_connector_init_null_ddc
[11:36:06] ========= drm_test_drmm_connector_init_type_valid  =========
[11:36:06] [PASSED] Unknown
[11:36:06] [PASSED] VGA
[11:36:06] [PASSED] DVI-I
[11:36:06] [PASSED] DVI-D
[11:36:06] [PASSED] DVI-A
[11:36:06] [PASSED] Composite
[11:36:06] [PASSED] SVIDEO
[11:36:06] [PASSED] LVDS
[11:36:06] [PASSED] Component
[11:36:06] [PASSED] DIN
[11:36:06] [PASSED] DP
[11:36:06] [PASSED] HDMI-A
[11:36:06] [PASSED] HDMI-B
[11:36:06] [PASSED] TV
[11:36:06] [PASSED] eDP
[11:36:06] [PASSED] Virtual
[11:36:06] [PASSED] DSI
[11:36:06] [PASSED] DPI
[11:36:06] [PASSED] Writeback
[11:36:06] [PASSED] SPI
[11:36:06] [PASSED] USB
[11:36:06] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[11:36:06] =============== [PASSED] drmm_connector_init ===============
[11:36:06] ========= drm_connector_dynamic_init (6 subtests) ==========
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_init
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_init_properties
[11:36:06] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[11:36:06] [PASSED] Unknown
[11:36:06] [PASSED] VGA
[11:36:06] [PASSED] DVI-I
[11:36:06] [PASSED] DVI-D
[11:36:06] [PASSED] DVI-A
[11:36:06] [PASSED] Composite
[11:36:06] [PASSED] SVIDEO
[11:36:06] [PASSED] LVDS
[11:36:06] [PASSED] Component
[11:36:06] [PASSED] DIN
[11:36:06] [PASSED] DP
[11:36:06] [PASSED] HDMI-A
[11:36:06] [PASSED] HDMI-B
[11:36:06] [PASSED] TV
[11:36:06] [PASSED] eDP
[11:36:06] [PASSED] Virtual
[11:36:06] [PASSED] DSI
[11:36:06] [PASSED] DPI
[11:36:06] [PASSED] Writeback
[11:36:06] [PASSED] SPI
[11:36:06] [PASSED] USB
[11:36:06] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[11:36:06] ======== drm_test_drm_connector_dynamic_init_name  =========
[11:36:06] [PASSED] Unknown
[11:36:06] [PASSED] VGA
[11:36:06] [PASSED] DVI-I
[11:36:06] [PASSED] DVI-D
[11:36:06] [PASSED] DVI-A
[11:36:06] [PASSED] Composite
[11:36:06] [PASSED] SVIDEO
[11:36:06] [PASSED] LVDS
[11:36:06] [PASSED] Component
[11:36:06] [PASSED] DIN
[11:36:06] [PASSED] DP
[11:36:06] [PASSED] HDMI-A
[11:36:06] [PASSED] HDMI-B
[11:36:06] [PASSED] TV
[11:36:06] [PASSED] eDP
[11:36:06] [PASSED] Virtual
[11:36:06] [PASSED] DSI
[11:36:06] [PASSED] DPI
[11:36:06] [PASSED] Writeback
[11:36:06] [PASSED] SPI
[11:36:06] [PASSED] USB
[11:36:06] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[11:36:06] =========== [PASSED] drm_connector_dynamic_init ============
[11:36:06] ==== drm_connector_dynamic_register_early (4 subtests) =====
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[11:36:06] ====== [PASSED] drm_connector_dynamic_register_early =======
[11:36:06] ======= drm_connector_dynamic_register (7 subtests) ========
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[11:36:06] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[11:36:06] ========= [PASSED] drm_connector_dynamic_register ==========
[11:36:06] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[11:36:06] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[11:36:06] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[11:36:06] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[11:36:06] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[11:36:06] ========== drm_test_get_tv_mode_from_name_valid  ===========
[11:36:06] [PASSED] NTSC
[11:36:06] [PASSED] NTSC-443
[11:36:06] [PASSED] NTSC-J
[11:36:06] [PASSED] PAL
[11:36:06] [PASSED] PAL-M
[11:36:06] [PASSED] PAL-N
[11:36:06] [PASSED] SECAM
[11:36:06] [PASSED] Mono
[11:36:06] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[11:36:06] [PASSED] drm_test_get_tv_mode_from_name_truncated
[11:36:06] ============ [PASSED] drm_get_tv_mode_from_name ============
[11:36:06] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[11:36:06] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[11:36:06] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[11:36:06] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[11:36:06] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[11:36:06] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[11:36:06] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[11:36:06] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[11:36:06] [PASSED] VIC 96
[11:36:06] [PASSED] VIC 97
[11:36:06] [PASSED] VIC 101
[11:36:06] [PASSED] VIC 102
[11:36:06] [PASSED] VIC 106
[11:36:06] [PASSED] VIC 107
[11:36:06] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[11:36:06] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[11:36:06] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[11:36:06] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[11:36:06] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[11:36:06] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[11:36:06] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[11:36:06] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[11:36:06] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[11:36:06] [PASSED] Automatic
[11:36:06] [PASSED] Full
[11:36:06] [PASSED] Limited 16:235
[11:36:06] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[11:36:06] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[11:36:06] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[11:36:06] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[11:36:06] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[11:36:06] [PASSED] RGB
[11:36:06] [PASSED] YUV 4:2:0
[11:36:06] [PASSED] YUV 4:2:2
[11:36:06] [PASSED] YUV 4:4:4
[11:36:06] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[11:36:06] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[11:36:06] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[11:36:06] ============= drm_damage_helper (21 subtests) ==============
[11:36:06] [PASSED] drm_test_damage_iter_no_damage
[11:36:06] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[11:36:06] [PASSED] drm_test_damage_iter_no_damage_src_moved
[11:36:06] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[11:36:06] [PASSED] drm_test_damage_iter_no_damage_not_visible
[11:36:06] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[11:36:06] [PASSED] drm_test_damage_iter_no_damage_no_fb
[11:36:06] [PASSED] drm_test_damage_iter_simple_damage
[11:36:06] [PASSED] drm_test_damage_iter_single_damage
[11:36:06] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[11:36:06] [PASSED] drm_test_damage_iter_single_damage_outside_src
[11:36:06] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[11:36:06] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[11:36:06] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[11:36:06] [PASSED] drm_test_damage_iter_single_damage_src_moved
[11:36:06] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[11:36:06] [PASSED] drm_test_damage_iter_damage
[11:36:06] [PASSED] drm_test_damage_iter_damage_one_intersect
[11:36:06] [PASSED] drm_test_damage_iter_damage_one_outside
[11:36:06] [PASSED] drm_test_damage_iter_damage_src_moved
[11:36:06] [PASSED] drm_test_damage_iter_damage_not_visible
[11:36:06] ================ [PASSED] drm_damage_helper ================
[11:36:06] ============== drm_dp_mst_helper (3 subtests) ==============
[11:36:06] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[11:36:06] [PASSED] Clock 154000 BPP 30 DSC disabled
[11:36:06] [PASSED] Clock 234000 BPP 30 DSC disabled
[11:36:06] [PASSED] Clock 297000 BPP 24 DSC disabled
[11:36:06] [PASSED] Clock 332880 BPP 24 DSC enabled
[11:36:06] [PASSED] Clock 324540 BPP 24 DSC enabled
[11:36:06] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[11:36:06] ============== drm_test_dp_mst_calc_pbn_div  ===============
[11:36:06] [PASSED] Link rate 2000000 lane count 4
[11:36:06] [PASSED] Link rate 2000000 lane count 2
[11:36:06] [PASSED] Link rate 2000000 lane count 1
[11:36:06] [PASSED] Link rate 1350000 lane count 4
[11:36:06] [PASSED] Link rate 1350000 lane count 2
[11:36:06] [PASSED] Link rate 1350000 lane count 1
[11:36:06] [PASSED] Link rate 1000000 lane count 4
[11:36:06] [PASSED] Link rate 1000000 lane count 2
[11:36:06] [PASSED] Link rate 1000000 lane count 1
[11:36:06] [PASSED] Link rate 810000 lane count 4
[11:36:06] [PASSED] Link rate 810000 lane count 2
[11:36:06] [PASSED] Link rate 810000 lane count 1
[11:36:06] [PASSED] Link rate 540000 lane count 4
[11:36:06] [PASSED] Link rate 540000 lane count 2
[11:36:06] [PASSED] Link rate 540000 lane count 1
[11:36:06] [PASSED] Link rate 270000 lane count 4
[11:36:06] [PASSED] Link rate 270000 lane count 2
[11:36:06] [PASSED] Link rate 270000 lane count 1
[11:36:06] [PASSED] Link rate 162000 lane count 4
[11:36:06] [PASSED] Link rate 162000 lane count 2
[11:36:06] [PASSED] Link rate 162000 lane count 1
[11:36:06] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[11:36:06] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[11:36:06] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[11:36:06] [PASSED] DP_POWER_UP_PHY with port number
[11:36:06] [PASSED] DP_POWER_DOWN_PHY with port number
[11:36:06] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[11:36:06] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[11:36:06] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[11:36:06] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[11:36:06] [PASSED] DP_QUERY_PAYLOAD with port number
[11:36:06] [PASSED] DP_QUERY_PAYLOAD with VCPI
[11:36:06] [PASSED] DP_REMOTE_DPCD_READ with port number
[11:36:06] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[11:36:06] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[11:36:06] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[11:36:06] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[11:36:06] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[11:36:06] [PASSED] DP_REMOTE_I2C_READ with port number
[11:36:06] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[11:36:06] [PASSED] DP_REMOTE_I2C_READ with transactions array
[11:36:06] [PASSED] DP_REMOTE_I2C_WRITE with port number
[11:36:06] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[11:36:06] [PASSED] DP_REMOTE_I2C_WRITE with data array
[11:36:06] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[11:36:06] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[11:36:06] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[11:36:06] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[11:36:06] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[11:36:06] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[11:36:06] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[11:36:06] ================ [PASSED] drm_dp_mst_helper ================
[11:36:06] ================== drm_exec (7 subtests) ===================
[11:36:06] [PASSED] sanitycheck
[11:36:06] [PASSED] test_lock
[11:36:06] [PASSED] test_lock_unlock
[11:36:06] [PASSED] test_duplicates
[11:36:06] [PASSED] test_prepare
[11:36:06] [PASSED] test_prepare_array
[11:36:06] [PASSED] test_multiple_loops
[11:36:06] ==================== [PASSED] drm_exec =====================
[11:36:06] =========== drm_format_helper_test (17 subtests) ===========
[11:36:06] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[11:36:06] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[11:36:06] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[11:36:06] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[11:36:06] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[11:36:06] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[11:36:06] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[11:36:06] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[11:36:06] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[11:36:06] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[11:36:06] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[11:36:06] ============== drm_test_fb_xrgb8888_to_mono  ===============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[11:36:06] ==================== drm_test_fb_swab  =====================
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ================ [PASSED] drm_test_fb_swab =================
[11:36:06] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[11:36:06] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[11:36:06] [PASSED] single_pixel_source_buffer
[11:36:06] [PASSED] single_pixel_clip_rectangle
[11:36:06] [PASSED] well_known_colors
[11:36:06] [PASSED] destination_pitch
[11:36:06] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[11:36:06] ================= drm_test_fb_clip_offset  =================
[11:36:06] [PASSED] pass through
[11:36:06] [PASSED] horizontal offset
[11:36:06] [PASSED] vertical offset
[11:36:06] [PASSED] horizontal and vertical offset
[11:36:06] [PASSED] horizontal offset (custom pitch)
[11:36:06] [PASSED] vertical offset (custom pitch)
[11:36:06] [PASSED] horizontal and vertical offset (custom pitch)
[11:36:06] ============= [PASSED] drm_test_fb_clip_offset =============
[11:36:06] =================== drm_test_fb_memcpy  ====================
[11:36:06] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[11:36:06] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[11:36:06] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[11:36:06] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[11:36:06] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[11:36:06] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[11:36:06] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[11:36:06] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[11:36:06] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[11:36:06] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[11:36:06] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[11:36:06] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[11:36:06] =============== [PASSED] drm_test_fb_memcpy ================
[11:36:06] ============= [PASSED] drm_format_helper_test ==============
[11:36:06] ================= drm_format (18 subtests) =================
[11:36:06] [PASSED] drm_test_format_block_width_invalid
[11:36:06] [PASSED] drm_test_format_block_width_one_plane
[11:36:06] [PASSED] drm_test_format_block_width_two_plane
[11:36:06] [PASSED] drm_test_format_block_width_three_plane
[11:36:06] [PASSED] drm_test_format_block_width_tiled
[11:36:06] [PASSED] drm_test_format_block_height_invalid
[11:36:06] [PASSED] drm_test_format_block_height_one_plane
[11:36:06] [PASSED] drm_test_format_block_height_two_plane
[11:36:06] [PASSED] drm_test_format_block_height_three_plane
[11:36:06] [PASSED] drm_test_format_block_height_tiled
[11:36:06] [PASSED] drm_test_format_min_pitch_invalid
[11:36:06] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[11:36:06] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[11:36:06] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[11:36:06] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[11:36:06] [PASSED] drm_test_format_min_pitch_two_plane
[11:36:06] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[11:36:06] [PASSED] drm_test_format_min_pitch_tiled
[11:36:06] =================== [PASSED] drm_format ====================
[11:36:06] ============== drm_framebuffer (10 subtests) ===============
[11:36:06] ========== drm_test_framebuffer_check_src_coords  ==========
[11:36:06] [PASSED] Success: source fits into fb
[11:36:06] [PASSED] Fail: overflowing fb with x-axis coordinate
[11:36:06] [PASSED] Fail: overflowing fb with y-axis coordinate
[11:36:06] [PASSED] Fail: overflowing fb with source width
[11:36:06] [PASSED] Fail: overflowing fb with source height
[11:36:06] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[11:36:06] [PASSED] drm_test_framebuffer_cleanup
[11:36:06] =============== drm_test_framebuffer_create  ===============
[11:36:06] [PASSED] ABGR8888 normal sizes
[11:36:06] [PASSED] ABGR8888 max sizes
[11:36:06] [PASSED] ABGR8888 pitch greater than min required
[11:36:06] [PASSED] ABGR8888 pitch less than min required
[11:36:06] [PASSED] ABGR8888 Invalid width
[11:36:06] [PASSED] ABGR8888 Invalid buffer handle
[11:36:06] [PASSED] No pixel format
[11:36:06] [PASSED] ABGR8888 Width 0
[11:36:06] [PASSED] ABGR8888 Height 0
[11:36:06] [PASSED] ABGR8888 Out of bound height * pitch combination
[11:36:06] [PASSED] ABGR8888 Large buffer offset
[11:36:06] [PASSED] ABGR8888 Buffer offset for inexistent plane
[11:36:06] [PASSED] ABGR8888 Invalid flag
[11:36:06] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[11:36:06] [PASSED] ABGR8888 Valid buffer modifier
[11:36:06] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[11:36:06] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[11:36:06] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[11:36:06] [PASSED] NV12 Normal sizes
[11:36:06] [PASSED] NV12 Max sizes
[11:36:06] [PASSED] NV12 Invalid pitch
[11:36:06] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[11:36:06] [PASSED] NV12 different  modifier per-plane
[11:36:06] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[11:36:06] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[11:36:06] [PASSED] NV12 Modifier for inexistent plane
[11:36:06] [PASSED] NV12 Handle for inexistent plane
[11:36:06] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[11:36:06] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[11:36:06] [PASSED] YVU420 Normal sizes
[11:36:06] [PASSED] YVU420 Max sizes
[11:36:06] [PASSED] YVU420 Invalid pitch
[11:36:06] [PASSED] YVU420 Different pitches
[11:36:06] [PASSED] YVU420 Different buffer offsets/pitches
[11:36:06] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[11:36:06] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[11:36:06] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[11:36:06] [PASSED] YVU420 Valid modifier
[11:36:06] [PASSED] YVU420 Different modifiers per plane
[11:36:06] [PASSED] YVU420 Modifier for inexistent plane
[11:36:06] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[11:36:06] [PASSED] X0L2 Normal sizes
[11:36:06] [PASSED] X0L2 Max sizes
[11:36:06] [PASSED] X0L2 Invalid pitch
[11:36:06] [PASSED] X0L2 Pitch greater than minimum required
[11:36:06] [PASSED] X0L2 Handle for inexistent plane
[11:36:06] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[11:36:06] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[11:36:06] [PASSED] X0L2 Valid modifier
[11:36:06] [PASSED] X0L2 Modifier for inexistent plane
[11:36:06] =========== [PASSED] drm_test_framebuffer_create ===========
[11:36:06] [PASSED] drm_test_framebuffer_free
[11:36:06] [PASSED] drm_test_framebuffer_init
[11:36:06] [PASSED] drm_test_framebuffer_init_bad_format
[11:36:06] [PASSED] drm_test_framebuffer_init_dev_mismatch
[11:36:06] [PASSED] drm_test_framebuffer_lookup
[11:36:06] [PASSED] drm_test_framebuffer_lookup_inexistent
[11:36:06] [PASSED] drm_test_framebuffer_modifiers_not_supported
[11:36:06] ================= [PASSED] drm_framebuffer =================
[11:36:06] ================ drm_gem_shmem (8 subtests) ================
[11:36:06] [PASSED] drm_gem_shmem_test_obj_create
[11:36:06] [PASSED] drm_gem_shmem_test_obj_create_private
[11:36:06] [PASSED] drm_gem_shmem_test_pin_pages
[11:36:06] [PASSED] drm_gem_shmem_test_vmap
[11:36:06] [PASSED] drm_gem_shmem_test_get_sg_table
[11:36:06] [PASSED] drm_gem_shmem_test_get_pages_sgt
[11:36:06] [PASSED] drm_gem_shmem_test_madvise
[11:36:06] [PASSED] drm_gem_shmem_test_purge
[11:36:06] ================== [PASSED] drm_gem_shmem ==================
[11:36:06] === drm_atomic_helper_connector_hdmi_check (34 subtests) ===
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[11:36:06] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[11:36:06] [PASSED] Automatic
[11:36:06] [PASSED] Full
[11:36:06] [PASSED] Limited 16:235
[11:36:06] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[11:36:06] [PASSED] drm_test_check_disable_connector
[11:36:06] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[11:36:06] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[11:36:06] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[11:36:06] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[11:36:06] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[11:36:06] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[11:36:06] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[11:36:06] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[11:36:06] [PASSED] drm_test_check_output_bpc_dvi
[11:36:06] [PASSED] drm_test_check_output_bpc_format_vic_1
[11:36:06] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[11:36:06] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[11:36:06] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[11:36:06] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[11:36:06] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[11:36:06] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[11:36:06] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[11:36:06] [PASSED] drm_test_check_scrambler_needed_low_rate
[11:36:06] [PASSED] drm_test_check_scrambler_needed_high_rate
[11:36:06] [PASSED] drm_test_check_scrambler_needed_yuv420
[11:36:06] [PASSED] drm_test_check_scrambler_needed_deep_color
[11:36:06] [PASSED] drm_test_check_scrambler_needed_cleared
[11:36:06] ============ drm_test_check_hdmi_color_format  =============
[11:36:06] [PASSED] AUTO -> RGB
[11:36:06] [PASSED] YCBCR422 -> YUV422
[11:36:06] [PASSED] YCBCR420 -> YUV420
[11:36:06] [PASSED] YCBCR444 -> YUV444
[11:36:06] [PASSED] RGB -> RGB
[11:36:06] ======== [PASSED] drm_test_check_hdmi_color_format =========
[11:36:06] ======== drm_test_check_hdmi_color_format_420_only  ========
[11:36:06] [PASSED] RGB should fail
[11:36:06] [PASSED] YUV444 should fail
[11:36:06] [PASSED] YUV422 should fail
[11:36:06] [PASSED] YUV420 should work
[11:36:06] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[11:36:06] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[11:36:06] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[11:36:06] [PASSED] drm_test_check_broadcast_rgb_value
[11:36:06] [PASSED] drm_test_check_bpc_8_value
[11:36:06] [PASSED] drm_test_check_bpc_10_value
[11:36:06] [PASSED] drm_test_check_bpc_12_value
[11:36:06] [PASSED] drm_test_check_format_value
[11:36:06] [PASSED] drm_test_check_tmds_char_value
[11:36:06] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[11:36:06]  drm_atomic_helper_connector_hdmi_mode_valid (10 subtests) =
[11:36:06] [PASSED] drm_test_check_mode_valid
[11:36:06] [PASSED] drm_test_check_mode_valid_reject
[11:36:06] [PASSED] drm_test_check_mode_valid_reject_rate
[11:36:06] [PASSED] drm_test_check_mode_valid_reject_max_clock
[11:36:06] [PASSED] drm_test_check_mode_valid_reject_inferred_max_tmds_char_rate
[11:36:06] [PASSED] drm_test_check_mode_valid_connector_max_tmds_char_rate_precedes_driver_hook
[11:36:06] [PASSED] drm_test_check_mode_valid_driver_hook_limits_connector_max_tmds_char_rate
[11:36:06] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[11:36:06] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[11:36:06] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[11:36:06] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[11:36:06] = drm_atomic_helper_connector_hdmi_infoframes (6 subtests) =
[11:36:06] [PASSED] drm_test_check_infoframes
[11:36:06] ============== drm_test_check_spd_infoframe  ===============
[11:36:06] [PASSED] shorter-than-field
[11:36:06] [PASSED] whole-field
[11:36:06] ========== [PASSED] drm_test_check_spd_infoframe ===========
[11:36:06] [PASSED] drm_test_check_reject_avi_infoframe
[11:36:06] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[11:36:06] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[11:36:06] [PASSED] drm_test_check_reject_audio_infoframe
[11:36:06] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[11:36:06] ================= drm_managed (2 subtests) =================
[11:36:06] [PASSED] drm_test_managed_release_action
[11:36:06] [PASSED] drm_test_managed_run_action
[11:36:06] =================== [PASSED] drm_managed ===================
[11:36:06] =================== drm_mm (6 subtests) ====================
[11:36:06] [PASSED] drm_test_mm_init
[11:36:06] [PASSED] drm_test_mm_debug
[11:36:06] [PASSED] drm_test_mm_align32
[11:36:06] [PASSED] drm_test_mm_align64
[11:36:06] [PASSED] drm_test_mm_lowest
[11:36:06] [PASSED] drm_test_mm_highest
[11:36:06] ===================== [PASSED] drm_mm ======================
[11:36:06] ============= drm_modes_analog_tv (5 subtests) =============
[11:36:06] [PASSED] drm_test_modes_analog_tv_mono_576i
[11:36:06] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[11:36:06] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[11:36:06] [PASSED] drm_test_modes_analog_tv_pal_576i
[11:36:06] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[11:36:06] =============== [PASSED] drm_modes_analog_tv ===============
[11:36:06] ============== drm_panic_helper (3 subtests) ===============
[11:36:06] ============= drm_test_panic_screen_user_map  ==============
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[11:36:06] ========= [PASSED] drm_test_panic_screen_user_map ==========
[11:36:06] ============= drm_test_panic_screen_user_page  =============
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[11:36:06] ========= [PASSED] drm_test_panic_screen_user_page =========
[11:36:06] ========== drm_test_panic_screen_user_set_pixel  ===========
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[11:36:06] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[11:36:06] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[11:36:06] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[11:36:06] ================ [PASSED] drm_panic_helper =================
[11:36:06] ============== drm_plane_helper (2 subtests) ===============
[11:36:06] =============== drm_test_check_plane_state  ================
[11:36:06] [PASSED] clipping_simple
[11:36:06] [PASSED] clipping_rotate_reflect
[11:36:06] [PASSED] positioning_simple
[11:36:06] [PASSED] upscaling
[11:36:06] [PASSED] downscaling
[11:36:06] [PASSED] rounding1
[11:36:06] [PASSED] rounding2
[11:36:06] [PASSED] rounding3
[11:36:06] [PASSED] rounding4
[11:36:06] =========== [PASSED] drm_test_check_plane_state ============
[11:36:06] =========== drm_test_check_invalid_plane_state  ============
[11:36:06] [PASSED] positioning_invalid
[11:36:06] [PASSED] upscaling_invalid
[11:36:06] [PASSED] downscaling_invalid
[11:36:06] ======= [PASSED] drm_test_check_invalid_plane_state ========
[11:36:06] ================ [PASSED] drm_plane_helper =================
[11:36:06] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[11:36:06] ====== drm_test_connector_helper_tv_get_modes_check  =======
[11:36:06] [PASSED] None
[11:36:06] [PASSED] PAL
[11:36:06] [PASSED] NTSC
[11:36:06] [PASSED] Both, NTSC Default
[11:36:06] [PASSED] Both, PAL Default
[11:36:06] [PASSED] Both, NTSC Default, with PAL on command-line
[11:36:06] [PASSED] Both, PAL Default, with NTSC on command-line
[11:36:06] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[11:36:06] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[11:36:06] ================== drm_rect (10 subtests) ==================
[11:36:06] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[11:36:06] [PASSED] drm_test_rect_clip_scaled_not_clipped
[11:36:06] [PASSED] drm_test_rect_clip_scaled_clipped
[11:36:06] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[11:36:06] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[11:36:06] ================= drm_test_rect_intersect  =================
[11:36:06] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[11:36:06] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[11:36:06] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[11:36:06] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[11:36:06] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[11:36:06] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[11:36:06] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[11:36:06] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[11:36:06] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[11:36:06] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[11:36:06] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[11:36:06] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[11:36:06] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[11:36:06] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[11:36:06] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[11:36:06] ============= [PASSED] drm_test_rect_intersect =============
[11:36:06] ================ drm_test_rect_calc_hscale  ================
[11:36:06] [PASSED] normal use
[11:36:06] [PASSED] out of max range
[11:36:06] [PASSED] out of min range
[11:36:06] [PASSED] zero dst
[11:36:06] [PASSED] negative src
[11:36:06] [PASSED] negative dst
[11:36:06] ============ [PASSED] drm_test_rect_calc_hscale ============
[11:36:06] ================ drm_test_rect_calc_vscale  ================
[11:36:06] [PASSED] normal use
[11:36:06] [PASSED] out of max range
[11:36:06] [PASSED] out of min range
[11:36:06] [PASSED] zero dst
[11:36:06] [PASSED] negative src
[11:36:06] [PASSED] negative dst
[11:36:06] ============ [PASSED] drm_test_rect_calc_vscale ============
[11:36:06] ================== drm_test_rect_rotate  ===================
[11:36:06] [PASSED] reflect-x
[11:36:06] [PASSED] reflect-y
[11:36:06] [PASSED] rotate-0
[11:36:06] [PASSED] rotate-90
[11:36:06] [PASSED] rotate-180
[11:36:06] [PASSED] rotate-270
[11:36:06] ============== [PASSED] drm_test_rect_rotate ===============
[11:36:06] ================ drm_test_rect_rotate_inv  =================
[11:36:06] [PASSED] reflect-x
[11:36:06] [PASSED] reflect-y
[11:36:06] [PASSED] rotate-0
[11:36:06] [PASSED] rotate-90
[11:36:06] [PASSED] rotate-180
[11:36:06] [PASSED] rotate-270
[11:36:06] ============ [PASSED] drm_test_rect_rotate_inv =============
[11:36:06] ==================== [PASSED] drm_rect =====================
[11:36:06] ============ drm_sysfb_modeset_test (1 subtest) ============
[11:36:06] ============ drm_test_sysfb_build_fourcc_list  =============
[11:36:06] [PASSED] no native formats
[11:36:06] [PASSED] XRGB8888 as native format
[11:36:06] [PASSED] remove duplicates
[11:36:06] [PASSED] convert alpha formats
[11:36:06] [PASSED] random formats
[11:36:06] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[11:36:06] ============= [PASSED] drm_sysfb_modeset_test ==============
[11:36:06] ================== drm_fixp (2 subtests) ===================
[11:36:06] [PASSED] drm_test_int2fixp
[11:36:06] [PASSED] drm_test_sm2fixp
[11:36:06] ==================== [PASSED] drm_fixp =====================
[11:36:06] ============================================================
[11:36:06] Testing complete. Ran 701 tests: passed: 701
[11:36:06] Elapsed time: 28.939s total, 2.628s configuring, 25.944s building, 0.321s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[11:36:06] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[11:36:09] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[11:36:19] Starting KUnit Kernel (1/1)...
[11:36:19] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[11:36:19] ================= ttm_device (5 subtests) ==================
[11:36:20] [PASSED] ttm_device_init_basic
[11:36:20] [PASSED] ttm_device_init_multiple
[11:36:20] [PASSED] ttm_device_fini_basic
[11:36:20] [PASSED] ttm_device_init_no_vma_man
[11:36:20] ================== ttm_device_init_pools  ==================
[11:36:20] [PASSED] No DMA allocations, no DMA32 required
[11:36:20] [PASSED] DMA allocations, DMA32 required
[11:36:20] [PASSED] No DMA allocations, DMA32 required
[11:36:20] [PASSED] DMA allocations, no DMA32 required
[11:36:20] ============== [PASSED] ttm_device_init_pools ==============
[11:36:20] =================== [PASSED] ttm_device ====================
[11:36:20] ================== ttm_pool (8 subtests) ===================
[11:36:20] ================== ttm_pool_alloc_basic  ===================
[11:36:20] [PASSED] One page
[11:36:20] [PASSED] More than one page
[11:36:20] [PASSED] Above the allocation limit
[11:36:20] [PASSED] One page, with coherent DMA mappings enabled
[11:36:20] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[11:36:20] ============== [PASSED] ttm_pool_alloc_basic ===============
[11:36:20] ============== ttm_pool_alloc_basic_dma_addr  ==============
[11:36:20] [PASSED] One page
[11:36:20] [PASSED] More than one page
[11:36:20] [PASSED] Above the allocation limit
[11:36:20] [PASSED] One page, with coherent DMA mappings enabled
[11:36:20] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[11:36:20] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[11:36:20] [PASSED] ttm_pool_alloc_order_caching_match
[11:36:20] [PASSED] ttm_pool_alloc_caching_mismatch
[11:36:20] [PASSED] ttm_pool_alloc_order_mismatch
[11:36:20] [PASSED] ttm_pool_free_dma_alloc
[11:36:20] [PASSED] ttm_pool_free_no_dma_alloc
[11:36:20] [PASSED] ttm_pool_fini_basic
[11:36:20] ==================== [PASSED] ttm_pool =====================
[11:36:20] ================ ttm_resource (8 subtests) =================
[11:36:20] ================= ttm_resource_init_basic  =================
[11:36:20] [PASSED] Init resource in TTM_PL_SYSTEM
[11:36:20] [PASSED] Init resource in TTM_PL_VRAM
[11:36:20] [PASSED] Init resource in a private placement
[11:36:20] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[11:36:20] ============= [PASSED] ttm_resource_init_basic =============
[11:36:20] [PASSED] ttm_resource_init_pinned
[11:36:20] [PASSED] ttm_resource_fini_basic
[11:36:20] [PASSED] ttm_resource_manager_init_basic
[11:36:20] [PASSED] ttm_resource_manager_usage_basic
[11:36:20] [PASSED] ttm_resource_manager_set_used_basic
[11:36:20] [PASSED] ttm_sys_man_alloc_basic
[11:36:20] [PASSED] ttm_sys_man_free_basic
[11:36:20] ================== [PASSED] ttm_resource ===================
[11:36:20] =================== ttm_tt (15 subtests) ===================
[11:36:20] ==================== ttm_tt_init_basic  ====================
[11:36:20] [PASSED] Page-aligned size
[11:36:20] [PASSED] Extra pages requested
[11:36:20] ================ [PASSED] ttm_tt_init_basic ================
[11:36:20] [PASSED] ttm_tt_init_misaligned
[11:36:20] [PASSED] ttm_tt_fini_basic
[11:36:20] [PASSED] ttm_tt_fini_sg
[11:36:20] [PASSED] ttm_tt_fini_shmem
[11:36:20] [PASSED] ttm_tt_create_basic
[11:36:20] [PASSED] ttm_tt_create_invalid_bo_type
[11:36:20] [PASSED] ttm_tt_create_ttm_exists
[11:36:20] [PASSED] ttm_tt_create_failed
[11:36:20] [PASSED] ttm_tt_destroy_basic
[11:36:20] [PASSED] ttm_tt_populate_null_ttm
[11:36:20] [PASSED] ttm_tt_populate_populated_ttm
[11:36:20] [PASSED] ttm_tt_unpopulate_basic
[11:36:20] [PASSED] ttm_tt_unpopulate_empty_ttm
[11:36:20] [PASSED] ttm_tt_swapin_basic
[11:36:20] ===================== [PASSED] ttm_tt ======================
[11:36:20] =================== ttm_bo (14 subtests) ===================
[11:36:20] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[11:36:20] [PASSED] Cannot be interrupted and sleeps
[11:36:20] [PASSED] Cannot be interrupted, locks straight away
[11:36:20] [PASSED] Can be interrupted, sleeps
[11:36:20] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[11:36:20] [PASSED] ttm_bo_reserve_locked_no_sleep
[11:36:20] [PASSED] ttm_bo_reserve_no_wait_ticket
[11:36:20] [PASSED] ttm_bo_reserve_double_resv
[11:36:20] [PASSED] ttm_bo_reserve_interrupted
[11:36:20] [PASSED] ttm_bo_reserve_deadlock
[11:36:20] [PASSED] ttm_bo_unreserve_basic
[11:36:20] [PASSED] ttm_bo_unreserve_pinned
[11:36:20] [PASSED] ttm_bo_unreserve_bulk
[11:36:20] [PASSED] ttm_bo_fini_basic
[11:36:20] [PASSED] ttm_bo_fini_shared_resv
[11:36:20] [PASSED] ttm_bo_pin_basic
[11:36:20] [PASSED] ttm_bo_pin_unpin_resource
[11:36:20] [PASSED] ttm_bo_multiple_pin_one_unpin
[11:36:20] ===================== [PASSED] ttm_bo ======================
[11:36:20] ============== ttm_bo_validate (22 subtests) ===============
[11:36:20] ============== ttm_bo_init_reserved_sys_man  ===============
[11:36:20] [PASSED] Buffer object for userspace
[11:36:20] [PASSED] Kernel buffer object
[11:36:20] [PASSED] Shared buffer object
[11:36:20] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[11:36:20] ============== ttm_bo_init_reserved_mock_man  ==============
[11:36:20] [PASSED] Buffer object for userspace
[11:36:20] [PASSED] Kernel buffer object
[11:36:20] [PASSED] Shared buffer object
[11:36:20] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[11:36:20] [PASSED] ttm_bo_init_reserved_resv
[11:36:20] ================== ttm_bo_validate_basic  ==================
[11:36:20] [PASSED] Buffer object for userspace
[11:36:20] [PASSED] Kernel buffer object
[11:36:20] [PASSED] Shared buffer object
[11:36:20] ============== [PASSED] ttm_bo_validate_basic ==============
[11:36:20] [PASSED] ttm_bo_validate_invalid_placement
[11:36:20] ============= ttm_bo_validate_same_placement  ==============
[11:36:20] [PASSED] System manager
[11:36:20] [PASSED] VRAM manager
[11:36:20] ========= [PASSED] ttm_bo_validate_same_placement ==========
[11:36:20] [PASSED] ttm_bo_validate_failed_alloc
[11:36:20] [PASSED] ttm_bo_validate_pinned
[11:36:20] [PASSED] ttm_bo_validate_busy_placement
[11:36:20] ================ ttm_bo_validate_multihop  =================
[11:36:20] [PASSED] Buffer object for userspace
[11:36:20] [PASSED] Kernel buffer object
[11:36:20] [PASSED] Shared buffer object
[11:36:20] ============ [PASSED] ttm_bo_validate_multihop =============
[11:36:20] ========== ttm_bo_validate_no_placement_signaled  ==========
[11:36:20] [PASSED] Buffer object in system domain, no page vector
[11:36:20] [PASSED] Buffer object in system domain with an existing page vector
[11:36:20] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[11:36:20] ======== ttm_bo_validate_no_placement_not_signaled  ========
[11:36:20] [PASSED] Buffer object for userspace
[11:36:20] [PASSED] Kernel buffer object
[11:36:20] [PASSED] Shared buffer object
[11:36:20] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[11:36:20] [PASSED] ttm_bo_validate_move_fence_signaled
[11:36:20] ========= ttm_bo_validate_move_fence_not_signaled  =========
[11:36:20] [PASSED] Waits for GPU
[11:36:20] [PASSED] Tries to lock straight away
[11:36:20] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[11:36:20] [PASSED] ttm_bo_validate_swapout
[11:36:20] [PASSED] ttm_bo_validate_happy_evict
[11:36:20] [PASSED] ttm_bo_validate_all_pinned_evict
[11:36:20] [PASSED] ttm_bo_validate_allowed_only_evict
[11:36:20] [PASSED] ttm_bo_validate_deleted_evict
[11:36:20] [PASSED] ttm_bo_validate_busy_domain_evict
[11:36:20] [PASSED] ttm_bo_validate_evict_gutting
[11:36:20] [PASSED] ttm_bo_validate_recursive_evict
[11:36:20] ================= [PASSED] ttm_bo_validate =================
[11:36:20] ============================================================
[11:36:20] Testing complete. Ran 102 tests: passed: 102
[11:36:20] Elapsed time: 13.254s total, 2.558s configuring, 10.481s building, 0.178s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[11:36:20] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[11:36:22] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[11:36:31] Starting KUnit Kernel (1/1)...
[11:36:31] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[11:36:31] =============== dma-buf-fence (12 subtests) ================
[11:36:31] [PASSED] test_sanitycheck
[11:36:31] [PASSED] test_signaling
[11:36:31] [PASSED] test_add_callback
[11:36:31] [PASSED] test_late_add_callback
[11:36:31] [PASSED] test_rm_callback
[11:36:31] [PASSED] test_late_rm_callback
[11:36:31] [PASSED] test_status
[11:36:31] [PASSED] test_error
[11:36:31] [PASSED] test_wait
[11:36:31] [PASSED] test_wait_timeout
[11:36:31] [PASSED] test_stub
[11:36:31] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[11:36:31] ================== [PASSED] dma-buf-fence ==================
[11:36:31] ============ dma-buf-fence-chain (11 subtests) =============
[11:36:31] [PASSED] test_sanitycheck
[11:36:31] [PASSED] test_find_seqno
[11:36:31] [PASSED] test_find_signaled
[11:36:31] [PASSED] test_find_out_of_order
[11:36:36] [PASSED] test_find_gap
[11:36:36] [PASSED] test_find_race
[11:36:36] [PASSED] test_signal_forward
[11:36:36] [PASSED] test_signal_backward
[11:36:36] [PASSED] test_wait_forward
[11:36:37] [PASSED] test_wait_backward
[11:36:37] [PASSED] test_wait_random
[11:36:37] =============== [PASSED] dma-buf-fence-chain ===============
[11:36:37] ============ dma-buf-fence-unwrap (11 subtests) ============
[11:36:37] [PASSED] test_sanitycheck
[11:36:37] [PASSED] test_unwrap_array
[11:36:37] [PASSED] test_unwrap_chain
[11:36:37] [PASSED] test_unwrap_chain_array
[11:36:37] [PASSED] test_unwrap_merge
[11:36:37] [PASSED] test_unwrap_merge_duplicate
[11:36:37] [PASSED] test_unwrap_merge_seqno
[11:36:37] [PASSED] test_unwrap_merge_order
[11:36:37] [PASSED] test_unwrap_merge_complex
[11:36:37] [PASSED] test_unwrap_merge_complex_seqno
[11:36:37] [PASSED] test_dedup_empty
[11:36:37] ============== [PASSED] dma-buf-fence-unwrap ===============
[11:36:37] ================ dma-buf-resv (5 subtests) =================
[11:36:37] [PASSED] test_sanitycheck
[11:36:37] ===================== test_signaling  ======================
[11:36:37] [PASSED] kernel
[11:36:37] [PASSED] write
[11:36:37] [PASSED] read
[11:36:37] [PASSED] bookkeep
[11:36:37] ================= [PASSED] test_signaling ==================
[11:36:37] ====================== test_for_each  ======================
[11:36:37] [PASSED] kernel
[11:36:37] [PASSED] write
[11:36:37] [PASSED] read
[11:36:37] [PASSED] bookkeep
[11:36:37] ================== [PASSED] test_for_each ==================
[11:36:37] ================= test_for_each_unlocked  ==================
[11:36:37] [PASSED] kernel
[11:36:37] [PASSED] write
[11:36:37] [PASSED] read
[11:36:37] [PASSED] bookkeep
[11:36:37] ============= [PASSED] test_for_each_unlocked ==============
[11:36:37] ===================== test_get_fences  =====================
[11:36:37] [PASSED] kernel
[11:36:37] [PASSED] write
[11:36:37] [PASSED] read
[11:36:37] [PASSED] bookkeep
[11:36:37] ================= [PASSED] test_get_fences =================
[11:36:37] ================== [PASSED] dma-buf-resv ===================
[11:36:37] ============================================================
[11:36:37] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[11:36:37] Elapsed time: 16.754s total, 2.591s configuring, 8.791s building, 5.345s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


