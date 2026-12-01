Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09E8606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 20:16:07 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7F9510FCBE;
	Tue,  1 Dec 2026 20:16:07 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 720E010FCAF;
 Tue,  1 Dec 2026 20:16:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/de=3A_Nuke_uncor?=
 =?utf-8?q?e_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ville Syrjala" <ville.syrjala@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 01 Dec 2026 20:16:06 -0000
Message-ID: <179615616646.20669.17661013037302192420@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
In-Reply-To: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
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

Series: drm/i915/de: Nuke uncore (rev2)
URL   : https://patchwork.freedesktop.org/series/179800/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 63df4cd6d6e62ef65f3bed54834505c823de2afb
Author: Ville Syrjälä <ville.syrjala@linux.intel.com>
Date:   Tue Dec 1 21:27:37 2026 +0200

    drm/i915/de: Document intel_de_write8()'s usage restrictions
    
    intel_de_read8() has a comment explaining the WARN and why the
    function doesn't need to do anything exotic beyond the raw
    readb(). Add a similar comment to intel_de_write8().
    
    Reviewed-by: Jani Nikula <jani.nikula@intel.com>
    Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
+ /mt/dim checkpatch f41e77417fa4877273fbd673b967e0571e1421c6 drm-intel
c60ece2acbbe drm/i915/de: Move the register tracepoint to display
-:121: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#121: FILE: drivers/gpu/drm/i915/display/intel_display_trace.h:963:
+TRACE_EVENT(intel_reg_rw,
+	TP_PROTO(bool write, intel_reg_t reg, u32 val, int len),

-:125: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#125: FILE: drivers/gpu/drm/i915/display/intel_display_trace.h:967:
+	TP_STRUCT__entry(

-:132: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#132: FILE: drivers/gpu/drm/i915/display/intel_display_trace.h:974:
+	TP_fast_assign(

-:140: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#140: FILE: drivers/gpu/drm/i915/display/intel_display_trace.h:982:
+	TP_printk("%s reg=0x%x, len=%d, val=0x%x",
+		__entry->write ? "write" : "read",

total: 0 errors, 0 warnings, 4 checks, 93 lines checked
08583913fbc9 drm/i915/de: Pimp the intel_reg_rw tracepoint printf format
c5b3a4d7c289 drm/i915/de: Convert intel_de_read_fw() into a vfunc
7aecbdebfdf8 drm/i915/de: Use raw readl()/writel()/etc for register access in display
5a21d92c1622 drm/i915/de: Add intel_parent_mmio_regs() interface
4e31ac4209a1 drm/xe: Nuke the compat uncore stuff
-:20: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#20: 
deleted file mode 100644

total: 0 errors, 1 warnings, 0 checks, 20 lines checked
63df4cd6d6e6 drm/i915/de: Document intel_de_write8()'s usage restrictions


