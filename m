Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E355606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:43:26 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 475ED10ECFC;
	Wed,  9 Dec 2026 23:43:26 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 926CB10ECD1;
 Wed,  9 Dec 2026 23:43:25 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Read_the_PMT_te?=
 =?utf-8?q?lemetry_samples_as_defined_per_GUID_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 23:43:25 -0000
Message-ID: <179685980559.4378.15365322995682207239@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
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

Series: drm/xe: Read the PMT telemetry samples as defined per GUID (rev2)
URL   : https://patchwork.freedesktop.org/series/180463/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
c593932d3e7102ad0c425e48a633ca82ece28500
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 0639dfb1c31fa98b9c8d29a309610d3bb62ca510
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>
Date:   Wed Dec 9 17:43:02 2026 -0500

    drm/xe/debugfs: Read the CRI residencies at their offsets
    
    The package and PCIe link residencies are read at the BMG offsets on CRI
    too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
    at other offsets, and most of the BMG ones are past its end.
    
    Define the CRI residencies at their offsets in the CRI PUNIT telemetry.
    
    Behavior change: on CRI, dgfx_pkg_residencies and
    dgfx_pcie_link_residencies show the residencies, instead of what was read
    at the BMG offsets. Nothing changes on BMG.
    
    Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
    Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
+ /mt/dim checkpatch ae055de2fb6299c723ac13f5edb0cdddc3224930 drm-intel
50ed071d4a49 drm/xe/vsec: Move the PMT record IDs of each platform to xe_vsec.h
438a882319c7 drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
4b00bd3370f6 drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
7ce9ff34caf2 drm/xe/pcode: Use xe_pmt_read() for the pcode version
ca4791f2a8a7 drm/xe/debugfs: Use xe_pmt_read() for the residencies
fb85af872e02 drm/xe/vsec: Remove xe_vsec_get_guid()
5a07c6a797cf drm/xe/vsec: Add the PMT telemetry samples per GUID
-:88: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_size' - possible side-effects?
#88: FILE: drivers/gpu/drm/xe/xe_vsec.c:806:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:88: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_lsb' - possible side-effects?
#88: FILE: drivers/gpu/drm/xe/xe_vsec.c:806:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

-:88: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_msb' - possible side-effects?
#88: FILE: drivers/gpu/drm/xe/xe_vsec.c:806:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}

total: 0 errors, 0 warnings, 3 checks, 176 lines checked
04d1b3ec43d9 drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
189252c8df96 drm/xe/pcode: Read the pcode version as a PMT sample
b74fccacb5b0 drm/xe/debugfs: Read the residencies as PMT samples
fc06f1b6acf3 drm/xe/vsec: Make xe_pmt_read() static
08af0f9d7506 drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has none
47477c22c22d drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry has it
0639dfb1c31f drm/xe/debugfs: Read the CRI residencies at their offsets


