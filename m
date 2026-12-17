Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03342606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 02:44:18 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE91210E32D;
	Thu, 17 Dec 2026 02:44:17 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF48D10E2A1;
 Thu, 17 Dec 2026 02:44:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Only_disable_mu?=
 =?utf-8?q?lti-queue_in_GuC_if_the_hardware_supports_it?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Shuicheng Lin" <shuicheng.lin@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 02:44:16 -0000
Message-ID: <179747545697.16609.26663937629514072@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217020257.3915094-2-shuicheng.lin@intel.com>
In-Reply-To: <20261217020257.3915094-2-shuicheng.lin@intel.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/xe: Only disable multi-queue in GuC if the hardware supports it
URL   : https://patchwork.freedesktop.org/series/181913/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
f56d643d727e9ff0d3bb67916b2e0ac33290c04c
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit d28000de85ed46bf68d49fdbda6a1ffa29315791
Author: Shuicheng Lin <shuicheng.lin@intel.com>
Date:   Wed Dec 16 18:02:54 2026 -0800

    drm/xe: Only disable multi-queue in GuC if the hardware supports it
    
    When multi-queue is disabled via configfs, the multi-queue disable
    feature KLV is sent to every primary GT. Only GuC builds for multi-queue
    capable hardware know this KLV. Other builds without the "ignore
    unsupported KLV" behaviour (e.g. NVL-S) reject it and the load fails:
    
      xe 0000:00:02.0: [drm] Tile0: GT0: Using GuC firmware from xe/nvl_guc_70.bin version 70.83.0
      xe 0000:00:02.0: [drm] *ERROR* SIGID=104 (-EINVAL) Tile0: GT0: GUC: Load failed, GUC_STATUS=0x80007534, time = 10ms, freq = 3100MHz (req 3100MHz)
      xe 0000:00:02.0: [drm] *ERROR* Tile0: GT0: load failed: status: Reset = 0, BootROM = 0x1A, UKernel = 0x75, MIA = 0x00, Auth = 0x02
      xe 0000:00:02.0: [drm] *ERROR* Tile0: GT0: illegal workaround KLV data
      xe 0000:00:02.0: [drm] *ERROR* SIGID=101 FATAL (-EINVAL) PROBE: driver loading failed for device 'd740'
    
    Commit 9b15a94a0d44 ("drm/xe/guc: Don't send the multi-queue disable KLV
    to the media GT") only skipped the media GT, but the primary GT on NVL-S
    has the same problem.
    
    The KLV must only be sent if the hardware supports multi-queue, but that
    information is lost because disabling multi-queue clears
    multi_queue_engine_class_mask. Keep the mask as the hardware capability
    and track the disabled state in a separate flag, which
    xe_gt_supports_multi_queue() and xe_gt_has_multi_queue() check. Only tell
    the GuC, via the KLV or GUC_CTL_DISABLE_MULTI_QUEUE, if multi-queue is
    supported but disabled. This also covers the media GT, so drop the main
    GT check.
    
    Fixes: 73c5a253068e ("drm/xe/configfs: Add enable_multi_queue attribute")
    Suggested-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
    Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
    Cc: Matthew Brost <matthew.brost@intel.com>
    Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
+ /mt/dim checkpatch 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e drm-intel
d28000de85ed drm/xe: Only disable multi-queue in GuC if the hardware supports it
-:15: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#15: 
  xe 0000:00:02.0: [drm] Tile0: GT0: Using GuC firmware from xe/nvl_guc_70.bin version 70.83.0

total: 0 errors, 1 warnings, 0 checks, 116 lines checked


