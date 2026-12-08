Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FB5606A684
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:55:36 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEF5010E0B1;
	Tue,  8 Dec 2026 14:55:35 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3D8C10E0B1;
 Tue,  8 Dec 2026 14:55:34 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/nvm=3A_Re-Initiali?=
 =?utf-8?q?ze_nvm_aux_device_across_PCIe_FLR?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Riana Tauro" <riana.tauro@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 08 Dec 2026 14:55:34 -0000
Message-ID: <179674173499.4569.6463311540182199035@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208144830.970531-2-riana.tauro@intel.com>
In-Reply-To: <20261208144830.970531-2-riana.tauro@intel.com>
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

Series: drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
URL   : https://patchwork.freedesktop.org/series/180807/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
25040e3654c74c4727bd167bb14eb5499593d6b0
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 5b5f459ea4cbda4e223096007491ed6af51ae2f0
Author: Riana Tauro <riana.tauro@intel.com>
Date:   Tue Dec 8 20:18:31 2026 +0530

    drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
    
    The nvm auxiliary device provides access to the internal non-volatile
    memory on DGFX. During a PCIe FLR the device is reset and MMIO is
    unavailable, so the aux device must not be left bound while the reset
    happens.
    
    Unbind the nvm aux device when preparing for FLR, and re-create it once
    the device has been fully re-initialized in the resume flow.
    
    If FLR preparation or re-initialization fails, the device is wedged and
    the nvm aux device is intentionally left removed until a rebind or bus
    reset recreates it.
    
    Assisted-by: LLM
    Suggested-by: Alexander Usyskin <alexander.usyskin@intel.com>
    Signed-off-by: Riana Tauro <riana.tauro@intel.com>
+ /mt/dim checkpatch da8005aa2606e011e6077a5bc49fb0e97117f2ca drm-intel
5b5f459ea4cb drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
-:18: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#18: 
Assisted-by: LLM

-:18: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#18: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 56 lines checked


