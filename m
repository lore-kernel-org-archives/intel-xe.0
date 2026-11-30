Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44B0606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 18:54:04 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7816710E286;
	Mon, 30 Nov 2026 18:54:04 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF1A710F3A5;
 Mon, 30 Nov 2026 18:54:02 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/pm=3A_update_the_p?=
 =?utf-8?q?latforms_supported_for_PM_PME?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Vinod Govindapillai" <vinod.govindapillai@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 18:54:02 -0000
Message-ID: <179606484297.13028.16155749139901931219@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130182502.208782-1-vinod.govindapillai@intel.com>
In-Reply-To: <20261130182502.208782-1-vinod.govindapillai@intel.com>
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

Series: drm/xe/pm: update the platforms supported for PM PME
URL   : https://patchwork.freedesktop.org/series/180096/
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
commit c279863e7b249dff042665e55f0fe6c730143304
Author: Vinod Govindapillai <vinod.govindapillai@intel.com>
Date:   Mon Nov 30 20:25:02 2026 +0200

    drm/xe/pm: update the platforms supported for PM PME
    
    PM PME is supported from NVL-S onwards as per the power management
    capabilities regiter's platform support information. At the same
    time DGFX versions are excluded from the list. So update the flag
    which tracks PM PME support based on this.
    
    Bspec: 52979, 68970
    Fixes: 41dae8ac5a3e ("drm/xe/pm: introduce PM PME support")
    Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
+ /mt/dim checkpatch b9f17908b1458a943b5a0aa88ca7cc48b0670a8b drm-intel
c279863e7b24 drm/xe/pm: update the platforms supported for PM PME
-:24: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'xe' - possible side-effects?
#24: FILE: drivers/gpu/drm/xe/xe_pm.c:81:
+#define HAS_PM_PME_SUPPORT(xe) (GRAPHICS_VERx100(xe) >= 3004 && !IS_DGFX(xe))

total: 0 errors, 0 warnings, 1 checks, 8 lines checked


