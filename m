Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCDF606A33B
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:40:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3897810F0B0;
	Mon, 30 Nov 2026 14:40:57 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DBAE10F0AF;
 Mon, 30 Nov 2026 14:40:56 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/psr=3A_Add_quirk?=
 =?utf-8?q?_to_ignore_PSR_setup_time_on_Dell_XPS_15_9520?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ani Aggarwal via B4 Relay" <devnull+antiani100.gmail.com@kernel.org>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 14:40:56 -0000
Message-ID: <179604965618.11305.12166072017482221988@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
In-Reply-To: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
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

Series: drm/i915/psr: Add quirk to ignore PSR setup time on Dell XPS 15 9520
URL   : https://patchwork.freedesktop.org/series/180023/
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
commit 9741a0e076837ce9798d3a1916d55da4254c38c3
Author: Ani Aggarwal <antiani100@gmail.com>
Date:   Fri Nov 27 10:21:52 2026 -0800

    drm/i915/psr: Add quirk to ignore PSR setup time on Dell XPS 15 9520
    
    The Samsung OLED panel (EDID SDC 0x414d, sink OUI ba:41:59) in the
    Dell XPS 15 9520 reports a PSR setup time of 330 us: DPCD 0x071 bits
    3:1 are 000b, the default encoding. Its only mode, 3456x2160@60 with a
    528.19 MHz pixel clock, htotal 4016 and vtotal 2192, has a 32 line
    vertical blank of about 243 us. intel_psr_entry_setup_frames()
    therefore rejects PSR on this display version 13 (ADL-P) platform:
    
      PSR condition failed: PSR setup time (330 us) too long
    
    so the panel never gets PSR, DC5/DC6 are never entered and the package
    does not go below PC3 with the panel on.
    
    Forcing the check to pass (a 220 us setup time, which fits the vblank)
    lets PSR1 enable. The sink enters self refresh on a static screen, no
    PSR aux or sink errors were seen, and idle package C-state residency
    moves from PC2/PC3 to PC6 and PC8.
    
    Before display version 20 the setup time is only compared with the
    vblank length and is not programmed into the hardware, so add a DPCD
    quirk for this machine and panel that skips the check.
    
    Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
    Cc: stable@vger.kernel.org
    Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
+ /mt/dim checkpatch 2f6b228ab2d588b04a942ea8e113b60291ea895b drm-intel
9741a0e07683 drm/i915/psr: Add quirk to ignore PSR setup time on Dell XPS 15 9520
-:97: WARNING:MISSING_FIXES_TAG: The commit message has 'stable@', perhaps it also needs a 'Fixes:' tag?

total: 0 errors, 1 warnings, 0 checks, 50 lines checked


