Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E73606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=neaWfjHX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C784F112EB8;
	Thu, 10 Dec 2026 20:50:02 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E367D112EAA
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:55 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f2005ce21so33472585a.3
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935795; x=1797540595;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UVxnb2t85uFdS1YD2xJO2woD9H2igXYahyDsO6TRReQ=;
 b=neaWfjHXg9LN8Jt+9Yi+qFCz15T5DGcjCih+Y9SzY2xf/dF4CNGElvKWJCjpkh4n2R
 7Tz8ctXb6DLnf6QFs9fCff93djMepyL5n6TCnzD3v9XUy2RfvKfNgs3HFrhkBH5MiQSv
 +Emt+DWSAvLrfhbG/KZLgii8Jxx4DSb0bCgrjkdjfkM/vnLXPMzjtCWQNRLO3wvqIjUr
 OVcIyzc1Aq5K6sPaTwO+qPhmXYkwa5UfAE7VGp6H0jZoh42+dxTg0f9of262gJO6Qgna
 vcKVjdttTZTgMygvotmMqoSIpgH7xFO+s1kXb4l3atilB8x3sOZrupjNTMRQVjcenMmQ
 Egxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935795; x=1797540595;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UVxnb2t85uFdS1YD2xJO2woD9H2igXYahyDsO6TRReQ=;
 b=Qo1+TWMYSxGQd+Xck4ns6D3HOcMgiA+2On1s74w4IwJmcPuS3niNVRmLRukzSTU/Pp
 ewQYB9jpqjA4I9eewKdGR+1P28ksk4fnQarM7QkdjaJkYV2uP8EoSThnP7HvH/O5ygU6
 6qn4plqpWJtTdMR0MdSUVPHnYLf5fqKo9rbOC9PGLKEJd4/cSG0MGR2xkikaezp3N3qi
 YLR6+Wnr/SicC8yjy0sIzQ3H6qv54Hq6DzXy6FaTMDJ6uuUvulqhcHyvF6Ih2Ih2emaH
 FzhqRxCiVNHEcdO0AEKgHRgSxRa+do1TdYfr6uL8qzJwPnLGk/AWmDauWFwmIH4GWF5c
 lk9A==
X-Forwarded-Encrypted: i=1;
 AL+hErGsM7mGiSctXkwbD7yjWcjbJSd51IXXKXXFvOnMx3K4SFYMaVB1z4pcaRSkPStObkNgPnr3Ok4xCA==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/5PKLn6YY/oU18XKuJf5BsCTesVXpWH4EwTbldFExUhGSq9Vy7
 M4wLlBnVr6RCeR9Is6Ccwmb2o2DDbCGTZNjauahsm7JyqG0qB9uNgynVBrzegWXBTahn9uqYtRE
 sLQYsssXWL3pzpw==
X-Received: from qknuc9.prod.google.com ([2002:a05:620a:6a09:b0:93e:943c:1b4b])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4550:b0:949:7069:3f9f with SMTP id
 af79cd13be357-94ae6d2ca8fmr41393785a.41.1796935794623; 
 Thu, 10 Dec 2026 12:49:54 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:53 -0500
In-Reply-To: <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204953.1272411-1-gildekel@google.com>
Subject: Re: [PATCH v1 8/8] drm/i915/color: Skip plane color pipeline
 programming when unchanged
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

> The 3D LUT control register is still written on every update,
> only the table writes are skipped.

Unrelated to the gating itself, but worth checking while testing 3D LUT
on Nova Lake: icl_plane_update_arm() calls
intel_color_plane_commit_arm() for every universal plane, which writes
LUT_3D_CTL(pipe) with enable = !!plane_state->hw.lut_3d without
checking whether that plane owns the 3D LUT colorop. If an overlay is
armed after the primary (or in an overlay-only commit), it looks like
it would write 0 and disable the primary's 3D LUT. Worth testing with
two active planes.

> @@ -1580,7 +1580,9 @@ icl_plane_update_noarm(struct intel_dsb *dsb,
>  	plane_color_ctl = plane_state->color_ctl |
>  		glk_plane_color_ctl_crtc(crtc_state);
>  
> -	intel_color_plane_program_pipeline(dsb, plane_state);
> +	if (plane_state->uapi.color_mgmt_changed ||
> +	    intel_crtc_needs_modeset(crtc_state))
> +		intel_color_plane_program_pipeline(dsb, plane_state);

Hold off on adding intel_crtc_needs_fastset(crtc_state) here as
suggested by the bot reply. On runtime fastsets (such as seamless
refresh-rate switches), commits run via CPU MMIO outside vblank
evasion, and rewriting plane LUTs during those transitions caused
visible flashing downstream. Handling inherited firmware state via
old_crtc_state->inherited in patch 6/8 covers the fastset-resume case
without regressing runtime fastsets.

Also, as noted on patch 1/8, folding 1/8 into (or right after) this
patch avoids the DSB overflow window on unchanged 3D LUT planes.

Assisted-by: Gemini, Claude
