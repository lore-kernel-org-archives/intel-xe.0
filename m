Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AE1606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 00:52:41 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9332B10E358;
	Fri,  4 Dec 2026 00:52:41 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1BDA10E358;
 Fri,  4 Dec 2026 00:52:40 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Work_around_52-bit_limita?=
 =?utf-8?q?tion_in_CRI_media_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 04 Dec 2026 00:52:40 -0000
Message-ID: <179634556065.38518.11012678786292676503@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203232859.321380-4-stuart.summers@intel.com>
In-Reply-To: <20261203232859.321380-4-stuart.summers@intel.com>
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

Series: Work around 52-bit limitation in CRI media (rev2)
URL   : https://patchwork.freedesktop.org/series/180461/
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
commit 6ccfab152ec785c373aac6c2c0e873c438f6e5da
Author: Stuart Summers <stuart.summers@intel.com>
Date:   Thu Dec 3 23:29:00 2026 +0000

    drm/xe: Work around media 52-bit limitation on CRI
    
    CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
    above 46 bits this shows up as ATS translation errors and a media
    GuC load failure.
    
    The workaround for this is broken into a couple of parts:
    1) Media is now disabled by default on CRI.
    2) When media is enabled, implement certain workarounds to
       ensure compute performance remains optimal and media accesses
       do not result in the above mentioned translation errors.
    
    The first part of the workaround means for the customers who are
    not interested in using media, they can retain the full 52-bit GPA
    range for a broader PCIe installation without worrying about any
    specific limitation to support the media workloads on this device.
    
    Additionally, to ensure power is not consumed by media in this
    configuration, a new interfaces is added between the KMD and the GFSP
    firmware to bring media down into a low power state.
    
    The second part of the workaround again is broken down into a few
    parts:
    1) The whole device is restricted to 46-bit GPA.
    2) Disable address translation in the media block alone to allow
       faster translation for compute workloads with PCIe level address
       translation enabled while ensuring host accesses beyond 46-bits
       (e.g. coming from another 52-bit supporting device) are still
       limited to 46-bits for the CRI media.
    
    Media needs every device DMA address to stay within 46 bits. With the
    IOMMU translating device DMA that is guaranteed by the IOVA allocator
    honoring the clamped mask. Without it, DMA addresses are host physical
    addresses, so media stays enabled only when the architectural host
    physical address limit fits in 46 bits (e.g. x86-64 with 4-level
    paging). Beyond that the host can hand out an address media cannot
    reach, so disable media.
    
    In order to disable address translation for media, a certain register
    programming which is not accessible from the host must be engaged. To
    facilitate this, an additional new interface is added between the KMD
    and the GFSP firmware to do this programming.
    
    Media disable persists until a secondary bus reset, so it is only sent
    at probe. Address translation disable is lost on power loss, so it is
    sent again on resume from D3cold and system suspend.
    
    HSDES: 14028632488
    
    Signed-off-by: Stuart Summers <stuart.summers@intel.com>
    Assisted-by: LLM
+ /mt/dim checkpatch f9b8124c80c95744f0510148991dab1a3befffab drm-intel
72f3a0566495 drm/xe: Add enable_media module parameter
-:21: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#21: 
Assisted-by: LLM

-:21: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#21: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 129 lines checked
6ccfab152ec7 drm/xe: Work around media 52-bit limitation on CRI
-:54: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#54: 
Assisted-by: LLM

-:54: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#54: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 390 lines checked


