Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DC0606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 23:11:15 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9665E10E640;
	Wed, 23 Dec 2026 23:11:15 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A65F310E640;
 Wed, 23 Dec 2026 23:11:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Add_support_for_WCL_GSC_F?=
 =?utf-8?q?W_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 23 Dec 2026 23:11:14 -0000
Message-ID: <179806747467.55525.16634363729780968043@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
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

Series: Add support for WCL GSC FW (rev3)
URL   : https://patchwork.freedesktop.org/series/180559/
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
commit 2b9b8d00cdee9a6f331e84b4500556b3a3f30eef
Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Date:   Wed Dec 23 23:03:52 2026 +0000

    drm/xe/gsc: define GSC for WCL
    
    The WCL GSC has the same compatibility version as the PTL one. The PTL
    GSC works on WCL, but not the other way around, so the new define is
    restricted to the WCL subplatform while the old one is left working on
    all PTL and derivatives.
    
    Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
    Cc: Julia Filipchuk <julia.filipchuk@intel.com>
+ /mt/dim checkpatch 0b89fc9f83f8fadce1bf8f4211239ef280d39a68 drm-intel
c8d0060c4e6b drm/xe/pxp: Fix PTL GSC version check for PXP support
dbf4b03e6d23 drm/xe: Define WCL as a PTL subplatform
c7288560a3c1 drm/xe/uc: Add FW file fallback support
23ea98be36b6 drm/xe/uc: mark GSC as only available on the media GT
6e027ca19a8f drm/xe/uc: Drop gsc uc name from definition table
-:42: WARNING:MACRO_ARG_UNUSED: Argument 'a' is not used in function-like macro
#42: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:165:
+#define fw_filename_gsc(dir_, shortname_, a, b, c)				\
+	MAKE_FW_PATH(dir_, gsc, shortname_, "_" __stringify(b))

-:42: WARNING:MACRO_ARG_UNUSED: Argument 'c' is not used in function-like macro
#42: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:165:
+#define fw_filename_gsc(dir_, shortname_, a, b, c)				\
+	MAKE_FW_PATH(dir_, gsc, shortname_, "_" __stringify(b))

-:53: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'a' - possible side-effects?
#53: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:177:
+#define uc_fw_entry_gsc(dir_, shortname_, a, b, c)				\
+	{ fw_filename_gsc(dir_, shortname_, a, b, c),				\
 	  a, b, c }

-:53: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'b' - possible side-effects?
#53: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:177:
+#define uc_fw_entry_gsc(dir_, shortname_, a, b, c)				\
+	{ fw_filename_gsc(dir_, shortname_, a, b, c),				\
 	  a, b, c }

-:53: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'c' - possible side-effects?
#53: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:177:
+#define uc_fw_entry_gsc(dir_, shortname_, a, b, c)				\
+	{ fw_filename_gsc(dir_, shortname_, a, b, c),				\
 	  a, b, c }

total: 0 errors, 2 warnings, 3 checks, 36 lines checked
dfac8fad1b72 drm/xe/uc: Support fetching different FW files per-subplatform
-:63: WARNING:MACRO_ARG_UNUSED: Argument 'platform__' is not used in function-like macro
#63: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:184:
+#define XE_UC_MODULE_FIRMWARE(platform__, gt_type_or_subplat__, fw_filename)	\
 	MODULE_FIRMWARE(fw_filename);

-:63: WARNING:MACRO_ARG_UNUSED: Argument 'gt_type_or_subplat__' is not used in function-like macro
#63: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:184:
+#define XE_UC_MODULE_FIRMWARE(platform__, gt_type_or_subplat__, fw_filename)	\
 	MODULE_FIRMWARE(fw_filename);

-:63: WARNING:TRAILING_SEMICOLON: macros should not use a trailing semicolon
#63: FILE: drivers/gpu/drm/xe/xe_uc_fw.c:184:
+#define XE_UC_MODULE_FIRMWARE(platform__, gt_type_or_subplat__, fw_filename)	\
 	MODULE_FIRMWARE(fw_filename);

total: 0 errors, 3 warnings, 0 checks, 74 lines checked
2b9b8d00cdee drm/xe/gsc: define GSC for WCL


