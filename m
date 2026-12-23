Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF63606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:47:49 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6092810F036;
	Wed, 23 Dec 2026 09:47:49 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0452A10EB58;
 Wed, 23 Dec 2026 09:47:48 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Fix_the_BIOS_FB?=
 =?utf-8?q?_takeover?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 23 Dec 2026 09:47:48 -0000
Message-ID: <179801926801.53260.8404018718902722064@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
In-Reply-To: <20261223093947.2381297-1-suraj.kandpal@intel.com>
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

Series: drm/xe: Fix the BIOS FB takeover
URL   : https://patchwork.freedesktop.org/series/182566/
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
commit 5660addcaee3c1007a101119f1440c7e999c17f4
Author: Suraj Kandpal <suraj.kandpal@intel.com>
Date:   Wed Dec 23 15:09:47 2026 +0530

    drm/xe/display: Bind the initial FB at the firmware's GGTT address
    
    Now that the initial FB isn't assumed to be mapped 1:1 anymore, its new
    GGTT binding can end up overlapping the range the plane still scans out
    from, and overwrite live PTEs before the plane gets moved.
    
    Bind it at the GGTT address the firmware used instead, like i915 does.
    The PTEs then keep pointing at the same pages and the plane doesn't
    have to move. If that range doesn't fit in the GGTT, the BO goes
    somewhere else without overlapping it.
    
    Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
    Cc: Maarten Lankhorst <dev@lankhorst.se>
    Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
+ /mt/dim checkpatch e01fa3523da0eecd03ae028b0ad9f5114de8580a drm-intel
ecc8389dd9fa drm/xe: Derive the initial FB stolen offset from its GGTT PTE
-:13: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#13: 
  Failed to create bo phys_base=0x00000000fdc00000 size 33177600 with flags 430: -12

total: 0 errors, 1 warnings, 0 checks, 34 lines checked
03feb0fd649d drm/i915/display: Reuse a shared initial FB before allocating it again
dd6edb8bff73 drm/xe: Let callers pick the GGTT address of a fixed BO
5660addcaee3 drm/xe/display: Bind the initial FB at the firmware's GGTT address


