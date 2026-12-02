Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE0E606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 12:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kLgb5RC0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B0EE10EA4F;
	Wed,  2 Dec 2026 12:54:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B4491121A9
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 12:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216093; x=1827752093;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=XTW7nTxnYR6Br+ZEyF8vpDWfr1EnsJLUsjkUrYDN7/M=;
 b=kLgb5RC04yqfbsqXssmELrl6syHpVvsC2lnYEqtGOeoMF7m8m44r73ug
 Kzk0VCTNPF6VyCVSFmpFWHnufiFiUOoLG++o5wmNzx4j4KhAFgT7X7Eev
 Xhc9eyhts0uoMO9RBbHZYUliGs+uWzmq5A3Be5mjCTnUyeLu3V0UDZG9J
 Ls8BwthJ5lt6Rbj8j+hSIsAuOOh6dXshqPC9DiOLwvmFUITrS6MYiVDj3
 I2J2h3VDR5TDVnhHteq9n4GMWKy181I3nde95xjtBXSMKBwvHe8a3RTiY
 D8za9dWR8D6QH6U2UFJ+BG/iR90vDZguTzkM4TiLz2J5XPUdUcErg8G8N w==;
X-CSE-ConnectionGUID: d5xxW3/nQXqYBpD9nWU/PA==
X-CSE-MsgGUID: t1uOXOfiSViLtGplJGjAmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5141271"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5141271"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:54:53 -0800
X-CSE-ConnectionGUID: m24zfWYqQ7uUffCA18Oy+Q==
X-CSE-MsgGUID: tF/0874XR7GxxQoc2EWvnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13334151"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:54:50 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, riana.tauro@intel.com, sk.anirban@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 ravi.kishore.koppuravuri@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v7 00/10] drm/xe/hwmon: Add fan control support
Date: Wed,  2 Dec 2026 18:26:27 +0530
Message-Id: <20261202125637.1581881-1-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Intel Xe fan control through the hwmon sysfs ABI: fan
maximum speed, direct PWM control, mode selection and programmable fan
curves. Supported platforms are BMG in this series.

Each fan has a stock table read from firmware and a user table cached in
the driver and written back through PCODE.

Series overview

 01 Initialize fan-control backend and table cache
    Read the fan enable mask and stock fan tables.
 02 Expose fanN_max
    Maximum fan speed in RPM.
 03 Add ordered write batch helper
    PCODE helper that writes a fan table without interleaved mailbox
    commands.
 04 Expose pwm[1-3]
    Constant duty cycle in the hwmon 0..255 range.
 05 Expose pwm[1-3]_enable
    0 = full speed, 1 = manual user table, 2 = firmware automatic.
 06 Enable fan curve control support
    pwm[1-3]_auto_point[1-10]_{temp,pwm}.
 07 Expose tjmax_fan_control_enable device sysfs
 08 Restore fan user tables after resume
 09 Refresh fan data after late binding
 10 Add kernel-doc for fan control

The ABI is documented in
Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon and
Documentation/ABI/testing/sysfs-driver-intel-xe-gpu.

Usage

Read fan speed and max RPM:
  cat /sys/class/hwmon/hwmonX/fan1_input
  cat /sys/class/hwmon/hwmonX/fan1_max

Manual mode with a fixed PWM:
  echo 1 > /sys/class/hwmon/hwmonX/pwm1_enable
  echo 120 > /sys/class/hwmon/hwmonX/pwm1

Back to firmware automatic control:
  echo 2 > /sys/class/hwmon/hwmonX/pwm1_enable

Program a 3-point fan curve:
  echo 1 > /sys/class/hwmon/hwmonX/pwm1_enable
  echo 30000 > /sys/class/hwmon/hwmonX/pwm1_auto_point1_temp
  echo 50 > /sys/class/hwmon/hwmonX/pwm1_auto_point1_pwm
  echo 60000 > /sys/class/hwmon/hwmonX/pwm1_auto_point2_temp
  echo 120 > /sys/class/hwmon/hwmonX/pwm1_auto_point2_pwm
  echo 85000 > /sys/class/hwmon/hwmonX/pwm1_auto_point3_temp
  echo 200 > /sys/class/hwmon/hwmonX/pwm1_auto_point3_pwm
  echo 0 > /sys/class/hwmon/hwmonX/pwm1_auto_point4_temp
  echo 0 > /sys/class/hwmon/hwmonX/pwm1_auto_point4_pwm

Notes
 - Package temperature (temp2_input) is the fan table temperature
   reference.
 - Fans start in pwmN_enable = 2 after probe. pwmN and curve point
   writes need pwmN_enable = 1.
 - A curve has 2 to 10 points. Temperature must increase and PWM must
   not decrease from one point to the next.
 - Curve writes are staged and committed once point K+1 is (0, 0) or
   all 10 points are set. A completing write that fails drops all
   staged points.
 - The user curve is kept across pwmN_enable 0 and 2 and re-applied
   when switching back to 1.
 - If firmware does not accept a user table, the fan falls back to
   pwmN_enable = 2.

v2:
 - Add kernel-doc for fan control.
 - Save/restore the user fan table across suspend/resume.
 - Refresh fan info after late binding; keep the user's PWM mode.
 - Show stock table points in the curve attributes when pwmN_enable = 2.

v3:
 - Address v2 review comments.
 - Add an ordered PCODE write batch helper.
 - Support a variable number of fan curve points.
 - Add missing failure checks.
 - Use only 2 fan curve points when setting pwmN.

v4:
 - Address v3 https://patchwork.freedesktop.org/series/176241/ review
   comments. (Soham)
 - Clamp oversized fan masks and stock tables; continue when one fan's
   stock table fails to read.
 - Clear cached values on failed pcode reads.
 - Use percent for fan speed and clamp min PWM to 100%.
 - Fail pwmN writes if pcode reports the wrong user point count.
 - Create fan curve attributes at probe time; add the (0, 0) end
   marker; points must not decrease.
 - Document pwmN_enable values and the curve rules.
 - Call the system PM hooks from xe_device_suspend()/xe_device_resume(),
   which also covers FLR; check d3cold only for runtime PM.
 - Fix the late binding firmware ID check; start fans enabled after
   late binding in automatic mode.
 - Rebase on drm-xe-next; update the ABI Date and KernelVersion.

v5:
 - Address review comments on v4 patch
   https://patchwork.freedesktop.org/series/179435/ from sashiko.
 - Add new sysfs tjmax_fan_control_enable for enable/disable of
   tjmax fan control.
 - Move CRI fan control support out of this patch series.
 - Add kgdoc patch at the end of the patch series.

v6:
 - Address v5 https://patchwork.freedesktop.org/series/179435/ review
   comments. (Soham, sashiko)
 - Report the active PWM from pwmN: PMT on BMG, otherwise interpolated
   from the active fan table; 100 in full speed mode; -ENODATA while
   the fan control mode is not established.
 - Keep the cached user curve across pwmN_enable 0 and 2; full speed
   no longer overwrites it. Remove the redundant is_full_speed flag.
 - Write and verify all user tables through one helper that falls back
   to stock control on failure. Reject tables with fewer than two
   points or non-increasing temperatures before writing to firmware.
 - Hide pwmN_auto_point* without a stock table, return -ENODATA from
   them while the mode is not established, and document them in the
   ABI. Keep staged curve points when the user table is re-applied.
 - Explain why fan table writes must not be interleaved with other
   mailbox commands, and the pcode lock hold time.
 - Do not flush the late binding work from resume, which could deadlock
   against the MEI device resume.
 - Keep the previous stock table and max RPM if the refresh after late
   binding fails; re-program user tables of fans in manual or full
   speed mode after late binding.
 - Unregister the hwmon device outside registration_lock to avoid a
   deadlock with late binding work.
 - tjmax_fan_control_enable: do not expose on SR-IOV VFs, report only
   the enable bit, drop the probe-time visibility read and use one
   wording in the commit message, ABI and DOC comment.
 - Align enum kernel-doc with the ABI, add debug logs before -EINVAL
   returns and use "late binding" consistently.
 - Update the fan ABI Date to December 2026.

v7:
 - Rebase.
 - Reorder the TjMax sysfs, suspend/resume, late-binding, and documentation
   patches.
 - 01: Return an error only if no fan has a readable stock table; skip
   unsupported fan-control reads on DG2 and remove the stale min-PWM note.
 - 04: Move fan-table batch construction and verification into the shared
   commit helper; reduce invalid PWM read logging to debug and require a
   usable stock table for pwm visibility. (Badal)
 - 05: Reuse the commit helper for mode changes; return -ENODATA for
   uninitialized BMG PWM reads; simplify user-table cache updates. (Badal)
 - 06: Refactor curve control to use the table helpers moved into earlier
   patches. (Badal)
 - 08: Preserve fan TjMax control across suspend and resume. (Soham)
 - 09: Decouple xe_hwmon and xe_late_bind_fw using a worker. (Badal)
 - 10: Update documentation as per the above changes.

Karthik Poosa (10):
  drm/xe/hwmon: Initialize fan-control backend and table cache
  drm/xe/hwmon: Expose fanN_max
  drm/xe/pcode: Add ordered write batch helper
  drm/xe/hwmon: Expose pwm[1-3]
  drm/xe/hwmon: Expose pwm[1-3]_enable
  drm/xe/hwmon: Enable fan curve control support
  drm/xe: Expose tjmax_fan_control_enable device sysfs
  drm/xe/hwmon: Restore fan user tables after resume
  drm/xe/hwmon: Refresh fan data after late binding
  drm/xe/hwmon: Add kernel-doc for fan control

 .../ABI/testing/sysfs-driver-intel-xe-gpu     |   20 +
 .../ABI/testing/sysfs-driver-intel-xe-hwmon   |   82 +
 drivers/gpu/drm/xe/regs/xe_pmt.h              |    5 +
 drivers/gpu/drm/xe/xe_device.c                |    3 +
 drivers/gpu/drm/xe/xe_device_sysfs.c          |   62 +
 drivers/gpu/drm/xe/xe_hwmon.c                 | 1696 +++++++++++++++--
 drivers/gpu/drm/xe/xe_hwmon.h                 |    4 +
 drivers/gpu/drm/xe/xe_pcode.c                 |   49 +
 drivers/gpu/drm/xe/xe_pcode.h                 |   12 +
 drivers/gpu/drm/xe/xe_pcode_api.h             |   11 +
 drivers/gpu/drm/xe/xe_pm.c                    |   11 +-
 11 files changed, 1776 insertions(+), 179 deletions(-)

-- 
2.34.1

