Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39176606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:23:32 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04A061132B3;
	Fri, 11 Dec 2026 10:23:32 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B7FC10E732;
 Fri, 11 Dec 2026 10:23:31 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/vf=3A_Add_support_?=
 =?utf-8?q?for_LMEM_page_offlining?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Lukasz Laguna" <lukasz.laguna@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 10:23:31 -0000
Message-ID: <179698461117.7616.5047616368570600801@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
In-Reply-To: <20261211101318.3556727-1-lukasz.laguna@intel.com>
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

Series: drm/xe/vf: Add support for LMEM page offlining
URL   : https://patchwork.freedesktop.org/series/181239/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
c593932d3e7102ad0c425e48a633ca82ece28500
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 09e5d23dc11de057b0a9b8632ebf8b1ad18f25a7
Author: Lukasz Laguna <lukasz.laguna@intel.com>
Date:   Fri Dec 11 11:12:38 2026 +0100

    drm/xe/vf: Report page retirement status to the PF
    
    At init, the VF reserves the bad pages received from the PF, but the PF
    never learns which of them could not be reserved.
    
    Add a helper to send VF2PF_PAGE_OFFLINE_DONE and use it after the query
    to report each page that failed to be retired. Pages that were reserved
    are not reported, as the PF treats them as retired unless told otherwise.
    
    Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
+ /mt/dim checkpatch 6f57dc4672655eb32af8e6da37785b847a4ed0be drm-intel
290595637121 drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action definitions
-:111: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_RESPONSE_MSG_n_DATAn>
#111: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:260:
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn

total: 0 errors, 0 warnings, 1 checks, 98 lines checked
920bed018085 drm/xe/vf: Make VF/PF ABI version check public
178ad43f818b drm/xe/vf: Query and reserve bad LMEM pages at init
-:30: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#30: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 172 lines checked
e79537bf6255 drm/xe/abi: Add PF2VF_OFFLINE_PAGE relay action definitions
-:82: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_REQUEST_MSG_n_DATAn>
#82: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:317:
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn

total: 0 errors, 0 warnings, 1 checks, 92 lines checked
3a4feed57198 drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE
-:114: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#114: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 174 lines checked
64798de525a2 drm/xe/abi: Add VF2PF_PAGE_OFFLINE_DONE relay action definitions
-:77: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_EVENT_MSG_n_DATAn>
#77: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:370:
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn

total: 0 errors, 0 warnings, 1 checks, 68 lines checked
09e5d23dc11d drm/xe/vf: Report page retirement status to the PF


