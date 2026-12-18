Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46422606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 21:55:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0772510E176;
	Fri, 18 Dec 2026 21:55:42 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08E9610E176;
 Fri, 18 Dec 2026 21:55:41 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Work_around_52-bit_limita?=
 =?utf-8?q?tion_in_CRI_media?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 18 Dec 2026 21:55:41 -0000
Message-ID: <179763094103.33553.9340594482079200095@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218214701.316110-6-stuart.summers@intel.com>
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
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

Series: Work around 52-bit limitation in CRI media
URL   : https://patchwork.freedesktop.org/series/182226/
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
commit b4283e57fcdb49c007c04694c313ad1eb398bdc1
Author: Stuart Summers <stuart.summers@intel.com>
Date:   Fri Dec 18 21:47:05 2026 +0000

    PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
    
    PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
    with no IOVA allocation or dma_capable() check. A client with a DMA mask
    narrower than the provider's BAR bus address is handed an address it cannot
    reach, and silently truncates it.
    
    Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the address width
    requested.
    
    Signed-off-by: Stuart Summers <stuart.summers@intel.com>
+ /mt/dim checkpatch ae46fdec204ce81db4b9900f782c320dbf833162 drm-intel
558a79093418 drm/xe: Only set up media interrupts on the primary GT when media exists
bd8de5cc9d80 drm/xe: Clear xe_tt->sg when unmapping a dma-buf in xe_bo_move_dmabuf()
b3f8fd2ad442 drm/xe: Work around media 52-bit limitation on CRI
b4283e57fcdb PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
-:11: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#11: 
Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the address width

total: 0 errors, 1 warnings, 0 checks, 35 lines checked


