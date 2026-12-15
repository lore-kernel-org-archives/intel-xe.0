Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE4B606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 00:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8lxl1cs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17F8410E760;
	Wed, 16 Dec 2026 00:59:35 +0000 (UTC)
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com
 [209.85.217.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C375710ED61
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 17:46:31 +0000 (UTC)
Received: by mail-vs1-f53.google.com with SMTP id
 ada2fe7eead31-7d2dc1ac787so308118137.2
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797356790; x=1797961590; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QZHCJOwYFxIITe5S8oWYAWk7HDxfnHgNOlNEe3MHQNc=;
 b=U8lxl1csHdFEKt81ImxRCyxaKh932SJPgita+E7lIjuVm2JKbxg4PLECQGHCVqcoVb
 ssNDHZowcf5Krws/ZjjATH5VF1iD5JdYEYux3l+Vo7Fy3d6L+P32UvN9dmHHFN8C6fG/
 uc6EWvA4pmH5MmkAkpIp1qIXGuNhArRV1sM+T3xpLvi5pkdMIugp4ltoG0E2l9EbcRhD
 vvz/BFWeFK/BkpfDEtcFbQzW8YOLfk0/zAQcjtoVkFkzp0kRyp2TVpRBUgIqTdccdqEG
 wddQyv9OK5QT2xQsKDQxXTCklJlE2w0NmaOpmVfe8hDqBoowYlxpAecczaWR3clX8Yd1
 NPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797356790; x=1797961590;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QZHCJOwYFxIITe5S8oWYAWk7HDxfnHgNOlNEe3MHQNc=;
 b=NyycqktFothYAcq/0GR216OgtLN8dzNwohNWzgSqCPRhuepvFKLWL+CewLi9iMEtFM
 gclGESBqXEWsw/g1ztDfpRzMlnHkDKl6e/op/u2je3H98kHuB7DbbQ7jtZeZ9SR5Vp/P
 +IdAx/RacGgr4Ii02Z2IZrLKH5vXJTU7uQSZQL0+nDslkrjKwbH0eyQuYCnHhZcBY5Cr
 q0EcI/vUsyLBUq3N7XenqqK0erxuQqCxrk7XTZIYd5CxFMw6CMb9oJwkgIdQ73qUNnNF
 7FeYNZyen4Hnyro4UgWz2CP/odXrUkfMQlcsXwlynfBBfyriNbeYfq9k0roFBC0pPp6k
 LOJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGYd32HE+FqjOiQLzbM1AmnksKjhBDIjiQAeYf0ChINFSqMaMyRyijJrsw+xxggv81tS+XKX/Mb4w==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE70M6OZR9dug3Cybr6y4UtzEy/gPgUW6Wu1FYUnn4pcI2t3EBt
 O8Go0g+Ywm9ObjB9zCqmP1k6UpIQcHTskN9lhBCa1N/QT4t2zGjE5/gK
X-Gm-Gg: AZFdTZcX2sun8XYc2W9WlbBo5O+QG5anK8FRvS8/FmcZyMrMPKnkMAEdtSvBKpl8cD4
 G1mCJ+7G/TfN5cVTpp9gJi7Z5n9dav4GiaAe6N23w9SrH3B9XPsYV5Ws6gy5LJax7MoGUzdI0FM
 MIuzOhbPUydvG9ORxdRV32CECUyNdcUYulYH9d9fBhyor/ipBH3nCgwf9yh5xbpdRW42EYG2nrv
 ycJqT0f6KrLAxWvXzYrIdOuysLwfCuf4/DOC2g8oH/pTkbwqdxAc5bYMimWalx1+Vs0AQKpvcCz
 pSUj+0xLXMaW1Wf11SWNHnZdD2ts6tLCEViteQp3FRRxnMEM5EjP/Ibac8KxWDHH++1+Gy6ePjG
 /J5i6bFyxcBJuW3HqbNafu5rw6T8QRe2PWUjcYca8HpTpk5eFLagTYhPAJfIqUpmzl1S9ZTgKKZ
 ZSICG6+oX4w726whb3Y/c9ItyCXZDwiOCf460hGxZ5/J0x0j6JqMiEjj0FXT5F7MTr+TOPfhtDS
 xOgKuAOSWrGpobg0EvTrPyJLpaPbS+th28eCeoCg2jiYgC1h8pP7+h+4YsBNIi27Qt/qu5D1V0N
 8F5oXHRjsDHU3hBmezdDgGKNdlOftjGMx95oBmxKBe/kIi5EV0+y/K7/A0eVylSVEqCmhMWnTLO
 2spSPLBxlf4TiGIInGfNf5mUT5BrubTBp6dhddRHO4UkhsW9f6nMGXX10Hy87NGSZ+yfFBBkAWg
 /rvrNQgA==
X-Received: by 2002:a05:6102:3e94:b0:7db:1778:fb53 with SMTP id
 ada2fe7eead31-7dbd035ef8amr166996137.32.1797356790409; 
 Tue, 15 Dec 2026 09:46:30 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92426a68c57sm15417706d6.44.2026.12.15.09.46.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:46:29 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 jani.nikula@linux.intel.com, chaitanya.kumar.borah@intel.com,
 ankit.k.nautiyal@intel.com
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 12:46:28 -0500
Message-ID: <20261215174628.1854680-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayFrF5p8OV8gA8cB@intel.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <ayFrF5p8OV8gA8cB@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 00:59:33 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:30:15PM +0200, Ville Syrjälä wrote:
> The video DIPs may not be double buffered, and the transmission
> line (and/or double buffer update point if the DIP is double
> buffered) may be different for each DIP. Live updates of the
> DIPs might therefore result in corrupted infoframes being sent
> out.

True, the patch doesn't make the update atomic. Disabling the DIP before
writing it doesn't tell us whether a transmission is still in progress,
and if the enable bit is double buffered, the disable may never take
effect. The HDR infoframe that is already rewritten on fastsets has the
same problem, but this patch does make it wider.

> To make this sort of stuff actually safe we'd need to figure out
> the double buffer behavior and transmission line of each DIP, and
> then come up with a way to make sure the update is atomic.
> Unfortunately that stuff isn't really documented for older hardware
> so this would potentially require some amount of reverse
> engineering.

Maybe we can start with something narrower. gamescope setting "content
type" to Game only changes the ITC and CN fields of the AVI infoframe,
which stays enabled. The ACM PRM (Vol 12, p. 304) says:

    HDR (GMP) metadata, VSC and AVI are double buffered.
    Most recent update at DB point will be used by HW.

On p. 287, the same volume gives the rising edge of the delayed vblank
as the double-buffer update point. If the whole AVI infoframe latches at
that point and is sent after it, then rewriting its data in the vblank
evasion critical section (without clearing its enable bit) would latch
it together with the pipe registers. But the PRM doesn't say which
update point AVI uses, or on which line it is sent, and I have no HDMI
analyzer to measure either. Do you know whether AVI latches at the
delayed vblank on display 13 (DG2, and Alder Lake-N, which is what I
tested), or at the undelayed one as M/N and TRANS_VTOTAL do, and whether
it is sent after that point?

My reply to Sashiko on patch 1 was too categorical about this: it said
that the DIPs go out a line or two after vsync, but the comment in
intel_vrr_use_optimized_guardband() only says that many HDMI infoframes
do.

On p. 307, the normal DIP write sequence waits one vsync and disables
the DIP before writing it. The MMIO sequence for dynamic DIPs only
writes the data, but says to "Wait to be outside the VBlank region".
Which sequence applies to an enabled AVI infoframe? The vblank evasion
doesn't keep the writes out of the vblank: a commit that the evasion
delays can write at the start of the vblank.

If the AVI timing can be confirmed on some platforms, would you be open
to a v2 that only allows changes to an enabled AVI infoframe as fastsets
on those platforms? It would program the whole AVI infoframe and keep
the state check against the hardware. Changes to the enable bits, SPD,
the vendor infoframe or GCP would still need a full modeset, including
the first commit after boot on my machine. Would a separate patch that
stops rewriting the HDR infoframe when its data doesn't change also be
useful?
