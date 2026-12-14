Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2320606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:39:12 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6414A10FA80;
	Mon, 14 Dec 2026 20:39:12 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45BBA10FA74;
 Mon, 14 Dec 2026 20:39:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Read_the_PMT_te?=
 =?utf-8?q?lemetry_samples_as_defined_per_GUID_=28rev4=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 20:39:11 -0000
Message-ID: <179728075127.11471.2310946656351450810@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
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

Series: drm/xe: Read the PMT telemetry samples as defined per GUID (rev4)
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
commit 7db3fb3baab9ee3f29149eaea85bfeae9192bc30
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>
Date:   Mon Dec 14 15:28:19 2026 -0500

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
    Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
+ /mt/dim checkpatch a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f drm-intel
42ebef4527a3 drm/xe/vsec: Move the PMT record IDs of each platform to xe_vsec.h
4209d094fe8b drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
3dfc52599a42 drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
7d5832ff47b0 drm/xe/pcode: Use xe_pmt_read() for the pcode version
37c8376e5204 drm/xe/debugfs: Use xe_pmt_read() for the residencies
004915774b46 drm/xe/vsec: Remove xe_vsec_get_guid()
e327877bc273 drm/xe/vsec: Add the PMT telemetry samples per GUID
-:94: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_size' - possible side-effects?
#94: FILE: drivers/gpu/drm/xe/xe_vsec.c:806:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:94: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_lsb' - possible side-effects?
#94: FILE: drivers/gpu/drm/xe/xe_vsec.c:806:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:94: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_msb' - possible side-effects?
#94: FILE: drivers/gpu/drm/xe/xe_vsec.c:806:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

total: 0 errors, 0 warnings, 3 checks, 181 lines checked
8c878f06a63d drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
6246ade95137 drm/xe/pcode: Read the pcode version as a PMT sample
76209a12b0d5 drm/xe/debugfs: Read the residencies as PMT samples
afcde704fa45 drm/xe/vsec: Remove xe_pmt_read()
1ab5329ea113 drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has none
7db3fb3baab9 drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry has it


