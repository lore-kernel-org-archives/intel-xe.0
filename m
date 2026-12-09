Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DD9606A68E
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:48:03 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 221FA10E89F;
	Wed,  9 Dec 2026 22:48:03 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45A2710E89F;
 Wed,  9 Dec 2026 22:48:02 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Add_query_for_t?=
 =?utf-8?q?he_applied_workarounds?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 22:48:02 -0000
Message-ID: <179685648227.4041.9313981651921042932@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
In-Reply-To: <cover.1796855765.git.rodrigo.vivi@intel.com>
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

Series: drm/xe: Add query for the applied workarounds
URL   : https://patchwork.freedesktop.org/series/181057/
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
commit 11e3e1769317f9acb4488e861bbc26e08555f750
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>
Date:   Wed Dec 9 17:40:08 2026 -0500

    drm/xe/tests: Check the workaround names
    
    The workarounds query takes the ids from the workaround names. Fail on
    names that are not ids and are not in a short list of known exceptions,
    so a workaround doesn't go missing from the query by mistake.
    
    Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
+ /mt/dim checkpatch 04d06b37890b6a0d5bd6f77c84c9d6b30c1c99d0 drm-intel
2ed00b966c1f drm/xe: Track active whitelist entries
-:34: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#34: FILE: drivers/gpu/drm/xe/xe_reg_whitelist.c:46:
+const struct xe_rtp_table_sr register_whitelist = XE_RTP_TABLE_SR(

total: 0 errors, 0 warnings, 1 checks, 84 lines checked
48b72444df44 drm/xe: Add query for the applied workarounds
11e3e1769317 drm/xe/tests: Check the workaround names
-:92: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#92: FILE: drivers/gpu/drm/xe/xe_wa.c:316:
+VISIBLE_IF_KUNIT const struct xe_rtp_table_sr engine_was = XE_RTP_TABLE_SR(

-:103: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#103: FILE: drivers/gpu/drm/xe/xe_wa.c:628:
+VISIBLE_IF_KUNIT const struct xe_rtp_table_sr lrc_was = XE_RTP_TABLE_SR(

total: 0 errors, 0 warnings, 2 checks, 98 lines checked


