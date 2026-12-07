Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEC7606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:03:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7040810EA19;
	Mon,  7 Dec 2026 22:03:52 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87DCD10EA19;
 Mon,  7 Dec 2026 22:03:51 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/ddi=5Fmgr=3A_Add?=
 =?utf-8?q?_support_for_dynamic_DDI_allocation_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Imre Deak" <imre.deak@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 07 Dec 2026 22:03:51 -0000
Message-ID: <179668103155.15.7589501608792469263@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261207192418.1584765-1-imre.deak@intel.com>
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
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

Series: drm/i915/ddi_mgr: Add support for dynamic DDI allocation (rev2)
URL   : https://patchwork.freedesktop.org/series/179738/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
25040e3654c74c4727bd167bb14eb5499593d6b0
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 5a9e35579fc5a050b533226345b61a112d4700dd
Author: Imre Deak <imre.deak@intel.com>
Date:   Mon Dec 7 21:24:15 2026 +0200

    drm/i915/ddi_mgr: Enable dynamic DDI allocation at load
    
    Initialize and enable the DDI manager before GMBUS and output setup so
    legacy DDI allocations and HPD source mappings are ready when adapters
    and encoders are created. Reconfigure the DDI assignments and encoder
    mappings during system resume.
    
    For now, this enables only static legacy DDI allocation. Legacy DDIs are
    inherited from BIOS or allocated only during driver loading and system
    resume, and these assignments remain unchanged during runtime. Runtime
    reallocation support will be added in a follow-up series.
    
    Signed-off-by: Imre Deak <imre.deak@intel.com>
+ /mt/dim checkpatch 220da6819243d2b8ab0d4fc422258234e65ad804 drm-intel
96cadd127ce5 drm/i915/dp: Allow rebuilding the source rate list
7ecc6f052a25 drm/i915/hotplug: Set detector enable bits without a clear mask
78619463f898 drm/i915/nvl+: Add support for remapping logical HPD pins to HW pins
-:62: CHECK:BRACES: braces {} should be used on all arms of this statement
#62: FILE: drivers/gpu/drm/i915/display/intel_hotplug_irq.c:157:
+	if (DISPLAY_VER(display) >= 35) {
[...]
+	} else if (DISPLAY_VER(display) >= 14)
[...]
 	else if (DISPLAY_VER(display) >= 11)
[...]

-:78: CHECK:BRACES: braces {} should be used on all arms of this statement
#78: FILE: drivers/gpu/drm/i915/display/intel_hotplug_irq.c:183:
+	if (DISPLAY_VER(display) >= 35) {
[...]
+	} else if (INTEL_PCH_TYPE(display) >= PCH_MTL)
[...]
 	else if (INTEL_PCH_TYPE(display) >= PCH_DG1)
[...]

-:119: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#119: FILE: drivers/gpu/drm/i915/display/intel_hotplug_irq.c:232:
+	if (drm_WARN_ON(display->drm, pch_hw_pin != HPD_NONE &&
+				      !is_xelpdp_pica_hpd_pin(pch_hw_pin)))

-:135: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#135: FILE: drivers/gpu/drm/i915/display/intel_hotplug_irq.c:612:
+static void xe3plpd_tc_hpd_pins(struct intel_display *display,
+			      u32 *pin_mask, u32 *long_mask,

-:169: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#169: FILE: drivers/gpu/drm/i915/display/intel_hotplug_irq.c:660:
+			xe3plpd_tc_hpd_pins(display, &pin_mask, &long_mask,
+					   tc_hotplug_trigger, dig_hotplug_reg);

total: 0 errors, 0 warnings, 5 checks, 204 lines checked
1d16a56410eb drm/xe/display: Distinguish failed system suspend recovery
9cb60822e095 drm/i915/gmbus: Extract a helper for Type-C DDC pin mapping
5844900cc5f3 drm/i915/ddi_mgr: Add support for dynamic DDI allocation
-:72: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#72: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 962 lines checked
3838e52ca13d drm/i915/hdmi: Add a proxy DDC/I2C adapter for DDI pool connectors
6b3c3a821f1a drm/i915/hdmi: Handle DDI mgr pool DDC proxies in GMBUS force-bit debugfs entry
2118fcd9cd4c drm/i915/ddi_mgr: Register encoders with dynamic DDI support
cf069dc3649f drm/i915/ddi_mgr: Keep AUX access consistent with DDI pool routes
5223341737fa drm/i915/ddi_mgr: Verify and restore DDI allocations after runtime resume
37ee5be1ffa9 drm/i915/ddi_mgr: Handle DDI pool system suspend and resume
5a9e35579fc5 drm/i915/ddi_mgr: Enable dynamic DDI allocation at load


