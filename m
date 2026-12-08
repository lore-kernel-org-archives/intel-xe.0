Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063B3606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:15:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF39A10F8F1;
	Tue,  8 Dec 2026 10:15:43 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 215A310F8F1;
 Tue,  8 Dec 2026 10:15:43 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Add_support_for_VGPU_prof?=
 =?utf-8?q?iles_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 08 Dec 2026 10:15:43 -0000
Message-ID: <179672494313.2733.15121430785636578962@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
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

Series: Add support for VGPU profiles (rev2)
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
commit efc6d208dcac93ef8637241bfee1e4b5b61e9250
Author: Piotr Piórkowski <piotr.piorkowski@intel.com>
Date:   Tue Dec 8 11:07:15 2026 +0100

    drm/xe/kunit: Test VGPU profiles import
    
    The VGPU profiles blob is an ABI between the driver and the tools
    generating it. Add tests for its decoding and validation: the blob
    format version, concatenated blobs, unknown, duplicated and missing
    KLVs, zero values, filtering by the PCI device ID, the all or nothing
    import, replacing and deleting profiles, and the limits of the blob
    and profiles.
    
    v2: - check that profiles over the max_vfs limit are still validated
        - check that too long description is rejected (Sashiko)
    
    Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
    Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
+ /mt/dim checkpatch 4facfa2aafd88f63ccce935155178fe247d44e18 drm-intel
f0d64b31b930 drm/xe/pf: Introduce VGPU Profile
-:55: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#55: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 359 lines checked
c9cc4e862bdb drm/xe/pf: Show VGPU profiles details in debugfs
3dd52bcf8f7f drm/xe/pf: Add new provisioning mode
a89504613cc8 drm/xe/pf: Enumerate provisioning modes
ad62aba9aca2 drm/xe/pf: Provision VFs using VGPU profile
0f221ce973d3 drm/xe/pf: Reconfigure VFs using VGPU profile
0a4b2ff206f0 drm/xe/pf: Define VGPU profile KLVs
3aeb5ba7e711 drm/xe/guc: Update KLV helpers with driver KLVs
7f4cd9e84a18 drm/xe/pf: Prepare to import VGPU Profiles
-:50: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#50: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 767 lines checked
937bc3bf6eef drm/xe/pf: Import VGPU profiles using debugfs
7ef3603ac715 drm/xe/pf: Allow to select VGPU profile using debugfs
efc6d208dcac drm/xe/kunit: Test VGPU profiles import
-:23: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#23: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 975 lines checked


