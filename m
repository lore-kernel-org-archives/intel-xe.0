Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17206606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 18:17:08 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D742810E609;
	Mon,  7 Dec 2026 18:17:07 +0000 (UTC)
Received: from 04efc21d0ff1 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4649C10E099;
 Mon,  7 Dec 2026 18:17:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Add_support_for_VGPU_prof?=
 =?utf-8?q?iles?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 07 Dec 2026 18:17:06 -0000
Message-ID: <179666742628.5818.6813634527020740349@04efc21d0ff1>
X-Patchwork-Hint: ignore
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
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

Series: Add support for VGPU profiles
URL   : https://patchwork.freedesktop.org/series/180694/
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
commit e8a74871b3e1d00329e0d9da5186659456186272
Author: Piotr Piórkowski <piotr.piorkowski@intel.com>
Date:   Mon Dec 7 11:46:26 2026 +0100

    drm/xe/kunit: Test VGPU profiles import
    
    The VGPU profiles blob is an ABI between the driver and the tools
    generating it. Add tests for its decoding and validation: the blob
    format version, concatenated blobs, unknown, duplicated and missing
    KLVs, zero values, filtering by the PCI device ID, the all or nothing
    import, replacing and deleting profiles, and the limits of the blob
    and profiles.
    
    Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
    Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
+ /mt/dim checkpatch dd2cfcc353048721e0151cb3ed0165d2256761af drm-intel
a01f7391ed3e drm/xe/pf: Introduce VGPU Profile
-:55: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#55: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 359 lines checked
376c963e7002 drm/xe/pf: Show VGPU profiles details in debugfs
cbec858e8b6b drm/xe/pf: Add new provisioning mode
9cb141cb07a2 drm/xe/pf: Enumerate provisioning modes
47a7962e3720 drm/xe/pf: Provision VFs using VGPU profile
f2b861f17765 drm/xe/pf: Reconfigure VFs using VGPU profile
8ab2743f10ed drm/xe/pf: Define VGPU profile KLVs
6e670035648d drm/xe/guc: Update KLV helpers with driver KLVs
8c4e87f28368 drm/xe/pf: Prepare to import VGPU Profiles
-:47: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#47: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 768 lines checked
e0d998cbb1e9 drm/xe/pf: Import VGPU profiles using debugfs
4371a7d8967f drm/xe/pf: Allow to select VGPU profile using debugfs
e8a74871b3e1 drm/xe/kunit: Test VGPU profiles import
-:20: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#20: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 967 lines checked


