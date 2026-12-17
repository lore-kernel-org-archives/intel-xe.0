Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4A6606A32D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 10:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bW+bxPXK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E5EE10EE32;
	Thu, 17 Dec 2026 10:40:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F95D10E00C;
 Thu, 17 Dec 2026 10:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797504018; x=1829040018;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=HwF6UfZJMHfxJWYIRWLKirluILEaVdENWzYKWO+Ti2c=;
 b=bW+bxPXKx0ZIb6NiDCgc8qR6LsudIPp0yFT78KKH0JhnYiXlBk2UopsD
 u0QkqnxHF1MdrMYxoXulK+5KhsDtQj8w9OCZlZCm5bYJXtg5pjg7/pA7p
 lMpqe7vNah3z3uSGIv6w1GW65olUP1TPXQx3qeAhwyslHsKkRy2zLupyj
 KX5LcG2YWKinSRZlllXudwJyADb4s0imlo+emZQIQ+wzSVT5S0skk4zhZ
 ZZyJF2GI8s4EiR9B6J/OZAJAmJIkSDJ6q2tkIrNTr+ivvYZTCUTcxSwxr
 ZK1mX0JDNml9FX5y+GsEGPGmw0+CydYHeg/96jktPQVuH/H+dJLTNTJCq w==;
X-CSE-ConnectionGUID: 8X4nHDSJRxqIQ5hmBwBtHA==
X-CSE-MsgGUID: lkKMP7m3T0uymfZSwV+w6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6629805"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6629805"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:40:18 -0800
X-CSE-ConnectionGUID: AyCUtqLzTfGYBgkI7TbgCQ==
X-CSE-MsgGUID: wdFOszg+QvGuK/NgFb6q1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17547522"
Received: from xiaolu.sh.intel.com ([10.239.146.103])
 by fmviesa008.fm.intel.com with ESMTP; 17 Dec 2026 02:40:16 -0800
From: Eriksen Xie <xiaolu.xie@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, Imre Deak <imre.deak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 Eriksen Xie <xiaolu.xie@intel.com>
Subject: [RFC PATCH] drm/i915/dp_aux: Don't wait the whole software timeout
 for a missing AUX interrupt
Date: Thu, 17 Dec 2026 18:38:20 +0800
Message-ID: <20261217103820.1390968-1-xiaolu.xie@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
---
RFC because this is only build tested and the root cause is not confirmed.
It is meant for a report on Ivy Bridge (gitlab issue "i915/ivb: DP AUX
waits full 10 ms timeout during early boot when intel_parent_irq_enabled()
is true but AUX IRQ not delivered"), where the reporter offered to test a
patch on the affected machine.

The commit message of 40a9f77a28fa mentions wait_event_hrtimeout() and
tuning the software timeout as options; this is a small step in that
direction that leaves the interrupt based wait in place.

 drivers/gpu/drm/i915/display/intel_dp_aux.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux.c b/drivers/gpu/drm/i915/display/intel_dp_aux.c
index 71bcb26240..a2034aec8f 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux.c
@@ -62,10 +62,26 @@ __intel_dp_aux_wait_done(struct intel_dp *intel_dp, unsigned int timeout_ms,
 	intel_reg_t ch_ctl = intel_dp->aux_ch_ctl_reg(intel_dp);
 
 	if (intel_parent_irq_enabled(display)) {
+		ktime_t end = ktime_add_ms(ktime_get(), timeout_ms);
+
+		/*
+		 * The AUX interrupt is not always signalled when a transfer
+		 * fails (e.g. when nothing answers on the port), and then
+		 * nothing wakes us up before the software timeout. The
+		 * hardware gives up much sooner (400 us on most pre-DDI
+		 * platforms, a few ms at most elsewhere), so wait for the
+		 * interrupt in short slices and look at the register after
+		 * each one: a missing interrupt then costs one slice instead
+		 * of the whole software timeout.
+		 */
 #define C (((*status = intel_de_read(display, ch_ctl)) & DP_AUX_CH_CTL_SEND_BUSY) == 0)
-		return wait_event_timeout(display->gmbus.wait_queue, C,
-					  msecs_to_jiffies_timeout(timeout_ms));
+		do {
+			if (wait_event_hrtimeout(display->gmbus.wait_queue, C,
+						 us_to_ktime(200)) == 0)
+				return true;
+		} while (ktime_before(ktime_get(), end));
 #undef C
+		return false;
 	} else {
 		return intel_de_wait_ms(display, ch_ctl,
 					DP_AUX_CH_CTL_SEND_BUSY, 0,
-- 
2.43.0

