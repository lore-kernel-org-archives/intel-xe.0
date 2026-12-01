Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA68606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 19:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MeHuteJt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22EAC10EAE7;
	Tue,  1 Dec 2026 19:28:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8096B10EAE7;
 Tue,  1 Dec 2026 19:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796153301; x=1827689301;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xEPeLQgugNwBXsd5VuRc4IU1aefaCelOmche1Sm0V3M=;
 b=MeHuteJtAUy+ke9cE6U4KVWyjGEqGk7z9ZWxg2LauoX8g403QEJYj19t
 9mEh+pIcfcr95wSDtdN0Wx3NB8n3nIqyndGbqQvIc1Qax51jEYKhrTeMb
 h/+roXyFwblIYWFpPUgNLfBpYhBC6GtqDjjNSJMdmrPeyrSrTOYrXUsDO
 WhkzTl4O8dsVn0TdH+C7VEmjvZe5B6AmPfiPFk62xLxUyMEQR4s4WcG6z
 jpXkQnTzcjeeZBaFgLPa7z7S4sxT1FOD1LHe7XzjIbl0OkJByIb96GUVx
 PK2Fs5hFLJryPeJnUZyTTrPTi82yCGN9D278dF9pPshKyHPLCxCa0/PLs A==;
X-CSE-ConnectionGUID: jvWqkf0qSJ+6Cy9F9ebNrA==
X-CSE-MsgGUID: Iu+GeJPRSJucw1FInMQwSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4956917"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4956917"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:28:20 -0800
X-CSE-ConnectionGUID: YZoeq4h9R7qYoLZueszTKA==
X-CSE-MsgGUID: t/eiizFBQvy8nH/l1XHx8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="15288322"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:28:19 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org,
	Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2 7/7] drm/i915/de: Document intel_de_write8()'s usage
 restrictions
Date: Tue,  1 Dec 2026 21:27:37 +0200
Message-ID: <20261201192737.13451-8-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
References: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

intel_de_read8() has a comment explaining the WARN and why the
function doesn't need to do anything exotic beyond the raw
readb(). Add a similar comment to intel_de_write8().

Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_de.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i915/display/intel_de.c
index dbf96ce0347e..ed91e70fdabb 100644
--- a/drivers/gpu/drm/i915/display/intel_de.c
+++ b/drivers/gpu/drm/i915/display/intel_de.c
@@ -165,6 +165,7 @@ u8 intel_de_read8(struct intel_display *display, intel_reg_t reg)
 
 void intel_de_write8(struct intel_display *display, intel_reg_t reg, u8 val)
 {
+	/* this is only used on VGA registers (possible on pre-g4x) */
 	drm_WARN_ON(display->drm, DISPLAY_VER(display) >= 5 || display->platform.g4x);
 
 	trace_intel_reg_rw(true, reg, val, sizeof(val));
-- 
2.56.1

