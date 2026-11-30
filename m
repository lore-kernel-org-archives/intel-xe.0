Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963EB606A32C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 23:07:55 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5995C10E34D;
	Mon, 30 Nov 2026 23:07:55 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 049B310E34D;
 Mon, 30 Nov 2026 23:07:55 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Set_up_for_debug_configfs?=
 =?utf-8?q?_group_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 23:07:55 -0000
Message-ID: <179608007501.14101.9638123063608106528@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130225655.402159-10-stuart.summers@intel.com>
In-Reply-To: <20261130225655.402159-10-stuart.summers@intel.com>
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

Series: Set up for debug configfs group (rev2)
URL   : https://patchwork.freedesktop.org/series/178440/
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
commit 492c5b187df5b8e29266e49e2698eb7a5dfcf12e
Author: Stuart Summers <stuart.summers@intel.com>
Date:   Mon Nov 30 22:57:03 2026 +0000

    drm/xe: Add a new debug focused configfs group
    
    Add the skeleton code for a new debug specific configfs group.
    Just add the structure for now. Actual debug content will be
    added in a subsequent patch.
    
    Signed-off-by: Stuart Summers <stuart.summers@intel.com>
    Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
+ /mt/dim checkpatch b1dba423f4b9cff12b57116be25b4fcf182943ec drm-intel
afc7145df6e1 drm/xe: Guard configfs attribute reads in getters
cf665bb9ca69 drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()
9650de509c28 drm/xe/configfs: Copy wa_bb out under the configfs lock
2a3eb23601b7 drm/xe: Invert vram_page_offline configfs attribute
f821a8b9ab09 drm/xe: Make survivability_mode configfs attribute a bitmap
7ac5f1f43521 drm/xe: Sort xe_config_device fields
-:1325: WARNING:LINE_SPACING: Missing a blank line after declarations
#1325: FILE: drivers/gpu/drm/xe/xe_configfs.c:937:
+	struct xe_config_group_device *dev = to_xe_config_group_device(item);
+	char *buf __free(kfree) = kstrdup(page, GFP_KERNEL);

-:2112: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'attr_' - possible side-effects?
#2112: FILE: drivers/gpu/drm/xe/xe_configfs.c:1553:
+#define PRI_CUSTOM_ATTR(fmt_, attr_) do { \
+		if (dev->config.attr_ != device_defaults.attr_) \
+			pci_info(pdev, "configfs: " __stringify(attr_) " = " fmt_ "\n", \
+				 dev->config.attr_); \
+	} while (0)

-:2112: CHECK:MACRO_ARG_PRECEDENCE: Macro argument 'attr_' may be better as '(attr_)' to avoid precedence issues
#2112: FILE: drivers/gpu/drm/xe/xe_configfs.c:1553:
+#define PRI_CUSTOM_ATTR(fmt_, attr_) do { \
+		if (dev->config.attr_ != device_defaults.attr_) \
+			pci_info(pdev, "configfs: " __stringify(attr_) " = " fmt_ "\n", \
+				 dev->config.attr_); \
+	} while (0)

total: 0 errors, 1 warnings, 2 checks, 2155 lines checked
cd39f42a0399 drm/xe: Split out configfs data structures
-:101: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#101: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 126 lines checked
492c5b187df5 drm/xe: Add a new debug focused configfs group
-:51: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#51: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 62 lines checked


