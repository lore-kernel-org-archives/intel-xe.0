Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6424E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jum1V1IB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EEDB112EA5;
	Thu, 10 Dec 2026 20:49:50 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E9B810EDD6
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:44 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-91b937ecbb4so3287226d6.2
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935783; x=1797540583;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MW9wzlbPuvr3aztI5kuNrgVFiW2NzdOVnDEUIQBH8EA=;
 b=Jum1V1IBWyk0EEcHILANhG92XQVUb2qOBPgtN/WgY32aEsjzmRuGK5Rc33ZQ+5EiCX
 xOGhWn0LBCVHC41fERQgZM6MYapJpeo677rs4005TNGB7kLVQjIEGeJ5A6gvLgsLQJv0
 Mc8MfCoXgRtLZ8W4mvb7UoU9VkQfRDE5vEJAl5jucyJyeC5Sv8xuA+6zYkSLQMdg2lH1
 f11iXzs5Z7s5fKLpqGRJSS3VlFV1un9Jn8UYlLAyaXiDurE/nj5ZkmSLav999W+IyApj
 sYNE4WLnuVI9iP+rSPey0mMzGsvJ79nZZrkXDVqeJIkAUoGfbHCbJZ9cstQm6UtUrt+e
 aiag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935783; x=1797540583;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MW9wzlbPuvr3aztI5kuNrgVFiW2NzdOVnDEUIQBH8EA=;
 b=XCmEnHT2AQQ4NHICBCWFaWoMAnHaAKeucaYvfpoQZtcWNJG1m0qDJaCVjRAtGlseBO
 CH8WuZf/gvetrmYI0x2hcaRNkqnAivrRfc+kS3q6PFw8Xu2BONyxn7MeV5xuxckEnyHu
 jG4masuvJckPOmgu2tioRxq3a6nuCuxpPd+WV0ZSqHg0GdtO7G8bPcE2xMDqxS5D/nLA
 TBZiEmSEUELQEepuiKWTEozLCE9n5uasmI4yElPP7zyMzjmOzq65wsjyLgXAv6AG5dw7
 C9PPdLxLxVDxyLYYql/bbBHEVqtWqFEJjgs10CL/e2P1ruZyE1YTyoncqrneg9uTgYd9
 V1DA==
X-Forwarded-Encrypted: i=1;
 AL+hErHVOpXWv8o28JkQ1upE28qNPwH8ZEIjCQsDoyimPp8cCpwB2p/7dHVLVLYRSOEFS8OMlISP7stOBg==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uET4giUrVU7LOwwg9aBSzgq2Vb9Vm7M6aRiw1VZGh+pI93EdI1Y
 2c/dODW3vXMQNZLOWD41+yk2gTd3pIWEznXUEZdoG3KAWNDoaBSMi83mlNUkjymBXcGPPKSGtOD
 2d0JBMtm44/w6GQ==
X-Received: from qvbep19.prod.google.com
 ([2002:a05:6214:18f3:b0:923:b443:b8a1])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3c9c:b0:923:dc33:3ed8 with SMTP id
 6a1803df08f44-923e52a98bcmr5055926d6.14.1796935782951; 
 Thu, 10 Dec 2026 12:49:42 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:41 -0500
In-Reply-To: <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204942.1270368-1-gildekel@google.com>
Subject: Re: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on crtc
 state duplication
From: Gil Dekel <gildekel@google.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>, 
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Vidya Srinivas <vidya.srinivas@intel.com>, 
 Khaled Almahallawy <khaled.almahallawy@intel.com>,
 Sasha McIntosh <sashamcintosh@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

> Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
> Cc: stable@vger.kernel.org # v6.19+

Please drop Cc: stable here (and fold this patch into or after 8/8).
In a stable tree carrying 1/8 + 2/8 without 8/8,
intel_plane_clear_hw_state() clears hw before rebuilding the blobs, so
drm_property_replace_blob() returns true on every flip of a color plane
anyway. That means 1/8 gives no flip-path benefit in stable while
introducing the DSB overflow hazard below.

> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
> index 8badcd4c04ae..0f810461d3fd 100644
> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c
> @@ -269,6 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
>  	crtc_state->update_wm_post = false;
>  	crtc_state->fifo_changed = false;
>  	crtc_state->preload_luts = false;
> +	crtc_state->plane_color_changed = false;

Seconding the DSB overflow catch here: between patches 1/8 and 7/8, if
a plane with an active 3D LUT is not in the atomic commit and
skl_ddb_add_affected_planes() pulls it into update_planes after
intel_plane_atomic_check() (for example when enabling or disabling a
second output reallocates dbuf slices), plane_color_changed stays false
-> commit_dsb_max_cmds() allocates 1024 cmds (2048 dwords), while
icl_plane_update_noarm() still emits the 4915 plain 2-dword 3D LUT
writes (9830 dwords). assert_dsb_has_room() then drops trailing
instructions including intel_dsb_interrupt(), causing flip_done
timeouts.

Because 8/8 depends on patches 2-7, moving 8/8 before 1/8 isn't
possible; folding this into (or right after) 8/8 keeps bisection and
stable trees safe. Alternatively, sizing the commit DSB at commit time
in intel_atomic_dsb_finish() from the same predicate
icl_plane_update_noarm() uses would guarantee check-time and
commit-time can't diverge.

Assisted-by: Gemini, Claude
