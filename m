Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273BF606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 06:37:31 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDAA310E06C;
	Mon, 21 Dec 2026 06:37:30 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 064A610E06C;
 Mon, 21 Dec 2026 06:37:30 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/xe/drm=5Fclient=3A_Protect?=
 =?utf-8?q?_against_wedged_device?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Raag Jadav" <raag.jadav@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 21 Dec 2026 06:37:30 -0000
Message-ID: <179783505001.40075.1697722624068831384@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261221062031.2624494-1-raag.jadav@intel.com>
In-Reply-To: <20261221062031.2624494-1-raag.jadav@intel.com>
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

Series: drm/xe/drm_client: Protect against wedged device
URL   : https://patchwork.freedesktop.org/series/182314/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[06:35:16] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[06:35:21] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[06:35:42] Starting KUnit Kernel (1/1)...
[06:35:42] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[06:35:42] ================= gpu_buddy (15 subtests) ==================
[06:35:42] [PASSED] gpu_test_buddy_alloc_limit
[06:35:42] [PASSED] gpu_test_buddy_alloc_optimistic
[06:35:42] [PASSED] gpu_test_buddy_alloc_pessimistic
[06:35:42] [PASSED] gpu_test_buddy_alloc_pathological
[06:35:42] [PASSED] gpu_test_buddy_alloc_contiguous
[06:35:42] [PASSED] gpu_test_buddy_alloc_clear
[06:35:42] [PASSED] gpu_test_buddy_alloc_range
[06:35:42] [PASSED] gpu_test_buddy_alloc_range_bias
[06:35:43] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[06:35:44] [PASSED] gpu_test_buddy_fragmentation_performance
[06:35:45] [PASSED] gpu_test_buddy_dirty_tracker_performance
[06:35:45] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[06:35:45] [PASSED] gpu_test_buddy_offset_aligned_allocation
[06:35:45] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[06:35:45] [PASSED] gpu_test_buddy_addr_to_block
[06:35:45] ==================== [PASSED] gpu_buddy ====================
[06:35:45] ============================================================
[06:35:45] Testing complete. Ran 15 tests: passed: 15
[06:35:45] Elapsed time: 28.472s total, 5.163s configuring, 21.040s building, 2.218s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[06:35:45] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[06:35:47] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[06:36:26] Starting KUnit Kernel (1/1)...
[06:36:26] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[06:36:26] ================ xe_ggtt_iov (10 subtests) =================
[06:36:26] [PASSED] init_shared_pf
[06:36:26] [PASSED] init_partial_overlap
[06:36:26] [PASSED] alloc_usable_pool_low
[06:36:26] [PASSED] alloc_shareable_pool_high
[06:36:26] [PASSED] alloc_partial_overlap
[06:36:26] [PASSED] alloc_partial_overlap_usable_full
[06:36:26] [PASSED] alloc_partial_overlap_shareable_full
[06:36:26] [PASSED] alloc_shareable_pool_unavailable
[06:36:26] [PASSED] alloc_shareable_pool_oversized
[06:36:26] [PASSED] alloc_shareable_aligned_addr
[06:36:26] =================== [PASSED] xe_ggtt_iov ===================
[06:36:26] =================== xe_ggtt (3 subtests) ===================
[06:36:26] [PASSED] init_native
[06:36:26] [PASSED] alloc_usable_pool_native
[06:36:26] [PASSED] alloc_usable_pool_oversized
[06:36:26] ===================== [PASSED] xe_ggtt =====================
[06:36:26] ================== guc_buf (11 subtests) ===================
[06:36:26] [PASSED] test_smallest
[06:36:26] [PASSED] test_largest
[06:36:26] [PASSED] test_granular
[06:36:26] [PASSED] test_unique
[06:36:26] [PASSED] test_overlap
[06:36:26] [PASSED] test_reusable
[06:36:26] [PASSED] test_too_big
[06:36:26] [PASSED] test_flush
[06:36:26] [PASSED] test_lookup
[06:36:26] [PASSED] test_data
[06:36:26] [PASSED] test_class
[06:36:26] ===================== [PASSED] guc_buf =====================
[06:36:26] =================== guc_dbm (9 subtests) ===================
[06:36:26] [PASSED] test_init_out_of_range
[06:36:26] [PASSED] test_empty
[06:36:26] [PASSED] test_default
[06:36:26] ======================== test_size  ========================
[06:36:26] [PASSED] 4
[06:36:26] [PASSED] 8
[06:36:26] [PASSED] 32
[06:36:26] [PASSED] 256
[06:36:26] ==================== [PASSED] test_size ====================
[06:36:26] ======================= test_reuse  ========================
[06:36:26] [PASSED] 4
[06:36:26] [PASSED] 8
[06:36:26] [PASSED] 32
[06:36:26] [PASSED] 256
[06:36:26] =================== [PASSED] test_reuse ====================
[06:36:26] =================== test_range_overlap  ====================
[06:36:26] [PASSED] 4
[06:36:26] [PASSED] 8
[06:36:26] [PASSED] 32
[06:36:26] [PASSED] 256
[06:36:26] =============== [PASSED] test_range_overlap ================
[06:36:26] =================== test_range_compact  ====================
[06:36:26] [PASSED] 4
[06:36:26] [PASSED] 8
[06:36:26] [PASSED] 32
[06:36:26] [PASSED] 256
[06:36:26] =============== [PASSED] test_range_compact ================
[06:36:26] [PASSED] test_used_usable
[06:36:26] [PASSED] test_release_usable_range
[06:36:26] ===================== [PASSED] guc_dbm =====================
[06:36:26] ================= guc_dbm_pf (15 subtests) =================
[06:36:26] [PASSED] test_init_shared
[06:36:26] ==================== test_range_spare  =====================
[06:36:26] [PASSED] 4
[06:36:26] [PASSED] 8
[06:36:26] [PASSED] 32
[06:36:26] [PASSED] 256
[06:36:26] ================ [PASSED] test_range_spare =================
[06:36:26] [PASSED] test_limits
[06:36:26] [PASSED] test_overlap
[06:36:26] [PASSED] test_overlap_alloc
[06:36:26] [PASSED] test_overlap_release
[06:36:26] [PASSED] test_overlap_partial_init
[06:36:26] [PASSED] test_overlap_partial_shared_range_blocking
[06:36:26] [PASSED] test_used_shareable
[06:36:26] [PASSED] test_used_mixed
[06:36:26] [PASSED] test_release_shareable_range
[06:36:26] [PASSED] test_split_boundaries
[06:36:26] [PASSED] test_shareable_quota
[06:36:26] [PASSED] test_shareable_spare
[06:36:26] [PASSED] test_shareable_spare_fragmented_tail
[06:36:26] =================== [PASSED] guc_dbm_pf ====================
[06:36:26] ================== guc_idm (22 subtests) ===================
[06:36:26] [PASSED] bad_init
[06:36:26] [PASSED] no_init
[06:36:26] [PASSED] init_fini
[06:36:26] [PASSED] check_init_small
[06:36:26] [PASSED] check_init_shared
[06:36:26] [PASSED] check_used
[06:36:26] [PASSED] check_quota
[06:36:26] [PASSED] check_all
[06:36:26] [PASSED] check_limits
[06:36:26] [PASSED] check_overlap
[06:36:26] [PASSED] check_overlap_alloc
[06:36:26] [PASSED] check_overlap_release
[06:36:26] [PASSED] check_overlap_partial_init
[06:36:26] [PASSED] check_overlap_partial_shared_range_blocking
[06:36:26] [PASSED] check_used_usable
[06:36:26] [PASSED] check_used_shareable
[06:36:26] [PASSED] check_used_mixed
[06:36:26] [PASSED] check_release_usable_range
[06:36:26] [PASSED] check_release_shareable_range
[06:36:26] [PASSED] check_split_boundaries
[06:36:26] [PASSED] check_shareable_spare
[06:36:26] [PASSED] check_shareable_spare_fragmented_tail
[06:36:26] ===================== [PASSED] guc_idm =====================
[06:36:26] ============== guc_klv_helpers (13 subtests) ===============
[06:36:26] [PASSED] test_count
[06:36:26] [PASSED] test_encode_u32
[06:36:26] [PASSED] test_encode_u64
[06:36:26] [PASSED] test_encode_string
[06:36:26] [PASSED] test_encode_object_raw
[06:36:26] [PASSED] test_encode_object_klv
[06:36:26] [PASSED] test_encode_object_nested
[06:36:26] [PASSED] test_encode_object_basic
[06:36:26] ===================== test_decode_u16  =====================
[06:36:26] [PASSED] empty
[06:36:26] [PASSED] valid
[06:36:26] [PASSED] max
[06:36:26] [PASSED] big
[06:36:26] [PASSED] long
[06:36:26] ================= [PASSED] test_decode_u16 =================
[06:36:26] ===================== test_decode_u32  =====================
[06:36:26] [PASSED] empty
[06:36:26] [PASSED] valid
[06:36:26] [PASSED] max
[06:36:26] [PASSED] long
[06:36:26] ================= [PASSED] test_decode_u32 =================
[06:36:26] ===================== test_decode_u64  =====================
[06:36:26] [PASSED] empty
[06:36:26] [PASSED] short
[06:36:26] [PASSED] valid
[06:36:26] [PASSED] max
[06:36:26] [PASSED] long
[06:36:26] ================= [PASSED] test_decode_u64 =================
[06:36:26] ===================== test_decode_str  =====================
[06:36:26] [PASSED] empty
[06:36:26] [PASSED] one
[06:36:26] [PASSED] one_trash
[06:36:26] [PASSED] two
[06:36:26] [PASSED] two_trash
[06:36:26] [PASSED] three
[06:36:26] [PASSED] dword
[06:36:26] [PASSED] four
[06:36:26] [PASSED] five
[06:36:26] [PASSED] six
[06:36:26] [PASSED] seven
[06:36:26] [PASSED] qword
[06:36:26] ================= [PASSED] test_decode_str =================
[06:36:26] [PASSED] test_print
[06:36:26] ================= [PASSED] guc_klv_helpers =================
[06:36:26] ================== xe_guc_log (1 subtest) ==================
[06:36:26] =================== test_add_crash_dump  ===================
[06:36:26] [PASSED] zero_size
[06:36:26] [PASSED] single_chunk_all_zero
[06:36:26] [PASSED] single_chunk_nonzero
[06:36:26] [PASSED] span_two_chunks_all_zero
[06:36:26] [PASSED] span_two_chunks_nonzero_in_first
[06:36:26] [PASSED] span_two_chunks_nonzero_in_second
[06:36:26] [PASSED] span_three_chunks_nonzero_last_byte
[06:36:26] [PASSED] end_at_snapshot_size_all_zero
[06:36:26] [PASSED] end_at_snapshot_size_nonzero
[06:36:26] =============== [PASSED] test_add_crash_dump ===============
[06:36:26] =================== [PASSED] xe_guc_log ====================
[06:36:26] =================== xe_log (6 subtests) ====================
[06:36:26] [PASSED] demo_cper
[06:36:26] [PASSED] demo_dmesg
[06:36:26] [PASSED] test_cper_null_xe
[06:36:26] ======================= test_dmesg  ========================
[06:36:26] [PASSED] test_fatal
[06:36:26] [PASSED] test_fatal_tile
[06:36:26] [PASSED] test_fatal_gt
[06:36:26] [PASSED] test_fatal_comp
[06:36:26] [PASSED] test_fatal_comp_tile
[06:36:26] [PASSED] test_fatal_comp_gt
[06:36:26] [PASSED] test_fatal_all
[06:36:26] [PASSED] test_recoverable
[06:36:26] [PASSED] test_recoverable_tile
[06:36:26] [PASSED] test_recoverable_gt
[06:36:26] [PASSED] test_recoverable_comp
[06:36:26] [PASSED] test_recoverable_comp_tile
[06:36:26] [PASSED] test_recoverable_comp_gt
[06:36:26] [PASSED] test_recoverable_all
[06:36:26] [PASSED] test_info
[06:36:26] [PASSED] test_info_tile
[06:36:26] [PASSED] test_info_gt
[06:36:26] [PASSED] test_info_err
[06:36:26] [PASSED] test_info_comp
[06:36:26] [PASSED] test_info_comp_tile
[06:36:26] [PASSED] test_info_comp_gt
[06:36:26] [PASSED] test_info_all
[06:36:26] [PASSED] test_hw_fatal
[06:36:26] [PASSED] test_hw_recoverable
[06:36:26] [PASSED] test_hw_corrected
[06:36:26] [PASSED] test_hw_informational
[06:36:26] =================== [PASSED] test_dmesg ====================
[06:36:26] ====================== test_sw_cper  =======================
[06:36:26] [PASSED] sw-fatal-errno
[06:36:26] [PASSED] sw-recoverable-errno
[06:36:26] [PASSED] sw-corrected
[06:36:26] [PASSED] sw-informational
[06:36:26] [PASSED] sw-with-error-class
[06:36:26] ================== [PASSED] test_sw_cper ===================
[06:36:26] ====================== test_invalid  =======================
[06:36:26] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[06:36:26] ================== [SKIPPED] test_invalid ==================
[06:36:26] ===================== [PASSED] xe_log ======================
[06:36:26] ================== no_relay (3 subtests) ===================
[06:36:26] [PASSED] xe_drops_guc2pf_if_not_ready
[06:36:26] [PASSED] xe_drops_guc2vf_if_not_ready
[06:36:26] [PASSED] xe_rejects_send_if_not_ready
[06:36:26] ==================== [PASSED] no_relay =====================
[06:36:26] ================== pf_relay (14 subtests) ==================
[06:36:26] [PASSED] pf_rejects_guc2pf_too_short
[06:36:26] [PASSED] pf_rejects_guc2pf_too_long
[06:36:26] [PASSED] pf_rejects_guc2pf_no_payload
[06:36:26] [PASSED] pf_fails_no_payload
[06:36:26] [PASSED] pf_fails_bad_origin
[06:36:26] [PASSED] pf_fails_bad_type
[06:36:26] [PASSED] pf_txn_reports_error
[06:36:26] [PASSED] pf_txn_sends_pf2guc
[06:36:26] [PASSED] pf_sends_pf2guc
[06:36:26] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[06:36:26] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[06:36:26] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[06:36:26] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[06:36:26] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[06:36:26] ==================== [PASSED] pf_relay =====================
[06:36:26] ================== vf_relay (3 subtests) ===================
[06:36:26] [PASSED] vf_rejects_guc2vf_too_short
[06:36:26] [PASSED] vf_rejects_guc2vf_too_long
[06:36:26] [PASSED] vf_rejects_guc2vf_no_payload
[06:36:26] ==================== [PASSED] vf_relay =====================
[06:36:26] ================ pf_gt_config (9 subtests) =================
[06:36:26] [PASSED] fair_contexts_1vf
[06:36:26] [PASSED] fair_doorbells_1vf
[06:36:26] [PASSED] fair_ggtt_1vf
[06:36:26] ====================== fair_vram_1vf  ======================
[06:36:26] [PASSED] 3.50 GiB
[06:36:26] [PASSED] 11.5 GiB
[06:36:26] [PASSED] 15.5 GiB
[06:36:26] [PASSED] 31.5 GiB
[06:36:26] [PASSED] 63.5 GiB
[06:36:26] [PASSED] 1.91 GiB
[06:36:26] ================== [PASSED] fair_vram_1vf ==================
[06:36:26] ================ fair_vram_1vf_admin_only  =================
[06:36:26] [PASSED] 3.50 GiB
[06:36:26] [PASSED] 11.5 GiB
[06:36:26] [PASSED] 15.5 GiB
[06:36:26] [PASSED] 31.5 GiB
[06:36:26] [PASSED] 63.5 GiB
[06:36:26] [PASSED] 1.91 GiB
[06:36:26] ============ [PASSED] fair_vram_1vf_admin_only =============
[06:36:26] ====================== fair_contexts  ======================
[06:36:26] [PASSED] 1 VF
[06:36:26] [PASSED] 2 VFs
[06:36:26] [PASSED] 3 VFs
[06:36:26] [PASSED] 4 VFs
[06:36:26] [PASSED] 5 VFs
[06:36:26] [PASSED] 6 VFs
[06:36:26] [PASSED] 7 VFs
[06:36:26] [PASSED] 8 VFs
[06:36:26] [PASSED] 9 VFs
[06:36:26] [PASSED] 10 VFs
[06:36:26] [PASSED] 11 VFs
[06:36:26] [PASSED] 12 VFs
[06:36:26] [PASSED] 13 VFs
[06:36:26] [PASSED] 14 VFs
[06:36:26] [PASSED] 15 VFs
[06:36:26] [PASSED] 16 VFs
[06:36:26] [PASSED] 17 VFs
[06:36:26] [PASSED] 18 VFs
[06:36:26] [PASSED] 19 VFs
[06:36:26] [PASSED] 20 VFs
[06:36:26] [PASSED] 21 VFs
[06:36:26] [PASSED] 22 VFs
[06:36:26] [PASSED] 23 VFs
[06:36:26] [PASSED] 24 VFs
[06:36:26] [PASSED] 25 VFs
[06:36:26] [PASSED] 26 VFs
[06:36:26] [PASSED] 27 VFs
[06:36:26] [PASSED] 28 VFs
[06:36:26] [PASSED] 29 VFs
[06:36:26] [PASSED] 30 VFs
[06:36:26] [PASSED] 31 VFs
[06:36:26] [PASSED] 32 VFs
[06:36:26] [PASSED] 33 VFs
[06:36:26] [PASSED] 34 VFs
[06:36:26] [PASSED] 35 VFs
[06:36:26] [PASSED] 36 VFs
[06:36:26] [PASSED] 37 VFs
[06:36:26] [PASSED] 38 VFs
[06:36:26] [PASSED] 39 VFs
[06:36:26] [PASSED] 40 VFs
[06:36:26] [PASSED] 41 VFs
[06:36:26] [PASSED] 42 VFs
[06:36:26] [PASSED] 43 VFs
[06:36:26] [PASSED] 44 VFs
[06:36:26] [PASSED] 45 VFs
[06:36:26] [PASSED] 46 VFs
[06:36:26] [PASSED] 47 VFs
[06:36:26] [PASSED] 48 VFs
[06:36:26] [PASSED] 49 VFs
[06:36:26] [PASSED] 50 VFs
[06:36:26] [PASSED] 51 VFs
[06:36:26] [PASSED] 52 VFs
[06:36:26] [PASSED] 53 VFs
[06:36:26] [PASSED] 54 VFs
[06:36:26] [PASSED] 55 VFs
[06:36:26] [PASSED] 56 VFs
[06:36:26] [PASSED] 57 VFs
[06:36:26] [PASSED] 58 VFs
[06:36:26] [PASSED] 59 VFs
[06:36:26] [PASSED] 60 VFs
[06:36:26] [PASSED] 61 VFs
[06:36:26] [PASSED] 62 VFs
[06:36:26] [PASSED] 63 VFs
[06:36:26] ================== [PASSED] fair_contexts ==================
[06:36:26] ===================== fair_doorbells  ======================
[06:36:26] [PASSED] 1 VF
[06:36:26] [PASSED] 2 VFs
[06:36:26] [PASSED] 3 VFs
[06:36:26] [PASSED] 4 VFs
[06:36:26] [PASSED] 5 VFs
[06:36:26] [PASSED] 6 VFs
[06:36:26] [PASSED] 7 VFs
[06:36:26] [PASSED] 8 VFs
[06:36:26] [PASSED] 9 VFs
[06:36:26] [PASSED] 10 VFs
[06:36:26] [PASSED] 11 VFs
[06:36:26] [PASSED] 12 VFs
[06:36:26] [PASSED] 13 VFs
[06:36:26] [PASSED] 14 VFs
[06:36:26] [PASSED] 15 VFs
[06:36:26] [PASSED] 16 VFs
[06:36:26] [PASSED] 17 VFs
[06:36:26] [PASSED] 18 VFs
[06:36:26] [PASSED] 19 VFs
[06:36:26] [PASSED] 20 VFs
[06:36:26] [PASSED] 21 VFs
[06:36:26] [PASSED] 22 VFs
[06:36:26] [PASSED] 23 VFs
[06:36:26] [PASSED] 24 VFs
[06:36:26] [PASSED] 25 VFs
[06:36:26] [PASSED] 26 VFs
[06:36:26] [PASSED] 27 VFs
[06:36:26] [PASSED] 28 VFs
[06:36:26] [PASSED] 29 VFs
[06:36:26] [PASSED] 30 VFs
[06:36:26] [PASSED] 31 VFs
[06:36:26] [PASSED] 32 VFs
[06:36:26] [PASSED] 33 VFs
[06:36:26] [PASSED] 34 VFs
[06:36:26] [PASSED] 35 VFs
[06:36:26] [PASSED] 36 VFs
[06:36:26] [PASSED] 37 VFs
[06:36:26] [PASSED] 38 VFs
[06:36:26] [PASSED] 39 VFs
[06:36:26] [PASSED] 40 VFs
[06:36:26] [PASSED] 41 VFs
[06:36:26] [PASSED] 42 VFs
[06:36:26] [PASSED] 43 VFs
[06:36:26] [PASSED] 44 VFs
[06:36:26] [PASSED] 45 VFs
[06:36:26] [PASSED] 46 VFs
[06:36:26] [PASSED] 47 VFs
[06:36:26] [PASSED] 48 VFs
[06:36:26] [PASSED] 49 VFs
[06:36:26] [PASSED] 50 VFs
[06:36:26] [PASSED] 51 VFs
[06:36:26] [PASSED] 52 VFs
[06:36:26] [PASSED] 53 VFs
[06:36:26] [PASSED] 54 VFs
[06:36:26] [PASSED] 55 VFs
[06:36:26] [PASSED] 56 VFs
[06:36:26] [PASSED] 57 VFs
[06:36:26] [PASSED] 58 VFs
[06:36:26] [PASSED] 59 VFs
[06:36:26] [PASSED] 60 VFs
[06:36:26] [PASSED] 61 VFs
[06:36:26] [PASSED] 62 VFs
[06:36:26] [PASSED] 63 VFs
[06:36:26] ================= [PASSED] fair_doorbells ==================
[06:36:26] ======================== fair_ggtt  ========================
[06:36:26] [PASSED] 1 VF
[06:36:26] [PASSED] 2 VFs
[06:36:26] [PASSED] 3 VFs
[06:36:26] [PASSED] 4 VFs
[06:36:26] [PASSED] 5 VFs
[06:36:26] [PASSED] 6 VFs
[06:36:26] [PASSED] 7 VFs
[06:36:26] [PASSED] 8 VFs
[06:36:26] [PASSED] 9 VFs
[06:36:26] [PASSED] 10 VFs
[06:36:26] [PASSED] 11 VFs
[06:36:26] [PASSED] 12 VFs
[06:36:26] [PASSED] 13 VFs
[06:36:26] [PASSED] 14 VFs
[06:36:26] [PASSED] 15 VFs
[06:36:26] [PASSED] 16 VFs
[06:36:26] [PASSED] 17 VFs
[06:36:26] [PASSED] 18 VFs
[06:36:26] [PASSED] 19 VFs
[06:36:26] [PASSED] 20 VFs
[06:36:26] [PASSED] 21 VFs
[06:36:26] [PASSED] 22 VFs
[06:36:26] [PASSED] 23 VFs
[06:36:26] [PASSED] 24 VFs
[06:36:26] [PASSED] 25 VFs
[06:36:26] [PASSED] 26 VFs
[06:36:26] [PASSED] 27 VFs
[06:36:26] [PASSED] 28 VFs
[06:36:26] [PASSED] 29 VFs
[06:36:26] [PASSED] 30 VFs
[06:36:26] [PASSED] 31 VFs
[06:36:26] [PASSED] 32 VFs
[06:36:26] [PASSED] 33 VFs
[06:36:26] [PASSED] 34 VFs
[06:36:26] [PASSED] 35 VFs
[06:36:26] [PASSED] 36 VFs
[06:36:26] [PASSED] 37 VFs
[06:36:26] [PASSED] 38 VFs
[06:36:26] [PASSED] 39 VFs
[06:36:26] [PASSED] 40 VFs
[06:36:26] [PASSED] 41 VFs
[06:36:26] [PASSED] 42 VFs
[06:36:26] [PASSED] 43 VFs
[06:36:26] [PASSED] 44 VFs
[06:36:26] [PASSED] 45 VFs
[06:36:26] [PASSED] 46 VFs
[06:36:26] [PASSED] 47 VFs
[06:36:26] [PASSED] 48 VFs
[06:36:26] [PASSED] 49 VFs
[06:36:26] [PASSED] 50 VFs
[06:36:26] [PASSED] 51 VFs
[06:36:26] [PASSED] 52 VFs
[06:36:26] [PASSED] 53 VFs
[06:36:26] [PASSED] 54 VFs
[06:36:26] [PASSED] 55 VFs
[06:36:26] [PASSED] 56 VFs
[06:36:26] [PASSED] 57 VFs
[06:36:26] [PASSED] 58 VFs
[06:36:26] [PASSED] 59 VFs
[06:36:26] [PASSED] 60 VFs
[06:36:26] [PASSED] 61 VFs
[06:36:26] [PASSED] 62 VFs
[06:36:26] [PASSED] 63 VFs
[06:36:26] ==================== [PASSED] fair_ggtt ====================
[06:36:26] ======================== fair_vram  ========================
[06:36:26] [PASSED] 1 VF
[06:36:26] [PASSED] 2 VFs
[06:36:26] [PASSED] 3 VFs
[06:36:26] [PASSED] 4 VFs
[06:36:26] [PASSED] 5 VFs
[06:36:26] [PASSED] 6 VFs
[06:36:26] [PASSED] 7 VFs
[06:36:26] [PASSED] 8 VFs
[06:36:26] [PASSED] 9 VFs
[06:36:26] [PASSED] 10 VFs
[06:36:26] [PASSED] 11 VFs
[06:36:26] [PASSED] 12 VFs
[06:36:26] [PASSED] 13 VFs
[06:36:26] [PASSED] 14 VFs
[06:36:26] [PASSED] 15 VFs
[06:36:26] [PASSED] 16 VFs
[06:36:26] [PASSED] 17 VFs
[06:36:26] [PASSED] 18 VFs
[06:36:26] [PASSED] 19 VFs
[06:36:26] [PASSED] 20 VFs
[06:36:26] [PASSED] 21 VFs
[06:36:26] [PASSED] 22 VFs
[06:36:26] [PASSED] 23 VFs
[06:36:26] [PASSED] 24 VFs
[06:36:26] [PASSED] 25 VFs
[06:36:26] [PASSED] 26 VFs
[06:36:26] [PASSED] 27 VFs
[06:36:26] [PASSED] 28 VFs
[06:36:26] [PASSED] 29 VFs
[06:36:26] [PASSED] 30 VFs
[06:36:26] [PASSED] 31 VFs
[06:36:26] [PASSED] 32 VFs
[06:36:26] [PASSED] 33 VFs
[06:36:26] [PASSED] 34 VFs
[06:36:26] [PASSED] 35 VFs
[06:36:26] [PASSED] 36 VFs
[06:36:26] [PASSED] 37 VFs
[06:36:26] [PASSED] 38 VFs
[06:36:26] [PASSED] 39 VFs
[06:36:26] [PASSED] 40 VFs
[06:36:26] [PASSED] 41 VFs
[06:36:26] [PASSED] 42 VFs
[06:36:26] [PASSED] 43 VFs
[06:36:26] [PASSED] 44 VFs
[06:36:26] [PASSED] 45 VFs
[06:36:26] [PASSED] 46 VFs
[06:36:26] [PASSED] 47 VFs
[06:36:26] [PASSED] 48 VFs
[06:36:26] [PASSED] 49 VFs
[06:36:26] [PASSED] 50 VFs
[06:36:26] [PASSED] 51 VFs
[06:36:26] [PASSED] 52 VFs
[06:36:26] [PASSED] 53 VFs
[06:36:26] [PASSED] 54 VFs
[06:36:26] [PASSED] 55 VFs
[06:36:26] [PASSED] 56 VFs
[06:36:26] [PASSED] 57 VFs
[06:36:26] [PASSED] 58 VFs
[06:36:26] [PASSED] 59 VFs
[06:36:26] [PASSED] 60 VFs
[06:36:26] [PASSED] 61 VFs
[06:36:26] [PASSED] 62 VFs
[06:36:26] [PASSED] 63 VFs
[06:36:26] ==================== [PASSED] fair_vram ====================
[06:36:26] ================== [PASSED] pf_gt_config ===================
[06:36:26] ===================== lmtt (1 subtest) =====================
[06:36:26] ======================== test_ops  =========================
[06:36:26] [PASSED] 2-level
[06:36:26] [PASSED] multi-level
[06:36:26] ==================== [PASSED] test_ops =====================
[06:36:26] ====================== [PASSED] lmtt =======================
[06:36:26] ================= sriov_packet (1 subtest) =================
[06:36:26] [PASSED] test_descriptor_init
[06:36:26] ================== [PASSED] sriov_packet ===================
[06:36:26] ================= pf_service (11 subtests) =================
[06:36:26] [PASSED] pf_negotiate_any
[06:36:26] [PASSED] pf_negotiate_base_match
[06:36:26] [PASSED] pf_negotiate_base_newer
[06:36:26] [PASSED] pf_negotiate_base_next
[06:36:26] [SKIPPED] pf_negotiate_base_older (no older minor)
[06:36:26] [PASSED] pf_negotiate_base_prev
[06:36:26] [PASSED] pf_negotiate_latest_match
[06:36:26] [PASSED] pf_negotiate_latest_newer
[06:36:26] [PASSED] pf_negotiate_latest_next
[06:36:26] [SKIPPED] pf_negotiate_latest_older (no older minor)
[06:36:26] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[06:36:26] =================== [PASSED] pf_service ====================
[06:36:26] ================= xe_guc_g2g (2 subtests) ==================
[06:36:26] ============== xe_live_guc_g2g_kunit_default  ==============
[06:36:26] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[06:36:26] ============== xe_live_guc_g2g_kunit_allmem  ===============
[06:36:26] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[06:36:26] =================== [SKIPPED] xe_guc_g2g ===================
[06:36:26] =================== xe_mocs (2 subtests) ===================
[06:36:26] ================ xe_live_mocs_kernel_kunit  ================
[06:36:26] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[06:36:26] ================ xe_live_mocs_reset_kunit  =================
[06:36:26] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[06:36:26] ==================== [SKIPPED] xe_mocs =====================
[06:36:26] ================= xe_migrate (3 subtests) ==================
[06:36:26] ================= xe_migrate_sanity_kunit  =================
[06:36:26] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[06:36:26] ================== xe_validate_ccs_kunit  ==================
[06:36:26] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[06:36:26] ============= xe_migrate_access_memory_kunit  ==============
[06:36:26] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[06:36:26] =================== [SKIPPED] xe_migrate ===================
[06:36:26] ================== xe_dma_buf (1 subtest) ==================
[06:36:26] ==================== xe_dma_buf_kunit  =====================
[06:36:26] ================ [SKIPPED] xe_dma_buf_kunit ================
[06:36:26] =================== [SKIPPED] xe_dma_buf ===================
[06:36:26] ================= xe_bo_shrink (1 subtest) =================
[06:36:26] =================== xe_bo_shrink_kunit  ====================
[06:36:26] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[06:36:26] ================== [SKIPPED] xe_bo_shrink ==================
[06:36:26] ==================== xe_bo (2 subtests) ====================
[06:36:26] ================== xe_ccs_migrate_kunit  ===================
[06:36:26] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[06:36:26] ==================== xe_bo_evict_kunit  ====================
[06:36:26] =============== [SKIPPED] xe_bo_evict_kunit ================
[06:36:26] ===================== [SKIPPED] xe_bo ======================
[06:36:26] =================== xe_any (9 subtests) ====================
[06:36:26] [PASSED] test_to_xe
[06:36:26] [PASSED] test_to_dev
[06:36:26] [PASSED] test_to_pdev
[06:36:26] [PASSED] test_to_drm
[06:36:26] [PASSED] test_if_pdev
[06:36:26] [PASSED] test_if_xe
[06:36:26] [PASSED] test_if_tile
[06:36:26] [PASSED] test_if_gt
[06:36:26] [PASSED] test_to_id
[06:36:26] ===================== [PASSED] xe_any ======================
[06:36:26] ==================== args (13 subtests) ====================
[06:36:26] [PASSED] count_args_test
[06:36:26] [PASSED] call_args_example
[06:36:26] [PASSED] call_args_test
[06:36:26] [PASSED] drop_first_arg_example
[06:36:26] [PASSED] drop_first_arg_test
[06:36:26] [PASSED] first_arg_example
[06:36:26] [PASSED] first_arg_test
[06:36:26] [PASSED] last_arg_example
[06:36:26] [PASSED] last_arg_test
[06:36:26] [PASSED] pick_arg_example
[06:36:26] [PASSED] if_args_example
[06:36:26] [PASSED] if_args_test
[06:36:26] [PASSED] sep_comma_example
[06:36:26] ====================== [PASSED] args =======================
[06:36:26] =================== xe_pci (3 subtests) ====================
[06:36:26] ==================== check_graphics_ip  ====================
[06:36:26] [PASSED] 12.00 Xe_LP
[06:36:26] [PASSED] 12.10 Xe_LP+
[06:36:26] [PASSED] 12.55 Xe_HPG
[06:36:26] [PASSED] 12.60 Xe_HPC
[06:36:26] [PASSED] 12.70 Xe_LPG
[06:36:26] [PASSED] 12.71 Xe_LPG
[06:36:26] [PASSED] 12.74 Xe_LPG+
[06:36:26] [PASSED] 20.01 Xe2_HPG
[06:36:26] [PASSED] 20.02 Xe2_HPG
[06:36:26] [PASSED] 20.04 Xe2_LPG
[06:36:26] [PASSED] 30.00 Xe3_LPG
[06:36:26] [PASSED] 30.01 Xe3_LPG
[06:36:26] [PASSED] 30.03 Xe3_LPG
[06:36:26] [PASSED] 30.04 Xe3_LPG
[06:36:26] [PASSED] 30.05 Xe3_LPG
[06:36:26] [PASSED] 35.10 Xe3p_LPG
[06:36:26] [PASSED] 35.11 Xe3p_XPC
[06:36:26] ================ [PASSED] check_graphics_ip ================
[06:36:26] ===================== check_media_ip  ======================
[06:36:26] [PASSED] 12.00 Xe_M
[06:36:26] [PASSED] 12.55 Xe_HPM
[06:36:26] [PASSED] 13.00 Xe_LPM+
[06:36:26] [PASSED] 13.01 Xe2_HPM
[06:36:26] [PASSED] 20.00 Xe2_LPM
[06:36:26] [PASSED] 30.00 Xe3_LPM
[06:36:26] [PASSED] 30.02 Xe3_LPM
[06:36:26] [PASSED] 35.00 Xe3p_LPM
[06:36:26] [PASSED] 35.03 Xe3p_HPM
[06:36:26] ================= [PASSED] check_media_ip ==================
[06:36:26] =================== check_platform_desc  ===================
[06:36:26] [PASSED] 0x9A60 (TIGERLAKE)
[06:36:26] [PASSED] 0x9A68 (TIGERLAKE)
[06:36:26] [PASSED] 0x9A70 (TIGERLAKE)
[06:36:26] [PASSED] 0x9A40 (TIGERLAKE)
[06:36:26] [PASSED] 0x9A49 (TIGERLAKE)
[06:36:26] [PASSED] 0x9A59 (TIGERLAKE)
[06:36:26] [PASSED] 0x9A78 (TIGERLAKE)
[06:36:26] [PASSED] 0x9AC0 (TIGERLAKE)
[06:36:26] [PASSED] 0x9AC9 (TIGERLAKE)
[06:36:26] [PASSED] 0x9AD9 (TIGERLAKE)
[06:36:26] [PASSED] 0x9AF8 (TIGERLAKE)
[06:36:26] [PASSED] 0x4C80 (ROCKETLAKE)
[06:36:26] [PASSED] 0x4C8A (ROCKETLAKE)
[06:36:26] [PASSED] 0x4C8B (ROCKETLAKE)
[06:36:26] [PASSED] 0x4C8C (ROCKETLAKE)
[06:36:26] [PASSED] 0x4C90 (ROCKETLAKE)
[06:36:26] [PASSED] 0x4C9A (ROCKETLAKE)
[06:36:26] [PASSED] 0x4680 (ALDERLAKE_S)
[06:36:26] [PASSED] 0x4682 (ALDERLAKE_S)
[06:36:26] [PASSED] 0x4688 (ALDERLAKE_S)
[06:36:26] [PASSED] 0x468A (ALDERLAKE_S)
[06:36:26] [PASSED] 0x468B (ALDERLAKE_S)
[06:36:26] [PASSED] 0x4690 (ALDERLAKE_S)
[06:36:26] [PASSED] 0x4692 (ALDERLAKE_S)
[06:36:26] [PASSED] 0x4693 (ALDERLAKE_S)
[06:36:26] [PASSED] 0x46A0 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46A1 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46A2 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46A3 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46A6 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46A8 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46AA (ALDERLAKE_P)
[06:36:26] [PASSED] 0x462A (ALDERLAKE_P)
[06:36:26] [PASSED] 0x4626 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x4628 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46B0 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46B1 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46B2 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46B3 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46C0 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46C1 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46C2 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46C3 (ALDERLAKE_P)
[06:36:26] [PASSED] 0x46D0 (ALDERLAKE_N)
[06:36:26] [PASSED] 0x46D1 (ALDERLAKE_N)
[06:36:26] [PASSED] 0x46D2 (ALDERLAKE_N)
[06:36:26] [PASSED] 0x46D3 (ALDERLAKE_N)
[06:36:26] [PASSED] 0x46D4 (ALDERLAKE_N)
[06:36:26] [PASSED] 0xA721 (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7A1 (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7A9 (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7AC (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7AD (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA720 (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7A0 (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7A8 (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7AA (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA7AB (ALDERLAKE_P)
[06:36:26] [PASSED] 0xA780 (ALDERLAKE_S)
[06:36:26] [PASSED] 0xA781 (ALDERLAKE_S)
[06:36:26] [PASSED] 0xA782 (ALDERLAKE_S)
[06:36:26] [PASSED] 0xA783 (ALDERLAKE_S)
[06:36:26] [PASSED] 0xA788 (ALDERLAKE_S)
[06:36:26] [PASSED] 0xA789 (ALDERLAKE_S)
[06:36:26] [PASSED] 0xA78A (ALDERLAKE_S)
[06:36:26] [PASSED] 0xA78B (ALDERLAKE_S)
[06:36:26] [PASSED] 0x4905 (DG1)
[06:36:26] [PASSED] 0x4906 (DG1)
[06:36:26] [PASSED] 0x4907 (DG1)
[06:36:26] [PASSED] 0x4908 (DG1)
[06:36:26] [PASSED] 0x4909 (DG1)
[06:36:26] [PASSED] 0x56C0 (DG2)
[06:36:26] [PASSED] 0x56C2 (DG2)
[06:36:26] [PASSED] 0x56C1 (DG2)
[06:36:26] [PASSED] 0x7D51 (METEORLAKE)
[06:36:26] [PASSED] 0x7DD1 (METEORLAKE)
[06:36:26] [PASSED] 0x7D41 (METEORLAKE)
[06:36:26] [PASSED] 0x7D67 (METEORLAKE)
[06:36:26] [PASSED] 0xB640 (METEORLAKE)
[06:36:26] [PASSED] 0x56A0 (DG2)
[06:36:26] [PASSED] 0x56A1 (DG2)
[06:36:26] [PASSED] 0x56A2 (DG2)
[06:36:26] [PASSED] 0x56BE (DG2)
[06:36:26] [PASSED] 0x56BF (DG2)
[06:36:26] [PASSED] 0x5690 (DG2)
[06:36:26] [PASSED] 0x5691 (DG2)
[06:36:26] [PASSED] 0x5692 (DG2)
[06:36:26] [PASSED] 0x56A5 (DG2)
[06:36:26] [PASSED] 0x56A6 (DG2)
[06:36:26] [PASSED] 0x56B0 (DG2)
[06:36:26] [PASSED] 0x56B1 (DG2)
[06:36:26] [PASSED] 0x56BA (DG2)
[06:36:26] [PASSED] 0x56BB (DG2)
[06:36:26] [PASSED] 0x56BC (DG2)
[06:36:26] [PASSED] 0x56BD (DG2)
[06:36:26] [PASSED] 0x5693 (DG2)
[06:36:26] [PASSED] 0x5694 (DG2)
[06:36:26] [PASSED] 0x5695 (DG2)
[06:36:26] [PASSED] 0x56A3 (DG2)
[06:36:26] [PASSED] 0x56A4 (DG2)
[06:36:26] [PASSED] 0x56B2 (DG2)
[06:36:26] [PASSED] 0x56B3 (DG2)
[06:36:26] [PASSED] 0x5696 (DG2)
[06:36:26] [PASSED] 0x5697 (DG2)
[06:36:26] [PASSED] 0xB69 (PVC)
[06:36:26] [PASSED] 0xB6E (PVC)
[06:36:26] [PASSED] 0xBD4 (PVC)
[06:36:26] [PASSED] 0xBD5 (PVC)
[06:36:26] [PASSED] 0xBD6 (PVC)
[06:36:26] [PASSED] 0xBD7 (PVC)
[06:36:26] [PASSED] 0xBD8 (PVC)
[06:36:26] [PASSED] 0xBD9 (PVC)
[06:36:26] [PASSED] 0xBDA (PVC)
[06:36:26] [PASSED] 0xBDB (PVC)
[06:36:26] [PASSED] 0xBE0 (PVC)
[06:36:26] [PASSED] 0xBE1 (PVC)
[06:36:26] [PASSED] 0xBE5 (PVC)
[06:36:26] [PASSED] 0x7D40 (METEORLAKE)
[06:36:26] [PASSED] 0x7D45 (METEORLAKE)
[06:36:26] [PASSED] 0x7D55 (METEORLAKE)
[06:36:26] [PASSED] 0x7D60 (METEORLAKE)
[06:36:26] [PASSED] 0x7DD5 (METEORLAKE)
[06:36:26] [PASSED] 0x6420 (LUNARLAKE)
[06:36:26] [PASSED] 0x64A0 (LUNARLAKE)
[06:36:26] [PASSED] 0x64B0 (LUNARLAKE)
[06:36:26] [PASSED] 0xE202 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE209 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE20B (BATTLEMAGE)
[06:36:26] [PASSED] 0xE20C (BATTLEMAGE)
[06:36:26] [PASSED] 0xE20D (BATTLEMAGE)
[06:36:26] [PASSED] 0xE210 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE211 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE212 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE216 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE220 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE221 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE222 (BATTLEMAGE)
[06:36:26] [PASSED] 0xE223 (BATTLEMAGE)
[06:36:26] [PASSED] 0xB080 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB081 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB082 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB083 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB084 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB085 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB086 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB087 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB08F (PANTHERLAKE)
[06:36:26] [PASSED] 0xB090 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB0A0 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB0A1 (PANTHERLAKE)
[06:36:26] [PASSED] 0xB0B0 (PANTHERLAKE)
[06:36:26] [PASSED] 0xFD80 (PANTHERLAKE)
[06:36:26] [PASSED] 0xFD81 (PANTHERLAKE)
[06:36:26] [PASSED] 0xD740 (NOVALAKE_S)
[06:36:26] [PASSED] 0xD741 (NOVALAKE_S)
[06:36:26] [PASSED] 0xD742 (NOVALAKE_S)
[06:36:26] [PASSED] 0xD743 (NOVALAKE_S)
[06:36:26] [PASSED] 0xD745 (NOVALAKE_S)
[06:36:26] [PASSED] 0xD74A (NOVALAKE_S)
[06:36:26] [PASSED] 0xD74B (NOVALAKE_S)
[06:36:26] [PASSED] 0x674C (CRESCENTISLAND)
[06:36:26] [PASSED] 0x674D (CRESCENTISLAND)
[06:36:26] [PASSED] 0x674E (CRESCENTISLAND)
[06:36:26] [PASSED] 0x674F (CRESCENTISLAND)
[06:36:26] [PASSED] 0x6750 (CRESCENTISLAND)
[06:36:26] [PASSED] 0x6751 (CRESCENTISLAND)
[06:36:26] [PASSED] 0x6752 (CRESCENTISLAND)
[06:36:26] [PASSED] 0x6753 (CRESCENTISLAND)
[06:36:26] [PASSED] 0x6754 (CRESCENTISLAND)
[06:36:26] [PASSED] 0x6755 (CRESCENTISLAND)
[06:36:26] [PASSED] 0x6756 (CRESCENTISLAND)
[06:36:26] [PASSED] 0xD74F (NOVALAKE_P)
[06:36:26] [PASSED] 0xD750 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD751 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD752 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD753 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD754 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD755 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD756 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD757 (NOVALAKE_P)
[06:36:26] [PASSED] 0xD75F (NOVALAKE_P)
[06:36:26] =============== [PASSED] check_platform_desc ===============
[06:36:26] ===================== [PASSED] xe_pci ======================
[06:36:26] ============= xe_rtp_tables_test (5 subtests) ==============
[06:36:26] ================== xe_rtp_table_gt_test  ===================
[06:36:26] [PASSED] gt_was/14011060649
[06:36:26] [PASSED] gt_was/14011059788
[06:36:26] [PASSED] gt_was/14015795083
[06:36:26] [PASSED] gt_was/16021867713
[06:36:26] [PASSED] gt_was/14019449301
[06:36:26] [PASSED] gt_was/16028005424
[06:36:26] [PASSED] gt_was/14026578760
[06:36:26] [PASSED] gt_was/1409420604
[06:36:26] [PASSED] gt_was/1408615072
[06:36:26] [PASSED] gt_was/22010523718
[06:36:26] [PASSED] gt_was/14011006942
[06:36:26] [PASSED] gt_was/14014830051
[06:36:26] [PASSED] gt_was/18018781329
[06:36:26] [PASSED] gt_was/1509235366
[06:36:26] [PASSED] gt_was/18018781329
[06:36:26] [PASSED] gt_was/16016694945
[06:36:26] [PASSED] gt_was/14018575942
[06:36:26] [PASSED] gt_was/22016670082
[06:36:26] [PASSED] gt_was/22016670082
[06:36:26] [PASSED] gt_was/14017421178
[06:36:26] [PASSED] gt_was/16025250150
[06:36:26] [PASSED] gt_was/14021871409
[06:36:26] [PASSED] gt_was/16021865536
[06:36:26] [PASSED] gt_was/14021486841
[06:36:26] [PASSED] gt_was/14025160223
[06:36:26] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[06:36:26] [PASSED] gt_was/14025635424
[06:36:26] [PASSED] gt_was/16028005424
[06:36:26] [PASSED] gt_was/15019958655
[06:36:26] ============== [PASSED] xe_rtp_table_gt_test ===============
[06:36:26] ================== xe_rtp_table_gt_test  ===================
[06:36:26] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[06:36:26] [PASSED] gt_tunings/Tuning: 32B Access Enable
[06:36:26] [PASSED] gt_tunings/Tuning: L3 cache
[06:36:26] [PASSED] gt_tunings/Tuning: L3 cache - media
[06:36:26] [PASSED] gt_tunings/Tuning: Compression Overfetch
[06:36:26] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[06:36:26] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[06:36:26] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[06:36:26] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[06:36:26] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[06:36:26] [PASSED] gt_tunings/Tuning: Stateless compression control
[06:36:26] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[06:36:26] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[06:36:26] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[06:36:26] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[06:36:26] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[06:36:26] ============== [PASSED] xe_rtp_table_gt_test ===============
[06:36:26] ================== xe_rtp_table_oob_test  ==================
[06:36:26] [PASSED] oob_was/1607983814
[06:36:26] [PASSED] oob_was/16010904313
[06:36:26] [PASSED] oob_was/18022495364
[06:36:26] [PASSED] oob_was/22012773006
[06:36:26] [PASSED] oob_was/14014475959
[06:36:26] [PASSED] oob_was/22011391025
[06:36:26] [PASSED] oob_was/22012727170
[06:36:26] [PASSED] oob_was/22012727685
[06:36:26] [PASSED] oob_was/22016596838
[06:36:26] [PASSED] oob_was/18020744125
[06:36:26] [PASSED] oob_was/1409600907
[06:36:26] [PASSED] oob_was/22014953428
[06:36:26] [PASSED] oob_was/16017236439
[06:36:26] [PASSED] oob_was/14019821291
[06:36:26] [PASSED] oob_was/14015076503
[06:36:26] [PASSED] oob_was/22016122933
[06:36:26] [PASSED] oob_was/14018913170
[06:36:26] [PASSED] oob_was/14018094691
[06:36:26] [PASSED] oob_was/18024947630
[06:36:26] [PASSED] oob_was/16022287689
[06:36:26] [PASSED] oob_was/13011645652
[06:36:26] [PASSED] oob_was/14022293748
[06:36:26] [PASSED] oob_was/22019794406
[06:36:26] [PASSED] oob_was/22019338487
[06:36:26] [PASSED] oob_was/16023588340
[06:36:26] [PASSED] oob_was/14019789679
[06:36:26] [PASSED] oob_was/14022866841
[06:36:26] [PASSED] oob_was/16021333562
[06:36:26] [PASSED] oob_was/14016712196
[06:36:26] [PASSED] oob_was/14015568240
[06:36:26] [PASSED] oob_was/18013179988
[06:36:26] [PASSED] oob_was/1508761755
[06:36:26] [PASSED] oob_was/16023105232
[06:36:26] [PASSED] oob_was/16026508708
[06:36:26] [PASSED] oob_was/14020001231
[06:36:26] [PASSED] oob_was/16023683509
[06:36:26] [PASSED] oob_was/14025515070
[06:36:26] [PASSED] oob_was/15015404425_disable
[06:36:26] [PASSED] oob_was/16026007364
[06:36:26] [PASSED] oob_was/14020316580
[06:36:26] [PASSED] oob_was/14025883347
[06:36:26] [PASSED] oob_was/16029380221
[06:36:26] [PASSED] oob_was/22022079272
[06:36:26] [PASSED] oob_was/16029897822
[06:36:26] [PASSED] oob_was/14026539277
[06:36:26] [PASSED] oob_was/14028564128
[06:36:26] [PASSED] oob_was/14027054324
[06:36:26] [PASSED] oob_was/14025941587
[06:36:26] [PASSED] oob_was/16030224309
[06:36:26] [PASSED] oob_was/14028709524
[06:36:26] [PASSED] oob_was/14028250015
[06:36:26] [PASSED] oob_was/16031259911
[06:36:26] [PASSED] oob_was/14028597154
[06:36:26] ============== [PASSED] xe_rtp_table_oob_test ==============
[06:36:26] ================ xe_rtp_table_dev_oob_test  ================
[06:36:26] [PASSED] device_oob_was/22010954014
[06:36:26] [PASSED] device_oob_was/15015404425
[06:36:26] [PASSED] device_oob_was/22019338487_display
[06:36:26] [PASSED] device_oob_was/14022085890
[06:36:26] [PASSED] device_oob_was/14026633728
[06:36:26] [PASSED] device_oob_was/14026746987
[06:36:26] [PASSED] device_oob_was/14026779378
[06:36:26] [PASSED] device_oob_was/14028586678
[06:36:26] [PASSED] device_oob_was/14028434957
[06:36:26] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[06:36:26] ========== xe_rtp_table_missing_upper_bound_test  ==========
[06:36:26] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[06:36:26] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[06:36:26] [PASSED] register_whitelist/1806527549
[06:36:26] [PASSED] register_whitelist/allow_read_ctx_timestamp
[06:36:26] [PASSED] register_whitelist/allow_read_queue_timestamp
[06:36:26] [PASSED] register_whitelist/16014440446
[06:36:26] [PASSED] register_whitelist/16017236439
[06:36:26] [PASSED] register_whitelist/16020183090
[06:36:26] [PASSED] register_whitelist/14024997852
[06:36:26] [PASSED] register_whitelist/14024997852
[06:36:26] [PASSED] register_whitelist/16032579288
[06:36:26] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[06:36:26] =============== [PASSED] xe_rtp_tables_test ================
[06:36:26] =================== xe_rtp (3 subtests) ====================
[06:36:26] =================== xe_rtp_rules_tests  ====================
[06:36:26] [PASSED] no
[06:36:26] [PASSED] yes
[06:36:26] [PASSED] no-and-no
[06:36:26] [PASSED] no-and-yes
[06:36:26] [PASSED] yes-and-no
[06:36:26] [PASSED] yes-and-yes
[06:36:26] [PASSED] no-or-no
[06:36:26] [PASSED] no-or-yes
[06:36:26] [PASSED] yes-or-no
[06:36:26] [PASSED] yes-or-yes
[06:36:26] [PASSED] no-yes-or-yes-no
[06:36:26] [PASSED] no-yes-or-yes-yes
[06:36:26] [PASSED] yes-yes-or-no-yes
[06:36:26] [PASSED] yes-yes-or-yes-yes
[06:36:26] [PASSED] no-no-or-yes-or-no
[06:36:26] [PASSED] or
[06:36:26] [PASSED] or-yes
[06:36:26] [PASSED] or-no
[06:36:26] [PASSED] yes-or
[06:36:26] [PASSED] no-or
[06:36:26] [PASSED] no-or-or-yes
[06:36:26] [PASSED] yes-or-or-no
[06:36:26] [PASSED] no-or-or-no
[06:36:26] [PASSED] missing-context-engine-class
[06:36:26] [PASSED] missing-context-engine-class-or-yes
[06:36:26] [PASSED] missing-context-engine-class-or-or-yes
[06:36:26] =============== [PASSED] xe_rtp_rules_tests ================
[06:36:26] =============== xe_rtp_process_to_sr_tests  ================
[06:36:26] [PASSED] coalesce-same-reg
[06:36:26] [PASSED] coalesce-same-reg-literal-and-func
[06:36:26] [PASSED] no-match-no-add
[06:36:26] [PASSED] two-regs-two-entries
[06:36:26] [PASSED] clr-one-set-other
[06:36:26] [PASSED] set-field
[06:36:26] [PASSED] conflict-duplicate
[06:36:26] [PASSED] conflict-not-disjoint
[06:36:26] [PASSED] conflict-not-disjoint-literal-and-func
[06:36:26] [PASSED] conflict-reg-type
[06:36:26] [PASSED] bad-mcr-reg-forced-to-regular
[06:36:26] [PASSED] bad-regular-reg-forced-to-mcr
[06:36:26] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[06:36:26] ================== xe_rtp_process_tests  ===================
[06:36:26] [PASSED] active1
[06:36:26] [PASSED] active2
[06:36:26] [PASSED] active-inactive
[06:36:26] [PASSED] inactive-active
[06:36:26] [PASSED] inactive-active-inactive
[06:36:26] [PASSED] inactive-inactive-inactive
[06:36:26] ============== [PASSED] xe_rtp_process_tests ===============
[06:36:26] ===================== [PASSED] xe_rtp ======================
[06:36:26] ==================== xe_wa (1 subtest) =====================
[06:36:26] ======================== xe_wa_gt  =========================
[06:36:26] [PASSED] TIGERLAKE B0
[06:36:26] [PASSED] DG1 A0
[06:36:26] [PASSED] DG1 B0
[06:36:26] [PASSED] ALDERLAKE_S A0
[06:36:26] [PASSED] ALDERLAKE_S B0
[06:36:26] [PASSED] ALDERLAKE_S C0
[06:36:26] [PASSED] ALDERLAKE_S D0
[06:36:26] [PASSED] ALDERLAKE_P A0
[06:36:26] [PASSED] ALDERLAKE_P B0
[06:36:26] [PASSED] ALDERLAKE_P C0
[06:36:26] [PASSED] ALDERLAKE_S RPLS D0
[06:36:26] [PASSED] ALDERLAKE_P RPLU E0
[06:36:26] [PASSED] DG2 G10 C0
[06:36:26] [PASSED] DG2 G11 B1
[06:36:26] [PASSED] DG2 G12 A1
[06:36:26] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[06:36:26] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[06:36:26] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[06:36:26] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[06:36:26] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[06:36:26] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[06:36:26] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[06:36:26] ==================== [PASSED] xe_wa_gt =====================
[06:36:26] ====================== [PASSED] xe_wa ======================
[06:36:26] ============================================================
[06:36:26] Testing complete. Ran 898 tests: passed: 869, skipped: 29
[06:36:26] Elapsed time: 41.732s total, 2.524s configuring, 38.441s building, 0.736s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[06:36:27] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[06:36:29] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[06:36:55] Starting KUnit Kernel (1/1)...
[06:36:55] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[06:36:55] ============ drm_test_pick_cmdline (2 subtests) ============
[06:36:55] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[06:36:55] =============== drm_test_pick_cmdline_named  ===============
[06:36:55] [PASSED] NTSC
[06:36:55] [PASSED] NTSC-J
[06:36:55] [PASSED] PAL
[06:36:55] [PASSED] PAL-M
[06:36:55] =========== [PASSED] drm_test_pick_cmdline_named ===========
[06:36:55] ============== [PASSED] drm_test_pick_cmdline ==============
[06:36:55] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[06:36:55] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[06:36:55] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[06:36:55] =========== drm_validate_clone_mode (2 subtests) ===========
[06:36:55] ============== drm_test_check_in_clone_mode  ===============
[06:36:55] [PASSED] in_clone_mode
[06:36:55] [PASSED] not_in_clone_mode
[06:36:55] ========== [PASSED] drm_test_check_in_clone_mode ===========
[06:36:55] =============== drm_test_check_valid_clones  ===============
[06:36:55] [PASSED] not_in_clone_mode
[06:36:55] [PASSED] valid_clone
[06:36:55] [PASSED] invalid_clone
[06:36:55] =========== [PASSED] drm_test_check_valid_clones ===========
[06:36:55] ============= [PASSED] drm_validate_clone_mode =============
[06:36:55] ============= drm_validate_modeset (1 subtest) =============
[06:36:55] [PASSED] drm_test_check_connector_changed_modeset
[06:36:55] ============== [PASSED] drm_validate_modeset ===============
[06:36:55] ====== drm_test_bridge_get_current_state (1 subtest) =======
[06:36:55] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[06:36:55] ======== [PASSED] drm_test_bridge_get_current_state ========
[06:36:55] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[06:36:55] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[06:36:55] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[06:36:55] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[06:36:55] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[06:36:55] ============== drm_bridge_alloc (2 subtests) ===============
[06:36:55] [PASSED] drm_test_drm_bridge_alloc_basic
[06:36:55] [PASSED] drm_test_drm_bridge_alloc_get_put
[06:36:55] ================ [PASSED] drm_bridge_alloc =================
[06:36:55] ============= drm_bridge_bus_fmt (5 subtests) ==============
[06:36:55] [PASSED] drm_test_bridge_rgb_yuv_rgb
[06:36:55] [PASSED] drm_test_bridge_must_convert_to_yuv444
[06:36:55] [PASSED] drm_test_bridge_hdmi_auto_rgb
[06:36:55] [PASSED] drm_test_bridge_auto_first
[06:36:55] [PASSED] drm_test_bridge_rgb_yuv_no_path
[06:36:55] =============== [PASSED] drm_bridge_bus_fmt ================
[06:36:55] ============= drm_cmdline_parser (40 subtests) =============
[06:36:55] [PASSED] drm_test_cmdline_force_d_only
[06:36:55] [PASSED] drm_test_cmdline_force_D_only_dvi
[06:36:55] [PASSED] drm_test_cmdline_force_D_only_hdmi
[06:36:55] [PASSED] drm_test_cmdline_force_D_only_not_digital
[06:36:55] [PASSED] drm_test_cmdline_force_e_only
[06:36:55] [PASSED] drm_test_cmdline_res
[06:36:55] [PASSED] drm_test_cmdline_res_vesa
[06:36:55] [PASSED] drm_test_cmdline_res_vesa_rblank
[06:36:55] [PASSED] drm_test_cmdline_res_rblank
[06:36:55] [PASSED] drm_test_cmdline_res_bpp
[06:36:55] [PASSED] drm_test_cmdline_res_refresh
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[06:36:55] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[06:36:55] [PASSED] drm_test_cmdline_res_margins_force_on
[06:36:55] [PASSED] drm_test_cmdline_res_vesa_margins
[06:36:55] [PASSED] drm_test_cmdline_name
[06:36:55] [PASSED] drm_test_cmdline_name_bpp
[06:36:55] [PASSED] drm_test_cmdline_name_option
[06:36:55] [PASSED] drm_test_cmdline_name_bpp_option
[06:36:55] [PASSED] drm_test_cmdline_rotate_0
[06:36:55] [PASSED] drm_test_cmdline_rotate_90
[06:36:55] [PASSED] drm_test_cmdline_rotate_180
[06:36:55] [PASSED] drm_test_cmdline_rotate_270
[06:36:55] [PASSED] drm_test_cmdline_hmirror
[06:36:55] [PASSED] drm_test_cmdline_vmirror
[06:36:55] [PASSED] drm_test_cmdline_margin_options
[06:36:55] [PASSED] drm_test_cmdline_multiple_options
[06:36:55] [PASSED] drm_test_cmdline_bpp_extra_and_option
[06:36:55] [PASSED] drm_test_cmdline_extra_and_option
[06:36:55] [PASSED] drm_test_cmdline_freestanding_options
[06:36:55] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[06:36:55] [PASSED] drm_test_cmdline_panel_orientation
[06:36:55] ================ drm_test_cmdline_invalid  =================
[06:36:55] [PASSED] margin_only
[06:36:55] [PASSED] interlace_only
[06:36:55] [PASSED] res_missing_x
[06:36:55] [PASSED] res_missing_y
[06:36:55] [PASSED] res_bad_y
[06:36:55] [PASSED] res_missing_y_bpp
[06:36:55] [PASSED] res_bad_bpp
[06:36:55] [PASSED] res_bad_refresh
[06:36:55] [PASSED] res_bpp_refresh_force_on_off
[06:36:55] [PASSED] res_invalid_mode
[06:36:55] [PASSED] res_bpp_wrong_place_mode
[06:36:55] [PASSED] name_bpp_refresh
[06:36:55] [PASSED] name_refresh
[06:36:55] [PASSED] name_refresh_wrong_mode
[06:36:55] [PASSED] name_refresh_invalid_mode
[06:36:55] [PASSED] rotate_multiple
[06:36:55] [PASSED] rotate_invalid_val
[06:36:55] [PASSED] rotate_truncated
[06:36:55] [PASSED] invalid_option
[06:36:55] [PASSED] invalid_tv_option
[06:36:55] [PASSED] truncated_tv_option
[06:36:55] ============ [PASSED] drm_test_cmdline_invalid =============
[06:36:55] =============== drm_test_cmdline_tv_options  ===============
[06:36:55] [PASSED] NTSC
[06:36:55] [PASSED] NTSC_443
[06:36:55] [PASSED] NTSC_J
[06:36:55] [PASSED] PAL
[06:36:55] [PASSED] PAL_M
[06:36:55] [PASSED] PAL_N
[06:36:55] [PASSED] SECAM
[06:36:55] [PASSED] MONO_525
[06:36:55] [PASSED] MONO_625
[06:36:55] =========== [PASSED] drm_test_cmdline_tv_options ===========
[06:36:55] =============== [PASSED] drm_cmdline_parser ================
[06:36:55] ========== drmm_connector_hdmi_init (20 subtests) ==========
[06:36:55] [PASSED] drm_test_connector_hdmi_init_valid
[06:36:55] [PASSED] drm_test_connector_hdmi_init_bpc_8
[06:36:55] [PASSED] drm_test_connector_hdmi_init_bpc_10
[06:36:55] [PASSED] drm_test_connector_hdmi_init_bpc_12
[06:36:55] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[06:36:55] [PASSED] drm_test_connector_hdmi_init_bpc_null
[06:36:55] [PASSED] drm_test_connector_hdmi_init_formats_empty
[06:36:55] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[06:36:55] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[06:36:55] [PASSED] supported_formats=0x9 yuv420_allowed=1
[06:36:55] [PASSED] supported_formats=0x9 yuv420_allowed=0
[06:36:55] [PASSED] supported_formats=0x5 yuv420_allowed=1
[06:36:55] [PASSED] supported_formats=0x5 yuv420_allowed=0
[06:36:55] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[06:36:55] [PASSED] drm_test_connector_hdmi_init_null_ddc
[06:36:55] [PASSED] drm_test_connector_hdmi_init_null_product
[06:36:55] [PASSED] drm_test_connector_hdmi_init_null_vendor
[06:36:55] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[06:36:55] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[06:36:55] [PASSED] drm_test_connector_hdmi_init_product_valid
[06:36:55] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[06:36:55] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[06:36:55] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[06:36:55] ========= drm_test_connector_hdmi_init_type_valid  =========
[06:36:55] [PASSED] HDMI-A
[06:36:55] [PASSED] HDMI-B
[06:36:55] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[06:36:55] ======== drm_test_connector_hdmi_init_type_invalid  ========
[06:36:55] [PASSED] Unknown
[06:36:55] [PASSED] VGA
[06:36:55] [PASSED] DVI-I
[06:36:55] [PASSED] DVI-D
[06:36:55] [PASSED] DVI-A
[06:36:55] [PASSED] Composite
[06:36:55] [PASSED] SVIDEO
[06:36:55] [PASSED] LVDS
[06:36:55] [PASSED] Component
[06:36:55] [PASSED] DIN
[06:36:55] [PASSED] DP
[06:36:55] [PASSED] TV
[06:36:55] [PASSED] eDP
[06:36:55] [PASSED] Virtual
[06:36:55] [PASSED] DSI
[06:36:55] [PASSED] DPI
[06:36:55] [PASSED] Writeback
[06:36:55] [PASSED] SPI
[06:36:55] [PASSED] USB
[06:36:55] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[06:36:55] ============ [PASSED] drmm_connector_hdmi_init =============
[06:36:55] ============= drmm_connector_init (3 subtests) =============
[06:36:55] [PASSED] drm_test_drmm_connector_init
[06:36:55] [PASSED] drm_test_drmm_connector_init_null_ddc
[06:36:55] ========= drm_test_drmm_connector_init_type_valid  =========
[06:36:55] [PASSED] Unknown
[06:36:55] [PASSED] VGA
[06:36:55] [PASSED] DVI-I
[06:36:55] [PASSED] DVI-D
[06:36:55] [PASSED] DVI-A
[06:36:55] [PASSED] Composite
[06:36:55] [PASSED] SVIDEO
[06:36:55] [PASSED] LVDS
[06:36:55] [PASSED] Component
[06:36:55] [PASSED] DIN
[06:36:55] [PASSED] DP
[06:36:55] [PASSED] HDMI-A
[06:36:55] [PASSED] HDMI-B
[06:36:55] [PASSED] TV
[06:36:55] [PASSED] eDP
[06:36:55] [PASSED] Virtual
[06:36:55] [PASSED] DSI
[06:36:55] [PASSED] DPI
[06:36:55] [PASSED] Writeback
[06:36:55] [PASSED] SPI
[06:36:55] [PASSED] USB
[06:36:55] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[06:36:55] =============== [PASSED] drmm_connector_init ===============
[06:36:55] ========= drm_connector_dynamic_init (6 subtests) ==========
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_init
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_init_properties
[06:36:55] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[06:36:55] [PASSED] Unknown
[06:36:55] [PASSED] VGA
[06:36:55] [PASSED] DVI-I
[06:36:55] [PASSED] DVI-D
[06:36:55] [PASSED] DVI-A
[06:36:55] [PASSED] Composite
[06:36:55] [PASSED] SVIDEO
[06:36:55] [PASSED] LVDS
[06:36:55] [PASSED] Component
[06:36:55] [PASSED] DIN
[06:36:55] [PASSED] DP
[06:36:55] [PASSED] HDMI-A
[06:36:55] [PASSED] HDMI-B
[06:36:55] [PASSED] TV
[06:36:55] [PASSED] eDP
[06:36:55] [PASSED] Virtual
[06:36:55] [PASSED] DSI
[06:36:55] [PASSED] DPI
[06:36:55] [PASSED] Writeback
[06:36:55] [PASSED] SPI
[06:36:55] [PASSED] USB
[06:36:55] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[06:36:55] ======== drm_test_drm_connector_dynamic_init_name  =========
[06:36:55] [PASSED] Unknown
[06:36:55] [PASSED] VGA
[06:36:55] [PASSED] DVI-I
[06:36:55] [PASSED] DVI-D
[06:36:55] [PASSED] DVI-A
[06:36:55] [PASSED] Composite
[06:36:55] [PASSED] SVIDEO
[06:36:55] [PASSED] LVDS
[06:36:55] [PASSED] Component
[06:36:55] [PASSED] DIN
[06:36:55] [PASSED] DP
[06:36:55] [PASSED] HDMI-A
[06:36:55] [PASSED] HDMI-B
[06:36:55] [PASSED] TV
[06:36:55] [PASSED] eDP
[06:36:55] [PASSED] Virtual
[06:36:55] [PASSED] DSI
[06:36:55] [PASSED] DPI
[06:36:55] [PASSED] Writeback
[06:36:55] [PASSED] SPI
[06:36:55] [PASSED] USB
[06:36:55] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[06:36:55] =========== [PASSED] drm_connector_dynamic_init ============
[06:36:55] ==== drm_connector_dynamic_register_early (4 subtests) =====
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[06:36:55] ====== [PASSED] drm_connector_dynamic_register_early =======
[06:36:55] ======= drm_connector_dynamic_register (7 subtests) ========
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[06:36:55] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[06:36:55] ========= [PASSED] drm_connector_dynamic_register ==========
[06:36:55] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[06:36:55] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[06:36:55] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[06:36:55] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[06:36:55] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[06:36:55] ========== drm_test_get_tv_mode_from_name_valid  ===========
[06:36:55] [PASSED] NTSC
[06:36:55] [PASSED] NTSC-443
[06:36:55] [PASSED] NTSC-J
[06:36:55] [PASSED] PAL
[06:36:55] [PASSED] PAL-M
[06:36:55] [PASSED] PAL-N
[06:36:55] [PASSED] SECAM
[06:36:55] [PASSED] Mono
[06:36:55] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[06:36:55] [PASSED] drm_test_get_tv_mode_from_name_truncated
[06:36:55] ============ [PASSED] drm_get_tv_mode_from_name ============
[06:36:55] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[06:36:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[06:36:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[06:36:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[06:36:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[06:36:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[06:36:55] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[06:36:55] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[06:36:55] [PASSED] VIC 96
[06:36:55] [PASSED] VIC 97
[06:36:55] [PASSED] VIC 101
[06:36:55] [PASSED] VIC 102
[06:36:55] [PASSED] VIC 106
[06:36:55] [PASSED] VIC 107
[06:36:55] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[06:36:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[06:36:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[06:36:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[06:36:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[06:36:55] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[06:36:55] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[06:36:55] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[06:36:55] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[06:36:55] [PASSED] Automatic
[06:36:55] [PASSED] Full
[06:36:55] [PASSED] Limited 16:235
[06:36:55] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[06:36:55] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[06:36:55] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[06:36:55] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[06:36:55] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[06:36:55] [PASSED] RGB
[06:36:55] [PASSED] YUV 4:2:0
[06:36:55] [PASSED] YUV 4:2:2
[06:36:55] [PASSED] YUV 4:4:4
[06:36:55] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[06:36:55] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[06:36:55] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[06:36:55] ============= drm_damage_helper (21 subtests) ==============
[06:36:55] [PASSED] drm_test_damage_iter_no_damage
[06:36:55] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[06:36:55] [PASSED] drm_test_damage_iter_no_damage_src_moved
[06:36:55] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[06:36:55] [PASSED] drm_test_damage_iter_no_damage_not_visible
[06:36:55] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[06:36:55] [PASSED] drm_test_damage_iter_no_damage_no_fb
[06:36:55] [PASSED] drm_test_damage_iter_simple_damage
[06:36:55] [PASSED] drm_test_damage_iter_single_damage
[06:36:55] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[06:36:55] [PASSED] drm_test_damage_iter_single_damage_outside_src
[06:36:55] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[06:36:55] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[06:36:55] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[06:36:55] [PASSED] drm_test_damage_iter_single_damage_src_moved
[06:36:55] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[06:36:55] [PASSED] drm_test_damage_iter_damage
[06:36:55] [PASSED] drm_test_damage_iter_damage_one_intersect
[06:36:55] [PASSED] drm_test_damage_iter_damage_one_outside
[06:36:55] [PASSED] drm_test_damage_iter_damage_src_moved
[06:36:55] [PASSED] drm_test_damage_iter_damage_not_visible
[06:36:55] ================ [PASSED] drm_damage_helper ================
[06:36:55] ============== drm_dp_mst_helper (3 subtests) ==============
[06:36:55] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[06:36:55] [PASSED] Clock 154000 BPP 30 DSC disabled
[06:36:55] [PASSED] Clock 234000 BPP 30 DSC disabled
[06:36:55] [PASSED] Clock 297000 BPP 24 DSC disabled
[06:36:55] [PASSED] Clock 332880 BPP 24 DSC enabled
[06:36:55] [PASSED] Clock 324540 BPP 24 DSC enabled
[06:36:55] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[06:36:55] ============== drm_test_dp_mst_calc_pbn_div  ===============
[06:36:55] [PASSED] Link rate 2000000 lane count 4
[06:36:55] [PASSED] Link rate 2000000 lane count 2
[06:36:55] [PASSED] Link rate 2000000 lane count 1
[06:36:55] [PASSED] Link rate 1350000 lane count 4
[06:36:55] [PASSED] Link rate 1350000 lane count 2
[06:36:55] [PASSED] Link rate 1350000 lane count 1
[06:36:55] [PASSED] Link rate 1000000 lane count 4
[06:36:55] [PASSED] Link rate 1000000 lane count 2
[06:36:55] [PASSED] Link rate 1000000 lane count 1
[06:36:55] [PASSED] Link rate 810000 lane count 4
[06:36:55] [PASSED] Link rate 810000 lane count 2
[06:36:55] [PASSED] Link rate 810000 lane count 1
[06:36:55] [PASSED] Link rate 540000 lane count 4
[06:36:55] [PASSED] Link rate 540000 lane count 2
[06:36:55] [PASSED] Link rate 540000 lane count 1
[06:36:55] [PASSED] Link rate 270000 lane count 4
[06:36:55] [PASSED] Link rate 270000 lane count 2
[06:36:55] [PASSED] Link rate 270000 lane count 1
[06:36:55] [PASSED] Link rate 162000 lane count 4
[06:36:55] [PASSED] Link rate 162000 lane count 2
[06:36:55] [PASSED] Link rate 162000 lane count 1
[06:36:55] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[06:36:55] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[06:36:55] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[06:36:55] [PASSED] DP_POWER_UP_PHY with port number
[06:36:55] [PASSED] DP_POWER_DOWN_PHY with port number
[06:36:55] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[06:36:55] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[06:36:55] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[06:36:55] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[06:36:55] [PASSED] DP_QUERY_PAYLOAD with port number
[06:36:55] [PASSED] DP_QUERY_PAYLOAD with VCPI
[06:36:55] [PASSED] DP_REMOTE_DPCD_READ with port number
[06:36:55] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[06:36:55] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[06:36:55] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[06:36:55] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[06:36:55] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[06:36:55] [PASSED] DP_REMOTE_I2C_READ with port number
[06:36:55] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[06:36:55] [PASSED] DP_REMOTE_I2C_READ with transactions array
[06:36:55] [PASSED] DP_REMOTE_I2C_WRITE with port number
[06:36:55] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[06:36:55] [PASSED] DP_REMOTE_I2C_WRITE with data array
[06:36:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[06:36:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[06:36:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[06:36:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[06:36:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[06:36:55] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[06:36:55] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[06:36:55] ================ [PASSED] drm_dp_mst_helper ================
[06:36:55] ================== drm_exec (7 subtests) ===================
[06:36:55] [PASSED] sanitycheck
[06:36:55] [PASSED] test_lock
[06:36:55] [PASSED] test_lock_unlock
[06:36:55] [PASSED] test_duplicates
[06:36:55] [PASSED] test_prepare
[06:36:55] [PASSED] test_prepare_array
[06:36:55] [PASSED] test_multiple_loops
[06:36:55] ==================== [PASSED] drm_exec =====================
[06:36:55] =========== drm_format_helper_test (17 subtests) ===========
[06:36:55] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[06:36:55] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[06:36:55] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[06:36:55] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[06:36:55] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[06:36:55] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[06:36:55] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[06:36:55] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[06:36:55] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[06:36:55] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[06:36:55] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[06:36:55] ============== drm_test_fb_xrgb8888_to_mono  ===============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[06:36:55] ==================== drm_test_fb_swab  =====================
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ================ [PASSED] drm_test_fb_swab =================
[06:36:55] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[06:36:55] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[06:36:55] [PASSED] single_pixel_source_buffer
[06:36:55] [PASSED] single_pixel_clip_rectangle
[06:36:55] [PASSED] well_known_colors
[06:36:55] [PASSED] destination_pitch
[06:36:55] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[06:36:55] ================= drm_test_fb_clip_offset  =================
[06:36:55] [PASSED] pass through
[06:36:55] [PASSED] horizontal offset
[06:36:55] [PASSED] vertical offset
[06:36:55] [PASSED] horizontal and vertical offset
[06:36:55] [PASSED] horizontal offset (custom pitch)
[06:36:55] [PASSED] vertical offset (custom pitch)
[06:36:55] [PASSED] horizontal and vertical offset (custom pitch)
[06:36:55] ============= [PASSED] drm_test_fb_clip_offset =============
[06:36:55] =================== drm_test_fb_memcpy  ====================
[06:36:55] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[06:36:55] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[06:36:55] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[06:36:55] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[06:36:55] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[06:36:55] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[06:36:55] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[06:36:55] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[06:36:55] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[06:36:55] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[06:36:55] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[06:36:55] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[06:36:55] =============== [PASSED] drm_test_fb_memcpy ================
[06:36:55] ============= [PASSED] drm_format_helper_test ==============
[06:36:55] ================= drm_format (18 subtests) =================
[06:36:55] [PASSED] drm_test_format_block_width_invalid
[06:36:55] [PASSED] drm_test_format_block_width_one_plane
[06:36:55] [PASSED] drm_test_format_block_width_two_plane
[06:36:55] [PASSED] drm_test_format_block_width_three_plane
[06:36:55] [PASSED] drm_test_format_block_width_tiled
[06:36:55] [PASSED] drm_test_format_block_height_invalid
[06:36:55] [PASSED] drm_test_format_block_height_one_plane
[06:36:55] [PASSED] drm_test_format_block_height_two_plane
[06:36:55] [PASSED] drm_test_format_block_height_three_plane
[06:36:55] [PASSED] drm_test_format_block_height_tiled
[06:36:55] [PASSED] drm_test_format_min_pitch_invalid
[06:36:55] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[06:36:55] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[06:36:55] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[06:36:55] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[06:36:55] [PASSED] drm_test_format_min_pitch_two_plane
[06:36:55] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[06:36:55] [PASSED] drm_test_format_min_pitch_tiled
[06:36:55] =================== [PASSED] drm_format ====================
[06:36:55] ============== drm_framebuffer (10 subtests) ===============
[06:36:55] ========== drm_test_framebuffer_check_src_coords  ==========
[06:36:55] [PASSED] Success: source fits into fb
[06:36:55] [PASSED] Fail: overflowing fb with x-axis coordinate
[06:36:55] [PASSED] Fail: overflowing fb with y-axis coordinate
[06:36:55] [PASSED] Fail: overflowing fb with source width
[06:36:55] [PASSED] Fail: overflowing fb with source height
[06:36:55] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[06:36:55] [PASSED] drm_test_framebuffer_cleanup
[06:36:55] =============== drm_test_framebuffer_create  ===============
[06:36:55] [PASSED] ABGR8888 normal sizes
[06:36:55] [PASSED] ABGR8888 max sizes
[06:36:55] [PASSED] ABGR8888 pitch greater than min required
[06:36:55] [PASSED] ABGR8888 pitch less than min required
[06:36:55] [PASSED] ABGR8888 Invalid width
[06:36:55] [PASSED] ABGR8888 Invalid buffer handle
[06:36:55] [PASSED] No pixel format
[06:36:55] [PASSED] ABGR8888 Width 0
[06:36:55] [PASSED] ABGR8888 Height 0
[06:36:55] [PASSED] ABGR8888 Out of bound height * pitch combination
[06:36:55] [PASSED] ABGR8888 Large buffer offset
[06:36:55] [PASSED] ABGR8888 Buffer offset for inexistent plane
[06:36:55] [PASSED] ABGR8888 Invalid flag
[06:36:55] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[06:36:55] [PASSED] ABGR8888 Valid buffer modifier
[06:36:55] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[06:36:55] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[06:36:55] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[06:36:55] [PASSED] NV12 Normal sizes
[06:36:55] [PASSED] NV12 Max sizes
[06:36:55] [PASSED] NV12 Invalid pitch
[06:36:55] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[06:36:55] [PASSED] NV12 different  modifier per-plane
[06:36:55] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[06:36:55] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[06:36:55] [PASSED] NV12 Modifier for inexistent plane
[06:36:55] [PASSED] NV12 Handle for inexistent plane
[06:36:55] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[06:36:55] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[06:36:55] [PASSED] YVU420 Normal sizes
[06:36:55] [PASSED] YVU420 Max sizes
[06:36:55] [PASSED] YVU420 Invalid pitch
[06:36:55] [PASSED] YVU420 Different pitches
[06:36:55] [PASSED] YVU420 Different buffer offsets/pitches
[06:36:55] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[06:36:55] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[06:36:55] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[06:36:55] [PASSED] YVU420 Valid modifier
[06:36:55] [PASSED] YVU420 Different modifiers per plane
[06:36:55] [PASSED] YVU420 Modifier for inexistent plane
[06:36:55] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[06:36:55] [PASSED] X0L2 Normal sizes
[06:36:55] [PASSED] X0L2 Max sizes
[06:36:55] [PASSED] X0L2 Invalid pitch
[06:36:55] [PASSED] X0L2 Pitch greater than minimum required
[06:36:55] [PASSED] X0L2 Handle for inexistent plane
[06:36:55] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[06:36:55] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[06:36:55] [PASSED] X0L2 Valid modifier
[06:36:55] [PASSED] X0L2 Modifier for inexistent plane
[06:36:55] =========== [PASSED] drm_test_framebuffer_create ===========
[06:36:55] [PASSED] drm_test_framebuffer_free
[06:36:55] [PASSED] drm_test_framebuffer_init
[06:36:55] [PASSED] drm_test_framebuffer_init_bad_format
[06:36:55] [PASSED] drm_test_framebuffer_init_dev_mismatch
[06:36:55] [PASSED] drm_test_framebuffer_lookup
[06:36:55] [PASSED] drm_test_framebuffer_lookup_inexistent
[06:36:55] [PASSED] drm_test_framebuffer_modifiers_not_supported
[06:36:55] ================= [PASSED] drm_framebuffer =================
[06:36:55] ================ drm_gem_shmem (8 subtests) ================
[06:36:55] [PASSED] drm_gem_shmem_test_obj_create
[06:36:55] [PASSED] drm_gem_shmem_test_obj_create_private
[06:36:55] [PASSED] drm_gem_shmem_test_pin_pages
[06:36:55] [PASSED] drm_gem_shmem_test_vmap
[06:36:55] [PASSED] drm_gem_shmem_test_get_sg_table
[06:36:55] [PASSED] drm_gem_shmem_test_get_pages_sgt
[06:36:55] [PASSED] drm_gem_shmem_test_madvise
[06:36:55] [PASSED] drm_gem_shmem_test_purge
[06:36:55] ================== [PASSED] drm_gem_shmem ==================
[06:36:55] === drm_atomic_helper_connector_hdmi_check (29 subtests) ===
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[06:36:55] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[06:36:55] [PASSED] Automatic
[06:36:55] [PASSED] Full
[06:36:55] [PASSED] Limited 16:235
[06:36:55] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[06:36:55] [PASSED] drm_test_check_disable_connector
[06:36:55] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[06:36:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[06:36:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[06:36:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[06:36:55] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[06:36:55] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[06:36:55] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[06:36:55] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[06:36:55] [PASSED] drm_test_check_output_bpc_dvi
[06:36:55] [PASSED] drm_test_check_output_bpc_format_vic_1
[06:36:55] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[06:36:55] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[06:36:55] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[06:36:55] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[06:36:55] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[06:36:55] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[06:36:55] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[06:36:55] ============ drm_test_check_hdmi_color_format  =============
[06:36:55] [PASSED] AUTO -> RGB
[06:36:55] [PASSED] YCBCR422 -> YUV422
[06:36:55] [PASSED] YCBCR420 -> YUV420
[06:36:55] [PASSED] YCBCR444 -> YUV444
[06:36:55] [PASSED] RGB -> RGB
[06:36:55] ======== [PASSED] drm_test_check_hdmi_color_format =========
[06:36:55] ======== drm_test_check_hdmi_color_format_420_only  ========
[06:36:55] [PASSED] RGB should fail
[06:36:55] [PASSED] YUV444 should fail
[06:36:55] [PASSED] YUV422 should fail
[06:36:55] [PASSED] YUV420 should work
[06:36:55] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[06:36:55] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[06:36:55] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[06:36:55] [PASSED] drm_test_check_broadcast_rgb_value
[06:36:55] [PASSED] drm_test_check_bpc_8_value
[06:36:55] [PASSED] drm_test_check_bpc_10_value
[06:36:55] [PASSED] drm_test_check_bpc_12_value
[06:36:55] [PASSED] drm_test_check_format_value
[06:36:55] [PASSED] drm_test_check_tmds_char_value
[06:36:55] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[06:36:55] = drm_atomic_helper_connector_hdmi_mode_valid (7 subtests) =
[06:36:55] [PASSED] drm_test_check_mode_valid
[06:36:55] [PASSED] drm_test_check_mode_valid_reject
[06:36:55] [PASSED] drm_test_check_mode_valid_reject_rate
[06:36:55] [PASSED] drm_test_check_mode_valid_reject_max_clock
[06:36:55] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[06:36:55] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[06:36:55] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[06:36:55] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[06:36:55] = drm_atomic_helper_connector_hdmi_infoframes (5 subtests) =
[06:36:55] [PASSED] drm_test_check_infoframes
[06:36:55] [PASSED] drm_test_check_reject_avi_infoframe
[06:36:55] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[06:36:55] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[06:36:55] [PASSED] drm_test_check_reject_audio_infoframe
[06:36:55] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[06:36:55] ================= drm_managed (2 subtests) =================
[06:36:55] [PASSED] drm_test_managed_release_action
[06:36:55] [PASSED] drm_test_managed_run_action
[06:36:55] =================== [PASSED] drm_managed ===================
[06:36:55] =================== drm_mm (6 subtests) ====================
[06:36:55] [PASSED] drm_test_mm_init
[06:36:55] [PASSED] drm_test_mm_debug
[06:36:55] [PASSED] drm_test_mm_align32
[06:36:55] [PASSED] drm_test_mm_align64
[06:36:55] [PASSED] drm_test_mm_lowest
[06:36:55] [PASSED] drm_test_mm_highest
[06:36:55] ===================== [PASSED] drm_mm ======================
[06:36:55] ============= drm_modes_analog_tv (5 subtests) =============
[06:36:55] [PASSED] drm_test_modes_analog_tv_mono_576i
[06:36:55] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[06:36:55] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[06:36:55] [PASSED] drm_test_modes_analog_tv_pal_576i
[06:36:55] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[06:36:55] =============== [PASSED] drm_modes_analog_tv ===============
[06:36:55] ============== drm_panic_helper (3 subtests) ===============
[06:36:55] ============= drm_test_panic_screen_user_map  ==============
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[06:36:55] ========= [PASSED] drm_test_panic_screen_user_map ==========
[06:36:55] ============= drm_test_panic_screen_user_page  =============
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[06:36:55] ========= [PASSED] drm_test_panic_screen_user_page =========
[06:36:55] ========== drm_test_panic_screen_user_set_pixel  ===========
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[06:36:55] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[06:36:55] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[06:36:55] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[06:36:55] ================ [PASSED] drm_panic_helper =================
[06:36:55] ============== drm_plane_helper (2 subtests) ===============
[06:36:55] =============== drm_test_check_plane_state  ================
[06:36:55] [PASSED] clipping_simple
[06:36:55] [PASSED] clipping_rotate_reflect
[06:36:55] [PASSED] positioning_simple
[06:36:55] [PASSED] upscaling
[06:36:55] [PASSED] downscaling
[06:36:55] [PASSED] rounding1
[06:36:55] [PASSED] rounding2
[06:36:55] [PASSED] rounding3
[06:36:55] [PASSED] rounding4
[06:36:55] =========== [PASSED] drm_test_check_plane_state ============
[06:36:55] =========== drm_test_check_invalid_plane_state  ============
[06:36:55] [PASSED] positioning_invalid
[06:36:55] [PASSED] upscaling_invalid
[06:36:55] [PASSED] downscaling_invalid
[06:36:55] ======= [PASSED] drm_test_check_invalid_plane_state ========
[06:36:55] ================ [PASSED] drm_plane_helper =================
[06:36:55] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[06:36:55] ====== drm_test_connector_helper_tv_get_modes_check  =======
[06:36:55] [PASSED] None
[06:36:55] [PASSED] PAL
[06:36:55] [PASSED] NTSC
[06:36:55] [PASSED] Both, NTSC Default
[06:36:55] [PASSED] Both, PAL Default
[06:36:55] [PASSED] Both, NTSC Default, with PAL on command-line
[06:36:55] [PASSED] Both, PAL Default, with NTSC on command-line
[06:36:55] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[06:36:55] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[06:36:55] ================== drm_rect (10 subtests) ==================
[06:36:55] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[06:36:55] [PASSED] drm_test_rect_clip_scaled_not_clipped
[06:36:55] [PASSED] drm_test_rect_clip_scaled_clipped
[06:36:55] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[06:36:55] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[06:36:55] ================= drm_test_rect_intersect  =================
[06:36:55] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[06:36:55] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[06:36:55] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[06:36:55] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[06:36:55] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[06:36:55] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[06:36:55] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[06:36:55] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[06:36:55] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[06:36:55] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[06:36:55] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[06:36:55] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[06:36:55] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[06:36:55] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[06:36:55] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[06:36:55] ============= [PASSED] drm_test_rect_intersect =============
[06:36:55] ================ drm_test_rect_calc_hscale  ================
[06:36:55] [PASSED] normal use
[06:36:55] [PASSED] out of max range
[06:36:55] [PASSED] out of min range
[06:36:55] [PASSED] zero dst
[06:36:55] [PASSED] negative src
[06:36:55] [PASSED] negative dst
[06:36:55] ============ [PASSED] drm_test_rect_calc_hscale ============
[06:36:55] ================ drm_test_rect_calc_vscale  ================
[06:36:55] [PASSED] normal use
[06:36:55] [PASSED] out of max range
[06:36:55] [PASSED] out of min range
[06:36:55] [PASSED] zero dst
[06:36:55] [PASSED] negative src
[06:36:55] [PASSED] negative dst
[06:36:55] ============ [PASSED] drm_test_rect_calc_vscale ============
[06:36:55] ================== drm_test_rect_rotate  ===================
[06:36:55] [PASSED] reflect-x
[06:36:55] [PASSED] reflect-y
[06:36:55] [PASSED] rotate-0
[06:36:55] [PASSED] rotate-90
[06:36:55] [PASSED] rotate-180
[06:36:55] [PASSED] rotate-270
[06:36:55] ============== [PASSED] drm_test_rect_rotate ===============
[06:36:55] ================ drm_test_rect_rotate_inv  =================
[06:36:55] [PASSED] reflect-x
[06:36:55] [PASSED] reflect-y
[06:36:55] [PASSED] rotate-0
[06:36:55] [PASSED] rotate-90
[06:36:55] [PASSED] rotate-180
[06:36:55] [PASSED] rotate-270
[06:36:55] ============ [PASSED] drm_test_rect_rotate_inv =============
[06:36:55] ==================== [PASSED] drm_rect =====================
[06:36:55] ============ drm_sysfb_modeset_test (1 subtest) ============
[06:36:55] ============ drm_test_sysfb_build_fourcc_list  =============
[06:36:55] [PASSED] no native formats
[06:36:55] [PASSED] XRGB8888 as native format
[06:36:55] [PASSED] remove duplicates
[06:36:55] [PASSED] convert alpha formats
[06:36:55] [PASSED] random formats
[06:36:55] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[06:36:55] ============= [PASSED] drm_sysfb_modeset_test ==============
[06:36:55] ================== drm_fixp (2 subtests) ===================
[06:36:55] [PASSED] drm_test_int2fixp
[06:36:55] [PASSED] drm_test_sm2fixp
[06:36:55] ==================== [PASSED] drm_fixp =====================
[06:36:55] ============================================================
[06:36:55] Testing complete. Ran 668 tests: passed: 668
[06:36:55] Elapsed time: 28.446s total, 2.505s configuring, 25.624s building, 0.295s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[06:36:55] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[06:36:58] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[06:37:08] Starting KUnit Kernel (1/1)...
[06:37:08] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[06:37:08] ================= ttm_device (5 subtests) ==================
[06:37:08] [PASSED] ttm_device_init_basic
[06:37:08] [PASSED] ttm_device_init_multiple
[06:37:08] [PASSED] ttm_device_fini_basic
[06:37:08] [PASSED] ttm_device_init_no_vma_man
[06:37:08] ================== ttm_device_init_pools  ==================
[06:37:08] [PASSED] No DMA allocations, no DMA32 required
[06:37:08] [PASSED] DMA allocations, DMA32 required
[06:37:08] [PASSED] No DMA allocations, DMA32 required
[06:37:08] [PASSED] DMA allocations, no DMA32 required
[06:37:08] ============== [PASSED] ttm_device_init_pools ==============
[06:37:08] =================== [PASSED] ttm_device ====================
[06:37:08] ================== ttm_pool (8 subtests) ===================
[06:37:08] ================== ttm_pool_alloc_basic  ===================
[06:37:08] [PASSED] One page
[06:37:08] [PASSED] More than one page
[06:37:08] [PASSED] Above the allocation limit
[06:37:08] [PASSED] One page, with coherent DMA mappings enabled
[06:37:08] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[06:37:08] ============== [PASSED] ttm_pool_alloc_basic ===============
[06:37:08] ============== ttm_pool_alloc_basic_dma_addr  ==============
[06:37:08] [PASSED] One page
[06:37:08] [PASSED] More than one page
[06:37:08] [PASSED] Above the allocation limit
[06:37:08] [PASSED] One page, with coherent DMA mappings enabled
[06:37:08] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[06:37:08] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[06:37:08] [PASSED] ttm_pool_alloc_order_caching_match
[06:37:08] [PASSED] ttm_pool_alloc_caching_mismatch
[06:37:08] [PASSED] ttm_pool_alloc_order_mismatch
[06:37:08] [PASSED] ttm_pool_free_dma_alloc
[06:37:08] [PASSED] ttm_pool_free_no_dma_alloc
[06:37:08] [PASSED] ttm_pool_fini_basic
[06:37:08] ==================== [PASSED] ttm_pool =====================
[06:37:08] ================ ttm_resource (8 subtests) =================
[06:37:08] ================= ttm_resource_init_basic  =================
[06:37:08] [PASSED] Init resource in TTM_PL_SYSTEM
[06:37:08] [PASSED] Init resource in TTM_PL_VRAM
[06:37:08] [PASSED] Init resource in a private placement
[06:37:08] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[06:37:08] ============= [PASSED] ttm_resource_init_basic =============
[06:37:08] [PASSED] ttm_resource_init_pinned
[06:37:08] [PASSED] ttm_resource_fini_basic
[06:37:08] [PASSED] ttm_resource_manager_init_basic
[06:37:08] [PASSED] ttm_resource_manager_usage_basic
[06:37:08] [PASSED] ttm_resource_manager_set_used_basic
[06:37:08] [PASSED] ttm_sys_man_alloc_basic
[06:37:08] [PASSED] ttm_sys_man_free_basic
[06:37:08] ================== [PASSED] ttm_resource ===================
[06:37:08] =================== ttm_tt (15 subtests) ===================
[06:37:08] ==================== ttm_tt_init_basic  ====================
[06:37:08] [PASSED] Page-aligned size
[06:37:08] [PASSED] Extra pages requested
[06:37:08] ================ [PASSED] ttm_tt_init_basic ================
[06:37:08] [PASSED] ttm_tt_init_misaligned
[06:37:08] [PASSED] ttm_tt_fini_basic
[06:37:08] [PASSED] ttm_tt_fini_sg
[06:37:08] [PASSED] ttm_tt_fini_shmem
[06:37:08] [PASSED] ttm_tt_create_basic
[06:37:08] [PASSED] ttm_tt_create_invalid_bo_type
[06:37:08] [PASSED] ttm_tt_create_ttm_exists
[06:37:08] [PASSED] ttm_tt_create_failed
[06:37:08] [PASSED] ttm_tt_destroy_basic
[06:37:08] [PASSED] ttm_tt_populate_null_ttm
[06:37:08] [PASSED] ttm_tt_populate_populated_ttm
[06:37:08] [PASSED] ttm_tt_unpopulate_basic
[06:37:08] [PASSED] ttm_tt_unpopulate_empty_ttm
[06:37:08] [PASSED] ttm_tt_swapin_basic
[06:37:08] ===================== [PASSED] ttm_tt ======================
[06:37:08] =================== ttm_bo (14 subtests) ===================
[06:37:08] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[06:37:08] [PASSED] Cannot be interrupted and sleeps
[06:37:08] [PASSED] Cannot be interrupted, locks straight away
[06:37:08] [PASSED] Can be interrupted, sleeps
[06:37:08] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[06:37:08] [PASSED] ttm_bo_reserve_locked_no_sleep
[06:37:08] [PASSED] ttm_bo_reserve_no_wait_ticket
[06:37:08] [PASSED] ttm_bo_reserve_double_resv
[06:37:08] [PASSED] ttm_bo_reserve_interrupted
[06:37:08] [PASSED] ttm_bo_reserve_deadlock
[06:37:08] [PASSED] ttm_bo_unreserve_basic
[06:37:08] [PASSED] ttm_bo_unreserve_pinned
[06:37:08] [PASSED] ttm_bo_unreserve_bulk
[06:37:08] [PASSED] ttm_bo_fini_basic
[06:37:08] [PASSED] ttm_bo_fini_shared_resv
[06:37:08] [PASSED] ttm_bo_pin_basic
[06:37:08] [PASSED] ttm_bo_pin_unpin_resource
[06:37:08] [PASSED] ttm_bo_multiple_pin_one_unpin
[06:37:08] ===================== [PASSED] ttm_bo ======================
[06:37:08] ============== ttm_bo_validate (22 subtests) ===============
[06:37:08] ============== ttm_bo_init_reserved_sys_man  ===============
[06:37:08] [PASSED] Buffer object for userspace
[06:37:08] [PASSED] Kernel buffer object
[06:37:08] [PASSED] Shared buffer object
[06:37:08] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[06:37:08] ============== ttm_bo_init_reserved_mock_man  ==============
[06:37:08] [PASSED] Buffer object for userspace
[06:37:08] [PASSED] Kernel buffer object
[06:37:08] [PASSED] Shared buffer object
[06:37:08] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[06:37:08] [PASSED] ttm_bo_init_reserved_resv
[06:37:08] ================== ttm_bo_validate_basic  ==================
[06:37:08] [PASSED] Buffer object for userspace
[06:37:08] [PASSED] Kernel buffer object
[06:37:08] [PASSED] Shared buffer object
[06:37:08] ============== [PASSED] ttm_bo_validate_basic ==============
[06:37:08] [PASSED] ttm_bo_validate_invalid_placement
[06:37:08] ============= ttm_bo_validate_same_placement  ==============
[06:37:08] [PASSED] System manager
[06:37:08] [PASSED] VRAM manager
[06:37:08] ========= [PASSED] ttm_bo_validate_same_placement ==========
[06:37:08] [PASSED] ttm_bo_validate_failed_alloc
[06:37:08] [PASSED] ttm_bo_validate_pinned
[06:37:08] [PASSED] ttm_bo_validate_busy_placement
[06:37:08] ================ ttm_bo_validate_multihop  =================
[06:37:08] [PASSED] Buffer object for userspace
[06:37:08] [PASSED] Kernel buffer object
[06:37:08] [PASSED] Shared buffer object
[06:37:08] ============ [PASSED] ttm_bo_validate_multihop =============
[06:37:08] ========== ttm_bo_validate_no_placement_signaled  ==========
[06:37:08] [PASSED] Buffer object in system domain, no page vector
[06:37:08] [PASSED] Buffer object in system domain with an existing page vector
[06:37:08] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[06:37:08] ======== ttm_bo_validate_no_placement_not_signaled  ========
[06:37:08] [PASSED] Buffer object for userspace
[06:37:08] [PASSED] Kernel buffer object
[06:37:08] [PASSED] Shared buffer object
[06:37:08] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[06:37:08] [PASSED] ttm_bo_validate_move_fence_signaled
[06:37:08] ========= ttm_bo_validate_move_fence_not_signaled  =========
[06:37:08] [PASSED] Waits for GPU
[06:37:08] [PASSED] Tries to lock straight away
[06:37:08] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[06:37:08] [PASSED] ttm_bo_validate_swapout
[06:37:08] [PASSED] ttm_bo_validate_happy_evict
[06:37:08] [PASSED] ttm_bo_validate_all_pinned_evict
[06:37:08] [PASSED] ttm_bo_validate_allowed_only_evict
[06:37:08] [PASSED] ttm_bo_validate_deleted_evict
[06:37:08] [PASSED] ttm_bo_validate_busy_domain_evict
[06:37:08] [PASSED] ttm_bo_validate_evict_gutting
[06:37:08] [PASSED] ttm_bo_validate_recursive_evict
[06:37:08] ================= [PASSED] ttm_bo_validate =================
[06:37:08] ============================================================
[06:37:08] Testing complete. Ran 102 tests: passed: 102
[06:37:08] Elapsed time: 13.041s total, 2.566s configuring, 10.261s building, 0.186s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[06:37:08] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[06:37:11] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[06:37:20] Starting KUnit Kernel (1/1)...
[06:37:20] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[06:37:20] =============== dma-buf-fence (12 subtests) ================
[06:37:20] [PASSED] test_sanitycheck
[06:37:20] [PASSED] test_signaling
[06:37:20] [PASSED] test_add_callback
[06:37:20] [PASSED] test_late_add_callback
[06:37:20] [PASSED] test_rm_callback
[06:37:20] [PASSED] test_late_rm_callback
[06:37:20] [PASSED] test_status
[06:37:20] [PASSED] test_error
[06:37:20] [PASSED] test_wait
[06:37:20] [PASSED] test_wait_timeout
[06:37:20] [PASSED] test_stub
[06:37:20] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[06:37:20] ================== [PASSED] dma-buf-fence ==================
[06:37:20] ============ dma-buf-fence-chain (11 subtests) =============
[06:37:20] [PASSED] test_sanitycheck
[06:37:20] [PASSED] test_find_seqno
[06:37:20] [PASSED] test_find_signaled
[06:37:20] [PASSED] test_find_out_of_order
[06:37:25] [PASSED] test_find_gap
[06:37:25] [PASSED] test_find_race
[06:37:25] [PASSED] test_signal_forward
[06:37:25] [PASSED] test_signal_backward
[06:37:25] [PASSED] test_wait_forward
[06:37:25] [PASSED] test_wait_backward
[06:37:25] [PASSED] test_wait_random
[06:37:25] =============== [PASSED] dma-buf-fence-chain ===============
[06:37:25] ============ dma-buf-fence-unwrap (11 subtests) ============
[06:37:25] [PASSED] test_sanitycheck
[06:37:25] [PASSED] test_unwrap_array
[06:37:25] [PASSED] test_unwrap_chain
[06:37:25] [PASSED] test_unwrap_chain_array
[06:37:25] [PASSED] test_unwrap_merge
[06:37:25] [PASSED] test_unwrap_merge_duplicate
[06:37:25] [PASSED] test_unwrap_merge_seqno
[06:37:25] [PASSED] test_unwrap_merge_order
[06:37:25] [PASSED] test_unwrap_merge_complex
[06:37:25] [PASSED] test_unwrap_merge_complex_seqno
[06:37:25] [PASSED] test_dedup_empty
[06:37:25] ============== [PASSED] dma-buf-fence-unwrap ===============
[06:37:25] ================ dma-buf-resv (5 subtests) =================
[06:37:25] [PASSED] test_sanitycheck
[06:37:25] ===================== test_signaling  ======================
[06:37:25] [PASSED] kernel
[06:37:25] [PASSED] write
[06:37:25] [PASSED] read
[06:37:25] [PASSED] bookkeep
[06:37:25] ================= [PASSED] test_signaling ==================
[06:37:25] ====================== test_for_each  ======================
[06:37:25] [PASSED] kernel
[06:37:25] [PASSED] write
[06:37:25] [PASSED] read
[06:37:25] [PASSED] bookkeep
[06:37:25] ================== [PASSED] test_for_each ==================
[06:37:25] ================= test_for_each_unlocked  ==================
[06:37:25] [PASSED] kernel
[06:37:25] [PASSED] write
[06:37:25] [PASSED] read
[06:37:25] [PASSED] bookkeep
[06:37:25] ============= [PASSED] test_for_each_unlocked ==============
[06:37:25] ===================== test_get_fences  =====================
[06:37:25] [PASSED] kernel
[06:37:25] [PASSED] write
[06:37:25] [PASSED] read
[06:37:25] [PASSED] bookkeep
[06:37:25] ================= [PASSED] test_get_fences =================
[06:37:25] ================== [PASSED] dma-buf-resv ===================
[06:37:25] ============================================================
[06:37:25] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[06:37:25] Elapsed time: 16.670s total, 2.562s configuring, 8.835s building, 5.263s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


