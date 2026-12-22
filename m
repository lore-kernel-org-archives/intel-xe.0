Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF43606A338
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:37:28 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5F3F10EA9F;
	Tue, 22 Dec 2026 17:37:27 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 421EC10EA9F;
 Tue, 22 Dec 2026 17:37:27 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=93_CI=2EKUnit=3A_success_for_drm/i915/pps=3A_Don=27t_use_a_?=
 =?utf-8?q?tiny_BIOS_power_up_delay_before_the_panel_type_is_known?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Eriksen Xie" <xiaolu.xie@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 22 Dec 2026 17:37:27 -0000
Message-ID: <179796104726.49710.11059080261333761065@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261222165646.1990539-1-xiaolu.xie@intel.com>
In-Reply-To: <20261222165646.1990539-1-xiaolu.xie@intel.com>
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

Series: drm/i915/pps: Don't use a tiny BIOS power up delay before the panel type is known
URL   : https://patchwork.freedesktop.org/series/182488/
State : success

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[17:35:13] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[17:35:18] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[17:35:40] Starting KUnit Kernel (1/1)...
[17:35:40] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[17:35:40] ================= gpu_buddy (15 subtests) ==================
[17:35:40] [PASSED] gpu_test_buddy_alloc_limit
[17:35:40] [PASSED] gpu_test_buddy_alloc_optimistic
[17:35:40] [PASSED] gpu_test_buddy_alloc_pessimistic
[17:35:40] [PASSED] gpu_test_buddy_alloc_pathological
[17:35:40] [PASSED] gpu_test_buddy_alloc_contiguous
[17:35:40] [PASSED] gpu_test_buddy_alloc_clear
[17:35:40] [PASSED] gpu_test_buddy_alloc_range
[17:35:40] [PASSED] gpu_test_buddy_alloc_range_bias
[17:35:40] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[17:35:41] [PASSED] gpu_test_buddy_fragmentation_performance
[17:35:42] [PASSED] gpu_test_buddy_dirty_tracker_performance
[17:35:42] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[17:35:42] [PASSED] gpu_test_buddy_offset_aligned_allocation
[17:35:42] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[17:35:42] [PASSED] gpu_test_buddy_addr_to_block
[17:35:42] ==================== [PASSED] gpu_buddy ====================
[17:35:42] ============================================================
[17:35:42] Testing complete. Ran 15 tests: passed: 15
[17:35:42] Elapsed time: 28.472s total, 5.119s configuring, 21.085s building, 2.206s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[17:35:42] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[17:35:45] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[17:36:23] Starting KUnit Kernel (1/1)...
[17:36:23] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[17:36:23] ================ xe_ggtt_iov (10 subtests) =================
[17:36:23] [PASSED] init_shared_pf
[17:36:23] [PASSED] init_partial_overlap
[17:36:23] [PASSED] alloc_usable_pool_low
[17:36:23] [PASSED] alloc_shareable_pool_high
[17:36:23] [PASSED] alloc_partial_overlap
[17:36:23] [PASSED] alloc_partial_overlap_usable_full
[17:36:23] [PASSED] alloc_partial_overlap_shareable_full
[17:36:23] [PASSED] alloc_shareable_pool_unavailable
[17:36:23] [PASSED] alloc_shareable_pool_oversized
[17:36:23] [PASSED] alloc_shareable_aligned_addr
[17:36:23] =================== [PASSED] xe_ggtt_iov ===================
[17:36:23] =================== xe_ggtt (3 subtests) ===================
[17:36:23] [PASSED] init_native
[17:36:23] [PASSED] alloc_usable_pool_native
[17:36:23] [PASSED] alloc_usable_pool_oversized
[17:36:23] ===================== [PASSED] xe_ggtt =====================
[17:36:23] ================== guc_buf (11 subtests) ===================
[17:36:23] [PASSED] test_smallest
[17:36:23] [PASSED] test_largest
[17:36:23] [PASSED] test_granular
[17:36:23] [PASSED] test_unique
[17:36:23] [PASSED] test_overlap
[17:36:23] [PASSED] test_reusable
[17:36:23] [PASSED] test_too_big
[17:36:23] [PASSED] test_flush
[17:36:23] [PASSED] test_lookup
[17:36:23] [PASSED] test_data
[17:36:23] [PASSED] test_class
[17:36:23] ===================== [PASSED] guc_buf =====================
[17:36:23] =================== guc_dbm (9 subtests) ===================
[17:36:23] [PASSED] test_init_out_of_range
[17:36:23] [PASSED] test_empty
[17:36:23] [PASSED] test_default
[17:36:23] ======================== test_size  ========================
[17:36:23] [PASSED] 4
[17:36:23] [PASSED] 8
[17:36:23] [PASSED] 32
[17:36:23] [PASSED] 256
[17:36:23] ==================== [PASSED] test_size ====================
[17:36:23] ======================= test_reuse  ========================
[17:36:23] [PASSED] 4
[17:36:23] [PASSED] 8
[17:36:23] [PASSED] 32
[17:36:23] [PASSED] 256
[17:36:23] =================== [PASSED] test_reuse ====================
[17:36:23] =================== test_range_overlap  ====================
[17:36:23] [PASSED] 4
[17:36:23] [PASSED] 8
[17:36:23] [PASSED] 32
[17:36:23] [PASSED] 256
[17:36:23] =============== [PASSED] test_range_overlap ================
[17:36:23] =================== test_range_compact  ====================
[17:36:23] [PASSED] 4
[17:36:23] [PASSED] 8
[17:36:23] [PASSED] 32
[17:36:23] [PASSED] 256
[17:36:23] =============== [PASSED] test_range_compact ================
[17:36:23] [PASSED] test_used_usable
[17:36:23] [PASSED] test_release_usable_range
[17:36:23] ===================== [PASSED] guc_dbm =====================
[17:36:23] ================= guc_dbm_pf (15 subtests) =================
[17:36:23] [PASSED] test_init_shared
[17:36:23] ==================== test_range_spare  =====================
[17:36:23] [PASSED] 4
[17:36:23] [PASSED] 8
[17:36:23] [PASSED] 32
[17:36:23] [PASSED] 256
[17:36:23] ================ [PASSED] test_range_spare =================
[17:36:23] [PASSED] test_limits
[17:36:23] [PASSED] test_overlap
[17:36:23] [PASSED] test_overlap_alloc
[17:36:23] [PASSED] test_overlap_release
[17:36:23] [PASSED] test_overlap_partial_init
[17:36:23] [PASSED] test_overlap_partial_shared_range_blocking
[17:36:23] [PASSED] test_used_shareable
[17:36:23] [PASSED] test_used_mixed
[17:36:23] [PASSED] test_release_shareable_range
[17:36:23] [PASSED] test_split_boundaries
[17:36:23] [PASSED] test_shareable_quota
[17:36:23] [PASSED] test_shareable_spare
[17:36:23] [PASSED] test_shareable_spare_fragmented_tail
[17:36:23] =================== [PASSED] guc_dbm_pf ====================
[17:36:23] ================== guc_idm (22 subtests) ===================
[17:36:23] [PASSED] bad_init
[17:36:23] [PASSED] no_init
[17:36:23] [PASSED] init_fini
[17:36:23] [PASSED] check_init_small
[17:36:23] [PASSED] check_init_shared
[17:36:23] [PASSED] check_used
[17:36:23] [PASSED] check_quota
[17:36:23] [PASSED] check_all
[17:36:23] [PASSED] check_limits
[17:36:23] [PASSED] check_overlap
[17:36:23] [PASSED] check_overlap_alloc
[17:36:23] [PASSED] check_overlap_release
[17:36:23] [PASSED] check_overlap_partial_init
[17:36:23] [PASSED] check_overlap_partial_shared_range_blocking
[17:36:23] [PASSED] check_used_usable
[17:36:23] [PASSED] check_used_shareable
[17:36:23] [PASSED] check_used_mixed
[17:36:23] [PASSED] check_release_usable_range
[17:36:23] [PASSED] check_release_shareable_range
[17:36:23] [PASSED] check_split_boundaries
[17:36:23] [PASSED] check_shareable_spare
[17:36:23] [PASSED] check_shareable_spare_fragmented_tail
[17:36:23] ===================== [PASSED] guc_idm =====================
[17:36:23] ============== guc_klv_helpers (14 subtests) ===============
[17:36:23] [PASSED] test_count
[17:36:23] [PASSED] test_print_nested
[17:36:23] [PASSED] test_encode_u32
[17:36:23] [PASSED] test_encode_u64
[17:36:23] [PASSED] test_encode_string
[17:36:23] [PASSED] test_encode_object_raw
[17:36:23] [PASSED] test_encode_object_klv
[17:36:23] [PASSED] test_encode_object_nested
[17:36:23] [PASSED] test_encode_object_basic
[17:36:23] ===================== test_decode_u16  =====================
[17:36:23] [PASSED] empty
[17:36:23] [PASSED] valid
[17:36:23] [PASSED] max
[17:36:23] [PASSED] big
[17:36:23] [PASSED] long
[17:36:23] ================= [PASSED] test_decode_u16 =================
[17:36:23] ===================== test_decode_u32  =====================
[17:36:23] [PASSED] empty
[17:36:23] [PASSED] valid
[17:36:23] [PASSED] max
[17:36:23] [PASSED] long
[17:36:23] ================= [PASSED] test_decode_u32 =================
[17:36:23] ===================== test_decode_u64  =====================
[17:36:23] [PASSED] empty
[17:36:23] [PASSED] short
[17:36:23] [PASSED] valid
[17:36:23] [PASSED] max
[17:36:23] [PASSED] long
[17:36:23] ================= [PASSED] test_decode_u64 =================
[17:36:23] ===================== test_decode_str  =====================
[17:36:23] [PASSED] empty
[17:36:23] [PASSED] one
[17:36:23] [PASSED] one_trash
[17:36:23] [PASSED] two
[17:36:23] [PASSED] two_trash
[17:36:23] [PASSED] three
[17:36:23] [PASSED] dword
[17:36:23] [PASSED] four
[17:36:23] [PASSED] five
[17:36:23] [PASSED] six
[17:36:23] [PASSED] seven
[17:36:23] [PASSED] qword
[17:36:23] ================= [PASSED] test_decode_str =================
[17:36:23] [PASSED] test_print
[17:36:23] ================= [PASSED] guc_klv_helpers =================
[17:36:23] ================== xe_guc_log (1 subtest) ==================
[17:36:23] =================== test_add_crash_dump  ===================
[17:36:23] [PASSED] zero_size
[17:36:23] [PASSED] single_chunk_all_zero
[17:36:23] [PASSED] single_chunk_nonzero
[17:36:23] [PASSED] span_two_chunks_all_zero
[17:36:23] [PASSED] span_two_chunks_nonzero_in_first
[17:36:23] [PASSED] span_two_chunks_nonzero_in_second
[17:36:23] [PASSED] span_three_chunks_nonzero_last_byte
[17:36:23] [PASSED] end_at_snapshot_size_all_zero
[17:36:23] [PASSED] end_at_snapshot_size_nonzero
[17:36:23] =============== [PASSED] test_add_crash_dump ===============
[17:36:23] =================== [PASSED] xe_guc_log ====================
[17:36:23] =================== xe_log (6 subtests) ====================
[17:36:23] [PASSED] demo_cper
[17:36:23] [PASSED] demo_dmesg
[17:36:23] [PASSED] test_cper_null_xe
[17:36:23] ======================= test_dmesg  ========================
[17:36:23] [PASSED] test_fatal
[17:36:23] [PASSED] test_fatal_tile
[17:36:23] [PASSED] test_fatal_gt
[17:36:23] [PASSED] test_fatal_comp
[17:36:23] [PASSED] test_fatal_comp_tile
[17:36:23] [PASSED] test_fatal_comp_gt
[17:36:23] [PASSED] test_fatal_all
[17:36:23] [PASSED] test_recoverable
[17:36:23] [PASSED] test_recoverable_tile
[17:36:23] [PASSED] test_recoverable_gt
[17:36:23] [PASSED] test_recoverable_comp
[17:36:23] [PASSED] test_recoverable_comp_tile
[17:36:23] [PASSED] test_recoverable_comp_gt
[17:36:23] [PASSED] test_recoverable_all
[17:36:23] [PASSED] test_info
[17:36:23] [PASSED] test_info_tile
[17:36:23] [PASSED] test_info_gt
[17:36:23] [PASSED] test_info_err
[17:36:23] [PASSED] test_info_comp
[17:36:23] [PASSED] test_info_comp_tile
[17:36:23] [PASSED] test_info_comp_gt
[17:36:23] [PASSED] test_info_all
[17:36:23] [PASSED] test_hw_fatal
[17:36:23] [PASSED] test_hw_recoverable
[17:36:23] [PASSED] test_hw_corrected
[17:36:23] [PASSED] test_hw_informational
[17:36:23] =================== [PASSED] test_dmesg ====================
[17:36:23] ====================== test_sw_cper  =======================
[17:36:23] [PASSED] sw-fatal-errno
[17:36:23] [PASSED] sw-recoverable-errno
[17:36:23] [PASSED] sw-corrected
[17:36:23] [PASSED] sw-informational
[17:36:23] [PASSED] sw-with-error-class
[17:36:23] ================== [PASSED] test_sw_cper ===================
[17:36:23] ====================== test_invalid  =======================
[17:36:23] [SKIPPED] no-component no-location no-warn (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] reserved location (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] unknown location (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] nonzero-device-id location (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] invalid-tile-id location (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] invalid-gt-id location (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] unknown component class (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] unknown system component (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] unknown hardware component (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] [SKIPPED] unknown component and location (requires CONFIG_DRM_XE_DEBUG)
[17:36:23] ================== [SKIPPED] test_invalid ==================
[17:36:23] ===================== [PASSED] xe_log ======================
[17:36:23] ================== no_relay (3 subtests) ===================
[17:36:23] [PASSED] xe_drops_guc2pf_if_not_ready
[17:36:23] [PASSED] xe_drops_guc2vf_if_not_ready
[17:36:23] [PASSED] xe_rejects_send_if_not_ready
[17:36:23] ==================== [PASSED] no_relay =====================
[17:36:23] ================== pf_relay (14 subtests) ==================
[17:36:23] [PASSED] pf_rejects_guc2pf_too_short
[17:36:23] [PASSED] pf_rejects_guc2pf_too_long
[17:36:23] [PASSED] pf_rejects_guc2pf_no_payload
[17:36:23] [PASSED] pf_fails_no_payload
[17:36:23] [PASSED] pf_fails_bad_origin
[17:36:23] [PASSED] pf_fails_bad_type
[17:36:23] [PASSED] pf_txn_reports_error
[17:36:23] [PASSED] pf_txn_sends_pf2guc
[17:36:23] [PASSED] pf_sends_pf2guc
[17:36:23] [SKIPPED] pf_loopback_nop (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[17:36:23] [SKIPPED] pf_loopback_echo (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[17:36:23] [SKIPPED] pf_loopback_fail (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[17:36:23] [SKIPPED] pf_loopback_busy (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[17:36:23] [SKIPPED] pf_loopback_retry (requires CONFIG_DRM_XE_DEBUG_SRIOV)
[17:36:23] ==================== [PASSED] pf_relay =====================
[17:36:23] ================== vf_relay (3 subtests) ===================
[17:36:23] [PASSED] vf_rejects_guc2vf_too_short
[17:36:23] [PASSED] vf_rejects_guc2vf_too_long
[17:36:23] [PASSED] vf_rejects_guc2vf_no_payload
[17:36:23] ==================== [PASSED] vf_relay =====================
[17:36:23] ================ pf_gt_config (9 subtests) =================
[17:36:23] [PASSED] fair_contexts_1vf
[17:36:23] [PASSED] fair_doorbells_1vf
[17:36:23] [PASSED] fair_ggtt_1vf
[17:36:23] ====================== fair_vram_1vf  ======================
[17:36:23] [PASSED] 3.50 GiB
[17:36:23] [PASSED] 11.5 GiB
[17:36:23] [PASSED] 15.5 GiB
[17:36:23] [PASSED] 31.5 GiB
[17:36:23] [PASSED] 63.5 GiB
[17:36:23] [PASSED] 1.91 GiB
[17:36:23] ================== [PASSED] fair_vram_1vf ==================
[17:36:23] ================ fair_vram_1vf_admin_only  =================
[17:36:23] [PASSED] 3.50 GiB
[17:36:23] [PASSED] 11.5 GiB
[17:36:23] [PASSED] 15.5 GiB
[17:36:23] [PASSED] 31.5 GiB
[17:36:23] [PASSED] 63.5 GiB
[17:36:23] [PASSED] 1.91 GiB
[17:36:23] ============ [PASSED] fair_vram_1vf_admin_only =============
[17:36:23] ====================== fair_contexts  ======================
[17:36:23] [PASSED] 1 VF
[17:36:23] [PASSED] 2 VFs
[17:36:23] [PASSED] 3 VFs
[17:36:23] [PASSED] 4 VFs
[17:36:23] [PASSED] 5 VFs
[17:36:23] [PASSED] 6 VFs
[17:36:23] [PASSED] 7 VFs
[17:36:23] [PASSED] 8 VFs
[17:36:23] [PASSED] 9 VFs
[17:36:23] [PASSED] 10 VFs
[17:36:23] [PASSED] 11 VFs
[17:36:23] [PASSED] 12 VFs
[17:36:23] [PASSED] 13 VFs
[17:36:23] [PASSED] 14 VFs
[17:36:23] [PASSED] 15 VFs
[17:36:23] [PASSED] 16 VFs
[17:36:23] [PASSED] 17 VFs
[17:36:23] [PASSED] 18 VFs
[17:36:23] [PASSED] 19 VFs
[17:36:23] [PASSED] 20 VFs
[17:36:23] [PASSED] 21 VFs
[17:36:23] [PASSED] 22 VFs
[17:36:23] [PASSED] 23 VFs
[17:36:23] [PASSED] 24 VFs
[17:36:23] [PASSED] 25 VFs
[17:36:23] [PASSED] 26 VFs
[17:36:23] [PASSED] 27 VFs
[17:36:23] [PASSED] 28 VFs
[17:36:23] [PASSED] 29 VFs
[17:36:23] [PASSED] 30 VFs
[17:36:23] [PASSED] 31 VFs
[17:36:23] [PASSED] 32 VFs
[17:36:23] [PASSED] 33 VFs
[17:36:23] [PASSED] 34 VFs
[17:36:23] [PASSED] 35 VFs
[17:36:23] [PASSED] 36 VFs
[17:36:23] [PASSED] 37 VFs
[17:36:23] [PASSED] 38 VFs
[17:36:23] [PASSED] 39 VFs
[17:36:23] [PASSED] 40 VFs
[17:36:23] [PASSED] 41 VFs
[17:36:23] [PASSED] 42 VFs
[17:36:23] [PASSED] 43 VFs
[17:36:23] [PASSED] 44 VFs
[17:36:23] [PASSED] 45 VFs
[17:36:23] [PASSED] 46 VFs
[17:36:23] [PASSED] 47 VFs
[17:36:23] [PASSED] 48 VFs
[17:36:23] [PASSED] 49 VFs
[17:36:23] [PASSED] 50 VFs
[17:36:23] [PASSED] 51 VFs
[17:36:23] [PASSED] 52 VFs
[17:36:23] [PASSED] 53 VFs
[17:36:23] [PASSED] 54 VFs
[17:36:23] [PASSED] 55 VFs
[17:36:23] [PASSED] 56 VFs
[17:36:23] [PASSED] 57 VFs
[17:36:23] [PASSED] 58 VFs
[17:36:23] [PASSED] 59 VFs
[17:36:23] [PASSED] 60 VFs
[17:36:23] [PASSED] 61 VFs
[17:36:23] [PASSED] 62 VFs
[17:36:23] [PASSED] 63 VFs
[17:36:23] ================== [PASSED] fair_contexts ==================
[17:36:23] ===================== fair_doorbells  ======================
[17:36:23] [PASSED] 1 VF
[17:36:23] [PASSED] 2 VFs
[17:36:23] [PASSED] 3 VFs
[17:36:23] [PASSED] 4 VFs
[17:36:23] [PASSED] 5 VFs
[17:36:23] [PASSED] 6 VFs
[17:36:23] [PASSED] 7 VFs
[17:36:23] [PASSED] 8 VFs
[17:36:23] [PASSED] 9 VFs
[17:36:23] [PASSED] 10 VFs
[17:36:23] [PASSED] 11 VFs
[17:36:23] [PASSED] 12 VFs
[17:36:23] [PASSED] 13 VFs
[17:36:23] [PASSED] 14 VFs
[17:36:23] [PASSED] 15 VFs
[17:36:23] [PASSED] 16 VFs
[17:36:23] [PASSED] 17 VFs
[17:36:23] [PASSED] 18 VFs
[17:36:23] [PASSED] 19 VFs
[17:36:23] [PASSED] 20 VFs
[17:36:23] [PASSED] 21 VFs
[17:36:23] [PASSED] 22 VFs
[17:36:23] [PASSED] 23 VFs
[17:36:23] [PASSED] 24 VFs
[17:36:23] [PASSED] 25 VFs
[17:36:23] [PASSED] 26 VFs
[17:36:23] [PASSED] 27 VFs
[17:36:23] [PASSED] 28 VFs
[17:36:23] [PASSED] 29 VFs
[17:36:23] [PASSED] 30 VFs
[17:36:23] [PASSED] 31 VFs
[17:36:23] [PASSED] 32 VFs
[17:36:23] [PASSED] 33 VFs
[17:36:23] [PASSED] 34 VFs
[17:36:23] [PASSED] 35 VFs
[17:36:23] [PASSED] 36 VFs
[17:36:23] [PASSED] 37 VFs
[17:36:23] [PASSED] 38 VFs
[17:36:23] [PASSED] 39 VFs
[17:36:23] [PASSED] 40 VFs
[17:36:23] [PASSED] 41 VFs
[17:36:23] [PASSED] 42 VFs
[17:36:23] [PASSED] 43 VFs
[17:36:23] [PASSED] 44 VFs
[17:36:23] [PASSED] 45 VFs
[17:36:23] [PASSED] 46 VFs
[17:36:23] [PASSED] 47 VFs
[17:36:23] [PASSED] 48 VFs
[17:36:23] [PASSED] 49 VFs
[17:36:23] [PASSED] 50 VFs
[17:36:23] [PASSED] 51 VFs
[17:36:23] [PASSED] 52 VFs
[17:36:23] [PASSED] 53 VFs
[17:36:23] [PASSED] 54 VFs
[17:36:23] [PASSED] 55 VFs
[17:36:23] [PASSED] 56 VFs
[17:36:23] [PASSED] 57 VFs
[17:36:23] [PASSED] 58 VFs
[17:36:23] [PASSED] 59 VFs
[17:36:23] [PASSED] 60 VFs
[17:36:23] [PASSED] 61 VFs
[17:36:23] [PASSED] 62 VFs
[17:36:23] [PASSED] 63 VFs
[17:36:23] ================= [PASSED] fair_doorbells ==================
[17:36:23] ======================== fair_ggtt  ========================
[17:36:23] [PASSED] 1 VF
[17:36:23] [PASSED] 2 VFs
[17:36:23] [PASSED] 3 VFs
[17:36:23] [PASSED] 4 VFs
[17:36:23] [PASSED] 5 VFs
[17:36:23] [PASSED] 6 VFs
[17:36:23] [PASSED] 7 VFs
[17:36:23] [PASSED] 8 VFs
[17:36:23] [PASSED] 9 VFs
[17:36:23] [PASSED] 10 VFs
[17:36:23] [PASSED] 11 VFs
[17:36:23] [PASSED] 12 VFs
[17:36:23] [PASSED] 13 VFs
[17:36:23] [PASSED] 14 VFs
[17:36:23] [PASSED] 15 VFs
[17:36:23] [PASSED] 16 VFs
[17:36:23] [PASSED] 17 VFs
[17:36:23] [PASSED] 18 VFs
[17:36:23] [PASSED] 19 VFs
[17:36:23] [PASSED] 20 VFs
[17:36:23] [PASSED] 21 VFs
[17:36:23] [PASSED] 22 VFs
[17:36:23] [PASSED] 23 VFs
[17:36:23] [PASSED] 24 VFs
[17:36:23] [PASSED] 25 VFs
[17:36:23] [PASSED] 26 VFs
[17:36:23] [PASSED] 27 VFs
[17:36:23] [PASSED] 28 VFs
[17:36:23] [PASSED] 29 VFs
[17:36:23] [PASSED] 30 VFs
[17:36:23] [PASSED] 31 VFs
[17:36:23] [PASSED] 32 VFs
[17:36:23] [PASSED] 33 VFs
[17:36:23] [PASSED] 34 VFs
[17:36:23] [PASSED] 35 VFs
[17:36:23] [PASSED] 36 VFs
[17:36:23] [PASSED] 37 VFs
[17:36:23] [PASSED] 38 VFs
[17:36:23] [PASSED] 39 VFs
[17:36:23] [PASSED] 40 VFs
[17:36:23] [PASSED] 41 VFs
[17:36:23] [PASSED] 42 VFs
[17:36:23] [PASSED] 43 VFs
[17:36:23] [PASSED] 44 VFs
[17:36:23] [PASSED] 45 VFs
[17:36:23] [PASSED] 46 VFs
[17:36:23] [PASSED] 47 VFs
[17:36:23] [PASSED] 48 VFs
[17:36:23] [PASSED] 49 VFs
[17:36:23] [PASSED] 50 VFs
[17:36:23] [PASSED] 51 VFs
[17:36:23] [PASSED] 52 VFs
[17:36:23] [PASSED] 53 VFs
[17:36:23] [PASSED] 54 VFs
[17:36:23] [PASSED] 55 VFs
[17:36:23] [PASSED] 56 VFs
[17:36:23] [PASSED] 57 VFs
[17:36:23] [PASSED] 58 VFs
[17:36:23] [PASSED] 59 VFs
[17:36:23] [PASSED] 60 VFs
[17:36:23] [PASSED] 61 VFs
[17:36:23] [PASSED] 62 VFs
[17:36:23] [PASSED] 63 VFs
[17:36:23] ==================== [PASSED] fair_ggtt ====================
[17:36:23] ======================== fair_vram  ========================
[17:36:23] [PASSED] 1 VF
[17:36:23] [PASSED] 2 VFs
[17:36:23] [PASSED] 3 VFs
[17:36:23] [PASSED] 4 VFs
[17:36:23] [PASSED] 5 VFs
[17:36:23] [PASSED] 6 VFs
[17:36:23] [PASSED] 7 VFs
[17:36:23] [PASSED] 8 VFs
[17:36:23] [PASSED] 9 VFs
[17:36:23] [PASSED] 10 VFs
[17:36:23] [PASSED] 11 VFs
[17:36:23] [PASSED] 12 VFs
[17:36:23] [PASSED] 13 VFs
[17:36:23] [PASSED] 14 VFs
[17:36:23] [PASSED] 15 VFs
[17:36:23] [PASSED] 16 VFs
[17:36:23] [PASSED] 17 VFs
[17:36:23] [PASSED] 18 VFs
[17:36:23] [PASSED] 19 VFs
[17:36:23] [PASSED] 20 VFs
[17:36:23] [PASSED] 21 VFs
[17:36:23] [PASSED] 22 VFs
[17:36:23] [PASSED] 23 VFs
[17:36:23] [PASSED] 24 VFs
[17:36:23] [PASSED] 25 VFs
[17:36:23] [PASSED] 26 VFs
[17:36:23] [PASSED] 27 VFs
[17:36:23] [PASSED] 28 VFs
[17:36:23] [PASSED] 29 VFs
[17:36:23] [PASSED] 30 VFs
[17:36:23] [PASSED] 31 VFs
[17:36:23] [PASSED] 32 VFs
[17:36:23] [PASSED] 33 VFs
[17:36:23] [PASSED] 34 VFs
[17:36:23] [PASSED] 35 VFs
[17:36:23] [PASSED] 36 VFs
[17:36:23] [PASSED] 37 VFs
[17:36:23] [PASSED] 38 VFs
[17:36:23] [PASSED] 39 VFs
[17:36:23] [PASSED] 40 VFs
[17:36:23] [PASSED] 41 VFs
[17:36:23] [PASSED] 42 VFs
[17:36:23] [PASSED] 43 VFs
[17:36:23] [PASSED] 44 VFs
[17:36:23] [PASSED] 45 VFs
[17:36:23] [PASSED] 46 VFs
[17:36:23] [PASSED] 47 VFs
[17:36:23] [PASSED] 48 VFs
[17:36:23] [PASSED] 49 VFs
[17:36:23] [PASSED] 50 VFs
[17:36:23] [PASSED] 51 VFs
[17:36:23] [PASSED] 52 VFs
[17:36:23] [PASSED] 53 VFs
[17:36:23] [PASSED] 54 VFs
[17:36:23] [PASSED] 55 VFs
[17:36:23] [PASSED] 56 VFs
[17:36:23] [PASSED] 57 VFs
[17:36:23] [PASSED] 58 VFs
[17:36:23] [PASSED] 59 VFs
[17:36:23] [PASSED] 60 VFs
[17:36:23] [PASSED] 61 VFs
[17:36:23] [PASSED] 62 VFs
[17:36:23] [PASSED] 63 VFs
[17:36:23] ==================== [PASSED] fair_vram ====================
[17:36:23] ================== [PASSED] pf_gt_config ===================
[17:36:23] ===================== lmtt (1 subtest) =====================
[17:36:23] ======================== test_ops  =========================
[17:36:23] [PASSED] 2-level
[17:36:23] [PASSED] multi-level
[17:36:23] ==================== [PASSED] test_ops =====================
[17:36:23] ====================== [PASSED] lmtt =======================
[17:36:23] ================= sriov_packet (1 subtest) =================
[17:36:23] [PASSED] test_descriptor_init
[17:36:23] ================== [PASSED] sriov_packet ===================
[17:36:23] ================ pf_profiles (30 subtests) =================
[17:36:23] [PASSED] import_valid
[17:36:23] [PASSED] import_without_version
[17:36:23] [PASSED] import_version_not_first
[17:36:23] [PASSED] import_concatenated
[17:36:23] [PASSED] import_concatenated_is_atomic
[17:36:23] [PASSED] import_unsupported_major
[17:36:23] [PASSED] import_newer_minor
[17:36:23] [PASSED] import_other_device
[17:36:23] [PASSED] import_same_name_other_device
[17:36:23] [PASSED] import_duplicate_is_atomic
[17:36:23] [PASSED] import_already_imported
[17:36:23] [PASSED] import_duplicate_keys
[17:36:23] [PASSED] import_missing_keys
[17:36:23] [PASSED] import_zero_values
[17:36:23] [PASSED] import_invalid_num_vfs
[17:36:23] [PASSED] import_over_max_vfs
[17:36:23] [PASSED] import_invalid_pf_priority
[17:36:23] [PASSED] import_invalid_vf_priority
[17:36:23] [PASSED] import_invalid_name
[17:36:23] [PASSED] import_invalid_description
[17:36:23] [PASSED] import_invalid_devids
[17:36:23] [PASSED] import_too_many_profiles
[17:36:23] [PASSED] import_invalid_blob_size
[17:36:23] [PASSED] replace_profiles
[17:36:23] [PASSED] replace_invalid_keeps_profiles
[17:36:23] [PASSED] replace_other_device_keeps_profiles
[17:36:23] [PASSED] replace_empty_deletes_all
[17:36:23] [PASSED] replace_frees_space
[17:36:23] [PASSED] replace_busy
[17:36:23] [PASSED] replace_held
[17:36:23] =================== [PASSED] pf_profiles ===================
[17:36:23] ================= pf_service (11 subtests) =================
[17:36:23] [PASSED] pf_negotiate_any
[17:36:23] [PASSED] pf_negotiate_base_match
[17:36:23] [PASSED] pf_negotiate_base_newer
[17:36:23] [PASSED] pf_negotiate_base_next
[17:36:23] [SKIPPED] pf_negotiate_base_older (no older minor)
[17:36:23] [PASSED] pf_negotiate_base_prev
[17:36:23] [PASSED] pf_negotiate_latest_match
[17:36:23] [PASSED] pf_negotiate_latest_newer
[17:36:23] [PASSED] pf_negotiate_latest_next
[17:36:23] [SKIPPED] pf_negotiate_latest_older (no older minor)
[17:36:23] [SKIPPED] pf_negotiate_latest_prev (no prev major)
[17:36:23] =================== [PASSED] pf_service ====================
[17:36:23] ================= xe_guc_g2g (2 subtests) ==================
[17:36:23] ============== xe_live_guc_g2g_kunit_default  ==============
[17:36:23] ========= [SKIPPED] xe_live_guc_g2g_kunit_default ==========
[17:36:23] ============== xe_live_guc_g2g_kunit_allmem  ===============
[17:36:23] ========== [SKIPPED] xe_live_guc_g2g_kunit_allmem ==========
[17:36:23] =================== [SKIPPED] xe_guc_g2g ===================
[17:36:23] =================== xe_mocs (2 subtests) ===================
[17:36:23] ================ xe_live_mocs_kernel_kunit  ================
[17:36:23] =========== [SKIPPED] xe_live_mocs_kernel_kunit ============
[17:36:23] ================ xe_live_mocs_reset_kunit  =================
[17:36:23] ============ [SKIPPED] xe_live_mocs_reset_kunit ============
[17:36:23] ==================== [SKIPPED] xe_mocs =====================
[17:36:23] ================= xe_migrate (3 subtests) ==================
[17:36:23] ================= xe_migrate_sanity_kunit  =================
[17:36:23] ============ [SKIPPED] xe_migrate_sanity_kunit =============
[17:36:23] ================== xe_validate_ccs_kunit  ==================
[17:36:23] ============= [SKIPPED] xe_validate_ccs_kunit ==============
[17:36:23] ============= xe_migrate_access_memory_kunit  ==============
[17:36:23] ========= [SKIPPED] xe_migrate_access_memory_kunit =========
[17:36:23] =================== [SKIPPED] xe_migrate ===================
[17:36:23] ================== xe_dma_buf (1 subtest) ==================
[17:36:23] ==================== xe_dma_buf_kunit  =====================
[17:36:23] ================ [SKIPPED] xe_dma_buf_kunit ================
[17:36:23] =================== [SKIPPED] xe_dma_buf ===================
[17:36:23] ================= xe_bo_shrink (1 subtest) =================
[17:36:23] =================== xe_bo_shrink_kunit  ====================
[17:36:23] =============== [SKIPPED] xe_bo_shrink_kunit ===============
[17:36:23] ================== [SKIPPED] xe_bo_shrink ==================
[17:36:23] ==================== xe_bo (2 subtests) ====================
[17:36:23] ================== xe_ccs_migrate_kunit  ===================
[17:36:23] ============== [SKIPPED] xe_ccs_migrate_kunit ==============
[17:36:23] ==================== xe_bo_evict_kunit  ====================
[17:36:23] =============== [SKIPPED] xe_bo_evict_kunit ================
[17:36:23] ===================== [SKIPPED] xe_bo ======================
[17:36:23] =================== xe_any (9 subtests) ====================
[17:36:23] [PASSED] test_to_xe
[17:36:23] [PASSED] test_to_dev
[17:36:23] [PASSED] test_to_pdev
[17:36:23] [PASSED] test_to_drm
[17:36:23] [PASSED] test_if_pdev
[17:36:23] [PASSED] test_if_xe
[17:36:23] [PASSED] test_if_tile
[17:36:23] [PASSED] test_if_gt
[17:36:23] [PASSED] test_to_id
[17:36:23] ===================== [PASSED] xe_any ======================
[17:36:23] ==================== args (13 subtests) ====================
[17:36:23] [PASSED] count_args_test
[17:36:23] [PASSED] call_args_example
[17:36:23] [PASSED] call_args_test
[17:36:23] [PASSED] drop_first_arg_example
[17:36:23] [PASSED] drop_first_arg_test
[17:36:23] [PASSED] first_arg_example
[17:36:23] [PASSED] first_arg_test
[17:36:23] [PASSED] last_arg_example
[17:36:23] [PASSED] last_arg_test
[17:36:23] [PASSED] pick_arg_example
[17:36:23] [PASSED] if_args_example
[17:36:23] [PASSED] if_args_test
[17:36:23] [PASSED] sep_comma_example
[17:36:23] ====================== [PASSED] args =======================
[17:36:23] =================== xe_pci (3 subtests) ====================
[17:36:23] ==================== check_graphics_ip  ====================
[17:36:23] [PASSED] 12.00 Xe_LP
[17:36:23] [PASSED] 12.10 Xe_LP+
[17:36:23] [PASSED] 12.55 Xe_HPG
[17:36:23] [PASSED] 12.60 Xe_HPC
[17:36:23] [PASSED] 12.70 Xe_LPG
[17:36:23] [PASSED] 12.71 Xe_LPG
[17:36:23] [PASSED] 12.74 Xe_LPG+
[17:36:23] [PASSED] 20.01 Xe2_HPG
[17:36:23] [PASSED] 20.02 Xe2_HPG
[17:36:23] [PASSED] 20.04 Xe2_LPG
[17:36:23] [PASSED] 30.00 Xe3_LPG
[17:36:23] [PASSED] 30.01 Xe3_LPG
[17:36:23] [PASSED] 30.03 Xe3_LPG
[17:36:23] [PASSED] 30.04 Xe3_LPG
[17:36:23] [PASSED] 30.05 Xe3_LPG
[17:36:23] [PASSED] 35.10 Xe3p_LPG
[17:36:23] [PASSED] 35.11 Xe3p_XPC
[17:36:23] ================ [PASSED] check_graphics_ip ================
[17:36:23] ===================== check_media_ip  ======================
[17:36:23] [PASSED] 12.00 Xe_M
[17:36:23] [PASSED] 12.55 Xe_HPM
[17:36:23] [PASSED] 13.00 Xe_LPM+
[17:36:23] [PASSED] 13.01 Xe2_HPM
[17:36:23] [PASSED] 20.00 Xe2_LPM
[17:36:23] [PASSED] 30.00 Xe3_LPM
[17:36:23] [PASSED] 30.02 Xe3_LPM
[17:36:23] [PASSED] 35.00 Xe3p_LPM
[17:36:23] [PASSED] 35.03 Xe3p_HPM
[17:36:23] ================= [PASSED] check_media_ip ==================
[17:36:23] =================== check_platform_desc  ===================
[17:36:23] [PASSED] 0x9A60 (TIGERLAKE)
[17:36:23] [PASSED] 0x9A68 (TIGERLAKE)
[17:36:23] [PASSED] 0x9A70 (TIGERLAKE)
[17:36:23] [PASSED] 0x9A40 (TIGERLAKE)
[17:36:23] [PASSED] 0x9A49 (TIGERLAKE)
[17:36:23] [PASSED] 0x9A59 (TIGERLAKE)
[17:36:23] [PASSED] 0x9A78 (TIGERLAKE)
[17:36:23] [PASSED] 0x9AC0 (TIGERLAKE)
[17:36:23] [PASSED] 0x9AC9 (TIGERLAKE)
[17:36:23] [PASSED] 0x9AD9 (TIGERLAKE)
[17:36:23] [PASSED] 0x9AF8 (TIGERLAKE)
[17:36:23] [PASSED] 0x4C80 (ROCKETLAKE)
[17:36:23] [PASSED] 0x4C8A (ROCKETLAKE)
[17:36:23] [PASSED] 0x4C8B (ROCKETLAKE)
[17:36:23] [PASSED] 0x4C8C (ROCKETLAKE)
[17:36:23] [PASSED] 0x4C90 (ROCKETLAKE)
[17:36:23] [PASSED] 0x4C9A (ROCKETLAKE)
[17:36:23] [PASSED] 0x4680 (ALDERLAKE_S)
[17:36:23] [PASSED] 0x4682 (ALDERLAKE_S)
[17:36:23] [PASSED] 0x4688 (ALDERLAKE_S)
[17:36:23] [PASSED] 0x468A (ALDERLAKE_S)
[17:36:23] [PASSED] 0x468B (ALDERLAKE_S)
[17:36:23] [PASSED] 0x4690 (ALDERLAKE_S)
[17:36:23] [PASSED] 0x4692 (ALDERLAKE_S)
[17:36:23] [PASSED] 0x4693 (ALDERLAKE_S)
[17:36:23] [PASSED] 0x46A0 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46A1 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46A2 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46A3 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46A6 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46A8 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46AA (ALDERLAKE_P)
[17:36:23] [PASSED] 0x462A (ALDERLAKE_P)
[17:36:23] [PASSED] 0x4626 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x4628 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46B0 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46B1 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46B2 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46B3 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46C0 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46C1 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46C2 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46C3 (ALDERLAKE_P)
[17:36:23] [PASSED] 0x46D0 (ALDERLAKE_N)
[17:36:23] [PASSED] 0x46D1 (ALDERLAKE_N)
[17:36:23] [PASSED] 0x46D2 (ALDERLAKE_N)
[17:36:23] [PASSED] 0x46D3 (ALDERLAKE_N)
[17:36:23] [PASSED] 0x46D4 (ALDERLAKE_N)
[17:36:23] [PASSED] 0xA721 (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7A1 (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7A9 (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7AC (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7AD (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA720 (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7A0 (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7A8 (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7AA (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA7AB (ALDERLAKE_P)
[17:36:23] [PASSED] 0xA780 (ALDERLAKE_S)
[17:36:23] [PASSED] 0xA781 (ALDERLAKE_S)
[17:36:23] [PASSED] 0xA782 (ALDERLAKE_S)
[17:36:23] [PASSED] 0xA783 (ALDERLAKE_S)
[17:36:23] [PASSED] 0xA788 (ALDERLAKE_S)
[17:36:23] [PASSED] 0xA789 (ALDERLAKE_S)
[17:36:23] [PASSED] 0xA78A (ALDERLAKE_S)
[17:36:23] [PASSED] 0xA78B (ALDERLAKE_S)
[17:36:23] [PASSED] 0x4905 (DG1)
[17:36:23] [PASSED] 0x4906 (DG1)
[17:36:23] [PASSED] 0x4907 (DG1)
[17:36:23] [PASSED] 0x4908 (DG1)
[17:36:23] [PASSED] 0x4909 (DG1)
[17:36:23] [PASSED] 0x56C0 (DG2)
[17:36:23] [PASSED] 0x56C2 (DG2)
[17:36:23] [PASSED] 0x56C1 (DG2)
[17:36:23] [PASSED] 0x7D51 (METEORLAKE)
[17:36:23] [PASSED] 0x7DD1 (METEORLAKE)
[17:36:23] [PASSED] 0x7D41 (METEORLAKE)
[17:36:23] [PASSED] 0x7D67 (METEORLAKE)
[17:36:23] [PASSED] 0xB640 (METEORLAKE)
[17:36:23] [PASSED] 0x56A0 (DG2)
[17:36:23] [PASSED] 0x56A1 (DG2)
[17:36:23] [PASSED] 0x56A2 (DG2)
[17:36:23] [PASSED] 0x56BE (DG2)
[17:36:23] [PASSED] 0x56BF (DG2)
[17:36:23] [PASSED] 0x5690 (DG2)
[17:36:23] [PASSED] 0x5691 (DG2)
[17:36:23] [PASSED] 0x5692 (DG2)
[17:36:23] [PASSED] 0x56A5 (DG2)
[17:36:23] [PASSED] 0x56A6 (DG2)
[17:36:23] [PASSED] 0x56B0 (DG2)
[17:36:23] [PASSED] 0x56B1 (DG2)
[17:36:23] [PASSED] 0x56BA (DG2)
[17:36:23] [PASSED] 0x56BB (DG2)
[17:36:23] [PASSED] 0x56BC (DG2)
[17:36:23] [PASSED] 0x56BD (DG2)
[17:36:23] [PASSED] 0x5693 (DG2)
[17:36:23] [PASSED] 0x5694 (DG2)
[17:36:23] [PASSED] 0x5695 (DG2)
[17:36:23] [PASSED] 0x56A3 (DG2)
[17:36:23] [PASSED] 0x56A4 (DG2)
[17:36:23] [PASSED] 0x56B2 (DG2)
[17:36:23] [PASSED] 0x56B3 (DG2)
[17:36:23] [PASSED] 0x5696 (DG2)
[17:36:23] [PASSED] 0x5697 (DG2)
[17:36:23] [PASSED] 0xB69 (PVC)
[17:36:23] [PASSED] 0xB6E (PVC)
[17:36:23] [PASSED] 0xBD4 (PVC)
[17:36:23] [PASSED] 0xBD5 (PVC)
[17:36:23] [PASSED] 0xBD6 (PVC)
[17:36:23] [PASSED] 0xBD7 (PVC)
[17:36:23] [PASSED] 0xBD8 (PVC)
[17:36:23] [PASSED] 0xBD9 (PVC)
[17:36:23] [PASSED] 0xBDA (PVC)
[17:36:23] [PASSED] 0xBDB (PVC)
[17:36:23] [PASSED] 0xBE0 (PVC)
[17:36:23] [PASSED] 0xBE1 (PVC)
[17:36:23] [PASSED] 0xBE5 (PVC)
[17:36:23] [PASSED] 0x7D40 (METEORLAKE)
[17:36:23] [PASSED] 0x7D45 (METEORLAKE)
[17:36:23] [PASSED] 0x7D55 (METEORLAKE)
[17:36:23] [PASSED] 0x7D60 (METEORLAKE)
[17:36:23] [PASSED] 0x7DD5 (METEORLAKE)
[17:36:23] [PASSED] 0x6420 (LUNARLAKE)
[17:36:23] [PASSED] 0x64A0 (LUNARLAKE)
[17:36:23] [PASSED] 0x64B0 (LUNARLAKE)
[17:36:23] [PASSED] 0xE202 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE209 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE20B (BATTLEMAGE)
[17:36:23] [PASSED] 0xE20C (BATTLEMAGE)
[17:36:23] [PASSED] 0xE20D (BATTLEMAGE)
[17:36:23] [PASSED] 0xE210 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE211 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE212 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE216 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE220 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE221 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE222 (BATTLEMAGE)
[17:36:23] [PASSED] 0xE223 (BATTLEMAGE)
[17:36:23] [PASSED] 0xB080 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB081 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB082 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB083 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB084 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB085 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB086 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB087 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB08F (PANTHERLAKE)
[17:36:23] [PASSED] 0xB090 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB0A0 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB0A1 (PANTHERLAKE)
[17:36:23] [PASSED] 0xB0B0 (PANTHERLAKE)
[17:36:23] [PASSED] 0xFD80 (PANTHERLAKE)
[17:36:23] [PASSED] 0xFD81 (PANTHERLAKE)
[17:36:23] [PASSED] 0xD740 (NOVALAKE_S)
[17:36:23] [PASSED] 0xD741 (NOVALAKE_S)
[17:36:23] [PASSED] 0xD742 (NOVALAKE_S)
[17:36:23] [PASSED] 0xD743 (NOVALAKE_S)
[17:36:23] [PASSED] 0xD745 (NOVALAKE_S)
[17:36:23] [PASSED] 0xD74A (NOVALAKE_S)
[17:36:23] [PASSED] 0xD74B (NOVALAKE_S)
[17:36:23] [PASSED] 0x674C (CRESCENTISLAND)
[17:36:23] [PASSED] 0x674D (CRESCENTISLAND)
[17:36:23] [PASSED] 0x674E (CRESCENTISLAND)
[17:36:23] [PASSED] 0x674F (CRESCENTISLAND)
[17:36:23] [PASSED] 0x6750 (CRESCENTISLAND)
[17:36:23] [PASSED] 0x6751 (CRESCENTISLAND)
[17:36:23] [PASSED] 0x6752 (CRESCENTISLAND)
[17:36:23] [PASSED] 0x6753 (CRESCENTISLAND)
[17:36:23] [PASSED] 0x6754 (CRESCENTISLAND)
[17:36:23] [PASSED] 0x6755 (CRESCENTISLAND)
[17:36:23] [PASSED] 0x6756 (CRESCENTISLAND)
[17:36:23] [PASSED] 0xD74F (NOVALAKE_P)
[17:36:23] [PASSED] 0xD750 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD751 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD752 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD753 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD754 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD755 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD756 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD757 (NOVALAKE_P)
[17:36:23] [PASSED] 0xD75F (NOVALAKE_P)
[17:36:23] =============== [PASSED] check_platform_desc ===============
[17:36:23] ===================== [PASSED] xe_pci ======================
[17:36:23] ============= xe_rtp_tables_test (5 subtests) ==============
[17:36:23] ================== xe_rtp_table_gt_test  ===================
[17:36:23] [PASSED] gt_was/14011060649
[17:36:23] [PASSED] gt_was/14011059788
[17:36:23] [PASSED] gt_was/14015795083
[17:36:23] [PASSED] gt_was/16021867713
[17:36:23] [PASSED] gt_was/14019449301
[17:36:23] [PASSED] gt_was/16028005424
[17:36:23] [PASSED] gt_was/14026578760
[17:36:23] [PASSED] gt_was/1409420604
[17:36:23] [PASSED] gt_was/1408615072
[17:36:23] [PASSED] gt_was/22010523718
[17:36:23] [PASSED] gt_was/14011006942
[17:36:23] [PASSED] gt_was/14014830051
[17:36:23] [PASSED] gt_was/18018781329
[17:36:23] [PASSED] gt_was/1509235366
[17:36:23] [PASSED] gt_was/18018781329
[17:36:23] [PASSED] gt_was/16016694945
[17:36:23] [PASSED] gt_was/14018575942
[17:36:23] [PASSED] gt_was/22016670082
[17:36:23] [PASSED] gt_was/22016670082
[17:36:23] [PASSED] gt_was/14017421178
[17:36:23] [PASSED] gt_was/16025250150
[17:36:23] [PASSED] gt_was/14021871409
[17:36:23] [PASSED] gt_was/16021865536
[17:36:23] [PASSED] gt_was/14021486841
[17:36:23] [PASSED] gt_was/14025160223
[17:36:23] [PASSED] gt_was/14026144927, 16029437861, 14026127056
[17:36:23] [PASSED] gt_was/14025635424
[17:36:23] [PASSED] gt_was/16028005424
[17:36:23] [PASSED] gt_was/15019958655
[17:36:23] ============== [PASSED] xe_rtp_table_gt_test ===============
[17:36:23] ================== xe_rtp_table_gt_test  ===================
[17:36:23] [PASSED] gt_tunings/Tuning: Blend Fill Caching Optimization Disable
[17:36:23] [PASSED] gt_tunings/Tuning: 32B Access Enable
[17:36:23] [PASSED] gt_tunings/Tuning: L3 cache
[17:36:23] [PASSED] gt_tunings/Tuning: L3 cache - media
[17:36:23] [PASSED] gt_tunings/Tuning: Compression Overfetch
[17:36:23] [PASSED] gt_tunings/Tuning: Compression Overfetch - media
[17:36:23] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3
[17:36:23] [PASSED] gt_tunings/Tuning: Enable compressible partial write overfetch in L3 - media
[17:36:23] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only
[17:36:23] [PASSED] gt_tunings/Tuning: L2 Overfetch Compressible Only - media
[17:36:23] [PASSED] gt_tunings/Tuning: Stateless compression control
[17:36:23] [PASSED] gt_tunings/Tuning: Stateless compression control - media
[17:36:23] [PASSED] gt_tunings/Tuning: L3 RW flush all Cache
[17:36:23] [PASSED] gt_tunings/Tuning: L3 RW flush all cache - media
[17:36:23] [PASSED] gt_tunings/Tuning: Set STLB Bank Hash Mode to 4KB
[17:36:23] [PASSED] gt_tunings/Tuning: Force All Non-Compressible Memory Reads to be 256B Overfetches
[17:36:23] ============== [PASSED] xe_rtp_table_gt_test ===============
[17:36:23] ================== xe_rtp_table_oob_test  ==================
[17:36:23] [PASSED] oob_was/1607983814
[17:36:23] [PASSED] oob_was/16010904313
[17:36:23] [PASSED] oob_was/18022495364
[17:36:23] [PASSED] oob_was/22012773006
[17:36:23] [PASSED] oob_was/14014475959
[17:36:23] [PASSED] oob_was/22011391025
[17:36:23] [PASSED] oob_was/22012727170
[17:36:23] [PASSED] oob_was/22012727685
[17:36:23] [PASSED] oob_was/22016596838
[17:36:23] [PASSED] oob_was/18020744125
[17:36:23] [PASSED] oob_was/1409600907
[17:36:23] [PASSED] oob_was/22014953428
[17:36:23] [PASSED] oob_was/16017236439
[17:36:23] [PASSED] oob_was/14019821291
[17:36:23] [PASSED] oob_was/14015076503
[17:36:23] [PASSED] oob_was/22016122933
[17:36:23] [PASSED] oob_was/14018913170
[17:36:23] [PASSED] oob_was/14018094691
[17:36:23] [PASSED] oob_was/18024947630
[17:36:23] [PASSED] oob_was/16022287689
[17:36:23] [PASSED] oob_was/13011645652
[17:36:23] [PASSED] oob_was/14022293748
[17:36:23] [PASSED] oob_was/22019794406
[17:36:23] [PASSED] oob_was/22019338487
[17:36:23] [PASSED] oob_was/16023588340
[17:36:23] [PASSED] oob_was/14019789679
[17:36:23] [PASSED] oob_was/14022866841
[17:36:23] [PASSED] oob_was/16021333562
[17:36:23] [PASSED] oob_was/14016712196
[17:36:23] [PASSED] oob_was/14015568240
[17:36:23] [PASSED] oob_was/18013179988
[17:36:23] [PASSED] oob_was/1508761755
[17:36:23] [PASSED] oob_was/16023105232
[17:36:23] [PASSED] oob_was/16026508708
[17:36:23] [PASSED] oob_was/14020001231
[17:36:23] [PASSED] oob_was/16023683509
[17:36:23] [PASSED] oob_was/14025515070
[17:36:23] [PASSED] oob_was/15015404425_disable
[17:36:23] [PASSED] oob_was/16026007364
[17:36:23] [PASSED] oob_was/14020316580
[17:36:23] [PASSED] oob_was/14025883347
[17:36:23] [PASSED] oob_was/16029380221
[17:36:23] [PASSED] oob_was/22022079272
[17:36:23] [PASSED] oob_was/16029897822
[17:36:23] [PASSED] oob_was/14026539277
[17:36:23] [PASSED] oob_was/14028564128
[17:36:23] [PASSED] oob_was/14027054324
[17:36:23] [PASSED] oob_was/14025941587
[17:36:23] [PASSED] oob_was/16030224309
[17:36:23] [PASSED] oob_was/14028709524
[17:36:23] [PASSED] oob_was/14028250015
[17:36:23] [PASSED] oob_was/16031259911
[17:36:23] [PASSED] oob_was/14028597154
[17:36:23] ============== [PASSED] xe_rtp_table_oob_test ==============
[17:36:23] ================ xe_rtp_table_dev_oob_test  ================
[17:36:23] [PASSED] device_oob_was/22010954014
[17:36:23] [PASSED] device_oob_was/15015404425
[17:36:23] [PASSED] device_oob_was/22019338487_display
[17:36:23] [PASSED] device_oob_was/14022085890
[17:36:23] [PASSED] device_oob_was/14026633728
[17:36:23] [PASSED] device_oob_was/14026746987
[17:36:23] [PASSED] device_oob_was/14026779378
[17:36:23] [PASSED] device_oob_was/14028586678
[17:36:23] [PASSED] device_oob_was/14028434957
[17:36:23] ============ [PASSED] xe_rtp_table_dev_oob_test ============
[17:36:23] ========== xe_rtp_table_missing_upper_bound_test  ==========
[17:36:23] [PASSED] register_whitelist/WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865
[17:36:23] [PASSED] register_whitelist/1508744258, 14012131227, 1808121037
[17:36:23] [PASSED] register_whitelist/1806527549
[17:36:23] [PASSED] register_whitelist/allow_read_ctx_timestamp
[17:36:23] [PASSED] register_whitelist/allow_read_queue_timestamp
[17:36:23] [PASSED] register_whitelist/16014440446
[17:36:23] [PASSED] register_whitelist/16017236439
[17:36:23] [PASSED] register_whitelist/16020183090
[17:36:23] [PASSED] register_whitelist/14024997852
[17:36:23] [PASSED] register_whitelist/14024997852
[17:36:23] [PASSED] register_whitelist/16032579288
[17:36:23] ====== [PASSED] xe_rtp_table_missing_upper_bound_test ======
[17:36:23] =============== [PASSED] xe_rtp_tables_test ================
[17:36:23] =================== xe_rtp (3 subtests) ====================
[17:36:23] =================== xe_rtp_rules_tests  ====================
[17:36:23] [PASSED] no
[17:36:23] [PASSED] yes
[17:36:23] [PASSED] no-and-no
[17:36:23] [PASSED] no-and-yes
[17:36:23] [PASSED] yes-and-no
[17:36:23] [PASSED] yes-and-yes
[17:36:23] [PASSED] no-or-no
[17:36:23] [PASSED] no-or-yes
[17:36:23] [PASSED] yes-or-no
[17:36:23] [PASSED] yes-or-yes
[17:36:23] [PASSED] no-yes-or-yes-no
[17:36:23] [PASSED] no-yes-or-yes-yes
[17:36:23] [PASSED] yes-yes-or-no-yes
[17:36:23] [PASSED] yes-yes-or-yes-yes
[17:36:23] [PASSED] no-no-or-yes-or-no
[17:36:23] [PASSED] or
[17:36:23] [PASSED] or-yes
[17:36:23] [PASSED] or-no
[17:36:23] [PASSED] yes-or
[17:36:23] [PASSED] no-or
[17:36:23] [PASSED] no-or-or-yes
[17:36:23] [PASSED] yes-or-or-no
[17:36:23] [PASSED] no-or-or-no
[17:36:23] [PASSED] missing-context-engine-class
[17:36:23] [PASSED] missing-context-engine-class-or-yes
[17:36:23] [PASSED] missing-context-engine-class-or-or-yes
[17:36:23] =============== [PASSED] xe_rtp_rules_tests ================
[17:36:23] =============== xe_rtp_process_to_sr_tests  ================
[17:36:23] [PASSED] coalesce-same-reg
[17:36:23] [PASSED] coalesce-same-reg-literal-and-func
[17:36:23] [PASSED] no-match-no-add
[17:36:23] [PASSED] two-regs-two-entries
[17:36:23] [PASSED] clr-one-set-other
[17:36:23] [PASSED] set-field
[17:36:23] [PASSED] conflict-duplicate
[17:36:23] [PASSED] conflict-not-disjoint
[17:36:23] [PASSED] conflict-not-disjoint-literal-and-func
[17:36:23] [PASSED] conflict-reg-type
[17:36:23] [PASSED] bad-mcr-reg-forced-to-regular
[17:36:23] [PASSED] bad-regular-reg-forced-to-mcr
[17:36:23] =========== [PASSED] xe_rtp_process_to_sr_tests ============
[17:36:23] ================== xe_rtp_process_tests  ===================
[17:36:23] [PASSED] active1
[17:36:23] [PASSED] active2
[17:36:23] [PASSED] active-inactive
[17:36:23] [PASSED] inactive-active
[17:36:23] [PASSED] inactive-active-inactive
[17:36:23] [PASSED] inactive-inactive-inactive
[17:36:23] ============== [PASSED] xe_rtp_process_tests ===============
[17:36:23] ===================== [PASSED] xe_rtp ======================
[17:36:23] ==================== xe_wa (1 subtest) =====================
[17:36:23] ======================== xe_wa_gt  =========================
[17:36:23] [PASSED] TIGERLAKE B0
[17:36:23] [PASSED] DG1 A0
[17:36:23] [PASSED] DG1 B0
[17:36:23] [PASSED] ALDERLAKE_S A0
[17:36:23] [PASSED] ALDERLAKE_S B0
[17:36:23] [PASSED] ALDERLAKE_S C0
[17:36:23] [PASSED] ALDERLAKE_S D0
[17:36:23] [PASSED] ALDERLAKE_P A0
[17:36:23] [PASSED] ALDERLAKE_P B0
[17:36:23] [PASSED] ALDERLAKE_P C0
[17:36:23] [PASSED] ALDERLAKE_S RPLS D0
[17:36:23] [PASSED] ALDERLAKE_P RPLU E0
[17:36:23] [PASSED] DG2 G10 C0
[17:36:23] [PASSED] DG2 G11 B1
[17:36:23] [PASSED] DG2 G12 A1
[17:36:23] [PASSED] METEORLAKE 12.70(Xe_LPG) A0 13.00(Xe_LPM+) A0
[17:36:23] [PASSED] METEORLAKE 12.71(Xe_LPG) A0 13.00(Xe_LPM+) A0
[17:36:23] [PASSED] METEORLAKE 12.74(Xe_LPG+) A0 13.00(Xe_LPM+) A0
[17:36:23] [PASSED] LUNARLAKE 20.04(Xe2_LPG) A0 20.00(Xe2_LPM) A0
[17:36:23] [PASSED] LUNARLAKE 20.04(Xe2_LPG) B0 20.00(Xe2_LPM) A0
[17:36:23] [PASSED] BATTLEMAGE 20.01(Xe2_HPG) A0 13.01(Xe2_HPM) A1
[17:36:23] [PASSED] PANTHERLAKE 30.00(Xe3_LPG) A0 30.00(Xe3_LPM) A0
[17:36:23] ==================== [PASSED] xe_wa_gt =====================
[17:36:23] ====================== [PASSED] xe_wa ======================
[17:36:23] ============================================================
[17:36:23] Testing complete. Ran 929 tests: passed: 900, skipped: 29
[17:36:23] Elapsed time: 41.365s total, 2.615s configuring, 37.984s building, 0.757s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/tests/.kunitconfig
[17:36:23] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[17:36:26] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[17:36:52] Starting KUnit Kernel (1/1)...
[17:36:52] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[17:36:52] ============ drm_test_pick_cmdline (2 subtests) ============
[17:36:52] [PASSED] drm_test_pick_cmdline_res_1920_1080_60
[17:36:52] =============== drm_test_pick_cmdline_named  ===============
[17:36:52] [PASSED] NTSC
[17:36:52] [PASSED] NTSC-J
[17:36:52] [PASSED] PAL
[17:36:52] [PASSED] PAL-M
[17:36:52] =========== [PASSED] drm_test_pick_cmdline_named ===========
[17:36:52] ============== [PASSED] drm_test_pick_cmdline ==============
[17:36:52] == drm_test_atomic_get_connector_for_encoder (1 subtest) ===
[17:36:52] [PASSED] drm_test_drm_atomic_get_connector_for_encoder
[17:36:52] ==== [PASSED] drm_test_atomic_get_connector_for_encoder ====
[17:36:52] =========== drm_validate_clone_mode (2 subtests) ===========
[17:36:52] ============== drm_test_check_in_clone_mode  ===============
[17:36:52] [PASSED] in_clone_mode
[17:36:52] [PASSED] not_in_clone_mode
[17:36:52] ========== [PASSED] drm_test_check_in_clone_mode ===========
[17:36:52] =============== drm_test_check_valid_clones  ===============
[17:36:52] [PASSED] not_in_clone_mode
[17:36:52] [PASSED] valid_clone
[17:36:52] [PASSED] invalid_clone
[17:36:52] =========== [PASSED] drm_test_check_valid_clones ===========
[17:36:52] ============= [PASSED] drm_validate_clone_mode =============
[17:36:52] ============= drm_validate_modeset (1 subtest) =============
[17:36:52] [PASSED] drm_test_check_connector_changed_modeset
[17:36:52] ============== [PASSED] drm_validate_modeset ===============
[17:36:52] ====== drm_test_bridge_get_current_state (1 subtest) =======
[17:36:52] [PASSED] drm_test_drm_bridge_get_current_state_atomic
[17:36:52] ======== [PASSED] drm_test_bridge_get_current_state ========
[17:36:52] ====== drm_test_bridge_helper_reset_crtc (3 subtests) ======
[17:36:52] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic
[17:36:52] [PASSED] drm_test_drm_bridge_helper_reset_crtc_atomic_disabled
[17:36:52] [PASSED] drm_test_drm_bridge_helper_hdmi_output_bus_fmts
[17:36:52] ======== [PASSED] drm_test_bridge_helper_reset_crtc ========
[17:36:52] ============== drm_bridge_alloc (2 subtests) ===============
[17:36:52] [PASSED] drm_test_drm_bridge_alloc_basic
[17:36:52] [PASSED] drm_test_drm_bridge_alloc_get_put
[17:36:52] ================ [PASSED] drm_bridge_alloc =================
[17:36:52] ============= drm_bridge_bus_fmt (5 subtests) ==============
[17:36:52] [PASSED] drm_test_bridge_rgb_yuv_rgb
[17:36:52] [PASSED] drm_test_bridge_must_convert_to_yuv444
[17:36:52] [PASSED] drm_test_bridge_hdmi_auto_rgb
[17:36:52] [PASSED] drm_test_bridge_auto_first
[17:36:52] [PASSED] drm_test_bridge_rgb_yuv_no_path
[17:36:52] =============== [PASSED] drm_bridge_bus_fmt ================
[17:36:52] ============== drm_bridge_chain (2 subtests) ===============
[17:36:52] [PASSED] drm_test_bridge_chain_callback_order
[17:36:52] [PASSED] drm_test_bridge_chain_callback_order_no_flags
[17:36:52] ================ [PASSED] drm_bridge_chain =================
[17:36:52] ============= drm_cmdline_parser (40 subtests) =============
[17:36:52] [PASSED] drm_test_cmdline_force_d_only
[17:36:52] [PASSED] drm_test_cmdline_force_D_only_dvi
[17:36:52] [PASSED] drm_test_cmdline_force_D_only_hdmi
[17:36:52] [PASSED] drm_test_cmdline_force_D_only_not_digital
[17:36:52] [PASSED] drm_test_cmdline_force_e_only
[17:36:52] [PASSED] drm_test_cmdline_res
[17:36:52] [PASSED] drm_test_cmdline_res_vesa
[17:36:52] [PASSED] drm_test_cmdline_res_vesa_rblank
[17:36:52] [PASSED] drm_test_cmdline_res_rblank
[17:36:52] [PASSED] drm_test_cmdline_res_bpp
[17:36:52] [PASSED] drm_test_cmdline_res_refresh
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh_margins
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh_force_off
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_analog
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh_force_on_digital
[17:36:52] [PASSED] drm_test_cmdline_res_bpp_refresh_interlaced_margins_force_on
[17:36:52] [PASSED] drm_test_cmdline_res_margins_force_on
[17:36:52] [PASSED] drm_test_cmdline_res_vesa_margins
[17:36:52] [PASSED] drm_test_cmdline_name
[17:36:52] [PASSED] drm_test_cmdline_name_bpp
[17:36:52] [PASSED] drm_test_cmdline_name_option
[17:36:52] [PASSED] drm_test_cmdline_name_bpp_option
[17:36:52] [PASSED] drm_test_cmdline_rotate_0
[17:36:52] [PASSED] drm_test_cmdline_rotate_90
[17:36:52] [PASSED] drm_test_cmdline_rotate_180
[17:36:52] [PASSED] drm_test_cmdline_rotate_270
[17:36:52] [PASSED] drm_test_cmdline_hmirror
[17:36:52] [PASSED] drm_test_cmdline_vmirror
[17:36:52] [PASSED] drm_test_cmdline_margin_options
[17:36:52] [PASSED] drm_test_cmdline_multiple_options
[17:36:52] [PASSED] drm_test_cmdline_bpp_extra_and_option
[17:36:52] [PASSED] drm_test_cmdline_extra_and_option
[17:36:52] [PASSED] drm_test_cmdline_freestanding_options
[17:36:52] [PASSED] drm_test_cmdline_freestanding_force_e_and_options
[17:36:52] [PASSED] drm_test_cmdline_panel_orientation
[17:36:52] ================ drm_test_cmdline_invalid  =================
[17:36:52] [PASSED] margin_only
[17:36:52] [PASSED] interlace_only
[17:36:52] [PASSED] res_missing_x
[17:36:52] [PASSED] res_missing_y
[17:36:52] [PASSED] res_bad_y
[17:36:52] [PASSED] res_missing_y_bpp
[17:36:52] [PASSED] res_bad_bpp
[17:36:52] [PASSED] res_bad_refresh
[17:36:52] [PASSED] res_bpp_refresh_force_on_off
[17:36:52] [PASSED] res_invalid_mode
[17:36:52] [PASSED] res_bpp_wrong_place_mode
[17:36:52] [PASSED] name_bpp_refresh
[17:36:52] [PASSED] name_refresh
[17:36:52] [PASSED] name_refresh_wrong_mode
[17:36:52] [PASSED] name_refresh_invalid_mode
[17:36:52] [PASSED] rotate_multiple
[17:36:52] [PASSED] rotate_invalid_val
[17:36:52] [PASSED] rotate_truncated
[17:36:52] [PASSED] invalid_option
[17:36:52] [PASSED] invalid_tv_option
[17:36:52] [PASSED] truncated_tv_option
[17:36:52] ============ [PASSED] drm_test_cmdline_invalid =============
[17:36:52] =============== drm_test_cmdline_tv_options  ===============
[17:36:52] [PASSED] NTSC
[17:36:52] [PASSED] NTSC_443
[17:36:52] [PASSED] NTSC_J
[17:36:52] [PASSED] PAL
[17:36:52] [PASSED] PAL_M
[17:36:52] [PASSED] PAL_N
[17:36:52] [PASSED] SECAM
[17:36:52] [PASSED] MONO_525
[17:36:52] [PASSED] MONO_625
[17:36:52] =========== [PASSED] drm_test_cmdline_tv_options ===========
[17:36:52] =============== [PASSED] drm_cmdline_parser ================
[17:36:52] ========== drmm_connector_hdmi_init (20 subtests) ==========
[17:36:52] [PASSED] drm_test_connector_hdmi_init_valid
[17:36:52] [PASSED] drm_test_connector_hdmi_init_bpc_8
[17:36:52] [PASSED] drm_test_connector_hdmi_init_bpc_10
[17:36:52] [PASSED] drm_test_connector_hdmi_init_bpc_12
[17:36:52] [PASSED] drm_test_connector_hdmi_init_bpc_invalid
[17:36:52] [PASSED] drm_test_connector_hdmi_init_bpc_null
[17:36:52] [PASSED] drm_test_connector_hdmi_init_formats_empty
[17:36:52] [PASSED] drm_test_connector_hdmi_init_formats_no_rgb
[17:36:52] === drm_test_connector_hdmi_init_formats_yuv420_allowed  ===
[17:36:52] [PASSED] supported_formats=0x9 yuv420_allowed=1
[17:36:52] [PASSED] supported_formats=0x9 yuv420_allowed=0
[17:36:52] [PASSED] supported_formats=0x5 yuv420_allowed=1
[17:36:52] [PASSED] supported_formats=0x5 yuv420_allowed=0
[17:36:52] === [PASSED] drm_test_connector_hdmi_init_formats_yuv420_allowed ===
[17:36:52] [PASSED] drm_test_connector_hdmi_init_null_ddc
[17:36:52] [PASSED] drm_test_connector_hdmi_init_null_product
[17:36:52] [PASSED] drm_test_connector_hdmi_init_null_vendor
[17:36:52] [PASSED] drm_test_connector_hdmi_init_product_length_exact
[17:36:52] [PASSED] drm_test_connector_hdmi_init_product_length_too_long
[17:36:52] [PASSED] drm_test_connector_hdmi_init_product_valid
[17:36:52] [PASSED] drm_test_connector_hdmi_init_vendor_length_exact
[17:36:52] [PASSED] drm_test_connector_hdmi_init_vendor_length_too_long
[17:36:52] [PASSED] drm_test_connector_hdmi_init_vendor_valid
[17:36:52] ========= drm_test_connector_hdmi_init_type_valid  =========
[17:36:52] [PASSED] HDMI-A
[17:36:52] [PASSED] HDMI-B
[17:36:52] ===== [PASSED] drm_test_connector_hdmi_init_type_valid =====
[17:36:52] ======== drm_test_connector_hdmi_init_type_invalid  ========
[17:36:52] [PASSED] Unknown
[17:36:52] [PASSED] VGA
[17:36:52] [PASSED] DVI-I
[17:36:52] [PASSED] DVI-D
[17:36:52] [PASSED] DVI-A
[17:36:52] [PASSED] Composite
[17:36:52] [PASSED] SVIDEO
[17:36:52] [PASSED] LVDS
[17:36:52] [PASSED] Component
[17:36:52] [PASSED] DIN
[17:36:52] [PASSED] DP
[17:36:52] [PASSED] TV
[17:36:52] [PASSED] eDP
[17:36:52] [PASSED] Virtual
[17:36:52] [PASSED] DSI
[17:36:52] [PASSED] DPI
[17:36:52] [PASSED] Writeback
[17:36:52] [PASSED] SPI
[17:36:52] [PASSED] USB
[17:36:52] ==== [PASSED] drm_test_connector_hdmi_init_type_invalid ====
[17:36:52] ============ [PASSED] drmm_connector_hdmi_init =============
[17:36:52] ============= drmm_connector_init (3 subtests) =============
[17:36:52] [PASSED] drm_test_drmm_connector_init
[17:36:52] [PASSED] drm_test_drmm_connector_init_null_ddc
[17:36:52] ========= drm_test_drmm_connector_init_type_valid  =========
[17:36:52] [PASSED] Unknown
[17:36:52] [PASSED] VGA
[17:36:52] [PASSED] DVI-I
[17:36:52] [PASSED] DVI-D
[17:36:52] [PASSED] DVI-A
[17:36:52] [PASSED] Composite
[17:36:52] [PASSED] SVIDEO
[17:36:52] [PASSED] LVDS
[17:36:52] [PASSED] Component
[17:36:52] [PASSED] DIN
[17:36:52] [PASSED] DP
[17:36:52] [PASSED] HDMI-A
[17:36:52] [PASSED] HDMI-B
[17:36:52] [PASSED] TV
[17:36:52] [PASSED] eDP
[17:36:52] [PASSED] Virtual
[17:36:52] [PASSED] DSI
[17:36:52] [PASSED] DPI
[17:36:52] [PASSED] Writeback
[17:36:52] [PASSED] SPI
[17:36:52] [PASSED] USB
[17:36:52] ===== [PASSED] drm_test_drmm_connector_init_type_valid =====
[17:36:52] =============== [PASSED] drmm_connector_init ===============
[17:36:52] ========= drm_connector_dynamic_init (6 subtests) ==========
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_init
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_init_null_ddc
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_init_not_added
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_init_properties
[17:36:52] ===== drm_test_drm_connector_dynamic_init_type_valid  ======
[17:36:52] [PASSED] Unknown
[17:36:52] [PASSED] VGA
[17:36:52] [PASSED] DVI-I
[17:36:52] [PASSED] DVI-D
[17:36:52] [PASSED] DVI-A
[17:36:52] [PASSED] Composite
[17:36:52] [PASSED] SVIDEO
[17:36:52] [PASSED] LVDS
[17:36:52] [PASSED] Component
[17:36:52] [PASSED] DIN
[17:36:52] [PASSED] DP
[17:36:52] [PASSED] HDMI-A
[17:36:52] [PASSED] HDMI-B
[17:36:52] [PASSED] TV
[17:36:52] [PASSED] eDP
[17:36:52] [PASSED] Virtual
[17:36:52] [PASSED] DSI
[17:36:52] [PASSED] DPI
[17:36:52] [PASSED] Writeback
[17:36:52] [PASSED] SPI
[17:36:52] [PASSED] USB
[17:36:52] = [PASSED] drm_test_drm_connector_dynamic_init_type_valid ==
[17:36:52] ======== drm_test_drm_connector_dynamic_init_name  =========
[17:36:52] [PASSED] Unknown
[17:36:52] [PASSED] VGA
[17:36:52] [PASSED] DVI-I
[17:36:52] [PASSED] DVI-D
[17:36:52] [PASSED] DVI-A
[17:36:52] [PASSED] Composite
[17:36:52] [PASSED] SVIDEO
[17:36:52] [PASSED] LVDS
[17:36:52] [PASSED] Component
[17:36:52] [PASSED] DIN
[17:36:52] [PASSED] DP
[17:36:52] [PASSED] HDMI-A
[17:36:52] [PASSED] HDMI-B
[17:36:52] [PASSED] TV
[17:36:52] [PASSED] eDP
[17:36:52] [PASSED] Virtual
[17:36:52] [PASSED] DSI
[17:36:52] [PASSED] DPI
[17:36:52] [PASSED] Writeback
[17:36:52] [PASSED] SPI
[17:36:52] [PASSED] USB
[17:36:52] ==== [PASSED] drm_test_drm_connector_dynamic_init_name =====
[17:36:52] =========== [PASSED] drm_connector_dynamic_init ============
[17:36:52] ==== drm_connector_dynamic_register_early (4 subtests) =====
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_early_on_list
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_early_defer
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_early_no_init
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_early_no_mode_object
[17:36:52] ====== [PASSED] drm_connector_dynamic_register_early =======
[17:36:52] ======= drm_connector_dynamic_register (7 subtests) ========
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_on_list
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_no_defer
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_no_init
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_mode_object
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_sysfs
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_sysfs_name
[17:36:52] [PASSED] drm_test_drm_connector_dynamic_register_debugfs
[17:36:52] ========= [PASSED] drm_connector_dynamic_register ==========
[17:36:52] = drm_connector_attach_broadcast_rgb_property (2 subtests) =
[17:36:52] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property
[17:36:52] [PASSED] drm_test_drm_connector_attach_broadcast_rgb_property_hdmi_connector
[17:36:52] === [PASSED] drm_connector_attach_broadcast_rgb_property ===
[17:36:52] ========== drm_get_tv_mode_from_name (2 subtests) ==========
[17:36:52] ========== drm_test_get_tv_mode_from_name_valid  ===========
[17:36:52] [PASSED] NTSC
[17:36:52] [PASSED] NTSC-443
[17:36:52] [PASSED] NTSC-J
[17:36:52] [PASSED] PAL
[17:36:52] [PASSED] PAL-M
[17:36:52] [PASSED] PAL-N
[17:36:52] [PASSED] SECAM
[17:36:52] [PASSED] Mono
[17:36:52] ====== [PASSED] drm_test_get_tv_mode_from_name_valid =======
[17:36:52] [PASSED] drm_test_get_tv_mode_from_name_truncated
[17:36:52] ============ [PASSED] drm_get_tv_mode_from_name ============
[17:36:52] = drm_test_connector_hdmi_compute_mode_clock (12 subtests) =
[17:36:52] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb
[17:36:52] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc
[17:36:52] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_10bpc_vic_1
[17:36:52] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc
[17:36:52] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_12bpc_vic_1
[17:36:52] [PASSED] drm_test_drm_hdmi_compute_mode_clock_rgb_double
[17:36:52] = drm_test_connector_hdmi_compute_mode_clock_yuv420_valid  =
[17:36:52] [PASSED] VIC 96
[17:36:52] [PASSED] VIC 97
[17:36:52] [PASSED] VIC 101
[17:36:52] [PASSED] VIC 102
[17:36:52] [PASSED] VIC 106
[17:36:52] [PASSED] VIC 107
[17:36:52] === [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_valid ===
[17:36:52] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_10_bpc
[17:36:52] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv420_12_bpc
[17:36:52] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_8_bpc
[17:36:52] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_10_bpc
[17:36:52] [PASSED] drm_test_connector_hdmi_compute_mode_clock_yuv422_12_bpc
[17:36:52] === [PASSED] drm_test_connector_hdmi_compute_mode_clock ====
[17:36:52] == drm_hdmi_connector_get_broadcast_rgb_name (2 subtests) ==
[17:36:52] === drm_test_drm_hdmi_connector_get_broadcast_rgb_name  ====
[17:36:52] [PASSED] Automatic
[17:36:52] [PASSED] Full
[17:36:52] [PASSED] Limited 16:235
[17:36:52] === [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name ===
[17:36:52] [PASSED] drm_test_drm_hdmi_connector_get_broadcast_rgb_name_invalid
[17:36:52] ==== [PASSED] drm_hdmi_connector_get_broadcast_rgb_name ====
[17:36:52] == drm_hdmi_connector_get_output_format_name (2 subtests) ==
[17:36:52] === drm_test_drm_hdmi_connector_get_output_format_name  ====
[17:36:52] [PASSED] RGB
[17:36:52] [PASSED] YUV 4:2:0
[17:36:52] [PASSED] YUV 4:2:2
[17:36:52] [PASSED] YUV 4:4:4
[17:36:52] === [PASSED] drm_test_drm_hdmi_connector_get_output_format_name ===
[17:36:52] [PASSED] drm_test_drm_hdmi_connector_get_output_format_name_invalid
[17:36:52] ==== [PASSED] drm_hdmi_connector_get_output_format_name ====
[17:36:52] ============= drm_damage_helper (21 subtests) ==============
[17:36:52] [PASSED] drm_test_damage_iter_no_damage
[17:36:52] [PASSED] drm_test_damage_iter_no_damage_fractional_src
[17:36:52] [PASSED] drm_test_damage_iter_no_damage_src_moved
[17:36:52] [PASSED] drm_test_damage_iter_no_damage_fractional_src_moved
[17:36:52] [PASSED] drm_test_damage_iter_no_damage_not_visible
[17:36:52] [PASSED] drm_test_damage_iter_no_damage_no_crtc
[17:36:52] [PASSED] drm_test_damage_iter_no_damage_no_fb
[17:36:52] [PASSED] drm_test_damage_iter_simple_damage
[17:36:52] [PASSED] drm_test_damage_iter_single_damage
[17:36:52] [PASSED] drm_test_damage_iter_single_damage_intersect_src
[17:36:52] [PASSED] drm_test_damage_iter_single_damage_outside_src
[17:36:52] [PASSED] drm_test_damage_iter_single_damage_fractional_src
[17:36:52] [PASSED] drm_test_damage_iter_single_damage_intersect_fractional_src
[17:36:52] [PASSED] drm_test_damage_iter_single_damage_outside_fractional_src
[17:36:52] [PASSED] drm_test_damage_iter_single_damage_src_moved
[17:36:52] [PASSED] drm_test_damage_iter_single_damage_fractional_src_moved
[17:36:52] [PASSED] drm_test_damage_iter_damage
[17:36:52] [PASSED] drm_test_damage_iter_damage_one_intersect
[17:36:52] [PASSED] drm_test_damage_iter_damage_one_outside
[17:36:52] [PASSED] drm_test_damage_iter_damage_src_moved
[17:36:52] [PASSED] drm_test_damage_iter_damage_not_visible
[17:36:52] ================ [PASSED] drm_damage_helper ================
[17:36:52] ============== drm_dp_mst_helper (3 subtests) ==============
[17:36:52] ============== drm_test_dp_mst_calc_pbn_mode  ==============
[17:36:52] [PASSED] Clock 154000 BPP 30 DSC disabled
[17:36:52] [PASSED] Clock 234000 BPP 30 DSC disabled
[17:36:52] [PASSED] Clock 297000 BPP 24 DSC disabled
[17:36:52] [PASSED] Clock 332880 BPP 24 DSC enabled
[17:36:52] [PASSED] Clock 324540 BPP 24 DSC enabled
[17:36:52] ========== [PASSED] drm_test_dp_mst_calc_pbn_mode ==========
[17:36:52] ============== drm_test_dp_mst_calc_pbn_div  ===============
[17:36:52] [PASSED] Link rate 2000000 lane count 4
[17:36:52] [PASSED] Link rate 2000000 lane count 2
[17:36:52] [PASSED] Link rate 2000000 lane count 1
[17:36:52] [PASSED] Link rate 1350000 lane count 4
[17:36:52] [PASSED] Link rate 1350000 lane count 2
[17:36:52] [PASSED] Link rate 1350000 lane count 1
[17:36:52] [PASSED] Link rate 1000000 lane count 4
[17:36:52] [PASSED] Link rate 1000000 lane count 2
[17:36:52] [PASSED] Link rate 1000000 lane count 1
[17:36:52] [PASSED] Link rate 810000 lane count 4
[17:36:52] [PASSED] Link rate 810000 lane count 2
[17:36:52] [PASSED] Link rate 810000 lane count 1
[17:36:52] [PASSED] Link rate 540000 lane count 4
[17:36:52] [PASSED] Link rate 540000 lane count 2
[17:36:52] [PASSED] Link rate 540000 lane count 1
[17:36:52] [PASSED] Link rate 270000 lane count 4
[17:36:52] [PASSED] Link rate 270000 lane count 2
[17:36:52] [PASSED] Link rate 270000 lane count 1
[17:36:52] [PASSED] Link rate 162000 lane count 4
[17:36:52] [PASSED] Link rate 162000 lane count 2
[17:36:52] [PASSED] Link rate 162000 lane count 1
[17:36:52] ========== [PASSED] drm_test_dp_mst_calc_pbn_div ===========
[17:36:52] ========= drm_test_dp_mst_sideband_msg_req_decode  =========
[17:36:52] [PASSED] DP_ENUM_PATH_RESOURCES with port number
[17:36:52] [PASSED] DP_POWER_UP_PHY with port number
[17:36:52] [PASSED] DP_POWER_DOWN_PHY with port number
[17:36:52] [PASSED] DP_ALLOCATE_PAYLOAD with SDP stream sinks
[17:36:52] [PASSED] DP_ALLOCATE_PAYLOAD with port number
[17:36:52] [PASSED] DP_ALLOCATE_PAYLOAD with VCPI
[17:36:52] [PASSED] DP_ALLOCATE_PAYLOAD with PBN
[17:36:52] [PASSED] DP_QUERY_PAYLOAD with port number
[17:36:52] [PASSED] DP_QUERY_PAYLOAD with VCPI
[17:36:52] [PASSED] DP_REMOTE_DPCD_READ with port number
[17:36:52] [PASSED] DP_REMOTE_DPCD_READ with DPCD address
[17:36:52] [PASSED] DP_REMOTE_DPCD_READ with max number of bytes
[17:36:52] [PASSED] DP_REMOTE_DPCD_WRITE with port number
[17:36:52] [PASSED] DP_REMOTE_DPCD_WRITE with DPCD address
[17:36:52] [PASSED] DP_REMOTE_DPCD_WRITE with data array
[17:36:52] [PASSED] DP_REMOTE_I2C_READ with port number
[17:36:52] [PASSED] DP_REMOTE_I2C_READ with I2C device ID
[17:36:52] [PASSED] DP_REMOTE_I2C_READ with transactions array
[17:36:52] [PASSED] DP_REMOTE_I2C_WRITE with port number
[17:36:52] [PASSED] DP_REMOTE_I2C_WRITE with I2C device ID
[17:36:52] [PASSED] DP_REMOTE_I2C_WRITE with data array
[17:36:52] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream ID
[17:36:52] [PASSED] DP_QUERY_STREAM_ENC_STATUS with client ID
[17:36:52] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream event
[17:36:52] [PASSED] DP_QUERY_STREAM_ENC_STATUS with valid stream event
[17:36:52] [PASSED] DP_QUERY_STREAM_ENC_STATUS with stream behavior
[17:36:52] [PASSED] DP_QUERY_STREAM_ENC_STATUS with a valid stream behavior
[17:36:52] ===== [PASSED] drm_test_dp_mst_sideband_msg_req_decode =====
[17:36:52] ================ [PASSED] drm_dp_mst_helper ================
[17:36:52] ================== drm_exec (7 subtests) ===================
[17:36:52] [PASSED] sanitycheck
[17:36:52] [PASSED] test_lock
[17:36:52] [PASSED] test_lock_unlock
[17:36:52] [PASSED] test_duplicates
[17:36:52] [PASSED] test_prepare
[17:36:52] [PASSED] test_prepare_array
[17:36:52] [PASSED] test_multiple_loops
[17:36:52] ==================== [PASSED] drm_exec =====================
[17:36:52] =========== drm_format_helper_test (17 subtests) ===========
[17:36:52] ============== drm_test_fb_xrgb8888_to_gray8  ==============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ========== [PASSED] drm_test_fb_xrgb8888_to_gray8 ==========
[17:36:52] ============= drm_test_fb_xrgb8888_to_rgb332  ==============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb332 ==========
[17:36:52] ============= drm_test_fb_xrgb8888_to_rgb565  ==============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb565 ==========
[17:36:52] ============ drm_test_fb_xrgb8888_to_xrgb1555  =============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======== [PASSED] drm_test_fb_xrgb8888_to_xrgb1555 =========
[17:36:52] ============ drm_test_fb_xrgb8888_to_argb1555  =============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======== [PASSED] drm_test_fb_xrgb8888_to_argb1555 =========
[17:36:52] ============ drm_test_fb_xrgb8888_to_rgba5551  =============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======== [PASSED] drm_test_fb_xrgb8888_to_rgba5551 =========
[17:36:52] ============= drm_test_fb_xrgb8888_to_rgb888  ==============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ========= [PASSED] drm_test_fb_xrgb8888_to_rgb888 ==========
[17:36:52] ============= drm_test_fb_xrgb8888_to_bgr888  ==============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ========= [PASSED] drm_test_fb_xrgb8888_to_bgr888 ==========
[17:36:52] ============ drm_test_fb_xrgb8888_to_argb8888  =============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======== [PASSED] drm_test_fb_xrgb8888_to_argb8888 =========
[17:36:52] =========== drm_test_fb_xrgb8888_to_xrgb2101010  ===========
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======= [PASSED] drm_test_fb_xrgb8888_to_xrgb2101010 =======
[17:36:52] =========== drm_test_fb_xrgb8888_to_argb2101010  ===========
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======= [PASSED] drm_test_fb_xrgb8888_to_argb2101010 =======
[17:36:52] ============== drm_test_fb_xrgb8888_to_mono  ===============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ========== [PASSED] drm_test_fb_xrgb8888_to_mono ===========
[17:36:52] ==================== drm_test_fb_swab  =====================
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ================ [PASSED] drm_test_fb_swab =================
[17:36:52] ============ drm_test_fb_xrgb8888_to_xbgr8888  =============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======== [PASSED] drm_test_fb_xrgb8888_to_xbgr8888 =========
[17:36:52] ============ drm_test_fb_xrgb8888_to_abgr8888  =============
[17:36:52] [PASSED] single_pixel_source_buffer
[17:36:52] [PASSED] single_pixel_clip_rectangle
[17:36:52] [PASSED] well_known_colors
[17:36:52] [PASSED] destination_pitch
[17:36:52] ======== [PASSED] drm_test_fb_xrgb8888_to_abgr8888 =========
[17:36:52] ================= drm_test_fb_clip_offset  =================
[17:36:52] [PASSED] pass through
[17:36:52] [PASSED] horizontal offset
[17:36:52] [PASSED] vertical offset
[17:36:52] [PASSED] horizontal and vertical offset
[17:36:52] [PASSED] horizontal offset (custom pitch)
[17:36:52] [PASSED] vertical offset (custom pitch)
[17:36:52] [PASSED] horizontal and vertical offset (custom pitch)
[17:36:52] ============= [PASSED] drm_test_fb_clip_offset =============
[17:36:52] =================== drm_test_fb_memcpy  ====================
[17:36:52] [PASSED] single_pixel_source_buffer: XR24 little-endian (0x34325258)
[17:36:52] [PASSED] single_pixel_source_buffer: XRA8 little-endian (0x38415258)
[17:36:52] [PASSED] single_pixel_source_buffer: YU24 little-endian (0x34325559)
[17:36:52] [PASSED] single_pixel_clip_rectangle: XB24 little-endian (0x34324258)
[17:36:52] [PASSED] single_pixel_clip_rectangle: XRA8 little-endian (0x38415258)
[17:36:52] [PASSED] single_pixel_clip_rectangle: YU24 little-endian (0x34325559)
[17:36:52] [PASSED] well_known_colors: XB24 little-endian (0x34324258)
[17:36:52] [PASSED] well_known_colors: XRA8 little-endian (0x38415258)
[17:36:52] [PASSED] well_known_colors: YU24 little-endian (0x34325559)
[17:36:52] [PASSED] destination_pitch: XB24 little-endian (0x34324258)
[17:36:52] [PASSED] destination_pitch: XRA8 little-endian (0x38415258)
[17:36:52] [PASSED] destination_pitch: YU24 little-endian (0x34325559)
[17:36:52] =============== [PASSED] drm_test_fb_memcpy ================
[17:36:52] ============= [PASSED] drm_format_helper_test ==============
[17:36:52] ================= drm_format (18 subtests) =================
[17:36:52] [PASSED] drm_test_format_block_width_invalid
[17:36:52] [PASSED] drm_test_format_block_width_one_plane
[17:36:52] [PASSED] drm_test_format_block_width_two_plane
[17:36:52] [PASSED] drm_test_format_block_width_three_plane
[17:36:52] [PASSED] drm_test_format_block_width_tiled
[17:36:52] [PASSED] drm_test_format_block_height_invalid
[17:36:52] [PASSED] drm_test_format_block_height_one_plane
[17:36:52] [PASSED] drm_test_format_block_height_two_plane
[17:36:52] [PASSED] drm_test_format_block_height_three_plane
[17:36:52] [PASSED] drm_test_format_block_height_tiled
[17:36:52] [PASSED] drm_test_format_min_pitch_invalid
[17:36:52] [PASSED] drm_test_format_min_pitch_one_plane_8bpp
[17:36:52] [PASSED] drm_test_format_min_pitch_one_plane_16bpp
[17:36:52] [PASSED] drm_test_format_min_pitch_one_plane_24bpp
[17:36:52] [PASSED] drm_test_format_min_pitch_one_plane_32bpp
[17:36:52] [PASSED] drm_test_format_min_pitch_two_plane
[17:36:52] [PASSED] drm_test_format_min_pitch_three_plane_8bpp
[17:36:52] [PASSED] drm_test_format_min_pitch_tiled
[17:36:52] =================== [PASSED] drm_format ====================
[17:36:52] ============== drm_framebuffer (10 subtests) ===============
[17:36:52] ========== drm_test_framebuffer_check_src_coords  ==========
[17:36:52] [PASSED] Success: source fits into fb
[17:36:52] [PASSED] Fail: overflowing fb with x-axis coordinate
[17:36:52] [PASSED] Fail: overflowing fb with y-axis coordinate
[17:36:52] [PASSED] Fail: overflowing fb with source width
[17:36:52] [PASSED] Fail: overflowing fb with source height
[17:36:52] ====== [PASSED] drm_test_framebuffer_check_src_coords ======
[17:36:52] [PASSED] drm_test_framebuffer_cleanup
[17:36:52] =============== drm_test_framebuffer_create  ===============
[17:36:52] [PASSED] ABGR8888 normal sizes
[17:36:52] [PASSED] ABGR8888 max sizes
[17:36:52] [PASSED] ABGR8888 pitch greater than min required
[17:36:52] [PASSED] ABGR8888 pitch less than min required
[17:36:52] [PASSED] ABGR8888 Invalid width
[17:36:52] [PASSED] ABGR8888 Invalid buffer handle
[17:36:52] [PASSED] No pixel format
[17:36:52] [PASSED] ABGR8888 Width 0
[17:36:52] [PASSED] ABGR8888 Height 0
[17:36:52] [PASSED] ABGR8888 Out of bound height * pitch combination
[17:36:52] [PASSED] ABGR8888 Large buffer offset
[17:36:52] [PASSED] ABGR8888 Buffer offset for inexistent plane
[17:36:52] [PASSED] ABGR8888 Invalid flag
[17:36:52] [PASSED] ABGR8888 Set DRM_MODE_FB_MODIFIERS without modifiers
[17:36:52] [PASSED] ABGR8888 Valid buffer modifier
[17:36:52] [PASSED] ABGR8888 Invalid buffer modifier(DRM_FORMAT_MOD_SAMSUNG_64_32_TILE)
[17:36:52] [PASSED] ABGR8888 Extra pitches without DRM_MODE_FB_MODIFIERS
[17:36:52] [PASSED] ABGR8888 Extra pitches with DRM_MODE_FB_MODIFIERS
[17:36:52] [PASSED] NV12 Normal sizes
[17:36:52] [PASSED] NV12 Max sizes
[17:36:52] [PASSED] NV12 Invalid pitch
[17:36:52] [PASSED] NV12 Invalid modifier/missing DRM_MODE_FB_MODIFIERS flag
[17:36:52] [PASSED] NV12 different  modifier per-plane
[17:36:52] [PASSED] NV12 with DRM_FORMAT_MOD_SAMSUNG_64_32_TILE
[17:36:52] [PASSED] NV12 Valid modifiers without DRM_MODE_FB_MODIFIERS
[17:36:52] [PASSED] NV12 Modifier for inexistent plane
[17:36:52] [PASSED] NV12 Handle for inexistent plane
[17:36:52] [PASSED] NV12 Handle for inexistent plane without DRM_MODE_FB_MODIFIERS
[17:36:52] [PASSED] YVU420 DRM_MODE_FB_MODIFIERS set without modifier
[17:36:52] [PASSED] YVU420 Normal sizes
[17:36:52] [PASSED] YVU420 Max sizes
[17:36:52] [PASSED] YVU420 Invalid pitch
[17:36:52] [PASSED] YVU420 Different pitches
[17:36:52] [PASSED] YVU420 Different buffer offsets/pitches
[17:36:52] [PASSED] YVU420 Modifier set just for plane 0, without DRM_MODE_FB_MODIFIERS
[17:36:52] [PASSED] YVU420 Modifier set just for planes 0, 1, without DRM_MODE_FB_MODIFIERS
[17:36:52] [PASSED] YVU420 Modifier set just for plane 0, 1, with DRM_MODE_FB_MODIFIERS
[17:36:52] [PASSED] YVU420 Valid modifier
[17:36:52] [PASSED] YVU420 Different modifiers per plane
[17:36:52] [PASSED] YVU420 Modifier for inexistent plane
[17:36:52] [PASSED] YUV420_10BIT Invalid modifier(DRM_FORMAT_MOD_LINEAR)
[17:36:52] [PASSED] X0L2 Normal sizes
[17:36:52] [PASSED] X0L2 Max sizes
[17:36:52] [PASSED] X0L2 Invalid pitch
[17:36:52] [PASSED] X0L2 Pitch greater than minimum required
[17:36:52] [PASSED] X0L2 Handle for inexistent plane
[17:36:52] [PASSED] X0L2 Offset for inexistent plane, without DRM_MODE_FB_MODIFIERS set
[17:36:52] [PASSED] X0L2 Modifier without DRM_MODE_FB_MODIFIERS set
[17:36:52] [PASSED] X0L2 Valid modifier
[17:36:52] [PASSED] X0L2 Modifier for inexistent plane
[17:36:52] =========== [PASSED] drm_test_framebuffer_create ===========
[17:36:52] [PASSED] drm_test_framebuffer_free
[17:36:52] [PASSED] drm_test_framebuffer_init
[17:36:52] [PASSED] drm_test_framebuffer_init_bad_format
[17:36:52] [PASSED] drm_test_framebuffer_init_dev_mismatch
[17:36:52] [PASSED] drm_test_framebuffer_lookup
[17:36:52] [PASSED] drm_test_framebuffer_lookup_inexistent
[17:36:52] [PASSED] drm_test_framebuffer_modifiers_not_supported
[17:36:52] ================= [PASSED] drm_framebuffer =================
[17:36:52] ================ drm_gem_shmem (8 subtests) ================
[17:36:52] [PASSED] drm_gem_shmem_test_obj_create
[17:36:52] [PASSED] drm_gem_shmem_test_obj_create_private
[17:36:52] [PASSED] drm_gem_shmem_test_pin_pages
[17:36:52] [PASSED] drm_gem_shmem_test_vmap
[17:36:52] [PASSED] drm_gem_shmem_test_get_sg_table
[17:36:52] [PASSED] drm_gem_shmem_test_get_pages_sgt
[17:36:52] [PASSED] drm_gem_shmem_test_madvise
[17:36:52] [PASSED] drm_gem_shmem_test_purge
[17:36:52] ================== [PASSED] drm_gem_shmem ==================
[17:36:52] === drm_atomic_helper_connector_hdmi_check (29 subtests) ===
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_auto_cea_mode_vic_1
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_full_cea_mode_vic_1
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_limited_cea_mode_vic_1
[17:36:52] ====== drm_test_check_broadcast_rgb_cea_mode_yuv420  =======
[17:36:52] [PASSED] Automatic
[17:36:52] [PASSED] Full
[17:36:52] [PASSED] Limited 16:235
[17:36:52] == [PASSED] drm_test_check_broadcast_rgb_cea_mode_yuv420 ===
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_changed
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_crtc_mode_not_changed
[17:36:52] [PASSED] drm_test_check_disable_connector
[17:36:52] [PASSED] drm_test_check_hdmi_funcs_reject_rate
[17:36:52] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_rgb
[17:36:52] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_yuv420
[17:36:52] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422
[17:36:52] [PASSED] drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420
[17:36:52] [PASSED] drm_test_check_driver_unsupported_fallback_yuv420
[17:36:52] [PASSED] drm_test_check_output_bpc_crtc_mode_changed
[17:36:52] [PASSED] drm_test_check_output_bpc_crtc_mode_not_changed
[17:36:52] [PASSED] drm_test_check_output_bpc_dvi
[17:36:52] [PASSED] drm_test_check_output_bpc_format_vic_1
[17:36:52] [PASSED] drm_test_check_output_bpc_format_display_8bpc_only
[17:36:52] [PASSED] drm_test_check_output_bpc_format_display_rgb_only
[17:36:52] [PASSED] drm_test_check_output_bpc_format_driver_8bpc_only
[17:36:52] [PASSED] drm_test_check_output_bpc_format_driver_rgb_only
[17:36:52] [PASSED] drm_test_check_tmds_char_rate_rgb_8bpc
[17:36:52] [PASSED] drm_test_check_tmds_char_rate_rgb_10bpc
[17:36:52] [PASSED] drm_test_check_tmds_char_rate_rgb_12bpc
[17:36:52] ============ drm_test_check_hdmi_color_format  =============
[17:36:52] [PASSED] AUTO -> RGB
[17:36:52] [PASSED] YCBCR422 -> YUV422
[17:36:52] [PASSED] YCBCR420 -> YUV420
[17:36:52] [PASSED] YCBCR444 -> YUV444
[17:36:52] [PASSED] RGB -> RGB
[17:36:52] ======== [PASSED] drm_test_check_hdmi_color_format =========
[17:36:52] ======== drm_test_check_hdmi_color_format_420_only  ========
[17:36:52] [PASSED] RGB should fail
[17:36:52] [PASSED] YUV444 should fail
[17:36:52] [PASSED] YUV422 should fail
[17:36:52] [PASSED] YUV420 should work
[17:36:52] ==== [PASSED] drm_test_check_hdmi_color_format_420_only ====
[17:36:52] ===== [PASSED] drm_atomic_helper_connector_hdmi_check ======
[17:36:52] === drm_atomic_helper_connector_hdmi_reset (6 subtests) ====
[17:36:52] [PASSED] drm_test_check_broadcast_rgb_value
[17:36:52] [PASSED] drm_test_check_bpc_8_value
[17:36:52] [PASSED] drm_test_check_bpc_10_value
[17:36:52] [PASSED] drm_test_check_bpc_12_value
[17:36:52] [PASSED] drm_test_check_format_value
[17:36:52] [PASSED] drm_test_check_tmds_char_value
[17:36:52] ===== [PASSED] drm_atomic_helper_connector_hdmi_reset ======
[17:36:52] = drm_atomic_helper_connector_hdmi_mode_valid (7 subtests) =
[17:36:52] [PASSED] drm_test_check_mode_valid
[17:36:52] [PASSED] drm_test_check_mode_valid_reject
[17:36:52] [PASSED] drm_test_check_mode_valid_reject_rate
[17:36:52] [PASSED] drm_test_check_mode_valid_reject_max_clock
[17:36:52] [PASSED] drm_test_check_mode_valid_yuv420_only_max_clock
[17:36:52] [PASSED] drm_test_check_mode_valid_reject_yuv420_only_connector
[17:36:52] [PASSED] drm_test_check_mode_valid_accept_yuv420_also_connector_rgb
[17:36:52] === [PASSED] drm_atomic_helper_connector_hdmi_mode_valid ===
[17:36:52] = drm_atomic_helper_connector_hdmi_infoframes (5 subtests) =
[17:36:52] [PASSED] drm_test_check_infoframes
[17:36:52] [PASSED] drm_test_check_reject_avi_infoframe
[17:36:52] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_8
[17:36:52] [PASSED] drm_test_check_reject_hdr_infoframe_bpc_10
[17:36:52] [PASSED] drm_test_check_reject_audio_infoframe
[17:36:52] === [PASSED] drm_atomic_helper_connector_hdmi_infoframes ===
[17:36:52] ================= drm_managed (2 subtests) =================
[17:36:52] [PASSED] drm_test_managed_release_action
[17:36:52] [PASSED] drm_test_managed_run_action
[17:36:52] =================== [PASSED] drm_managed ===================
[17:36:52] =================== drm_mm (6 subtests) ====================
[17:36:52] [PASSED] drm_test_mm_init
[17:36:52] [PASSED] drm_test_mm_debug
[17:36:52] [PASSED] drm_test_mm_align32
[17:36:52] [PASSED] drm_test_mm_align64
[17:36:52] [PASSED] drm_test_mm_lowest
[17:36:52] [PASSED] drm_test_mm_highest
[17:36:52] ===================== [PASSED] drm_mm ======================
[17:36:52] ============= drm_modes_analog_tv (5 subtests) =============
[17:36:52] [PASSED] drm_test_modes_analog_tv_mono_576i
[17:36:52] [PASSED] drm_test_modes_analog_tv_ntsc_480i
[17:36:52] [PASSED] drm_test_modes_analog_tv_ntsc_480i_inlined
[17:36:52] [PASSED] drm_test_modes_analog_tv_pal_576i
[17:36:52] [PASSED] drm_test_modes_analog_tv_pal_576i_inlined
[17:36:52] =============== [PASSED] drm_modes_analog_tv ===============
[17:36:52] ============== drm_panic_helper (3 subtests) ===============
[17:36:52] ============= drm_test_panic_screen_user_map  ==============
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[17:36:52] ========= [PASSED] drm_test_panic_screen_user_map ==========
[17:36:52] ============= drm_test_panic_screen_user_page  =============
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[17:36:52] ========= [PASSED] drm_test_panic_screen_user_page =========
[17:36:52] ========== drm_test_panic_screen_user_set_pixel  ===========
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 494 x 494 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[17:36:52] [PASSED] Panic screen user, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 494 x 494 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1920 x 1080 	XR24 little-endian (0x34325258)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG16 little-endian (0x36314752)
[17:36:52] [PASSED] Panic screen kmsg, mode: 1024 x 768 	RG24 little-endian (0x34324752)
[17:36:52] ====== [PASSED] drm_test_panic_screen_user_set_pixel =======
[17:36:52] ================ [PASSED] drm_panic_helper =================
[17:36:52] ============== drm_plane_helper (2 subtests) ===============
[17:36:52] =============== drm_test_check_plane_state  ================
[17:36:52] [PASSED] clipping_simple
[17:36:52] [PASSED] clipping_rotate_reflect
[17:36:52] [PASSED] positioning_simple
[17:36:52] [PASSED] upscaling
[17:36:52] [PASSED] downscaling
[17:36:52] [PASSED] rounding1
[17:36:52] [PASSED] rounding2
[17:36:52] [PASSED] rounding3
[17:36:52] [PASSED] rounding4
[17:36:52] =========== [PASSED] drm_test_check_plane_state ============
[17:36:52] =========== drm_test_check_invalid_plane_state  ============
[17:36:52] [PASSED] positioning_invalid
[17:36:52] [PASSED] upscaling_invalid
[17:36:52] [PASSED] downscaling_invalid
[17:36:52] ======= [PASSED] drm_test_check_invalid_plane_state ========
[17:36:52] ================ [PASSED] drm_plane_helper =================
[17:36:52] ====== drm_connector_helper_tv_get_modes (1 subtest) =======
[17:36:52] ====== drm_test_connector_helper_tv_get_modes_check  =======
[17:36:52] [PASSED] None
[17:36:52] [PASSED] PAL
[17:36:52] [PASSED] NTSC
[17:36:52] [PASSED] Both, NTSC Default
[17:36:52] [PASSED] Both, PAL Default
[17:36:52] [PASSED] Both, NTSC Default, with PAL on command-line
[17:36:52] [PASSED] Both, PAL Default, with NTSC on command-line
[17:36:52] == [PASSED] drm_test_connector_helper_tv_get_modes_check ===
[17:36:52] ======== [PASSED] drm_connector_helper_tv_get_modes ========
[17:36:52] ================== drm_rect (10 subtests) ==================
[17:36:52] [PASSED] drm_test_rect_clip_scaled_div_by_zero
[17:36:52] [PASSED] drm_test_rect_clip_scaled_not_clipped
[17:36:52] [PASSED] drm_test_rect_clip_scaled_clipped
[17:36:52] [PASSED] drm_test_rect_clip_scaled_signed_vs_unsigned
[17:36:52] [PASSED] drm_test_rect_clip_scaled_extreme_coordinates
[17:36:52] ================= drm_test_rect_intersect  =================
[17:36:52] [PASSED] top-left x bottom-right: 2x2+1+1 x 2x2+0+0
[17:36:52] [PASSED] top-right x bottom-left: 2x2+0+0 x 2x2+1-1
[17:36:52] [PASSED] bottom-left x top-right: 2x2+1-1 x 2x2+0+0
[17:36:52] [PASSED] bottom-right x top-left: 2x2+0+0 x 2x2+1+1
[17:36:52] [PASSED] right x left: 2x1+0+0 x 3x1+1+0
[17:36:52] [PASSED] left x right: 3x1+1+0 x 2x1+0+0
[17:36:52] [PASSED] up x bottom: 1x2+0+0 x 1x3+0-1
[17:36:52] [PASSED] bottom x up: 1x3+0-1 x 1x2+0+0
[17:36:52] [PASSED] touching corner: 1x1+0+0 x 2x2+1+1
[17:36:52] [PASSED] touching side: 1x1+0+0 x 1x1+1+0
[17:36:52] [PASSED] equal rects: 2x2+0+0 x 2x2+0+0
[17:36:52] [PASSED] inside another: 2x2+0+0 x 1x1+1+1
[17:36:52] [PASSED] far away: 1x1+0+0 x 1x1+3+6
[17:36:52] [PASSED] points intersecting: 0x0+5+10 x 0x0+5+10
[17:36:52] [PASSED] points not intersecting: 0x0+0+0 x 0x0+5+10
[17:36:52] ============= [PASSED] drm_test_rect_intersect =============
[17:36:52] ================ drm_test_rect_calc_hscale  ================
[17:36:52] [PASSED] normal use
[17:36:52] [PASSED] out of max range
[17:36:52] [PASSED] out of min range
[17:36:52] [PASSED] zero dst
[17:36:52] [PASSED] negative src
[17:36:52] [PASSED] negative dst
[17:36:52] ============ [PASSED] drm_test_rect_calc_hscale ============
[17:36:52] ================ drm_test_rect_calc_vscale  ================
[17:36:52] [PASSED] normal use
[17:36:52] [PASSED] out of max range
[17:36:52] [PASSED] out of min range
[17:36:52] [PASSED] zero dst
[17:36:52] [PASSED] negative src
[17:36:52] [PASSED] negative dst
[17:36:52] ============ [PASSED] drm_test_rect_calc_vscale ============
[17:36:52] ================== drm_test_rect_rotate  ===================
[17:36:52] [PASSED] reflect-x
[17:36:52] [PASSED] reflect-y
[17:36:52] [PASSED] rotate-0
[17:36:52] [PASSED] rotate-90
[17:36:52] [PASSED] rotate-180
[17:36:52] [PASSED] rotate-270
[17:36:52] ============== [PASSED] drm_test_rect_rotate ===============
[17:36:52] ================ drm_test_rect_rotate_inv  =================
[17:36:52] [PASSED] reflect-x
[17:36:52] [PASSED] reflect-y
[17:36:52] [PASSED] rotate-0
[17:36:52] [PASSED] rotate-90
[17:36:52] [PASSED] rotate-180
[17:36:52] [PASSED] rotate-270
[17:36:52] ============ [PASSED] drm_test_rect_rotate_inv =============
[17:36:52] ==================== [PASSED] drm_rect =====================
[17:36:52] ============ drm_sysfb_modeset_test (1 subtest) ============
[17:36:52] ============ drm_test_sysfb_build_fourcc_list  =============
[17:36:52] [PASSED] no native formats
[17:36:52] [PASSED] XRGB8888 as native format
[17:36:52] [PASSED] remove duplicates
[17:36:52] [PASSED] convert alpha formats
[17:36:52] [PASSED] random formats
[17:36:52] ======== [PASSED] drm_test_sysfb_build_fourcc_list =========
[17:36:52] ============= [PASSED] drm_sysfb_modeset_test ==============
[17:36:52] ================== drm_fixp (2 subtests) ===================
[17:36:52] [PASSED] drm_test_int2fixp
[17:36:52] [PASSED] drm_test_sm2fixp
[17:36:52] ==================== [PASSED] drm_fixp =====================
[17:36:52] ============================================================
[17:36:52] Testing complete. Ran 670 tests: passed: 670
[17:36:52] Elapsed time: 28.735s total, 2.597s configuring, 25.821s building, 0.295s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/ttm/tests/.kunitconfig
[17:36:52] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[17:36:55] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[17:37:05] Starting KUnit Kernel (1/1)...
[17:37:05] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[17:37:05] ================= ttm_device (5 subtests) ==================
[17:37:05] [PASSED] ttm_device_init_basic
[17:37:05] [PASSED] ttm_device_init_multiple
[17:37:05] [PASSED] ttm_device_fini_basic
[17:37:05] [PASSED] ttm_device_init_no_vma_man
[17:37:05] ================== ttm_device_init_pools  ==================
[17:37:05] [PASSED] No DMA allocations, no DMA32 required
[17:37:05] [PASSED] DMA allocations, DMA32 required
[17:37:05] [PASSED] No DMA allocations, DMA32 required
[17:37:05] [PASSED] DMA allocations, no DMA32 required
[17:37:05] ============== [PASSED] ttm_device_init_pools ==============
[17:37:05] =================== [PASSED] ttm_device ====================
[17:37:05] ================== ttm_pool (8 subtests) ===================
[17:37:05] ================== ttm_pool_alloc_basic  ===================
[17:37:05] [PASSED] One page
[17:37:05] [PASSED] More than one page
[17:37:05] [PASSED] Above the allocation limit
[17:37:05] [PASSED] One page, with coherent DMA mappings enabled
[17:37:05] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[17:37:05] ============== [PASSED] ttm_pool_alloc_basic ===============
[17:37:05] ============== ttm_pool_alloc_basic_dma_addr  ==============
[17:37:05] [PASSED] One page
[17:37:05] [PASSED] More than one page
[17:37:05] [PASSED] Above the allocation limit
[17:37:05] [PASSED] One page, with coherent DMA mappings enabled
[17:37:05] [PASSED] Above the allocation limit, with coherent DMA mappings enabled
[17:37:05] ========== [PASSED] ttm_pool_alloc_basic_dma_addr ==========
[17:37:05] [PASSED] ttm_pool_alloc_order_caching_match
[17:37:05] [PASSED] ttm_pool_alloc_caching_mismatch
[17:37:05] [PASSED] ttm_pool_alloc_order_mismatch
[17:37:05] [PASSED] ttm_pool_free_dma_alloc
[17:37:05] [PASSED] ttm_pool_free_no_dma_alloc
[17:37:05] [PASSED] ttm_pool_fini_basic
[17:37:05] ==================== [PASSED] ttm_pool =====================
[17:37:05] ================ ttm_resource (8 subtests) =================
[17:37:05] ================= ttm_resource_init_basic  =================
[17:37:05] [PASSED] Init resource in TTM_PL_SYSTEM
[17:37:05] [PASSED] Init resource in TTM_PL_VRAM
[17:37:05] [PASSED] Init resource in a private placement
[17:37:05] [PASSED] Init resource in TTM_PL_SYSTEM, set placement flags
[17:37:05] ============= [PASSED] ttm_resource_init_basic =============
[17:37:05] [PASSED] ttm_resource_init_pinned
[17:37:05] [PASSED] ttm_resource_fini_basic
[17:37:05] [PASSED] ttm_resource_manager_init_basic
[17:37:05] [PASSED] ttm_resource_manager_usage_basic
[17:37:05] [PASSED] ttm_resource_manager_set_used_basic
[17:37:05] [PASSED] ttm_sys_man_alloc_basic
[17:37:05] [PASSED] ttm_sys_man_free_basic
[17:37:05] ================== [PASSED] ttm_resource ===================
[17:37:05] =================== ttm_tt (15 subtests) ===================
[17:37:05] ==================== ttm_tt_init_basic  ====================
[17:37:05] [PASSED] Page-aligned size
[17:37:05] [PASSED] Extra pages requested
[17:37:05] ================ [PASSED] ttm_tt_init_basic ================
[17:37:05] [PASSED] ttm_tt_init_misaligned
[17:37:05] [PASSED] ttm_tt_fini_basic
[17:37:05] [PASSED] ttm_tt_fini_sg
[17:37:05] [PASSED] ttm_tt_fini_shmem
[17:37:05] [PASSED] ttm_tt_create_basic
[17:37:05] [PASSED] ttm_tt_create_invalid_bo_type
[17:37:05] [PASSED] ttm_tt_create_ttm_exists
[17:37:05] [PASSED] ttm_tt_create_failed
[17:37:05] [PASSED] ttm_tt_destroy_basic
[17:37:05] [PASSED] ttm_tt_populate_null_ttm
[17:37:05] [PASSED] ttm_tt_populate_populated_ttm
[17:37:05] [PASSED] ttm_tt_unpopulate_basic
[17:37:05] [PASSED] ttm_tt_unpopulate_empty_ttm
[17:37:05] [PASSED] ttm_tt_swapin_basic
[17:37:05] ===================== [PASSED] ttm_tt ======================
[17:37:05] =================== ttm_bo (14 subtests) ===================
[17:37:05] =========== ttm_bo_reserve_optimistic_no_ticket  ===========
[17:37:05] [PASSED] Cannot be interrupted and sleeps
[17:37:05] [PASSED] Cannot be interrupted, locks straight away
[17:37:05] [PASSED] Can be interrupted, sleeps
[17:37:05] ======= [PASSED] ttm_bo_reserve_optimistic_no_ticket =======
[17:37:05] [PASSED] ttm_bo_reserve_locked_no_sleep
[17:37:05] [PASSED] ttm_bo_reserve_no_wait_ticket
[17:37:05] [PASSED] ttm_bo_reserve_double_resv
[17:37:05] [PASSED] ttm_bo_reserve_interrupted
[17:37:05] [PASSED] ttm_bo_reserve_deadlock
[17:37:05] [PASSED] ttm_bo_unreserve_basic
[17:37:05] [PASSED] ttm_bo_unreserve_pinned
[17:37:05] [PASSED] ttm_bo_unreserve_bulk
[17:37:05] [PASSED] ttm_bo_fini_basic
[17:37:05] [PASSED] ttm_bo_fini_shared_resv
[17:37:05] [PASSED] ttm_bo_pin_basic
[17:37:05] [PASSED] ttm_bo_pin_unpin_resource
[17:37:05] [PASSED] ttm_bo_multiple_pin_one_unpin
[17:37:05] ===================== [PASSED] ttm_bo ======================
[17:37:05] ============== ttm_bo_validate (22 subtests) ===============
[17:37:05] ============== ttm_bo_init_reserved_sys_man  ===============
[17:37:05] [PASSED] Buffer object for userspace
[17:37:05] [PASSED] Kernel buffer object
[17:37:05] [PASSED] Shared buffer object
[17:37:05] ========== [PASSED] ttm_bo_init_reserved_sys_man ===========
[17:37:05] ============== ttm_bo_init_reserved_mock_man  ==============
[17:37:05] [PASSED] Buffer object for userspace
[17:37:05] [PASSED] Kernel buffer object
[17:37:05] [PASSED] Shared buffer object
[17:37:05] ========== [PASSED] ttm_bo_init_reserved_mock_man ==========
[17:37:05] [PASSED] ttm_bo_init_reserved_resv
[17:37:05] ================== ttm_bo_validate_basic  ==================
[17:37:05] [PASSED] Buffer object for userspace
[17:37:05] [PASSED] Kernel buffer object
[17:37:05] [PASSED] Shared buffer object
[17:37:05] ============== [PASSED] ttm_bo_validate_basic ==============
[17:37:05] [PASSED] ttm_bo_validate_invalid_placement
[17:37:05] ============= ttm_bo_validate_same_placement  ==============
[17:37:05] [PASSED] System manager
[17:37:05] [PASSED] VRAM manager
[17:37:05] ========= [PASSED] ttm_bo_validate_same_placement ==========
[17:37:05] [PASSED] ttm_bo_validate_failed_alloc
[17:37:05] [PASSED] ttm_bo_validate_pinned
[17:37:05] [PASSED] ttm_bo_validate_busy_placement
[17:37:05] ================ ttm_bo_validate_multihop  =================
[17:37:05] [PASSED] Buffer object for userspace
[17:37:05] [PASSED] Kernel buffer object
[17:37:05] [PASSED] Shared buffer object
[17:37:05] ============ [PASSED] ttm_bo_validate_multihop =============
[17:37:05] ========== ttm_bo_validate_no_placement_signaled  ==========
[17:37:05] [PASSED] Buffer object in system domain, no page vector
[17:37:05] [PASSED] Buffer object in system domain with an existing page vector
[17:37:05] ====== [PASSED] ttm_bo_validate_no_placement_signaled ======
[17:37:05] ======== ttm_bo_validate_no_placement_not_signaled  ========
[17:37:05] [PASSED] Buffer object for userspace
[17:37:05] [PASSED] Kernel buffer object
[17:37:05] [PASSED] Shared buffer object
[17:37:05] ==== [PASSED] ttm_bo_validate_no_placement_not_signaled ====
[17:37:05] [PASSED] ttm_bo_validate_move_fence_signaled
[17:37:06] ========= ttm_bo_validate_move_fence_not_signaled  =========
[17:37:06] [PASSED] Waits for GPU
[17:37:06] [PASSED] Tries to lock straight away
[17:37:06] ===== [PASSED] ttm_bo_validate_move_fence_not_signaled =====
[17:37:06] [PASSED] ttm_bo_validate_swapout
[17:37:06] [PASSED] ttm_bo_validate_happy_evict
[17:37:06] [PASSED] ttm_bo_validate_all_pinned_evict
[17:37:06] [PASSED] ttm_bo_validate_allowed_only_evict
[17:37:06] [PASSED] ttm_bo_validate_deleted_evict
[17:37:06] [PASSED] ttm_bo_validate_busy_domain_evict
[17:37:06] [PASSED] ttm_bo_validate_evict_gutting
[17:37:06] [PASSED] ttm_bo_validate_recursive_evict
[17:37:06] ================= [PASSED] ttm_bo_validate =================
[17:37:06] ============================================================
[17:37:06] Testing complete. Ran 102 tests: passed: 102
[17:37:06] Elapsed time: 13.284s total, 2.601s configuring, 10.468s building, 0.175s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/dma-buf/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/dma-buf/.kunitconfig
[17:37:06] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[17:37:08] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[17:37:17] Starting KUnit Kernel (1/1)...
[17:37:17] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[17:37:17] =============== dma-buf-fence (12 subtests) ================
[17:37:17] [PASSED] test_sanitycheck
[17:37:17] [PASSED] test_signaling
[17:37:17] [PASSED] test_add_callback
[17:37:17] [PASSED] test_late_add_callback
[17:37:17] [PASSED] test_rm_callback
[17:37:17] [PASSED] test_late_rm_callback
[17:37:17] [PASSED] test_status
[17:37:17] [PASSED] test_error
[17:37:17] [PASSED] test_wait
[17:37:17] [PASSED] test_wait_timeout
[17:37:17] [PASSED] test_stub
[17:37:17] [SKIPPED] test_race_signal_callback (requires at least 2 CPUs)
[17:37:17] ================== [PASSED] dma-buf-fence ==================
[17:37:17] ============ dma-buf-fence-chain (11 subtests) =============
[17:37:17] [PASSED] test_sanitycheck
[17:37:17] [PASSED] test_find_seqno
[17:37:17] [PASSED] test_find_signaled
[17:37:17] [PASSED] test_find_out_of_order
[17:37:22] [PASSED] test_find_gap
[17:37:22] [PASSED] test_find_race
[17:37:22] [PASSED] test_signal_forward
[17:37:22] [PASSED] test_signal_backward
[17:37:22] [PASSED] test_wait_forward
[17:37:23] [PASSED] test_wait_backward
[17:37:23] [PASSED] test_wait_random
[17:37:23] =============== [PASSED] dma-buf-fence-chain ===============
[17:37:23] ============ dma-buf-fence-unwrap (11 subtests) ============
[17:37:23] [PASSED] test_sanitycheck
[17:37:23] [PASSED] test_unwrap_array
[17:37:23] [PASSED] test_unwrap_chain
[17:37:23] [PASSED] test_unwrap_chain_array
[17:37:23] [PASSED] test_unwrap_merge
[17:37:23] [PASSED] test_unwrap_merge_duplicate
[17:37:23] [PASSED] test_unwrap_merge_seqno
[17:37:23] [PASSED] test_unwrap_merge_order
[17:37:23] [PASSED] test_unwrap_merge_complex
[17:37:23] [PASSED] test_unwrap_merge_complex_seqno
[17:37:23] [PASSED] test_dedup_empty
[17:37:23] ============== [PASSED] dma-buf-fence-unwrap ===============
[17:37:23] ================ dma-buf-resv (5 subtests) =================
[17:37:23] [PASSED] test_sanitycheck
[17:37:23] ===================== test_signaling  ======================
[17:37:23] [PASSED] kernel
[17:37:23] [PASSED] write
[17:37:23] [PASSED] read
[17:37:23] [PASSED] bookkeep
[17:37:23] ================= [PASSED] test_signaling ==================
[17:37:23] ====================== test_for_each  ======================
[17:37:23] [PASSED] kernel
[17:37:23] [PASSED] write
[17:37:23] [PASSED] read
[17:37:23] [PASSED] bookkeep
[17:37:23] ================== [PASSED] test_for_each ==================
[17:37:23] ================= test_for_each_unlocked  ==================
[17:37:23] [PASSED] kernel
[17:37:23] [PASSED] write
[17:37:23] [PASSED] read
[17:37:23] [PASSED] bookkeep
[17:37:23] ============= [PASSED] test_for_each_unlocked ==============
[17:37:23] ===================== test_get_fences  =====================
[17:37:23] [PASSED] kernel
[17:37:23] [PASSED] write
[17:37:23] [PASSED] read
[17:37:23] [PASSED] bookkeep
[17:37:23] ================= [PASSED] test_get_fences =================
[17:37:23] ================== [PASSED] dma-buf-resv ===================
[17:37:23] ============================================================
[17:37:23] Testing complete. Ran 51 tests: passed: 50, skipped: 1
[17:37:23] Elapsed time: 16.803s total, 2.562s configuring, 8.969s building, 5.257s running

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


