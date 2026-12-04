Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD92606A330
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 09:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C0lf+B+s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F299D112DE1;
	Fri,  4 Dec 2026 09:32:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A41410E4C3
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 09:32:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 066A160211;
 Fri,  4 Dec 2026 09:32:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 301611F000C2;
 Fri,  4 Dec 2026 09:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1796376725;
 bh=pzcpvEV3jj8v7TgpD3UQFw2eSFEmMAcmR3EJnCEUSJM=;
 h=Subject:To:Cc:From:Date:In-Reply-To;
 b=C0lf+B+sgEPFlhZNq0cKbRBOvwmsqZy08Cm4vOrMuCS3GeF6EEiTOCqpGDjPqOAh4
 vjtKjEKQF54K1f3vvsJ/ucxS+JwFYahcNU4ohwD8u9IHTFHo2M1oQMfIQu7pVsJKJd
 IB/WwCNcU1cMX1hc7dcqKPZS8J4gvDGFNoWOz9Cg=
Subject: Patch "drm/xe/dma-buf: Validate BOs on export to charge the exporter"
 has been added to the 6.18-stable tree
To: airlied@redhat.com, gregkh@linuxfoundation.org,
 intel-xe@lists.freedesktop.org, matthew.auld@intel.com,
 matthew.brost@intel.com, rodrigo.vivi@intel.com, sashal@kernel.org,
 thomas.hellstrom@linux.intel.com
Cc: <stable-commits@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Fri, 04 Dec 2026 18:31:09 +0900
In-Reply-To: <20261204004124.1501174-1-sashal@kernel.org>
Message-ID: <2026120409-favorite-unstitch-ba1d@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-stable: commit
X-Patchwork-Hint: ignore
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


This is a note to let you know that I've just added the patch titled

    drm/xe/dma-buf: Validate BOs on export to charge the exporter

to the 6.18-stable tree which can be found at:
    http://www.kernel.org/git/?p=linux/kernel/git/stable/stable-queue.git;a=summary

The filename of the patch is:
     drm-xe-dma-buf-validate-bos-on-export-to-charge-the-exporter.patch
and it can be found in the queue-6.18 subdirectory.

If you, or anyone else, feels it should not be added to the stable tree,
please let <stable@vger.kernel.org> know about it.


From stable+bounces-426679-greg=kroah.com@vger.kernel.org Fri Dec  4 09:42:32 2026
From: Sasha Levin <sashal@kernel.org>
Date: Thu,  3 Dec 2026 19:42:26 -0500
Subject: drm/xe/dma-buf: Validate BOs on export to charge the exporter
To: stable@vger.kernel.org
Cc: "Thomas Hellstr�m" <thomas.hellstrom@linux.intel.com>, "Matthew Brost" <matthew.brost@intel.com>, "Matthew Auld" <matthew.auld@intel.com>, "Dave Airlie" <airlied@redhat.com>, "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org, "Sasha Levin" <sashal@kernel.org>
Message-ID: <20261204004124.1501174-1-sashal@kernel.org>

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

[ Upstream commit 22e05ee854e1bdacebcfa36ecd3f33ec80cf897a ]

xe_gem_prime_export() calls ttm_bo_setup_export() to make sure the
exporter is charged for the memory backing an exported BO. However,
that only populates a TTM_PL_SYSTEM tt. A BO that has been evicted, or
that has deferred backing, will instead get its memory allocated when
the importer maps it. For p2p imports this happens through
xe_bo_validate() in xe_dma_buf_map(), so the importer, not the
exporter, is charged for the allocation.

Call xe_bo_validate() at export time instead, so that the BO is moved
into its preferred placement and the exporter is charged.

Do the purgeable checks and the validation in the same
xe_validation_guard() transaction, to avoid locking the BO twice.

The commit message and code was drafted using LLM.

Link: https://patchwork.freedesktop.org/patch/747480/?series=172524&rev=1
Fixes: 91494dee1091 ("xe: populate buffers before exporting them.")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Cc: stable@vger.kernel.org # v6.18+
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261111100929.2228-1-thomas.hellstrom@linux.intel.com
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
(cherry picked from commit 451162b9f6570d19da1c5944aa0a0e3e8f17773d)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Replaced ttm_bo_setup_export() with an xe_bo_validate() call under xe_validation_guard, omitting the purgeable-BO checks and willneed get/put that this tree lacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_dma_buf.c |   30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -203,20 +203,32 @@ static const struct dma_buf_ops xe_dmabu
 struct dma_buf *xe_gem_prime_export(struct drm_gem_object *obj, int flags)
 {
 	struct xe_bo *bo = gem_to_xe_bo(obj);
+	struct xe_validation_ctx ctx;
+	struct drm_exec exec;
 	struct dma_buf *buf;
-	struct ttm_operation_ctx ctx = {
-		.interruptible = true,
-		.no_wait_gpu = true,
-		/* We opt to avoid OOM on system pages allocations */
-		.gfp_retry_mayfail = true,
-		.allow_res_evict = false,
-	};
-	int ret;
+	int ret = 0;
 
 	if (bo->vm)
 		return ERR_PTR(-EPERM);
 
-	ret = ttm_bo_setup_export(&bo->ttm, &ctx);
+	xe_validation_guard(&ctx, &xe_bo_device(bo)->val, &exec,
+			    (struct xe_val_flags) {.interruptible = true}, ret) {
+		ret = drm_exec_lock_obj(&exec, &bo->ttm.base);
+		drm_exec_retry_on_contention(&exec);
+		if (ret)
+			break;
+
+		/*
+		 * Make sure the BO is backed in its preferred placement so that
+		 * the exporter, rather than the importer, is charged for the
+		 * memory allocation.
+		 */
+		ret = xe_bo_validate(bo, NULL, false, &exec);
+		drm_exec_retry_on_contention(&exec);
+		xe_validation_retry_on_oom(&ctx, &ret);
+		if (ret)
+			break;
+	}
 	if (ret)
 		return ERR_PTR(ret);
 


Patches currently in stable-queue which might be from sashal@kernel.org are

queue-6.18/iio-inv_sensors-do-not-compute-period-estimation-whe.patch
queue-6.18/s390-cert_store-do-not-search-the-process-keyrings-f.patch
queue-6.18/net-stmmac-dwmac1000-stop-hardware-from-dropping-checksum-error-packets.patch
queue-6.18/kprobes-switch-ftrace-ops-when-adding-probe-with-pos.patch
queue-6.18/chardev-gpio-common-access-methods-repair-non-kernel.patch
queue-6.18/tcp-move-__reqsk_free-out-of-line.patch
queue-6.18/s390-cert_store-initialize-ism-array-in-query_diag32.patch
queue-6.18/mm-mmzone-read-each-zoneref-slot-once-when-filtering.patch
queue-6.18/wifi-mac80211_hwsim-ignore-non-generic-netlink-relea.patch
queue-6.18/hid-sensor-custom-disable-sensor-before-hub-close-on.patch
queue-6.18/iio-adc-ad7923-add-the-ad7927-to-the-spi-id-table.patch
queue-6.18/net-mlx5-dr-fix-out-of-bounds-write-when-sync-to-hw-.patch
queue-6.18/keys-protect-pkey-method-checks-against-type-removal.patch
queue-6.18/mm-mmu_gather-flush-pending-references-early-before-.patch
queue-6.18/bpf-net_sched-defer-bpf_kfree_skb-to-irq_work-with-i.patch
queue-6.18/bpf-keep-the-names-in-front-of-a-number-in-delegate-.patch
queue-6.18/dmaengine-idxd-free-the-minor-number-when-cdev-setup.patch
queue-6.18/netlink-do-not-free-nlk-groups-while-lockless-reader.patch
queue-6.18/bpf-give-syscall-programs-without-cap_perfmon-the-ba.patch
queue-6.18/spi-tegra210-quad-unmap-dma-buffers-on-transfer-time.patch
queue-6.18/hwmon-nct6775-handle-dual-use-registers.patch
queue-6.18/smb-client-don-t-fail-writeback-preparation-if-the-t.patch
queue-6.18/smb-client-fix-busy-dentry-and-inode-on-unmount-from-late-oplock-break.patch
queue-6.18/smb-client-hold-server-ref-while-queueing-reconnect-.patch
queue-6.18/revert-alsa-hda-realtek-fix-silent-speaker-on-higole.patch
queue-6.18/ice-allow-reading-the-last-byte-of-the-nvm-and-shado.patch
queue-6.18/bpf-disallow-interpreter-fallback-for-bpf_addr_percp.patch
queue-6.18/scsi-lpfc-fix-race-conditions-in-els-retry-handling.patch
queue-6.18/net-bcmgenet-accumulate-the-dim-packet-and-byte-coun.patch
queue-6.18/selftests-drivers-s390x-select-uvdevice-tests-using-.patch
queue-6.18/bpf-clear-list-node-owner-and-unlink-before-drop.patch
queue-6.18/net-bcmgenet-reset-the-rx-discard-count-with-the-rin.patch
queue-6.18/bpf-take-a-neighbour-of-the-l3-master-in-bpf_redirec.patch
queue-6.18/s390-cert_store-check-key_lookup-return-code-in-inva.patch
queue-6.18/netrom-leave-the-busy-state-when-the-application-rea.patch
queue-6.18/userfaultfd-validate-the-whole-range-before-changing-write-protection.patch
queue-6.18/soundwire-qcom-disable-the-interrupt-before-gating-t.patch
queue-6.18/perf-fix-sigtrap-vs-fast-switch.patch
queue-6.18/firmware-arm_ffa-compare-notify_id-when-looking-up-n.patch
queue-6.18/phy-rockchip-snps-pcie3-raise-the-sram-init-timeout.patch
queue-6.18/usb-gadget-f_hid-fix-get_req-leak-when-usb_gstrings_.patch
queue-6.18/bluetooth-mgmt-reject-zero-multi-advertising-rotatio.patch
queue-6.18/bpf-let-the-bpf_fastcall-boundary-cover-the-longest-.patch
queue-6.18/iio-proximity-sx9360-fix-sampling-frequency-write-an.patch
queue-6.18/asoc-fsl_easrc-fix-context-ownership-on-repeated-hw_.patch
queue-6.18/pnfs-avoid-repeatedly-cancelling-i-o-for-the-same-ls.patch
queue-6.18/spi-tegra210-quad-check-hardware-status-on-timeout.patch
queue-6.18/bluetooth-smp-check-smp_data-before-using-smp_dev.patch
queue-6.18/alsa-hda-intel-release-i915-power-also-when-delayed-.patch
queue-6.18/hid-sensor-custom-serialize-misc-device-reads.patch
queue-6.18/drm-msm-remove-abuse-of-drm_exec-internals.patch
queue-6.18/nvme-tcp-use-an-aligned-buffer-for-the-tls-record-ty.patch
queue-6.18/iio-inv_sensors-improve-period-measurement-by-using-.patch
queue-6.18/gpiolib-wait-for-pending-label-frees-before-cleaning.patch
queue-6.18/drm-vmwgfx-validate-backup-buffer-size-in-command-buffer-processing.patch
queue-6.18/net-bcm4908_enet-publish-the-buffer-address-before-o.patch
queue-6.18/net-mlx5e-shampo-do-not-merge-packets-with-different.patch
queue-6.18/net-mlx5-hws-handle-null-in-vport-destination-action.patch
queue-6.18/asoc-sof-intel-lnl-enable-offload-for-uaol-link.patch
queue-6.18/smb-client-do-not-let-the-server-grow-a-write-subrequest.patch
queue-6.18/dm-cache-validate-the-discard-block-size-before-narr.patch
queue-6.18/bluetooth-hci_core-don-t-fail-removing-a-monitor-unk.patch
queue-6.18/gpiolib-clear-debounce-period-before-the-requested-f.patch
queue-6.18/net-bcm4908_enet-unmap-rx-buffers-on-stop-with-their.patch
queue-6.18/af_packet-avoid-waiting-for-tpacket_v3-copies-at-ret.patch
queue-6.18/drm-xe-shrinker-take-a-runtime-pm-ref-before-shrinking-non-system-memory.patch
queue-6.18/iio-inv_sensors-convert-to-kernel-types.patch
queue-6.18/ksmbd-pin-parent-dentries-in-smb2-create-acl-path.patch
queue-6.18/bpf-reject-programs-with-inlined-helpers-if-jit-is-n.patch
queue-6.18/eth-bnxt_en-restore-rx-coalescing-after-re-allocatin.patch
queue-6.18/hid-sensor-custom-set-owner-for-misc-device.patch
queue-6.18/bpf-fix-null-dereference-in-xdp-redirect-from-async-.patch
queue-6.18/bluetooth-l2cap-defer-conn-param-update-to-avoid-con.patch
queue-6.18/block-fix-blksecdiscard-zero-length-range-causing-pa.patch
queue-6.18/tracing-probes-fix-btf-bitfield-parsing-and-out-of-b.patch
queue-6.18/dmaengine-stm32-mdma-fix-runtime-pm-reference-leak-i.patch
queue-6.18/net-dsa-b53-fix-the-srab-grant-timeout-check.patch
queue-6.18/tcp-accecn-initialize-accecn-fields-in-syncookie-pat.patch
queue-6.18/bpf-clear-the-data-that-bpf_msg_push_data-adds.patch
queue-6.18/tcp-don-t-clear-saddr-before-put_port.patch
queue-6.18/i40e-avoid-resetting-bql-state-when-freeing-temporary-tx-rings-in-set_ringparam.patch
queue-6.18/tcp-initialize-ir_rmt_addr-and-ir_loc_addr-in-cookie.patch
queue-6.18/io_uring-uring_cmd-avoid-double-indirect-call-in-tas.patch
queue-6.18/net-harden-qdisc_pkt_len_segs_init-against-malicious.patch
queue-6.18/s390-dasd-fix-typo-immediatly-immediately.patch
queue-6.18/bluetooth-btintel_pcie-set-only-mac_init-in-btintel_.patch
queue-6.18/iio-inv_sensors-better-timestamp-alignment-when-usin.patch
queue-6.18/rose-say-when-we-are-busy-and-leave-the-busy-state-o.patch
queue-6.18/bluetooth-l2cap-don-t-use-uninitialized-efs-in-l2cap.patch
queue-6.18/net-dsa-b53-clear-stale-state-when-creating-an-arl-e.patch
queue-6.18/bluetooth-msft-protect-the-event-prefix-with-hdev-lo.patch
queue-6.18/drm-vc4-look-up-the-async-page-flip-fence-before-committing-the-flip.patch
queue-6.18/ipvs-skip-cport-0-connections-in-ip_vs_conn_out_get.patch
queue-6.18/gpio-mvebu-name-regmaps-to-fix-debugfs-collisions.patch
queue-6.18/s390-cert_store-remove-unnecessary-static-specifier-.patch
queue-6.18/s390-dasd-re-initialize-rcd-buffer-with-v1.0-before-.patch
queue-6.18/drm-xe-dma-buf-validate-bos-on-export-to-charge-the-exporter.patch
queue-6.18/arm64-dts-st-mark-stm32mp23-timer-as-stopping-in-sus.patch
queue-6.18/s390-cert_store-only-allow-the-kernel-to-create-cert.patch
queue-6.18/wifi-iwlwifi-mvm-correctly-check-the-api-version.patch
queue-6.18/sched_ext-read-exit_kind-before-flushing-in-scx_flus.patch
queue-6.18/drm-xe-hwmon-unregister-hwmon-before-the-device-is-u.patch
queue-6.18/reset-scmi-set-the-device-for-the-reset-controller.patch
queue-6.18/tcp-free-saved_syn-after-an-rcu-grace-period.patch
queue-6.18/tools-gpio-preserve-device-listing-errors-in-lsgpio.patch
queue-6.18/tun-bound-the-napi-receive-queue.patch
queue-6.18/tg3-skip-management-fw-version-when-ape-firmware-is-.patch
queue-6.18/i40e-fix-freeing-of-tx-rings-on-rx-allocation-failure.patch
queue-6.18/riscv-efi-map-runtime-mmio-with-device-attributes.patch
queue-6.18/bpf-introduce-jit_required-flag-and-remove-bpf_prog_.patch
queue-6.18/tools-bootconfig-use-the-registered-global-tracing-p.patch
queue-6.18/watchdog-rzv2h-drop-runtime-pm-handling-from-wdtdcr-.patch
queue-6.18/sched_ext-enable-tick-for-finite-slices-on-nohz_full.patch
queue-6.18/cifs-make-retry-logic-in-read-write-path-consistent-with-other-paths.patch
queue-6.18/cpufreq-intel_pstate-refresh-cpuinfo.max_freq-when-a.patch
queue-6.18/ice-use-global-queue-index-in-tc-to-queue-offload.patch
queue-6.18/drm-msm-gem-fix-vm_bind-range-check.patch
queue-6.18/net-reject-a-negative-tcp-header-offset-in-qdisc_pkt.patch
queue-6.18/gpiolib-free-the-label-of-lines-released-after-their.patch
queue-6.18/net-sock_reuseport-check-program-type-on-the-migrati.patch
queue-6.18/spi-tegra210-quad-refactor-error-handling-into-helpe.patch
queue-6.18/ipvs-read-flags-and-seqs-in-master-atomically.patch
queue-6.18/memory-tegra-fix-device_node-leak-in-tegra186_mc_pro.patch
queue-6.18/hid-sensor-custom-register-enable-attribute-after-mi.patch
queue-6.18/phy-ti-pipe3-fix-eprobe_defer-handling-for-clock-res.patch
queue-6.18/gve-fix-race-between-stats-query-and-queue-reconfig.patch
queue-6.18/xprtrdma-serialize-unmap_sync-with-xprt_disconnect.patch
queue-6.18/eth-bnxt_en-restore-tx-coalescing-after-re-allocatin.patch
queue-6.18/irqchip-gic-v4-unwind-what-its_alloc_vcpu_irqs-alloc.patch
queue-6.18/alsa-pcm-fix-potential-abba-deadlock-at-snd_pcm_acti.patch
queue-6.18/drm-sched-ensure-stopped-entity-cannot-be-re-added-to-the-run-queue.patch
queue-6.18/ipv6-flush-exception-route-while-replacing-nexthop.patch
queue-6.18/mm-gup-limit-pagecache-folio-refcount-when-grabbing-.patch
queue-6.18/drm-xe-unwrap-sync-fences-before-adding-them-as-job-dependencies.patch
queue-6.18/bpf-disallow-interpreter-fallback-for-arena-related-.patch
queue-6.18/ext4-teach-ext4_meta_trans_blocks-about-number-of-al.patch
queue-6.18/net-bcm4908_enet-drop-a-tx-frame-whose-dma-mapping-f.patch
queue-6.18/bluetooth-btusb-fix-use-after-free-in-force_poll_syn.patch
queue-6.18/bluetooth-mgmt-fix-mesh-transmission-locking-and-lif.patch
queue-6.18/ipv6-calipso-fix-data-race-in-calipso_cache_add-buck.patch
queue-6.18/firmware-arm_scmi-unregister-notifier-on-enable-fail.patch
queue-6.18/scsi-ufs-sysfs-propagate-runtime-pm-resume-errors.patch
queue-6.18/cpufreq-intel_pstate-use-dedicated-lock-in-set_power.patch
queue-6.18/mm-vma-undo-userfaultfd-unmap-preparation-when-unmapping-fails.patch
queue-6.18/bpf-sockmap-hold-the-psock-of-the-work-in-sk_psock_b.patch
queue-6.18/mm-huge_memory-prevent-losing-pg_waiters-in-__split_folio_to_order.patch
queue-6.18/riscv-mm-fix-hotplug-page-table-destructor-handling.patch
queue-6.18/net-mlx5-e-switch-skip-vport-change-work-for-disable.patch
queue-6.18/mm-hugetlb-retry-the-pool-walk-when-the-zonelist-is-.patch
queue-6.18/net-systemport-accumulate-the-dim-packet-and-byte-co.patch
queue-6.18/net-systemport-restart-dim-from-the-default-profile-.patch
queue-6.18/landlock-fix-layer-composition-of-landlock_access_fs_refer.patch
queue-6.18/tools-gpio-hammer-accept-the-maximum-number-of-line-.patch
queue-6.18/mm-page_alloc-retry-alloc_contig_pages-when-the-zone.patch
queue-6.18/mm-memory_hotplug-fix-possible-race-in-scan_movable_.patch
queue-6.18/bpf-fail-loads-from-a-network-header-that-was-not-se.patch
queue-6.18/drm-i915-ptl-fix-typec-detection-for-edp-on-port-b.patch
queue-6.18/asoc-aw88166-fix-backup-restoring-the-re-value-inste.patch
queue-6.18/btrfs-send-fix-missing-hole-punching-during-incremen.patch
queue-6.18/iio-proximity-hx9023s-allocate-trigger-before-reques.patch
queue-6.18/8021q-use-rcu-for-egress-qos-mappings.patch
queue-6.18/firmware-arm_scmi-imx-validate-misc-control-response.patch
queue-6.18/dmaengine-rcar-dmac-add-missing-dma_descriptor_unmap.patch
queue-6.18/btrfs-zstd-fix-uaf-due-to-race-between-putting-works.patch
queue-6.18/gpio-mvebu-validate-ngpios-before-use.patch
queue-6.18/net-bcm4908_enet-release-the-tx-ring-on-stop.patch
queue-6.18/xsk-reject-tx-checksum-requests-that-overflow-skb-cs.patch
queue-6.18/asoc-fsl_asrc-fix-pair-ownership-on-repeated-or-fail.patch
queue-6.18/bluetooth-hci_sync-hold-hdev-lock-in-hci_schedule_ad.patch
queue-6.18/drm-amd-display-add-the-aux-backlight-minimum-once-o.patch
queue-6.18/nvmet-use-gfp_kernel-for-pr-allocations.patch
queue-6.18/mm-limit-pagecache-folio-refcount-when-mapping-pages.patch
queue-6.18/btrfs-fix-double-release-of-space-when-cloning-compr.patch
queue-6.18/net-pull-headers-in-qdisc_pkt_len_segs_init.patch
queue-6.18/net-do-not-run-out-of-frags-in-alloc_skb_with_frags.patch
queue-6.18/hid-intel-thc-hid-fix-regmap-dependency.patch
queue-6.18/bluetooth-msft-free-the-response-of-the-monitor-comm.patch
queue-6.18/dm-fix-use-after-free-when-dm_get_device-widens-the-.patch
queue-6.18/tcp-fix-negative-sk_forward_alloc-after-msg_zerocopy.patch
queue-6.18/asoc-fsl_asrc_m2m-allow-only-one-task-at-a-time-per-.patch
queue-6.18/bpf-save-irq-flags-on-the-stack-when-freeing-a-list-.patch
queue-6.18/keys-expand-key-datalen-quotalen-to-unsigned-int.patch
queue-6.18/perf-prevent-duplicate-sigtrap-task-work-enqueue.patch
queue-6.18/irqchip-gic-v4-clear-the-domain-and-fwnode-pointers-.patch
queue-6.18/ax25-leave-the-busy-state-when-the-application-reads.patch
queue-6.18/mm-page_alloc-use-existing-highatomic-reserves-on-th.patch
queue-6.18/drm-xe-xe3p_lpg-flush-shrinker-bo-cachelines-manually.patch
queue-6.18/net-dsa-b53-use-the-correct-override-register-2-gbps.patch
queue-6.18/wifi-rtw89-modify-active-scan-rule-for-6ghz-band.patch
queue-6.18/bpf-keep-the-mac-header-in-bpf_skb_change_tail.patch
queue-6.18/btrfs-wait-for-a-grace-period-before-freeing-a-new-d.patch
queue-6.18/w1-w1_therm-lock-the-list-of-slaves-for-the-bulk-rea.patch
queue-6.18/net-bcm4908_enet-order-the-tx-ring-index-accesses.patch
queue-6.18/usb-dwc3-always-deassert-xilinx-resets.patch
queue-6.18/drm-msm-gem-clear-nr_ops-in-lookup_ops-failure-path.patch
queue-6.18/bluetooth-mgmt-fix-use-after-free-in-mgmt_powering_d.patch
queue-6.18/s390-cert_store-fix-out-of-bounds-read-in-pr_dbf_vce.patch
queue-6.18/comedi-comedi_bond-fix-leak-of-opened-device-referen.patch
queue-6.18/btrfs-remove-devid-kobject-when-deleting-a-missing-d.patch
queue-6.18/jbd2-set-jbd2_loaded-under-j_state_lock.patch
queue-6.18/net-bcm4908_enet-fix-the-tx-ring-wrap.patch
queue-6.18/watchdog-rzv2h-use-pm_runtime_put_sync.patch
queue-6.18/mkiss-leave-the-escaped-state-on-any-byte-after-fesc.patch
queue-6.18/sched-core-do-not-touch-smt-siblings-that-have-not-j.patch
queue-6.18/mm-limit-pagecache-folio-refcount-when-splicing-into.patch
queue-6.18/gpiolib-fix-inverted-trace-values-in-gpiod_get_array.patch
queue-6.18/mm-page_alloc-don-t-increase-highatomic-reserve-afte.patch
queue-6.18/bluetooth-mgmt-fix-read_index_list-buffer-overflow.patch
queue-6.18/bpf-limit-reads-of-variables-of-the-kernel.patch
queue-6.18/ipvs-honor-the-overload-state-and-do-not-enter-it-fo.patch
queue-6.18/tg3-fix-heap-overflow-in-unbuffered-nvram-write-path.patch
queue-6.18/tools-gpio-return-success-after-monitoring-requested.patch
queue-6.18/net-dsa-b53-fix-mirror-port-encoding-on-bcm5325-and-.patch
queue-6.18/net-bcm4908_enet-unmap-the-buffer-of-a-dropped-rx-fr.patch
queue-6.18/drm-amd-display-saturate-refresh-rates-in-v1-v2-free.patch
queue-6.18/mm-page_isolation-do-not-take-slab-pages-for-free.patch
queue-6.18/fbcon-avoid-cancel_delayed_work_sync-in-atomic-context.patch
queue-6.18/xfrm-don-t-clobber-inner-headers-when-already-set.patch
queue-6.18/asoc-aw88399-fix-register-used-to-disable-i2s-tx.patch
queue-6.18/workqueue-skip-redundant-unbound-updates-during-cpu-.patch
queue-6.18/mm-page_isolation-introduce-page_is_unmovable.patch
queue-6.18/net-flush-skb_defer_nodes-in-dev_cpu_dead.patch
queue-6.18/irqchip-gic-v4-use-a-separate-lockdep-class-for-vpe-.patch
queue-6.18/gpio-keep-the-chip-reference-when-deferred-setup-fai.patch
queue-6.18/drm-i915-psr-clear-cff-state-on-flip-flush.patch
queue-6.18/btrfs-reject-refs-0-subvolume-without-dead-in-subvol.patch
queue-6.18/drm-syncobj-limit-the-number-of-handles-and-use-kvmalloc-for-user-sized-arrays.patch
queue-6.18/scsi-pm8001-offset-hardware-queue-index-for-msi-x-pr.patch
queue-6.18/usb-typec-ucsi-acpi-assume-ucsi-1.0-on-hp-zbook-8-g2.patch
queue-6.18/iio-proximity-remove-redundant-dev_err-dev_err_probe.patch
queue-6.18/eth-fbnic-skip-freed-tx-rings-in-fbnic_get_ts_stats.patch
queue-6.18/ovl-do-not-read-the-flags-of-a-put-upper-dentry-in-l.patch
queue-6.18/net-dsa-b53-fix-mirror-destination-and-source-state-.patch
queue-6.18/page_alloc-allow-migration-of-smaller-hugepages-duri.patch
queue-6.18/bpf-reject-kernel-threads-in-bpf_task_work_schedule.patch
queue-6.18/irqchip-gic-v3-select-have_arm_smccc_discovery-only-.patch
queue-6.18/ovl-follow-lower-to-lowerdata-redirects-from-any-low.patch
queue-6.18/asoc-fsl_asrc_m2m-fix-out-of-bounds-write-when-drain.patch
queue-6.18/mpls-add-seqcount-to-protect-the-platform_label-s-pa.patch
queue-6.18/gpio-davinci-use-controller-specific-mmio-for-binten.patch
queue-6.18/hid-intel-thc-hid-select-sgl_alloc.patch
queue-6.18/hid-nintendo-release-the-player-id-when-led-setup-fa.patch
queue-6.18/btrfs-downgrade-the-reflink-source-inode-lock-for-tr.patch
queue-6.18/phy-ti-pipe3-fix-clock-leaks-in-init-exit-error-path.patch
queue-6.18/hid-sensor-hub-remove-clients-before-stopping-hardwa.patch
queue-6.18/net-dsa-b53-initialize-the-jumbo-frame-size-register.patch
queue-6.18/net-qrtr-ns-keep-notifying-local-servers-after-a-fai.patch
queue-6.18/arm64-dts-st-add-psci-idle-state-to-stm32mp25-cpu-do.patch
queue-6.18/tools-bootconfig-close-only-opened-braces-in-compact.patch
queue-6.18/accel-rocket-fix-drm_mm-uaf-on-close-vs-in-flight-jo.patch
queue-6.18/x86-efi-disregard-the-initrd-and-memattr-config-tabl.patch
queue-6.18/maple_tree-update-internal-warning-and-bug_on-code.patch
queue-6.18/bpf-fix-reads-past-an-enum-in-prints-of-btf-data.patch
queue-6.18/ovl-fix-leak-of-lowerdata-redirect-on-ovl_get_inode-.patch
queue-6.18/net-marvell-prestera-disable-port-before-changing-it.patch
queue-6.18/ext4-fix-transaction-overflow-during-writeback.patch
queue-6.18/8021q-delete-cleared-egress-qos-mappings.patch
queue-6.18/iio-inv_sensors-fix-estimated-value-larger-than-inte.patch
queue-6.18/ksmbd-sign-the-last-response-of-a-compound-that-ends.patch
queue-6.18/bpf-add-the-symbol-of-a-prog-before-its-id.patch
queue-6.18/s390-cert_store-fix-max_vcxe_length-output-in-pr_dbf.patch
queue-6.18/eth-fbnic-skip-disabled-tx-rings-when-setting-the-qu.patch
queue-6.18/vdso-math64-use-optimizer_hide_var-in-__iter_div_u64.patch
queue-6.18/gpiolib-don-t-overwrite-the-entire-flags-field-in-gp.patch
queue-6.18/bluetooth-hci_sync-lock-the-lookup-in-hci_disable_ex.patch
queue-6.18/drm-msm-fix-a-lock-leak-in-msm_ioctl_gem_info_set_me.patch
queue-6.18/dmaengine-rcar-dmac-fix-pm-usage-counter-imbalance.patch
queue-6.18/drm-vc4-rebuild-the-v3d-interrupt-mask-on-every-power-transition.patch
queue-6.18/bpf-sockmap-clear-the-redirect-target-after-the-stre.patch
queue-6.18/sched_ext-fix-ops.enqueue-dispatch-calls-before-ops..patch
queue-6.18/bpf-check-the-attach-type-when-a-cgroup-link-gets-an.patch
queue-6.18/riscv-convert-pgtable_l4-l5_enabled-to-inline-function.patch
queue-6.18/bpf-don-t-skip-other-information-if-xlated_prog_insn.patch
queue-6.18/iio-common-fix-spelling-mistakes-in-comments.patch
queue-6.18/ksmbd-refuse-to-read-a-handle-that-is-not-open-for-r.patch
queue-6.18/drm-amd-display-don-t-warn-about-vendor-infoframe-for-non-infoframe-sinks.patch
queue-6.18/phy-ti-pipe3-fix-ignored-clock-enable-return-value-i.patch
queue-6.18/net-clear-skb-mac_len-in-skb_unset_mac_header.patch
queue-6.18/cpufreq-force-passing-target-frequency-to-driver-dur.patch
queue-6.18/bluetooth-msft-only-enable-the-advertisement-filter-.patch
queue-6.18/s390-cert_store-fix-potential-use-after-free-caused-.patch
queue-6.18/iio-temperature-hid-sensor-temperature-use-per-insta.patch
queue-6.18/bpf-zero-bpf_list_head-in-copies-of-map-values.patch
queue-6.18/efi-tpm-allocate-the-event-log-from-efi-loader-data-.patch
queue-6.18/cpufreq-avoid-redundant-target-calls-for-unchanged-l.patch
queue-6.18/watchdog-rz-discard-pm_runtime_put-return-values.patch
queue-6.18/bluetooth-msft-record-the-filter-state-on-command-di.patch
queue-6.18/firmware-smccc-provide-stubs-for-have_arm_smccc_disc.patch
queue-6.18/hid-vivaldi-extract-feature-report-value-directly-in.patch
queue-6.18/bluetooth-hci_core-take-req_sync-lock-in-hci_power_o.patch
queue-6.18/bpf-do-not-trust-the-neighbour-of-tp_btf-neigh_creat.patch
queue-6.18/mm-page_alloc-retry-allocations-that-raced-with-a-zo.patch
queue-6.18/drm-msm-gem-decrement-loop-idx-if-handle-lookup-fail.patch
queue-6.18/mm-kasan-detect-double-free-involving-kfree_rcu_sheaf.patch
queue-6.18/gpio-mvebu-fix-sleeping-while-atomic-in-mvebu_gpio_l.patch
queue-6.18/tun-complete-the-zerocopy-buffer-of-packets-consumed.patch
queue-6.18/bpf-refuse-mmap-of-a-part-of-an-arena.patch
queue-6.18/btrfs-abort-transaction-on-failure-to-update-inode-a.patch
queue-6.18/drm-imagination-set-scheduler-timeout-period-higher-.patch
queue-6.18/futex-fix-private-hash-use-after-free-on-resize.patch
queue-6.18/bluetooth-hci_event-validate-sent-command-length-in-.patch
queue-6.18/ring-buffer-do-not-check-si_mem_available-before-deferred-init-completes.patch
queue-6.18/ipv4-fix-conntrack-defrag-forwarding-after-ip_frag_r.patch
queue-6.18/sctp-validate-cookie-auth-state-before-use.patch
queue-6.18/drm-xe-don-t-abort-the-shrinker-walk-on-ebusy.patch
queue-6.18/s390-cert_store-fix-keyring-refcount-handling-in-get.patch
queue-6.18/scsi-ufs-mediatek-restore-the-m-phy-power-state-when.patch
queue-6.18/scsi-ch-remove-the-minor-from-ch_index_idr-after-dev.patch
queue-6.18/asoc-sof-control-reject-out-of-range-enum-values.patch
queue-6.18/bpf-require-cap_perfmon-to-read-pinned-maps-with-spe.patch
queue-6.18/net-dsa-felix-fix-null-pointer-dereference-in-felix_.patch
queue-6.18/hid-sensor-hub-synchronize-callback-removal-with-raw.patch
queue-6.18/riscv-mm-reserve-the-dtb-before-scanning-reserved-memory.patch
queue-6.18/usb-gadget-f_hid-fix-report_list-entries-leak.patch
queue-6.18/bluetooth-hci_core-hold-hdev-lock-when-removing-adve.patch
queue-6.18/alsa-usb-audio-ignore-trailing-whitespace-in-quirk_f.patch
queue-6.18/bluetooth-smp-don-t-create-the-br-edr-channel-while-.patch
queue-6.18/arm64-suspend-only-track-cpuidle-context-for-idle-ta.patch
queue-6.18/ipv6-remove-fib6_exception_bucket_flushed.patch
queue-6.18/firmware-arm_scmi-update-arm_scmi_have_transport-rat.patch
queue-6.18/netrom-clear-the-choke-flag-on-frames-sent-again.patch
queue-6.18/net-init-shinfo-gso_segs-from-qdisc_pkt_len_init.patch
queue-6.18/firmware-arm_scmi-free-mailbox-state-on-mapping-fail.patch
queue-6.18/fuse-set-dentry-epoch-before-making-the-dentry-visible.patch
queue-6.18/ksmbd-skip-metadata-only-opens-in-sharing-checks.patch
queue-6.18/net-wait-for-in-flight-device-unregistrations-before.patch
queue-6.18/iio-inv_sensors-prevent-timestamps-going-back-in-tim.patch
queue-6.18/memory-tegra-shut-down-tegra210-emc-timers-before-te.patch
queue-6.18/arm64-dts-st-add-psci-idle-state-to-stm32mp23-cpu-do.patch
queue-6.18/mm-rejig-pageblock-mask-definitions.patch
queue-6.18/s390-cert_store-validate-hash-length-in-check_certif.patch
queue-6.18/dma-swiotlb-round-restricted-dma-pool-size-down-to-io_tlb_segsize.patch
queue-6.18/s390-cert_store-fix-error-handling-of-get_user_sessi.patch
queue-6.18/bluetooth-smp-serialize-link-key-updates-from-smp_no.patch
queue-6.18/btrfs-fix-blocking-allocation-for-nowait-encoded-rea.patch
queue-6.18/ovl-do-not-check-the-deferred-lowerdata-redirect-on-.patch
queue-6.18/net-dsa-tag_brcm-fix-link-local-detection-with-a-pre.patch
queue-6.18/tracing-fprobe-do-not-let-kasan-check-the-stackn-rea.patch
queue-6.18/hid-vivaldi-avoid-redundant-feature-report-reads-per.patch
queue-6.18/dma-pool-fix-page-leak-in-atomic_pool_expand-cleanup.patch
queue-6.18/gve-block-invalid-ring-sizes-when-device-options-are.patch
queue-6.18/fbnic-wait-for-in-flight-ptp-timestamps-before-treat.patch
queue-6.18/x86-rust-use-zindirect-branch-cs-prefix-for-retpolin.patch
queue-6.18/rose-acknowledge-delivered-data-before-resetting-a-c.patch
queue-6.18/cpufreq-intel_pstate-use-mutex-guard-for-driver-lock.patch
queue-6.18/bpf-do-not-fill-jited-line-info-for-a-hidden-subprog.patch
queue-6.18/s390-cert_store-allocate-keyring-with-link-restricti.patch
queue-6.18/ovl-bump-the-impure-dir-version-when-linking-a-file-.patch
queue-6.18/btrfs-fix-race-between-concurrent-sync-direct-io-wri.patch
queue-6.18/hid-letsketch-skip-string-descriptors-the-firmware-d.patch
queue-6.18/bluetooth-l2cap-only-accept-le-responses-to-outstand.patch
queue-6.18/ipv6-remove-ipv6_addrform.patch
queue-6.18/btrfs-fix-delayed-inode-count-leak-after-failure-to-.patch
queue-6.18/btrfs-fiemap-deal-with-inline-extent-in-fiemap_find_.patch
queue-6.18/bpf-require-cap_perfmon-for-dumps-of-xlated-insns.patch
queue-6.18/netrom-bound-the-resequencing-queue-while-we-are-bus.patch
queue-6.18/perf-fix-sigtrap-for-software-events.patch
queue-6.18/ftrace-fix-lost-recursion-records-in-ftrace_record_r.patch
queue-6.18/cgroup-cpuset-correctly-set-isolated_cpus-when-switc.patch
queue-6.18/nvme-tcp-consume-tls-records-without-application-dat.patch
queue-6.18/bpf-do-not-allow-bpf_d_path-by-an-id-of-another-btf.patch
queue-6.18/drm-gem-dma-support-dedicated-dma-device-for-allocat.patch
queue-6.18/hwmon-nct6775-fix-target-temp-and-tolerance-for-nct6106-6116-6126.patch
queue-6.18/net-bcmgenet-keep-dim-from-getting-stuck-after-close.patch
queue-6.18/bluetooth-hci_debugfs-fix-racy-toggling-of-debugfs-c.patch
queue-6.18/asoc-qcom-audioreach-use-a-32-bit-container-for-s24_le-pcm.patch
queue-6.18/reset-spacemit-fix-the-rcpu2-pwm-reset-registers.patch
queue-6.18/btrfs-fix-incorrect-task-accounting-on-error-during-.patch
queue-6.18/iio-humidity-hid-sensor-humidity-use-per-instance-ca.patch
queue-6.18/tg3-don-t-fail-probe-if-31-bit-coherent-dma-mask-is-.patch
queue-6.18/accel-rocket-put-iommu-domain-on-bo-creation-failure.patch
queue-6.18/cpufreq-fix-updates-of-cached-resolved-frequency-and.patch
queue-6.18/cxgb4-allocate-the-full-ethtool-filter-location-arra.patch
queue-6.18/usb-dwc3-xilinx-re-assert-resets-on-zynqmp-init-erro.patch
queue-6.18/userfaultfd-clear-uffd-state-in-child-ptes-if-uffd-is-released-during-fork.patch
queue-6.18/net-sched-codel-bound-the-dropping-loop-per-dequeue-.patch
queue-6.18/hid-sensor-custom-fix-state-lifetime-during-removal.patch
queue-6.18/bpf-clear-family-and-port-of-a-short-address-for-cgr.patch
queue-6.18/drm-display-bridge-connector-attach-the-encoder-to-t.patch
queue-6.18/net-mlx5e-release-fib-event-work-flows-before-droppi.patch
queue-6.18/usb-dwc3-xilinx-unwind-zynqmp-platform-init-on-probe.patch
queue-6.18/drm-ast-handle-framebuffer-from-dma-buf.patch
queue-6.18/scsi-target-iscsi-reject-invalid-size-extended-cdb-a.patch
queue-6.18/smb-client-don-t-write-back-through-o_direct-handles.patch
queue-6.18/net-dpaa2-eth-fix-objtool-warning-and-logic-bug.patch
queue-6.18/dma-pool-release-cma-pages-on-atomic_pool_expand-error-path.patch
queue-6.18/smb-client-fix-busy-dentry-on-unmount-from-persistent-handle-reopen.patch
queue-6.18/ovl-refactor-ovl_lookup.patch
queue-6.18/acpi-pm-avoid-initializing-power-management-for-abse.patch
queue-6.18/btrfs-send-fix-invalid-access-to-inline-extents-in-c.patch
queue-6.18/ipv6-mcast-do-not-pass-uninitialized-bytes-to-dev_mc.patch
queue-6.18/usb-cdns3-report-endpoint-reset-timeout.patch
queue-6.18/drm-msm-gem-disallow-nr_bos-for-vm_bind-contexts.patch
queue-6.18/scsi-ufs-core-introduce-function-ufshcd_query_attr_qword.patch
queue-6.18/phy-ti-pipe3-fix-clock-resource-leak-on-probe-errors.patch
queue-6.18/usb-gadget-f_hid-fix-race-between-userspace-report-u.patch
queue-6.18/mm-page_alloc-remove-the-zone_spans_pfn-check-from-g.patch
queue-6.18/cgroup-rstat-disable-preemption-in-css_rstat_updated.patch
queue-6.18/nvme-tcp-move-the-tls-record-read-loop-into-a-helper.patch
queue-6.18/revert-drm-rockchip-dw_hdmi_qp-remove-now-redundant-.patch
queue-6.18/btrfs-pre-flush-reflink-source-before-taking-inode-l.patch
queue-6.18/drm-i915-tc-add-separate-intel_tc_phy_port_to_tc-for-tc-ddi-phy-ports.patch
queue-6.18/drm-i915-dsb-realign-gosub-only-for-qw-slots-6-and-7.patch
queue-6.18/direct-io-remove-iocb_nowait-support.patch
queue-6.18/net-bcmasp-avoid-refcount-drain-on-probe.patch
queue-6.18/s390-cert_store-fix-cs_keyring-reference-leak-in-fil.patch
queue-6.18/drm-amd-display-keep-freesync-flip-timing-across-plane-resets.patch
queue-6.18/phy-ingenic-fix-unbalanced-regulator-disable-in-exit.patch
queue-6.18/arm64-suspend-rely-on-daif-helpers-to-handle-pmr.patch
queue-6.18/hid-magicmouse-disable-the-multitouch-work-on-remova.patch
queue-6.18/rust_binder-push-br_transaction_complete-before-br_f.patch
queue-6.18/tun-flush-uc-and-mc-addresses-in-tunsetlink.patch
queue-6.18/keys-keyctl_pkey-replace-bug-with-return-eopnotsupp.patch
queue-6.18/revert-mm-hugetlb_vmemmap-fix-incorrect-vmemmap-rest.patch
