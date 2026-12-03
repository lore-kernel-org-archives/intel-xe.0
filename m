Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB29606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jmh1HFP4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DB5F10E0A6;
	Thu,  3 Dec 2026 06:46:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC65410E0A6
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 06:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796280398; x=1827816398;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=/skU4CIxZ3Mnttl2gSb1DLBSCDM10+0DAc86Kux4Kqg=;
 b=Jmh1HFP43886aO3cFGbS2Sgt2WrBW68kZ3QwX9nFjyAPGRIao281SuX9
 BIGarbUySr6EAlf/Ffl5+jTpci4vZaqLwJ7VKBv8soSEI9JMhvidcYHUZ
 ViOHwiuJWMnE2b7gDKqmvWyroHfs2ARxqEIY57FyKhAfqtMak6Cf4LOcK
 39WroU7hrpn6yeArXVc6gE6CQ+m5qB0oewlx1oqximQ6lcizp6puD8TZc
 XoDXMBhPCvjA5KpyBGJRVfr9Oyr2dnPv64VZQNW86cb6xpcz4TOEdPoRj
 CWYgXSjcEVoCP24B/+9MNj5j4GkBBH149saTGvMlgsW0RaXWed3prwpzs Q==;
X-CSE-ConnectionGUID: 73zf2P3PTKKEFTFDvQhvug==
X-CSE-MsgGUID: wOvM2sinQDyKYeqqZf+1UA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5240545"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5240545"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:46:38 -0800
X-CSE-ConnectionGUID: T+3tB13HSXC9NtnVa20Gug==
X-CSE-MsgGUID: vgITgTKNSVaHa61DBqkLTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13556378"
Received: from nitin-super-server.iind.intel.com ([10.190.238.72])
 by orviesa004.jf.intel.com with ESMTP; 02 Dec 2026 22:46:36 -0800
From: Nitin Gote <nitin.r.gote@intel.com>
To: tejas.upadhyay@intel.com,
	intel-xe@lists.freedesktop.org
Cc: Nitin Gote <nitin.r.gote@intel.com>, Jani Nikula <jani.nikula@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
Subject: [PATCH] drm/xe: Register display as the last step of probe
Date: Thu,  3 Dec 2026 12:57:18 +0530
Message-ID: <20261203072717.4064277-2-nitin.r.gote@intel.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_display_register() adds the audio component, after which
snd_hda_intel may bind to it from another thread while
xe_device_probe() is still running. component_bind() opens a devres
group on the xe PCI device around the bind, so any devm resource xe
registers in that window becomes part of the group. It is then
released when snd_hda_intel is unloaded, while xe is still bound.

This can free the SR-IOV PF sysfs kobject, and the next unbind in
igt@core_hotunplug@unbind-rebind hits a use-after-free:

  Oops: general protection fault, probably for non-canonical address
        0x6b6b6b6b6b6b6b9b
  RIP: 0010:kernfs_root+0x3e/0x1b0
   sysfs_remove_link+0x19/0x50
   action_rm_device_link+0x15/0x20 [xe]
   devm_action_release+0x16/0x30
   devres_release_all+0x96/0xd0

Register display last, after all devm resources are set up, as i915
already does, and unregister it first on remove.

v2:
 - Add comment explaining why xe_display_register() must stay last (Tejas)

v3: Rebase

Fixes: 44e694958b95 ("drm/xe/display: Implement display support")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9463
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
---
 drivers/gpu/drm/xe/xe_device.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 485bc71b155c..6f0833dc492a 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1094,19 +1094,17 @@ int xe_device_probe(struct xe_device *xe)
 	for_each_gt(gt, xe, id)
 		xe_gt_sanitize_freq(gt);
 
-	xe_display_register(xe);
-
 	err = xe_oa_register(xe);
 	if (err)
-		goto err_unregister_display;
+		goto err_unregister_drm;
 
 	err = xe_pmu_register(&xe->pmu);
 	if (err)
-		goto err_unregister_display;
+		goto err_unregister_drm;
 
 	err = xe_device_sysfs_init(xe);
 	if (err)
-		goto err_unregister_display;
+		goto err_unregister_drm;
 
 	xe_vsec_init(xe);
 
@@ -1130,14 +1128,16 @@ int xe_device_probe(struct xe_device *xe)
 	if (err)
 		goto err_unregister_hwmon;
 
+	/* Keep last: audio component bind would capture concurrent devm resources */
+	xe_display_register(xe);
+
 	return 0;
 
 err_unregister_hwmon:
 	xe_hwmon_unregister(xe);
 err_unregister_vsec:
 	xe_vsec_remove(xe);
-err_unregister_display:
-	xe_display_unregister(xe);
+err_unregister_drm:
 	drm_dev_unplug(&xe->drm);
 	xe_device_force_wake_stop(xe);
 
@@ -1146,9 +1146,9 @@ int xe_device_probe(struct xe_device *xe)
 
 void xe_device_remove(struct xe_device *xe)
 {
+	xe_display_unregister(xe);
 	xe_hwmon_unregister(xe);
 	xe_vsec_remove(xe);
-	xe_display_unregister(xe);
 
 	drm_dev_unplug(&xe->drm);
 	xe_device_force_wake_stop(xe);
-- 
2.50.1

