Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A195606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TDgA1X20
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B07410E383;
	Thu, 10 Dec 2026 20:49:40 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E0B110E383
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:33 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d6121736so4249656d6.3
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935772; x=1797540572;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V0EwBVd/+36qMAehpsiQ0g5BQXx1L5EfYG/74ZPZ71Y=;
 b=TDgA1X20l/4r2HhGhpRnoPebc24onSnji4tiWEKHL5eRlBEkiKJ5VnEbFY9TjHNxIG
 v6gIpgTgV2TVNAm1Uz4O2jED2JyrBjIw3n/AsOcAtBClUOm16ZtvxPQzXLzKU06EWQLh
 a5e+ga6pIPM9xspz0X/UFlWZbeSbiNNffdpUKVEzOjAiYKfYqbyjnV4D+jXZe8wacvYP
 Ppr5mvjQJy0vlnxaAXifaDjhufT23bxZDXysxdQHY8IboDbm4PCUpVhbJORDcvL/4OIx
 2WkbL1Birxc595hjVIEEnHEeeDiqjim6qo/P6T+fMVuv6hpu9eqg7umo+QhYpdpZHBSc
 qk6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935772; x=1797540572;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V0EwBVd/+36qMAehpsiQ0g5BQXx1L5EfYG/74ZPZ71Y=;
 b=LTONNHkyFNah7AvuPdXG14TSYRMx1MwlQbYc67c+R0if0r6t6i/7Ig55NL9DAVTGQP
 kfvhmwDn2rrOnefn1izhE4LH/HcKD5ad4Gg5AmAmXGDbqmmTN69qEY25FFsWRg16KZGq
 ZRdD601/2s8V/hFEEOZ85TYbXcQbXpJJQgdZqFNGDuNOIgNNscUSjN18GorG34vgVptg
 5ChEhfU0Mjd4Qlvt5xosJbexE5h9zLRoxZBnA2aX0cRHLrHPFm20PW45Ry8BfuJBJ8zn
 2+44qHlFhFpr3uC1/gr3KU/E3utv1xoSVYkLWvfZ5wXup/2b2Dg1y/IdIXZri01znqoT
 tsLw==
X-Forwarded-Encrypted: i=1;
 AL+hErHNZ2kvbqRGj8blU1EEtx9eT1LRTmamc52JHOhvhpQ5wFS17Vml8xzByvbjFIxJBsSyWh+1IRKcag==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkQuFJ+iRLqHBpKYvTArPamRLqhvYxg5jVdmzOQAr1zfwutLP8
 PbBUFAu51rLuzofGfarwCMOLkiWYLN9rZvgUssQpDiuhQ4MDAPtKJ6lkf2SYfK1bT9h2UKpyEDa
 J8qD9kiPsFDFpXQ==
X-Received: from qvbn20-n1.prod.google.com
 ([2002:a05:6214:6294:10b0:921:19e2:33f4])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:438a:b0:921:dd0b:1c with SMTP id
 6a1803df08f44-923e5762fc3mr4681216d6.36.1796935772193; 
 Thu, 10 Dec 2026 12:49:32 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:31 -0500
In-Reply-To: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204931.1268986-1-gildekel@google.com>
Subject: Re: [PATCH v1 0/8] drm/i915/color: Fix plane color state tracking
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

Thanks for picking this up and cleaning up the per-plane state tracking
upstream. The overall approach makes sense and lines up well with what
we have been carrying downstream.

For follow-up versions, could you please also Cc Vidya Srinivas
<vidya.srinivas@intel.com>, Khaled Almahallawy
<khaled.almahallawy@intel.com>, and Sasha McIntosh
<sashamcintosh@google.com> (added them on this reply)?

Left inline notes on the individual patches, with two main items for v2:
1. Fold patch 1/8 into (or after) 8/8 and drop Cc: stable on 1/8 to
   avoid the DSB overflow window when an unchanged 3D LUT plane is
   pulled in during DDB allocation.
2. Cover firmware-inherited fastset resume via old_crtc_state->inherited
   in patch 6/8 (and specifically avoid intel_crtc_needs_fastset(),
   which regresses runtime fastsets like seamless refresh-rate switches).

> Wrote some (not-so-throwaway) tests to validate the series, on Nova Lake
> (xe): an IGT subtest [1] and a tracing helper [2].

Please also consider sending the plane-color persistence IGT subtest to
igt-dev so CI exercises it going forward.

>  - Second problem: function tracing of the same run shows
>    intel_color_plane_program_pipeline() called 0 times over the 20
>    flips, against 20 without the series.

Because 8/8 removes per-flip reprogramming, it would also be good to
explicitly verify that plane LUT RAM, CSC, and the 3D LUT survive
PSR / Panel Replay + DC5/DC6 between flips. Enabling pipe CRC forces
PSR exit and disables selective update / Panel Replay in intel_psr.c,
so the CRC subtest alone cannot cover that path.

Assisted-by: Gemini, Claude
