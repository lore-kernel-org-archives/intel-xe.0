Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D08D606A686
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 11:39:39 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6357A10E513;
	Thu, 17 Dec 2026 11:39:39 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2444F10E513;
 Thu, 17 Dec 2026 11:39:38 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915/dp=5Faux=3A_Don?=
 =?utf-8?q?=27t_wait_the_whole_software_timeout_for_a_missing_AUX_interrupt?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Eriksen Xie" <xiaolu.xie@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 11:39:38 -0000
Message-ID: <179750757814.20650.12281734771913649699@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217103820.1390968-1-xiaolu.xie@intel.com>
In-Reply-To: <20261217103820.1390968-1-xiaolu.xie@intel.com>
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

Series: drm/i915/dp_aux: Don't wait the whole software timeout for a missing AUX interrupt
URL   : https://patchwork.freedesktop.org/series/181993/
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
commit e0d6beda397db57e7e53c8856c248c02e39068fd
Author: Eriksen Xie <xiaolu.xie@intel.com>
Date:   Thu Dec 17 18:38:20 2026 +0800

    drm/i915/dp_aux: Don't wait the whole software timeout for a missing AUX interrupt
    
    The AUX completion interrupt is not always signalled when a transfer
    fails. commit 40a9f77a28fa ("Revert "drm/i915/dp: change aux_ctl reg read to polling read"")
    already notes that the AUX hardware sometimes seems to forget to signal
    the timeout, in which case wait_event_timeout() only returns once the
    10 ms software timeout expires.
    
    That is much longer than the hardware needs to give up (the timeout the
    hardware is programmed with is 400 us on most pre-DDI platforms), so
    every failing transfer, e.g. on a DP port with nothing connected, costs
    the full 10 ms. A report from an Ivy Bridge system with three such
    ports describes that adding about 10 s to the boot, and the delay going
    away when the AUX status is polled instead.
    
    Keep waiting for the interrupt, but do it in slices of 200 us with
    wait_event_hrtimeout() and read the status register after every slice.
    If the interrupt is delivered the wait still ends right away. If not, a
    missing interrupt now costs at most one slice instead of the whole
    software timeout. The software timeout itself is unchanged, and so is
    the polling path used when interrupts are not available.
    
    Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
+ /mt/dim checkpatch be513b0023ecc95c7444fce833860e7ff68927f7 drm-intel
e0d6beda397d drm/i915/dp_aux: Don't wait the whole software timeout for a missing AUX interrupt
-:8: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#8: 
fails. commit 40a9f77a28fa ("Revert "drm/i915/dp: change aux_ctl reg read to polling read"")

total: 0 errors, 1 warnings, 0 checks, 28 lines checked


