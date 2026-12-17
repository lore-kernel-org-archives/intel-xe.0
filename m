Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5F2606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 21:08:25 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F72010EA6F;
	Thu, 17 Dec 2026 21:08:25 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A08610EA6F;
 Thu, 17 Dec 2026 21:08:24 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_series_starting_with_=5Bv2=2C1?=
 =?utf-8?q?/1=5D_drm/xe/wa=3A_Implement_Wa=5F15019958655?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Harish Chegondi" <harish.chegondi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 21:08:24 -0000
Message-ID: <179754170455.24713.10462608036994130514@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <d0ad8bdc7daf9759f8d674acea7851e95ab3291c.1797540510.git.harish.chegondi@intel.com>
In-Reply-To: <d0ad8bdc7daf9759f8d674acea7851e95ab3291c.1797540510.git.harish.chegondi@intel.com>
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

Series: series starting with [v2,1/1] drm/xe/wa: Implement Wa_15019958655
URL   : https://patchwork.freedesktop.org/series/182071/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[21:06:10] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[21:06:15] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[21:06:36] Starting KUnit Kernel (1/1)...
[21:06:36] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[21:06:36] ================= gpu_buddy (15 subtests) ==================
[21:06:36] [PASSED] gpu_test_buddy_alloc_limit
[21:06:36] [PASSED] gpu_test_buddy_alloc_optimistic
[21:06:36] [PASSED] gpu_test_buddy_alloc_pessimistic
[21:06:36] [PASSED] gpu_test_buddy_alloc_pathological
[21:06:36] [PASSED] gpu_test_buddy_alloc_contiguous
[21:06:36] [PASSED] gpu_test_buddy_alloc_clear
[21:06:36] [PASSED] gpu_test_buddy_alloc_range
[21:06:36] [PASSED] gpu_test_buddy_alloc_range_bias
[21:06:36] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[21:06:37] [PASSED] gpu_test_buddy_fragmentation_performance
[21:06:38] [PASSED] gpu_test_buddy_dirty_tracker_performance
[21:06:38] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[21:06:38] [PASSED] gpu_test_buddy_offset_aligned_allocation
[21:06:38] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[21:06:38] [PASSED] gpu_test_buddy_addr_to_block
[21:06:38] ==================== [PASSED] gpu_buddy ====================
[21:06:38] ============================================================
[21:06:38] Testing complete. Ran 15 tests: passed: 15
[21:06:38] Elapsed time: 28.311s total, 5.089s configuring, 20.954s building, 2.219s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[21:06:38] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[21:06:41] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[21:07:20] Starting KUnit Kernel (1/1)...
[21:07:20] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[21:07:20] ================ xe_ggtt_iov (10 subtests) =================
[21:07:20] [PASSED] init_shared_pf
[21:07:20] [PASSED] init_partial_overlap
[21:07:20] [PASSED] alloc_usable_pool_low
[21:07:20] [PASSED] alloc_shareable_pool_high
[21:07:20] [PASSED] alloc_partial_overlap
[21:07:20] [PASSED] alloc_partial_overlap_usable_full
[21:07:20] [PASSED] alloc_partial_overlap_shareable_full
[21:07:20] [PASSED] alloc_shareable_pool_unavailable
[21:07:20] [PASSED] alloc_shareable_pool_oversized
[21:07:20] [PASSED] alloc_shareable_aligned_addr
[21:07:20] =================== [PASSED] xe_ggtt_iov ===================
[21:07:20] =================== xe_ggtt (3 subtests) ===================
[21:07:20] [PASSED] init_native
[21:07:20] [PASSED] alloc_usable_pool_native
[21:07:20] [PASSED] alloc_usable_pool_oversized
[21:07:20] ===================== [PASSED] xe_ggtt =====================
[21:07:20] ================== guc_buf (11 subtests) ===================
[21:07:20] [PASSED] test_smallest
[21:07:20] [PASSED] test_largest
[21:07:20] [PASSED] test_granular
[21:07:20] [PASSED] test_unique
[21:07:20] [PASSED] test_overlap
[21:07:20] [PASSED] test_reusable
[21:07:20] [PASSED] test_too_big
[21:07:20] [PASSED] test_flush
[21:07:20] [PASSED] test_lookup
[21:07:20] [PASSED] test_data
[21:07:20] [PASSED] test_class
[21:07:20] ===================== [PASSED] guc_buf =====================
[21:07:20] =================== guc_dbm (9 subtests) ===================
[21:07:20] [PASSED] test_init_out_of_range
[21:07:20] [PASSED] test_empty
[21:07:20] [PASSED] test_default
[21:07:20] ======================== test_size  ========================
[21:07:20] [PASSED] 4
[21:07:20] [PASSED] 8
[21:07:20] [PASSED] 32
[21:07:20] [PASSED] 256
[21:07:20] ==================== [PASSED] test_size ====================
[21:07:20] ======================= test_reuse  ========================
[21:07:20] [PASSED] 4
[21:07:20] [PASSED] 8
[21:07:20] [PASSED] 32
[21:07:20] [PASSED] 256
[21:07:20] =================== [PASSED] test_reuse ====================
[21:07:20] =================== test_range_overlap  ====================
[21:07:20] [PASSED] 4
[21:07:20] [PASSED] 8
[21:07:20] [PASSED] 32
[21:07:20] [PASSED] 256
[21:07:20] =============== [PASSED] test_range_overlap ================
[21:07:20] =================== test_range_compact  ====================
[21:07:20] [PASSED] 4
[21:07:20] [PASSED] 8
[21:07:20] [PASSED] 32
[21:07:20] [PASSED] 256
[21:07:20] =============== [PASSED] test_range_compact ================
[21:07:20] [PASSED] test_used_usable
[21:07:20] [PASSED] test_release_usable_range
[21:07:20] ===================== [PASSED] guc_dbm =====================
[21:07:20] ================= guc_dbm_pf (15 subtests) =================
[21:07:20] [PASSED] test_init_shared
[21:07:20] ==================== test_range_spare  =====================
[21:07:20] [PASSED] 4
[21:07:20] [PASSED] 8
[21:07:20] [PASSED] 32
[21:07:20] [PASSED] 256
[21:07:20] ================ [PASSED] test_range_spare =================
[21:07:20] [PASSED] test_limits
[21:07:20] [PASSED] test_overlap
[21:07:20] [PASSED] test_overlap_alloc
[21:07:20] [PASSED] test_overlap_release
[21:07:20] [PASSED] test_overlap_partial_init
[21:07:20] [PASSED] test_overlap_partial_shared_range_blocking
[21:07:20] [PASSED] test_used_shareable
[21:07:20] [PASSED] test_used_mixed
[21:07:20] [PASSED] test_release_shareable_range
[21:07:20] [PASSED] test_split_boundaries
[21:07:20] [PASSED] test_shareable_quota
[21:07:20] [PASSED] test_shareable_spare
[21:07:20] [PASSED] test_shareable_spare_fragmented_tail
[21:07:20] =================== [PASSED] guc_dbm_pf ====================
[21:07:20] ================== guc_idm (22 subtests) ===================
[21:07:20] [PASSED] bad_init
[21:07:20] [PASSED] no_init
[21:07:20] [PASSED] init_fini
[21:07:20] [PASSED] check_init_small
[21:07:20] [PASSED] check_init_shared
[21:07:20] [PASSED] check_used
[21:07:20] [PASSED] check_quota
[21:07:20] [PASSED] check_all
[21:07:20] [PASSED] check_limits
[21:07:20] [PASSED] check_overlap
[21:07:20] [PASSED] check_overlap_alloc
[21:07:20] [PASSED] check_overlap_release
[21:07:20] [PASSED] check_overlap_partial_init
[21:07:20] [PASSED] check_overlap_partial_shared_range_blocking
[21:07:20] [PASSED] check_used_usable
[21:07:20] [PASSED] check_used_shareable
[21:07:20] [PASSED] check_used_mixed
[21:07:20] [PASSED] check_release_usable_range
[21:07:20] [PASSED] check_release_shareable_range
[21:07:20] [PASSED] check_split_boundaries
[21:07:20] [PASSED] check_shareable_spare
[21:07:20] [PASSED] check_shareable_spare_fragmented_tail
[21:07:20] ===================== [PASSED] guc_idm =====================
[21:07:20] ============== guc_klv_helpers (13 subtests) ===============
[21:07:20] [PASSED] test_count
[21:07:20] [PASSED] test_encode_u32
[21:07:20] [PASSED] test_encode_u64
[21:07:20] [PASSED] test_encode_string
[21:07:20] [PASSED] test_encode_object_raw
[21:07:20] [PASSED] test_encode_object_klv
[21:07:20] [PASSED] test_encode_object_nested
[21:07:20] [PASSED] test_encode_object_basic
[21:07:20] ===================== test_decode_u16  =====================
[21:07:20] [PASSED] empty
[21:07:20] [PASSED] valid
[21:07:20] [PASSED] max
[21:07:20] [PASSED] big
[21:07:20] [PASSED] long
[21:07:20] ================= [PASSED] test_decode_u16 =================
[21:07:20] ===================== test_decode_u32  =====================
[21:07:20] [PASSED] empty
[21:07:20] [PASSED] valid
[21:07:20] [PASSED] max
[21:07:20] [PASSED] long
[21:07:20] ================= [PASSED] test_decode_u32 =================
[21:07:20] ===================== test_decode_u64  =====================
[21:07:20] [PASSED] empty
[21:07:20] [PASSED] short
[21:07:20] [PASSED] valid
[21:07:20] [PASSED] max
[21:07:20] [PASSED] long
[21:07:20] ================= [PASSED] test_decode_u64 =================
[21:07:20] ===================== test_decode_str  =====================
[21:07:20] [PASSED] empty
[21:07:20] [PASSED] one
[21:07:20] [PASSED] one_trash
[21:07:20] [PASSED] two
[21:07:20] [PASSED] two_trash
[21:07:20] [PASSED] three
[21:07:20] [PASSED] dword
[21:07:20] [PASSED] four
[21:07:20] [PASSED] five
[21:07:20] [PASSED] six
[21:07:20] [PASSED] seven
[21:07:20] [PASSED] qword
[21:07:20] ================= [PASSED] test_decode_str =================
[21:07:20] [PASSED] test_print
[21:07:20] ================= [PASSED] guc_klv_helpers =================
[21:07:20] ================== xe_guc_log (1 subtest) ==================
[21:07:20] =================== test_add_crash_dump  ===================
[21:07:20] [PASSED] zero_size
[21:07:20] [PASSED] single_chunk_all_zero
[21:07:20] [PASSED] single_chunk_nonzero
[21:07:20] [PASSED] span_two_chunks_all_zero
[21:07:20] [PASSED] span_two_chunks_nonzero_in_first
[21:07:20] [PASSED] span_two_chunks_nonzero_in_second
[21:07:20] [PASSED] span_three_chunks_nonzero_last_byte
[21:07:20] [PASSED] end_at_snapshot_size_all_zero
[21:07:20] [PASSED] end_at_snapshot_size_nonzero
[21:07:20] =============== [PASSED] test_add_crash_dump ===============
[21:07:20] =================== [PASSED] xe_guc_log ====================
[21:07:20] =================== xe_log (6 subtests) ====================
[21:07:20] [PASSED] demo_cper
[21:07:20] [PASSED] demo_dmesg
[21:07:20] [PASSED] test_cper_null_xe
[21:07:20] ======================= test_dmesg  ========================
[21:07:20] [PASSED] test_fatal
[21:07:20] [PASSED] test_fatal_tile
[21:07:20] [PASSED] test_fatal_gt
[21:07:20] [PASSED] test_fatal_comp
[21:07:20] [PASSED] test_fatal_comp_tile
[21:07:20] [PASSED] test_fatal_comp_gt
[21:07:20] [PASSED] test_fatal_all
[21:07:20] [PASSED] test_recoverable
[21:07:20] [PASSED] test_recoverable_tile
[21:07:20] [PASSED] test_recoverable_gt
[21:07:20] [PASSED] test_recoverable_comp
[21:07:20] [PASSED] test_recoverable_comp_tile
[21:07:20] [PASSED] test_recoverable_comp_gt
[21:07:20] [PASSED] test_recoverable_all
[21:07:20] [PASSED] test_info
[21:07:20] [PASSED] test_info_tile
[21:07:20] [PASSED] test_info_gt
[21:07:20] [PASSED] test_info_err
[21:07:20] [PASSED] test_info_comp
[21:07:20] [PASSED] test_info_comp_tile
[21:07:20] [PASSED] test_info_comp_gt
[21:07:20] [PASSED] test_info_all
[21:07:20] [PASSED] test_hw_fatal
[21:07:20] [PASSED] test_hw_recoverable
[21:07:20] [PASSED] test_hw_corrected
[21:07:20] [PASSED] test_hw_informational
[21:07:20] =================== [PASSED] test_dmesg ====================
[21:07:20] ====================== test_sw_cper  =======================
[21:07:20] [PASSED] sw-fatal-errno
[21:07:20] [PASSED] sw-recoverable-errno
[21:07:20] [PASSED] sw-corrected
[21:07:20] [PASSED] sw-informational
[21:07:20] [PASSED] sw-with-error-class
[21:07:20] ================== [PASSED] test_sw_cper ===================
[21:07:20] ====================== test_invalid  =======================
[21:07:20] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[21:07:20] ================== [SKIPPED] test_invalid ==================
[21:07:20] ===================== [PASSED] xe_log ======================
[21:07:20] ================== no_relay (3 subtests) ===================
[21:07:20] [PASSED] xe_drops_guc2pf_if_not_ready
[21:07:20] [PASSED] xe_drops_guc2vf_if_not_ready
[21:07:20] [PASSED] xe_rejects_send_if_not_ready
[21:07:20] ==================== [PASSED] no_relay =====================
[21:07:20] ================== pf_relay (14 subtests) ==================
[21:07:20] [PASSED] pf_rejects_guc2pf_too_short
[21:07:20] [PASSED] pf_rejects_guc2pf_too_long
[21:07:20] [PASSED] pf_rejects_guc2pf_no_payload
[21:07:20] [PASSED] pf_fails_no_payload
[21:07:20] [PASSED] pf_fails_bad_origin
[21:07:20] [PASSED] pf_fails_bad_type
[21:07:20] [PASSED] pf_txn_reports_error
[21:07:20] [PASSED] pf_txn_sends_pf2guc
[21:07:20] [PASSED] pf_sends_pf2guc
[21:07:20] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[21:07:20] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[21:07:20] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[21:07:20] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[21:07:20] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[21:07:20] ==================== [PASSED] pf_relay =====================
[21:07:20] ================== vf_relay (3 subtests) ===================
[21:07:20] [PASSED] vf_rejects_guc2vf_too_short
[21:07:20] [PASSED] vf_rejects_guc2vf_too_long
[21:07:20] [PASSED] vf_rejects_guc2vf_no_payload
[21:07:20] ==================== [PASSED] vf_relay =====================
[21:07:20] ================ pf_gt_config (9 subtests) =================
[21:07:20] [PASSED] fair_contexts_1vf
[21:07:20] [PASSED] fair_doorbells_1vf
[21:07:20] [PASSED] fair_ggtt_1vf
[21:07:20] ====================== fair_vram_1vf  ======================
[21:07:20] [PASSED] 3.50 GiB
[21:07:20] [PASSED] 11.5 GiB
[21:07:20] [PASSED] 15.5 GiB
[21:07:20] [PASSED] 31.5 GiB
[21:07:20] [PASSED] 63.5 GiB
[21:07:20] [PASSED] 1.91 GiB
[21:07:20] ================== [PASSED] fair_vram_1vf ==================
[21:07:20] ================ fair_vram_1vf_admin_only  =================
[21:07:20] [PASSED] 3.50 GiB
[21:07:20] [PASSED] 11.5 GiB
[21:07:20] [PASSED] 15.5 GiB
[21:07:20] [PASSED] 31.5 GiB
[21:07:20] [PASSED] 63.5 GiB
[21:07:20] [PASSED] 1.91 GiB
[21:07:20] ============ [PASSED] fair_vram_1vf_admin_only =============
[21:07:20] ====================== fair_contexts  ======================
[21:07:20] [PASSED] 1 VF
[21:07:20] [PASSED] 2 VFs
[21:07:20] [PASSED] 3 VFs
[21:07:20] [PASSED] 4 VFs
[21:07:20] [PASSED] 5 VFs
[21:07:20] [PASSED] 6 VFs
[21:07:20] [PASSED] 7 VFs
[21:07:20] [PASSED] 8 VFs
[21:07:20] [PASSED] 9 VFs
[21:07:20] [PASSED] 10 VFs
[21:07:20] [PASSED] 11 VFs
[21:07:20] [PASSED] 12 VFs
[21:07:20] [PASSED] 13 VFs
[21:07:20] [PASSED] 14 VFs
[21:07:20] [PASSED] 15 VFs
[21:07:20] [PASSED] 16 VFs
[21:07:20] [PASSED] 17 VFs
[21:07:20] [PASSED] 18 VFs
[21:07:20] [PASSED] 19 VFs
[21:07:20] [PASSED] 20 VFs
[21:07:20] [PASSED] 21 VFs
[21:07:20] [PASSED] 22 VFs
[21:07:20] [PASSED] 23 VFs
[21:07:20] [PASSED] 24 VFs
[21:07:20] [PASSED] 25 VFs
[21:07:20] [PASSED] 26 VFs
[21:07:20] [PASSED] 27 VFs
[21:07:20] [PASSED] 28 VFs
[21:07:20] [PASSED] 29 VFs
[21:07:20] [PASSED] 30 VFs
[21:07:20] [PASSED] 31 VFs
[21:07:20] [PASSED] 32 VFs
[21:07:20] [PASSED] 33 VFs
[21:07:20] [PASSED] 34 VFs
[21:07:20] [PASSED] 35 VFs
[21:07:20] [PASSED] 36 VFs
[21:07:20] [PASSED] 37 VFs
[21:07:20] [PASSED] 38 VFs
[21:07:20] [PASSED] 39 VFs
[21:07:20] [PASSED] 40 VFs
[21:07:20] [PASSED] 41 VFs
[21:07:20] [PASSED] 42 VFs
[21:07:20] [PASSED] 43 VFs
[21:07:20] [PASSED] 44 VFs
[21:07:20] [PASSED] 45 VFs
[21:07:20] [PASSED] 46 VFs
[21:07:20] [PASSED] 47 VFs
[21:07:20] [PASSED] 48 VFs
[21:07:20] [PASSED] 49 VFs
[21:07:20] [PASSED] 50 VFs
[21:07:20] [PASSED] 51 VFs
[21:07:20] [PASSED] 52 VFs
[21:07:20] [PASSED] 53 VFs
[21:07:20] [PASSED] 54 VFs
[21:07:20] [PASSED] 55 VFs
[21:07:20] [PASSED] 56 VFs
[21:07:20] [PASSED] 57 VFs
[21:07:20] [PASSED] 58 VFs
[21:07:20] [PASSED] 59 VFs
[21:07:20] [PASSED] 60 VFs
[21:07:20] [PASSED] 61 VFs
[21:07:20] [PASSED] 62 VFs
[21:07:20] [PASSED] 63 VFs
[21:07:20] ================== [PASSED] fair_contexts ==================
[21:07:20] ===================== fair_doorbells  ======================
[21:07:20] [PASSED] 1 VF
[21:07:20] [PASSED] 2 VFs
[21:07:20] [PASSED] 3 VFs
[21:07:20] [PASSED] 4 VFs
[21:07:20] [PASSED] 5 VFs
[21:07:20] [PASSED] 6 VFs
[21:07:20] [PASSED] 7 VFs
[21:07:20] [PASSED] 8 VFs
[21:07:20] [PASSED] 9 VFs
[21:07:20] [PASSED] 10 VFs
[21:07:20] [PASSED] 11 VFs
[21:07:20] [PASSED] 12 VFs
[21:07:20] [PASSED] 13 VFs
[21:07:20] [PASSED] 14 VFs
[21:07:20] [PASSED] 15 VFs
[21:07:20] [PASSED] 16 VFs
[21:07:20] [PASSED] 17 VFs
[21:07:20] [PASSED] 18 VFs
[21:07:20] [PASSED] 19 VFs
[21:07:20] [PASSED] 20 VFs
[21:07:20] [PASSED] 21 VFs
[21:07:20] [PASSED] 22 VFs
[21:07:20] [PASSED] 23 VFs
[21:07:20] [PASSED] 24 VFs
[21:07:20] [PASSED] 25 VFs
[21:07:20] [PASSED] 26 VFs
[21:07:20] [PASSED] 27 VFs
[21:07:20] [PASSED] 28 VFs
[21:07:20] [PASSED] 29 VFs
[21:07:20] [PASSED] 30 VFs
[21:07:20] [PASSED] 31 VFs
[21:07:20] [PASSED] 32 VFs
[21:07:20] [PASSED] 33 VFs
[21:07:20] [PASSED] 34 VFs
[21:07:20] [PASSED] 35 VFs
[21:07:20] [PASSED] 36 VFs
[21:07:20] [PASSED] 37 VFs
[21:07:20] [PASSED] 38 VFs
[21:07:20] [PASSED] 39 VFs
[21:07:20] [PASSED] 40 VFs
[21:07:20] [PASSED] 41 VFs
[21:07:20] [PASSED] 42 VFs
[21:07:20] [PASSED] 43 VFs
[21:07:20] [PASSED] 44 VFs
[21:07:20] [PASSED] 45 VFs
[21:07:20] [PASSED] 46 VFs
[21:07:20] [PASSED] 47 VFs
[21:07:20] [PASSED] 48 VFs
[21:07:20] [PASSED] 49 VFs
[21:07:20] [PASSED] 50 VFs
[21:07:20] [PASSED] 51 VFs
[21:07:20] [PASSED] 52 VFs
[21:07:20] [PASSED] 53 VFs
[21:07:20] [PASSED] 54 VFs
[21:07:20] [PASSED] 55 VFs
[21:07:20] [PASSED] 56 VFs
[21:07:20] [PASSED] 57 VFs
[21:07:20] [PASSED] 58 VFs
[21:07:20] [PASSED] 59 VFs
[21:07:20] [PASSED] 60 VFs
[21:07:20] [PASSED] 61 VFs
[21:07:20] [PASSED] 62 VFs
[21:07:20] [PASSED] 63 VFs
[21:07:20] ================= [PASSED] fair_doorbells ==================
[21:07:20] ======================== fair_ggtt  ========================
[21:07:20] [PASSED] 1 VF
[21:07:20] [PASSED] 2 VFs
[21:07:20] [PASSED] 3 VFs
[21:07:20] [PASSED] 4 VFs
[21:07:20] [PASSED] 5 VFs
[21:07:20] [PASSED] 6 VFs
[21:07:20] [PASSED] 7 VFs
[21:07:20] [PASSED] 8 VFs
[21:07:20] [PASSED] 9 VFs
[21:07:20] [PASSED] 10 VFs
[21:07:20] [PASSED] 11 VFs
[21:07:20] [PASSED] 12 VFs
[21:07:20] [PASSED] 13 VFs
[21:07:20] [PASSED] 14 VFs
[21:07:20] [PASSED] 15 VFs
[21:07:20] [PASSED] 16 VFs
[21:07:20] [PASSED] 17 VFs
[21:07:20] [PASSED] 18 VFs
[21:07:20] [PASSED] 19 VFs
[21:07:20] [PASSED] 20 VFs
[21:07:20] [PASSED] 21 VFs
[21:07:20] [PASSED] 22 VFs
[21:07:20] [PASSED] 23 VFs
[21:07:20] [PASSED] 24 VFs
[21:07:20] [PASSED] 25 VFs
[21:07:20] [PASSED] 26 VFs
[21:07:20] [PASSED] 27 VFs
[21:07:20] [PASSED] 28 VFs
[21:07:20] [PASSED] 29 VFs
[21:07:20] [PASSED] 30 VFs
[21:07:20] [PASSED] 31 VFs
[21:07:20] [PASSED] 32 VFs
[21:07:20] [PASSED] 33 VFs
[21:07:20] [PASSED] 34 VFs
[21:07:20] [PASSED] 35 VFs
[21:07:20] [PASSED] 36 VFs
[21:07:20] [PASSED] 37 VFs
[21:07:20] [PASSED] 38 VFs
[21:07:20] [PASSED] 39 VFs
[21:07:20] [PASSED] 40 VFs
[21:07:20] [PASSED] 41 VFs
[21:07:20] [PASSED] 42 VFs
[21:07:20] [PASSED] 43 VFs
[21:07:20] [PASSED] 44 VFs
[21:07:20] [PASSED] 45 VFs
[21:07:20] [PASSED] 46 VFs
[21:07:20] [PASSED] 47 VFs
[21:07:20] [PASSED] 48 VFs
[21:07:20] [PASSED] 49 VFs
[21:07:20] [PASSED] 50 VFs
[21:07:20] [PASSED] 51 VFs
[21:07:20] [PASSED] 52 VFs
[21:07:20] [PASSED] 53 VFs
[21:07:20] [PASSED] 54 VFs
[21:07:20] [PASSED] 55 VFs
[21:07:20] [PASSED] 56 VFs
[21:07:20] [PASSED] 57 VFs
[21:07:20] [PASSED] 58 VFs
[21:07:20] [PASSED] 59 VFs
[21:07:20] [PASSED] 60 VFs
[21:07:20] [PASSED] 61 VFs
[21:07:20] [PASSED] 62 VFs
[21:07:20] [PASSED] 63 VFs
[21:07:20] ==================== [PASSED] fair_ggtt ====================
[21:07:20] ======================== fair_vram  ========================
[21:07:20] [PASSED] 1 VF
[21:07:20] [PASSED] 2 VFs
[21:07:20] [PASSED] 3 VFs
[21:07:20] [PASSED] 4 VFs
[21:07:20] [PASSED] 5 VFs
[21:07:20] [PASSED] 6 VFs
[21:07:20] [PASSED] 7 VFs
[21:07:20] [PASSED] 8 VFs
[21:07:20] [PASSED] 9 VFs
[21:07:20] [PASSED] 10 VFs
[21:07:20] [PASSED] 11 VFs
[21:07:20] [PASSED] 12 VFs
[21:07:20] [PASSED] 13 VFs
[21:07:20] [PASSED] 14 VFs
[21:07:20] [PASSED] 15 VFs
[21:07:20] [PASSED] 16 VFs
[21:07:20] [PASSED] 17 VFs
[21:07:20] [PASSED] 18 VFs
[21:07:20] [PASSED] 19 VFs
[21:07:20] [PASSED] 20 VFs
[21:07:20] [PASSED] 21 VFs
[21:07:20] [PASSED] 22 VFs
[21:07:20] [PASSED] 23 VFs
[21:07:20] [PASSED] 24 VFs
[21:07:20] [PASSED] 25 VFs
[21:07:20] [PASSED] 26 VFs
[21:07:20] [PASSED] 27 VFs
[21:07:20] [PASSED] 28 VFs
[21:07:20] [PASSED] 29 VFs
[21:07:20] [PASSED] 30 VFs
[21:07:20] [PASSED] 31 VFs
[21:07:20] [PASSED] 32 VFs
[21:07:20] [PASSED] 33 VFs
[21:07:20] [PASSED] 34 VFs
[21:07:20] [PASSED] 35 VFs
[21:07:20] [PASSED] 36 VFs
[21:07:20] [PASSED] 37 VFs
[21:07:20] [PASSED] 38 VFs
[21:07:20] [PASSED] 39 VFs
[21:07:20] [PASSED] 40 VFs
[21:07:20] [PASSED] 41 VFs
[21:07:20] [PASSED] 42 VFs
[21:07:20] [PASSED] 43 VFs
[21:07:20] [PASSED] 44 VFs
[21:07:20] [PASSED] 45 VFs
[21:07:20] [PASSED] 46 VFs
[21:07:20] [PASSED] 47 VFs
[21:07:20] [PASSED] 48 VFs
[21:07:20] [PASSED] 49 VFs
[21:07:20] [PASSED] 50 VFs
[21:07:20] [PASSED] 51 VFs
[21:07:20] [PASSED] 52 VFs
[21:07:20] [PASSED] 53 VFs
[21:07:20] [PASSED] 54 VFs
[21:07:20] [PASSED] 55 VFs
[21:07:20] [PASSED] 56 VFs
[21:07:20] [PASSED] 57 VFs
[21:07:20] [PASSED] 58 VFs
[21:07:20] [PASSED] 59 VFs
[21:07:20] [PASSED] 60 VFs
[21:07:20] [PASSED] 61 VFs
[21:07:20] [PASSED] 62 VFs
[21:07:20] [PASSED] 63 VFs
[21:07:20] ==================== [PASSED] fair_vram ====================
[21:07:20] ================== [PASSED] pf_gt_config ===================
[21:07:20] ===================== lmtt (1 subtest) =====================
[21:07:20] ======================== test_ops  =========================
[21:07:20] [PASSED] 2-level
[21:07:20] [PASSED] multi-level
[21:07:20] ==================== [PASSED] test_ops =====================
[21:07:20] ====================== [PASSED] lmtt =======================
[21:07:20] ================= sriov_packet (1 subtest) =================
[21:07:20] [PASSED] test_descriptor_init
[21:07:20] ================== [PASSED] sriov_packet ===================
[21:07:20] ================= pf_service (11 subtests) =================
[21:07:20] [PASSED] pf_negotiate_any
[21:07:20] [PASSED] pf_negotiate_base_match
[21:07:20] [PASSED] pf_negotiate_base_newer
[21:07:20] [PASSED] pf_negotiate_base_next
[21:07:20] [SKIPPED] pf_negotiate_base_older (no older minor)
[21:07:20] [PASSED] pf_negotiate_base_prev
[21:07:20] [PASSED] pf_negotiate_latest_match
[21:07:20] [PASSED] pf_negotiate_latest_newer
[21:07:20] [PASSED] pf_negotiate_latest_next
[21:07:20] [SKIPPED] pf_negotiate_latest_older (no older minor)
[21:07:20] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[21:07:20] =================== [PASSED] pf_service ====================
[21:07:20] ================= xe_guc_g2g (2 subtests) ==================
[21:07:20] ============== xe_live_guc_g2g_kunit_default  ==============
[21:07:20] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[21:07:20] ============== xe_live_guc_g2g_kunit_allmem  ===============
[21:07:20] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[21:07:20] =================== [SKIPPED] xe_guc_g2g ===================
[21:07:20] =================== xe_mocs (2 subtests) ===================
[21:07:20] ================ xe_live_mocs_kernel_kunit  ================
[21:07:20] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[21:07:20] ================ xe_live_mocs_reset_kunit  =================
[21:07:20] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[21:07:20] ==================== [SKIPPED] xe_mocs =====================
[21:07:20] ================= xe_migrate (3 subtests) ==================
[21:07:20] ================= xe_migrate_sanity_kunit  =================
[21:07:20] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[21:07:20] ================== xe_validate_ccs_kunit  ==================
[21:07:20] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[21:07:20] ============= xe_migrate_access_memory_kunit  ==============
[21:07:20] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[21:07:20] =================== [SKIPPED] xe_migrate ===================
[21:07:20] ================== xe_dma_buf (1 subtest) ==================
[21:07:20] ==================== xe_dma_buf_kunit  =====================
[21:07:20] ================ [SKIPPED] xe_dma_buf_kunit ================
[21:07:20] =================== [SKIPPED] xe_dma_buf ===================
[21:07:20] ================= xe_bo_shrink (1 subtest) =================
[21:07:20] =================== xe_bo_shrink_kunit  ====================
[21:07:20] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[21:07:20] ================== [SKIPPED] xe_bo_shrink ==================
[21:07:20] ==================== xe_bo (2 subtests) ====================
[21:07:20] ================== xe_ccs_migrate_kunit  ===================
[21:07:20] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[21:07:20] ==================== xe_bo_evict_kunit  ====================
[21:07:20] =============== [SKIPPED] xe_bo_evict_kunit ================
[21:07:20] ===================== [SKIPPED] xe_bo ======================
[21:07:20] =================== xe_any (9 subtests) ====================
[21:07:20] [PASSED] test_to_xe
[21:07:20] [PASSED] test_to_dev
[21:07:20] [PASSED] test_to_pdev
[21:07:20] [PASSED] test_to_drm
[21:07:20] [PASSED] test_if_pdev
[21:07:20] [PASSED] test_if_xe
[21:07:20] [PASSED] test_if_tile
[21:07:20] [PASSED] test_if_gt
[21:07:20] [PASSED] test_to_id
[21:07:20] ===================== [PASSED] xe_any ======================
[21:07:20] ==================== args (13 subtests) ====================
[21:07:20] [PASSED] count_args_test
[21:07:20] [PASSED] call_args_example
[21:07:20] [PASSED] call_args_test
[21:07:20] [PASSED] drop_first_arg_example
[21:07:20] [PASSED] drop_first_arg_test
[21:07:20] [PASSED] first_arg_example
[21:07:20] [PASSED] first_arg_test
[21:07:20] [PASSED] last_arg_example
[21:07:20] [PASSED] last_arg_test
[21:07:20] [PASSED] pick_arg_example
[21:07:20] [PASSED] if_args_example
[21:07:20] [PASSED] if_args_test
[21:07:20] [PASSED] sep_comma_example
[21:07:20] ====================== [PASSED] args =======================
[21:07:20] =================== xe_pci (3 subtests) ====================
[21:07:20] ==================== check_graphics_ip  ====================
[21:07:20] [PASSED] 12.00 Xe_LP
[21:07:20] [PASSED] 12.10 Xe_LP+
[21:07:20] [PASSED] 12.55 Xe_HPG
[21:07:20] [PASSED] 12.60 Xe_HPC
[21:07:20] [PASSED] 12.70 Xe_LPG
[21:07:20] [PASSED] 12.71 Xe_LPG
[21:07:20] [PASSED] 12.74 Xe_LPG+
[21:07:20] [PASSED] 20.01 Xe2_HPG
[21:07:20] [PASSED] 20.02 Xe2_HPG
[21:07:20] [PASSED] 20.04 Xe2_LPG
[21:07:20] [PASSED] 30.00 Xe3_LPG
[21:07:20] [PASSED] 30.01 Xe3_LPG
[21:07:20] [PASSED] 30.03 Xe3_LPG
[21:07:20] [PASSED] 30.04 Xe3_LPG
[21:07:20] [PASSED] 30.05 Xe3_LPG
[21:07:20] [PASSED] 35.10 Xe3p_LPG
[21:07:20] [PASSED] 35.11 Xe3p_XPC
[21:07:20] ================ [PASSED] check_graphics_ip ================
[21:07:20] ===================== check_media_ip  ======================
[21:07:20] [PASSED] 12.00 Xe_M
[21:07:20] [PASSED] 12.55 Xe_HPM
[21:07:20] [PASSED] 13.00 Xe_LPM+
[21:07:20] [PASSED] 13.01 Xe2_HPM
[21:07:20] [PASSED] 20.00 Xe2_LPM
[21:07:20] [PASSED] 30.00 Xe3_LPM
[21:07:20] [PASSED] 30.02 Xe3_LPM
[21:07:20] [PASSED] 35.00 Xe3p_LPM
[21:07:20] [PASSED] 35.03 Xe3p_HPM
[21:07:20] ================= [PASSED] check_media_ip ==================
[21:07:20] =================== check_platform_desc  ===================
[21:07:20] [PASSED] 0x9A60 (TIGERLAKE)
[21:07:20] [PASSED] 0x9A68 (TIGERLAKE)
[21:07:20] [PASSED] 0x9A70 (TIGERLAKE)
[21:07:20] [PASSED] 0x9A40 (TIGERLAKE)
[21:07:20] [PASSED] 0x9A49 (TIGERLAKE)
[21:07:20] [PASSED] 0x9A59 (TIGERLAKE)
[21:07:20] [PASSED] 0x9A78 (TIGERLAKE)
[21:07:20] [PASSED] 0x9AC0 (TIGERLAKE)
[21:07:20] [PASSED] 0x9AC9 (TIGERLAKE)
[21:07:20] [PASSED] 0x9AD9 (TIGERLAKE)
[21:07:20] [PASSED] 0x9AF8 (TIGERLAKE)
[21:07:20] [PASSED] 0x4C80 (ROCKETLAKE)
[21:07:20] [PASSED] 0x4C8A (ROCKETLAKE)
[21:07:20] [PASSED] 0x4C8B (ROCKETLAKE)
[21:07:20] [PASSED] 0x4C8C (ROCKETLAKE)
[21:07:20] [PASSED] 0x4C90 (ROCKETLAKE)
[21:07:20] [PASSED] 0x4C9A (ROCKETLAKE)
[21:07:20] [PASSED] 0x4680 (ALDERLAKE_S)
[21:07:20] [PASSED] 0x4682 (ALDERLAKE_S)
[21:07:20] [PASSED] 0x4688 (ALDERLAKE_S)
[21:07:20] [PASSED] 0x468A (ALDERLAKE_S)
[21:07:20] [PASSED] 0x468B (ALDERLAKE_S)
[21:07:20] [PASSED] 0x4690 (ALDERLAKE_S)
[21:07:20] [PASSED] 0x4692 (ALDERLAKE_S)
[21:07:20] [PASSED] 0x4693 (ALDERLAKE_S)
[21:07:20] [PASSED] 0x46A0 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46A1 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46A2 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46A3 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46A6 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46A8 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46AA (ALDERLAKE_P)
[21:07:20] [PASSED] 0x462A (ALDERLAKE_P)
[21:07:20] [PASSED] 0x4626 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x4628 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46B0 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46B1 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46B2 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46B3 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46C0 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46C1 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46C2 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46C3 (ALDERLAKE_P)
[21:07:20] [PASSED] 0x46D0 (ALDERLAKE_N)
[21:07:20] [PASSED] 0x46D1 (ALDERLAKE_N)
[21:07:20] [PASSED] 0x46D2 (ALDERLAKE_N)
[21:07:20] [PASSED] 0x46D3 (ALDERLAKE_N)
[21:07:20] [PASSED] 0x46D4 (ALDERLAKE_N)
[21:07:20] [PASSED] 0xA721 (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7A1 (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7A9 (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7AC (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7AD (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA720 (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7A0 (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7A8 (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7AA (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA7AB (ALDERLAKE_P)
[21:07:20] [PASSED] 0xA780 (ALDERLAKE_S)
[21:07:20] [PASSED] 0xA781 (ALDERLAKE_S)
[21:07:20] [PASSED] 0xA782 (ALDERLAKE_S)
[21:07:20] [PASSED] 0xA783 (ALDERLAKE_S)
[21:07:20] [PASSED] 0xA788 (ALDERLAKE_S)
[21:07:20] [PASSED] 0xA789 (ALDERLAKE_S)
[21:07:20] [PASSED] 0xA78A (ALDERLAKE_S)
[21:07:20] [PASSED] 0xA78B (ALDERLAKE_S)
[21:07:20] [PASSED] 0x4905 (DG1)
[21:07:20] [PASSED] 0x4906 (DG1)
[21:07:20] [PASSED] 0x4907 (DG1)
[21:07:20] [PASSED] 0x4908 (DG1)
[21:07:20] [PASSED] 0x4909 (DG1)
[21:07:20] [PASSED] 0x56C0 (DG2)
[21:07:20] [PASSED] 0x56C2 (DG2)
[21:07:20] [PASSED] 0x56C1 (DG2)
[21:07:20] [PASSED] 0x7D51 (METEORLAKE)
[21:07:20] [PASSED] 0x7DD1 (METEORLAKE)
[21:07:20] [PASSED] 0x7D41 (METEORLAKE)
[21:07:20] [PASSED] 0x7D67 (METEORLAKE)
[21:07:20] [PASSED] 0xB640 (METEORLAKE)
[21:07:20] [PASSED] 0x56A0 (DG2)
[21:07:20] [PASSED] 0x56A1 (DG2)
[21:07:20] [PASSED] 0x56A2 (DG2)
[21:07:20] [PASSED] 0x56BE (DG2)
[21:07:20] [PASSED] 0x56BF (DG2)
[21:07:20] [PASSED] 0x5690 (DG2)
[21:07:20] [PASSED] 0x5691 (DG2)
[21:07:20] [PASSED] 0x5692 (DG2)
[21:07:20] [PASSED] 0x56A5 (DG2)
[21:07:20] [PASSED] 0x56A6 (DG2)
[21:07:20] [PASSED] 0x56B0 (DG2)
[21:07:20] [PASSED] 0x56B1 (DG2)
[21:07:20] [PASSED] 0x56BA (DG2)
[21:07:20] [PASSED] 0x56BB (DG2)
[21:07:20] [PASSED] 0x56BC (DG2)
[21:07:20] [PASSED] 0x56BD (DG2)
[21:07:20] [PASSED] 0x5693 (DG2)
[21:07:20] [PASSED] 0x5694 (DG2)
[21:07:20] [PASSED] 0x5695 (DG2)
[21:07:20] [PASSED] 0x56A3 (DG2)
[21:07:20] [PASSED] 0x56A4 (DG2)
[21:07:20] [PASSED] 0x56B2 (DG2)
[21:07:20] [PASSED] 0x56B3 (DG2)
[21:07:20] [PASSED] 0x5696 (DG2)
[21:07:20] [PASSED] 0x5697 (DG2)
[21:07:20] [PASSED] 0xB69 (PVC)
[21:07:20] [PASSED] 0xB6E (PVC)
[21:07:20] [PASSED] 0xBD4 (PVC)
[21:07:20] [PASSED] 0xBD5 (PVC)
[21:07:20] [PASSED] 0xBD6 (PVC)
[21:07:20] [PASSED] 0xBD7 (PVC)
[21:07:20] [PASSED] 0xBD8 (PVC)
[21:07:20] [PASSED] 0xBD9 (PVC)
[21:07:20] [PASSED] 0xBDA (PVC)
[21:07:20] [PASSED] 0xBDB (PVC)
[21:07:20] [PASSED] 0xBE0 (PVC)
[21:07:20] [PASSED] 0xBE1 (PVC)
[21:07:20] [PASSED] 0xBE5 (PVC)
[21:07:20] [PASSED] 0x7D40 (METEORLAKE)
[21:07:20] [PASSED] 0x7D45 (METEORLAKE)
[21:07:20] [PASSED] 0x7D55 (METEORLAKE)
[21:07:20] [PASSED] 0x7D60 (METEORLAKE)
[21:07:20] [PASSED] 0x7DD5 (METEORLAKE)
[21:07:20] [PASSED] 0x6420 (LUNARLAKE)
[21:07:20] [PASSED] 0x64A0 (LUNARLAKE)
[21:07:20] [PASSED] 0x64B0 (LUNARLAKE)
[21:07:20] [PASSED] 0xE202 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE209 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE20B (BATTLEMAGE)
[21:07:20] [PASSED] 0xE20C (BATTLEMAGE)
[21:07:20] [PASSED] 0xE20D (BATTLEMAGE)
[21:07:20] [PASSED] 0xE210 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE211 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE212 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE216 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE220 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE221 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE222 (BATTLEMAGE)
[21:07:20] [PASSED] 0xE223 (BATTLEMAGE)
[21:07:20] [PASSED] 0xB080 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB081 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB082 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB083 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB084 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB085 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB086 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB087 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB08F (PANTHERLAKE)
[21:07:20] [PASSED] 0xB090 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB0A0 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB0A1 (PANTHERLAKE)
[21:07:20] [PASSED] 0xB0B0 (PANTHERLAKE)
[21:07:20] [PASSED] 0xFD80 (PANTHERLAKE)
[21:07:20] [PASSED] 0xFD81 (PANTHERLAKE)
[21:07:20] [PASSED] 0xD740 (NOVALAKE_S)
[21:07:20] [PASSED] 0xD741 (NOVALAKE_S)
[21:07:20] [PASSED] 0xD742 (NOVALAKE_S)
[21:07:20] [PASSED] 0xD743 (NOVALAKE_S)
[21:07:20] [PASSED] 0xD745 (NOVALAKE_S)
[21:07:20] [PASSED] 0xD74A (NOVALAKE_S)
[21:07:20] [PASSED] 0xD74B (NOVALAKE_S)
[21:07:20] [PASSED] 0x674C (CRESCENTISLAND)
[21:07:20] [PASSED] 0x674D (CRESCENTISLAND)
[21:07:20] [PASSED] 0x674E (CRESCENTISLAND)
[21:07:20] [PASSED] 0x674F (CRESCENTISLAND)
[21:07:20] [PASSED] 0x6750 (CRESCENTISLAND)
[21:07:20] [PASSED] 0x6751 (CRESCENTISLAND)
[21:07:20] [PASSED] 0x6752 (CRESCENTISLAND)
[21:07:20] [PASSED] 0x6753 (CRESCENTISLAND)
[21:07:20] [PASSED] 0x6754 (CRESCENTISLAND)
[21:07:20] [PASSED] 0x6755 (CRESCENTISLAND)
[21:07:20] [PASSED] 0x6756 (CRESCENTISLAND)
[21:07:20] [PASSED] 0xD74F (NOVALAKE_P)
[21:07:20] [PASSED] 0xD750 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD751 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD752 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD753 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD754 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD755 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD756 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD757 (NOVALAKE_P)
[21:07:20] [PASSED] 0xD75F (NOVALAKE_P)
[21:07:20] =============== [PASSED] check_platform_desc ===============
[21:07:20] ===================== [PASSED] xe_pci ======================
[21:07:20] ============= xe_rtp_tables_test (5 subtests) ==============
[21:07:20] ================== xe_rtp_table_gt_test  ===================
[21:07:20] [PASSED] gt_was/14011060649
[21:07:20] [PASSED] gt_was/14011059788
[21:07:20] [PASSED] gt_was/14015795083
[21:07:20] [PASSED] gt_was/16021867713
[21:07:20] [PASSED] gt_was/14019449301
[21:07:20] [PASSED] gt_was/16028005424
[21:07:20] [PASSED] gt_was/14026578760
[21:07:20] [PASSED] gt_was/1409420604
[21:07:20] [PASSED] gt_was/1408615072
[21:07:20] [PASSED] gt_was/22010523718
[21:07:20] [PASSED] gt_was/14011006942
[21:07:20] [PASSED] gt_was/14014830051
[21:07:20] [PASSED] gt_was/18018781329
[21:07:20] [PASSED] gt_was/1509235366
[21:07:20] [PASSED] gt_was/18018781329
[21:07:20] [PASSED] gt_was/16016694945
[21:07:20] [PASSED] gt_was/14018575942
[21:07:20] [PASSED] gt_was/22016670082
[21:07:20] [PASSED] gt_was/22016670082
[21:07:20] [PASSED] gt_was/14017421178
[21:07:20] [PASSED] gt_was/16025250150
[21:07:20] [PASSED] gt_was/14021871409
[21:07:20] [PASSED] gt_was/16021865536
[21:07:20] [PASSED] gt_was/14021486841
[21:07:20] [PASSED] gt_was/14025160223
[21:07:20] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[21:07:20] [PASSED] gt_was/14025635424
[21:07:20] [PASSED] gt_was/16028005424
[21:07:20] [PASSED] gt_was/15019958655
[21:07:20] ============== [PASSED] xe_rtp_table_gt_test ===============
[21:07:20] ================== xe_rtp_table_gt_test  ===================
[21:07:20] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[21:07:20] [PASSED] gt_tunings/Tuning: 32B Access Enable
[21:07:20] [PASSED] gt_tunings/Tuning: L3 cache
[21:07:20] [PASSED] gt_tunings/Tuning: L3 cache - media
[21:07:20] [PASSED] gt_tunings/Tuning: Compression Overfetch
[21:07:20] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[21:07:20] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[21:07:20] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[21:07:20] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[21:07:20] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[21:07:20] [PASSED] gt_tunings/Tuning: Stateless compression control
[21:07:20] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[21:07:20] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[21:07:20] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[21:07:20] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[21:07:20] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[21:07:20] ============== [PASSED] xe_rtp_table_gt_test ===============
[21:07:20] ================== xe_rtp_table_oob_test  ==================
[21:07:20] [PASSED] oob_was/1607983814
[21:07:20] [PASSED] oob_was/16010904313
[21:07:20] [PASSED] oob_was/18022495364
[21:07:20] [PASSED] oob_was/22012773006
[21:07:20] [PASSED] oob_was/14014475959
[21:07:20] [PASSED] oob_was/22011391025
[21:07:20] [PASSED] oob_was/22012727170
[21:07:20] [PASSED] oob_was/22012727685
[21:07:20] [PASSED] oob_was/22016596838
[21:07:20] [PASSED] oob_was/18020744125
[21:07:20] [PASSED] oob_was/1409600907
[21:07:20] [PASSED] oob_was/22014953428
[21:07:20] [PASSED] oob_was/16017236439
[21:07:20] [PASSED] oob_was/14019821291
[21:07:20] [PASSED] oob_was/14015076503
[21:07:20] [PASSED] oob_was/22016122933
[21:07:20] [PASSED] oob_was/14018913170
[21:07:20] [PASSED] oob_was/14018094691
[21:07:20] [PASSED] oob_was/18024947630
[21:07:20] [PASSED] oob_was/16022287689
[21:07:20] [PASSED] oob_was/13011645652
[21:07:20] [PASSED] oob_was/14022293748
[21:07:20] [PASSED] oob_was/22019794406
[21:07:20] [PASSED] oob_was/22019338487
[21:07:20] [PASSED] oob_was/16023588340
[21:07:20] [PASSED] oob_was/14019789679
[21:07:20] [PASSED] oob_was/14022866841
[21:07:20] [PASSED] oob_was/16021333562
[21:07:20] [PASSED] oob_was/14016712196
[21:07:20] [PASSED] oob_was/14015568240
[21:07:20] [PASSED] oob_was/18013179988
[21:07:20] [PASSED] oob_was/1508761755
[21:07:20] [PASSED] oob_was/16023105232
[21:07:20] [PASSED] oob_was/16026508708
[21:07:20] [PASSED] oob_was/14020001231
[21:07:20] [PASSED] oob_was/16023683509
[21:07:20] [PASSED] oob_was/14025515070
[21:07:20] [PASSED] oob_was/15015404425_disable
[21:07:20] [PASSED] oob_was/16026007364
[21:07:20] [PASSED] oob_was/14020316580
[21:07:20] [PASSED] oob_was/14025883347
[21:07:20] [PASSED] oob_was/16029380221
[21:07:20] [PASSED] oob_was/22022079272
[21:07:20] [PASSED] oob_was/16029897822
[21:07:20] [PASSED] oob_was/14026539277
[21:07:20] [PASSED] oob_was/14028564128
[21:07:20] [PASSED] oob_was/14027054324
[21:07:20] [PASSED] oob_was/14025941587
[21:07:20] [PASSED] oob_was/16030224309
[21:07:20] [PASSED] oob_was/14028709524
[21:07:20] [PASSED] oob_was/14028250015
[21:07:20] [PASSED] oob_was/16031259911
[21:07:20] [PASSED] oob_was/14028597154
[21:07:20] ============== [PASSED] xe_rtp_table_oob_test ==============
[21:07:20] ================ xe_rtp_table_dev_oob_test  ================
[21:07:20] [PASSED] device_oob_was/22010954014
[21:07:20] [PASSED] device_oob_was/15015404425
[21:07:20] [PASSED] device_oob_was/22019338487_display
[21:07:20] [PASSED] device_oob_was/14022085890
[21:07:20] [PASSED] device_oob_was/14026633728
[21:07:20] [PASSED] device_oob_was/14026746987
[21:07:20] [PASSED] device_oob_was/14026779378
[21:07:20] [PASSED] device_oob_was/14028586678
[21:07:20] [PASSED] device_oob_was/14028434957
[21:07:20] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[21:07:20] ========== xe_rtp_table_missing_upper_bound_test  ==========
[21:07:20] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[21:07:20] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[21:07:20] [PASSED] register_whitelist/1806527549
[21:07:20] [PASSED] register_whitelist/allow_read_ctx_timestamp
[21:07:20] [PASSED] register_whitelist/allow_read_queue_timestamp
[21:07:20] [PASSED] register_whitelist/16014440446
[21:07:20] [PASSED] register_whitelist/16017236439
[21:07:20] [PASSED] register_whitelist/16020183090
[21:07:20] [PASSED] register_whitelist/14024997852
[21:07:20] [PASSED] register_whitelist/14024997852
[21:07:20] [PASSED] register_whitelist/16032579288
[21:07:20] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[21:07:20] =============== [PASSED] xe_rtp_tables_test ================
[21:07:20] =================== xe_rtp (3 subtests) ====================
[21:07:20] =================== xe_rtp_rules_tests  ====================
[21:07:20] [PASSED] no
[21:07:20] [PASSED] yes
[21:07:20] [PASSED] no-and-no
[21:07:20] [PASSED] no-and-yes
[21:07:20] [PASSED] yes-and-no
[21:07:20] [PASSED] yes-and-yes
[21:07:20] [PASSED] no-or-no
[21:07:20] [PASSED] no-or-yes
[21:07:20] [PASSED] yes-or-no
[21:07:20] [PASSED] yes-or-yes
[21:07:20] [PASSED] no-yes-or-yes-no
[21:07:20] [PASSED] no-yes-or-yes-yes
[21:07:20] [PASSED] yes-yes-or-no-yes
[21:07:20] [PASSED] yes-yes-or-yes-yes
[21:07:20] [PASSED] no-no-or-yes-or-no
[21:07:20] [PASSED] or
[21:07:20] [PASSED] or-yes
[21:07:20] [PASSED] or-no
[21:07:20] [PASSED] yes-or
[21:07:20] [PASSED] no-or
[21:07:20] [PASSED] no-or-or-yes
[21:07:20] [PASSED] yes-or-or-no
[21:07:20] [PASSED] no-or-or-no
[21:07:20] [PASSED] missing-context-engine-class
[21:07:20] [PASSED] missing-context-engine-class-or-yes
[21:07:20] [PASSED] missing-context-engine-class-or-or-yes
[21:07:20] =============== [PASSED] xe_rtp_rules_tests ================
[21:07:20] =============== xe_rtp_process_to_sr_tests  ================
[21:07:20] [PASSED] coalesce-same-reg
[21:07:20] [PASSED] coalesce-same-reg-literal-and-func
[21:07:20] [PASSED] no-match-no-add
[21:07:20] [PASSED] two-regs-two-entries
[21:07:20] [PASSED] clr-one-set-other
[21:07:20] [PASSED] set-field
[21:07:20] [PASSED] conflict-duplicate
[21:07:20] [PASSED] conflict-not-disjoint
[21:07:20] [PASSED] conflict-not-disjoint-literal-and-func
[21:07:20] [PASSED] conflict-reg-type
[21:07:20] [PASSED] bad-mcr-reg-forced-to-regular
[21:07:20] [PASSED] bad-regular-reg-forced-to-mcr
[21:07:20] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[21:07:20] ================== xe_rtp_process_tests  ===================
[21:07:20] [PASSED] active1
[21:07:20] [PASSED] active2
[21:07:20] [PASSED] active-inactive
[21:07:20] [PASSED] inactive-active
[21:07:20] [PASSED] inactive-active-inactive
[21:07:20] [PASSED] inactive-inactive-inactive
[21:07:20] ============== [PASSED] xe_rtp_process_tests ===============
[21:07:20] ===================== [PASSED] xe_rtp ======================
[21:07:20] ==================== xe_wa (1 subtest) =====================
[21:07:20] ======================== xe_wa_gt  =========================
[21:07:20] [PASSED] TIGERLAKE B0
[21:07:20] [PASSED] DG1 A0
[21:07:20] [PASSED] DG1 B0
[21:07:20] [PASSED] ALDERLAKE_S A0
[21:07:20] [PASSED] ALDERLAKE_S B0
[21:07:20] [PASSED] ALDERLAKE_S C0
[21:07:20] [PASSED] ALDERLAKE_S D0
[21:07:20] [PASSED] ALDERLAKE_P A0
[21:07:20] [PASSED] ALDERLAKE_P B0
[21:07:20] [PASSED] ALDERLAKE_P C0
[21:07:20] [PASSED] ALDERLAKE_S RPLS D0
[21:07:20] [PASSED] ALDERLAKE_P RPLU E0
[21:07:20] [PASSED] DG2 G10 C0
[21:07:20] [PASSED] DG2 G11 B1
[21:07:20] [PASSED] DG2 G12 A1
[21:07:20] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[21:07:20] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[21:07:20] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[21:07:20] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[21:07:20] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[21:07:20] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[21:07:20] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[21:07:20] ==================== [PASSED] xe_wa_gt =====================
[21:07:20] ====================== [PASSED] xe_wa ======================
[21:07:20] ============================================================
[21:07:20] Testing complete. Ran 898 tests: passed: 869, skipped: 29
[21:07:20] Elapsed time: 42.379s total, 2.569s configuring, 39.043s building, 0.722s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[21:07:21] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[21:07:23] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[21:07:49] Starting KUnit Kernel (1/1)...
[21:07:49] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[21:07:49] ============ drm_test_pick_cmdline (2 subtests) ============
[21:07:49] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[21:07:49] =============== drm_test_pick_cmdline_named  ===============
[21:07:49] [PASSED] NTSC
[21:07:49] [PASSED] NTSC-J
[21:07:49] [PASSED] PAL
[21:07:49] [PASSED] PAL-M
[21:07:49] =========== [PASSED] drm_test_pick_cmdline_named ===========
[21:07:49] ============== [PASSED] drm_test_pick_cmdline ==============
[21:07:49] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[21:07:49] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[21:07:49] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[21:07:49] =========== drm_validate_clone_mode (2 subtests) ===========
[21:07:49] ============== drm_test_check_in_clone_mode  ===============
[21:07:49] [PASSED] in_clone_mode
[21:07:49] [PASSED] not_in_clone_mode
[21:07:49] ========== [PASSED] drm_test_check_in_clone_mode ===========
[21:07:49] =============== drm_test_check_valid_clones  ===============
[21:07:49] [PASSED] not_in_clone_mode
[21:07:49] [PASSED] valid_clone
[21:07:49] [PASSED] invalid_clone
[21:07:49] =========== [PASSED] drm_test_check_valid_clones ===========
[21:07:49] ============= [PASSED] drm_validate_clone_mode =============
[21:07:49] ============= drm_validate_modeset (1 subtest) =============
[21:07:49] [PASSED] drm_test_check_connector_changed_modeset
[21:07:49] ============== [PASSED] drm_validate_modeset ===============
[21:07:49] ====== drm_test_bridge_get_current_state (1 subtest) =======
[21:07:49] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[21:07:49] ======== [PASSED] drm_test_bridge_get_current_state ========
[21:07:49] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[21:07:49] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[21:07:49] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[21:07:49] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[21:07:49] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[21:07:49] ============== drm_bridge_alloc (2 subtests) ===============
[21:07:49] [PASSED] drm_test_drm_bridge_alloc_basic
[21:07:49] [PASSED] drm_test_drm_bridge_alloc_get_put
[21:07:49] ================ [PASSED] drm_bridge_alloc =================
[21:07:49] ============= drm_bridge_bus_fmt (5 subtests) ==============
[21:07:49] [PASSED] drm_test_bridge_rgb_yuv_rgb
[21:07:49] [PASSED] drm_test_bridge_must_convert_to_yuv444
[21:07:49] [PASSED] drm_test_bridge_hdmi_auto_rgb
[21:07:49] [PASSED] drm_test_bridge_auto_first
[21:07:49] [PASSED] drm_test_bridge_rgb_yuv_no_path
[21:07:49] =============== [PASSED] drm_bridge_bus_fmt ================
[21:07:49] ============= drm_cmdline_parser (40 subtests) =============
[21:07:49] [PASSED] drm_test_cmdline_force_d_only
[21:07:49] [PASSED] drm_test_cmdline_force_D_only_dvi
[21:07:49] [PASSED] drm_test_cmdline_force_D_only_hdmi
[21:07:49] [PASSED] drm_test_cmdline_force_D_only_not_digital
[21:07:49] [PASSED] drm_test_cmdline_force_e_only
[21:07:49] [PASSED] drm_test_cmdline_res
[21:07:49] [PASSED] drm_test_cmdline_res_vesa
[21:07:49] [PASSED] drm_test_cmdline_res_vesa_rblank
[21:07:49] [PASSED] drm_test_cmdline_res_rblank
[21:07:49] [PASSED] drm_test_cmdline_res_bpp
[21:07:49] [PASSED] drm_test_cmdline_res_refresh
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[21:07:49] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[21:07:49] [PASSED] drm_test_cmdline_res_margins_force_on
[21:07:49] [PASSED] drm_test_cmdline_res_vesa_margins
[21:07:49] [PASSED] drm_test_cmdline_name
[21:07:49] [PASSED] drm_test_cmdline_name_bpp
[21:07:49] [PASSED] drm_test_cmdline_name_option
[21:07:49] [PASSED] drm_test_cmdline_name_bpp_option
[21:07:49] [PASSED] drm_test_cmdline_rotate_0
[21:07:49] [PASSED] drm_test_cmdline_rotate_90
[21:07:49] [PASSED] drm_test_cmdline_rotate_180
[21:07:49] [PASSED] drm_test_cmdline_rotate_270
[21:07:49] [PASSED] drm_test_cmdline_hmirror
[21:07:49] [PASSED] drm_test_cmdline_vmirror
[21:07:49] [PASSED] drm_test_cmdline_margin_options
[21:07:49] [PASSED] drm_test_cmdline_multiple_options
[21:07:49] [PASSED] drm_test_cmdline_bpp_extra_and_option
[21:07:49] [PASSED] drm_test_cmdline_extra_and_option
[21:07:49] [PASSED] drm_test_cmdline_freestanding_options
[21:07:49] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[21:07:49] [PASSED] drm_test_cmdline_panel_orientation
[21:07:49] ================ drm_test_cmdline_invalid  =================
[21:07:49] [PASSED] margin_only
[21:07:49] [PASSED] interlace_only
[21:07:49] [PASSED] res_missing_x
[21:07:49] [PASSED] res_missing_y
[21:07:49] [PASSED] res_bad_y
[21:07:49] [PASSED] res_missing_y_bpp
[21:07:49] [PASSED] res_bad_bpp
[21:07:49] [PASSED] res_bad_refresh
[21:07:49] [PASSED] res_bpp_refresh_force_on_off
[21:07:49] [PASSED] res_invalid_mode
[21:07:49] [PASSED] res_bpp_wrong_place_mode
[21:07:49] [PASSED] name_bpp_refresh
[21:07:49] [PASSED] name_refresh
[21:07:49] [PASSED] name_refresh_wrong_mode
[21:07:49] [PASSED] name_refresh_invalid_mode
[21:07:49] [PASSED] rotate_multiple
[21:07:49] [PASSED] rotate_invalid_val
[21:07:49] [PASSED] rotate_truncated
[21:07:49] [PASSED] invalid_option
[21:07:49] [PASSED] invalid_tv_option
[21:07:49] [PASSED] truncated_tv_option
[21:07:49] ============ [PASSED] drm_test_cmdline_invalid =============
[21:07:49] =============== drm_test_cmdline_tv_options  ===============
[21:07:49] [PASSED] NTSC
[21:07:49] [PASSED] NTSC_443
[21:07:49] [PASSED] NTSC_J
[21:07:49] [PASSED] PAL
[21:07:49] [PASSED] PAL_M
[21:07:49] [PASSED] PAL_N
[21:07:49] [PASSED] SECAM
[21:07:49] [PASSED] MONO_525
[21:07:49] [PASSED] MONO_625
[21:07:49] =========== [PASSED] drm_test_cmdline_tv_options ===========
[21:07:49] =============== [PASSED] drm_cmdline_parser ================
[21:07:49] ========== drmm_connector_hdmi_init (20 subtests) ==========
[21:07:49] [PASSED] drm_test_connector_hdmi_init_valid
[21:07:49] [PASSED] drm_test_connector_hdmi_init_bpc_8
[21:07:49] [PASSED] drm_test_connector_hdmi_init_bpc_10
[21:07:49] [PASSED] drm_test_connector_hdmi_init_bpc_12
[21:07:49] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[21:07:49] [PASSED] drm_test_connector_hdmi_init_bpc_null
[21:07:49] [PASSED] drm_test_connector_hdmi_init_formats_empty
[21:07:49] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[21:07:49] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[21:07:49] [PASSED] supported_formats=0x9 yuv420_allowed=1
[21:07:49] [PASSED] supported_formats=0x9 yuv420_allowed=0
[21:07:49] [PASSED] supported_formats=0x5 yuv420_allowed=1
[21:07:49] [PASSED] supported_formats=0x5 yuv420_allowed=0
[21:07:49] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[21:07:49] [PASSED] drm_test_connector_hdmi_init_null_ddc
[21:07:49] [PASSED] drm_test_connector_hdmi_init_null_product
[21:07:49] [PASSED] drm_test_connector_hdmi_init_null_vendor
[21:07:49] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[21:07:49] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[21:07:49] [PASSED] drm_test_connector_hdmi_init_product_valid
[21:07:49] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[21:07:49] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[21:07:49] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[21:07:49] ========= drm_test_connector_hdmi_init_type_valid  =========
[21:07:49] [PASSED] HDMI-A
[21:07:49] [PASSED] HDMI-B
[21:07:49] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[21:07:49] ======== drm_test_connector_hdmi_init_type_invalid  ========
[21:07:49] [PASSED] Unknown
[21:07:49] [PASSED] VGA
[21:07:49] [PASSED] DVI-I
[21:07:49] [PASSED] DVI-D
[21:07:49] [PASSED] DVI-A
[21:07:49] [PASSED] Composite
[21:07:49] [PASSED] SVIDEO
[21:07:49] [PASSED] LVDS
[21:07:49] [PASSED] Component
[21:07:49] [PASSED] DIN
[21:07:49] [PASSED] DP
[21:07:49] [PASSED] TV
[21:07:49] [PASSED] eDP
[21:07:49] [PASSED] Virtual
[21:07:49] [PASSED] DSI
[21:07:49] [PASSED] DPI
[21:07:49] [PASSED] Writeback
[21:07:49] [PASSED] SPI
[21:07:49] [PASSED] USB
[21:07:49] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[21:07:49] ============ [PASSED] drmm_connector_hdmi_init =============
[21:07:49] ============= drmm_connector_init (3 subtests) =============
[21:07:49] [PASSED] drm_test_drmm_connector_init
[21:07:49] [PASSED] drm_test_drmm_connector_init_null_ddc
[21:07:49] ========= drm_test_drmm_connector_init_type_valid  =========
[21:07:49] [PASSED] Unknown
[21:07:49] [PASSED] VGA
[21:07:49] [PASSED] DVI-I
[21:07:49] [PASSED] DVI-D
[21:07:49] [PASSED] DVI-A
[21:07:49] [PASSED] Composite
[21:07:49] [PASSED] SVIDEO
[21:07:49] [PASSED] LVDS
[21:07:49] [PASSED] Component
[21:07:49] [PASSED] DIN
[21:07:49] [PASSED] DP
[21:07:49] [PASSED] HDMI-A
[21:07:49] [PASSED] HDMI-B
[21:07:49] [PASSED] TV
[21:07:49] [PASSED] eDP
[21:07:49] [PASSED] Virtual
[21:07:49] [PASSED] DSI
[21:07:49] [PASSED] DPI
[21:07:49] [PASSED] Writeback
[21:07:49] [PASSED] SPI
[21:07:49] [PASSED] USB
[21:07:49] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[21:07:49] =============== [PASSED] drmm_connector_init ===============
[21:07:49] ========= drm_connector_dynamic_init (6 subtests) ==========
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_init
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_init_properties
[21:07:49] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[21:07:49] [PASSED] Unknown
[21:07:49] [PASSED] VGA
[21:07:49] [PASSED] DVI-I
[21:07:49] [PASSED] DVI-D
[21:07:49] [PASSED] DVI-A
[21:07:49] [PASSED] Composite
[21:07:49] [PASSED] SVIDEO
[21:07:49] [PASSED] LVDS
[21:07:49] [PASSED] Component
[21:07:49] [PASSED] DIN
[21:07:49] [PASSED] DP
[21:07:49] [PASSED] HDMI-A
[21:07:49] [PASSED] HDMI-B
[21:07:49] [PASSED] TV
[21:07:49] [PASSED] eDP
[21:07:49] [PASSED] Virtual
[21:07:49] [PASSED] DSI
[21:07:49] [PASSED] DPI
[21:07:49] [PASSED] Writeback
[21:07:49] [PASSED] SPI
[21:07:49] [PASSED] USB
[21:07:49] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[21:07:49] ======== drm_test_drm_connector_dynamic_init_name  =========
[21:07:49] [PASSED] Unknown
[21:07:49] [PASSED] VGA
[21:07:49] [PASSED] DVI-I
[21:07:49] [PASSED] DVI-D
[21:07:49] [PASSED] DVI-A
[21:07:49] [PASSED] Composite
[21:07:49] [PASSED] SVIDEO
[21:07:49] [PASSED] LVDS
[21:07:49] [PASSED] Component
[21:07:49] [PASSED] DIN
[21:07:49] [PASSED] DP
[21:07:49] [PASSED] HDMI-A
[21:07:49] [PASSED] HDMI-B
[21:07:49] [PASSED] TV
[21:07:49] [PASSED] eDP
[21:07:49] [PASSED] Virtual
[21:07:49] [PASSED] DSI
[21:07:49] [PASSED] DPI
[21:07:49] [PASSED] Writeback
[21:07:49] [PASSED] SPI
[21:07:49] [PASSED] USB
[21:07:49] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[21:07:49] =========== [PASSED] drm_connector_dynamic_init ============
[21:07:49] ==== drm_connector_dynamic_register_early (4 subtests) =====
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[21:07:49] ====== [PASSED] drm_connector_dynamic_register_early =======
[21:07:49] ======= drm_connector_dynamic_register (7 subtests) ========
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[21:07:49] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[21:07:49] ========= [PASSED] drm_connector_dynamic_register ==========
[21:07:49] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[21:07:49] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[21:07:49] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[21:07:49] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[21:07:49] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[21:07:49] ========== drm_test_get_tv_mode_from_name_valid  ===========
[21:07:49] [PASSED] NTSC
[21:07:49] [PASSED] NTSC-443
[21:07:49] [PASSED] NTSC-J
[21:07:49] [PASSED] PAL
[21:07:49] [PASSED] PAL-M
[21:07:49] [PASSED] PAL-N
[21:07:49] [PASSED] SECAM
[21:07:49] [PASSED] Mono
[21:07:49] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[21:07:49] [PASSED] drm_test_get_tv_mode_from_name_truncated
[21:07:49] ============ [PASSED] drm_get_tv_mode_from_name ============
[21:07:49] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[21:07:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[21:07:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[21:07:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[21:07:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[21:07:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[21:07:49] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[21:07:49] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[21:07:49] [PASSED] VIC 96
[21:07:49] [PASSED] VIC 97
[21:07:49] [PASSED] VIC 101
[21:07:49] [PASSED] VIC 102
[21:07:49] [PASSED] VIC 106
[21:07:49] [PASSED] VIC 107
[21:07:49] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[21:07:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[21:07:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[21:07:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[21:07:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[21:07:49] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[21:07:49] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[21:07:49] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[21:07:49] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[21:07:49] [PASSED] Automatic
[21:07:49] [PASSED] Full
[21:07:49] [PASSED] Limited 16:235
[21:07:49] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[21:07:49] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[21:07:49] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[21:07:49] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[21:07:49] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[21:07:49] [PASSED] RGB
[21:07:49] [PASSED] YUV 4:2:0
[21:07:49] [PASSED] YUV 4:2:2
[21:07:49] [PASSED] YUV 4:4:4
[21:07:49] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[21:07:49] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[21:07:49] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[21:07:49] ============= drm_damage_helper (21 subtests) ==============
[21:07:49] [PASSED] drm_test_damage_iter_no_damage
[21:07:49] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[21:07:49] [PASSED] drm_test_damage_iter_no_damage_src_moved
[21:07:49] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[21:07:49] [PASSED] drm_test_damage_iter_no_damage_not_visible
[21:07:49] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[21:07:49] [PASSED] drm_test_damage_iter_no_damage_no_fb
[21:07:49] [PASSED] drm_test_damage_iter_simple_damage
[21:07:49] [PASSED] drm_test_damage_iter_single_damage
[21:07:49] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[21:07:49] [PASSED] drm_test_damage_iter_single_damage_outside_src
[21:07:49] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[21:07:49] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[21:07:49] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[21:07:49] [PASSED] drm_test_damage_iter_single_damage_src_moved
[21:07:49] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[21:07:49] [PASSED] drm_test_damage_iter_damage
[21:07:49] [PASSED] drm_test_damage_iter_damage_one_intersect
[21:07:49] [PASSED] drm_test_damage_iter_damage_one_outside
[21:07:49] [PASSED] drm_test_damage_iter_damage_src_moved
[21:07:49] [PASSED] drm_test_damage_iter_damage_not_visible
[21:07:49] ================ [PASSED] drm_damage_helper ================
[21:07:49] ============== drm_dp_mst_helper (3 subtests) ==============
[21:07:49] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[21:07:49] [PASSED] Clock 154000 BPP 30 DSC disabled
[21:07:49] [PASSED] Clock 234000 BPP 30 DSC disabled
[21:07:49] [PASSED] Clock 297000 BPP 24 DSC disabled
[21:07:49] [PASSED] Clock 332880 BPP 24 DSC enabled
[21:07:49] [PASSED] Clock 324540 BPP 24 DSC enabled
[21:07:49] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[21:07:49] ============== drm_test_dp_mst_calc_pbn_div  ===============
[21:07:49] [PASSED] Link rate 2000000 lane count 4
[21:07:49] [PASSED] Link rate 2000000 lane count 2
[21:07:49] [PASSED] Link rate 2000000 lane count 1
[21:07:49] [PASSED] Link rate 1350000 lane count 4
[21:07:49] [PASSED] Link rate 1350000 lane count 2
[21:07:49] [PASSED] Link rate 1350000 lane count 1
[21:07:49] [PASSED] Link rate 1000000 lane count 4
[21:07:49] [PASSED] Link rate 1000000 lane count 2
[21:07:49] [PASSED] Link rate 1000000 lane count 1
[21:07:49] [PASSED] Link rate 810000 lane count 4
[21:07:49] [PASSED] Link rate 810000 lane count 2
[21:07:49] [PASSED] Link rate 810000 lane count 1
[21:07:49] [PASSED] Link rate 540000 lane count 4
[21:07:49] [PASSED] Link rate 540000 lane count 2
[21:07:49] [PASSED] Link rate 540000 lane count 1
[21:07:49] [PASSED] Link rate 270000 lane count 4
[21:07:49] [PASSED] Link rate 270000 lane count 2
[21:07:49] [PASSED] Link rate 270000 lane count 1
[21:07:49] [PASSED] Link rate 162000 lane count 4
[21:07:49] [PASSED] Link rate 162000 lane count 2
[21:07:49] [PASSED] Link rate 162000 lane count 1
[21:07:49] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[21:07:49] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[21:07:49] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[21:07:49] [PASSED] DP_POWER_UP_PHY with port number
[21:07:49] [PASSED] DP_POWER_DOWN_PHY with port number
[21:07:49] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[21:07:49] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[21:07:49] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[21:07:49] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[21:07:49] [PASSED] DP_QUERY_PAYLOAD with port number
[21:07:49] [PASSED] DP_QUERY_PAYLOAD with VCPI
[21:07:49] [PASSED] DP_REMOTE_DPCD_READ with port number
[21:07:49] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[21:07:49] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[21:07:49] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[21:07:49] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[21:07:49] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[21:07:49] [PASSED] DP_REMOTE_I2C_READ with port number
[21:07:49] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[21:07:49] [PASSED] DP_REMOTE_I2C_READ with transactions array
[21:07:49] [PASSED] DP_REMOTE_I2C_WRITE with port number
[21:07:49] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[21:07:49] [PASSED] DP_REMOTE_I2C_WRITE with data array
[21:07:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[21:07:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[21:07:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[21:07:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[21:07:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[21:07:49] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[21:07:49] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[21:07:49] ================ [PASSED] drm_dp_mst_helper ================
[21:07:49] ================== drm_exec (7 subtests) ===================
[21:07:49] [PASSED] sanitycheck
[21:07:49] [PASSED] test_lock
[21:07:49] [PASSED] test_lock_unlock
[21:07:49] [PASSED] test_duplicates
[21:07:49] [PASSED] test_prepare
[21:07:49] [PASSED] test_prepare_array
[21:07:49] [PASSED] test_multiple_loops
[21:07:49] ==================== [PASSED] drm_exec =====================
[21:07:49] =========== drm_format_helper_test (17 subtests) ===========
[21:07:49] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[21:07:49] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[21:07:49] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[21:07:49] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[21:07:49] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[21:07:49] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[21:07:49] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[21:07:49] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[21:07:49] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[21:07:49] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[21:07:49] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[21:07:49] ============== drm_test_fb_xrgb8888_to_mono  ===============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[21:07:49] ==================== drm_test_fb_swab  =====================
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ================ [PASSED] drm_test_fb_swab =================
[21:07:49] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[21:07:49] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[21:07:49] [PASSED] single_pixel_source_buffer
[21:07:49] [PASSED] single_pixel_clip_rectangle
[21:07:49] [PASSED] well_known_colors
[21:07:49] [PASSED] destination_pitch
[21:07:49] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[21:07:49] ================= drm_test_fb_clip_offset  =================
[21:07:49] [PASSED] pass through
[21:07:49] [PASSED] horizontal offset
[21:07:49] [PASSED] vertical offset
[21:07:49] [PASSED] horizontal and vertical offset
[21:07:49] [PASSED] horizontal offset (custom pitch)
[21:07:49] [PASSED] vertical offset (custom pitch)
[21:07:49] [PASSED] horizontal and vertical offset (custom pitch)
[21:07:49] ============= [PASSED] drm_test_fb_clip_offset =============
[21:07:49] =================== drm_test_fb_memcpy  ====================
[21:07:49] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[21:07:49] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[21:07:49] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[21:07:49] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[21:07:49] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[21:07:49] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[21:07:49] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[21:07:49] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[21:07:49] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[21:07:49] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[21:07:49] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[21:07:49] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[21:07:49] =============== [PASSED] drm_test_fb_memcpy ================
[21:07:49] ============= [PASSED] drm_format_helper_test ==============
[21:07:49] ================= drm_format (18 subtests) =================
[21:07:49] [PASSED] drm_test_format_block_width_invalid
[21:07:49] [PASSED] drm_test_format_block_width_one_plane
[21:07:49] [PASSED] drm_test_format_block_width_two_plane
[21:07:49] [PASSED] drm_test_format_block_width_three_plane
[21:07:49] [PASSED] drm_test_format_block_width_tiled
[21:07:49] [PASSED] drm_test_format_block_height_invalid
[21:07:49] [PASSED] drm_test_format_block_height_one_plane
[21:07:49] [PASSED] drm_test_format_block_height_two_plane
[21:07:49] [PASSED] drm_test_format_block_height_three_plane
[21:07:49] [PASSED] drm_test_format_block_height_tiled
[21:07:49] [PASSED] drm_test_format_min_pitch_invalid
[21:07:49] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[21:07:49] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[21:07:49] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[21:07:49] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[21:07:49] [PASSED] drm_test_format_min_pitch_two_plane
[21:07:49] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[21:07:49] [PASSED] drm_test_format_min_pitch_tiled
[21:07:49] =================== [PASSED] drm_format ====================
[21:07:49] ============== drm_framebuffer (10 subtests) ===============
[21:07:49] ========== drm_test_framebuffer_check_src_coords  ==========
[21:07:49] [PASSED] Success: source fits into fb
[21:07:49] [PASSED] Fail: overflowing fb with x-axis coordinate
[21:07:49] [PASSED] Fail: overflowing fb with y-axis coordinate
[21:07:49] [PASSED] Fail: overflowing fb with source width
[21:07:49] [PASSED] Fail: overflowing fb with source height
[21:07:49] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[21:07:49] [PASSED] drm_test_framebuffer_cleanup
[21:07:49] =============== drm_test_framebuffer_create  ===============
[21:07:49] [PASSED] ABGR8888 normal sizes
[21:07:49] [PASSED] ABGR8888 max sizes
[21:07:49] [PASSED] ABGR8888 pitch greater than min required
[21:07:49] [PASSED] ABGR8888 pitch less than min required
[21:07:49] [PASSED] ABGR8888 Invalid width
[21:07:49] [PASSED] ABGR8888 Invalid buffer handle
[21:07:49] [PASSED] No pixel format
[21:07:49] [PASSED] ABGR8888 Width 0
[21:07:49] [PASSED] ABGR8888 Height 0
[21:07:49] [PASSED] ABGR8888 Out of bound height * pitch combination
[21:07:49] [PASSED] ABGR8888 Large buffer offset
[21:07:49] [PASSED] ABGR8888 Buffer offset for inexistent plane
[21:07:49] [PASSED] ABGR8888 Invalid flag
[21:07:49] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[21:07:49] [PASSED] ABGR8888 Valid buffer modifier
[21:07:49] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[21:07:49] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[21:07:49] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[21:07:49] [PASSED] NV12 Normal sizes
[21:07:49] [PASSED] NV12 Max sizes
[21:07:49] [PASSED] NV12 Invalid pitch
[21:07:49] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[21:07:49] [PASSED] NV12 different  modifier per-plane
[21:07:49] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[21:07:49] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[21:07:49] [PASSED] NV12 Modifier for inexistent plane
[21:07:49] [PASSED] NV12 Handle for inexistent plane
[21:07:49] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[21:07:49] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[21:07:49] [PASSED] YVU420 Normal sizes
[21:07:49] [PASSED] YVU420 Max sizes
[21:07:49] [PASSED] YVU420 Invalid pitch
[21:07:49] [PASSED] YVU420 Different pitches
[21:07:49] [PASSED] YVU420 Different buffer offsets/pitches
[21:07:49] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[21:07:49] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[21:07:49] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[21:07:49] [PASSED] YVU420 Valid modifier
[21:07:49] [PASSED] YVU420 Different modifiers per plane
[21:07:49] [PASSED] YVU420 Modifier for inexistent plane
[21:07:49] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[21:07:49] [PASSED] X0L2 Normal sizes
[21:07:49] [PASSED] X0L2 Max sizes
[21:07:49] [PASSED] X0L2 Invalid pitch
[21:07:49] [PASSED] X0L2 Pitch greater than minimum required
[21:07:49] [PASSED] X0L2 Handle for inexistent plane
[21:07:49] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[21:07:49] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[21:07:49] [PASSED] X0L2 Valid modifier
[21:07:49] [PASSED] X0L2 Modifier for inexistent plane
[21:07:49] =========== [PASSED] drm_test_framebuffer_create ===========
[21:07:49] [PASSED] drm_test_framebuffer_free
[21:07:49] [PASSED] drm_test_framebuffer_init
[21:07:49] [PASSED] drm_test_framebuffer_init_bad_format
[21:07:49] [PASSED] drm_test_framebuffer_init_dev_mismatch
[21:07:49] [PASSED] drm_test_framebuffer_lookup
[21:07:49] [PASSED] drm_test_framebuffer_lookup_inexistent
[21:07:49] [PASSED] drm_test_framebuffer_modifiers_not_supported
[21:07:49] ================= [PASSED] drm_framebuffer =================
[21:07:49] ================ drm_gem_shmem (8 subtests) ================
[21:07:49] [PASSED] drm_gem_shmem_test_obj_create
[21:07:49] [PASSED] drm_gem_shmem_test_obj_create_private
[21:07:49] [PASSED] drm_gem_shmem_test_pin_pages
[21:07:49] [PASSED] drm_gem_shmem_test_vmap
[21:07:49] [PASSED] drm_gem_shmem_test_get_sg_table
[21:07:49] [PASSED] drm_gem_shmem_test_get_pages_sgt
[21:07:49] [PASSED] drm_gem_shmem_test_madvise
[21:07:49] [PASSED] drm_gem_shmem_test_purge
[21:07:49] ================== [PASSED] drm_gem_shmem ==================
[21:07:49] === drm_atomic_helper_connector_hdmi_check (29 subtests) ===
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[21:07:49] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[21:07:49] [PASSED] Automatic
[21:07:49] [PASSED] Full
[21:07:49] [PASSED] Limited 16:235
[21:07:49] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[21:07:49] [PASSED] drm_test_check_disable_connector
[21:07:49] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[21:07:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[21:07:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[21:07:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[21:07:49] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[21:07:49] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[21:07:49] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[21:07:49] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[21:07:49] [PASSED] drm_test_check_output_bpc_dvi
[21:07:49] [PASSED] drm_test_check_output_bpc_format_vic_1
[21:07:49] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[21:07:49] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[21:07:49] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[21:07:49] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[21:07:49] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[21:07:49] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[21:07:49] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[21:07:49] ============ drm_test_check_hdmi_color_format  =============
[21:07:49] [PASSED] AUTO -> RGB
[21:07:49] [PASSED] YCBCR422 -> YUV422
[21:07:49] [PASSED] YCBCR420 -> YUV420
[21:07:49] [PASSED] YCBCR444 -> YUV444
[21:07:49] [PASSED] RGB -> RGB
[21:07:49] ======== [PASSED] drm_test_check_hdmi_color_format =========
[21:07:49] ======== drm_test_check_hdmi_color_format_420_only  ========
[21:07:49] [PASSED] RGB should fail
[21:07:49] [PASSED] YUV444 should fail
[21:07:49] [PASSED] YUV422 should fail
[21:07:49] [PASSED] YUV420 should work
[21:07:49] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[21:07:49] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[21:07:49] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[21:07:49] [PASSED] drm_test_check_broadcast_rgb_value
[21:07:49] [PASSED] drm_test_check_bpc_8_value
[21:07:49] [PASSED] drm_test_check_bpc_10_value
[21:07:49] [PASSED] drm_test_check_bpc_12_value
[21:07:49] [PASSED] drm_test_check_format_value
[21:07:49] [PASSED] drm_test_check_tmds_char_value
[21:07:49] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[21:07:49] = drm_atomic_helper_connector_hdmi_mode_valid (7 subtests) =
[21:07:49] [PASSED] drm_test_check_mode_valid
[21:07:49] [PASSED] drm_test_check_mode_valid_reject
[21:07:49] [PASSED] drm_test_check_mode_valid_reject_rate
[21:07:49] [PASSED] drm_test_check_mode_valid_reject_max_clock
[21:07:49] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[21:07:49] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[21:07:49] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[21:07:49] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[21:07:49] = drm_atomic_helper_connector_hdmi_infoframes (5 subtests) =
[21:07:49] [PASSED] drm_test_check_infoframes
[21:07:49] [PASSED] drm_test_check_reject_avi_infoframe
[21:07:49] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[21:07:49] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[21:07:49] [PASSED] drm_test_check_reject_audio_infoframe
[21:07:49] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[21:07:49] ================= drm_managed (2 subtests) =================
[21:07:49] [PASSED] drm_test_managed_release_action
[21:07:49] [PASSED] drm_test_managed_run_action
[21:07:49] =================== [PASSED] drm_managed ===================
[21:07:49] =================== drm_mm (6 subtests) ====================
[21:07:49] [PASSED] drm_test_mm_init
[21:07:49] [PASSED] drm_test_mm_debug
[21:07:49] [PASSED] drm_test_mm_align32
[21:07:49] [PASSED] drm_test_mm_align64
[21:07:49] [PASSED] drm_test_mm_lowest
[21:07:49] [PASSED] drm_test_mm_highest
[21:07:49] ===================== [PASSED] drm_mm ======================
[21:07:49] ============= drm_modes_analog_tv (5 subtests) =============
[21:07:49] [PASSED] drm_test_modes_analog_tv_mono_576i
[21:07:49] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[21:07:49] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[21:07:49] [PASSED] drm_test_modes_analog_tv_pal_576i
[21:07:49] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[21:07:49] =============== [PASSED] drm_modes_analog_tv ===============
[21:07:49] ============== drm_panic_helper (3 subtests) ===============
[21:07:49] ============= drm_test_panic_screen_user_map  ==============
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[21:07:49] ========= [PASSED] drm_test_panic_screen_user_map ==========
[21:07:49] ============= drm_test_panic_screen_user_page  =============
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[21:07:49] ========= [PASSED] drm_test_panic_screen_user_page =========
[21:07:49] ========== drm_test_panic_screen_user_set_pixel  ===========
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[21:07:49] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[21:07:49] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[21:07:49] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[21:07:49] ================ [PASSED] drm_panic_helper =================
[21:07:49] ============== drm_plane_helper (2 subtests) ===============
[21:07:49] =============== drm_test_check_plane_state  ================
[21:07:49] [PASSED] clipping_simple
[21:07:49] [PASSED] clipping_rotate_reflect
[21:07:49] [PASSED] positioning_simple
[21:07:49] [PASSED] upscaling
[21:07:49] [PASSED] downscaling
[21:07:49] [PASSED] rounding1
[21:07:49] [PASSED] rounding2
[21:07:49] [PASSED] rounding3
[21:07:49] [PASSED] rounding4
[21:07:49] =========== [PASSED] drm_test_check_plane_state ============
[21:07:49] =========== drm_test_check_invalid_plane_state  ============
[21:07:49] [PASSED] positioning_invalid
[21:07:49] [PASSED] upscaling_invalid
[21:07:49] [PASSED] downscaling_invalid
[21:07:49] ======= [PASSED] drm_test_check_invalid_plane_state ========
[21:07:49] ================ [PASSED] drm_plane_helper =================
[21:07:49] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[21:07:49] ====== drm_test_connector_helper_tv_get_modes_check  =======
[21:07:49] [PASSED] None
[21:07:49] [PASSED] PAL
[21:07:49] [PASSED] NTSC
[21:07:49] [PASSED] Both, NTSC Default
[21:07:49] [PASSED] Both, PAL Default
[21:07:49] [PASSED] Both, NTSC Default, with PAL on command-line
[21:07:49] [PASSED] Both, PAL Default, with NTSC on command-line
[21:07:49] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[21:07:49] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[21:07:49] ================== drm_rect (10 subtests) ==================
[21:07:49] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[21:07:49] [PASSED] drm_test_rect_clip_scaled_not_clipped
[21:07:49] [PASSED] drm_test_rect_clip_scaled_clipped
[21:07:49] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[21:07:49] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[21:07:49] ================= drm_test_rect_intersect  =================
[21:07:49] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[21:07:49] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[21:07:49] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[21:07:49] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[21:07:49] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[21:07:49] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[21:07:49] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[21:07:49] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[21:07:49] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[21:07:49] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[21:07:49] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[21:07:49] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[21:07:49] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[21:07:49] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[21:07:49] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[21:07:49] ============= [PASSED] drm_test_rect_intersect =============
[21:07:49] ================ drm_test_rect_calc_hscale  ================
[21:07:49] [PASSED] normal use
[21:07:49] [PASSED] out of max range
[21:07:49] [PASSED] out of min range
[21:07:49] [PASSED] zero dst
[21:07:49] [PASSED] negative src
[21:07:49] [PASSED] negative dst
[21:07:49] ============ [PASSED] drm_test_rect_calc_hscale ============
[21:07:49] ================ drm_test_rect_calc_vscale  ================
[21:07:49] [PASSED] normal use
[21:07:49] [PASSED] out of max range
[21:07:49] [PASSED] out of min range
[21:07:49] [PASSED] zero dst
[21:07:49] [PASSED] negative src
[21:07:49] [PASSED] negative dst
[21:07:49] ============ [PASSED] drm_test_rect_calc_vscale ============
[21:07:49] ================== drm_test_rect_rotate  ===================
[21:07:49] [PASSED] reflect-x
[21:07:49] [PASSED] reflect-y
[21:07:49] [PASSED] rotate-0
[21:07:49] [PASSED] rotate-90
[21:07:49] [PASSED] rotate-180
[21:07:49] [PASSED] rotate-270
[21:07:49] ============== [PASSED] drm_test_rect_rotate ===============
[21:07:49] ================ drm_test_rect_rotate_inv  =================
[21:07:49] [PASSED] reflect-x
[21:07:49] [PASSED] reflect-y
[21:07:49] [PASSED] rotate-0
[21:07:49] [PASSED] rotate-90
[21:07:49] [PASSED] rotate-180
[21:07:49] [PASSED] rotate-270
[21:07:49] ============ [PASSED] drm_test_rect_rotate_inv =============
[21:07:49] ==================== [PASSED] drm_rect =====================
[21:07:49] ============ drm_sysfb_modeset_test (1 subtest) ============
[21:07:49] ============ drm_test_sysfb_build_fourcc_list  =============
[21:07:49] [PASSED] no native formats
[21:07:49] [PASSED] XRGB8888 as native format
[21:07:49] [PASSED] remove duplicates
[21:07:49] [PASSED] convert alpha formats
[21:07:49] [PASSED] random formats
[21:07:49] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[21:07:49] ============= [PASSED] drm_sysfb_modeset_test ==============
[21:07:49] ================== drm_fixp (2 subtests) ===================
[21:07:49] [PASSED] drm_test_int2fixp
[21:07:49] [PASSED] drm_test_sm2fixp
[21:07:49] ==================== [PASSED] drm_fixp =====================
[21:07:49] ============================================================
[21:07:49] Testing complete. Ran 668 tests: passed: 668
[21:07:49] Elapsed time: 28.786s total, 2.585s configuring, 25.884s building, 0.287s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[21:07:49] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[21:07:52] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[21:08:02] Starting KUnit Kernel (1/1)...
[21:08:02] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[21:08:02] ================= ttm_device (5 subtests) ==================
[21:08:02] [PASSED] ttm_device_init_basic
[21:08:02] [PASSED] ttm_device_init_multiple
[21:08:02] [PASSED] ttm_device_fini_basic
[21:08:02] [PASSED] ttm_device_init_no_vma_man
[21:08:02] ================== ttm_device_init_pools  ==================
[21:08:02] [PASSED] No DMA allocations, no DMA32 required
[21:08:02] [PASSED] DMA allocations, DMA32 required
[21:08:02] [PASSED] No DMA allocations, DMA32 required
[21:08:02] [PASSED] DMA allocations, no DMA32 required
[21:08:02] ============== [PASSED] ttm_device_init_pools ==============
[21:08:02] =================== [PASSED] ttm_device ====================
[21:08:02] ================== ttm_pool (8 subtests) ===================
[21:08:02] ================== ttm_pool_alloc_basic  ===================
[21:08:02] [PASSED] One page
[21:08:02] [PASSED] More than one page
[21:08:02] [PASSED] Above the allocation limit
[21:08:02] [PASSED] One page, with coherent DMA mappings enabled
[21:08:02] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[21:08:02] ============== [PASSED] ttm_pool_alloc_basic ===============
[21:08:02] ============== ttm_pool_alloc_basic_dma_addr  ==============
[21:08:02] [PASSED] One page
[21:08:02] [PASSED] More than one page
[21:08:02] [PASSED] Above the allocation limit
[21:08:02] [PASSED] One page, with coherent DMA mappings enabled
[21:08:02] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[21:08:02] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[21:08:02] [PASSED] ttm_pool_alloc_order_caching_match
[21:08:02] [PASSED] ttm_pool_alloc_caching_mismatch
[21:08:02] [PASSED] ttm_pool_alloc_order_mismatch
[21:08:02] [PASSED] ttm_pool_free_dma_alloc
[21:08:02] [PASSED] ttm_pool_free_no_dma_alloc
[21:08:02] [PASSED] ttm_pool_fini_basic
[21:08:02] ==================== [PASSED] ttm_pool =====================
[21:08:02] ================ ttm_resource (8 subtests) =================
[21:08:02] ================= ttm_resource_init_basic  =================
[21:08:02] [PASSED] Init resource in TTM_PL_SYSTEM
[21:08:02] [PASSED] Init resource in TTM_PL_VRAM
[21:08:02] [PASSED] Init resource in a private placement
[21:08:02] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[21:08:02] ============= [PASSED] ttm_resource_init_basic =============
[21:08:02] [PASSED] ttm_resource_init_pinned
[21:08:02] [PASSED] ttm_resource_fini_basic
[21:08:02] [PASSED] ttm_resource_manager_init_basic
[21:08:02] [PASSED] ttm_resource_manager_usage_basic
[21:08:02] [PASSED] ttm_resource_manager_set_used_basic
[21:08:02] [PASSED] ttm_sys_man_alloc_basic
[21:08:02] [PASSED] ttm_sys_man_free_basic
[21:08:02] ================== [PASSED] ttm_resource ===================
[21:08:02] =================== ttm_tt (15 subtests) ===================
[21:08:02] ==================== ttm_tt_init_basic  ====================
[21:08:02] [PASSED] Page-aligned size
[21:08:02] [PASSED] Extra pages requested
[21:08:02] ================ [PASSED] ttm_tt_init_basic ================
[21:08:02] [PASSED] ttm_tt_init_misaligned
[21:08:02] [PASSED] ttm_tt_fini_basic
[21:08:02] [PASSED] ttm_tt_fini_sg
[21:08:02] [PASSED] ttm_tt_fini_shmem
[21:08:02] [PASSED] ttm_tt_create_basic
[21:08:02] [PASSED] ttm_tt_create_invalid_bo_type
[21:08:02] [PASSED] ttm_tt_create_ttm_exists
[21:08:02] [PASSED] ttm_tt_create_failed
[21:08:02] [PASSED] ttm_tt_destroy_basic
[21:08:02] [PASSED] ttm_tt_populate_null_ttm
[21:08:02] [PASSED] ttm_tt_populate_populated_ttm
[21:08:02] [PASSED] ttm_tt_unpopulate_basic
[21:08:02] [PASSED] ttm_tt_unpopulate_empty_ttm
[21:08:02] [PASSED] ttm_tt_swapin_basic
[21:08:02] ===================== [PASSED] ttm_tt ======================
[21:08:02] =================== ttm_bo (14 subtests) ===================
[21:08:02] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[21:08:02] [PASSED] Cannot be interrupted and sleeps
[21:08:02] [PASSED] Cannot be interrupted, locks straight away
[21:08:02] [PASSED] Can be interrupted, sleeps
[21:08:02] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[21:08:02] [PASSED] ttm_bo_reserve_locked_no_sleep
[21:08:02] [PASSED] ttm_bo_reserve_no_wait_ticket
[21:08:02] [PASSED] ttm_bo_reserve_double_resv
[21:08:02] [PASSED] ttm_bo_reserve_interrupted
[21:08:02] [PASSED] ttm_bo_reserve_deadlock
[21:08:02] [PASSED] ttm_bo_unreserve_basic
[21:08:02] [PASSED] ttm_bo_unreserve_pinned
[21:08:02] [PASSED] ttm_bo_unreserve_bulk
[21:08:02] [PASSED] ttm_bo_fini_basic
[21:08:02] [PASSED] ttm_bo_fini_shared_resv
[21:08:02] [PASSED] ttm_bo_pin_basic
[21:08:02] [PASSED] ttm_bo_pin_unpin_resource
[21:08:02] [PASSED] ttm_bo_multiple_pin_one_unpin
[21:08:02] ===================== [PASSED] ttm_bo ======================
[21:08:02] ============== ttm_bo_validate (22 subtests) ===============
[21:08:02] ============== ttm_bo_init_reserved_sys_man  ===============
[21:08:02] [PASSED] Buffer object for userspace
[21:08:02] [PASSED] Kernel buffer object
[21:08:02] [PASSED] Shared buffer object
[21:08:02] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[21:08:02] ============== ttm_bo_init_reserved_mock_man  ==============
[21:08:02] [PASSED] Buffer object for userspace
[21:08:02] [PASSED] Kernel buffer object
[21:08:02] [PASSED] Shared buffer object
[21:08:02] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[21:08:02] [PASSED] ttm_bo_init_reserved_resv
[21:08:02] ================== ttm_bo_validate_basic  ==================
[21:08:02] [PASSED] Buffer object for userspace
[21:08:02] [PASSED] Kernel buffer object
[21:08:02] [PASSED] Shared buffer object
[21:08:02] ============== [PASSED] ttm_bo_validate_basic ==============
[21:08:02] [PASSED] ttm_bo_validate_invalid_placement
[21:08:02] ============= ttm_bo_validate_same_placement  ==============
[21:08:02] [PASSED] System manager
[21:08:02] [PASSED] VRAM manager
[21:08:02] ========= [PASSED] ttm_bo_validate_same_placement ==========
[21:08:02] [PASSED] ttm_bo_validate_failed_alloc
[21:08:02] [PASSED] ttm_bo_validate_pinned
[21:08:02] [PASSED] ttm_bo_validate_busy_placement
[21:08:02] ================ ttm_bo_validate_multihop  =================
[21:08:02] [PASSED] Buffer object for userspace
[21:08:02] [PASSED] Kernel buffer object
[21:08:02] [PASSED] Shared buffer object
[21:08:02] ============ [PASSED] ttm_bo_validate_multihop =============
[21:08:02] ========== ttm_bo_validate_no_placement_signaled  ==========
[21:08:02] [PASSED] Buffer object in system domain, no page vector
[21:08:02] [PASSED] Buffer object in system domain with an existing page vector
[21:08:02] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[21:08:02] ======== ttm_bo_validate_no_placement_not_signaled  ========
[21:08:02] [PASSED] Buffer object for userspace
[21:08:02] [PASSED] Kernel buffer object
[21:08:02] [PASSED] Shared buffer object
[21:08:02] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[21:08:02] [PASSED] ttm_bo_validate_move_fence_signaled
[21:08:02] ========= ttm_bo_validate_move_fence_not_signaled  =========
[21:08:02] [PASSED] Waits for GPU
[21:08:02] [PASSED] Tries to lock straight away
[21:08:02] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[21:08:02] [PASSED] ttm_bo_validate_swapout
[21:08:02] [PASSED] ttm_bo_validate_happy_evict
[21:08:02] [PASSED] ttm_bo_validate_all_pinned_evict
[21:08:02] [PASSED] ttm_bo_validate_allowed_only_evict
[21:08:02] [PASSED] ttm_bo_validate_deleted_evict
[21:08:02] [PASSED] ttm_bo_validate_busy_domain_evict
[21:08:02] [PASSED] ttm_bo_validate_evict_gutting
[21:08:02] [PASSED] ttm_bo_validate_recursive_evict
[21:08:02] ================= [PASSED] ttm_bo_validate =================
[21:08:02] ============================================================
[21:08:02] Testing complete. Ran 102 tests: passed: 102
[21:08:02] Elapsed time: 12.952s total, 2.538s configuring, 10.199s building, 0.175s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[21:08:03] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[21:08:05] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[21:08:14] Starting KUnit Kernel (1/1)...
[21:08:14] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[21:08:14] =============== dma-buf-fence (12 subtests) ================
[21:08:14] [PASSED] test_sanitycheck
[21:08:14] [PASSED] test_signaling
[21:08:14] [PASSED] test_add_callback
[21:08:14] [PASSED] test_late_add_callback
[21:08:14] [PASSED] test_rm_callback
[21:08:14] [PASSED] test_late_rm_callback
[21:08:14] [PASSED] test_status
[21:08:14] [PASSED] test_error
[21:08:14] [PASSED] test_wait
[21:08:14] [PASSED] test_wait_timeout
[21:08:14] [PASSED] test_stub
[21:08:14] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[21:08:14] ================== [PASSED] dma-buf-fence ==================
[21:08:14] ============ dma-buf-fence-chain (11 subtests) =============
[21:08:14] [PASSED] test_sanitycheck
[21:08:14] [PASSED] test_find_seqno
[21:08:14] [PASSED] test_find_signaled
[21:08:14] [PASSED] test_find_out_of_order
[21:08:19] [PASSED] test_find_gap
[21:08:19] [PASSED] test_find_race
[21:08:19] [PASSED] test_signal_forward
[21:08:19] [PASSED] test_signal_backward
[21:08:19] [PASSED] test_wait_forward
[21:08:19] [PASSED] test_wait_backward
[21:08:19] [PASSED] test_wait_random
[21:08:19] =============== [PASSED] dma-buf-fence-chain ===============
[21:08:19] ============ dma-buf-fence-unwrap (11 subtests) ============
[21:08:19] [PASSED] test_sanitycheck
[21:08:19] [PASSED] test_unwrap_array
[21:08:19] [PASSED] test_unwrap_chain
[21:08:19] [PASSED] test_unwrap_chain_array
[21:08:19] [PASSED] test_unwrap_merge
[21:08:19] [PASSED] test_unwrap_merge_duplicate
[21:08:19] [PASSED] test_unwrap_merge_seqno
[21:08:19] [PASSED] test_unwrap_merge_order
[21:08:19] [PASSED] test_unwrap_merge_complex
[21:08:19] [PASSED] test_unwrap_merge_complex_seqno
[21:08:19] [PASSED] test_dedup_empty
[21:08:19] ============== [PASSED] dma-buf-fence-unwrap ===============
[21:08:19] ================ dma-buf-resv (5 subtests) =================
[21:08:19] [PASSED] test_sanitycheck
[21:08:19] ===================== test_signaling  ======================
[21:08:19] [PASSED] kernel
[21:08:19] [PASSED] write
[21:08:19] [PASSED] read
[21:08:19] [PASSED] bookkeep
[21:08:19] ================= [PASSED] test_signaling ==================
[21:08:19] ====================== test_for_each  ======================
[21:08:19] [PASSED] kernel
[21:08:19] [PASSED] write
[21:08:19] [PASSED] read
[21:08:19] [PASSED] bookkeep
[21:08:19] ================== [PASSED] test_for_each ==================
[21:08:19] ================= test_for_each_unlocked  ==================
[21:08:19] [PASSED] kernel
[21:08:19] [PASSED] write
[21:08:19] [PASSED] read
[21:08:19] [PASSED] bookkeep
[21:08:19] ============= [PASSED] test_for_each_unlocked ==============
[21:08:19] ===================== test_get_fences  =====================
[21:08:19] [PASSED] kernel
[21:08:19] [PASSED] write
[21:08:19] [PASSED] read
[21:08:19] [PASSED] bookkeep
[21:08:19] ================= [PASSED] test_get_fences =================
[21:08:19] ================== [PASSED] dma-buf-resv ===================
[21:08:19] ============================================================
[21:08:19] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[21:08:19] Elapsed time: 16.687s total, 2.557s configuring, 8.859s building, 5.265s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


