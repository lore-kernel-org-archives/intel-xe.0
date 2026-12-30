Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BE9606A68F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:44:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3173810E501;
	Wed, 30 Dec 2026 09:44:16 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A3EB10E501;
 Wed, 30 Dec 2026 09:44:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/i915/display=3A_Allow_odd_?=
 =?utf-8?q?ypan/ysize_on_semiplanar_when_safe?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arun R Murthy" <arun.r.murthy@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 30 Dec 2026 09:44:14 -0000
Message-ID: <179862385442.72803.9078493041558088507@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
In-Reply-To: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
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

Series: drm/i915/display: Allow odd ypan/ysize on semiplanar when safe
URL   : https://patchwork.freedesktop.org/series/182986/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[09:42:00] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[09:42:05] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[09:42:26] Starting KUnit Kernel (1/1)...
[09:42:26] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[09:42:26] ================= gpu_buddy (15 subtests) ==================
[09:42:26] [PASSED] gpu_test_buddy_alloc_limit
[09:42:26] [PASSED] gpu_test_buddy_alloc_optimistic
[09:42:26] [PASSED] gpu_test_buddy_alloc_pessimistic
[09:42:26] [PASSED] gpu_test_buddy_alloc_pathological
[09:42:26] [PASSED] gpu_test_buddy_alloc_contiguous
[09:42:26] [PASSED] gpu_test_buddy_alloc_clear
[09:42:26] [PASSED] gpu_test_buddy_alloc_range
[09:42:26] [PASSED] gpu_test_buddy_alloc_range_bias
[09:42:26] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[09:42:27] [PASSED] gpu_test_buddy_fragmentation_performance
[09:42:28] [PASSED] gpu_test_buddy_dirty_tracker_performance
[09:42:28] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[09:42:28] [PASSED] gpu_test_buddy_offset_aligned_allocation
[09:42:28] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[09:42:28] [PASSED] gpu_test_buddy_addr_to_block
[09:42:28] ==================== [PASSED] gpu_buddy ====================
[09:42:28] ============================================================
[09:42:28] Testing complete. Ran 15 tests: passed: 15
[09:42:28] Elapsed time: 28.015s total, 5.206s configuring, 20.741s building, 2.018s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[09:42:28] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[09:42:31] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[09:43:09] Starting KUnit Kernel (1/1)...
[09:43:09] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[09:43:09] ================ xe_ggtt_iov (10 subtests) =================
[09:43:09] [PASSED] init_shared_pf
[09:43:09] [PASSED] init_partial_overlap
[09:43:09] [PASSED] alloc_usable_pool_low
[09:43:09] [PASSED] alloc_shareable_pool_high
[09:43:09] [PASSED] alloc_partial_overlap
[09:43:09] [PASSED] alloc_partial_overlap_usable_full
[09:43:09] [PASSED] alloc_partial_overlap_shareable_full
[09:43:09] [PASSED] alloc_shareable_pool_unavailable
[09:43:09] [PASSED] alloc_shareable_pool_oversized
[09:43:09] [PASSED] alloc_shareable_aligned_addr
[09:43:09] =================== [PASSED] xe_ggtt_iov ===================
[09:43:09] =================== xe_ggtt (3 subtests) ===================
[09:43:09] [PASSED] init_native
[09:43:09] [PASSED] alloc_usable_pool_native
[09:43:09] [PASSED] alloc_usable_pool_oversized
[09:43:09] ===================== [PASSED] xe_ggtt =====================
[09:43:09] ================== guc_buf (11 subtests) ===================
[09:43:09] [PASSED] test_smallest
[09:43:09] [PASSED] test_largest
[09:43:09] [PASSED] test_granular
[09:43:09] [PASSED] test_unique
[09:43:09] [PASSED] test_overlap
[09:43:09] [PASSED] test_reusable
[09:43:09] [PASSED] test_too_big
[09:43:09] [PASSED] test_flush
[09:43:09] [PASSED] test_lookup
[09:43:09] [PASSED] test_data
[09:43:09] [PASSED] test_class
[09:43:09] ===================== [PASSED] guc_buf =====================
[09:43:09] =================== guc_dbm (9 subtests) ===================
[09:43:09] [PASSED] test_init_out_of_range
[09:43:09] [PASSED] test_empty
[09:43:09] [PASSED] test_default
[09:43:09] ======================== test_size  ========================
[09:43:09] [PASSED] 4
[09:43:09] [PASSED] 8
[09:43:09] [PASSED] 32
[09:43:09] [PASSED] 256
[09:43:09] ==================== [PASSED] test_size ====================
[09:43:09] ======================= test_reuse  ========================
[09:43:09] [PASSED] 4
[09:43:09] [PASSED] 8
[09:43:09] [PASSED] 32
[09:43:09] [PASSED] 256
[09:43:09] =================== [PASSED] test_reuse ====================
[09:43:09] =================== test_range_overlap  ====================
[09:43:09] [PASSED] 4
[09:43:09] [PASSED] 8
[09:43:09] [PASSED] 32
[09:43:09] [PASSED] 256
[09:43:09] =============== [PASSED] test_range_overlap ================
[09:43:09] =================== test_range_compact  ====================
[09:43:09] [PASSED] 4
[09:43:09] [PASSED] 8
[09:43:09] [PASSED] 32
[09:43:09] [PASSED] 256
[09:43:09] =============== [PASSED] test_range_compact ================
[09:43:09] [PASSED] test_used_usable
[09:43:09] [PASSED] test_release_usable_range
[09:43:09] ===================== [PASSED] guc_dbm =====================
[09:43:09] ================= guc_dbm_pf (15 subtests) =================
[09:43:09] [PASSED] test_init_shared
[09:43:09] ==================== test_range_spare  =====================
[09:43:09] [PASSED] 4
[09:43:09] [PASSED] 8
[09:43:09] [PASSED] 32
[09:43:09] [PASSED] 256
[09:43:09] ================ [PASSED] test_range_spare =================
[09:43:09] [PASSED] test_limits
[09:43:09] [PASSED] test_overlap
[09:43:09] [PASSED] test_overlap_alloc
[09:43:09] [PASSED] test_overlap_release
[09:43:09] [PASSED] test_overlap_partial_init
[09:43:09] [PASSED] test_overlap_partial_shared_range_blocking
[09:43:09] [PASSED] test_used_shareable
[09:43:09] [PASSED] test_used_mixed
[09:43:09] [PASSED] test_release_shareable_range
[09:43:09] [PASSED] test_split_boundaries
[09:43:09] [PASSED] test_shareable_quota
[09:43:09] [PASSED] test_shareable_spare
[09:43:09] [PASSED] test_shareable_spare_fragmented_tail
[09:43:09] =================== [PASSED] guc_dbm_pf ====================
[09:43:09] ================== guc_idm (22 subtests) ===================
[09:43:09] [PASSED] bad_init
[09:43:09] [PASSED] no_init
[09:43:09] [PASSED] init_fini
[09:43:09] [PASSED] check_init_small
[09:43:09] [PASSED] check_init_shared
[09:43:09] [PASSED] check_used
[09:43:10] [PASSED] check_quota
[09:43:10] [PASSED] check_all
[09:43:10] [PASSED] check_limits
[09:43:10] [PASSED] check_overlap
[09:43:10] [PASSED] check_overlap_alloc
[09:43:10] [PASSED] check_overlap_release
[09:43:10] [PASSED] check_overlap_partial_init
[09:43:10] [PASSED] check_overlap_partial_shared_range_blocking
[09:43:10] [PASSED] check_used_usable
[09:43:10] [PASSED] check_used_shareable
[09:43:10] [PASSED] check_used_mixed
[09:43:10] [PASSED] check_release_usable_range
[09:43:10] [PASSED] check_release_shareable_range
[09:43:10] [PASSED] check_split_boundaries
[09:43:10] [PASSED] check_shareable_spare
[09:43:10] [PASSED] check_shareable_spare_fragmented_tail
[09:43:10] ===================== [PASSED] guc_idm =====================
[09:43:10] ============== guc_klv_helpers (14 subtests) ===============
[09:43:10] [PASSED] test_count
[09:43:10] [PASSED] test_print_nested
[09:43:10] [PASSED] test_encode_u32
[09:43:10] [PASSED] test_encode_u64
[09:43:10] [PASSED] test_encode_string
[09:43:10] [PASSED] test_encode_object_raw
[09:43:10] [PASSED] test_encode_object_klv
[09:43:10] [PASSED] test_encode_object_nested
[09:43:10] [PASSED] test_encode_object_basic
[09:43:10] ===================== test_decode_u16  =====================
[09:43:10] [PASSED] empty
[09:43:10] [PASSED] valid
[09:43:10] [PASSED] max
[09:43:10] [PASSED] big
[09:43:10] [PASSED] long
[09:43:10] ================= [PASSED] test_decode_u16 =================
[09:43:10] ===================== test_decode_u32  =====================
[09:43:10] [PASSED] empty
[09:43:10] [PASSED] valid
[09:43:10] [PASSED] max
[09:43:10] [PASSED] long
[09:43:10] ================= [PASSED] test_decode_u32 =================
[09:43:10] ===================== test_decode_u64  =====================
[09:43:10] [PASSED] empty
[09:43:10] [PASSED] short
[09:43:10] [PASSED] valid
[09:43:10] [PASSED] max
[09:43:10] [PASSED] long
[09:43:10] ================= [PASSED] test_decode_u64 =================
[09:43:10] ===================== test_decode_str  =====================
[09:43:10] [PASSED] empty
[09:43:10] [PASSED] one
[09:43:10] [PASSED] one_trash
[09:43:10] [PASSED] two
[09:43:10] [PASSED] two_trash
[09:43:10] [PASSED] three
[09:43:10] [PASSED] dword
[09:43:10] [PASSED] four
[09:43:10] [PASSED] five
[09:43:10] [PASSED] six
[09:43:10] [PASSED] seven
[09:43:10] [PASSED] qword
[09:43:10] ================= [PASSED] test_decode_str =================
[09:43:10] [PASSED] test_print
[09:43:10] ================= [PASSED] guc_klv_helpers =================
[09:43:10] ================== xe_guc_log (1 subtest) ==================
[09:43:10] =================== test_add_crash_dump  ===================
[09:43:10] [PASSED] zero_size
[09:43:10] [PASSED] single_chunk_all_zero
[09:43:10] [PASSED] single_chunk_nonzero
[09:43:10] [PASSED] span_two_chunks_all_zero
[09:43:10] [PASSED] span_two_chunks_nonzero_in_first
[09:43:10] [PASSED] span_two_chunks_nonzero_in_second
[09:43:10] [PASSED] span_three_chunks_nonzero_last_byte
[09:43:10] [PASSED] end_at_snapshot_size_all_zero
[09:43:10] [PASSED] end_at_snapshot_size_nonzero
[09:43:10] =============== [PASSED] test_add_crash_dump ===============
[09:43:10] =================== [PASSED] xe_guc_log ====================
[09:43:10] =================== xe_log (6 subtests) ====================
[09:43:10] [PASSED] demo_cper
[09:43:10] [PASSED] demo_dmesg
[09:43:10] [PASSED] test_cper_null_xe
[09:43:10] ======================= test_dmesg  ========================
[09:43:10] [PASSED] test_fatal
[09:43:10] [PASSED] test_fatal_tile
[09:43:10] [PASSED] test_fatal_gt
[09:43:10] [PASSED] test_fatal_comp
[09:43:10] [PASSED] test_fatal_comp_tile
[09:43:10] [PASSED] test_fatal_comp_gt
[09:43:10] [PASSED] test_fatal_all
[09:43:10] [PASSED] test_recoverable
[09:43:10] [PASSED] test_recoverable_tile
[09:43:10] [PASSED] test_recoverable_gt
[09:43:10] [PASSED] test_recoverable_comp
[09:43:10] [PASSED] test_recoverable_comp_tile
[09:43:10] [PASSED] test_recoverable_comp_gt
[09:43:10] [PASSED] test_recoverable_all
[09:43:10] [PASSED] test_info
[09:43:10] [PASSED] test_info_tile
[09:43:10] [PASSED] test_info_gt
[09:43:10] [PASSED] test_info_err
[09:43:10] [PASSED] test_info_comp
[09:43:10] [PASSED] test_info_comp_tile
[09:43:10] [PASSED] test_info_comp_gt
[09:43:10] [PASSED] test_info_all
[09:43:10] [PASSED] test_hw_fatal
[09:43:10] [PASSED] test_hw_recoverable
[09:43:10] [PASSED] test_hw_corrected
[09:43:10] [PASSED] test_hw_informational
[09:43:10] =================== [PASSED] test_dmesg ====================
[09:43:10] ====================== test_sw_cper  =======================
[09:43:10] [PASSED] sw-fatal-errno
[09:43:10] [PASSED] sw-recoverable-errno
[09:43:10] [PASSED] sw-corrected
[09:43:10] [PASSED] sw-informational
[09:43:10] [PASSED] sw-with-error-class
[09:43:10] ================== [PASSED] test_sw_cper ===================
[09:43:10] ====================== test_invalid  =======================
[09:43:10] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[09:43:10] ================== [SKIPPED] test_invalid ==================
[09:43:10] ===================== [PASSED] xe_log ======================
[09:43:10] =============== xe_ttm_vram_mgr (7 subtests) ===============
[09:43:10] [PASSED] add_zone
[09:43:10] [PASSED] add_zone_top
[09:43:10] [PASSED] add_zone_invalid
[09:43:10] [PASSED] select_zone
[09:43:10] [PASSED] addr_to_zone
[09:43:10] [PASSED] pool_usage
[09:43:10] [PASSED] intersects_compatible
[09:43:10] ================= [PASSED] xe_ttm_vram_mgr =================
[09:43:10] =================== xe_vram (7 subtests) ===================
[09:43:10] [PASSED] general_pool
[09:43:10] [PASSED] kernel_pool_defaults_to_general
[09:43:10] [PASSED] pool_create
[09:43:10] [PASSED] pool_create_invalid
[09:43:10] [PASSED] pool_create_small_bar
[09:43:10] [PASSED] pool_limit
[09:43:10] [PASSED] pool_place
[09:43:10] ===================== [PASSED] xe_vram =====================
[09:43:10] ================== no_relay (3 subtests) ===================
[09:43:10] [PASSED] xe_drops_guc2pf_if_not_ready
[09:43:10] [PASSED] xe_drops_guc2vf_if_not_ready
[09:43:10] [PASSED] xe_rejects_send_if_not_ready
[09:43:10] ==================== [PASSED] no_relay =====================
[09:43:10] ================== pf_relay (14 subtests) ==================
[09:43:10] [PASSED] pf_rejects_guc2pf_too_short
[09:43:10] [PASSED] pf_rejects_guc2pf_too_long
[09:43:10] [PASSED] pf_rejects_guc2pf_no_payload
[09:43:10] [PASSED] pf_fails_no_payload
[09:43:10] [PASSED] pf_fails_bad_origin
[09:43:10] [PASSED] pf_fails_bad_type
[09:43:10] [PASSED] pf_txn_reports_error
[09:43:10] [PASSED] pf_txn_sends_pf2guc
[09:43:10] [PASSED] pf_sends_pf2guc
[09:43:10] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[09:43:10] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[09:43:10] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[09:43:10] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[09:43:10] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[09:43:10] ==================== [PASSED] pf_relay =====================
[09:43:10] ================== vf_relay (3 subtests) ===================
[09:43:10] [PASSED] vf_rejects_guc2vf_too_short
[09:43:10] [PASSED] vf_rejects_guc2vf_too_long
[09:43:10] [PASSED] vf_rejects_guc2vf_no_payload
[09:43:10] ==================== [PASSED] vf_relay =====================
[09:43:10] ================ pf_gt_config (9 subtests) =================
[09:43:10] [PASSED] fair_contexts_1vf
[09:43:10] [PASSED] fair_doorbells_1vf
[09:43:10] [PASSED] fair_ggtt_1vf
[09:43:10] ====================== fair_vram_1vf  ======================
[09:43:10] [PASSED] 3.50 GiB
[09:43:10] [PASSED] 11.5 GiB
[09:43:10] [PASSED] 15.5 GiB
[09:43:10] [PASSED] 31.5 GiB
[09:43:10] [PASSED] 63.5 GiB
[09:43:10] [PASSED] 1.91 GiB
[09:43:10] ================== [PASSED] fair_vram_1vf ==================
[09:43:10] ================ fair_vram_1vf_admin_only  =================
[09:43:10] [PASSED] 3.50 GiB
[09:43:10] [PASSED] 11.5 GiB
[09:43:10] [PASSED] 15.5 GiB
[09:43:10] [PASSED] 31.5 GiB
[09:43:10] [PASSED] 63.5 GiB
[09:43:10] [PASSED] 1.91 GiB
[09:43:10] ============ [PASSED] fair_vram_1vf_admin_only =============
[09:43:10] ====================== fair_contexts  ======================
[09:43:10] [PASSED] 1 VF
[09:43:10] [PASSED] 2 VFs
[09:43:10] [PASSED] 3 VFs
[09:43:10] [PASSED] 4 VFs
[09:43:10] [PASSED] 5 VFs
[09:43:10] [PASSED] 6 VFs
[09:43:10] [PASSED] 7 VFs
[09:43:10] [PASSED] 8 VFs
[09:43:10] [PASSED] 9 VFs
[09:43:10] [PASSED] 10 VFs
[09:43:10] [PASSED] 11 VFs
[09:43:10] [PASSED] 12 VFs
[09:43:10] [PASSED] 13 VFs
[09:43:10] [PASSED] 14 VFs
[09:43:10] [PASSED] 15 VFs
[09:43:10] [PASSED] 16 VFs
[09:43:10] [PASSED] 17 VFs
[09:43:10] [PASSED] 18 VFs
[09:43:10] [PASSED] 19 VFs
[09:43:10] [PASSED] 20 VFs
[09:43:10] [PASSED] 21 VFs
[09:43:10] [PASSED] 22 VFs
[09:43:10] [PASSED] 23 VFs
[09:43:10] [PASSED] 24 VFs
[09:43:10] [PASSED] 25 VFs
[09:43:10] [PASSED] 26 VFs
[09:43:10] [PASSED] 27 VFs
[09:43:10] [PASSED] 28 VFs
[09:43:10] [PASSED] 29 VFs
[09:43:10] [PASSED] 30 VFs
[09:43:10] [PASSED] 31 VFs
[09:43:10] [PASSED] 32 VFs
[09:43:10] [PASSED] 33 VFs
[09:43:10] [PASSED] 34 VFs
[09:43:10] [PASSED] 35 VFs
[09:43:10] [PASSED] 36 VFs
[09:43:10] [PASSED] 37 VFs
[09:43:10] [PASSED] 38 VFs
[09:43:10] [PASSED] 39 VFs
[09:43:10] [PASSED] 40 VFs
[09:43:10] [PASSED] 41 VFs
[09:43:10] [PASSED] 42 VFs
[09:43:10] [PASSED] 43 VFs
[09:43:10] [PASSED] 44 VFs
[09:43:10] [PASSED] 45 VFs
[09:43:10] [PASSED] 46 VFs
[09:43:10] [PASSED] 47 VFs
[09:43:10] [PASSED] 48 VFs
[09:43:10] [PASSED] 49 VFs
[09:43:10] [PASSED] 50 VFs
[09:43:10] [PASSED] 51 VFs
[09:43:10] [PASSED] 52 VFs
[09:43:10] [PASSED] 53 VFs
[09:43:10] [PASSED] 54 VFs
[09:43:10] [PASSED] 55 VFs
[09:43:10] [PASSED] 56 VFs
[09:43:10] [PASSED] 57 VFs
[09:43:10] [PASSED] 58 VFs
[09:43:10] [PASSED] 59 VFs
[09:43:10] [PASSED] 60 VFs
[09:43:10] [PASSED] 61 VFs
[09:43:10] [PASSED] 62 VFs
[09:43:10] [PASSED] 63 VFs
[09:43:10] ================== [PASSED] fair_contexts ==================
[09:43:10] ===================== fair_doorbells  ======================
[09:43:10] [PASSED] 1 VF
[09:43:10] [PASSED] 2 VFs
[09:43:10] [PASSED] 3 VFs
[09:43:10] [PASSED] 4 VFs
[09:43:10] [PASSED] 5 VFs
[09:43:10] [PASSED] 6 VFs
[09:43:10] [PASSED] 7 VFs
[09:43:10] [PASSED] 8 VFs
[09:43:10] [PASSED] 9 VFs
[09:43:10] [PASSED] 10 VFs
[09:43:10] [PASSED] 11 VFs
[09:43:10] [PASSED] 12 VFs
[09:43:10] [PASSED] 13 VFs
[09:43:10] [PASSED] 14 VFs
[09:43:10] [PASSED] 15 VFs
[09:43:10] [PASSED] 16 VFs
[09:43:10] [PASSED] 17 VFs
[09:43:10] [PASSED] 18 VFs
[09:43:10] [PASSED] 19 VFs
[09:43:10] [PASSED] 20 VFs
[09:43:10] [PASSED] 21 VFs
[09:43:10] [PASSED] 22 VFs
[09:43:10] [PASSED] 23 VFs
[09:43:10] [PASSED] 24 VFs
[09:43:10] [PASSED] 25 VFs
[09:43:10] [PASSED] 26 VFs
[09:43:10] [PASSED] 27 VFs
[09:43:10] [PASSED] 28 VFs
[09:43:10] [PASSED] 29 VFs
[09:43:10] [PASSED] 30 VFs
[09:43:10] [PASSED] 31 VFs
[09:43:10] [PASSED] 32 VFs
[09:43:10] [PASSED] 33 VFs
[09:43:10] [PASSED] 34 VFs
[09:43:10] [PASSED] 35 VFs
[09:43:10] [PASSED] 36 VFs
[09:43:10] [PASSED] 37 VFs
[09:43:10] [PASSED] 38 VFs
[09:43:10] [PASSED] 39 VFs
[09:43:10] [PASSED] 40 VFs
[09:43:10] [PASSED] 41 VFs
[09:43:10] [PASSED] 42 VFs
[09:43:10] [PASSED] 43 VFs
[09:43:10] [PASSED] 44 VFs
[09:43:10] [PASSED] 45 VFs
[09:43:10] [PASSED] 46 VFs
[09:43:10] [PASSED] 47 VFs
[09:43:10] [PASSED] 48 VFs
[09:43:10] [PASSED] 49 VFs
[09:43:10] [PASSED] 50 VFs
[09:43:10] [PASSED] 51 VFs
[09:43:10] [PASSED] 52 VFs
[09:43:10] [PASSED] 53 VFs
[09:43:10] [PASSED] 54 VFs
[09:43:10] [PASSED] 55 VFs
[09:43:10] [PASSED] 56 VFs
[09:43:10] [PASSED] 57 VFs
[09:43:10] [PASSED] 58 VFs
[09:43:10] [PASSED] 59 VFs
[09:43:10] [PASSED] 60 VFs
[09:43:10] [PASSED] 61 VFs
[09:43:10] [PASSED] 62 VFs
[09:43:10] [PASSED] 63 VFs
[09:43:10] ================= [PASSED] fair_doorbells ==================
[09:43:10] ======================== fair_ggtt  ========================
[09:43:10] [PASSED] 1 VF
[09:43:10] [PASSED] 2 VFs
[09:43:10] [PASSED] 3 VFs
[09:43:10] [PASSED] 4 VFs
[09:43:10] [PASSED] 5 VFs
[09:43:10] [PASSED] 6 VFs
[09:43:10] [PASSED] 7 VFs
[09:43:10] [PASSED] 8 VFs
[09:43:10] [PASSED] 9 VFs
[09:43:10] [PASSED] 10 VFs
[09:43:10] [PASSED] 11 VFs
[09:43:10] [PASSED] 12 VFs
[09:43:10] [PASSED] 13 VFs
[09:43:10] [PASSED] 14 VFs
[09:43:10] [PASSED] 15 VFs
[09:43:10] [PASSED] 16 VFs
[09:43:10] [PASSED] 17 VFs
[09:43:10] [PASSED] 18 VFs
[09:43:10] [PASSED] 19 VFs
[09:43:10] [PASSED] 20 VFs
[09:43:10] [PASSED] 21 VFs
[09:43:10] [PASSED] 22 VFs
[09:43:10] [PASSED] 23 VFs
[09:43:10] [PASSED] 24 VFs
[09:43:10] [PASSED] 25 VFs
[09:43:10] [PASSED] 26 VFs
[09:43:10] [PASSED] 27 VFs
[09:43:10] [PASSED] 28 VFs
[09:43:10] [PASSED] 29 VFs
[09:43:10] [PASSED] 30 VFs
[09:43:10] [PASSED] 31 VFs
[09:43:10] [PASSED] 32 VFs
[09:43:10] [PASSED] 33 VFs
[09:43:10] [PASSED] 34 VFs
[09:43:10] [PASSED] 35 VFs
[09:43:10] [PASSED] 36 VFs
[09:43:10] [PASSED] 37 VFs
[09:43:10] [PASSED] 38 VFs
[09:43:10] [PASSED] 39 VFs
[09:43:10] [PASSED] 40 VFs
[09:43:10] [PASSED] 41 VFs
[09:43:10] [PASSED] 42 VFs
[09:43:10] [PASSED] 43 VFs
[09:43:10] [PASSED] 44 VFs
[09:43:10] [PASSED] 45 VFs
[09:43:10] [PASSED] 46 VFs
[09:43:10] [PASSED] 47 VFs
[09:43:10] [PASSED] 48 VFs
[09:43:10] [PASSED] 49 VFs
[09:43:10] [PASSED] 50 VFs
[09:43:10] [PASSED] 51 VFs
[09:43:10] [PASSED] 52 VFs
[09:43:10] [PASSED] 53 VFs
[09:43:10] [PASSED] 54 VFs
[09:43:10] [PASSED] 55 VFs
[09:43:10] [PASSED] 56 VFs
[09:43:10] [PASSED] 57 VFs
[09:43:10] [PASSED] 58 VFs
[09:43:10] [PASSED] 59 VFs
[09:43:10] [PASSED] 60 VFs
[09:43:10] [PASSED] 61 VFs
[09:43:10] [PASSED] 62 VFs
[09:43:10] [PASSED] 63 VFs
[09:43:10] ==================== [PASSED] fair_ggtt ====================
[09:43:10] ======================== fair_vram  ========================
[09:43:10] [PASSED] 1 VF
[09:43:10] [PASSED] 2 VFs
[09:43:10] [PASSED] 3 VFs
[09:43:10] [PASSED] 4 VFs
[09:43:10] [PASSED] 5 VFs
[09:43:10] [PASSED] 6 VFs
[09:43:10] [PASSED] 7 VFs
[09:43:10] [PASSED] 8 VFs
[09:43:10] [PASSED] 9 VFs
[09:43:10] [PASSED] 10 VFs
[09:43:10] [PASSED] 11 VFs
[09:43:10] [PASSED] 12 VFs
[09:43:10] [PASSED] 13 VFs
[09:43:10] [PASSED] 14 VFs
[09:43:10] [PASSED] 15 VFs
[09:43:10] [PASSED] 16 VFs
[09:43:10] [PASSED] 17 VFs
[09:43:10] [PASSED] 18 VFs
[09:43:10] [PASSED] 19 VFs
[09:43:10] [PASSED] 20 VFs
[09:43:10] [PASSED] 21 VFs
[09:43:10] [PASSED] 22 VFs
[09:43:10] [PASSED] 23 VFs
[09:43:10] [PASSED] 24 VFs
[09:43:10] [PASSED] 25 VFs
[09:43:10] [PASSED] 26 VFs
[09:43:10] [PASSED] 27 VFs
[09:43:10] [PASSED] 28 VFs
[09:43:10] [PASSED] 29 VFs
[09:43:10] [PASSED] 30 VFs
[09:43:10] [PASSED] 31 VFs
[09:43:10] [PASSED] 32 VFs
[09:43:10] [PASSED] 33 VFs
[09:43:10] [PASSED] 34 VFs
[09:43:10] [PASSED] 35 VFs
[09:43:10] [PASSED] 36 VFs
[09:43:10] [PASSED] 37 VFs
[09:43:10] [PASSED] 38 VFs
[09:43:10] [PASSED] 39 VFs
[09:43:10] [PASSED] 40 VFs
[09:43:10] [PASSED] 41 VFs
[09:43:10] [PASSED] 42 VFs
[09:43:10] [PASSED] 43 VFs
[09:43:10] [PASSED] 44 VFs
[09:43:10] [PASSED] 45 VFs
[09:43:10] [PASSED] 46 VFs
[09:43:10] [PASSED] 47 VFs
[09:43:10] [PASSED] 48 VFs
[09:43:10] [PASSED] 49 VFs
[09:43:10] [PASSED] 50 VFs
[09:43:10] [PASSED] 51 VFs
[09:43:10] [PASSED] 52 VFs
[09:43:10] [PASSED] 53 VFs
[09:43:10] [PASSED] 54 VFs
[09:43:10] [PASSED] 55 VFs
[09:43:10] [PASSED] 56 VFs
[09:43:10] [PASSED] 57 VFs
[09:43:10] [PASSED] 58 VFs
[09:43:10] [PASSED] 59 VFs
[09:43:10] [PASSED] 60 VFs
[09:43:10] [PASSED] 61 VFs
[09:43:10] [PASSED] 62 VFs
[09:43:10] [PASSED] 63 VFs
[09:43:10] ==================== [PASSED] fair_vram ====================
[09:43:10] ================== [PASSED] pf_gt_config ===================
[09:43:10] ===================== lmtt (1 subtest) =====================
[09:43:10] ======================== test_ops  =========================
[09:43:10] [PASSED] 2-level
[09:43:10] [PASSED] multi-level
[09:43:10] ==================== [PASSED] test_ops =====================
[09:43:10] ====================== [PASSED] lmtt =======================
[09:43:10] ================= sriov_packet (1 subtest) =================
[09:43:10] [PASSED] test_descriptor_init
[09:43:10] ================== [PASSED] sriov_packet ===================
[09:43:10] ================ pf_profiles (30 subtests) =================
[09:43:10] [PASSED] import_valid
[09:43:10] [PASSED] import_without_version
[09:43:10] [PASSED] import_version_not_first
[09:43:10] [PASSED] import_concatenated
[09:43:10] [PASSED] import_concatenated_is_atomic
[09:43:10] [PASSED] import_unsupported_major
[09:43:10] [PASSED] import_newer_minor
[09:43:10] [PASSED] import_other_device
[09:43:10] [PASSED] import_same_name_other_device
[09:43:10] [PASSED] import_duplicate_is_atomic
[09:43:10] [PASSED] import_already_imported
[09:43:10] [PASSED] import_duplicate_keys
[09:43:10] [PASSED] import_missing_keys
[09:43:10] [PASSED] import_zero_values
[09:43:10] [PASSED] import_invalid_num_vfs
[09:43:10] [PASSED] import_over_max_vfs
[09:43:10] [PASSED] import_invalid_pf_priority
[09:43:10] [PASSED] import_invalid_vf_priority
[09:43:10] [PASSED] import_invalid_name
[09:43:10] [PASSED] import_invalid_description
[09:43:10] [PASSED] import_invalid_devids
[09:43:10] [PASSED] import_too_many_profiles
[09:43:10] [PASSED] import_invalid_blob_size
[09:43:10] [PASSED] replace_profiles
[09:43:10] [PASSED] replace_invalid_keeps_profiles
[09:43:10] [PASSED] replace_other_device_keeps_profiles
[09:43:10] [PASSED] replace_empty_deletes_all
[09:43:10] [PASSED] replace_frees_space
[09:43:10] [PASSED] replace_busy
[09:43:10] [PASSED] replace_held
[09:43:10] =================== [PASSED] pf_profiles ===================
[09:43:10] ================= pf_service (11 subtests) =================
[09:43:10] [PASSED] pf_negotiate_any
[09:43:10] [PASSED] pf_negotiate_base_match
[09:43:10] [PASSED] pf_negotiate_base_newer
[09:43:10] [PASSED] pf_negotiate_base_next
[09:43:10] [SKIPPED] pf_negotiate_base_older (no older minor)
[09:43:10] [PASSED] pf_negotiate_base_prev
[09:43:10] [PASSED] pf_negotiate_latest_match
[09:43:10] [PASSED] pf_negotiate_latest_newer
[09:43:10] [PASSED] pf_negotiate_latest_next
[09:43:10] [SKIPPED] pf_negotiate_latest_older (no older minor)
[09:43:10] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[09:43:10] =================== [PASSED] pf_service ====================
[09:43:10] ================= xe_guc_g2g (2 subtests) ==================
[09:43:10] ============== xe_live_guc_g2g_kunit_default  ==============
[09:43:10] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[09:43:10] ============== xe_live_guc_g2g_kunit_allmem  ===============
[09:43:10] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[09:43:10] =================== [SKIPPED] xe_guc_g2g ===================
[09:43:10] =================== xe_mocs (2 subtests) ===================
[09:43:10] ================ xe_live_mocs_kernel_kunit  ================
[09:43:10] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[09:43:10] ================ xe_live_mocs_reset_kunit  =================
[09:43:10] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[09:43:10] ==================== [SKIPPED] xe_mocs =====================
[09:43:10] ================= xe_migrate (3 subtests) ==================
[09:43:10] ================= xe_migrate_sanity_kunit  =================
[09:43:10] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[09:43:10] ================== xe_validate_ccs_kunit  ==================
[09:43:10] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[09:43:10] ============= xe_migrate_access_memory_kunit  ==============
[09:43:10] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[09:43:10] =================== [SKIPPED] xe_migrate ===================
[09:43:10] ================== xe_dma_buf (1 subtest) ==================
[09:43:10] ==================== xe_dma_buf_kunit  =====================
[09:43:10] ================ [SKIPPED] xe_dma_buf_kunit ================
[09:43:10] =================== [SKIPPED] xe_dma_buf ===================
[09:43:10] ================= xe_bo_shrink (1 subtest) =================
[09:43:10] =================== xe_bo_shrink_kunit  ====================
[09:43:10] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[09:43:10] ================== [SKIPPED] xe_bo_shrink ==================
[09:43:10] ==================== xe_bo (2 subtests) ====================
[09:43:10] ================== xe_ccs_migrate_kunit  ===================
[09:43:10] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[09:43:10] ==================== xe_bo_evict_kunit  ====================
[09:43:10] =============== [SKIPPED] xe_bo_evict_kunit ================
[09:43:10] ===================== [SKIPPED] xe_bo ======================
[09:43:10] =================== xe_any (9 subtests) ====================
[09:43:10] [PASSED] test_to_xe
[09:43:10] [PASSED] test_to_dev
[09:43:10] [PASSED] test_to_pdev
[09:43:10] [PASSED] test_to_drm
[09:43:10] [PASSED] test_if_pdev
[09:43:10] [PASSED] test_if_xe
[09:43:10] [PASSED] test_if_tile
[09:43:10] [PASSED] test_if_gt
[09:43:10] [PASSED] test_to_id
[09:43:10] ===================== [PASSED] xe_any ======================
[09:43:10] ==================== args (13 subtests) ====================
[09:43:10] [PASSED] count_args_test
[09:43:10] [PASSED] call_args_example
[09:43:10] [PASSED] call_args_test
[09:43:10] [PASSED] drop_first_arg_example
[09:43:10] [PASSED] drop_first_arg_test
[09:43:10] [PASSED] first_arg_example
[09:43:10] [PASSED] first_arg_test
[09:43:10] [PASSED] last_arg_example
[09:43:10] [PASSED] last_arg_test
[09:43:10] [PASSED] pick_arg_example
[09:43:10] [PASSED] if_args_example
[09:43:10] [PASSED] if_args_test
[09:43:10] [PASSED] sep_comma_example
[09:43:10] ====================== [PASSED] args =======================
[09:43:10] =================== xe_pci (3 subtests) ====================
[09:43:10] ==================== check_graphics_ip  ====================
[09:43:10] [PASSED] 12.00 Xe_LP
[09:43:10] [PASSED] 12.10 Xe_LP+
[09:43:10] [PASSED] 12.55 Xe_HPG
[09:43:10] [PASSED] 12.60 Xe_HPC
[09:43:10] [PASSED] 12.70 Xe_LPG
[09:43:10] [PASSED] 12.71 Xe_LPG
[09:43:10] [PASSED] 12.74 Xe_LPG+
[09:43:10] [PASSED] 20.01 Xe2_HPG
[09:43:10] [PASSED] 20.02 Xe2_HPG
[09:43:10] [PASSED] 20.04 Xe2_LPG
[09:43:10] [PASSED] 30.00 Xe3_LPG
[09:43:10] [PASSED] 30.01 Xe3_LPG
[09:43:10] [PASSED] 30.03 Xe3_LPG
[09:43:10] [PASSED] 30.04 Xe3_LPG
[09:43:10] [PASSED] 30.05 Xe3_LPG
[09:43:10] [PASSED] 35.10 Xe3p_LPG
[09:43:10] [PASSED] 35.11 Xe3p_XPC
[09:43:10] ================ [PASSED] check_graphics_ip ================
[09:43:10] ===================== check_media_ip  ======================
[09:43:10] [PASSED] 12.00 Xe_M
[09:43:10] [PASSED] 12.55 Xe_HPM
[09:43:10] [PASSED] 13.00 Xe_LPM+
[09:43:10] [PASSED] 13.01 Xe2_HPM
[09:43:10] [PASSED] 20.00 Xe2_LPM
[09:43:10] [PASSED] 30.00 Xe3_LPM
[09:43:10] [PASSED] 30.02 Xe3_LPM
[09:43:10] [PASSED] 35.00 Xe3p_LPM
[09:43:10] [PASSED] 35.03 Xe3p_HPM
[09:43:10] ================= [PASSED] check_media_ip ==================
[09:43:10] =================== check_platform_desc  ===================
[09:43:10] [PASSED] 0x9A60 (TIGERLAKE)
[09:43:10] [PASSED] 0x9A68 (TIGERLAKE)
[09:43:10] [PASSED] 0x9A70 (TIGERLAKE)
[09:43:10] [PASSED] 0x9A40 (TIGERLAKE)
[09:43:10] [PASSED] 0x9A49 (TIGERLAKE)
[09:43:10] [PASSED] 0x9A59 (TIGERLAKE)
[09:43:10] [PASSED] 0x9A78 (TIGERLAKE)
[09:43:10] [PASSED] 0x9AC0 (TIGERLAKE)
[09:43:10] [PASSED] 0x9AC9 (TIGERLAKE)
[09:43:10] [PASSED] 0x9AD9 (TIGERLAKE)
[09:43:10] [PASSED] 0x9AF8 (TIGERLAKE)
[09:43:10] [PASSED] 0x4C80 (ROCKETLAKE)
[09:43:10] [PASSED] 0x4C8A (ROCKETLAKE)
[09:43:10] [PASSED] 0x4C8B (ROCKETLAKE)
[09:43:10] [PASSED] 0x4C8C (ROCKETLAKE)
[09:43:10] [PASSED] 0x4C90 (ROCKETLAKE)
[09:43:10] [PASSED] 0x4C9A (ROCKETLAKE)
[09:43:10] [PASSED] 0x4680 (ALDERLAKE_S)
[09:43:10] [PASSED] 0x4682 (ALDERLAKE_S)
[09:43:10] [PASSED] 0x4688 (ALDERLAKE_S)
[09:43:10] [PASSED] 0x468A (ALDERLAKE_S)
[09:43:10] [PASSED] 0x468B (ALDERLAKE_S)
[09:43:10] [PASSED] 0x4690 (ALDERLAKE_S)
[09:43:10] [PASSED] 0x4692 (ALDERLAKE_S)
[09:43:10] [PASSED] 0x4693 (ALDERLAKE_S)
[09:43:10] [PASSED] 0x46A0 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46A1 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46A2 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46A3 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46A6 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46A8 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46AA (ALDERLAKE_P)
[09:43:10] [PASSED] 0x462A (ALDERLAKE_P)
[09:43:10] [PASSED] 0x4626 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x4628 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46B0 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46B1 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46B2 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46B3 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46C0 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46C1 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46C2 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46C3 (ALDERLAKE_P)
[09:43:10] [PASSED] 0x46D0 (ALDERLAKE_N)
[09:43:10] [PASSED] 0x46D1 (ALDERLAKE_N)
[09:43:10] [PASSED] 0x46D2 (ALDERLAKE_N)
[09:43:10] [PASSED] 0x46D3 (ALDERLAKE_N)
[09:43:10] [PASSED] 0x46D4 (ALDERLAKE_N)
[09:43:10] [PASSED] 0xA721 (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7A1 (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7A9 (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7AC (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7AD (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA720 (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7A0 (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7A8 (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7AA (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA7AB (ALDERLAKE_P)
[09:43:10] [PASSED] 0xA780 (ALDERLAKE_S)
[09:43:10] [PASSED] 0xA781 (ALDERLAKE_S)
[09:43:10] [PASSED] 0xA782 (ALDERLAKE_S)
[09:43:10] [PASSED] 0xA783 (ALDERLAKE_S)
[09:43:10] [PASSED] 0xA788 (ALDERLAKE_S)
[09:43:10] [PASSED] 0xA789 (ALDERLAKE_S)
[09:43:10] [PASSED] 0xA78A (ALDERLAKE_S)
[09:43:10] [PASSED] 0xA78B (ALDERLAKE_S)
[09:43:10] [PASSED] 0x4905 (DG1)
[09:43:10] [PASSED] 0x4906 (DG1)
[09:43:10] [PASSED] 0x4907 (DG1)
[09:43:10] [PASSED] 0x4908 (DG1)
[09:43:10] [PASSED] 0x4909 (DG1)
[09:43:10] [PASSED] 0x56C0 (DG2)
[09:43:10] [PASSED] 0x56C2 (DG2)
[09:43:10] [PASSED] 0x56C1 (DG2)
[09:43:10] [PASSED] 0x7D51 (METEORLAKE)
[09:43:10] [PASSED] 0x7DD1 (METEORLAKE)
[09:43:10] [PASSED] 0x7D41 (METEORLAKE)
[09:43:10] [PASSED] 0x7D67 (METEORLAKE)
[09:43:10] [PASSED] 0xB640 (METEORLAKE)
[09:43:10] [PASSED] 0x56A0 (DG2)
[09:43:10] [PASSED] 0x56A1 (DG2)
[09:43:10] [PASSED] 0x56A2 (DG2)
[09:43:10] [PASSED] 0x56BE (DG2)
[09:43:10] [PASSED] 0x56BF (DG2)
[09:43:10] [PASSED] 0x5690 (DG2)
[09:43:10] [PASSED] 0x5691 (DG2)
[09:43:10] [PASSED] 0x5692 (DG2)
[09:43:10] [PASSED] 0x56A5 (DG2)
[09:43:10] [PASSED] 0x56A6 (DG2)
[09:43:10] [PASSED] 0x56B0 (DG2)
[09:43:10] [PASSED] 0x56B1 (DG2)
[09:43:10] [PASSED] 0x56BA (DG2)
[09:43:10] [PASSED] 0x56BB (DG2)
[09:43:10] [PASSED] 0x56BC (DG2)
[09:43:10] [PASSED] 0x56BD (DG2)
[09:43:10] [PASSED] 0x5693 (DG2)
[09:43:10] [PASSED] 0x5694 (DG2)
[09:43:10] [PASSED] 0x5695 (DG2)
[09:43:10] [PASSED] 0x56A3 (DG2)
[09:43:10] [PASSED] 0x56A4 (DG2)
[09:43:10] [PASSED] 0x56B2 (DG2)
[09:43:10] [PASSED] 0x56B3 (DG2)
[09:43:10] [PASSED] 0x5696 (DG2)
[09:43:10] [PASSED] 0x5697 (DG2)
[09:43:10] [PASSED] 0xB69 (PVC)
[09:43:10] [PASSED] 0xB6E (PVC)
[09:43:10] [PASSED] 0xBD4 (PVC)
[09:43:10] [PASSED] 0xBD5 (PVC)
[09:43:10] [PASSED] 0xBD6 (PVC)
[09:43:10] [PASSED] 0xBD7 (PVC)
[09:43:10] [PASSED] 0xBD8 (PVC)
[09:43:10] [PASSED] 0xBD9 (PVC)
[09:43:10] [PASSED] 0xBDA (PVC)
[09:43:10] [PASSED] 0xBDB (PVC)
[09:43:10] [PASSED] 0xBE0 (PVC)
[09:43:10] [PASSED] 0xBE1 (PVC)
[09:43:10] [PASSED] 0xBE5 (PVC)
[09:43:10] [PASSED] 0x7D40 (METEORLAKE)
[09:43:10] [PASSED] 0x7D45 (METEORLAKE)
[09:43:10] [PASSED] 0x7D55 (METEORLAKE)
[09:43:10] [PASSED] 0x7D60 (METEORLAKE)
[09:43:10] [PASSED] 0x7DD5 (METEORLAKE)
[09:43:10] [PASSED] 0x6420 (LUNARLAKE)
[09:43:10] [PASSED] 0x64A0 (LUNARLAKE)
[09:43:10] [PASSED] 0x64B0 (LUNARLAKE)
[09:43:10] [PASSED] 0xE202 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE209 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE20B (BATTLEMAGE)
[09:43:10] [PASSED] 0xE20C (BATTLEMAGE)
[09:43:10] [PASSED] 0xE20D (BATTLEMAGE)
[09:43:10] [PASSED] 0xE210 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE211 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE212 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE216 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE220 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE221 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE222 (BATTLEMAGE)
[09:43:10] [PASSED] 0xE223 (BATTLEMAGE)
[09:43:10] [PASSED] 0xB080 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB081 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB082 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB083 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB084 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB085 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB086 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB087 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB08F (PANTHERLAKE)
[09:43:10] [PASSED] 0xB090 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB0A0 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB0A1 (PANTHERLAKE)
[09:43:10] [PASSED] 0xB0B0 (PANTHERLAKE)
[09:43:10] [PASSED] 0xFD80 (PANTHERLAKE)
[09:43:10] [PASSED] 0xFD81 (PANTHERLAKE)
[09:43:10] [PASSED] 0xD740 (NOVALAKE_S)
[09:43:10] [PASSED] 0xD741 (NOVALAKE_S)
[09:43:10] [PASSED] 0xD742 (NOVALAKE_S)
[09:43:10] [PASSED] 0xD743 (NOVALAKE_S)
[09:43:10] [PASSED] 0xD745 (NOVALAKE_S)
[09:43:10] [PASSED] 0xD74A (NOVALAKE_S)
[09:43:10] [PASSED] 0xD74B (NOVALAKE_S)
[09:43:10] [PASSED] 0x674C (CRESCENTISLAND)
[09:43:10] [PASSED] 0x674D (CRESCENTISLAND)
[09:43:10] [PASSED] 0x674E (CRESCENTISLAND)
[09:43:10] [PASSED] 0x674F (CRESCENTISLAND)
[09:43:10] [PASSED] 0x6750 (CRESCENTISLAND)
[09:43:10] [PASSED] 0x6751 (CRESCENTISLAND)
[09:43:10] [PASSED] 0x6752 (CRESCENTISLAND)
[09:43:10] [PASSED] 0x6753 (CRESCENTISLAND)
[09:43:10] [PASSED] 0x6754 (CRESCENTISLAND)
[09:43:10] [PASSED] 0x6755 (CRESCENTISLAND)
[09:43:10] [PASSED] 0x6756 (CRESCENTISLAND)
[09:43:10] [PASSED] 0xD74F (NOVALAKE_P)
[09:43:10] [PASSED] 0xD750 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD751 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD752 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD753 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD754 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD755 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD756 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD757 (NOVALAKE_P)
[09:43:10] [PASSED] 0xD75F (NOVALAKE_P)
[09:43:10] =============== [PASSED] check_platform_desc ===============
[09:43:10] ===================== [PASSED] xe_pci ======================
[09:43:10] ============= xe_rtp_tables_test (5 subtests) ==============
[09:43:10] ================== xe_rtp_table_gt_test  ===================
[09:43:10] [PASSED] gt_was/14011060649
[09:43:10] [PASSED] gt_was/14011059788
[09:43:10] [PASSED] gt_was/14015795083
[09:43:10] [PASSED] gt_was/16021867713
[09:43:10] [PASSED] gt_was/14019449301
[09:43:10] [PASSED] gt_was/16028005424
[09:43:10] [PASSED] gt_was/14026578760
[09:43:10] [PASSED] gt_was/1409420604
[09:43:10] [PASSED] gt_was/1408615072
[09:43:10] [PASSED] gt_was/22010523718
[09:43:10] [PASSED] gt_was/14011006942
[09:43:10] [PASSED] gt_was/14014830051
[09:43:10] [PASSED] gt_was/18018781329
[09:43:10] [PASSED] gt_was/1509235366
[09:43:10] [PASSED] gt_was/18018781329
[09:43:10] [PASSED] gt_was/16016694945
[09:43:10] [PASSED] gt_was/14018575942
[09:43:10] [PASSED] gt_was/22016670082
[09:43:10] [PASSED] gt_was/22016670082
[09:43:10] [PASSED] gt_was/14017421178
[09:43:10] [PASSED] gt_was/16025250150
[09:43:10] [PASSED] gt_was/14021871409
[09:43:10] [PASSED] gt_was/16021865536
[09:43:10] [PASSED] gt_was/14021486841
[09:43:10] [PASSED] gt_was/14025160223
[09:43:10] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[09:43:10] [PASSED] gt_was/14025635424
[09:43:10] [PASSED] gt_was/16028005424
[09:43:10] [PASSED] gt_was/15019958655
[09:43:10] ============== [PASSED] xe_rtp_table_gt_test ===============
[09:43:10] ================== xe_rtp_table_gt_test  ===================
[09:43:10] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[09:43:10] [PASSED] gt_tunings/Tuning: 32B Access Enable
[09:43:10] [PASSED] gt_tunings/Tuning: L3 cache
[09:43:10] [PASSED] gt_tunings/Tuning: L3 cache - media
[09:43:10] [PASSED] gt_tunings/Tuning: Compression Overfetch
[09:43:10] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[09:43:10] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[09:43:10] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[09:43:10] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[09:43:10] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[09:43:10] [PASSED] gt_tunings/Tuning: Stateless compression control
[09:43:10] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[09:43:10] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[09:43:10] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[09:43:10] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[09:43:10] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[09:43:10] ============== [PASSED] xe_rtp_table_gt_test ===============
[09:43:10] ================== xe_rtp_table_oob_test  ==================
[09:43:10] [PASSED] oob_was/1607983814
[09:43:10] [PASSED] oob_was/16010904313
[09:43:10] [PASSED] oob_was/18022495364
[09:43:10] [PASSED] oob_was/22012773006
[09:43:10] [PASSED] oob_was/14014475959
[09:43:10] [PASSED] oob_was/22011391025
[09:43:10] [PASSED] oob_was/22012727170
[09:43:10] [PASSED] oob_was/22012727685
[09:43:10] [PASSED] oob_was/22016596838
[09:43:10] [PASSED] oob_was/18020744125
[09:43:10] [PASSED] oob_was/1409600907
[09:43:10] [PASSED] oob_was/22014953428
[09:43:10] [PASSED] oob_was/16017236439
[09:43:10] [PASSED] oob_was/14019821291
[09:43:10] [PASSED] oob_was/14015076503
[09:43:10] [PASSED] oob_was/22016122933
[09:43:10] [PASSED] oob_was/14018913170
[09:43:10] [PASSED] oob_was/14018094691
[09:43:10] [PASSED] oob_was/18024947630
[09:43:10] [PASSED] oob_was/16022287689
[09:43:10] [PASSED] oob_was/13011645652
[09:43:10] [PASSED] oob_was/14022293748
[09:43:10] [PASSED] oob_was/22019794406
[09:43:10] [PASSED] oob_was/22019338487
[09:43:10] [PASSED] oob_was/16023588340
[09:43:10] [PASSED] oob_was/14019789679
[09:43:10] [PASSED] oob_was/14022866841
[09:43:10] [PASSED] oob_was/16021333562
[09:43:10] [PASSED] oob_was/14016712196
[09:43:10] [PASSED] oob_was/14015568240
[09:43:10] [PASSED] oob_was/18013179988
[09:43:10] [PASSED] oob_was/1508761755
[09:43:10] [PASSED] oob_was/16023105232
[09:43:10] [PASSED] oob_was/16026508708
[09:43:10] [PASSED] oob_was/14020001231
[09:43:10] [PASSED] oob_was/16023683509
[09:43:10] [PASSED] oob_was/14025515070
[09:43:10] [PASSED] oob_was/15015404425_disable
[09:43:10] [PASSED] oob_was/16026007364
[09:43:10] [PASSED] oob_was/14020316580
[09:43:10] [PASSED] oob_was/14025883347
[09:43:10] [PASSED] oob_was/16029380221
[09:43:10] [PASSED] oob_was/22022079272
[09:43:10] [PASSED] oob_was/16029897822
[09:43:10] [PASSED] oob_was/14026539277
[09:43:10] [PASSED] oob_was/14028564128
[09:43:10] [PASSED] oob_was/14027054324
[09:43:10] [PASSED] oob_was/14025941587
[09:43:10] [PASSED] oob_was/16030224309
[09:43:10] [PASSED] oob_was/14028709524
[09:43:10] [PASSED] oob_was/14028250015
[09:43:10] [PASSED] oob_was/16031259911
[09:43:10] [PASSED] oob_was/14028597154
[09:43:10] ============== [PASSED] xe_rtp_table_oob_test ==============
[09:43:10] ================ xe_rtp_table_dev_oob_test  ================
[09:43:10] [PASSED] device_oob_was/22010954014
[09:43:10] [PASSED] device_oob_was/15015404425
[09:43:10] [PASSED] device_oob_was/22019338487_display
[09:43:10] [PASSED] device_oob_was/14022085890
[09:43:10] [PASSED] device_oob_was/14026633728
[09:43:10] [PASSED] device_oob_was/14026746987
[09:43:10] [PASSED] device_oob_was/14026779378
[09:43:10] [PASSED] device_oob_was/14028586678
[09:43:10] [PASSED] device_oob_was/14028434957
[09:43:10] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[09:43:10] ========== xe_rtp_table_missing_upper_bound_test  ==========
[09:43:10] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[09:43:10] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[09:43:10] [PASSED] register_whitelist/1806527549
[09:43:10] [PASSED] register_whitelist/allow_read_ctx_timestamp
[09:43:10] [PASSED] register_whitelist/allow_read_queue_timestamp
[09:43:10] [PASSED] register_whitelist/16014440446
[09:43:10] [PASSED] register_whitelist/16017236439
[09:43:10] [PASSED] register_whitelist/16020183090
[09:43:10] [PASSED] register_whitelist/14024997852
[09:43:10] [PASSED] register_whitelist/14024997852
[09:43:10] [PASSED] register_whitelist/16032579288
[09:43:10] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[09:43:10] =============== [PASSED] xe_rtp_tables_test ================
[09:43:10] =================== xe_rtp (3 subtests) ====================
[09:43:10] =================== xe_rtp_rules_tests  ====================
[09:43:10] [PASSED] no
[09:43:10] [PASSED] yes
[09:43:10] [PASSED] no-and-no
[09:43:10] [PASSED] no-and-yes
[09:43:10] [PASSED] yes-and-no
[09:43:10] [PASSED] yes-and-yes
[09:43:10] [PASSED] no-or-no
[09:43:10] [PASSED] no-or-yes
[09:43:10] [PASSED] yes-or-no
[09:43:10] [PASSED] yes-or-yes
[09:43:10] [PASSED] no-yes-or-yes-no
[09:43:10] [PASSED] no-yes-or-yes-yes
[09:43:10] [PASSED] yes-yes-or-no-yes
[09:43:10] [PASSED] yes-yes-or-yes-yes
[09:43:10] [PASSED] no-no-or-yes-or-no
[09:43:10] [PASSED] or
[09:43:10] [PASSED] or-yes
[09:43:10] [PASSED] or-no
[09:43:10] [PASSED] yes-or
[09:43:10] [PASSED] no-or
[09:43:10] [PASSED] no-or-or-yes
[09:43:10] [PASSED] yes-or-or-no
[09:43:10] [PASSED] no-or-or-no
[09:43:10] [PASSED] missing-context-engine-class
[09:43:10] [PASSED] missing-context-engine-class-or-yes
[09:43:10] [PASSED] missing-context-engine-class-or-or-yes
[09:43:10] =============== [PASSED] xe_rtp_rules_tests ================
[09:43:10] =============== xe_rtp_process_to_sr_tests  ================
[09:43:10] [PASSED] coalesce-same-reg
[09:43:10] [PASSED] coalesce-same-reg-literal-and-func
[09:43:10] [PASSED] no-match-no-add
[09:43:10] [PASSED] two-regs-two-entries
[09:43:10] [PASSED] clr-one-set-other
[09:43:10] [PASSED] set-field
[09:43:10] [PASSED] conflict-duplicate
[09:43:10] [PASSED] conflict-not-disjoint
[09:43:10] [PASSED] conflict-not-disjoint-literal-and-func
[09:43:10] [PASSED] conflict-reg-type
[09:43:10] [PASSED] bad-mcr-reg-forced-to-regular
[09:43:10] [PASSED] bad-regular-reg-forced-to-mcr
[09:43:10] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[09:43:10] ================== xe_rtp_process_tests  ===================
[09:43:10] [PASSED] active1
[09:43:10] [PASSED] active2
[09:43:10] [PASSED] active-inactive
[09:43:10] [PASSED] inactive-active
[09:43:10] [PASSED] inactive-active-inactive
[09:43:10] [PASSED] inactive-inactive-inactive
[09:43:10] ============== [PASSED] xe_rtp_process_tests ===============
[09:43:10] ===================== [PASSED] xe_rtp ======================
[09:43:10] ==================== xe_wa (1 subtest) =====================
[09:43:10] ======================== xe_wa_gt  =========================
[09:43:10] [PASSED] TIGERLAKE B0
[09:43:10] [PASSED] DG1 A0
[09:43:10] [PASSED] DG1 B0
[09:43:10] [PASSED] ALDERLAKE_S A0
[09:43:10] [PASSED] ALDERLAKE_S B0
[09:43:10] [PASSED] ALDERLAKE_S C0
[09:43:10] [PASSED] ALDERLAKE_S D0
[09:43:10] [PASSED] ALDERLAKE_P A0
[09:43:10] [PASSED] ALDERLAKE_P B0
[09:43:10] [PASSED] ALDERLAKE_P C0
[09:43:10] [PASSED] ALDERLAKE_S RPLS D0
[09:43:10] [PASSED] ALDERLAKE_P RPLU E0
[09:43:10] [PASSED] DG2 G10 C0
[09:43:10] [PASSED] DG2 G11 B1
[09:43:10] [PASSED] DG2 G12 A1
[09:43:10] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[09:43:10] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[09:43:10] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[09:43:10] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[09:43:10] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[09:43:10] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[09:43:10] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[09:43:10] ==================== [PASSED] xe_wa_gt =====================
[09:43:10] ====================== [PASSED] xe_wa ======================
[09:43:10] ============================================================
[09:43:10] Testing complete. Ran 943 tests: passed: 914, skipped: 29
[09:43:10] Elapsed time: 41.937s total, 2.596s configuring, 38.525s building, 0.784s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[09:43:10] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[09:43:13] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[09:43:38] Starting KUnit Kernel (1/1)...
[09:43:38] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[09:43:39] ============ drm_test_pick_cmdline (2 subtests) ============
[09:43:39] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[09:43:39] =============== drm_test_pick_cmdline_named  ===============
[09:43:39] [PASSED] NTSC
[09:43:39] [PASSED] NTSC-J
[09:43:39] [PASSED] PAL
[09:43:39] [PASSED] PAL-M
[09:43:39] =========== [PASSED] drm_test_pick_cmdline_named ===========
[09:43:39] ============== [PASSED] drm_test_pick_cmdline ==============
[09:43:39] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[09:43:39] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[09:43:39] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[09:43:39] =========== drm_validate_clone_mode (2 subtests) ===========
[09:43:39] ============== drm_test_check_in_clone_mode  ===============
[09:43:39] [PASSED] in_clone_mode
[09:43:39] [PASSED] not_in_clone_mode
[09:43:39] ========== [PASSED] drm_test_check_in_clone_mode ===========
[09:43:39] =============== drm_test_check_valid_clones  ===============
[09:43:39] [PASSED] not_in_clone_mode
[09:43:39] [PASSED] valid_clone
[09:43:39] [PASSED] invalid_clone
[09:43:39] =========== [PASSED] drm_test_check_valid_clones ===========
[09:43:39] ============= [PASSED] drm_validate_clone_mode =============
[09:43:39] ============= drm_validate_modeset (1 subtest) =============
[09:43:39] [PASSED] drm_test_check_connector_changed_modeset
[09:43:39] ============== [PASSED] drm_validate_modeset ===============
[09:43:39] ====== drm_test_bridge_get_current_state (1 subtest) =======
[09:43:39] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[09:43:39] ======== [PASSED] drm_test_bridge_get_current_state ========
[09:43:39] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[09:43:39] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[09:43:39] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[09:43:39] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[09:43:39] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[09:43:39] ============== drm_bridge_alloc (2 subtests) ===============
[09:43:39] [PASSED] drm_test_drm_bridge_alloc_basic
[09:43:39] [PASSED] drm_test_drm_bridge_alloc_get_put
[09:43:39] ================ [PASSED] drm_bridge_alloc =================
[09:43:39] ============= drm_bridge_bus_fmt (5 subtests) ==============
[09:43:39] [PASSED] drm_test_bridge_rgb_yuv_rgb
[09:43:39] [PASSED] drm_test_bridge_must_convert_to_yuv444
[09:43:39] [PASSED] drm_test_bridge_hdmi_auto_rgb
[09:43:39] [PASSED] drm_test_bridge_auto_first
[09:43:39] [PASSED] drm_test_bridge_rgb_yuv_no_path
[09:43:39] =============== [PASSED] drm_bridge_bus_fmt ================
[09:43:39] ============== drm_bridge_chain (2 subtests) ===============
[09:43:39] [PASSED] drm_test_bridge_chain_callback_order
[09:43:39] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[09:43:39] ================ [PASSED] drm_bridge_chain =================
[09:43:39] ============= drm_cmdline_parser (40 subtests) =============
[09:43:39] [PASSED] drm_test_cmdline_force_d_only
[09:43:39] [PASSED] drm_test_cmdline_force_D_only_dvi
[09:43:39] [PASSED] drm_test_cmdline_force_D_only_hdmi
[09:43:39] [PASSED] drm_test_cmdline_force_D_only_not_digital
[09:43:39] [PASSED] drm_test_cmdline_force_e_only
[09:43:39] [PASSED] drm_test_cmdline_res
[09:43:39] [PASSED] drm_test_cmdline_res_vesa
[09:43:39] [PASSED] drm_test_cmdline_res_vesa_rblank
[09:43:39] [PASSED] drm_test_cmdline_res_rblank
[09:43:39] [PASSED] drm_test_cmdline_res_bpp
[09:43:39] [PASSED] drm_test_cmdline_res_refresh
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[09:43:39] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[09:43:39] [PASSED] drm_test_cmdline_res_margins_force_on
[09:43:39] [PASSED] drm_test_cmdline_res_vesa_margins
[09:43:39] [PASSED] drm_test_cmdline_name
[09:43:39] [PASSED] drm_test_cmdline_name_bpp
[09:43:39] [PASSED] drm_test_cmdline_name_option
[09:43:39] [PASSED] drm_test_cmdline_name_bpp_option
[09:43:39] [PASSED] drm_test_cmdline_rotate_0
[09:43:39] [PASSED] drm_test_cmdline_rotate_90
[09:43:39] [PASSED] drm_test_cmdline_rotate_180
[09:43:39] [PASSED] drm_test_cmdline_rotate_270
[09:43:39] [PASSED] drm_test_cmdline_hmirror
[09:43:39] [PASSED] drm_test_cmdline_vmirror
[09:43:39] [PASSED] drm_test_cmdline_margin_options
[09:43:39] [PASSED] drm_test_cmdline_multiple_options
[09:43:39] [PASSED] drm_test_cmdline_bpp_extra_and_option
[09:43:39] [PASSED] drm_test_cmdline_extra_and_option
[09:43:39] [PASSED] drm_test_cmdline_freestanding_options
[09:43:39] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[09:43:39] [PASSED] drm_test_cmdline_panel_orientation
[09:43:39] ================ drm_test_cmdline_invalid  =================
[09:43:39] [PASSED] margin_only
[09:43:39] [PASSED] interlace_only
[09:43:39] [PASSED] res_missing_x
[09:43:39] [PASSED] res_missing_y
[09:43:39] [PASSED] res_bad_y
[09:43:39] [PASSED] res_missing_y_bpp
[09:43:39] [PASSED] res_bad_bpp
[09:43:39] [PASSED] res_bad_refresh
[09:43:39] [PASSED] res_bpp_refresh_force_on_off
[09:43:39] [PASSED] res_invalid_mode
[09:43:39] [PASSED] res_bpp_wrong_place_mode
[09:43:39] [PASSED] name_bpp_refresh
[09:43:39] [PASSED] name_refresh
[09:43:39] [PASSED] name_refresh_wrong_mode
[09:43:39] [PASSED] name_refresh_invalid_mode
[09:43:39] [PASSED] rotate_multiple
[09:43:39] [PASSED] rotate_invalid_val
[09:43:39] [PASSED] rotate_truncated
[09:43:39] [PASSED] invalid_option
[09:43:39] [PASSED] invalid_tv_option
[09:43:39] [PASSED] truncated_tv_option
[09:43:39] ============ [PASSED] drm_test_cmdline_invalid =============
[09:43:39] =============== drm_test_cmdline_tv_options  ===============
[09:43:39] [PASSED] NTSC
[09:43:39] [PASSED] NTSC_443
[09:43:39] [PASSED] NTSC_J
[09:43:39] [PASSED] PAL
[09:43:39] [PASSED] PAL_M
[09:43:39] [PASSED] PAL_N
[09:43:39] [PASSED] SECAM
[09:43:39] [PASSED] MONO_525
[09:43:39] [PASSED] MONO_625
[09:43:39] =========== [PASSED] drm_test_cmdline_tv_options ===========
[09:43:39] =============== [PASSED] drm_cmdline_parser ================
[09:43:39] ========== drmm_connector_hdmi_init (31 subtests) ==========
[09:43:39] [PASSED] drm_test_connector_hdmi_init_valid
[09:43:39] [PASSED] drm_test_connector_hdmi_init_bpc_8
[09:43:39] [PASSED] drm_test_connector_hdmi_init_bpc_10
[09:43:39] [PASSED] drm_test_connector_hdmi_init_bpc_12
[09:43:39] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[09:43:39] [PASSED] drm_test_connector_hdmi_init_bpc_null
[09:43:39] [PASSED] drm_test_connector_hdmi_init_formats_empty
[09:43:39] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[09:43:39] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[09:43:39] [PASSED] supported_formats=0x9 yuv420_allowed=1
[09:43:39] [PASSED] supported_formats=0x9 yuv420_allowed=0
[09:43:39] [PASSED] supported_formats=0x5 yuv420_allowed=1
[09:43:39] [PASSED] supported_formats=0x5 yuv420_allowed=0
[09:43:39] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[09:43:39] [PASSED] drm_test_connector_hdmi_init_null_ddc
[09:43:39] [PASSED] drm_test_connector_hdmi_init_null_hdmi_funcs
[09:43:39] [PASSED] drm_test_connector_hdmi_init_null_product
[09:43:39] [PASSED] drm_test_connector_hdmi_init_null_vendor
[09:43:39] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[09:43:39] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[09:43:39] [PASSED] drm_test_connector_hdmi_init_product_valid
[09:43:39] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[09:43:39] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[09:43:39] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[09:43:39] ========= drm_test_connector_hdmi_init_type_valid  =========
[09:43:39] [PASSED] HDMI-A
[09:43:39] [PASSED] HDMI-B
[09:43:39] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[09:43:39] ======== drm_test_connector_hdmi_init_type_invalid  ========
[09:43:39] [PASSED] Unknown
[09:43:39] [PASSED] VGA
[09:43:39] [PASSED] DVI-I
[09:43:39] [PASSED] DVI-D
[09:43:39] [PASSED] DVI-A
[09:43:39] [PASSED] Composite
[09:43:39] [PASSED] SVIDEO
[09:43:39] [PASSED] LVDS
[09:43:39] [PASSED] Component
[09:43:39] [PASSED] DIN
[09:43:39] [PASSED] DP
[09:43:39] [PASSED] TV
[09:43:39] [PASSED] eDP
[09:43:39] [PASSED] Virtual
[09:43:39] [PASSED] DSI
[09:43:39] [PASSED] DPI
[09:43:39] [PASSED] Writeback
[09:43:39] [PASSED] SPI
[09:43:39] [PASSED] USB
[09:43:39] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[09:43:39] === drm_test_connector_hdmi_init_max_tmds_rate_inferred  ===
[09:43:39] [PASSED] unknown
[09:43:39] [PASSED] 1.0
[09:43:39] [PASSED] 1.1
[09:43:39] [PASSED] 1.2
[09:43:39] [PASSED] 1.3
[09:43:39] [PASSED] 1.4
[09:43:39] [PASSED] 2.0
[09:43:39] [PASSED] 2.1
[09:43:39] [PASSED] 2.2
[09:43:39] === [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_inferred ===
[09:43:39] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override
[09:43:39] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_override_hdmi20
[09:43:39] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_at_limit
[09:43:39] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_off_limit
[09:43:39] [PASSED] drm_test_connector_hdmi_init_max_tmds_rate_no_version
[09:43:39] [PASSED] drm_test_connector_hdmi_init_scrambler_valid
[09:43:39] [PASSED] drm_test_connector_hdmi_init_scrambler_unsupported
[09:43:39] [PASSED] drm_test_connector_hdmi_init_scrambler_cb_ignored
[09:43:39] ==== drm_test_connector_hdmi_init_scrambler_missing_cb  ====
[09:43:39] [PASSED] scrambler_enable
[09:43:39] [PASSED] scrambler_disable
[09:43:39] [PASSED] scrambler_*
[09:43:39] === [PASSED] drm_test_connector_hdmi_init_scrambler_missing_cb ===
[09:43:39] ============ [PASSED] drmm_connector_hdmi_init =============
[09:43:39] ============= drmm_connector_init (3 subtests) =============
[09:43:39] [PASSED] drm_test_drmm_connector_init
[09:43:39] [PASSED] drm_test_drmm_connector_init_null_ddc
[09:43:39] ========= drm_test_drmm_connector_init_type_valid  =========
[09:43:39] [PASSED] Unknown
[09:43:39] [PASSED] VGA
[09:43:39] [PASSED] DVI-I
[09:43:39] [PASSED] DVI-D
[09:43:39] [PASSED] DVI-A
[09:43:39] [PASSED] Composite
[09:43:39] [PASSED] SVIDEO
[09:43:39] [PASSED] LVDS
[09:43:39] [PASSED] Component
[09:43:39] [PASSED] DIN
[09:43:39] [PASSED] DP
[09:43:39] [PASSED] HDMI-A
[09:43:39] [PASSED] HDMI-B
[09:43:39] [PASSED] TV
[09:43:39] [PASSED] eDP
[09:43:39] [PASSED] Virtual
[09:43:39] [PASSED] DSI
[09:43:39] [PASSED] DPI
[09:43:39] [PASSED] Writeback
[09:43:39] [PASSED] SPI
[09:43:39] [PASSED] USB
[09:43:39] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[09:43:39] =============== [PASSED] drmm_connector_init ===============
[09:43:39] ========= drm_connector_dynamic_init (6 subtests) ==========
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_init
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_init_properties
[09:43:39] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[09:43:39] [PASSED] Unknown
[09:43:39] [PASSED] VGA
[09:43:39] [PASSED] DVI-I
[09:43:39] [PASSED] DVI-D
[09:43:39] [PASSED] DVI-A
[09:43:39] [PASSED] Composite
[09:43:39] [PASSED] SVIDEO
[09:43:39] [PASSED] LVDS
[09:43:39] [PASSED] Component
[09:43:39] [PASSED] DIN
[09:43:39] [PASSED] DP
[09:43:39] [PASSED] HDMI-A
[09:43:39] [PASSED] HDMI-B
[09:43:39] [PASSED] TV
[09:43:39] [PASSED] eDP
[09:43:39] [PASSED] Virtual
[09:43:39] [PASSED] DSI
[09:43:39] [PASSED] DPI
[09:43:39] [PASSED] Writeback
[09:43:39] [PASSED] SPI
[09:43:39] [PASSED] USB
[09:43:39] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[09:43:39] ======== drm_test_drm_connector_dynamic_init_name  =========
[09:43:39] [PASSED] Unknown
[09:43:39] [PASSED] VGA
[09:43:39] [PASSED] DVI-I
[09:43:39] [PASSED] DVI-D
[09:43:39] [PASSED] DVI-A
[09:43:39] [PASSED] Composite
[09:43:39] [PASSED] SVIDEO
[09:43:39] [PASSED] LVDS
[09:43:39] [PASSED] Component
[09:43:39] [PASSED] DIN
[09:43:39] [PASSED] DP
[09:43:39] [PASSED] HDMI-A
[09:43:39] [PASSED] HDMI-B
[09:43:39] [PASSED] TV
[09:43:39] [PASSED] eDP
[09:43:39] [PASSED] Virtual
[09:43:39] [PASSED] DSI
[09:43:39] [PASSED] DPI
[09:43:39] [PASSED] Writeback
[09:43:39] [PASSED] SPI
[09:43:39] [PASSED] USB
[09:43:39] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[09:43:39] =========== [PASSED] drm_connector_dynamic_init ============
[09:43:39] ==== drm_connector_dynamic_register_early (4 subtests) =====
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[09:43:39] ====== [PASSED] drm_connector_dynamic_register_early =======
[09:43:39] ======= drm_connector_dynamic_register (7 subtests) ========
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[09:43:39] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[09:43:39] ========= [PASSED] drm_connector_dynamic_register ==========
[09:43:39] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[09:43:39] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[09:43:39] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[09:43:39] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[09:43:39] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[09:43:39] ========== drm_test_get_tv_mode_from_name_valid  ===========
[09:43:39] [PASSED] NTSC
[09:43:39] [PASSED] NTSC-443
[09:43:39] [PASSED] NTSC-J
[09:43:39] [PASSED] PAL
[09:43:39] [PASSED] PAL-M
[09:43:39] [PASSED] PAL-N
[09:43:39] [PASSED] SECAM
[09:43:39] [PASSED] Mono
[09:43:39] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[09:43:39] [PASSED] drm_test_get_tv_mode_from_name_truncated
[09:43:39] ============ [PASSED] drm_get_tv_mode_from_name ============
[09:43:39] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[09:43:39] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[09:43:39] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[09:43:39] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[09:43:39] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[09:43:39] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[09:43:39] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[09:43:39] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[09:43:39] [PASSED] VIC 96
[09:43:39] [PASSED] VIC 97
[09:43:39] [PASSED] VIC 101
[09:43:39] [PASSED] VIC 102
[09:43:39] [PASSED] VIC 106
[09:43:39] [PASSED] VIC 107
[09:43:39] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[09:43:39] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[09:43:39] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[09:43:39] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[09:43:39] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[09:43:39] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[09:43:39] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[09:43:39] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[09:43:39] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[09:43:39] [PASSED] Automatic
[09:43:39] [PASSED] Full
[09:43:39] [PASSED] Limited 16:235
[09:43:39] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[09:43:39] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[09:43:39] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[09:43:39] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[09:43:39] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[09:43:39] [PASSED] RGB
[09:43:39] [PASSED] YUV 4:2:0
[09:43:39] [PASSED] YUV 4:2:2
[09:43:39] [PASSED] YUV 4:4:4
[09:43:39] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[09:43:39] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[09:43:39] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[09:43:39] ============= drm_damage_helper (21 subtests) ==============
[09:43:39] [PASSED] drm_test_damage_iter_no_damage
[09:43:39] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[09:43:39] [PASSED] drm_test_damage_iter_no_damage_src_moved
[09:43:39] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[09:43:39] [PASSED] drm_test_damage_iter_no_damage_not_visible
[09:43:39] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[09:43:39] [PASSED] drm_test_damage_iter_no_damage_no_fb
[09:43:39] [PASSED] drm_test_damage_iter_simple_damage
[09:43:39] [PASSED] drm_test_damage_iter_single_damage
[09:43:39] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[09:43:39] [PASSED] drm_test_damage_iter_single_damage_outside_src
[09:43:39] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[09:43:39] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[09:43:39] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[09:43:39] [PASSED] drm_test_damage_iter_single_damage_src_moved
[09:43:39] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[09:43:39] [PASSED] drm_test_damage_iter_damage
[09:43:39] [PASSED] drm_test_damage_iter_damage_one_intersect
[09:43:39] [PASSED] drm_test_damage_iter_damage_one_outside
[09:43:39] [PASSED] drm_test_damage_iter_damage_src_moved
[09:43:39] [PASSED] drm_test_damage_iter_damage_not_visible
[09:43:39] ================ [PASSED] drm_damage_helper ================
[09:43:39] ============== drm_dp_mst_helper (3 subtests) ==============
[09:43:39] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[09:43:39] [PASSED] Clock 154000 BPP 30 DSC disabled
[09:43:39] [PASSED] Clock 234000 BPP 30 DSC disabled
[09:43:39] [PASSED] Clock 297000 BPP 24 DSC disabled
[09:43:39] [PASSED] Clock 332880 BPP 24 DSC enabled
[09:43:39] [PASSED] Clock 324540 BPP 24 DSC enabled
[09:43:39] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[09:43:39] ============== drm_test_dp_mst_calc_pbn_div  ===============
[09:43:39] [PASSED] Link rate 2000000 lane count 4
[09:43:39] [PASSED] Link rate 2000000 lane count 2
[09:43:39] [PASSED] Link rate 2000000 lane count 1
[09:43:39] [PASSED] Link rate 1350000 lane count 4
[09:43:39] [PASSED] Link rate 1350000 lane count 2
[09:43:39] [PASSED] Link rate 1350000 lane count 1
[09:43:39] [PASSED] Link rate 1000000 lane count 4
[09:43:39] [PASSED] Link rate 1000000 lane count 2
[09:43:39] [PASSED] Link rate 1000000 lane count 1
[09:43:39] [PASSED] Link rate 810000 lane count 4
[09:43:39] [PASSED] Link rate 810000 lane count 2
[09:43:39] [PASSED] Link rate 810000 lane count 1
[09:43:39] [PASSED] Link rate 540000 lane count 4
[09:43:39] [PASSED] Link rate 540000 lane count 2
[09:43:39] [PASSED] Link rate 540000 lane count 1
[09:43:39] [PASSED] Link rate 270000 lane count 4
[09:43:39] [PASSED] Link rate 270000 lane count 2
[09:43:39] [PASSED] Link rate 270000 lane count 1
[09:43:39] [PASSED] Link rate 162000 lane count 4
[09:43:39] [PASSED] Link rate 162000 lane count 2
[09:43:39] [PASSED] Link rate 162000 lane count 1
[09:43:39] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[09:43:39] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[09:43:39] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[09:43:39] [PASSED] DP_POWER_UP_PHY with port number
[09:43:39] [PASSED] DP_POWER_DOWN_PHY with port number
[09:43:39] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[09:43:39] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[09:43:39] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[09:43:39] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[09:43:39] [PASSED] DP_QUERY_PAYLOAD with port number
[09:43:39] [PASSED] DP_QUERY_PAYLOAD with VCPI
[09:43:39] [PASSED] DP_REMOTE_DPCD_READ with port number
[09:43:39] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[09:43:39] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[09:43:39] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[09:43:39] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[09:43:39] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[09:43:39] [PASSED] DP_REMOTE_I2C_READ with port number
[09:43:39] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[09:43:39] [PASSED] DP_REMOTE_I2C_READ with transactions array
[09:43:39] [PASSED] DP_REMOTE_I2C_WRITE with port number
[09:43:39] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[09:43:39] [PASSED] DP_REMOTE_I2C_WRITE with data array
[09:43:39] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[09:43:39] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[09:43:39] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[09:43:39] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[09:43:39] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[09:43:39] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[09:43:39] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[09:43:39] ================ [PASSED] drm_dp_mst_helper ================
[09:43:39] ================== drm_exec (7 subtests) ===================
[09:43:39] [PASSED] sanitycheck
[09:43:39] [PASSED] test_lock
[09:43:39] [PASSED] test_lock_unlock
[09:43:39] [PASSED] test_duplicates
[09:43:39] [PASSED] test_prepare
[09:43:39] [PASSED] test_prepare_array
[09:43:39] [PASSED] test_multiple_loops
[09:43:39] ==================== [PASSED] drm_exec =====================
[09:43:39] =========== drm_format_helper_test (17 subtests) ===========
[09:43:39] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[09:43:39] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[09:43:39] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[09:43:39] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[09:43:39] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[09:43:39] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[09:43:39] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[09:43:39] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[09:43:39] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[09:43:39] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[09:43:39] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[09:43:39] ============== drm_test_fb_xrgb8888_to_mono  ===============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[09:43:39] ==================== drm_test_fb_swab  =====================
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ================ [PASSED] drm_test_fb_swab =================
[09:43:39] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[09:43:39] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[09:43:39] [PASSED] single_pixel_source_buffer
[09:43:39] [PASSED] single_pixel_clip_rectangle
[09:43:39] [PASSED] well_known_colors
[09:43:39] [PASSED] destination_pitch
[09:43:39] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[09:43:39] ================= drm_test_fb_clip_offset  =================
[09:43:39] [PASSED] pass through
[09:43:39] [PASSED] horizontal offset
[09:43:39] [PASSED] vertical offset
[09:43:39] [PASSED] horizontal and vertical offset
[09:43:39] [PASSED] horizontal offset (custom pitch)
[09:43:39] [PASSED] vertical offset (custom pitch)
[09:43:39] [PASSED] horizontal and vertical offset (custom pitch)
[09:43:39] ============= [PASSED] drm_test_fb_clip_offset =============
[09:43:39] =================== drm_test_fb_memcpy  ====================
[09:43:39] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[09:43:39] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[09:43:39] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[09:43:39] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[09:43:39] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[09:43:39] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[09:43:39] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[09:43:39] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[09:43:39] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[09:43:39] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[09:43:39] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[09:43:39] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[09:43:39] =============== [PASSED] drm_test_fb_memcpy ================
[09:43:39] ============= [PASSED] drm_format_helper_test ==============
[09:43:39] ================= drm_format (18 subtests) =================
[09:43:39] [PASSED] drm_test_format_block_width_invalid
[09:43:39] [PASSED] drm_test_format_block_width_one_plane
[09:43:39] [PASSED] drm_test_format_block_width_two_plane
[09:43:39] [PASSED] drm_test_format_block_width_three_plane
[09:43:39] [PASSED] drm_test_format_block_width_tiled
[09:43:39] [PASSED] drm_test_format_block_height_invalid
[09:43:39] [PASSED] drm_test_format_block_height_one_plane
[09:43:39] [PASSED] drm_test_format_block_height_two_plane
[09:43:39] [PASSED] drm_test_format_block_height_three_plane
[09:43:39] [PASSED] drm_test_format_block_height_tiled
[09:43:39] [PASSED] drm_test_format_min_pitch_invalid
[09:43:39] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[09:43:39] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[09:43:39] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[09:43:39] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[09:43:39] [PASSED] drm_test_format_min_pitch_two_plane
[09:43:39] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[09:43:39] [PASSED] drm_test_format_min_pitch_tiled
[09:43:39] =================== [PASSED] drm_format ====================
[09:43:39] ============== drm_framebuffer (10 subtests) ===============
[09:43:39] ========== drm_test_framebuffer_check_src_coords  ==========
[09:43:39] [PASSED] Success: source fits into fb
[09:43:39] [PASSED] Fail: overflowing fb with x-axis coordinate
[09:43:39] [PASSED] Fail: overflowing fb with y-axis coordinate
[09:43:39] [PASSED] Fail: overflowing fb with source width
[09:43:39] [PASSED] Fail: overflowing fb with source height
[09:43:39] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[09:43:39] [PASSED] drm_test_framebuffer_cleanup
[09:43:39] =============== drm_test_framebuffer_create  ===============
[09:43:39] [PASSED] ABGR8888 normal sizes
[09:43:39] [PASSED] ABGR8888 max sizes
[09:43:39] [PASSED] ABGR8888 pitch greater than min required
[09:43:39] [PASSED] ABGR8888 pitch less than min required
[09:43:39] [PASSED] ABGR8888 Invalid width
[09:43:39] [PASSED] ABGR8888 Invalid buffer handle
[09:43:39] [PASSED] No pixel format
[09:43:39] [PASSED] ABGR8888 Width 0
[09:43:39] [PASSED] ABGR8888 Height 0
[09:43:39] [PASSED] ABGR8888 Out of bound height * pitch combination
[09:43:39] [PASSED] ABGR8888 Large buffer offset
[09:43:39] [PASSED] ABGR8888 Buffer offset for inexistent plane
[09:43:39] [PASSED] ABGR8888 Invalid flag
[09:43:39] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[09:43:39] [PASSED] ABGR8888 Valid buffer modifier
[09:43:39] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[09:43:39] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[09:43:39] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[09:43:39] [PASSED] NV12 Normal sizes
[09:43:39] [PASSED] NV12 Max sizes
[09:43:39] [PASSED] NV12 Invalid pitch
[09:43:39] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[09:43:39] [PASSED] NV12 different  modifier per-plane
[09:43:39] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[09:43:39] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[09:43:39] [PASSED] NV12 Modifier for inexistent plane
[09:43:39] [PASSED] NV12 Handle for inexistent plane
[09:43:39] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[09:43:39] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[09:43:39] [PASSED] YVU420 Normal sizes
[09:43:39] [PASSED] YVU420 Max sizes
[09:43:39] [PASSED] YVU420 Invalid pitch
[09:43:39] [PASSED] YVU420 Different pitches
[09:43:39] [PASSED] YVU420 Different buffer offsets/pitches
[09:43:39] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[09:43:39] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[09:43:39] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[09:43:39] [PASSED] YVU420 Valid modifier
[09:43:39] [PASSED] YVU420 Different modifiers per plane
[09:43:39] [PASSED] YVU420 Modifier for inexistent plane
[09:43:39] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[09:43:39] [PASSED] X0L2 Normal sizes
[09:43:39] [PASSED] X0L2 Max sizes
[09:43:39] [PASSED] X0L2 Invalid pitch
[09:43:39] [PASSED] X0L2 Pitch greater than minimum required
[09:43:39] [PASSED] X0L2 Handle for inexistent plane
[09:43:39] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[09:43:39] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[09:43:39] [PASSED] X0L2 Valid modifier
[09:43:39] [PASSED] X0L2 Modifier for inexistent plane
[09:43:39] =========== [PASSED] drm_test_framebuffer_create ===========
[09:43:39] [PASSED] drm_test_framebuffer_free
[09:43:39] [PASSED] drm_test_framebuffer_init
[09:43:39] [PASSED] drm_test_framebuffer_init_bad_format
[09:43:39] [PASSED] drm_test_framebuffer_init_dev_mismatch
[09:43:39] [PASSED] drm_test_framebuffer_lookup
[09:43:39] [PASSED] drm_test_framebuffer_lookup_inexistent
[09:43:39] [PASSED] drm_test_framebuffer_modifiers_not_supported
[09:43:39] ================= [PASSED] drm_framebuffer =================
[09:43:39] ================ drm_gem_shmem (8 subtests) ================
[09:43:39] [PASSED] drm_gem_shmem_test_obj_create
[09:43:39] [PASSED] drm_gem_shmem_test_obj_create_private
[09:43:39] [PASSED] drm_gem_shmem_test_pin_pages
[09:43:39] [PASSED] drm_gem_shmem_test_vmap
[09:43:39] [PASSED] drm_gem_shmem_test_get_sg_table
[09:43:39] [PASSED] drm_gem_shmem_test_get_pages_sgt
[09:43:39] [PASSED] drm_gem_shmem_test_madvise
[09:43:39] [PASSED] drm_gem_shmem_test_purge
[09:43:39] ================== [PASSED] drm_gem_shmem ==================
[09:43:39] === drm_atomic_helper_connector_hdmi_check (34 subtests) ===
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[09:43:39] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[09:43:39] [PASSED] Automatic
[09:43:39] [PASSED] Full
[09:43:39] [PASSED] Limited 16:235
[09:43:39] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[09:43:39] [PASSED] drm_test_check_disable_connector
[09:43:39] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[09:43:39] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[09:43:39] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[09:43:39] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[09:43:39] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[09:43:39] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[09:43:39] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[09:43:39] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[09:43:39] [PASSED] drm_test_check_output_bpc_dvi
[09:43:39] [PASSED] drm_test_check_output_bpc_format_vic_1
[09:43:39] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[09:43:39] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[09:43:39] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[09:43:39] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[09:43:39] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[09:43:39] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[09:43:39] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[09:43:39] [PASSED] drm_test_check_scrambler_needed_low_rate
[09:43:39] [PASSED] drm_test_check_scrambler_needed_high_rate
[09:43:39] [PASSED] drm_test_check_scrambler_needed_yuv420
[09:43:39] [PASSED] drm_test_check_scrambler_needed_deep_color
[09:43:39] [PASSED] drm_test_check_scrambler_needed_cleared
[09:43:39] ============ drm_test_check_hdmi_color_format  =============
[09:43:39] [PASSED] AUTO -> RGB
[09:43:39] [PASSED] YCBCR422 -> YUV422
[09:43:39] [PASSED] YCBCR420 -> YUV420
[09:43:39] [PASSED] YCBCR444 -> YUV444
[09:43:39] [PASSED] RGB -> RGB
[09:43:39] ======== [PASSED] drm_test_check_hdmi_color_format =========
[09:43:39] ======== drm_test_check_hdmi_color_format_420_only  ========
[09:43:39] [PASSED] RGB should fail
[09:43:39] [PASSED] YUV444 should fail
[09:43:39] [PASSED] YUV422 should fail
[09:43:39] [PASSED] YUV420 should work
[09:43:39] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[09:43:39] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[09:43:39] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[09:43:39] [PASSED] drm_test_check_broadcast_rgb_value
[09:43:39] [PASSED] drm_test_check_bpc_8_value
[09:43:39] [PASSED] drm_test_check_bpc_10_value
[09:43:39] [PASSED] drm_test_check_bpc_12_value
[09:43:39] [PASSED] drm_test_check_format_value
[09:43:39] [PASSED] drm_test_check_tmds_char_value
[09:43:39] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[09:43:39]  drm_atomic_helper_connector_hdmi_mode_valid (10 subtests) =
[09:43:39] [PASSED] drm_test_check_mode_valid
[09:43:39] [PASSED] drm_test_check_mode_valid_reject
[09:43:39] [PASSED] drm_test_check_mode_valid_reject_rate
[09:43:39] [PASSED] drm_test_check_mode_valid_reject_max_clock
[09:43:39] [PASSED] drm_test_check_mode_valid_reject_inferred_max_tmds_char_rate
[09:43:39] [PASSED] drm_test_check_mode_valid_connector_max_tmds_char_rate_precedes_driver_hook
[09:43:39] [PASSED] drm_test_check_mode_valid_driver_hook_limits_connector_max_tmds_char_rate
[09:43:39] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[09:43:39] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[09:43:39] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[09:43:39] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[09:43:39] = drm_atomic_helper_connector_hdmi_infoframes (6 subtests) =
[09:43:39] [PASSED] drm_test_check_infoframes
[09:43:39] ============== drm_test_check_spd_infoframe  ===============
[09:43:39] [PASSED] shorter-than-field
[09:43:39] [PASSED] whole-field
[09:43:39] ========== [PASSED] drm_test_check_spd_infoframe ===========
[09:43:39] [PASSED] drm_test_check_reject_avi_infoframe
[09:43:39] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[09:43:39] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[09:43:39] [PASSED] drm_test_check_reject_audio_infoframe
[09:43:39] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[09:43:39] ================= drm_managed (2 subtests) =================
[09:43:39] [PASSED] drm_test_managed_release_action
[09:43:39] [PASSED] drm_test_managed_run_action
[09:43:39] =================== [PASSED] drm_managed ===================
[09:43:39] =================== drm_mm (6 subtests) ====================
[09:43:39] [PASSED] drm_test_mm_init
[09:43:39] [PASSED] drm_test_mm_debug
[09:43:39] [PASSED] drm_test_mm_align32
[09:43:39] [PASSED] drm_test_mm_align64
[09:43:39] [PASSED] drm_test_mm_lowest
[09:43:39] [PASSED] drm_test_mm_highest
[09:43:39] ===================== [PASSED] drm_mm ======================
[09:43:39] ============= drm_modes_analog_tv (5 subtests) =============
[09:43:39] [PASSED] drm_test_modes_analog_tv_mono_576i
[09:43:39] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[09:43:39] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[09:43:39] [PASSED] drm_test_modes_analog_tv_pal_576i
[09:43:39] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[09:43:39] =============== [PASSED] drm_modes_analog_tv ===============
[09:43:39] ============== drm_panic_helper (3 subtests) ===============
[09:43:39] ============= drm_test_panic_screen_user_map  ==============
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[09:43:39] ========= [PASSED] drm_test_panic_screen_user_map ==========
[09:43:39] ============= drm_test_panic_screen_user_page  =============
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[09:43:39] ========= [PASSED] drm_test_panic_screen_user_page =========
[09:43:39] ========== drm_test_panic_screen_user_set_pixel  ===========
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[09:43:39] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[09:43:39] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[09:43:39] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[09:43:39] ================ [PASSED] drm_panic_helper =================
[09:43:39] ============== drm_plane_helper (2 subtests) ===============
[09:43:39] =============== drm_test_check_plane_state  ================
[09:43:39] [PASSED] clipping_simple
[09:43:39] [PASSED] clipping_rotate_reflect
[09:43:39] [PASSED] positioning_simple
[09:43:39] [PASSED] upscaling
[09:43:39] [PASSED] downscaling
[09:43:39] [PASSED] rounding1
[09:43:39] [PASSED] rounding2
[09:43:39] [PASSED] rounding3
[09:43:39] [PASSED] rounding4
[09:43:39] =========== [PASSED] drm_test_check_plane_state ============
[09:43:39] =========== drm_test_check_invalid_plane_state  ============
[09:43:39] [PASSED] positioning_invalid
[09:43:39] [PASSED] upscaling_invalid
[09:43:39] [PASSED] downscaling_invalid
[09:43:39] ======= [PASSED] drm_test_check_invalid_plane_state ========
[09:43:39] ================ [PASSED] drm_plane_helper =================
[09:43:39] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[09:43:39] ====== drm_test_connector_helper_tv_get_modes_check  =======
[09:43:39] [PASSED] None
[09:43:39] [PASSED] PAL
[09:43:39] [PASSED] NTSC
[09:43:39] [PASSED] Both, NTSC Default
[09:43:39] [PASSED] Both, PAL Default
[09:43:39] [PASSED] Both, NTSC Default, with PAL on command-line
[09:43:39] [PASSED] Both, PAL Default, with NTSC on command-line
[09:43:39] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[09:43:39] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[09:43:39] ================== drm_rect (10 subtests) ==================
[09:43:39] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[09:43:39] [PASSED] drm_test_rect_clip_scaled_not_clipped
[09:43:39] [PASSED] drm_test_rect_clip_scaled_clipped
[09:43:39] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[09:43:39] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[09:43:39] ================= drm_test_rect_intersect  =================
[09:43:39] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[09:43:39] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[09:43:39] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[09:43:39] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[09:43:39] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[09:43:39] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[09:43:39] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[09:43:39] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[09:43:39] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[09:43:39] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[09:43:39] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[09:43:39] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[09:43:39] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[09:43:39] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[09:43:39] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[09:43:39] ============= [PASSED] drm_test_rect_intersect =============
[09:43:39] ================ drm_test_rect_calc_hscale  ================
[09:43:39] [PASSED] normal use
[09:43:39] [PASSED] out of max range
[09:43:39] [PASSED] out of min range
[09:43:39] [PASSED] zero dst
[09:43:39] [PASSED] negative src
[09:43:39] [PASSED] negative dst
[09:43:39] ============ [PASSED] drm_test_rect_calc_hscale ============
[09:43:39] ================ drm_test_rect_calc_vscale  ================
[09:43:39] [PASSED] normal use
[09:43:39] [PASSED] out of max range
[09:43:39] [PASSED] out of min range
[09:43:39] [PASSED] zero dst
[09:43:39] [PASSED] negative src
[09:43:39] [PASSED] negative dst
[09:43:39] ============ [PASSED] drm_test_rect_calc_vscale ============
[09:43:39] ================== drm_test_rect_rotate  ===================
[09:43:39] [PASSED] reflect-x
[09:43:39] [PASSED] reflect-y
[09:43:39] [PASSED] rotate-0
[09:43:39] [PASSED] rotate-90
[09:43:39] [PASSED] rotate-180
[09:43:39] [PASSED] rotate-270
[09:43:39] ============== [PASSED] drm_test_rect_rotate ===============
[09:43:39] ================ drm_test_rect_rotate_inv  =================
[09:43:39] [PASSED] reflect-x
[09:43:39] [PASSED] reflect-y
[09:43:39] [PASSED] rotate-0
[09:43:39] [PASSED] rotate-90
[09:43:39] [PASSED] rotate-180
[09:43:39] [PASSED] rotate-270
[09:43:39] ============ [PASSED] drm_test_rect_rotate_inv =============
[09:43:39] ==================== [PASSED] drm_rect =====================
[09:43:39] ============ drm_sysfb_modeset_test (1 subtest) ============
[09:43:39] ============ drm_test_sysfb_build_fourcc_list  =============
[09:43:39] [PASSED] no native formats
[09:43:39] [PASSED] XRGB8888 as native format
[09:43:39] [PASSED] remove duplicates
[09:43:39] [PASSED] convert alpha formats
[09:43:39] [PASSED] random formats
[09:43:39] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[09:43:39] ============= [PASSED] drm_sysfb_modeset_test ==============
[09:43:39] ================== drm_fixp (2 subtests) ===================
[09:43:39] [PASSED] drm_test_int2fixp
[09:43:39] [PASSED] drm_test_sm2fixp
[09:43:39] ==================== [PASSED] drm_fixp =====================
[09:43:39] ============================================================
[09:43:39] Testing complete. Ran 701 tests: passed: 701
[09:43:39] Elapsed time: 28.638s total, 2.556s configuring, 25.763s building, 0.314s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[09:43:39] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[09:43:42] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[09:43:52] Starting KUnit Kernel (1/1)...
[09:43:52] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[09:43:52] ================= ttm_device (5 subtests) ==================
[09:43:52] [PASSED] ttm_device_init_basic
[09:43:52] [PASSED] ttm_device_init_multiple
[09:43:52] [PASSED] ttm_device_fini_basic
[09:43:52] [PASSED] ttm_device_init_no_vma_man
[09:43:52] ================== ttm_device_init_pools  ==================
[09:43:52] [PASSED] No DMA allocations, no DMA32 required
[09:43:52] [PASSED] DMA allocations, DMA32 required
[09:43:52] [PASSED] No DMA allocations, DMA32 required
[09:43:52] [PASSED] DMA allocations, no DMA32 required
[09:43:52] ============== [PASSED] ttm_device_init_pools ==============
[09:43:52] =================== [PASSED] ttm_device ====================
[09:43:52] ================== ttm_pool (8 subtests) ===================
[09:43:52] ================== ttm_pool_alloc_basic  ===================
[09:43:52] [PASSED] One page
[09:43:52] [PASSED] More than one page
[09:43:52] [PASSED] Above the allocation limit
[09:43:52] [PASSED] One page, with coherent DMA mappings enabled
[09:43:52] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[09:43:52] ============== [PASSED] ttm_pool_alloc_basic ===============
[09:43:52] ============== ttm_pool_alloc_basic_dma_addr  ==============
[09:43:52] [PASSED] One page
[09:43:52] [PASSED] More than one page
[09:43:52] [PASSED] Above the allocation limit
[09:43:52] [PASSED] One page, with coherent DMA mappings enabled
[09:43:52] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[09:43:52] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[09:43:52] [PASSED] ttm_pool_alloc_order_caching_match
[09:43:52] [PASSED] ttm_pool_alloc_caching_mismatch
[09:43:52] [PASSED] ttm_pool_alloc_order_mismatch
[09:43:52] [PASSED] ttm_pool_free_dma_alloc
[09:43:52] [PASSED] ttm_pool_free_no_dma_alloc
[09:43:52] [PASSED] ttm_pool_fini_basic
[09:43:52] ==================== [PASSED] ttm_pool =====================
[09:43:52] ================ ttm_resource (8 subtests) =================
[09:43:52] ================= ttm_resource_init_basic  =================
[09:43:52] [PASSED] Init resource in TTM_PL_SYSTEM
[09:43:52] [PASSED] Init resource in TTM_PL_VRAM
[09:43:52] [PASSED] Init resource in a private placement
[09:43:52] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[09:43:52] ============= [PASSED] ttm_resource_init_basic =============
[09:43:52] [PASSED] ttm_resource_init_pinned
[09:43:52] [PASSED] ttm_resource_fini_basic
[09:43:52] [PASSED] ttm_resource_manager_init_basic
[09:43:52] [PASSED] ttm_resource_manager_usage_basic
[09:43:52] [PASSED] ttm_resource_manager_set_used_basic
[09:43:52] [PASSED] ttm_sys_man_alloc_basic
[09:43:52] [PASSED] ttm_sys_man_free_basic
[09:43:52] ================== [PASSED] ttm_resource ===================
[09:43:52] =================== ttm_tt (15 subtests) ===================
[09:43:52] ==================== ttm_tt_init_basic  ====================
[09:43:52] [PASSED] Page-aligned size
[09:43:52] [PASSED] Extra pages requested
[09:43:52] ================ [PASSED] ttm_tt_init_basic ================
[09:43:52] [PASSED] ttm_tt_init_misaligned
[09:43:52] [PASSED] ttm_tt_fini_basic
[09:43:52] [PASSED] ttm_tt_fini_sg
[09:43:52] [PASSED] ttm_tt_fini_shmem
[09:43:52] [PASSED] ttm_tt_create_basic
[09:43:52] [PASSED] ttm_tt_create_invalid_bo_type
[09:43:52] [PASSED] ttm_tt_create_ttm_exists
[09:43:52] [PASSED] ttm_tt_create_failed
[09:43:52] [PASSED] ttm_tt_destroy_basic
[09:43:52] [PASSED] ttm_tt_populate_null_ttm
[09:43:52] [PASSED] ttm_tt_populate_populated_ttm
[09:43:52] [PASSED] ttm_tt_unpopulate_basic
[09:43:52] [PASSED] ttm_tt_unpopulate_empty_ttm
[09:43:52] [PASSED] ttm_tt_swapin_basic
[09:43:52] ===================== [PASSED] ttm_tt ======================
[09:43:52] =================== ttm_bo (14 subtests) ===================
[09:43:52] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[09:43:52] [PASSED] Cannot be interrupted and sleeps
[09:43:52] [PASSED] Cannot be interrupted, locks straight away
[09:43:52] [PASSED] Can be interrupted, sleeps
[09:43:52] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[09:43:52] [PASSED] ttm_bo_reserve_locked_no_sleep
[09:43:52] [PASSED] ttm_bo_reserve_no_wait_ticket
[09:43:52] [PASSED] ttm_bo_reserve_double_resv
[09:43:52] [PASSED] ttm_bo_reserve_interrupted
[09:43:52] [PASSED] ttm_bo_reserve_deadlock
[09:43:52] [PASSED] ttm_bo_unreserve_basic
[09:43:52] [PASSED] ttm_bo_unreserve_pinned
[09:43:52] [PASSED] ttm_bo_unreserve_bulk
[09:43:52] [PASSED] ttm_bo_fini_basic
[09:43:52] [PASSED] ttm_bo_fini_shared_resv
[09:43:52] [PASSED] ttm_bo_pin_basic
[09:43:52] [PASSED] ttm_bo_pin_unpin_resource
[09:43:52] [PASSED] ttm_bo_multiple_pin_one_unpin
[09:43:52] ===================== [PASSED] ttm_bo ======================
[09:43:52] ============== ttm_bo_validate (22 subtests) ===============
[09:43:52] ============== ttm_bo_init_reserved_sys_man  ===============
[09:43:52] [PASSED] Buffer object for userspace
[09:43:52] [PASSED] Kernel buffer object
[09:43:52] [PASSED] Shared buffer object
[09:43:52] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[09:43:52] ============== ttm_bo_init_reserved_mock_man  ==============
[09:43:52] [PASSED] Buffer object for userspace
[09:43:52] [PASSED] Kernel buffer object
[09:43:52] [PASSED] Shared buffer object
[09:43:52] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[09:43:52] [PASSED] ttm_bo_init_reserved_resv
[09:43:52] ================== ttm_bo_validate_basic  ==================
[09:43:52] [PASSED] Buffer object for userspace
[09:43:52] [PASSED] Kernel buffer object
[09:43:52] [PASSED] Shared buffer object
[09:43:52] ============== [PASSED] ttm_bo_validate_basic ==============
[09:43:52] [PASSED] ttm_bo_validate_invalid_placement
[09:43:52] ============= ttm_bo_validate_same_placement  ==============
[09:43:52] [PASSED] System manager
[09:43:52] [PASSED] VRAM manager
[09:43:52] ========= [PASSED] ttm_bo_validate_same_placement ==========
[09:43:52] [PASSED] ttm_bo_validate_failed_alloc
[09:43:52] [PASSED] ttm_bo_validate_pinned
[09:43:52] [PASSED] ttm_bo_validate_busy_placement
[09:43:52] ================ ttm_bo_validate_multihop  =================
[09:43:52] [PASSED] Buffer object for userspace
[09:43:52] [PASSED] Kernel buffer object
[09:43:52] [PASSED] Shared buffer object
[09:43:52] ============ [PASSED] ttm_bo_validate_multihop =============
[09:43:52] ========== ttm_bo_validate_no_placement_signaled  ==========
[09:43:52] [PASSED] Buffer object in system domain, no page vector
[09:43:52] [PASSED] Buffer object in system domain with an existing page vector
[09:43:52] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[09:43:52] ======== ttm_bo_validate_no_placement_not_signaled  ========
[09:43:52] [PASSED] Buffer object for userspace
[09:43:52] [PASSED] Kernel buffer object
[09:43:52] [PASSED] Shared buffer object
[09:43:52] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[09:43:52] [PASSED] ttm_bo_validate_move_fence_signaled
[09:43:52] ========= ttm_bo_validate_move_fence_not_signaled  =========
[09:43:52] [PASSED] Waits for GPU
[09:43:52] [PASSED] Tries to lock straight away
[09:43:52] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[09:43:52] [PASSED] ttm_bo_validate_swapout
[09:43:52] [PASSED] ttm_bo_validate_happy_evict
[09:43:52] [PASSED] ttm_bo_validate_all_pinned_evict
[09:43:52] [PASSED] ttm_bo_validate_allowed_only_evict
[09:43:52] [PASSED] ttm_bo_validate_deleted_evict
[09:43:52] [PASSED] ttm_bo_validate_busy_domain_evict
[09:43:52] [PASSED] ttm_bo_validate_evict_gutting
[09:43:52] [PASSED] ttm_bo_validate_recursive_evict
[09:43:52] ================= [PASSED] ttm_bo_validate =================
[09:43:52] ============================================================
[09:43:52] Testing complete. Ran 102 tests: passed: 102
[09:43:52] Elapsed time: 13.233s total, 2.616s configuring, 10.352s building, 0.224s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[09:43:52] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[09:43:55] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[09:44:04] Starting KUnit Kernel (1/1)...
[09:44:04] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[09:44:04] =============== dma-buf-fence (12 subtests) ================
[09:44:04] [PASSED] test_sanitycheck
[09:44:04] [PASSED] test_signaling
[09:44:04] [PASSED] test_add_callback
[09:44:04] [PASSED] test_late_add_callback
[09:44:04] [PASSED] test_rm_callback
[09:44:04] [PASSED] test_late_rm_callback
[09:44:04] [PASSED] test_status
[09:44:04] [PASSED] test_error
[09:44:04] [PASSED] test_wait
[09:44:04] [PASSED] test_wait_timeout
[09:44:04] [PASSED] test_stub
[09:44:04] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[09:44:04] ================== [PASSED] dma-buf-fence ==================
[09:44:04] ============ dma-buf-fence-chain (11 subtests) =============
[09:44:04] [PASSED] test_sanitycheck
[09:44:04] [PASSED] test_find_seqno
[09:44:04] [PASSED] test_find_signaled
[09:44:04] [PASSED] test_find_out_of_order
[09:44:09] [PASSED] test_find_gap
[09:44:09] [PASSED] test_find_race
[09:44:09] [PASSED] test_signal_forward
[09:44:09] [PASSED] test_signal_backward
[09:44:09] [PASSED] test_wait_forward
[09:44:09] [PASSED] test_wait_backward
[09:44:09] [PASSED] test_wait_random
[09:44:09] =============== [PASSED] dma-buf-fence-chain ===============
[09:44:09] ============ dma-buf-fence-unwrap (11 subtests) ============
[09:44:09] [PASSED] test_sanitycheck
[09:44:09] [PASSED] test_unwrap_array
[09:44:09] [PASSED] test_unwrap_chain
[09:44:09] [PASSED] test_unwrap_chain_array
[09:44:09] [PASSED] test_unwrap_merge
[09:44:09] [PASSED] test_unwrap_merge_duplicate
[09:44:09] [PASSED] test_unwrap_merge_seqno
[09:44:09] [PASSED] test_unwrap_merge_order
[09:44:09] [PASSED] test_unwrap_merge_complex
[09:44:09] [PASSED] test_unwrap_merge_complex_seqno
[09:44:09] [PASSED] test_dedup_empty
[09:44:09] ============== [PASSED] dma-buf-fence-unwrap ===============
[09:44:09] ================ dma-buf-resv (5 subtests) =================
[09:44:09] [PASSED] test_sanitycheck
[09:44:09] ===================== test_signaling  ======================
[09:44:09] [PASSED] kernel
[09:44:09] [PASSED] write
[09:44:09] [PASSED] read
[09:44:09] [PASSED] bookkeep
[09:44:09] ================= [PASSED] test_signaling ==================
[09:44:09] ====================== test_for_each  ======================
[09:44:09] [PASSED] kernel
[09:44:09] [PASSED] write
[09:44:09] [PASSED] read
[09:44:09] [PASSED] bookkeep
[09:44:09] ================== [PASSED] test_for_each ==================
[09:44:09] ================= test_for_each_unlocked  ==================
[09:44:09] [PASSED] kernel
[09:44:09] [PASSED] write
[09:44:09] [PASSED] read
[09:44:09] [PASSED] bookkeep
[09:44:09] ============= [PASSED] test_for_each_unlocked ==============
[09:44:09] ===================== test_get_fences  =====================
[09:44:09] [PASSED] kernel
[09:44:09] [PASSED] write
[09:44:09] [PASSED] read
[09:44:09] [PASSED] bookkeep
[09:44:09] ================= [PASSED] test_get_fences =================
[09:44:09] ================== [PASSED] dma-buf-resv ===================
[09:44:09] ============================================================
[09:44:09] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[09:44:09] Elapsed time: 16.740s total, 2.578s configuring, 8.891s building, 5.259s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


