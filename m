Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B80606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 19:08:05 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67024112BB8;
	Wed, 16 Dec 2026 19:08:05 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E6B2112BBC;
 Wed, 16 Dec 2026 19:08:04 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Read_the_PMT_te?=
 =?utf-8?q?lemetry_samples_as_defined_per_GUID_=28rev7=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 19:08:04 -0000
Message-ID: <179744808418.14167.8982147297643575607@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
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

Series: drm/xe: Read the PMT telemetry samples as defined per GUID (rev7)
URL   : https://patchwork.freedesktop.org/series/180463/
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
commit ce126770097662fc9d6abe97cab304a18b3a15aa
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>
Date:   Wed Dec 16 13:58:18 2026 -0500

    drm/xe/debugfs: Read the CRI residencies at their offsets
    
    The package and PCIe link residencies are read at the BMG offsets on CRI
    too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
    at other offsets, and most of the BMG ones are past its end.
    
    Define the CRI residencies at their offsets in the CRI PUNIT telemetry.
    
    Behavior change: on CRI, dgfx_pkg_residencies and
    dgfx_pcie_link_residencies show the residencies, instead of what was read
    at the BMG offsets. Nothing changes on BMG.
    
    v3 (Rodrigo+LLM):
     - Add the Fixes tag (Sashiko).
    
    v7 (Rodrigo+LLM):
     - Bring it back, dropped in v3 (Karthik).
    
    Fixes: 8b32e21280b6 ("drm/xe/vsec: Refactor platform check")
    Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
    Cc: Karthik Poosa <karthik.poosa@intel.com>
    Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
    Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
+ /mt/dim checkpatch 222ff22f9092d0f5372fc2550eb451316aabebb2 drm-intel
18f3e83019cf drm/xe/vsec: Move the PMT record IDs of each platform to xe_vsec.h
e3b2743dd8e1 drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
1a4f57ee0589 drm/xe/vsec: Cache the telemetry GUID of each PMT record
f5648fe731c0 drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
6b5963a87e8c drm/xe/pcode: Use xe_pmt_read() for the pcode version
a93fa922eff9 drm/xe/debugfs: Use xe_pmt_read() for the residencies
2253a9d1a188 drm/xe/vsec: Remove xe_vsec_get_guid()
d250b6cc0b5d drm/xe/vsec: Add the PMT telemetry samples per GUID
-:105: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_size' - possible side-effects?
#105: FILE: drivers/gpu/drm/xe/xe_vsec.c:817:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:105: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_lsb' - possible side-effects?
#105: FILE: drivers/gpu/drm/xe/xe_vsec.c:817:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:105: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_msb' - possible side-effects?
#105: FILE: drivers/gpu/drm/xe/xe_vsec.c:817:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

total: 0 errors, 0 warnings, 3 checks, 183 lines checked
6b0d01194175 drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
76dc03d9d2ef drm/xe/pcode: Read the pcode version as a PMT sample
9197ae1614d0 drm/xe/debugfs: Read the residencies as PMT samples
6dafe30d0d94 drm/xe/vsec: Remove xe_pmt_read()
7229d8e8fa5d drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has none
c0148c6ae3d1 drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry has it
ce1267700976 drm/xe/debugfs: Read the CRI residencies at their offsets


