Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AA7606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bnxlnhM8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3971E112EA0;
	Thu, 10 Dec 2026 20:49:53 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7B01112E97
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:45 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923c287b30eso4690866d6.1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935785; x=1797540585;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UAsER78HidkJQJAl7M1+xJUGbLzAj6y8mv9fS28Aa1c=;
 b=bnxlnhM8Ebs75ncFVB3xgYv9Wtt2xnP0mCzlociJhkUvS9O9zw2gPAWaFFV6lN9MW0
 QOY96UzmVAuig7jALfNKv5tWP5vlbaHr5isNu2hTnPyon11zEfZG1xM2dq9+IRQpgtCv
 earppLnpYEbyotHx6HHA+d9TVaK60yyEoHlstzbwnShxa+gxD+92WzQazSgIPRf3zzZ9
 RkcA+VTmbV2me974+wBGbGlebdTsMn6ZUritN11kPTEc0McM0Aycqh/wa1hReh86jhf1
 GFU0rGe8ErJAcHhyFPakcc2VdV4dJ2LgRbu3EnJNGzLN8no6s7Y9E7salazW/7EZLTiJ
 jrVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935785; x=1797540585;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UAsER78HidkJQJAl7M1+xJUGbLzAj6y8mv9fS28Aa1c=;
 b=mX2VFiRNRCcwtr1oqEqI8nBlQ1CbO9aBE9PlBDmMJ9l+opqdiw3bNwI184djum35yc
 k+zQ9KJkV/spbheX58qVGOz5vErfdtjlZwq2u6Dp1oOxMOmvjghFU8SKKMCadlyPZgWQ
 qaaog13z8mVizd20GEsnx3SULmMWWR24IqDb8btSI/EoOIAdUkjD1iryIGUU+TyOtd/p
 tWUDDip2Z/1m4k3ulZKb/QShVon8fRaPhpZ8KdZ793RXZ3wa0N0qen7M7ivnkpt7rhoe
 B8/w8bV+FqN/VONywfiwJY9puSk6qOK6hAHSVZooUpJFMNddBYII4baNDG9ayTh4bhE8
 nfPA==
X-Forwarded-Encrypted: i=1;
 AL+hErFzdhhil73xVzZPZ4PB8itlwMw10icgsmrxbBGYcUbNomAmTLk806fmRwQmHDfGMOfF21aYlxW8lw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/OoDdC7ptBzYe15mgO/g5hThb6ayrA8WR9SFNQyQhaZ+wHg0up
 klsAGhoQ6tqvsaOimWBAG8ypRU/8XsOl6FEkneD9/GeTKNy0PQV0ZwRmVWRk8sSHC1NNaPqE0Bs
 EAncMFzd3rzug4Q==
X-Received: from qkcbb2-n1.prod.google.com
 ([2002:a05:620a:6e82:10b0:945:fedd:e5df])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:45a5:b0:949:bed0:b895 with SMTP id
 af79cd13be357-94ae6f0b917mr33180285a.72.1796935784649; 
 Thu, 10 Dec 2026 12:49:44 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:43 -0500
In-Reply-To: <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204943.1270699-1-gildekel@google.com>
Subject: Re: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into the
 atomic state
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

> Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
> Cc: stable@vger.kernel.org # v7.1+

For stable backporting, it may help to note the two colorop core
prerequisites: commit 0d9710aeb695 ("drm/colorop: Preserve bypass
value in duplicate_state()") [1] and commit 235b333e2878
("drm/colorop: Fix blob property reference tracking in state") [2].

> @@ -994,6 +995,13 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>  					   old_primary_crtc_plane_state,
>  					   new_primary_crtc_plane_state);
>  
> +	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
> +		ret = drm_atomic_add_affected_colorops(&state->base,
> +						       new_primary_crtc_plane_state->uapi.plane);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	intel_plane_copy_uapi_to_hw_state(state,
>  					  new_plane_state,
>  					  new_primary_crtc_plane_state,

Optional nit: since all colorops for the plane are now guaranteed to be
in the atomic state, intel_plane_color_copy_uapi_to_hw_state() can
switch its nested for_each_new_colorop_in_state() loop to a direct O(1)
drm_atomic_get_new_colorop_state() lookup.

Reviewed-by: Gil Dekel <gildekel@google.com>

[1] https://lore.kernel.org/all/20260310113238.3495981-2-chaitanya.kumar.borah@intel.com/
[2] https://lore.kernel.org/all/20260312204145.829714-1-harry.wentland@amd.com/

Assisted-by: Gemini, Claude
