Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF6B606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:49:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 361AD10EC8F;
	Fri,  4 Dec 2026 19:49:44 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C67A10EC8F;
 Fri,  4 Dec 2026 19:49:43 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Add_support_for_WCL_GSC_F?=
 =?utf-8?q?W?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 04 Dec 2026 19:49:43 -0000
Message-ID: <179641378311.44035.6824523604328020629@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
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

Series: Add support for WCL GSC FW
URL   : https://patchwork.freedesktop.org/series/180559/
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
commit e7e6c2489423dddcb0ead48109fb81de409e9018
Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Date:   Fri Dec 4 19:35:03 2026 +0000

    drm/xe/gsc: define GSC for WCL
    
    The WCL GSC has the same compatibility version as the PTL one. The PTL
    GSC works on WCL, but not the other way around, so the new define is
    restricted to the WCL subplatform while the old one is left working on
    all PTL and derivatives.
    
    Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
    Cc: Julia Filipchuk <julia.filipchuk@intel.com>
+ /mt/dim checkpatch bb7c2c8fa680e572b25c5cf2631c3c1896d5121c drm-intel
a8cd3465e6d4 drm/xe/pxp: Fix PTL GSC version check for PXP support
6eb597391eb9 drm/xe: Define WCL as a PTL subplatform
85528267dae1 drm/xe/uc: Add FW file fallback support
20e1e946aaef drm/xe/uc: mark HuC and GSC as only available on the media GT
0827cdbc8a54 drm/xe/uc: Support fetching different FW files per-subplatform
-:49: WARNING:LONG_LINE: line length of 105 exceeds 100 columns
#49: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:152:
+	fw_def(NOVALAKE_P,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\

-:50: WARNING:LONG_LINE: line length of 105 exceeds 100 columns
#50: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:153:
+	fw_def(NOVALAKE_S,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\

-:51: WARNING:LONG_LINE: line length of 105 exceeds 100 columns
#51: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:154:
+	fw_def(PANTHERLAKE,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	ptl,	105, 1, 0))	\

-:52: WARNING:LONG_LINE: line length of 105 exceeds 100 columns
#52: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:155:
+	fw_def(LUNARLAKE,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	lnl,	104, 1, 0))	\

total: 0 errors, 4 warnings, 0 checks, 67 lines checked
e7e6c2489423 drm/xe/gsc: define GSC for WCL
-:23: WARNING:LONG_LINE: line length of 105 exceeds 100 columns
#23: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:154:
+	fw_def(PANTHERLAKE,	SUBPLATFORM_WILDCATLAKE, major_ver(xe,	gsc,	wcl,	105, 1, 0))	\

total: 0 errors, 1 warnings, 0 checks, 7 lines checked


