Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0EF606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 17:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=kl/UznEM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D13D112111;
	Tue, 15 Dec 2026 17:14:02 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFC8A10ED4C
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 16:37:09 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c5273da69b9so168165866b.0
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 08:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352627; cv=none;
 d=google.com; s=arc-20260327;
 b=c6CBUrsoaGzdBWVdPudRVcRg5NGye1qsYa5QMvnWMjNNacWIdPXmMyOZVc9ueHNm3i
 XbcLNexgwF9fdE6BDjZBF0TzHv0qN0jmwXP/wJXxNhh7VNarV8Y63oF96YivGlbVwudR
 6viWq/n0tqUq7GTGEdebvtXGad3AYt251/gxm2jbw1Lpjkr3XgQg1MpmqX5NtKc/LrLv
 niUeSTvTwk7VDyDykKK4qQ4UmNLJshNS+6RmSC3iNo30O5VirEoXmOse/ERfaJQc91Yo
 se0zf1O+8JQ11nCitMPixhldGUe1DSWjUrCxJkVeTUoxveL13CyoEj/pVmOYbVgU/kQk
 7UAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 fh=SWcofqK9ry4dQgkJrOxk2XWdpIjlBR5fl1hmSf0mus4=;
 b=TfqBmRQJv4Tzxktfrk5fQhV21qbmx3ERnLThQstTga6mYoJ7++vTWb32pf0t8LLi1h
 qWQ/3JA4yUW45XdQ/MoJ6wbl/XAU8454jMLS9hhWHG7RJfkRu0+G0TwUtcrjdwMqhSQz
 olXi2YSr5+GCZKYBHkghek0bTwJ7YaYl9QEn2tGV7M4tEd4HaiRI3YCPq4vM+ZOkcRB3
 n5fUlrJDyYas0L05u+mps3F0nOIumhxCbXf1Xlo0vq2X0pCQU3BMLDj97YlhasWCIohK
 UZuPOXTogm9JcSzlL3x/EX97m26e7nvQ9BXjMFmCLHIPMkdq+yaxQ4+JQ2592mAivbsA
 qo3g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797352627; x=1797957427; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 b=kl/UznEMmSRuHSCA1wD5skEwPz0h/Ovj9FZ9tOYa82sfS1HZVH5fCL+U/h0xJHW6Qh
 UMv72Bb1My13LXbPr2PLDvAwKP4kATFnHd7oJeml4UUkwsX7V36nvbifY3WG44T0Hc/y
 RtJDB+eb7Vp1WYGNVmJhFNkYWGB6TfArTsFl7p92Dlo8MozXiEpQ/7Ndb3ZEYOJ2KZ0Y
 nZ0dYSLGQ4AP19CWxZOZBCZ+xAk/VFMf3oiPGjVqytXnMAKZLgsxFkVes0/Ewhmwe7am
 ade/SaW1r46/Cq/Ks6ZCB3CZvhw4MKp6uOLK7fbm+VmMCI4K8H1+g9dhYo0JZFKgImdd
 Rgdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352627; x=1797957427;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 b=ZGzB3mBwy9avKEsdbvcblgaMOzIyDJlrASpJIUygrER95d+w0SKmBhkfjgVI5sv4Gx
 4AOSyRvfn3a8+2tNbkLuBdgmplA0jWMYw+XdkBOTmSVqVBI7ECGcBPdO61Yej6o1nNam
 igq5ZGtOHLnxXs+Vo6KlkRCwraCnvITR7SVMl2KRC2qcXSXiB0iD7gxl6C3DzersC6nm
 APG3VyUz5UtvRXAKJm6TD0XBbUpmKo7Y4orb6J7kkarkbMCJZ8m2IG1kErFfzFZ72Vuz
 HGywl5vkEszDWSNTRFlF2GAwyMqEUbfj6+BGkdRVJ8Zf6egTDWPxWuY94Vs+RG03JijO
 Bm7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFUwuz+oPh1qWaM+/RgqaNqxU+kqYJeV9Va8IE6A7ssEXOnflXcioXLAMojxk+fRH0TPIpGOcEQXw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9mCXo1/2wnYrLrwYGQPu6FgpTVdSwaj7vk+VD7df40PM6PKGxX
 JDNNL863r6eI/Nf1ednB5S3Vv6UoSp110GGYV+0+je5B+H7fKIPG3NjCoh5pdmpZQeXDGuQGwlY
 nqHyCLHY+EUnukvX5l+A/sxT5FdGIbyeFbRUJ6Wh9
X-Gm-Gg: AZFdTZe8HHMgIGjGHDnjjxSQ0dODrtuAtThloE3lxK2WqPP6qIckT5F/lv+4JAsmQ4R
 ZwnReLclKpHee+aX1C4neuOR3LPu/dOxyaZWUYpLibg6hCFUxfl88lYMXCDmJUIom6s0uNpkgD8
 17IYIISbl4VWU5X5l0l0PA9qhryfZuPxd+66r439LvtF9LJHZlMqzWOMLubv4mWcptRAvErhD4G
 chPxzUoPue7WdUGdCO8Zg1cSxqAeStwyuXigF2Ef0FInoRpMtzw3gqLDynuqZb0pwCFWteRg9ZK
 IDtnYkkFlToeaohayqbj96nwqB8kFHu0honqDl16upIp7SvkZWJt5/w2rh85l7oJfWhhwkOTnLV
 1lqvLdMZThgDgxXYQkawzwVI8TLTXH/SZVEgM4gpjM2VntkgXiCxLLdbKBuoUxofcQykYWRJIJm
 qDi1Cmy0c2yv5ovG1U3wPWM5L8k+ERvD2FGBVrVfti0xS/yG0Fj58dirU=
X-Received: by 2002:a17:906:4fd2:b0:c55:90dd:4ab2 with SMTP id
 a640c23a62f3a-c566e261253mr15414266b.3.1797352626738; Tue, 15 Dec 2026
 08:37:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com>
In-Reply-To: <ayFkUqImPsDgcfkU@intel.com>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Tue, 15 Dec 2026 17:36:54 +0100
X-Gm-Features: Aa3M54qAEJJMxjfPPkVaNhv0DlhhK70aJtldoGgPjzYwOuHSRG8neO82bB-BNvc
Message-ID: <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
To: ville.syrjala@linux.intel.com
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com, 
 joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com, 
 simona@ffwll.ch, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 17:13:42 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:01:22PM +0200, Ville Syrj=C3=A4l=C3=A4 wrote:
> We're not going to add these kind of fastset hacks back. They are
> basically unmaintainable. The correct solution would be to actually
> implement proper SSC support.

Hi Ville,

Thanks for looking at it. Understood, no more fastset special cases.

I'd like to add proper SSC support for eDP on the SKL DPLLs instead:
set DPLL_CTRL1_SSC, account for the downspread in the M/N values, and
set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL. Then the state that i915
computes is the same as what the GOP programs.

Which signal should decide when to enable it? On this laptop the GOP
enables SSC, but the VBT has lvds_use_ssc 0, so intel_panel_use_ssc()
(what intel_cx0pll_update_ssc() checks) is false. The panel sets
DP_MAX_DOWNSPREAD_0_5. The VBT general features block also has
dp_ssc_enable, which i915 doesn't read today. Should it be that bit,
the DPCD bit, or both?

Thanks,
Andr=C3=A9
