Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2C1606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:06:33 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54F9910FE41;
	Tue, 15 Dec 2026 12:06:33 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F0F110FE46;
 Tue, 15 Dec 2026 12:06:32 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Add_KUnit_tests_for_CPER_?=
 =?utf-8?q?GUID_mappings_=28rev4=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 15 Dec 2026 12:06:32 -0000
Message-ID: <179733639212.740.18245343640772900119@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261215083235.2577669-3-mallesh.koujalagi@intel.com>
In-Reply-To: <20261215083235.2577669-3-mallesh.koujalagi@intel.com>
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

Series: Add KUnit tests for CPER GUID mappings (rev4)
URL   : https://patchwork.freedesktop.org/series/178476/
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
commit e66e02438f69ee211f3d2996e20ae4194ddb6218
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Date:   Tue Dec 15 14:02:37 2026 +0530

    drm/xe/cper: Add KUnit tests for CPER GUID mappings
    
    Verify that CRI PCI IDs and CPER GUID entries remain
    in sync and detect stale mappings.
    
    Cc: Badal Nilawar <badal.nilawar@intel.com>
    Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
    Reviewed-by: Badal Nilawar <badal.nilawar@intel.com>
+ /mt/dim checkpatch 2adb902e67553993bad547b974bdb8c868554055 drm-intel
e66e02438f69 drm/xe/cper: Add KUnit tests for CPER GUID mappings
-:14: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#14: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 83 lines checked


