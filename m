Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85382606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:19:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CDE610E7CB;
	Thu,  3 Dec 2026 20:19:22 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A19C10E7CB;
 Thu,  3 Dec 2026 20:19:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Read_the_PMT_te?=
 =?utf-8?q?lemetry_samples_as_defined_per_GUID?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 20:19:21 -0000
Message-ID: <179632916116.36825.1423153619279990100@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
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

Series: drm/xe: Read the PMT telemetry samples as defined per GUID
URL   : https://patchwork.freedesktop.org/series/180463/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 15fcc122869f9556945670178e6f6c0f33fbf089
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>
Date:   Thu Dec 3 15:10:19 2026 -0500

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
+ /mt/dim checkpatch eb69f50b19853224b27973de6286c9abf9f928af drm-intel
7cf8fabed43e drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
372033381e2b drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
2a20d920adcc drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
7bb9a6361be2 drm/xe/pcode: Use xe_pmt_read() for the pcode version
cb9d8791b380 drm/xe/debugfs: Use xe_pmt_read() for the residencies
56f60e31e047 drm/xe/vsec: Remove xe_vsec_get_guid()
18caed920896 drm/xe/vsec: Add the PMT telemetry samples per GUID
-:76: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_size' - possible side-effects?
#76: FILE: drivers/gpu/drm/xe/xe_vsec.c:783:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)),	\
+	.lsb = (_lsb),								\
+}

-:76: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_lsb' - possible side-effects?
#76: FILE: drivers/gpu/drm/xe/xe_vsec.c:783:
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)),	\
+	.lsb = (_lsb),								\
+}

total: 0 errors, 0 warnings, 2 checks, 164 lines checked
8935597b56cb drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
295a08053781 drm/xe/pcode: Read the pcode version as a PMT sample
08ceae00fb20 drm/xe/debugfs: Read the residencies as PMT samples
2808bd70120c drm/xe/vsec: Make xe_pmt_read() static
86db742f89e1 drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has none
a907891a1934 drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry has it
43afa48af50f drm/xe/pcode: Read the pcode version as defined in the PMT telemetry
15fcc122869f drm/xe/debugfs: Read the CRI residencies at their offsets


