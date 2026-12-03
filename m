Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48710606A332
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 08:52:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AFFB10E4B8;
	Thu,  3 Dec 2026 08:52:57 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9059D10E4B8;
 Thu,  3 Dec 2026 08:52:55 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/display=3A_Leave?=
 =?utf-8?q?_the_PSR_frame_change_to_the_joiner_primary_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mika Kahola" <mika.kahola@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 08:52:55 -0000
Message-ID: <179628797558.32496.6559672960373169363@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203084518.179927-1-mika.kahola@intel.com>
In-Reply-To: <20261203084518.179927-1-mika.kahola@intel.com>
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

Series: drm/i915/display: Leave the PSR frame change to the joiner primary (rev2)
URL   : https://patchwork.freedesktop.org/series/179885/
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
commit f62e6f6052fdf45225489ed245f0b47e9f5948f4
Author: Mika Kahola <mika.kahola@intel.com>
Date:   Thu Dec 3 08:45:18 2026 +0000

    drm/i915/display: Leave the PSR frame change to the joiner primary
    
    With PSR2 on joined pipes the secondary's DSB also sends the trans push
    and polls the PSR2 status of the primary's transcoder. The poll gets no
    response and the DSB times out:
    
     [CRTC:354:pipe B] DSB 0 response timeout
     [CRTC:354:pipe B] DSB 0 timed out waiting for idle (current head=0x140, head=0x0, tail=0x180)
    
    Both are per transcoder and the primary already does them. Skip them
    on the secondary. Do it in intel_vrr_send_push() and
    intel_psr_wait_for_idle_dsb() so that the color DSB and the MMIO commit
    are covered too. The color DSB of the secondary fails the same way:
    
     [CRTC:354:pipe B] DSB 1 response timeout
    
    v2: Use intel_crtc_is_joiner_secondary() (Ville)
        Check inside intel_vrr_send_push() and
        intel_psr_wait_for_idle_dsb() (Sashiko)
    
    Signed-off-by: Mika Kahola <mika.kahola@intel.com>
+ /mt/dim checkpatch 9ec138193382da0bc9024784d52cab11ca3a62b1 drm-intel
f62e6f6052fd drm/i915/display: Leave the PSR frame change to the joiner primary
-:12: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#12: 
 [CRTC:354:pipe B] DSB 0 timed out waiting for idle (current head=0x140, head=0x0, tail=0x180)

total: 0 errors, 1 warnings, 0 checks, 20 lines checked


