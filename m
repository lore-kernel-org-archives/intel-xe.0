Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653D5606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 19:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cg7wIuE/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A61D1124A8;
	Wed,  2 Dec 2026 19:51:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25EC81124A5
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 19:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796241063; x=1827777063;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=a3B7op/T9V6cGwe9tEJ/JzfnWjpHdpEKvh0l2E6bjoc=;
 b=Cg7wIuE/bgd3xrqvbw0WoourZowlgV1AWrMON6sEr/cf9OK8xGTBwAOC
 BO2AK8CncAO+yFtjxT4FW825qbblt8/Oe1MJzcsJoDL4huOyqeqqy8BND
 rHm1WpkzgweqwxW+p+/Z6/n0UyZ+rQs7zioANR1sGCDxnJhhTCXR3VvDk
 6gUDOBMYIyW46xMc2vdvJ0BajjjOCQVq2QrcHEDKFjju9RfgPdmT3P/b/
 AqJr9WGOIR1BpyLt/PpPnJWQeAZmXOU633dyeciHsBVN2Dvrky3Ysfbrn
 Ag8Ol7AkdkGpciKsqgncgOcn5sKboCFWhqnYYADg8B9cbxmeda1xAthaY g==;
X-CSE-ConnectionGUID: 6xKSgoHVSXWCTcXFku79sg==
X-CSE-MsgGUID: gsU5UtAHRGyZEc2+Z8wXgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5144932"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5144932"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:51:02 -0800
X-CSE-ConnectionGUID: LDKNQ59lTTyipNxiCi2KPQ==
X-CSE-MsgGUID: yDJSrXFATYmLD4XSYZ4PKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14181496"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:51:00 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com,
 Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v9 11/11] drm/xe/hwmon: Add kernel-doc for fan control
Date: Thu,  3 Dec 2026 01:22:21 +0530
Message-Id: <20261202195221.1862825-12-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202195221.1862825-1-karthik.poosa@intel.com>
References: <20261202195221.1862825-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add kernel-doc for xe hwmon fan control and describe the fan control
model built around firmware stock tables and driver-managed user tables.

Document the exposed sysfs files for fan speed, maximum speed, pwm
control, pwm mode selection, and per-point fan curve temperature/PWM
programming.

This makes the hwmon fan control userspace interface easier to discover
and understand.

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---

v2:
 -Update the fan-control documentation to describe late-binding visibility
  refresh, staged point-prefix curves, suspended and restored user tables,
  and TjMax fan-control preservation across suspend and resume.

v3:
- Update pwmN that it reports active pwm duty cycle.
- Update pwmN_enable that it return -ENODATA when control mode is
  uninitialized.

 drivers/gpu/drm/xe/xe_hwmon.c | 81 +++++++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 0407f6f1ab45..3e9a5d2e47c9 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -141,6 +141,87 @@ struct xe_hwmon_energy_info {
 	long accum_energy;
 };
 
+/**
+ * DOC: Xe fan control
+ *
+ * Xe fan control is exposed through the hwmon pwm and fan interfaces when the
+ * platform advertises PCODE-backed fan management support.
+ *
+ * Attribute visibility is determined during hwmon registration. ``fanN_max``
+ * requires maximum fan speed data, while ``pwmN``, ``pwmN_enable`` and the
+ * ``pwmN_auto_pointM_*`` curve files require a readable stock fan table with at
+ * least two points. Late binding refreshes cached data for existing fans but
+ * does not create attributes that were hidden at registration. The stock table
+ * can change with the late bound firmware; if a complete table cannot be read,
+ * the previous one is kept.
+ *
+ * The implementation tracks two fan tables per fan:
+ *
+ * - A stock table read from firmware through PCODE.
+ * - A user table cached in the driver and programmed back through PCODE.
+ *
+ * Late-bound fan firmware refreshes the stock table and maximum fan speed.
+ * Active manual and full-speed user tables are re-programmed after the refresh,
+ * while the cached user curve is preserved. Active manual and full-speed fan
+ * state is also restored across system suspend, runtime D3cold, and FLR. TjMax
+ * fan control is independently saved and restored across those state-loss
+ * transitions. D3hot runtime suspend does not lose firmware state and does not
+ * require TjMax or fan-table restoration.
+ *
+ * The pwmN_enable sysfs value selects how those tables are used:
+ *
+ * - 0 (``XE_FAN_PWM_FULL_SPEED``) programs the user table at 100 percent duty
+ *   cycle as a full-speed override. The cached user curve is kept.
+ * - 1 (``XE_FAN_PWM_MANUAL_USER_TABLE``) enables the user table for manual
+ *   control. Without a cached user curve, it starts from the stock table.
+ * - 2 (``XE_FAN_PWM_AUTO_STOCK_TABLE``) restores automatic control using the
+ *   stock firmware table. The cached user curve is kept for a later switch to
+ *   mode 1.
+ *
+ * Any table programmed by modes 0 and 1 must meet the curve rules below;
+ * otherwise the mode switch fails with -EINVAL.
+ *
+ * The fan-control sysfs files are:
+ *
+ * - ``fanN_input`` reports the measured fan speed in RPM.
+ * - ``fanN_max`` reports the maximum supported fan speed in RPM.
+ * - ``pwmN`` reports the active PWM duty cycle in the hwmon 0..255 range.
+ *   Writes set a fixed duty cycle in manual mode.
+ * - ``pwmN_enable`` selects the mode described above.
+ * - ``pwmN_auto_pointM_temp`` reports the temperature of point ``M`` of the
+ *   stock table in mode 2 or of the user table otherwise, in millidegrees
+ *   Celsius. Writes stage the user-table point.
+ * - ``pwmN_auto_pointM_pwm`` reports the PWM value of point ``M`` of the same
+ *   table in the hwmon 0..255 range. Writes stage the user-table point.
+ *
+ * Writes to ``pwmN``, ``pwmN_auto_pointM_temp`` and ``pwmN_auto_pointM_pwm``
+ * are accepted only while ``pwmN_enable`` is 1; otherwise they fail with
+ * -EINVAL. Firmware stores duty cycle in percent, so PWM values read back
+ * rounded to the nearest percent step. Nonzero curve PWM writes are kept at
+ * least 1 percent so rounding cannot turn them into an end marker.
+ *
+ * Writes to ``pwmN_auto_pointM_temp`` and ``pwmN_auto_pointM_pwm`` are staged
+ * in the driver, so intermediate writes never reach firmware as a partial
+ * curve. Each write fills the selected point, and the staged curve is committed
+ * once a complete point prefix ends with (0, 0) or reaches the last supported
+ * point. The (0, 0) end marker is not included in the committed curve.
+ * A curve must have at least two points, temperature must increase and PWM
+ * must not decrease from one point to the next; otherwise the completing write
+ * fails with -EINVAL. Staged temperature and PWM values are cleared after the
+ * completing write, whether firmware accepts or rejects the curve.
+ * Firmware acceptance publishes the staged curve in the cached user table;
+ * rejection keeps the previously cached user curve.
+ *
+ * Writes to ``pwmN`` replace the user table with a two-point table at a
+ * constant duty cycle.
+ *
+ * If a user-table write is not accepted by firmware, the fan falls back to
+ * mode 2 and the previously cached user curve is kept. If that fallback also
+ * fails, the fan control mode is not established and reads of ``pwmN``,
+ * ``pwmN_enable`` and ``pwmN_auto_pointM_*`` fail with -ENODATA while the
+ * control mode is uninitialized.
+ */
+
 /**
  * enum xe_fan_pwm_enable_mode - fan PWM enable modes
  */
-- 
2.34.1

