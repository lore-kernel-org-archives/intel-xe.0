Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C280606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:56:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50DBA10EA0E;
	Mon, 21 Dec 2026 20:56:52 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 726FB10EA0E;
 Mon, 21 Dec 2026 20:56:51 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/vf=3A_Add_support_?=
 =?utf-8?q?for_LMEM_page_offlining_=28rev4=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Lukasz Laguna" <lukasz.laguna@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 21 Dec 2026 20:56:51 -0000
Message-ID: <179788661146.45738.7682525991426023932@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
In-Reply-To: <20261221201453.691515-1-lukasz.laguna@intel.com>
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

Series: drm/xe/vf: Add support for LMEM page offlining (rev4)
URL   : https://patchwork.freedesktop.org/series/181239/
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
commit eadea1899832f8d558186243e64c50a5b8cc3229
Author: Lukasz Laguna <lukasz.laguna@intel.com>
Date:   Mon Dec 21 21:14:49 2026 +0100

    drm/xe/vf: Report page retirement status to the PF
    
    At init, the VF reserves the bad pages received from the PF, but the PF
    never learns which of them could not be reserved.
    
    Add a helper to send VF2PF_PAGE_OFFLINE_DONE and use it after the query
    to report each page that failed to be retired. Pages that were reserved
    are not reported, as the PF treats them as retired unless told otherwise.
    
    Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
    Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
+ /mt/dim checkpatch d635e5a2278a3c03a745716df20ca389c7e04f6d drm-intel
5bc664e19a55 drm/xe: Update reset logs in VRAM page offlining
0b00f844f261 drm/xe/vf: Make VF/PF ABI version check public
ef5697f51c9a drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay action definitions
-:107: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_REQUEST_MSG_n_DATAn>
#107: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:252:
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START	GUC_HXG_REQUEST_MSG_n_DATAn

-:116: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_RESPONSE_MSG_n_DATAn>
#116: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:261:
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn

total: 0 errors, 0 warnings, 2 checks, 99 lines checked
91060488e11a drm/xe/vf: Query and reserve bad LMEM pages at init
-:37: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#37: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 180 lines checked
dad37553ea75 drm/xe/vf: Document that page offlining configfs is ignored
18973f9bbb03 drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action definitions
-:100: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_REQUEST_MSG_n_DATAn>
#100: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:331:
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn

total: 0 errors, 0 warnings, 1 checks, 106 lines checked
3b0a96f6381c drm/xe/guc: Stop the relay worker on device teardown
e6220091f5b2 drm/xe: Add helper to restore an offlined VRAM page
55feaba99717 drm/xe/guc: Reserve relay pool element for PF requests on VF
8af54d83e7a3 drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE
-:160: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#160: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 210 lines checked
13b48e75c564 drm/xe/guc: Don't reply to failed relay events
5f0099553c17 drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE relay action definitions
-:77: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_EVENT_MSG_n_DATAn>
#77: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:379:
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn

total: 0 errors, 0 warnings, 1 checks, 63 lines checked
eadea1899832 drm/xe/vf: Report page retirement status to the PF


