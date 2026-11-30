Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88879606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:57:26 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 531C110E036;
	Mon, 30 Nov 2026 15:57:26 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D4DB10E036;
 Mon, 30 Nov 2026 15:57:25 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Add_KUnit_tests_for_CPER_?=
 =?utf-8?q?GUID_mappings_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 15:57:25 -0000
Message-ID: <179605424557.12169.15033091338303243627@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
In-Reply-To: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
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

Series: Add KUnit tests for CPER GUID mappings (rev2)
URL   : https://patchwork.freedesktop.org/series/178476/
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
commit d0e938413eaef5dbcea172c436cbdb01a95754e3
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Date:   Mon Nov 30 19:38:20 2026 +0530

    drm/xe/cper: Add PCI ID to GUID mapping verification in KUnit
    
    Add expected UUIDv5 mappings to verify each PCI ID maps to its
    correct GUID.
    
    Cc: Badal Nilawar <badal.nilawar@intel.com>
    Cc: Matt Roper <matthew.d.roper@intel.com>
    Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
+ /mt/dim checkpatch d7def2993d10ef6072c642ec354d264bb44a9cdc drm-intel
3c0bff1330e4 drm/xe/cper: Add KUnit tests for CPER GUID mappings
-:25: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#25: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 90 lines checked
9f47cdbe28c4 drm/xe/cper: Add KUnit tests for GUID uniqueness
473db4aceb50 drm/xe/cper: Validate platform GUIDs in KUnit tests
d0e938413eae drm/xe/cper: Add PCI ID to GUID mapping verification in KUnit


