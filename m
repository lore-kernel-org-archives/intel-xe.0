Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB34B606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 02:29:27 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2E2510E9E2;
	Mon, 28 Dec 2026 02:29:27 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A83710E6BE;
 Mon, 28 Dec 2026 02:29:26 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_gpu/buddy=3A_find_range-biased?=
 =?utf-8?q?_blocks_in_the_free_trees?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "William Palacek" <william.palacek@amd.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 28 Dec 2026 02:29:26 -0000
Message-ID: <179842496627.62525.12195883496251494368@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <cover.1798424024.git.William.Palacek@amd.com>
In-Reply-To: <cover.1798424024.git.William.Palacek@amd.com>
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

Series: gpu/buddy: find range-biased blocks in the free trees
URL   : https://patchwork.freedesktop.org/series/182801/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[02:27:11] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[02:27:16] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[02:27:37] Starting KUnit Kernel (1/1)...
[02:27:37] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[02:27:37] ================= gpu_buddy (16 subtests) ==================
[02:27:37] [PASSED] gpu_test_buddy_alloc_limit
[02:27:37] [PASSED] gpu_test_buddy_alloc_optimistic
[02:27:37] [PASSED] gpu_test_buddy_alloc_pessimistic
[02:27:37] [PASSED] gpu_test_buddy_alloc_pathological
[02:27:37] [PASSED] gpu_test_buddy_alloc_contiguous
[02:27:37] [PASSED] gpu_test_buddy_alloc_clear
[02:27:37] [PASSED] gpu_test_buddy_alloc_range
[02:27:37] [PASSED] gpu_test_buddy_alloc_range_bias
[02:27:38] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[02:27:38] [PASSED] gpu_test_buddy_fragmentation_performance
[02:27:39] [PASSED] gpu_test_buddy_dirty_tracker_performance
[02:27:39] [PASSED] gpu_test_buddy_range_bias_performance
[02:27:39] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[02:27:39] [PASSED] gpu_test_buddy_offset_aligned_allocation
[02:27:39] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[02:27:39] [PASSED] gpu_test_buddy_addr_to_block
[02:27:39] ==================== [PASSED] gpu_buddy ====================
[02:27:39] ============================================================
[02:27:39] Testing complete. Ran 16 tests: passed: 16
[02:27:39] Elapsed time: 28.116s total, 5.222s configuring, 20.925s building, 1.890s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[02:27:39] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[02:27:42] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[02:28:20] Starting KUnit Kernel (1/1)...
[02:28:20] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[02:28:20] ================ xe_ggtt_iov (10 subtests) =================
[02:28:20] [PASSED] init_shared_pf
[02:28:20] [PASSED] init_partial_overlap
[02:28:20] [PASSED] alloc_usable_pool_low
[02:28:20] [PASSED] alloc_shareable_pool_high
[02:28:20] [PASSED] alloc_partial_overlap
[02:28:20] [PASSED] alloc_partial_overlap_usable_full
[02:28:20] [PASSED] alloc_partial_overlap_shareable_full
[02:28:20] [PASSED] alloc_shareable_pool_unavailable
[02:28:20] [PASSED] alloc_shareable_pool_oversized
[02:28:20] [PASSED] alloc_shareable_aligned_addr
[02:28:20] =================== [PASSED] xe_ggtt_iov ===================
[02:28:20] =================== xe_ggtt (3 subtests) ===================
[02:28:20] [PASSED] init_native
[02:28:20] [PASSED] alloc_usable_pool_native
[02:28:20] [PASSED] alloc_usable_pool_oversized
[02:28:20] ===================== [PASSED] xe_ggtt =====================
[02:28:20] ================== guc_buf (11 subtests) ===================
[02:28:20] [PASSED] test_smallest
[02:28:20] [PASSED] test_largest
[02:28:20] [PASSED] test_granular
[02:28:20] [PASSED] test_unique
[02:28:20] [PASSED] test_overlap
[02:28:20] [PASSED] test_reusable
[02:28:20] [PASSED] test_too_big
[02:28:20] [PASSED] test_flush
[02:28:20] [PASSED] test_lookup
[02:28:20] [PASSED] test_data
[02:28:20] [PASSED] test_class
[02:28:20] ===================== [PASSED] guc_buf =====================
[02:28:20] =================== guc_dbm (9 subtests) ===================
[02:28:20] [PASSED] test_init_out_of_range
[02:28:20] [PASSED] test_empty
[02:28:20] [PASSED] test_default
[02:28:20] ======================== test_size  ========================
[02:28:20] [PASSED] 4
[02:28:20] [PASSED] 8
[02:28:20] [PASSED] 32
[02:28:20] [PASSED] 256
[02:28:20] ==================== [PASSED] test_size ====================
[02:28:20] ======================= test_reuse  ========================
[02:28:20] [PASSED] 4
[02:28:20] [PASSED] 8
[02:28:20] [PASSED] 32
[02:28:20] [PASSED] 256
[02:28:20] =================== [PASSED] test_reuse ====================
[02:28:20] =================== test_range_overlap  ====================
[02:28:20] [PASSED] 4
[02:28:20] [PASSED] 8
[02:28:20] [PASSED] 32
[02:28:20] [PASSED] 256
[02:28:20] =============== [PASSED] test_range_overlap ================
[02:28:20] =================== test_range_compact  ====================
[02:28:20] [PASSED] 4
[02:28:20] [PASSED] 8
[02:28:20] [PASSED] 32
[02:28:20] [PASSED] 256
[02:28:20] =============== [PASSED] test_range_compact ================
[02:28:20] [PASSED] test_used_usable
[02:28:20] [PASSED] test_release_usable_range
[02:28:20] ===================== [PASSED] guc_dbm =====================
[02:28:20] ================= guc_dbm_pf (15 subtests) =================
[02:28:20] [PASSED] test_init_shared
[02:28:20] ==================== test_range_spare  =====================
[02:28:20] [PASSED] 4
[02:28:20] [PASSED] 8
[02:28:20] [PASSED] 32
[02:28:20] [PASSED] 256
[02:28:20] ================ [PASSED] test_range_spare =================
[02:28:20] [PASSED] test_limits
[02:28:20] [PASSED] test_overlap
[02:28:20] [PASSED] test_overlap_alloc
[02:28:20] [PASSED] test_overlap_release
[02:28:20] [PASSED] test_overlap_partial_init
[02:28:20] [PASSED] test_overlap_partial_shared_range_blocking
[02:28:20] [PASSED] test_used_shareable
[02:28:20] [PASSED] test_used_mixed
[02:28:20] [PASSED] test_release_shareable_range
[02:28:20] [PASSED] test_split_boundaries
[02:28:20] [PASSED] test_shareable_quota
[02:28:20] [PASSED] test_shareable_spare
[02:28:20] [PASSED] test_shareable_spare_fragmented_tail
[02:28:20] =================== [PASSED] guc_dbm_pf ====================
[02:28:20] ================== guc_idm (22 subtests) ===================
[02:28:20] [PASSED] bad_init
[02:28:20] [PASSED] no_init
[02:28:20] [PASSED] init_fini
[02:28:20] [PASSED] check_init_small
[02:28:20] [PASSED] check_init_shared
[02:28:20] [PASSED] check_used
[02:28:20] [PASSED] check_quota
[02:28:20] [PASSED] check_all
[02:28:20] [PASSED] check_limits
[02:28:20] [PASSED] check_overlap
[02:28:20] [PASSED] check_overlap_alloc
[02:28:20] [PASSED] check_overlap_release
[02:28:20] [PASSED] check_overlap_partial_init
[02:28:20] [PASSED] check_overlap_partial_shared_range_blocking
[02:28:20] [PASSED] check_used_usable
[02:28:20] [PASSED] check_used_shareable
[02:28:20] [PASSED] check_used_mixed
[02:28:20] [PASSED] check_release_usable_range
[02:28:20] [PASSED] check_release_shareable_range
[02:28:20] [PASSED] check_split_boundaries
[02:28:20] [PASSED] check_shareable_spare
[02:28:20] [PASSED] check_shareable_spare_fragmented_tail
[02:28:20] ===================== [PASSED] guc_idm =====================
[02:28:20] ============== guc_klv_helpers (14 subtests) ===============
[02:28:20] [PASSED] test_count
[02:28:20] [PASSED] test_print_nested
[02:28:20] [PASSED] test_encode_u32
[02:28:20] [PASSED] test_encode_u64
[02:28:20] [PASSED] test_encode_string
[02:28:20] [PASSED] test_encode_object_raw
[02:28:20] [PASSED] test_encode_object_klv
[02:28:20] [PASSED] test_encode_object_nested
[02:28:20] [PASSED] test_encode_object_basic
[02:28:20] ===================== test_decode_u16  =====================
[02:28:20] [PASSED] empty
[02:28:20] [PASSED] valid
[02:28:20] [PASSED] max
[02:28:20] [PASSED] big
[02:28:20] [PASSED] long
[02:28:20] ================= [PASSED] test_decode_u16 =================
[02:28:20] ===================== test_decode_u32  =====================
[02:28:20] [PASSED] empty
[02:28:20] [PASSED] valid
[02:28:20] [PASSED] max
[02:28:20] [PASSED] long
[02:28:20] ================= [PASSED] test_decode_u32 =================
[02:28:20] ===================== test_decode_u64  =====================
[02:28:20] [PASSED] empty
[02:28:20] [PASSED] short
[02:28:20] [PASSED] valid
[02:28:20] [PASSED] max
[02:28:20] [PASSED] long
[02:28:20] ================= [PASSED] test_decode_u64 =================
[02:28:20] ===================== test_decode_str  =====================
[02:28:20] [PASSED] empty
[02:28:20] [PASSED] one
[02:28:20] [PASSED] one_trash
[02:28:20] [PASSED] two
[02:28:20] [PASSED] two_trash
[02:28:20] [PASSED] three
[02:28:20] [PASSED] dword
[02:28:20] [PASSED] four
[02:28:20] [PASSED] five
[02:28:20] [PASSED] six
[02:28:20] [PASSED] seven
[02:28:20] [PASSED] qword
[02:28:20] ================= [PASSED] test_decode_str =================
[02:28:20] [PASSED] test_print
[02:28:20] ================= [PASSED] guc_klv_helpers =================
[02:28:20] ================== xe_guc_log (1 subtest) ==================
[02:28:20] =================== test_add_crash_dump  ===================
[02:28:20] [PASSED] zero_size
[02:28:20] [PASSED] single_chunk_all_zero
[02:28:20] [PASSED] single_chunk_nonzero
[02:28:20] [PASSED] span_two_chunks_all_zero
[02:28:20] [PASSED] span_two_chunks_nonzero_in_first
[02:28:20] [PASSED] span_two_chunks_nonzero_in_second
[02:28:20] [PASSED] span_three_chunks_nonzero_last_byte
[02:28:20] [PASSED] end_at_snapshot_size_all_zero
[02:28:20] [PASSED] end_at_snapshot_size_nonzero
[02:28:20] =============== [PASSED] test_add_crash_dump ===============
[02:28:20] =================== [PASSED] xe_guc_log ====================
[02:28:20] =================== xe_log (6 subtests) ====================
[02:28:20] [PASSED] demo_cper
[02:28:20] [PASSED] demo_dmesg
[02:28:20] [PASSED] test_cper_null_xe
[02:28:20] ======================= test_dmesg  ========================
[02:28:20] [PASSED] test_fatal
[02:28:20] [PASSED] test_fatal_tile
[02:28:20] [PASSED] test_fatal_gt
[02:28:20] [PASSED] test_fatal_comp
[02:28:20] [PASSED] test_fatal_comp_tile
[02:28:20] [PASSED] test_fatal_comp_gt
[02:28:20] [PASSED] test_fatal_all
[02:28:20] [PASSED] test_recoverable
[02:28:20] [PASSED] test_recoverable_tile
[02:28:20] [PASSED] test_recoverable_gt
[02:28:20] [PASSED] test_recoverable_comp
[02:28:20] [PASSED] test_recoverable_comp_tile
[02:28:20] [PASSED] test_recoverable_comp_gt
[02:28:20] [PASSED] test_recoverable_all
[02:28:20] [PASSED] test_info
[02:28:20] [PASSED] test_info_tile
[02:28:20] [PASSED] test_info_gt
[02:28:20] [PASSED] test_info_err
[02:28:20] [PASSED] test_info_comp
[02:28:20] [PASSED] test_info_comp_tile
[02:28:20] [PASSED] test_info_comp_gt
[02:28:20] [PASSED] test_info_all
[02:28:20] [PASSED] test_hw_fatal
[02:28:20] [PASSED] test_hw_recoverable
[02:28:20] [PASSED] test_hw_corrected
[02:28:20] [PASSED] test_hw_informational
[02:28:20] =================== [PASSED] test_dmesg ====================
[02:28:20] ====================== test_sw_cper  =======================
[02:28:20] [PASSED] sw-fatal-errno
[02:28:20] [PASSED] sw-recoverable-errno
[02:28:20] [PASSED] sw-corrected
[02:28:20] [PASSED] sw-informational
[02:28:20] [PASSED] sw-with-error-class
[02:28:20] ================== [PASSED] test_sw_cper ===================
[02:28:20] ====================== test_invalid  =======================
[02:28:20] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[02:28:20] ================== [SKIPPED] test_invalid ==================
[02:28:20] ===================== [PASSED] xe_log ======================
[02:28:20] ================== no_relay (3 subtests) ===================
[02:28:20] [PASSED] xe_drops_guc2pf_if_not_ready
[02:28:20] [PASSED] xe_drops_guc2vf_if_not_ready
[02:28:20] [PASSED] xe_rejects_send_if_not_ready
[02:28:20] ==================== [PASSED] no_relay =====================
[02:28:20] ================== pf_relay (14 subtests) ==================
[02:28:20] [PASSED] pf_rejects_guc2pf_too_short
[02:28:20] [PASSED] pf_rejects_guc2pf_too_long
[02:28:20] [PASSED] pf_rejects_guc2pf_no_payload
[02:28:20] [PASSED] pf_fails_no_payload
[02:28:20] [PASSED] pf_fails_bad_origin
[02:28:20] [PASSED] pf_fails_bad_type
[02:28:20] [PASSED] pf_txn_reports_error
[02:28:20] [PASSED] pf_txn_sends_pf2guc
[02:28:20] [PASSED] pf_sends_pf2guc
[02:28:20] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[02:28:20] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[02:28:20] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[02:28:20] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[02:28:20] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[02:28:20] ==================== [PASSED] pf_relay =====================
[02:28:20] ================== vf_relay (3 subtests) ===================
[02:28:20] [PASSED] vf_rejects_guc2vf_too_short
[02:28:20] [PASSED] vf_rejects_guc2vf_too_long
[02:28:20] [PASSED] vf_rejects_guc2vf_no_payload
[02:28:20] ==================== [PASSED] vf_relay =====================
[02:28:20] ================ pf_gt_config (9 subtests) =================
[02:28:20] [PASSED] fair_contexts_1vf
[02:28:20] [PASSED] fair_doorbells_1vf
[02:28:20] [PASSED] fair_ggtt_1vf
[02:28:20] ====================== fair_vram_1vf  ======================
[02:28:20] [PASSED] 3.50 GiB
[02:28:20] [PASSED] 11.5 GiB
[02:28:20] [PASSED] 15.5 GiB
[02:28:20] [PASSED] 31.5 GiB
[02:28:20] [PASSED] 63.5 GiB
[02:28:20] [PASSED] 1.91 GiB
[02:28:20] ================== [PASSED] fair_vram_1vf ==================
[02:28:20] ================ fair_vram_1vf_admin_only  =================
[02:28:20] [PASSED] 3.50 GiB
[02:28:20] [PASSED] 11.5 GiB
[02:28:20] [PASSED] 15.5 GiB
[02:28:20] [PASSED] 31.5 GiB
[02:28:20] [PASSED] 63.5 GiB
[02:28:20] [PASSED] 1.91 GiB
[02:28:20] ============ [PASSED] fair_vram_1vf_admin_only =============
[02:28:20] ====================== fair_contexts  ======================
[02:28:20] [PASSED] 1 VF
[02:28:20] [PASSED] 2 VFs
[02:28:20] [PASSED] 3 VFs
[02:28:20] [PASSED] 4 VFs
[02:28:20] [PASSED] 5 VFs
[02:28:20] [PASSED] 6 VFs
[02:28:20] [PASSED] 7 VFs
[02:28:20] [PASSED] 8 VFs
[02:28:20] [PASSED] 9 VFs
[02:28:20] [PASSED] 10 VFs
[02:28:20] [PASSED] 11 VFs
[02:28:20] [PASSED] 12 VFs
[02:28:20] [PASSED] 13 VFs
[02:28:20] [PASSED] 14 VFs
[02:28:20] [PASSED] 15 VFs
[02:28:20] [PASSED] 16 VFs
[02:28:20] [PASSED] 17 VFs
[02:28:20] [PASSED] 18 VFs
[02:28:20] [PASSED] 19 VFs
[02:28:20] [PASSED] 20 VFs
[02:28:20] [PASSED] 21 VFs
[02:28:20] [PASSED] 22 VFs
[02:28:20] [PASSED] 23 VFs
[02:28:20] [PASSED] 24 VFs
[02:28:20] [PASSED] 25 VFs
[02:28:20] [PASSED] 26 VFs
[02:28:20] [PASSED] 27 VFs
[02:28:20] [PASSED] 28 VFs
[02:28:20] [PASSED] 29 VFs
[02:28:20] [PASSED] 30 VFs
[02:28:20] [PASSED] 31 VFs
[02:28:20] [PASSED] 32 VFs
[02:28:20] [PASSED] 33 VFs
[02:28:20] [PASSED] 34 VFs
[02:28:20] [PASSED] 35 VFs
[02:28:20] [PASSED] 36 VFs
[02:28:20] [PASSED] 37 VFs
[02:28:20] [PASSED] 38 VFs
[02:28:20] [PASSED] 39 VFs
[02:28:20] [PASSED] 40 VFs
[02:28:20] [PASSED] 41 VFs
[02:28:20] [PASSED] 42 VFs
[02:28:20] [PASSED] 43 VFs
[02:28:20] [PASSED] 44 VFs
[02:28:20] [PASSED] 45 VFs
[02:28:20] [PASSED] 46 VFs
[02:28:20] [PASSED] 47 VFs
[02:28:20] [PASSED] 48 VFs
[02:28:20] [PASSED] 49 VFs
[02:28:20] [PASSED] 50 VFs
[02:28:20] [PASSED] 51 VFs
[02:28:20] [PASSED] 52 VFs
[02:28:20] [PASSED] 53 VFs
[02:28:20] [PASSED] 54 VFs
[02:28:20] [PASSED] 55 VFs
[02:28:20] [PASSED] 56 VFs
[02:28:20] [PASSED] 57 VFs
[02:28:20] [PASSED] 58 VFs
[02:28:20] [PASSED] 59 VFs
[02:28:20] [PASSED] 60 VFs
[02:28:20] [PASSED] 61 VFs
[02:28:20] [PASSED] 62 VFs
[02:28:20] [PASSED] 63 VFs
[02:28:20] ================== [PASSED] fair_contexts ==================
[02:28:20] ===================== fair_doorbells  ======================
[02:28:20] [PASSED] 1 VF
[02:28:20] [PASSED] 2 VFs
[02:28:20] [PASSED] 3 VFs
[02:28:20] [PASSED] 4 VFs
[02:28:20] [PASSED] 5 VFs
[02:28:20] [PASSED] 6 VFs
[02:28:20] [PASSED] 7 VFs
[02:28:20] [PASSED] 8 VFs
[02:28:20] [PASSED] 9 VFs
[02:28:20] [PASSED] 10 VFs
[02:28:20] [PASSED] 11 VFs
[02:28:20] [PASSED] 12 VFs
[02:28:20] [PASSED] 13 VFs
[02:28:20] [PASSED] 14 VFs
[02:28:20] [PASSED] 15 VFs
[02:28:20] [PASSED] 16 VFs
[02:28:20] [PASSED] 17 VFs
[02:28:20] [PASSED] 18 VFs
[02:28:20] [PASSED] 19 VFs
[02:28:20] [PASSED] 20 VFs
[02:28:20] [PASSED] 21 VFs
[02:28:20] [PASSED] 22 VFs
[02:28:20] [PASSED] 23 VFs
[02:28:20] [PASSED] 24 VFs
[02:28:20] [PASSED] 25 VFs
[02:28:20] [PASSED] 26 VFs
[02:28:20] [PASSED] 27 VFs
[02:28:20] [PASSED] 28 VFs
[02:28:20] [PASSED] 29 VFs
[02:28:20] [PASSED] 30 VFs
[02:28:20] [PASSED] 31 VFs
[02:28:20] [PASSED] 32 VFs
[02:28:20] [PASSED] 33 VFs
[02:28:20] [PASSED] 34 VFs
[02:28:20] [PASSED] 35 VFs
[02:28:20] [PASSED] 36 VFs
[02:28:20] [PASSED] 37 VFs
[02:28:20] [PASSED] 38 VFs
[02:28:20] [PASSED] 39 VFs
[02:28:20] [PASSED] 40 VFs
[02:28:20] [PASSED] 41 VFs
[02:28:20] [PASSED] 42 VFs
[02:28:20] [PASSED] 43 VFs
[02:28:20] [PASSED] 44 VFs
[02:28:20] [PASSED] 45 VFs
[02:28:20] [PASSED] 46 VFs
[02:28:20] [PASSED] 47 VFs
[02:28:20] [PASSED] 48 VFs
[02:28:20] [PASSED] 49 VFs
[02:28:20] [PASSED] 50 VFs
[02:28:20] [PASSED] 51 VFs
[02:28:20] [PASSED] 52 VFs
[02:28:20] [PASSED] 53 VFs
[02:28:20] [PASSED] 54 VFs
[02:28:20] [PASSED] 55 VFs
[02:28:20] [PASSED] 56 VFs
[02:28:20] [PASSED] 57 VFs
[02:28:20] [PASSED] 58 VFs
[02:28:20] [PASSED] 59 VFs
[02:28:20] [PASSED] 60 VFs
[02:28:20] [PASSED] 61 VFs
[02:28:20] [PASSED] 62 VFs
[02:28:20] [PASSED] 63 VFs
[02:28:20] ================= [PASSED] fair_doorbells ==================
[02:28:20] ======================== fair_ggtt  ========================
[02:28:20] [PASSED] 1 VF
[02:28:20] [PASSED] 2 VFs
[02:28:20] [PASSED] 3 VFs
[02:28:20] [PASSED] 4 VFs
[02:28:20] [PASSED] 5 VFs
[02:28:20] [PASSED] 6 VFs
[02:28:20] [PASSED] 7 VFs
[02:28:20] [PASSED] 8 VFs
[02:28:20] [PASSED] 9 VFs
[02:28:20] [PASSED] 10 VFs
[02:28:20] [PASSED] 11 VFs
[02:28:20] [PASSED] 12 VFs
[02:28:20] [PASSED] 13 VFs
[02:28:20] [PASSED] 14 VFs
[02:28:20] [PASSED] 15 VFs
[02:28:20] [PASSED] 16 VFs
[02:28:20] [PASSED] 17 VFs
[02:28:20] [PASSED] 18 VFs
[02:28:20] [PASSED] 19 VFs
[02:28:20] [PASSED] 20 VFs
[02:28:20] [PASSED] 21 VFs
[02:28:20] [PASSED] 22 VFs
[02:28:20] [PASSED] 23 VFs
[02:28:20] [PASSED] 24 VFs
[02:28:20] [PASSED] 25 VFs
[02:28:20] [PASSED] 26 VFs
[02:28:20] [PASSED] 27 VFs
[02:28:20] [PASSED] 28 VFs
[02:28:20] [PASSED] 29 VFs
[02:28:20] [PASSED] 30 VFs
[02:28:20] [PASSED] 31 VFs
[02:28:20] [PASSED] 32 VFs
[02:28:20] [PASSED] 33 VFs
[02:28:20] [PASSED] 34 VFs
[02:28:20] [PASSED] 35 VFs
[02:28:20] [PASSED] 36 VFs
[02:28:20] [PASSED] 37 VFs
[02:28:20] [PASSED] 38 VFs
[02:28:20] [PASSED] 39 VFs
[02:28:20] [PASSED] 40 VFs
[02:28:20] [PASSED] 41 VFs
[02:28:20] [PASSED] 42 VFs
[02:28:20] [PASSED] 43 VFs
[02:28:20] [PASSED] 44 VFs
[02:28:20] [PASSED] 45 VFs
[02:28:20] [PASSED] 46 VFs
[02:28:20] [PASSED] 47 VFs
[02:28:20] [PASSED] 48 VFs
[02:28:20] [PASSED] 49 VFs
[02:28:20] [PASSED] 50 VFs
[02:28:20] [PASSED] 51 VFs
[02:28:20] [PASSED] 52 VFs
[02:28:20] [PASSED] 53 VFs
[02:28:20] [PASSED] 54 VFs
[02:28:20] [PASSED] 55 VFs
[02:28:20] [PASSED] 56 VFs
[02:28:20] [PASSED] 57 VFs
[02:28:20] [PASSED] 58 VFs
[02:28:20] [PASSED] 59 VFs
[02:28:20] [PASSED] 60 VFs
[02:28:20] [PASSED] 61 VFs
[02:28:20] [PASSED] 62 VFs
[02:28:20] [PASSED] 63 VFs
[02:28:20] ==================== [PASSED] fair_ggtt ====================
[02:28:20] ======================== fair_vram  ========================
[02:28:20] [PASSED] 1 VF
[02:28:20] [PASSED] 2 VFs
[02:28:20] [PASSED] 3 VFs
[02:28:20] [PASSED] 4 VFs
[02:28:20] [PASSED] 5 VFs
[02:28:20] [PASSED] 6 VFs
[02:28:20] [PASSED] 7 VFs
[02:28:20] [PASSED] 8 VFs
[02:28:20] [PASSED] 9 VFs
[02:28:20] [PASSED] 10 VFs
[02:28:20] [PASSED] 11 VFs
[02:28:20] [PASSED] 12 VFs
[02:28:20] [PASSED] 13 VFs
[02:28:20] [PASSED] 14 VFs
[02:28:20] [PASSED] 15 VFs
[02:28:20] [PASSED] 16 VFs
[02:28:20] [PASSED] 17 VFs
[02:28:20] [PASSED] 18 VFs
[02:28:20] [PASSED] 19 VFs
[02:28:20] [PASSED] 20 VFs
[02:28:20] [PASSED] 21 VFs
[02:28:20] [PASSED] 22 VFs
[02:28:20] [PASSED] 23 VFs
[02:28:20] [PASSED] 24 VFs
[02:28:20] [PASSED] 25 VFs
[02:28:20] [PASSED] 26 VFs
[02:28:20] [PASSED] 27 VFs
[02:28:20] [PASSED] 28 VFs
[02:28:20] [PASSED] 29 VFs
[02:28:20] [PASSED] 30 VFs
[02:28:20] [PASSED] 31 VFs
[02:28:20] [PASSED] 32 VFs
[02:28:20] [PASSED] 33 VFs
[02:28:20] [PASSED] 34 VFs
[02:28:20] [PASSED] 35 VFs
[02:28:20] [PASSED] 36 VFs
[02:28:20] [PASSED] 37 VFs
[02:28:20] [PASSED] 38 VFs
[02:28:20] [PASSED] 39 VFs
[02:28:20] [PASSED] 40 VFs
[02:28:20] [PASSED] 41 VFs
[02:28:20] [PASSED] 42 VFs
[02:28:20] [PASSED] 43 VFs
[02:28:20] [PASSED] 44 VFs
[02:28:20] [PASSED] 45 VFs
[02:28:20] [PASSED] 46 VFs
[02:28:20] [PASSED] 47 VFs
[02:28:20] [PASSED] 48 VFs
[02:28:20] [PASSED] 49 VFs
[02:28:20] [PASSED] 50 VFs
[02:28:20] [PASSED] 51 VFs
[02:28:20] [PASSED] 52 VFs
[02:28:20] [PASSED] 53 VFs
[02:28:20] [PASSED] 54 VFs
[02:28:20] [PASSED] 55 VFs
[02:28:20] [PASSED] 56 VFs
[02:28:20] [PASSED] 57 VFs
[02:28:20] [PASSED] 58 VFs
[02:28:20] [PASSED] 59 VFs
[02:28:20] [PASSED] 60 VFs
[02:28:20] [PASSED] 61 VFs
[02:28:20] [PASSED] 62 VFs
[02:28:20] [PASSED] 63 VFs
[02:28:20] ==================== [PASSED] fair_vram ====================
[02:28:20] ================== [PASSED] pf_gt_config ===================
[02:28:20] ===================== lmtt (1 subtest) =====================
[02:28:20] ======================== test_ops  =========================
[02:28:20] [PASSED] 2-level
[02:28:20] [PASSED] multi-level
[02:28:20] ==================== [PASSED] test_ops =====================
[02:28:20] ====================== [PASSED] lmtt =======================
[02:28:20] ================= sriov_packet (1 subtest) =================
[02:28:20] [PASSED] test_descriptor_init
[02:28:20] ================== [PASSED] sriov_packet ===================
[02:28:20] ================ pf_profiles (30 subtests) =================
[02:28:20] [PASSED] import_valid
[02:28:20] [PASSED] import_without_version
[02:28:20] [PASSED] import_version_not_first
[02:28:20] [PASSED] import_concatenated
[02:28:20] [PASSED] import_concatenated_is_atomic
[02:28:20] [PASSED] import_unsupported_major
[02:28:20] [PASSED] import_newer_minor
[02:28:20] [PASSED] import_other_device
[02:28:20] [PASSED] import_same_name_other_device
[02:28:20] [PASSED] import_duplicate_is_atomic
[02:28:20] [PASSED] import_already_imported
[02:28:20] [PASSED] import_duplicate_keys
[02:28:20] [PASSED] import_missing_keys
[02:28:20] [PASSED] import_zero_values
[02:28:20] [PASSED] import_invalid_num_vfs
[02:28:20] [PASSED] import_over_max_vfs
[02:28:20] [PASSED] import_invalid_pf_priority
[02:28:20] [PASSED] import_invalid_vf_priority
[02:28:20] [PASSED] import_invalid_name
[02:28:20] [PASSED] import_invalid_description
[02:28:20] [PASSED] import_invalid_devids
[02:28:20] [PASSED] import_too_many_profiles
[02:28:20] [PASSED] import_invalid_blob_size
[02:28:20] [PASSED] replace_profiles
[02:28:20] [PASSED] replace_invalid_keeps_profiles
[02:28:20] [PASSED] replace_other_device_keeps_profiles
[02:28:20] [PASSED] replace_empty_deletes_all
[02:28:20] [PASSED] replace_frees_space
[02:28:20] [PASSED] replace_busy
[02:28:20] [PASSED] replace_held
[02:28:20] =================== [PASSED] pf_profiles ===================
[02:28:20] ================= pf_service (11 subtests) =================
[02:28:20] [PASSED] pf_negotiate_any
[02:28:20] [PASSED] pf_negotiate_base_match
[02:28:20] [PASSED] pf_negotiate_base_newer
[02:28:20] [PASSED] pf_negotiate_base_next
[02:28:20] [SKIPPED] pf_negotiate_base_older (no older minor)
[02:28:20] [PASSED] pf_negotiate_base_prev
[02:28:20] [PASSED] pf_negotiate_latest_match
[02:28:20] [PASSED] pf_negotiate_latest_newer
[02:28:20] [PASSED] pf_negotiate_latest_next
[02:28:20] [SKIPPED] pf_negotiate_latest_older (no older minor)
[02:28:20] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[02:28:20] =================== [PASSED] pf_service ====================
[02:28:20] ================= xe_guc_g2g (2 subtests) ==================
[02:28:20] ============== xe_live_guc_g2g_kunit_default  ==============
[02:28:20] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[02:28:20] ============== xe_live_guc_g2g_kunit_allmem  ===============
[02:28:20] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[02:28:20] =================== [SKIPPED] xe_guc_g2g ===================
[02:28:20] =================== xe_mocs (2 subtests) ===================
[02:28:20] ================ xe_live_mocs_kernel_kunit  ================
[02:28:20] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[02:28:20] ================ xe_live_mocs_reset_kunit  =================
[02:28:20] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[02:28:20] ==================== [SKIPPED] xe_mocs =====================
[02:28:20] ================= xe_migrate (3 subtests) ==================
[02:28:20] ================= xe_migrate_sanity_kunit  =================
[02:28:20] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[02:28:20] ================== xe_validate_ccs_kunit  ==================
[02:28:20] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[02:28:20] ============= xe_migrate_access_memory_kunit  ==============
[02:28:20] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[02:28:20] =================== [SKIPPED] xe_migrate ===================
[02:28:20] ================== xe_dma_buf (1 subtest) ==================
[02:28:20] ==================== xe_dma_buf_kunit  =====================
[02:28:20] ================ [SKIPPED] xe_dma_buf_kunit ================
[02:28:20] =================== [SKIPPED] xe_dma_buf ===================
[02:28:20] ================= xe_bo_shrink (1 subtest) =================
[02:28:20] =================== xe_bo_shrink_kunit  ====================
[02:28:20] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[02:28:20] ================== [SKIPPED] xe_bo_shrink ==================
[02:28:20] ==================== xe_bo (2 subtests) ====================
[02:28:20] ================== xe_ccs_migrate_kunit  ===================
[02:28:20] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[02:28:20] ==================== xe_bo_evict_kunit  ====================
[02:28:20] =============== [SKIPPED] xe_bo_evict_kunit ================
[02:28:20] ===================== [SKIPPED] xe_bo ======================
[02:28:20] =================== xe_any (9 subtests) ====================
[02:28:20] [PASSED] test_to_xe
[02:28:20] [PASSED] test_to_dev
[02:28:20] [PASSED] test_to_pdev
[02:28:20] [PASSED] test_to_drm
[02:28:20] [PASSED] test_if_pdev
[02:28:20] [PASSED] test_if_xe
[02:28:20] [PASSED] test_if_tile
[02:28:20] [PASSED] test_if_gt
[02:28:20] [PASSED] test_to_id
[02:28:20] ===================== [PASSED] xe_any ======================
[02:28:20] ==================== args (13 subtests) ====================
[02:28:20] [PASSED] count_args_test
[02:28:20] [PASSED] call_args_example
[02:28:20] [PASSED] call_args_test
[02:28:20] [PASSED] drop_first_arg_example
[02:28:20] [PASSED] drop_first_arg_test
[02:28:20] [PASSED] first_arg_example
[02:28:20] [PASSED] first_arg_test
[02:28:20] [PASSED] last_arg_example
[02:28:20] [PASSED] last_arg_test
[02:28:20] [PASSED] pick_arg_example
[02:28:20] [PASSED] if_args_example
[02:28:20] [PASSED] if_args_test
[02:28:20] [PASSED] sep_comma_example
[02:28:20] ====================== [PASSED] args =======================
[02:28:20] =================== xe_pci (3 subtests) ====================
[02:28:20] ==================== check_graphics_ip  ====================
[02:28:20] [PASSED] 12.00 Xe_LP
[02:28:20] [PASSED] 12.10 Xe_LP+
[02:28:20] [PASSED] 12.55 Xe_HPG
[02:28:20] [PASSED] 12.60 Xe_HPC
[02:28:20] [PASSED] 12.70 Xe_LPG
[02:28:20] [PASSED] 12.71 Xe_LPG
[02:28:20] [PASSED] 12.74 Xe_LPG+
[02:28:20] [PASSED] 20.01 Xe2_HPG
[02:28:20] [PASSED] 20.02 Xe2_HPG
[02:28:20] [PASSED] 20.04 Xe2_LPG
[02:28:20] [PASSED] 30.00 Xe3_LPG
[02:28:20] [PASSED] 30.01 Xe3_LPG
[02:28:20] [PASSED] 30.03 Xe3_LPG
[02:28:20] [PASSED] 30.04 Xe3_LPG
[02:28:20] [PASSED] 30.05 Xe3_LPG
[02:28:20] [PASSED] 35.10 Xe3p_LPG
[02:28:20] [PASSED] 35.11 Xe3p_XPC
[02:28:20] ================ [PASSED] check_graphics_ip ================
[02:28:20] ===================== check_media_ip  ======================
[02:28:20] [PASSED] 12.00 Xe_M
[02:28:20] [PASSED] 12.55 Xe_HPM
[02:28:20] [PASSED] 13.00 Xe_LPM+
[02:28:20] [PASSED] 13.01 Xe2_HPM
[02:28:20] [PASSED] 20.00 Xe2_LPM
[02:28:20] [PASSED] 30.00 Xe3_LPM
[02:28:20] [PASSED] 30.02 Xe3_LPM
[02:28:20] [PASSED] 35.00 Xe3p_LPM
[02:28:20] [PASSED] 35.03 Xe3p_HPM
[02:28:20] ================= [PASSED] check_media_ip ==================
[02:28:20] =================== check_platform_desc  ===================
[02:28:20] [PASSED] 0x9A60 (TIGERLAKE)
[02:28:20] [PASSED] 0x9A68 (TIGERLAKE)
[02:28:20] [PASSED] 0x9A70 (TIGERLAKE)
[02:28:20] [PASSED] 0x9A40 (TIGERLAKE)
[02:28:20] [PASSED] 0x9A49 (TIGERLAKE)
[02:28:20] [PASSED] 0x9A59 (TIGERLAKE)
[02:28:20] [PASSED] 0x9A78 (TIGERLAKE)
[02:28:20] [PASSED] 0x9AC0 (TIGERLAKE)
[02:28:20] [PASSED] 0x9AC9 (TIGERLAKE)
[02:28:20] [PASSED] 0x9AD9 (TIGERLAKE)
[02:28:20] [PASSED] 0x9AF8 (TIGERLAKE)
[02:28:20] [PASSED] 0x4C80 (ROCKETLAKE)
[02:28:20] [PASSED] 0x4C8A (ROCKETLAKE)
[02:28:20] [PASSED] 0x4C8B (ROCKETLAKE)
[02:28:20] [PASSED] 0x4C8C (ROCKETLAKE)
[02:28:20] [PASSED] 0x4C90 (ROCKETLAKE)
[02:28:20] [PASSED] 0x4C9A (ROCKETLAKE)
[02:28:20] [PASSED] 0x4680 (ALDERLAKE_S)
[02:28:20] [PASSED] 0x4682 (ALDERLAKE_S)
[02:28:20] [PASSED] 0x4688 (ALDERLAKE_S)
[02:28:20] [PASSED] 0x468A (ALDERLAKE_S)
[02:28:20] [PASSED] 0x468B (ALDERLAKE_S)
[02:28:20] [PASSED] 0x4690 (ALDERLAKE_S)
[02:28:20] [PASSED] 0x4692 (ALDERLAKE_S)
[02:28:20] [PASSED] 0x4693 (ALDERLAKE_S)
[02:28:20] [PASSED] 0x46A0 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46A1 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46A2 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46A3 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46A6 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46A8 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46AA (ALDERLAKE_P)
[02:28:20] [PASSED] 0x462A (ALDERLAKE_P)
[02:28:20] [PASSED] 0x4626 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x4628 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46B0 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46B1 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46B2 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46B3 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46C0 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46C1 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46C2 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46C3 (ALDERLAKE_P)
[02:28:20] [PASSED] 0x46D0 (ALDERLAKE_N)
[02:28:20] [PASSED] 0x46D1 (ALDERLAKE_N)
[02:28:20] [PASSED] 0x46D2 (ALDERLAKE_N)
[02:28:20] [PASSED] 0x46D3 (ALDERLAKE_N)
[02:28:20] [PASSED] 0x46D4 (ALDERLAKE_N)
[02:28:20] [PASSED] 0xA721 (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7A1 (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7A9 (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7AC (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7AD (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA720 (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7A0 (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7A8 (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7AA (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA7AB (ALDERLAKE_P)
[02:28:20] [PASSED] 0xA780 (ALDERLAKE_S)
[02:28:20] [PASSED] 0xA781 (ALDERLAKE_S)
[02:28:20] [PASSED] 0xA782 (ALDERLAKE_S)
[02:28:20] [PASSED] 0xA783 (ALDERLAKE_S)
[02:28:20] [PASSED] 0xA788 (ALDERLAKE_S)
[02:28:20] [PASSED] 0xA789 (ALDERLAKE_S)
[02:28:20] [PASSED] 0xA78A (ALDERLAKE_S)
[02:28:20] [PASSED] 0xA78B (ALDERLAKE_S)
[02:28:20] [PASSED] 0x4905 (DG1)
[02:28:20] [PASSED] 0x4906 (DG1)
[02:28:20] [PASSED] 0x4907 (DG1)
[02:28:20] [PASSED] 0x4908 (DG1)
[02:28:20] [PASSED] 0x4909 (DG1)
[02:28:20] [PASSED] 0x56C0 (DG2)
[02:28:20] [PASSED] 0x56C2 (DG2)
[02:28:20] [PASSED] 0x56C1 (DG2)
[02:28:20] [PASSED] 0x7D51 (METEORLAKE)
[02:28:20] [PASSED] 0x7DD1 (METEORLAKE)
[02:28:20] [PASSED] 0x7D41 (METEORLAKE)
[02:28:20] [PASSED] 0x7D67 (METEORLAKE)
[02:28:20] [PASSED] 0xB640 (METEORLAKE)
[02:28:20] [PASSED] 0x56A0 (DG2)
[02:28:20] [PASSED] 0x56A1 (DG2)
[02:28:20] [PASSED] 0x56A2 (DG2)
[02:28:20] [PASSED] 0x56BE (DG2)
[02:28:20] [PASSED] 0x56BF (DG2)
[02:28:20] [PASSED] 0x5690 (DG2)
[02:28:20] [PASSED] 0x5691 (DG2)
[02:28:20] [PASSED] 0x5692 (DG2)
[02:28:20] [PASSED] 0x56A5 (DG2)
[02:28:20] [PASSED] 0x56A6 (DG2)
[02:28:20] [PASSED] 0x56B0 (DG2)
[02:28:20] [PASSED] 0x56B1 (DG2)
[02:28:20] [PASSED] 0x56BA (DG2)
[02:28:20] [PASSED] 0x56BB (DG2)
[02:28:20] [PASSED] 0x56BC (DG2)
[02:28:20] [PASSED] 0x56BD (DG2)
[02:28:20] [PASSED] 0x5693 (DG2)
[02:28:20] [PASSED] 0x5694 (DG2)
[02:28:20] [PASSED] 0x5695 (DG2)
[02:28:20] [PASSED] 0x56A3 (DG2)
[02:28:20] [PASSED] 0x56A4 (DG2)
[02:28:20] [PASSED] 0x56B2 (DG2)
[02:28:20] [PASSED] 0x56B3 (DG2)
[02:28:20] [PASSED] 0x5696 (DG2)
[02:28:20] [PASSED] 0x5697 (DG2)
[02:28:20] [PASSED] 0xB69 (PVC)
[02:28:20] [PASSED] 0xB6E (PVC)
[02:28:20] [PASSED] 0xBD4 (PVC)
[02:28:20] [PASSED] 0xBD5 (PVC)
[02:28:20] [PASSED] 0xBD6 (PVC)
[02:28:20] [PASSED] 0xBD7 (PVC)
[02:28:20] [PASSED] 0xBD8 (PVC)
[02:28:20] [PASSED] 0xBD9 (PVC)
[02:28:20] [PASSED] 0xBDA (PVC)
[02:28:20] [PASSED] 0xBDB (PVC)
[02:28:20] [PASSED] 0xBE0 (PVC)
[02:28:20] [PASSED] 0xBE1 (PVC)
[02:28:20] [PASSED] 0xBE5 (PVC)
[02:28:20] [PASSED] 0x7D40 (METEORLAKE)
[02:28:20] [PASSED] 0x7D45 (METEORLAKE)
[02:28:20] [PASSED] 0x7D55 (METEORLAKE)
[02:28:20] [PASSED] 0x7D60 (METEORLAKE)
[02:28:20] [PASSED] 0x7DD5 (METEORLAKE)
[02:28:20] [PASSED] 0x6420 (LUNARLAKE)
[02:28:20] [PASSED] 0x64A0 (LUNARLAKE)
[02:28:20] [PASSED] 0x64B0 (LUNARLAKE)
[02:28:20] [PASSED] 0xE202 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE209 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE20B (BATTLEMAGE)
[02:28:20] [PASSED] 0xE20C (BATTLEMAGE)
[02:28:20] [PASSED] 0xE20D (BATTLEMAGE)
[02:28:20] [PASSED] 0xE210 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE211 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE212 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE216 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE220 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE221 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE222 (BATTLEMAGE)
[02:28:20] [PASSED] 0xE223 (BATTLEMAGE)
[02:28:20] [PASSED] 0xB080 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB081 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB082 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB083 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB084 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB085 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB086 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB087 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB08F (PANTHERLAKE)
[02:28:20] [PASSED] 0xB090 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB0A0 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB0A1 (PANTHERLAKE)
[02:28:20] [PASSED] 0xB0B0 (PANTHERLAKE)
[02:28:20] [PASSED] 0xFD80 (PANTHERLAKE)
[02:28:20] [PASSED] 0xFD81 (PANTHERLAKE)
[02:28:20] [PASSED] 0xD740 (NOVALAKE_S)
[02:28:20] [PASSED] 0xD741 (NOVALAKE_S)
[02:28:20] [PASSED] 0xD742 (NOVALAKE_S)
[02:28:20] [PASSED] 0xD743 (NOVALAKE_S)
[02:28:20] [PASSED] 0xD745 (NOVALAKE_S)
[02:28:20] [PASSED] 0xD74A (NOVALAKE_S)
[02:28:20] [PASSED] 0xD74B (NOVALAKE_S)
[02:28:20] [PASSED] 0x674C (CRESCENTISLAND)
[02:28:20] [PASSED] 0x674D (CRESCENTISLAND)
[02:28:20] [PASSED] 0x674E (CRESCENTISLAND)
[02:28:20] [PASSED] 0x674F (CRESCENTISLAND)
[02:28:20] [PASSED] 0x6750 (CRESCENTISLAND)
[02:28:20] [PASSED] 0x6751 (CRESCENTISLAND)
[02:28:20] [PASSED] 0x6752 (CRESCENTISLAND)
[02:28:20] [PASSED] 0x6753 (CRESCENTISLAND)
[02:28:20] [PASSED] 0x6754 (CRESCENTISLAND)
[02:28:20] [PASSED] 0x6755 (CRESCENTISLAND)
[02:28:20] [PASSED] 0x6756 (CRESCENTISLAND)
[02:28:20] [PASSED] 0xD74F (NOVALAKE_P)
[02:28:20] [PASSED] 0xD750 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD751 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD752 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD753 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD754 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD755 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD756 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD757 (NOVALAKE_P)
[02:28:20] [PASSED] 0xD75F (NOVALAKE_P)
[02:28:20] =============== [PASSED] check_platform_desc ===============
[02:28:20] ===================== [PASSED] xe_pci ======================
[02:28:20] ============= xe_rtp_tables_test (5 subtests) ==============
[02:28:20] ================== xe_rtp_table_gt_test  ===================
[02:28:20] [PASSED] gt_was/14011060649
[02:28:20] [PASSED] gt_was/14011059788
[02:28:20] [PASSED] gt_was/14015795083
[02:28:20] [PASSED] gt_was/16021867713
[02:28:20] [PASSED] gt_was/14019449301
[02:28:20] [PASSED] gt_was/16028005424
[02:28:20] [PASSED] gt_was/14026578760
[02:28:20] [PASSED] gt_was/1409420604
[02:28:20] [PASSED] gt_was/1408615072
[02:28:20] [PASSED] gt_was/22010523718
[02:28:20] [PASSED] gt_was/14011006942
[02:28:20] [PASSED] gt_was/14014830051
[02:28:20] [PASSED] gt_was/18018781329
[02:28:20] [PASSED] gt_was/1509235366
[02:28:20] [PASSED] gt_was/18018781329
[02:28:20] [PASSED] gt_was/16016694945
[02:28:20] [PASSED] gt_was/14018575942
[02:28:20] [PASSED] gt_was/22016670082
[02:28:20] [PASSED] gt_was/22016670082
[02:28:20] [PASSED] gt_was/14017421178
[02:28:20] [PASSED] gt_was/16025250150
[02:28:20] [PASSED] gt_was/14021871409
[02:28:20] [PASSED] gt_was/16021865536
[02:28:20] [PASSED] gt_was/14021486841
[02:28:20] [PASSED] gt_was/14025160223
[02:28:20] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[02:28:20] [PASSED] gt_was/14025635424
[02:28:20] [PASSED] gt_was/16028005424
[02:28:20] [PASSED] gt_was/15019958655
[02:28:20] ============== [PASSED] xe_rtp_table_gt_test ===============
[02:28:20] ================== xe_rtp_table_gt_test  ===================
[02:28:20] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[02:28:20] [PASSED] gt_tunings/Tuning: 32B Access Enable
[02:28:20] [PASSED] gt_tunings/Tuning: L3 cache
[02:28:20] [PASSED] gt_tunings/Tuning: L3 cache - media
[02:28:20] [PASSED] gt_tunings/Tuning: Compression Overfetch
[02:28:20] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[02:28:20] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[02:28:20] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[02:28:20] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[02:28:20] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[02:28:20] [PASSED] gt_tunings/Tuning: Stateless compression control
[02:28:20] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[02:28:20] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[02:28:20] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[02:28:20] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[02:28:20] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[02:28:20] ============== [PASSED] xe_rtp_table_gt_test ===============
[02:28:20] ================== xe_rtp_table_oob_test  ==================
[02:28:20] [PASSED] oob_was/1607983814
[02:28:20] [PASSED] oob_was/16010904313
[02:28:20] [PASSED] oob_was/18022495364
[02:28:20] [PASSED] oob_was/22012773006
[02:28:20] [PASSED] oob_was/14014475959
[02:28:20] [PASSED] oob_was/22011391025
[02:28:20] [PASSED] oob_was/22012727170
[02:28:20] [PASSED] oob_was/22012727685
[02:28:20] [PASSED] oob_was/22016596838
[02:28:20] [PASSED] oob_was/18020744125
[02:28:20] [PASSED] oob_was/1409600907
[02:28:20] [PASSED] oob_was/22014953428
[02:28:20] [PASSED] oob_was/16017236439
[02:28:20] [PASSED] oob_was/14019821291
[02:28:20] [PASSED] oob_was/14015076503
[02:28:20] [PASSED] oob_was/22016122933
[02:28:20] [PASSED] oob_was/14018913170
[02:28:20] [PASSED] oob_was/14018094691
[02:28:20] [PASSED] oob_was/18024947630
[02:28:20] [PASSED] oob_was/16022287689
[02:28:20] [PASSED] oob_was/13011645652
[02:28:20] [PASSED] oob_was/14022293748
[02:28:20] [PASSED] oob_was/22019794406
[02:28:20] [PASSED] oob_was/22019338487
[02:28:20] [PASSED] oob_was/16023588340
[02:28:20] [PASSED] oob_was/14019789679
[02:28:20] [PASSED] oob_was/14022866841
[02:28:20] [PASSED] oob_was/16021333562
[02:28:20] [PASSED] oob_was/14016712196
[02:28:20] [PASSED] oob_was/14015568240
[02:28:20] [PASSED] oob_was/18013179988
[02:28:20] [PASSED] oob_was/1508761755
[02:28:20] [PASSED] oob_was/16023105232
[02:28:20] [PASSED] oob_was/16026508708
[02:28:20] [PASSED] oob_was/14020001231
[02:28:20] [PASSED] oob_was/16023683509
[02:28:20] [PASSED] oob_was/14025515070
[02:28:20] [PASSED] oob_was/15015404425_disable
[02:28:20] [PASSED] oob_was/16026007364
[02:28:20] [PASSED] oob_was/14020316580
[02:28:20] [PASSED] oob_was/14025883347
[02:28:20] [PASSED] oob_was/16029380221
[02:28:20] [PASSED] oob_was/22022079272
[02:28:20] [PASSED] oob_was/16029897822
[02:28:20] [PASSED] oob_was/14026539277
[02:28:20] [PASSED] oob_was/14028564128
[02:28:20] [PASSED] oob_was/14027054324
[02:28:20] [PASSED] oob_was/14025941587
[02:28:20] [PASSED] oob_was/16030224309
[02:28:20] [PASSED] oob_was/14028709524
[02:28:20] [PASSED] oob_was/14028250015
[02:28:20] [PASSED] oob_was/16031259911
[02:28:20] [PASSED] oob_was/14028597154
[02:28:20] ============== [PASSED] xe_rtp_table_oob_test ==============
[02:28:20] ================ xe_rtp_table_dev_oob_test  ================
[02:28:20] [PASSED] device_oob_was/22010954014
[02:28:20] [PASSED] device_oob_was/15015404425
[02:28:20] [PASSED] device_oob_was/22019338487_display
[02:28:20] [PASSED] device_oob_was/14022085890
[02:28:20] [PASSED] device_oob_was/14026633728
[02:28:20] [PASSED] device_oob_was/14026746987
[02:28:20] [PASSED] device_oob_was/14026779378
[02:28:20] [PASSED] device_oob_was/14028586678
[02:28:20] [PASSED] device_oob_was/14028434957
[02:28:20] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[02:28:20] ========== xe_rtp_table_missing_upper_bound_test  ==========
[02:28:20] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[02:28:20] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[02:28:20] [PASSED] register_whitelist/1806527549
[02:28:20] [PASSED] register_whitelist/allow_read_ctx_timestamp
[02:28:20] [PASSED] register_whitelist/allow_read_queue_timestamp
[02:28:20] [PASSED] register_whitelist/16014440446
[02:28:20] [PASSED] register_whitelist/16017236439
[02:28:20] [PASSED] register_whitelist/16020183090
[02:28:20] [PASSED] register_whitelist/14024997852
[02:28:20] [PASSED] register_whitelist/14024997852
[02:28:20] [PASSED] register_whitelist/16032579288
[02:28:20] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[02:28:20] =============== [PASSED] xe_rtp_tables_test ================
[02:28:20] =================== xe_rtp (3 subtests) ====================
[02:28:20] =================== xe_rtp_rules_tests  ====================
[02:28:20] [PASSED] no
[02:28:20] [PASSED] yes
[02:28:20] [PASSED] no-and-no
[02:28:20] [PASSED] no-and-yes
[02:28:20] [PASSED] yes-and-no
[02:28:20] [PASSED] yes-and-yes
[02:28:20] [PASSED] no-or-no
[02:28:20] [PASSED] no-or-yes
[02:28:20] [PASSED] yes-or-no
[02:28:20] [PASSED] yes-or-yes
[02:28:20] [PASSED] no-yes-or-yes-no
[02:28:20] [PASSED] no-yes-or-yes-yes
[02:28:20] [PASSED] yes-yes-or-no-yes
[02:28:20] [PASSED] yes-yes-or-yes-yes
[02:28:20] [PASSED] no-no-or-yes-or-no
[02:28:20] [PASSED] or
[02:28:20] [PASSED] or-yes
[02:28:20] [PASSED] or-no
[02:28:20] [PASSED] yes-or
[02:28:20] [PASSED] no-or
[02:28:20] [PASSED] no-or-or-yes
[02:28:20] [PASSED] yes-or-or-no
[02:28:20] [PASSED] no-or-or-no
[02:28:20] [PASSED] missing-context-engine-class
[02:28:20] [PASSED] missing-context-engine-class-or-yes
[02:28:20] [PASSED] missing-context-engine-class-or-or-yes
[02:28:20] =============== [PASSED] xe_rtp_rules_tests ================
[02:28:20] =============== xe_rtp_process_to_sr_tests  ================
[02:28:20] [PASSED] coalesce-same-reg
[02:28:20] [PASSED] coalesce-same-reg-literal-and-func
[02:28:20] [PASSED] no-match-no-add
[02:28:20] [PASSED] two-regs-two-entries
[02:28:20] [PASSED] clr-one-set-other
[02:28:20] [PASSED] set-field
[02:28:20] [PASSED] conflict-duplicate
[02:28:20] [PASSED] conflict-not-disjoint
[02:28:20] [PASSED] conflict-not-disjoint-literal-and-func
[02:28:20] [PASSED] conflict-reg-type
[02:28:20] [PASSED] bad-mcr-reg-forced-to-regular
[02:28:20] [PASSED] bad-regular-reg-forced-to-mcr
[02:28:20] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[02:28:20] ================== xe_rtp_process_tests  ===================
[02:28:20] [PASSED] active1
[02:28:20] [PASSED] active2
[02:28:20] [PASSED] active-inactive
[02:28:20] [PASSED] inactive-active
[02:28:20] [PASSED] inactive-active-inactive
[02:28:20] [PASSED] inactive-inactive-inactive
[02:28:20] ============== [PASSED] xe_rtp_process_tests ===============
[02:28:20] ===================== [PASSED] xe_rtp ======================
[02:28:20] ==================== xe_wa (1 subtest) =====================
[02:28:20] ======================== xe_wa_gt  =========================
[02:28:20] [PASSED] TIGERLAKE B0
[02:28:20] [PASSED] DG1 A0
[02:28:20] [PASSED] DG1 B0
[02:28:20] [PASSED] ALDERLAKE_S A0
[02:28:20] [PASSED] ALDERLAKE_S B0
[02:28:20] [PASSED] ALDERLAKE_S C0
[02:28:20] [PASSED] ALDERLAKE_S D0
[02:28:20] [PASSED] ALDERLAKE_P A0
[02:28:20] [PASSED] ALDERLAKE_P B0
[02:28:20] [PASSED] ALDERLAKE_P C0
[02:28:20] [PASSED] ALDERLAKE_S RPLS D0
[02:28:20] [PASSED] ALDERLAKE_P RPLU E0
[02:28:20] [PASSED] DG2 G10 C0
[02:28:20] [PASSED] DG2 G11 B1
[02:28:20] [PASSED] DG2 G12 A1
[02:28:20] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[02:28:20] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[02:28:20] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[02:28:20] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[02:28:20] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[02:28:20] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[02:28:20] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[02:28:20] ==================== [PASSED] xe_wa_gt =====================
[02:28:20] ====================== [PASSED] xe_wa ======================
[02:28:20] ============================================================
[02:28:20] Testing complete. Ran 929 tests: passed: 900, skipped: 29
[02:28:21] Elapsed time: 41.236s total, 2.588s configuring, 37.831s building, 0.762s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[02:28:21] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[02:28:23] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[02:28:49] Starting KUnit Kernel (1/1)...
[02:28:49] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[02:28:49] ============ drm_test_pick_cmdline (2 subtests) ============
[02:28:49] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[02:28:49] =============== drm_test_pick_cmdline_named  ===============
[02:28:49] [PASSED] NTSC
[02:28:49] [PASSED] NTSC-J
[02:28:49] [PASSED] PAL
[02:28:49] [PASSED] PAL-M
[02:28:49] =========== [PASSED] drm_test_pick_cmdline_named ===========
[02:28:49] ============== [PASSED] drm_test_pick_cmdline ==============
[02:28:49] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[02:28:49] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[02:28:49] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[02:28:49] =========== drm_validate_clone_mode (2 subtests) ===========
[02:28:49] ============== drm_test_check_in_clone_mode  ===============
[02:28:49] [PASSED] in_clone_mode
[02:28:49] [PASSED] not_in_clone_mode
[02:28:49] ========== [PASSED] drm_test_check_in_clone_mode ===========
[02:28:49] =============== drm_test_check_valid_clones  ===============
[02:28:49] [PASSED] not_in_clone_mode
[02:28:49] [PASSED] valid_clone
[02:28:49] [PASSED] invalid_clone
[02:28:49] =========== [PASSED] drm_test_check_valid_clones ===========
[02:28:49] ============= [PASSED] drm_validate_clone_mode =============
[02:28:49] ============= drm_validate_modeset (1 subtest) =============
[02:28:49] [PASSED] drm_test_check_connector_changed_modeset
[02:28:49] ============== [PASSED] drm_validate_modeset ===============
[02:28:49] ====== drm_test_bridge_get_current_state (1 subtest) =======
[02:28:49] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[02:28:49] ======== [PASSED] drm_test_bridge_get_current_state ========
[02:28:49] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[02:28:49] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[02:28:49] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[02:28:49] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[02:28:49] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[02:28:49] ============== drm_bridge_alloc (2 subtests) ===============
[02:28:49] [PASSED] drm_test_drm_bridge_alloc_basic
[02:28:49] [PASSED] drm_test_drm_bridge_alloc_get_put
[02:28:49] ================ [PASSED] drm_bridge_alloc =================
[02:28:49] ============= drm_bridge_bus_fmt (5 subtests) ==============
[02:28:49] [PASSED] drm_test_bridge_rgb_yuv_rgb
[02:28:49] [PASSED] drm_test_bridge_must_convert_to_yuv444
[02:28:49] [PASSED] drm_test_bridge_hdmi_auto_rgb
[02:28:49] [PASSED] drm_test_bridge_auto_first
[02:28:49] [PASSED] drm_test_bridge_rgb_yuv_no_path
[02:28:49] =============== [PASSED] drm_bridge_bus_fmt ================
[02:28:49] ============== drm_bridge_chain (2 subtests) ===============
[02:28:49] [PASSED] drm_test_bridge_chain_callback_order
[02:28:49] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[02:28:49] ================ [PASSED] drm_bridge_chain =================
[02:28:49] ============= drm_cmdline_parser (40 subtests) =============
[02:28:49] [PASSED] drm_test_cmdline_force_d_only
[02:28:49] [PASSED] drm_test_cmdline_force_D_only_dvi
[02:28:49] [PASSED] drm_test_cmdline_force_D_only_hdmi
[02:28:49] [PASSED] drm_test_cmdline_force_D_only_not_digital
[02:28:49] [PASSED] drm_test_cmdline_force_e_only
[02:28:49] [PASSED] drm_test_cmdline_res
[02:28:49] [PASSED] drm_test_cmdline_res_vesa
[02:28:49] [PASSED] drm_test_cmdline_res_vesa_rblank
[02:28:49] [PASSED] drm_test_cmdline_res_rblank
[02:28:49] [PASSED] drm_test_cmdline_res_bpp
[02:28:49] [PASSED] drm_test_cmdline_res_refresh
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[02:28:49] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[02:28:49] [PASSED] drm_test_cmdline_res_margins_force_on
[02:28:49] [PASSED] drm_test_cmdline_res_vesa_margins
[02:28:49] [PASSED] drm_test_cmdline_name
[02:28:49] [PASSED] drm_test_cmdline_name_bpp
[02:28:49] [PASSED] drm_test_cmdline_name_option
[02:28:49] [PASSED] drm_test_cmdline_name_bpp_option
[02:28:49] [PASSED] drm_test_cmdline_rotate_0
[02:28:49] [PASSED] drm_test_cmdline_rotate_90
[02:28:49] [PASSED] drm_test_cmdline_rotate_180
[02:28:49] [PASSED] drm_test_cmdline_rotate_270
[02:28:49] [PASSED] drm_test_cmdline_hmirror
[02:28:49] [PASSED] drm_test_cmdline_vmirror
[02:28:49] [PASSED] drm_test_cmdline_margin_options
[02:28:49] [PASSED] drm_test_cmdline_multiple_options
[02:28:49] [PASSED] drm_test_cmdline_bpp_extra_and_option
[02:28:49] [PASSED] drm_test_cmdline_extra_and_option
[02:28:49] [PASSED] drm_test_cmdline_freestanding_options
[02:28:49] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[02:28:49] [PASSED] drm_test_cmdline_panel_orientation
[02:28:49] ================ drm_test_cmdline_invalid  =================
[02:28:49] [PASSED] margin_only
[02:28:49] [PASSED] interlace_only
[02:28:49] [PASSED] res_missing_x
[02:28:49] [PASSED] res_missing_y
[02:28:49] [PASSED] res_bad_y
[02:28:49] [PASSED] res_missing_y_bpp
[02:28:49] [PASSED] res_bad_bpp
[02:28:49] [PASSED] res_bad_refresh
[02:28:49] [PASSED] res_bpp_refresh_force_on_off
[02:28:49] [PASSED] res_invalid_mode
[02:28:49] [PASSED] res_bpp_wrong_place_mode
[02:28:49] [PASSED] name_bpp_refresh
[02:28:49] [PASSED] name_refresh
[02:28:49] [PASSED] name_refresh_wrong_mode
[02:28:49] [PASSED] name_refresh_invalid_mode
[02:28:49] [PASSED] rotate_multiple
[02:28:49] [PASSED] rotate_invalid_val
[02:28:49] [PASSED] rotate_truncated
[02:28:49] [PASSED] invalid_option
[02:28:49] [PASSED] invalid_tv_option
[02:28:49] [PASSED] truncated_tv_option
[02:28:49] ============ [PASSED] drm_test_cmdline_invalid =============
[02:28:49] =============== drm_test_cmdline_tv_options  ===============
[02:28:49] [PASSED] NTSC
[02:28:49] [PASSED] NTSC_443
[02:28:49] [PASSED] NTSC_J
[02:28:49] [PASSED] PAL
[02:28:49] [PASSED] PAL_M
[02:28:49] [PASSED] PAL_N
[02:28:49] [PASSED] SECAM
[02:28:49] [PASSED] MONO_525
[02:28:49] [PASSED] MONO_625
[02:28:49] =========== [PASSED] drm_test_cmdline_tv_options ===========
[02:28:49] =============== [PASSED] drm_cmdline_parser ================
[02:28:49] ========== drmm_connector_hdmi_init (31 subtests) ==========
[02:28:49] [PASSED] drm_test_connector_hdmi_init_valid
[02:28:49] [PASSED] drm_test_connector_hdmi_init_bpc_8
[02:28:49] [PASSED] drm_test_connector_hdmi_init_bpc_10
[02:28:49] [PASSED] drm_test_connector_hdmi_init_bpc_12
[02:28:49] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[02:28:49] [PASSED] drm_test_connector_hdmi_init_bpc_null
[02:28:49] [PASSED] drm_test_connector_hdmi_init_formats_empty
[02:28:49] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[02:28:49] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[02:28:49] [PASSED] supported_formats=0x9 yuv420_allowed=1
[02:28:49] [PASSED] supported_formats=0x9 yuv420_allowed=0
[02:28:49] [PASSED] supported_formats=0x5 yuv420_allowed=1
[02:28:49] [PASSED] supported_formats=0x5 yuv420_allowed=0
[02:28:49] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[02:28:49] [PASSED] drm_test_connector_hdmi_init_null_ddc
[02:28:49] [PASSED] drm_test_connector_hdmi_init_null_hdmi_funcs
[02:28:49] [PASSED] drm_test_connector_hdmi_init_null_product
[02:28:49] [PASSED] drm_test_connector_hdmi_init_null_vendor
[02:28:49] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[02:28:49] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[02:28:49] [PASSED] drm_test_connector_hdmi_init_product_valid
[02:28:49] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[02:28:49] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[02:28:49] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[02:28:49] ========= drm_test_connector_hdmi_init_type_valid  =========
[02:28:49] [PASSED] HDMI-A
[02:28:49] [PASSED] HDMI-B
[02:28:49] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[02:28:49] ======== drm_test_connector_hdmi_init_type_invalid  ========
[02:28:49] [PASSED] Unknown
[02:28:49] [PASSED] VGA
[02:28:49] [PASSED] DVI-I
[02:28:49] [PASSED] DVI-D
[02:28:49] [PASSED] DVI-A
[02:28:49] [PASSED] Composite
[02:28:49] [PASSED] SVIDEO
[02:28:49] [PASSED] LVDS
[02:28:49] [PASSED] Component
[02:28:49] [PASSED] DIN
[02:28:49] [PASSED] DP
[02:28:49] [PASSED] TV
[02:28:49] [PASSED] eDP
[02:28:49] [PASSED] Virtual
[02:28:49] [PASSED] DSI
[02:28:49] [PASSED] DPI
[02:28:49] [PASSED] Writeback
[02:28:49] [PASSED] SPI
[02:28:49] [PASSED] USB
[02:28:49] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[02:28:49] === drm_test_connector_hdmi_init_max_tmds_rate_inferred  ===
[02:28:49] [PASSED] unknown
[02:28:49] [PASSED] 1.0
[02:28:49] [PASSED] 1.1
[02:28:49] [PASSED] 1.2
[02:28:49] [PASSED] 1.3
[02:28:49] [PASSED] 1.4
[02:28:49] [PASSED] 2.0
[02:28:49] [PASSED] 2.1
[02:28:49] [PASSED] 2.2
[02:28:49] === [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_inferred ===
[02:28:49] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override
[02:28:49] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override_hdmi20
[02:28:49] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_at_limit
[02:28:49] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_off_limit
[02:28:49] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_no_version
[02:28:49] [PASSED] drm_test_connector_hdmi_init_scrambler_valid
[02:28:49] [PASSED] drm_test_connector_hdmi_init_scrambler_unsupported
[02:28:49] [PASSED] drm_test_connector_hdmi_init_scrambler_cb_ignored
[02:28:49] ==== drm_test_connector_hdmi_init_scrambler_missing_cb  ====
[02:28:49] [PASSED] scrambler_enable
[02:28:49] [PASSED] scrambler_disable
[02:28:49] [PASSED] scrambler_*
[02:28:49] === [PASSED] drm_test_connector_hdmi_init_scrambler_missing_cb ===
[02:28:49] ============ [PASSED] drmm_connector_hdmi_init =============
[02:28:49] ============= drmm_connector_init (3 subtests) =============
[02:28:49] [PASSED] drm_test_drmm_connector_init
[02:28:49] [PASSED] drm_test_drmm_connector_init_null_ddc
[02:28:49] ========= drm_test_drmm_connector_init_type_valid  =========
[02:28:49] [PASSED] Unknown
[02:28:49] [PASSED] VGA
[02:28:49] [PASSED] DVI-I
[02:28:49] [PASSED] DVI-D
[02:28:49] [PASSED] DVI-A
[02:28:49] [PASSED] Composite
[02:28:49] [PASSED] SVIDEO
[02:28:49] [PASSED] LVDS
[02:28:49] [PASSED] Component
[02:28:49] [PASSED] DIN
[02:28:49] [PASSED] DP
[02:28:49] [PASSED] HDMI-A
[02:28:49] [PASSED] HDMI-B
[02:28:49] [PASSED] TV
[02:28:49] [PASSED] eDP
[02:28:49] [PASSED] Virtual
[02:28:49] [PASSED] DSI
[02:28:49] [PASSED] DPI
[02:28:49] [PASSED] Writeback
[02:28:49] [PASSED] SPI
[02:28:49] [PASSED] USB
[02:28:49] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[02:28:49] =============== [PASSED] drmm_connector_init ===============
[02:28:49] ========= drm_connector_dynamic_init (6 subtests) ==========
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_init
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_init_properties
[02:28:49] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[02:28:49] [PASSED] Unknown
[02:28:49] [PASSED] VGA
[02:28:49] [PASSED] DVI-I
[02:28:49] [PASSED] DVI-D
[02:28:49] [PASSED] DVI-A
[02:28:49] [PASSED] Composite
[02:28:49] [PASSED] SVIDEO
[02:28:49] [PASSED] LVDS
[02:28:49] [PASSED] Component
[02:28:49] [PASSED] DIN
[02:28:49] [PASSED] DP
[02:28:49] [PASSED] HDMI-A
[02:28:49] [PASSED] HDMI-B
[02:28:49] [PASSED] TV
[02:28:49] [PASSED] eDP
[02:28:49] [PASSED] Virtual
[02:28:49] [PASSED] DSI
[02:28:49] [PASSED] DPI
[02:28:49] [PASSED] Writeback
[02:28:49] [PASSED] SPI
[02:28:49] [PASSED] USB
[02:28:49] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[02:28:49] ======== drm_test_drm_connector_dynamic_init_name  =========
[02:28:49] [PASSED] Unknown
[02:28:49] [PASSED] VGA
[02:28:49] [PASSED] DVI-I
[02:28:49] [PASSED] DVI-D
[02:28:49] [PASSED] DVI-A
[02:28:49] [PASSED] Composite
[02:28:49] [PASSED] SVIDEO
[02:28:49] [PASSED] LVDS
[02:28:49] [PASSED] Component
[02:28:49] [PASSED] DIN
[02:28:49] [PASSED] DP
[02:28:49] [PASSED] HDMI-A
[02:28:49] [PASSED] HDMI-B
[02:28:49] [PASSED] TV
[02:28:49] [PASSED] eDP
[02:28:49] [PASSED] Virtual
[02:28:49] [PASSED] DSI
[02:28:49] [PASSED] DPI
[02:28:49] [PASSED] Writeback
[02:28:49] [PASSED] SPI
[02:28:49] [PASSED] USB
[02:28:49] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[02:28:49] =========== [PASSED] drm_connector_dynamic_init ============
[02:28:49] ==== drm_connector_dynamic_register_early (4 subtests) =====
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[02:28:49] ====== [PASSED] drm_connector_dynamic_register_early =======
[02:28:49] ======= drm_connector_dynamic_register (7 subtests) ========
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[02:28:49] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[02:28:49] ========= [PASSED] drm_connector_dynamic_register ==========
[02:28:49] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[02:28:49] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[02:28:49] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[02:28:49] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[02:28:49] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[02:28:49] ========== drm_test_get_tv_mode_from_name_valid  ===========
[02:28:49] [PASSED] NTSC
[02:28:49] [PASSED] NTSC-443
[02:28:49] [PASSED] NTSC-J
[02:28:49] [PASSED] PAL
[02:28:49] [PASSED] PAL-M
[02:28:49] [PASSED] PAL-N
[02:28:49] [PASSED] SECAM
[02:28:49] [PASSED] Mono
[02:28:49] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[02:28:49] [PASSED] drm_test_get_tv_mode_from_name_truncated
[02:28:49] ============ [PASSED] drm_get_tv_mode_from_name ============
[02:28:49] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[02:28:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[02:28:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[02:28:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[02:28:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[02:28:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[02:28:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[02:28:49] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[02:28:49] [PASSED] VIC 96
[02:28:49] [PASSED] VIC 97
[02:28:49] [PASSED] VIC 101
[02:28:49] [PASSED] VIC 102
[02:28:49] [PASSED] VIC 106
[02:28:49] [PASSED] VIC 107
[02:28:49] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[02:28:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[02:28:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[02:28:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[02:28:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[02:28:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[02:28:49] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[02:28:49] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[02:28:49] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[02:28:49] [PASSED] Automatic
[02:28:49] [PASSED] Full
[02:28:49] [PASSED] Limited 16:235
[02:28:49] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[02:28:49] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[02:28:49] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[02:28:49] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[02:28:49] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[02:28:49] [PASSED] RGB
[02:28:49] [PASSED] YUV 4:2:0
[02:28:49] [PASSED] YUV 4:2:2
[02:28:49] [PASSED] YUV 4:4:4
[02:28:49] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[02:28:49] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[02:28:49] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[02:28:49] ============= drm_damage_helper (21 subtests) ==============
[02:28:49] [PASSED] drm_test_damage_iter_no_damage
[02:28:49] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[02:28:49] [PASSED] drm_test_damage_iter_no_damage_src_moved
[02:28:49] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[02:28:49] [PASSED] drm_test_damage_iter_no_damage_not_visible
[02:28:49] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[02:28:49] [PASSED] drm_test_damage_iter_no_damage_no_fb
[02:28:49] [PASSED] drm_test_damage_iter_simple_damage
[02:28:49] [PASSED] drm_test_damage_iter_single_damage
[02:28:49] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[02:28:49] [PASSED] drm_test_damage_iter_single_damage_outside_src
[02:28:49] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[02:28:49] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[02:28:49] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[02:28:49] [PASSED] drm_test_damage_iter_single_damage_src_moved
[02:28:49] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[02:28:49] [PASSED] drm_test_damage_iter_damage
[02:28:49] [PASSED] drm_test_damage_iter_damage_one_intersect
[02:28:49] [PASSED] drm_test_damage_iter_damage_one_outside
[02:28:49] [PASSED] drm_test_damage_iter_damage_src_moved
[02:28:49] [PASSED] drm_test_damage_iter_damage_not_visible
[02:28:49] ================ [PASSED] drm_damage_helper ================
[02:28:49] ============== drm_dp_mst_helper (3 subtests) ==============
[02:28:49] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[02:28:49] [PASSED] Clock 154000 BPP 30 DSC disabled
[02:28:49] [PASSED] Clock 234000 BPP 30 DSC disabled
[02:28:49] [PASSED] Clock 297000 BPP 24 DSC disabled
[02:28:49] [PASSED] Clock 332880 BPP 24 DSC enabled
[02:28:49] [PASSED] Clock 324540 BPP 24 DSC enabled
[02:28:49] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[02:28:49] ============== drm_test_dp_mst_calc_pbn_div  ===============
[02:28:49] [PASSED] Link rate 2000000 lane count 4
[02:28:49] [PASSED] Link rate 2000000 lane count 2
[02:28:49] [PASSED] Link rate 2000000 lane count 1
[02:28:49] [PASSED] Link rate 1350000 lane count 4
[02:28:49] [PASSED] Link rate 1350000 lane count 2
[02:28:49] [PASSED] Link rate 1350000 lane count 1
[02:28:49] [PASSED] Link rate 1000000 lane count 4
[02:28:49] [PASSED] Link rate 1000000 lane count 2
[02:28:49] [PASSED] Link rate 1000000 lane count 1
[02:28:49] [PASSED] Link rate 810000 lane count 4
[02:28:49] [PASSED] Link rate 810000 lane count 2
[02:28:49] [PASSED] Link rate 810000 lane count 1
[02:28:49] [PASSED] Link rate 540000 lane count 4
[02:28:49] [PASSED] Link rate 540000 lane count 2
[02:28:49] [PASSED] Link rate 540000 lane count 1
[02:28:49] [PASSED] Link rate 270000 lane count 4
[02:28:49] [PASSED] Link rate 270000 lane count 2
[02:28:49] [PASSED] Link rate 270000 lane count 1
[02:28:49] [PASSED] Link rate 162000 lane count 4
[02:28:49] [PASSED] Link rate 162000 lane count 2
[02:28:49] [PASSED] Link rate 162000 lane count 1
[02:28:49] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[02:28:49] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[02:28:49] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[02:28:49] [PASSED] DP_POWER_UP_PHY with port number
[02:28:49] [PASSED] DP_POWER_DOWN_PHY with port number
[02:28:49] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[02:28:49] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[02:28:49] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[02:28:49] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[02:28:49] [PASSED] DP_QUERY_PAYLOAD with port number
[02:28:49] [PASSED] DP_QUERY_PAYLOAD with VCPI
[02:28:49] [PASSED] DP_REMOTE_DPCD_READ with port number
[02:28:49] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[02:28:49] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[02:28:49] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[02:28:49] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[02:28:49] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[02:28:49] [PASSED] DP_REMOTE_I2C_READ with port number
[02:28:49] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[02:28:49] [PASSED] DP_REMOTE_I2C_READ with transactions array
[02:28:49] [PASSED] DP_REMOTE_I2C_WRITE with port number
[02:28:49] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[02:28:49] [PASSED] DP_REMOTE_I2C_WRITE with data array
[02:28:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[02:28:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[02:28:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[02:28:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[02:28:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[02:28:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[02:28:49] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[02:28:49] ================ [PASSED] drm_dp_mst_helper ================
[02:28:49] ================== drm_exec (7 subtests) ===================
[02:28:49] [PASSED] sanitycheck
[02:28:49] [PASSED] test_lock
[02:28:49] [PASSED] test_lock_unlock
[02:28:49] [PASSED] test_duplicates
[02:28:49] [PASSED] test_prepare
[02:28:49] [PASSED] test_prepare_array
[02:28:49] [PASSED] test_multiple_loops
[02:28:49] ==================== [PASSED] drm_exec =====================
[02:28:49] =========== drm_format_helper_test (17 subtests) ===========
[02:28:49] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[02:28:49] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[02:28:49] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[02:28:49] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[02:28:49] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[02:28:49] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[02:28:49] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[02:28:49] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[02:28:49] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[02:28:49] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[02:28:49] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[02:28:49] ============== drm_test_fb_xrgb8888_to_mono  ===============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[02:28:49] ==================== drm_test_fb_swab  =====================
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ================ [PASSED] drm_test_fb_swab =================
[02:28:49] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[02:28:49] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[02:28:49] [PASSED] single_pixel_source_buffer
[02:28:49] [PASSED] single_pixel_clip_rectangle
[02:28:49] [PASSED] well_known_colors
[02:28:49] [PASSED] destination_pitch
[02:28:49] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[02:28:49] ================= drm_test_fb_clip_offset  =================
[02:28:49] [PASSED] pass through
[02:28:49] [PASSED] horizontal offset
[02:28:49] [PASSED] vertical offset
[02:28:49] [PASSED] horizontal and vertical offset
[02:28:49] [PASSED] horizontal offset (custom pitch)
[02:28:49] [PASSED] vertical offset (custom pitch)
[02:28:49] [PASSED] horizontal and vertical offset (custom pitch)
[02:28:49] ============= [PASSED] drm_test_fb_clip_offset =============
[02:28:49] =================== drm_test_fb_memcpy  ====================
[02:28:49] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[02:28:49] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[02:28:49] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[02:28:49] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[02:28:49] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[02:28:49] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[02:28:49] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[02:28:49] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[02:28:49] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[02:28:49] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[02:28:49] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[02:28:49] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[02:28:49] =============== [PASSED] drm_test_fb_memcpy ================
[02:28:49] ============= [PASSED] drm_format_helper_test ==============
[02:28:49] ================= drm_format (18 subtests) =================
[02:28:49] [PASSED] drm_test_format_block_width_invalid
[02:28:49] [PASSED] drm_test_format_block_width_one_plane
[02:28:49] [PASSED] drm_test_format_block_width_two_plane
[02:28:49] [PASSED] drm_test_format_block_width_three_plane
[02:28:49] [PASSED] drm_test_format_block_width_tiled
[02:28:49] [PASSED] drm_test_format_block_height_invalid
[02:28:49] [PASSED] drm_test_format_block_height_one_plane
[02:28:49] [PASSED] drm_test_format_block_height_two_plane
[02:28:49] [PASSED] drm_test_format_block_height_three_plane
[02:28:49] [PASSED] drm_test_format_block_height_tiled
[02:28:49] [PASSED] drm_test_format_min_pitch_invalid
[02:28:49] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[02:28:49] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[02:28:49] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[02:28:49] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[02:28:49] [PASSED] drm_test_format_min_pitch_two_plane
[02:28:49] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[02:28:49] [PASSED] drm_test_format_min_pitch_tiled
[02:28:49] =================== [PASSED] drm_format ====================
[02:28:49] ============== drm_framebuffer (10 subtests) ===============
[02:28:49] ========== drm_test_framebuffer_check_src_coords  ==========
[02:28:49] [PASSED] Success: source fits into fb
[02:28:49] [PASSED] Fail: overflowing fb with x-axis coordinate
[02:28:49] [PASSED] Fail: overflowing fb with y-axis coordinate
[02:28:49] [PASSED] Fail: overflowing fb with source width
[02:28:49] [PASSED] Fail: overflowing fb with source height
[02:28:49] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[02:28:49] [PASSED] drm_test_framebuffer_cleanup
[02:28:49] =============== drm_test_framebuffer_create  ===============
[02:28:49] [PASSED] ABGR8888 normal sizes
[02:28:49] [PASSED] ABGR8888 max sizes
[02:28:49] [PASSED] ABGR8888 pitch greater than min required
[02:28:49] [PASSED] ABGR8888 pitch less than min required
[02:28:49] [PASSED] ABGR8888 Invalid width
[02:28:49] [PASSED] ABGR8888 Invalid buffer handle
[02:28:49] [PASSED] No pixel format
[02:28:49] [PASSED] ABGR8888 Width 0
[02:28:49] [PASSED] ABGR8888 Height 0
[02:28:49] [PASSED] ABGR8888 Out of bound height * pitch combination
[02:28:49] [PASSED] ABGR8888 Large buffer offset
[02:28:49] [PASSED] ABGR8888 Buffer offset for inexistent plane
[02:28:49] [PASSED] ABGR8888 Invalid flag
[02:28:49] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[02:28:49] [PASSED] ABGR8888 Valid buffer modifier
[02:28:49] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[02:28:49] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[02:28:49] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[02:28:49] [PASSED] NV12 Normal sizes
[02:28:49] [PASSED] NV12 Max sizes
[02:28:49] [PASSED] NV12 Invalid pitch
[02:28:49] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[02:28:49] [PASSED] NV12 different  modifier per-plane
[02:28:49] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[02:28:49] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[02:28:49] [PASSED] NV12 Modifier for inexistent plane
[02:28:49] [PASSED] NV12 Handle for inexistent plane
[02:28:49] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[02:28:49] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[02:28:49] [PASSED] YVU420 Normal sizes
[02:28:49] [PASSED] YVU420 Max sizes
[02:28:49] [PASSED] YVU420 Invalid pitch
[02:28:49] [PASSED] YVU420 Different pitches
[02:28:49] [PASSED] YVU420 Different buffer offsets/pitches
[02:28:49] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[02:28:49] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[02:28:49] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[02:28:49] [PASSED] YVU420 Valid modifier
[02:28:49] [PASSED] YVU420 Different modifiers per plane
[02:28:49] [PASSED] YVU420 Modifier for inexistent plane
[02:28:49] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[02:28:49] [PASSED] X0L2 Normal sizes
[02:28:49] [PASSED] X0L2 Max sizes
[02:28:49] [PASSED] X0L2 Invalid pitch
[02:28:49] [PASSED] X0L2 Pitch greater than minimum required
[02:28:49] [PASSED] X0L2 Handle for inexistent plane
[02:28:49] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[02:28:49] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[02:28:49] [PASSED] X0L2 Valid modifier
[02:28:49] [PASSED] X0L2 Modifier for inexistent plane
[02:28:49] =========== [PASSED] drm_test_framebuffer_create ===========
[02:28:49] [PASSED] drm_test_framebuffer_free
[02:28:49] [PASSED] drm_test_framebuffer_init
[02:28:49] [PASSED] drm_test_framebuffer_init_bad_format
[02:28:49] [PASSED] drm_test_framebuffer_init_dev_mismatch
[02:28:49] [PASSED] drm_test_framebuffer_lookup
[02:28:49] [PASSED] drm_test_framebuffer_lookup_inexistent
[02:28:49] [PASSED] drm_test_framebuffer_modifiers_not_supported
[02:28:49] ================= [PASSED] drm_framebuffer =================
[02:28:49] ================ drm_gem_shmem (8 subtests) ================
[02:28:49] [PASSED] drm_gem_shmem_test_obj_create
[02:28:49] [PASSED] drm_gem_shmem_test_obj_create_private
[02:28:49] [PASSED] drm_gem_shmem_test_pin_pages
[02:28:49] [PASSED] drm_gem_shmem_test_vmap
[02:28:49] [PASSED] drm_gem_shmem_test_get_sg_table
[02:28:49] [PASSED] drm_gem_shmem_test_get_pages_sgt
[02:28:49] [PASSED] drm_gem_shmem_test_madvise
[02:28:49] [PASSED] drm_gem_shmem_test_purge
[02:28:49] ================== [PASSED] drm_gem_shmem ==================
[02:28:49] === drm_atomic_helper_connector_hdmi_check (34 subtests) ===
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[02:28:49] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[02:28:49] [PASSED] Automatic
[02:28:49] [PASSED] Full
[02:28:49] [PASSED] Limited 16:235
[02:28:49] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[02:28:49] [PASSED] drm_test_check_disable_connector
[02:28:49] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[02:28:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[02:28:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[02:28:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[02:28:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[02:28:49] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[02:28:49] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[02:28:49] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[02:28:49] [PASSED] drm_test_check_output_bpc_dvi
[02:28:49] [PASSED] drm_test_check_output_bpc_format_vic_1
[02:28:49] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[02:28:49] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[02:28:49] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[02:28:49] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[02:28:49] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[02:28:49] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[02:28:49] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[02:28:49] [PASSED] drm_test_check_scrambler_needed_low_rate
[02:28:49] [PASSED] drm_test_check_scrambler_needed_high_rate
[02:28:49] [PASSED] drm_test_check_scrambler_needed_yuv420
[02:28:49] [PASSED] drm_test_check_scrambler_needed_deep_color
[02:28:49] [PASSED] drm_test_check_scrambler_needed_cleared
[02:28:49] ============ drm_test_check_hdmi_color_format  =============
[02:28:49] [PASSED] AUTO -> RGB
[02:28:49] [PASSED] YCBCR422 -> YUV422
[02:28:49] [PASSED] YCBCR420 -> YUV420
[02:28:49] [PASSED] YCBCR444 -> YUV444
[02:28:49] [PASSED] RGB -> RGB
[02:28:49] ======== [PASSED] drm_test_check_hdmi_color_format =========
[02:28:49] ======== drm_test_check_hdmi_color_format_420_only  ========
[02:28:49] [PASSED] RGB should fail
[02:28:49] [PASSED] YUV444 should fail
[02:28:49] [PASSED] YUV422 should fail
[02:28:49] [PASSED] YUV420 should work
[02:28:49] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[02:28:49] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[02:28:49] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[02:28:49] [PASSED] drm_test_check_broadcast_rgb_value
[02:28:49] [PASSED] drm_test_check_bpc_8_value
[02:28:49] [PASSED] drm_test_check_bpc_10_value
[02:28:49] [PASSED] drm_test_check_bpc_12_value
[02:28:49] [PASSED] drm_test_check_format_value
[02:28:49] [PASSED] drm_test_check_tmds_char_value
[02:28:49] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[02:28:49]  drm_atomic_helper_connector_hdmi_mode_valid (10 subtests) =
[02:28:49] [PASSED] drm_test_check_mode_valid
[02:28:49] [PASSED] drm_test_check_mode_valid_reject
[02:28:49] [PASSED] drm_test_check_mode_valid_reject_rate
[02:28:49] [PASSED] drm_test_check_mode_valid_reject_max_clock
[02:28:49] [PASSED] drm_test_check_mode_valid_reject_inferred_max_tmds_char_rate
[02:28:49] [PASSED] drm_test_check_mode_valid_connector_max_tmds_char_rate_precedes_driver_hook
[02:28:49] [PASSED] drm_test_check_mode_valid_driver_hook_limits_connector_max_tmds_char_rate
[02:28:49] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[02:28:49] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[02:28:49] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[02:28:49] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[02:28:49] = drm_atomic_helper_connector_hdmi_infoframes (6 subtests) =
[02:28:49] [PASSED] drm_test_check_infoframes
[02:28:49] ============== drm_test_check_spd_infoframe  ===============
[02:28:49] [PASSED] shorter-than-field
[02:28:49] [PASSED] whole-field
[02:28:49] ========== [PASSED] drm_test_check_spd_infoframe ===========
[02:28:49] [PASSED] drm_test_check_reject_avi_infoframe
[02:28:49] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[02:28:49] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[02:28:49] [PASSED] drm_test_check_reject_audio_infoframe
[02:28:49] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[02:28:49] ================= drm_managed (2 subtests) =================
[02:28:49] [PASSED] drm_test_managed_release_action
[02:28:49] [PASSED] drm_test_managed_run_action
[02:28:49] =================== [PASSED] drm_managed ===================
[02:28:49] =================== drm_mm (6 subtests) ====================
[02:28:49] [PASSED] drm_test_mm_init
[02:28:49] [PASSED] drm_test_mm_debug
[02:28:49] [PASSED] drm_test_mm_align32
[02:28:49] [PASSED] drm_test_mm_align64
[02:28:49] [PASSED] drm_test_mm_lowest
[02:28:49] [PASSED] drm_test_mm_highest
[02:28:49] ===================== [PASSED] drm_mm ======================
[02:28:49] ============= drm_modes_analog_tv (5 subtests) =============
[02:28:49] [PASSED] drm_test_modes_analog_tv_mono_576i
[02:28:49] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[02:28:49] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[02:28:49] [PASSED] drm_test_modes_analog_tv_pal_576i
[02:28:49] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[02:28:49] =============== [PASSED] drm_modes_analog_tv ===============
[02:28:49] ============== drm_panic_helper (3 subtests) ===============
[02:28:49] ============= drm_test_panic_screen_user_map  ==============
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[02:28:49] ========= [PASSED] drm_test_panic_screen_user_map ==========
[02:28:49] ============= drm_test_panic_screen_user_page  =============
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[02:28:49] ========= [PASSED] drm_test_panic_screen_user_page =========
[02:28:49] ========== drm_test_panic_screen_user_set_pixel  ===========
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[02:28:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[02:28:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[02:28:49] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[02:28:49] ================ [PASSED] drm_panic_helper =================
[02:28:49] ============== drm_plane_helper (2 subtests) ===============
[02:28:49] =============== drm_test_check_plane_state  ================
[02:28:49] [PASSED] clipping_simple
[02:28:49] [PASSED] clipping_rotate_reflect
[02:28:49] [PASSED] positioning_simple
[02:28:49] [PASSED] upscaling
[02:28:49] [PASSED] downscaling
[02:28:49] [PASSED] rounding1
[02:28:49] [PASSED] rounding2
[02:28:49] [PASSED] rounding3
[02:28:49] [PASSED] rounding4
[02:28:49] =========== [PASSED] drm_test_check_plane_state ============
[02:28:49] =========== drm_test_check_invalid_plane_state  ============
[02:28:49] [PASSED] positioning_invalid
[02:28:49] [PASSED] upscaling_invalid
[02:28:49] [PASSED] downscaling_invalid
[02:28:49] ======= [PASSED] drm_test_check_invalid_plane_state ========
[02:28:49] ================ [PASSED] drm_plane_helper =================
[02:28:49] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[02:28:49] ====== drm_test_connector_helper_tv_get_modes_check  =======
[02:28:49] [PASSED] None
[02:28:49] [PASSED] PAL
[02:28:49] [PASSED] NTSC
[02:28:49] [PASSED] Both, NTSC Default
[02:28:49] [PASSED] Both, PAL Default
[02:28:49] [PASSED] Both, NTSC Default, with PAL on command-line
[02:28:49] [PASSED] Both, PAL Default, with NTSC on command-line
[02:28:49] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[02:28:49] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[02:28:49] ================== drm_rect (10 subtests) ==================
[02:28:49] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[02:28:49] [PASSED] drm_test_rect_clip_scaled_not_clipped
[02:28:49] [PASSED] drm_test_rect_clip_scaled_clipped
[02:28:49] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[02:28:49] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[02:28:49] ================= drm_test_rect_intersect  =================
[02:28:49] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[02:28:49] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[02:28:49] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[02:28:49] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[02:28:49] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[02:28:49] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[02:28:49] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[02:28:49] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[02:28:49] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[02:28:49] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[02:28:49] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[02:28:49] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[02:28:49] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[02:28:49] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[02:28:49] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[02:28:49] ============= [PASSED] drm_test_rect_intersect =============
[02:28:49] ================ drm_test_rect_calc_hscale  ================
[02:28:49] [PASSED] normal use
[02:28:49] [PASSED] out of max range
[02:28:49] [PASSED] out of min range
[02:28:49] [PASSED] zero dst
[02:28:49] [PASSED] negative src
[02:28:49] [PASSED] negative dst
[02:28:49] ============ [PASSED] drm_test_rect_calc_hscale ============
[02:28:49] ================ drm_test_rect_calc_vscale  ================
[02:28:49] [PASSED] normal use
[02:28:49] [PASSED] out of max range
[02:28:49] [PASSED] out of min range
[02:28:49] [PASSED] zero dst
[02:28:49] [PASSED] negative src
[02:28:49] [PASSED] negative dst
[02:28:49] ============ [PASSED] drm_test_rect_calc_vscale ============
[02:28:49] ================== drm_test_rect_rotate  ===================
[02:28:49] [PASSED] reflect-x
[02:28:49] [PASSED] reflect-y
[02:28:49] [PASSED] rotate-0
[02:28:49] [PASSED] rotate-90
[02:28:49] [PASSED] rotate-180
[02:28:49] [PASSED] rotate-270
[02:28:49] ============== [PASSED] drm_test_rect_rotate ===============
[02:28:49] ================ drm_test_rect_rotate_inv  =================
[02:28:49] [PASSED] reflect-x
[02:28:49] [PASSED] reflect-y
[02:28:49] [PASSED] rotate-0
[02:28:49] [PASSED] rotate-90
[02:28:49] [PASSED] rotate-180
[02:28:49] [PASSED] rotate-270
[02:28:49] ============ [PASSED] drm_test_rect_rotate_inv =============
[02:28:49] ==================== [PASSED] drm_rect =====================
[02:28:49] ============ drm_sysfb_modeset_test (1 subtest) ============
[02:28:49] ============ drm_test_sysfb_build_fourcc_list  =============
[02:28:49] [PASSED] no native formats
[02:28:49] [PASSED] XRGB8888 as native format
[02:28:49] [PASSED] remove duplicates
[02:28:49] [PASSED] convert alpha formats
[02:28:49] [PASSED] random formats
[02:28:49] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[02:28:49] ============= [PASSED] drm_sysfb_modeset_test ==============
[02:28:49] ================== drm_fixp (2 subtests) ===================
[02:28:49] [PASSED] drm_test_int2fixp
[02:28:49] [PASSED] drm_test_sm2fixp
[02:28:49] ==================== [PASSED] drm_fixp =====================
[02:28:49] ============================================================
[02:28:49] Testing complete. Ran 701 tests: passed: 701
[02:28:49] Elapsed time: 28.279s total, 2.597s configuring, 25.317s building, 0.322s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[02:28:49] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[02:28:52] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[02:29:02] Starting KUnit Kernel (1/1)...
[02:29:02] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[02:29:02] ================= ttm_device (5 subtests) ==================
[02:29:02] [PASSED] ttm_device_init_basic
[02:29:02] [PASSED] ttm_device_init_multiple
[02:29:02] [PASSED] ttm_device_fini_basic
[02:29:02] [PASSED] ttm_device_init_no_vma_man
[02:29:02] ================== ttm_device_init_pools  ==================
[02:29:02] [PASSED] No DMA allocations, no DMA32 required
[02:29:02] [PASSED] DMA allocations, DMA32 required
[02:29:02] [PASSED] No DMA allocations, DMA32 required
[02:29:02] [PASSED] DMA allocations, no DMA32 required
[02:29:02] ============== [PASSED] ttm_device_init_pools ==============
[02:29:02] =================== [PASSED] ttm_device ====================
[02:29:02] ================== ttm_pool (8 subtests) ===================
[02:29:02] ================== ttm_pool_alloc_basic  ===================
[02:29:02] [PASSED] One page
[02:29:02] [PASSED] More than one page
[02:29:02] [PASSED] Above the allocation limit
[02:29:02] [PASSED] One page, with coherent DMA mappings enabled
[02:29:02] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[02:29:02] ============== [PASSED] ttm_pool_alloc_basic ===============
[02:29:02] ============== ttm_pool_alloc_basic_dma_addr  ==============
[02:29:02] [PASSED] One page
[02:29:02] [PASSED] More than one page
[02:29:02] [PASSED] Above the allocation limit
[02:29:02] [PASSED] One page, with coherent DMA mappings enabled
[02:29:02] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[02:29:02] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[02:29:02] [PASSED] ttm_pool_alloc_order_caching_match
[02:29:02] [PASSED] ttm_pool_alloc_caching_mismatch
[02:29:02] [PASSED] ttm_pool_alloc_order_mismatch
[02:29:02] [PASSED] ttm_pool_free_dma_alloc
[02:29:02] [PASSED] ttm_pool_free_no_dma_alloc
[02:29:02] [PASSED] ttm_pool_fini_basic
[02:29:02] ==================== [PASSED] ttm_pool =====================
[02:29:02] ================ ttm_resource (8 subtests) =================
[02:29:02] ================= ttm_resource_init_basic  =================
[02:29:02] [PASSED] Init resource in TTM_PL_SYSTEM
[02:29:02] [PASSED] Init resource in TTM_PL_VRAM
[02:29:02] [PASSED] Init resource in a private placement
[02:29:02] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[02:29:02] ============= [PASSED] ttm_resource_init_basic =============
[02:29:02] [PASSED] ttm_resource_init_pinned
[02:29:02] [PASSED] ttm_resource_fini_basic
[02:29:02] [PASSED] ttm_resource_manager_init_basic
[02:29:02] [PASSED] ttm_resource_manager_usage_basic
[02:29:02] [PASSED] ttm_resource_manager_set_used_basic
[02:29:02] [PASSED] ttm_sys_man_alloc_basic
[02:29:02] [PASSED] ttm_sys_man_free_basic
[02:29:02] ================== [PASSED] ttm_resource ===================
[02:29:02] =================== ttm_tt (15 subtests) ===================
[02:29:02] ==================== ttm_tt_init_basic  ====================
[02:29:02] [PASSED] Page-aligned size
[02:29:02] [PASSED] Extra pages requested
[02:29:02] ================ [PASSED] ttm_tt_init_basic ================
[02:29:02] [PASSED] ttm_tt_init_misaligned
[02:29:02] [PASSED] ttm_tt_fini_basic
[02:29:02] [PASSED] ttm_tt_fini_sg
[02:29:02] [PASSED] ttm_tt_fini_shmem
[02:29:02] [PASSED] ttm_tt_create_basic
[02:29:02] [PASSED] ttm_tt_create_invalid_bo_type
[02:29:02] [PASSED] ttm_tt_create_ttm_exists
[02:29:02] [PASSED] ttm_tt_create_failed
[02:29:02] [PASSED] ttm_tt_destroy_basic
[02:29:02] [PASSED] ttm_tt_populate_null_ttm
[02:29:02] [PASSED] ttm_tt_populate_populated_ttm
[02:29:02] [PASSED] ttm_tt_unpopulate_basic
[02:29:02] [PASSED] ttm_tt_unpopulate_empty_ttm
[02:29:02] [PASSED] ttm_tt_swapin_basic
[02:29:02] ===================== [PASSED] ttm_tt ======================
[02:29:02] =================== ttm_bo (14 subtests) ===================
[02:29:02] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[02:29:02] [PASSED] Cannot be interrupted and sleeps
[02:29:02] [PASSED] Cannot be interrupted, locks straight away
[02:29:02] [PASSED] Can be interrupted, sleeps
[02:29:02] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[02:29:02] [PASSED] ttm_bo_reserve_locked_no_sleep
[02:29:02] [PASSED] ttm_bo_reserve_no_wait_ticket
[02:29:02] [PASSED] ttm_bo_reserve_double_resv
[02:29:02] [PASSED] ttm_bo_reserve_interrupted
[02:29:02] [PASSED] ttm_bo_reserve_deadlock
[02:29:02] [PASSED] ttm_bo_unreserve_basic
[02:29:02] [PASSED] ttm_bo_unreserve_pinned
[02:29:02] [PASSED] ttm_bo_unreserve_bulk
[02:29:02] [PASSED] ttm_bo_fini_basic
[02:29:02] [PASSED] ttm_bo_fini_shared_resv
[02:29:02] [PASSED] ttm_bo_pin_basic
[02:29:02] [PASSED] ttm_bo_pin_unpin_resource
[02:29:02] [PASSED] ttm_bo_multiple_pin_one_unpin
[02:29:02] ===================== [PASSED] ttm_bo ======================
[02:29:02] ============== ttm_bo_validate (22 subtests) ===============
[02:29:02] ============== ttm_bo_init_reserved_sys_man  ===============
[02:29:02] [PASSED] Buffer object for userspace
[02:29:02] [PASSED] Kernel buffer object
[02:29:02] [PASSED] Shared buffer object
[02:29:02] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[02:29:02] ============== ttm_bo_init_reserved_mock_man  ==============
[02:29:02] [PASSED] Buffer object for userspace
[02:29:02] [PASSED] Kernel buffer object
[02:29:02] [PASSED] Shared buffer object
[02:29:02] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[02:29:02] [PASSED] ttm_bo_init_reserved_resv
[02:29:02] ================== ttm_bo_validate_basic  ==================
[02:29:02] [PASSED] Buffer object for userspace
[02:29:02] [PASSED] Kernel buffer object
[02:29:02] [PASSED] Shared buffer object
[02:29:02] ============== [PASSED] ttm_bo_validate_basic ==============
[02:29:02] [PASSED] ttm_bo_validate_invalid_placement
[02:29:02] ============= ttm_bo_validate_same_placement  ==============
[02:29:02] [PASSED] System manager
[02:29:02] [PASSED] VRAM manager
[02:29:02] ========= [PASSED] ttm_bo_validate_same_placement ==========
[02:29:02] [PASSED] ttm_bo_validate_failed_alloc
[02:29:02] [PASSED] ttm_bo_validate_pinned
[02:29:02] [PASSED] ttm_bo_validate_busy_placement
[02:29:02] ================ ttm_bo_validate_multihop  =================
[02:29:02] [PASSED] Buffer object for userspace
[02:29:02] [PASSED] Kernel buffer object
[02:29:02] [PASSED] Shared buffer object
[02:29:02] ============ [PASSED] ttm_bo_validate_multihop =============
[02:29:02] ========== ttm_bo_validate_no_placement_signaled  ==========
[02:29:02] [PASSED] Buffer object in system domain, no page vector
[02:29:02] [PASSED] Buffer object in system domain with an existing page vector
[02:29:02] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[02:29:02] ======== ttm_bo_validate_no_placement_not_signaled  ========
[02:29:02] [PASSED] Buffer object for userspace
[02:29:02] [PASSED] Kernel buffer object
[02:29:02] [PASSED] Shared buffer object
[02:29:02] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[02:29:02] [PASSED] ttm_bo_validate_move_fence_signaled
[02:29:02] ========= ttm_bo_validate_move_fence_not_signaled  =========
[02:29:02] [PASSED] Waits for GPU
[02:29:02] [PASSED] Tries to lock straight away
[02:29:02] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[02:29:02] [PASSED] ttm_bo_validate_swapout
[02:29:02] [PASSED] ttm_bo_validate_happy_evict
[02:29:02] [PASSED] ttm_bo_validate_all_pinned_evict
[02:29:02] [PASSED] ttm_bo_validate_allowed_only_evict
[02:29:02] [PASSED] ttm_bo_validate_deleted_evict
[02:29:02] [PASSED] ttm_bo_validate_busy_domain_evict
[02:29:02] [PASSED] ttm_bo_validate_evict_gutting
[02:29:02] [PASSED] ttm_bo_validate_recursive_evict
[02:29:02] ================= [PASSED] ttm_bo_validate =================
[02:29:02] ============================================================
[02:29:02] Testing complete. Ran 102 tests: passed: 102
[02:29:02] Elapsed time: 13.152s total, 2.561s configuring, 10.325s building, 0.226s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[02:29:02] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[02:29:05] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[02:29:14] Starting KUnit Kernel (1/1)...
[02:29:14] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[02:29:14] =============== dma-buf-fence (12 subtests) ================
[02:29:14] [PASSED] test_sanitycheck
[02:29:14] [PASSED] test_signaling
[02:29:14] [PASSED] test_add_callback
[02:29:14] [PASSED] test_late_add_callback
[02:29:14] [PASSED] test_rm_callback
[02:29:14] [PASSED] test_late_rm_callback
[02:29:14] [PASSED] test_status
[02:29:14] [PASSED] test_error
[02:29:14] [PASSED] test_wait
[02:29:14] [PASSED] test_wait_timeout
[02:29:14] [PASSED] test_stub
[02:29:14] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[02:29:14] ================== [PASSED] dma-buf-fence ==================
[02:29:14] ============ dma-buf-fence-chain (11 subtests) =============
[02:29:14] [PASSED] test_sanitycheck
[02:29:14] [PASSED] test_find_seqno
[02:29:14] [PASSED] test_find_signaled
[02:29:14] [PASSED] test_find_out_of_order
[02:29:19] [PASSED] test_find_gap
[02:29:19] [PASSED] test_find_race
[02:29:19] [PASSED] test_signal_forward
[02:29:19] [PASSED] test_signal_backward
[02:29:19] [PASSED] test_wait_forward
[02:29:19] [PASSED] test_wait_backward
[02:29:19] [PASSED] test_wait_random
[02:29:19] =============== [PASSED] dma-buf-fence-chain ===============
[02:29:19] ============ dma-buf-fence-unwrap (11 subtests) ============
[02:29:19] [PASSED] test_sanitycheck
[02:29:19] [PASSED] test_unwrap_array
[02:29:19] [PASSED] test_unwrap_chain
[02:29:19] [PASSED] test_unwrap_chain_array
[02:29:19] [PASSED] test_unwrap_merge
[02:29:19] [PASSED] test_unwrap_merge_duplicate
[02:29:19] [PASSED] test_unwrap_merge_seqno
[02:29:19] [PASSED] test_unwrap_merge_order
[02:29:19] [PASSED] test_unwrap_merge_complex
[02:29:19] [PASSED] test_unwrap_merge_complex_seqno
[02:29:19] [PASSED] test_dedup_empty
[02:29:19] ============== [PASSED] dma-buf-fence-unwrap ===============
[02:29:19] ================ dma-buf-resv (5 subtests) =================
[02:29:19] [PASSED] test_sanitycheck
[02:29:19] ===================== test_signaling  ======================
[02:29:19] [PASSED] kernel
[02:29:19] [PASSED] write
[02:29:19] [PASSED] read
[02:29:19] [PASSED] bookkeep
[02:29:19] ================= [PASSED] test_signaling ==================
[02:29:19] ====================== test_for_each  ======================
[02:29:19] [PASSED] kernel
[02:29:19] [PASSED] write
[02:29:19] [PASSED] read
[02:29:19] [PASSED] bookkeep
[02:29:19] ================== [PASSED] test_for_each ==================
[02:29:19] ================= test_for_each_unlocked  ==================
[02:29:19] [PASSED] kernel
[02:29:19] [PASSED] write
[02:29:19] [PASSED] read
[02:29:19] [PASSED] bookkeep
[02:29:19] ============= [PASSED] test_for_each_unlocked ==============
[02:29:19] ===================== test_get_fences  =====================
[02:29:19] [PASSED] kernel
[02:29:19] [PASSED] write
[02:29:19] [PASSED] read
[02:29:19] [PASSED] bookkeep
[02:29:19] ================= [PASSED] test_get_fences =================
[02:29:19] ================== [PASSED] dma-buf-resv ===================
[02:29:19] ============================================================
[02:29:19] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[02:29:19] Elapsed time: 17.017s total, 2.601s configuring, 9.145s building, 5.266s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


