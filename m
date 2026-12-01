Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD1A606A322
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 18:44:08 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 254A910E9FD;
	Tue,  1 Dec 2026 18:44:08 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B940A10E9FD;
 Tue,  1 Dec 2026 18:44:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/i915=3A_Implement_Dis?=
 =?utf-8?q?playID_based_VBT_panel_type_detection_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ville Syrjala" <ville.syrjala@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 01 Dec 2026 18:44:06 -0000
Message-ID: <179615064675.20021.10011160133126828446@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
In-Reply-To: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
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

Series: drm/i915: Implement DisplayID based VBT panel type detection (rev2)
URL   : https://patchwork.freedesktop.org/series/179566/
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
commit fc6a845a898de0945c173bbeb025ef79c750f74c
Author: Ville Syrjälä <ville.syrjala@linux.intel.com>
Date:   Tue Dec 1 20:14:26 2026 +0200

    drm/i915/bios: Use is_panel_type_valid_or_pnp() for the sanity check
    
    The sanity check WARN in get_panel_type() still hand rolls the
    panel_type validity checks. Switch to is_panel_type_valid_or_pnp().
    
    Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
+ /mt/dim checkpatch 84c2801ba68c91f613802f666010676d07847116 drm-intel
2e0a95e9dfe4 drm/edid: Introduce drm_edid_get_displayid_product_id()
0eec9fd7c8f6 drm/i915/bios: Attempt to match the VBT PnP ID against DisplayID first
-:24: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#24: 
 [drm:pnpid_get_panel_type [xe]] DisplayID manufacturer name: NRA, product code: 16826, serial number: 0, year of manufacture: 2014

total: 0 errors, 1 warnings, 0 checks, 131 lines checked
10c61fcd408f drm/edid: Have drm_edid_get_product_id() tell us if it found something
025a54062726 drm/i915/bios: Skip VBT PnP ID match if there is no EDID product ID
fc6a845a898d drm/i915/bios: Use is_panel_type_valid_or_pnp() for the sanity check


