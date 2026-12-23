Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45467606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 12:13:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C30689EFF;
	Wed, 23 Dec 2026 12:13:22 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C10489EFF;
 Wed, 23 Dec 2026 12:13:20 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/pf=3A_Add_support_?=
 =?utf-8?q?for_VF_LMEM_page_offlining_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 23 Dec 2026 12:13:20 -0000
Message-ID: <179802800043.54112.7285856933670927357@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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

Series: drm/xe/pf: Add support for VF LMEM page offlining (rev2)
URL   : https://patchwork.freedesktop.org/series/182337/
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
commit 8c98490c2125c8d1d691f75c291ce764a4d075a2
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>
Date:   Wed Dec 23 16:49:17 2026 +0530

    drm/xe/pf: Include VF-owned bad pages in the retired VRAM pages
    
    The drm-ras retired pages node and the vram_bad_pages debugfs file only
    list the pages offlined or queued by the PF VRAM managers. Bad pages in
    VF LMEM are tracked separately by the PF, which never reserves them while
    the VF LMEM is provisioned, so they are missing.
    
    Add xe_gt_sriov_pf_bad_pages_walk() to walk the bad pages tracked for
    the VFs on a tile, with their device address and the last known
    retirement status, and use it on the PF to append these pages to both,
    in the same PAGE_SIZE units as the pages offlined by the PF. The records
    are protected by the PF master mutex, so the walk is done after the VRAM
    manager locks are dropped.
    
    Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
+ /mt/dim checkpatch 0b89fc9f83f8fadce1bf8f4211239ef280d39a68 drm-intel
41806c7cd6b6 drm/xe: Update reset logs in VRAM page offlining
bc17dbe0fb7f drm/xe/vf: Make VF/PF ABI version check public
54d70e813b27 drm/xe/vf: Document that page offlining configfs is ignored
685e829d4df0 drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay action definitions
-:103: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_REQUEST_MSG_n_DATAn>
#103: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:252:
+#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START	GUC_HXG_REQUEST_MSG_n_DATAn

-:112: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_RESPONSE_MSG_n_DATAn>
#112: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:261:
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn

total: 0 errors, 0 warnings, 2 checks, 99 lines checked
e928ad7dbc90 drm/xe/vf: Query and reserve bad LMEM pages at init
-:33: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#33: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 186 lines checked
ab6f28581cb6 drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action definitions
-:111: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_REQUEST_MSG_n_DATAn>
#111: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:334:
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn

total: 0 errors, 0 warnings, 1 checks, 115 lines checked
aa12eb372edd drm/xe/guc: Stop the relay worker on device teardown
390071819aa6 drm/xe: Add helper to restore an offlined VRAM page
122afd937f62 drm/xe/guc: Reserve relay pool element for PF requests on VF
12fca8c84a7d drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE
-:176: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#176: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 224 lines checked
5baa63278fd4 drm/xe/guc: Don't reply to failed relay events
693965c2e535 drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE relay action definitions
-:77: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_EVENT_MSG_n_DATAn>
#77: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:382:
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn

total: 0 errors, 0 warnings, 1 checks, 63 lines checked
f6aa22406740 drm/xe/vf: Report page retirement status to the PF
14cec72480bb drm/xe/pf: Track bad pages in VF LMEM
-:88: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#88: 
new file mode 100644

total: 0 errors, 1 warnings, 0 checks, 538 lines checked
867b66818d17 drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
4e5a3f8c9480 drm/xe/pf: Notify VFs about new bad pages in their LMEM
b4ccd92f9f48 drm/xe/guc: Tell whether a relay message to a VF was sent
55012e95afcf drm/xe/pf: Restore decayed soft-offlined pages in VF LMEM
8c98490c2125 drm/xe/pf: Include VF-owned bad pages in the retired VRAM pages


