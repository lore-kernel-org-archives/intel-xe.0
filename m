Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364A6606A323
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WtqRtN/P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D844210E906;
	Wed,  2 Dec 2026 14:58:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC78410E906;
 Wed,  2 Dec 2026 14:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223509; x=1827759509;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oibc0Gw4CoUmhN460KLNIp42t6tWhOerdDgssuQQ5ts=;
 b=WtqRtN/P2u7w99NjMN4WT1OkwtoMGItfIjzfd9WBBTfG3OrEOKaw5tNa
 F3sxek0lxr4T4rsUKZOuuKNcMwSClx3v6LwlObTiO30e5V1KzzQAyiG9P
 unVgaMAse6MXhPGuxTveNhp3LybIogUaWEKtaFlrLwt3vCKlZbV6IvQpf
 MtT9EZEbNGw5L5miEIZ+/CLAoGMlQQDaZbTKnVX8eTWErTBqOlFqduslx
 CKNm9EAMwmhXr/OvtnAVtnYCbIVuPdCXP/I6ayX5NoZoAaqEbAGrJI41t
 RJpeAqWeILUmvIi4XJTRS53jzbsNwMHOSR4vv1JVkzGxBq8T9j94pPeX7 g==;
X-CSE-ConnectionGUID: eivH+30uTgCRT1NEiE+qGQ==
X-CSE-MsgGUID: XXvkK5F1RKG2XRstJXiZLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5152105"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5152105"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:29 -0800
X-CSE-ConnectionGUID: D9xuRhKiQXeqD9lb3GDk0g==
X-CSE-MsgGUID: aRXgSVadQACJmACkctkMhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13927969"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:27 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 00/11] drm/i915/dsi: improve VBT sequence block parsing
Date: Wed,  2 Dec 2026 16:58:13 +0200
Message-ID: <cover.1796223381.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add some improvements to bounds checking during VBT sequence block
parsing.

Jani Nikula (11):
  drm/i915/dsi: don't modify data pointer in mipi_exec_send_packet()
  drm/i915/dsi: use payload_size name in mipi_exec_gpio()
  drm/i915/dsi: return parsed length from mipi_exec_*
  drm/i915/dsi: focus on the happy day scenario path, handle errors
    first
  drm/i915/dsi: add error handling to element execution
  drm/i915/dsi: pass operation size to exec hooks
  drm/i915/dsi: add bounds checks to mipi_exec_send_packet()
  drm/i915/dsi: add bounds checks to mipi_exec_delay()
  drm/i915/dsi: add bounds checks to mipi_exec_gpio()
  drm/i915/dsi: add bounds checks to mipi_exec_i2c()
  drm/i915/dsi: add bounds checks to mipi_exec_spi()

 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 163 ++++++++++++-------
 1 file changed, 101 insertions(+), 62 deletions(-)


base-commit: f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af
-- 
2.47.3

