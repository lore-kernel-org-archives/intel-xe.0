Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FA4606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:34:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E4C210E8F1;
	Sun,  6 Dec 2026 10:34:16 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FE3C10E842;
 Sun,  6 Dec 2026 10:34:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Report_and_reti?=
 =?utf-8?q?re_bad_VRAM_pages_in_VF_LMEM?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Sun, 06 Dec 2026 10:34:16 -0000
Message-ID: <179655325612.49539.13517564823495568488@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
In-Reply-To: <20261206102648.274371-8-tejas.upadhyay@intel.com>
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

Series: drm/xe: Report and retire bad VRAM pages in VF LMEM
URL   : https://patchwork.freedesktop.org/series/180617/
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
commit 22e908b3681d25f2497d0a2a2adb566cfa5417e7
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>
Date:   Sun Dec 6 15:56:52 2026 +0530

    drm/xe/pf: Notify VFs about new bad pages in their LMEM
    
    VF2PF_QUERY_BAD_PAGES only lets a VF learn about bad pages when it
    initializes. A page that goes bad while the VF is running stays in use
    by the VF until its next probe, reset or FLR.
    
    Push newly recorded bad pages to the owning VF with PF2VF_OFFLINE_PAGE
    from a worker, outside of the RAS path, and record the immediate status
    the VF replies with. Only VFs that negotiated ABI 1.1 are notified;
    others pick the page up from VF2PF_QUERY_BAD_PAGES on their next init.
    
    Also handle VF2PF_PAGE_OFFLINE_DONE, sent by the VF once a page it had
    reported as pending is finally retired or failed, which requires the PF
    to dispatch relay events coming from VFs.
    
    The status reported by the VF is used for telemetry only; the PF takes
    no policy decision based on it, as the VF is not trusted.
    
    Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
+ /mt/dim checkpatch e50a5597f3aee40fba54992c50cb27c9508e44fe drm-intel
89b5a84b3dc5 drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action definitions
-:9: WARNING:COMMIT_MESSAGE: Missing commit description - Add an appropriate one

-:94: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_RESPONSE_MSG_n_DATAn>
#94: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:255:
+#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn

-:99: ERROR:MISSING_SIGN_OFF: Missing Signed-off-by: line(s)

total: 1 errors, 1 warnings, 1 checks, 87 lines checked
49b9e575f04e drm/xe/abi: Bump GuC Relay VF/PF ABI version to 1.1
-:8: WARNING:COMMIT_MESSAGE: Missing commit description - Add an appropriate one

-:28: ERROR:MISSING_SIGN_OFF: Missing Signed-off-by: line(s)

total: 1 errors, 1 warnings, 0 checks, 16 lines checked
7840feb1960f drm/xe/abi: Add PF2VF_OFFLINE_PAGE and VF2PF_PAGE_OFFLINE_DONE relay actions
-:93: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_EVENT_MSG_n_DATAn>
#93: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:315:
+#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn

-:141: CHECK:CAMELCASE: Avoid CamelCase: <GUC_HXG_REQUEST_MSG_n_DATAn>
#141: FILE: drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h:363:
+#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn

total: 0 errors, 0 warnings, 2 checks, 122 lines checked
8cae00d22f83 drm/xe/pf: Track bad pages in VF LMEM
-:20: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#20: 
Expose the recorded pages through xe_gt_sriov_pf_config_query_lmem_bad_pages()

-:61: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#61: 
new file mode 100644

total: 0 errors, 2 warnings, 0 checks, 422 lines checked
bb8111a03bf3 drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
-:8: WARNING:COMMIT_MESSAGE: Missing commit description - Add an appropriate one

-:84: ERROR:MISSING_SIGN_OFF: Missing Signed-off-by: line(s)

total: 1 errors, 1 warnings, 0 checks, 71 lines checked
22e908b3681d drm/xe/pf: Notify VFs about new bad pages in their LMEM


