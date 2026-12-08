Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489C7606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:03:04 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D38610FA7D;
	Tue,  8 Dec 2026 14:03:04 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5802E10FA7D;
 Tue,  8 Dec 2026 14:03:02 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_GPU_clflush_for?=
 =?utf-8?q?_non-coherent_access_=28squashed=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 08 Dec 2026 14:03:02 -0000
Message-ID: <179673858235.4286.16619995874465605833@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208135432.43958-1-thomas.hellstrom@linux.intel.com>
In-Reply-To: <20261208135432.43958-1-thomas.hellstrom@linux.intel.com>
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

Series: drm/xe: GPU clflush for non-coherent access (squashed)
URL   : https://patchwork.freedesktop.org/series/180798/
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
commit 9bcffc8145950a3a9e57bd5f57ede7f29258d3bc
Author: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Date:   Tue Dec 8 14:54:32 2026 +0100

    drm/xe: GPU clflush for non-coherent access (squashed)
    
    Squash of:
      drm/xe/migrate: Add a GPU clflush using the copy engine
      drm/xe: GPU clflush imported dma-bufs before non-coherent access
      drm/xe: Flush CPU-cleared pages of WB bos before display scanout
    
    Developed with the help of the GitHub Copilot CLI (Claude Opus 5.5) AI coding assistant.
+ /mt/dim checkpatch 3766e356c25023e9c18826cc2008f39377748964 drm-intel
9bcffc814595 drm/xe: GPU clflush for non-coherent access (squashed)
-:11: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#11: 
Developed with the help of the GitHub Copilot CLI (Claude Opus 5.5) AI coding assistant.

-:1305: ERROR:MISSING_SIGN_OFF: Missing Signed-off-by: line(s)

total: 1 errors, 1 warnings, 0 checks, 1198 lines checked


