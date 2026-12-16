Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A232606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:22:33 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0355510ECD8;
	Wed, 16 Dec 2026 15:22:33 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAA3710ECD8;
 Wed, 16 Dec 2026 15:22:31 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Read_the_PMT_te?=
 =?utf-8?q?lemetry_samples_as_defined_per_GUID_=28rev6=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 15:22:31 -0000
Message-ID: <179743455195.12798.4876420632547331807@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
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

Series: drm/xe: Read the PMT telemetry samples as defined per GUID (rev6)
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
commit b383edd821463c086c86bc71a1b1277f636ef637
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>
Date:   Wed Dec 16 10:12:35 2026 -0500

    drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry has it
    
    The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
    0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
    read, the PMT telemetry has ADM_C6_RESIDENCY instead.
    
    Leave the G7 residency out of the definition of the first two, and leave
    out of the residencies in debugfs the ones the telemetry of the device
    does not have.
    
    Behavior change: on BMG with the first or second PUNIT telemetry,
    dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
    ADM C6 residency. Nothing changes with the third one.
    
    v2 (Rodrigo+LLM):
     - Log at debug level the residencies the telemetry does not have
       (Karthik).
    
    v3 (Rodrigo+LLM):
     - Add the Fixes tag (Sashiko).
    
    Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residency counter through debugfs")
    Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
    Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
    Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
    Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
+ /mt/dim checkpatch 28c99edb8b3f9605c3f094523b09a2b2c20dbcfe drm-intel
81992bd9982b drm/xe/vsec: Move the PMT record IDs of each platform to xe_vsec.h
b7b2cb00215c drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
ccd7f8e20cd3 drm/xe/vsec: Cache the telemetry GUID of each PMT record
0eb7cd6d30a8 drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
6b782bc1fb87 drm/xe/pcode: Use xe_pmt_read() for the pcode version
e1344f9f6c0a drm/xe/debugfs: Use xe_pmt_read() for the residencies
85e34b80d1c2 drm/xe/vsec: Remove xe_vsec_get_guid()
cfcbddb16edb drm/xe/vsec: Add the PMT telemetry samples per GUID
-:100: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_size' - possible side-effects?
#100: FILE: drivers/gpu/drm/xe/xe_vsec.c:817:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:100: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_lsb' - possible side-effects?
#100: FILE: drivers/gpu/drm/xe/xe_vsec.c:817:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:100: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_msb' - possible side-effects?
#100: FILE: drivers/gpu/drm/xe/xe_vsec.c:817:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

total: 0 errors, 0 warnings, 3 checks, 186 lines checked
e908b8932dd9 drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
00f644515134 drm/xe/pcode: Read the pcode version as a PMT sample
97fe63497af3 drm/xe/debugfs: Read the residencies as PMT samples
1ce1b47830d0 drm/xe/vsec: Remove xe_pmt_read()
fc13432af96a drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has none
b383edd82146 drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry has it


