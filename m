Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68EC606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UjoeqvV8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84FEC10E97F;
	Fri, 11 Dec 2026 12:22:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E8B310E117;
 Fri, 11 Dec 2026 12:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796991762; x=1828527762;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=n6RdMh4NecdNo6lQJl5Scy7tgDJ9xupn48JT/G7gVgA=;
 b=UjoeqvV8y2B1GiBdMPqCtXk9TH0kPdk/pYDh2dCFyU/mpwymE70r5+P3
 /+KNiIP7j8nqkGAo4Adu3ZLHdojY/2NjWFJci/ARxHu7k3/hpwsz+adQg
 Wk1X9euHWcuMpVWwGhRRm3N4RVWaEciDw3InUP3TDLwMnsq1BRpU1xF5i
 aNCX5oewpLuuptkDLvs0Jrz3xMGamqusVPOU/gXCtHXVx+/VbSU5g1qN5
 MmeDuhkLD1T2OzGQch5CK2hFN5AExUd02xfdYR4qSlnCLT8e/EEQ6l3cH
 c84woVoLPTrIxOs1CAvee6dZpNercomqR1xjqQjb7HXN1SiFnU9XNUkwD A==;
X-CSE-ConnectionGUID: vCH8fDPEQB6j66f+xoIwpQ==
X-CSE-MsgGUID: sD0D+SEzS7KELrqEUotJWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5886775"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5886775"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:22:41 -0800
X-CSE-ConnectionGUID: 7K7lZD9gRZSI/dkN6xaJeQ==
X-CSE-MsgGUID: hCXaS9nLQLOrsa1FyDJCkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15641700"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:22:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Subject: [PATCH 2/2] drm/i915/bios: don't create fake child devices for
 display version 10+
Date: Fri, 11 Dec 2026 14:22:28 +0200
Message-ID: <20261211122228.307570-2-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211122228.307570-1-jani.nikula@intel.com>
References: <20261211122228.307570-1-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver requires the VBT to identify the available ports. Especially
for Type-C we can't safely try any probing.

The whole init_vbt_missing_defaults() is a historical mistake. It's just
bogus guesses that happened to work on some random development machines
15 years ago, and someone created a product that relied on those
guesses, so we can't get rid of it completely.

However, we can try to stop the bogus guesses for the somewhat modern
platforms. Add the cutoff at display version 10 somewhat arbitrarily,
but primarily because GVT only supports platforms older than that.

Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

This might blow up and regress, but I'm kind of hoping not. Fingers
crossed.
---
 drivers/gpu/drm/i915/display/intel_bios.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index 2555a3877a27..1e8043f717aa 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -3122,7 +3122,8 @@ init_vbt_missing_defaults(struct intel_display *display)
 	enum port port;
 	bool fake_child_devices;
 
-	fake_child_devices = HAS_DDI(display) || display->platform.cherryview;
+	fake_child_devices = (HAS_DDI(display) || display->platform.cherryview) &&
+		DISPLAY_VER(display) < 10;
 
 	drm_dbg_kms(display->drm, "Creating fake child devices on this platform: %s\n",
 		    str_yes_no(fake_child_devices));
-- 
2.47.3

