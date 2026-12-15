Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21EF606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7noMMLG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8F991120FB;
	Tue, 15 Dec 2026 17:13:43 +0000 (UTC)
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com
 [209.85.222.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC8B6112037
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 15:25:42 +0000 (UTC)
Received: by mail-qk1-f170.google.com with SMTP id
 af79cd13be357-94caa6bc4d1so121574485a.1
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 07:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348342; x=1797953142; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mcjXwgfW8OcseI8fNQDoAc/t09K0Tnzgrz3w2n7AZKw=;
 b=w7noMMLGz197ALrAVG1WiyjRXR4WYV7LuHR3393eSLFIACDqeFORoPaDft74oMd09l
 por65K3qkr2rsPFVaGGUSDJAkBfAZZmJZJeMuTD2ncpa8eGWH+iycXo+6U6qynNYg3Bt
 c0BVIVtylZfrXXnWe6DISwQY+XAPGPF7vkMQF7E4p905vjw+2AWCiuec58lIZmyx81Q5
 oGISRjdX/DupEP45PtrhUsXPX/idZUipmEP3BstNSbl5prLJW3hKhLfxNF/Yb8UIWtmB
 u6kGboCurIoIzN12gN06fPxOzxaCs7nF/vjYSlAl4WQobpGbF5V+1CUqo1OwWh0fNWgT
 eZnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348342; x=1797953142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mcjXwgfW8OcseI8fNQDoAc/t09K0Tnzgrz3w2n7AZKw=;
 b=SAEZnvobeUe/m7NXMfpUQivTs1IvsdEkiXBZ33ayQkDA0iWNmIWkzb7c6+/L/yS/9W
 Nocq3+CSuYejBSGpz6RnUu5sXCSIQZqf9r9JswW0tv2ivVtQFoedCMtLz2C4dfsp9GMo
 soNYqJW/WtroxqLBL1+YfMrEE81nm8f2QLQHok4oap6fUe4yZDmtETvuuKB8TDw34mqz
 5H3riVRtK+cVsa5gyg1FPtSnA+qtX4fcoFAPDofjYLD3pRtz/z+d0m57TqCDOUJufIsn
 aGgym3+4Dip+pHi2dJ8pIujJEba4LMw0RQigvXtnGV+ivfpPWm4x/janV1Nhygh1tHxy
 xbUg==
X-Forwarded-Encrypted: i=1;
 AL+hErGUGmad3EyR2j8GnqXqsYFGz4Fjz1qnTyDqQYuozxyamXzihl9yFwuaveb5zbCmVkOjUG3H0HzhLA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhpazQhlvxbXQ3ffDh2kdESsxRv/H7GHCyaUUwWA7KaJOb7yqb
 dE1b6tbclnaZPI5GhQRakZFDLDr8uLSZ/9StjCfIo9Q1j8OcK7IA8ich
X-Gm-Gg: AZFdTZcwTq8Mr5am0Mt63gFr/PjwWhlIoAcGPfrz0feyqIUA2VOnf/Hbdahwz9wDmLK
 vsi0/s4m2x0Sys6SAAmg5OtuU1CfHEkbZBSuWmg+xBISHA5qxOri/TihhAaGLGxO/hG7onpFppi
 5f/O967QpaZSUaEU6SxeVhFG0JvulEmk+K9qzHNZ6jIIMzQerYVI47wARWu29DSeclf5wZW+MSh
 yKy68zeFQ+jXsAun23EOnh/0Chi8q24uj8O0OwsIEfNuVUhltBxOOmMFbLbTJq8FEBi4O/1N3ZB
 Cm3OCqoyzRFbiHj70tkNbjpVDrGSpM9HYPmoiSXxGcTq1uiQkbCx/3aTgfr3dz603XHRcdLNbEJ
 Axvq4nGXkST472kDocSAd7winZdSEKdB6ihZgA+a7tu96xoYPUHRaxTUjGGNRTnu+ji91h2udDT
 d+KhyLA9vHgKy1g74Tz/CwMOIOqS0BzmvGcOmxngrIbUoWg0t/zF7lTh4VKOju7YE20Lwl8Txpx
 IpuRFTivzCLCCrdOr7COm/aGkOxezfptFlXAztl3iwH1kcLO4UdbmzsINFzkrZld4c2RCFOjp1x
 FU+RIj2nsod6/cgL0gBvTZdYg8TSuKfFs8l8CpbyKb79LBlRKJ92Qn/lmCwrsl8dXU8J+5XoaM1
 yMcmp3Hi1JhjnfGoxTUFRI+55qqePRWr5m8TXmI0/N9xPZH1FCc7hW+L45mffdMTtizRdO8nC8U
 sj3mbknOA=
X-Received: by 2002:a05:620a:4142:b0:949:7774:9824 with SMTP id
 af79cd13be357-94b0018f709mr1783589785a.9.1797348341578; 
 Tue, 15 Dec 2026 07:25:41 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:25:41 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 1/3] drm/i915/hdmi: Write the fastset infoframes under
 vblank evasion
Date: Tue, 15 Dec 2026 10:25:37 -0500
Message-ID: <20261215152539.1736889-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269991@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-2-alexandre.bury@gmail.com>
 <sashiko-outbox-269991@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does vblank evasion actually keep non-double-buffered HDMI DIP writes
> synchronized with the double-buffered pipe registers?

Not entirely, where the DIP data isn't double buffered. The pipe
registers latch at the start of vblank, and the DIPs go out a line or
two after vsync. A commit whose critical section starts between the two
misses the latch, but its infoframe writes still make this frame's
DIPs, so the new infoframe goes out one frame before the rest of the
commit. With the mode that I tested (1024x600 at 60 Hz: vblank at line
600, vsync at 603, 26.7 us per line), that is a commit that reaches the
evasion between lines ~596 and ~604: those that arrive in the evasion
window (596-599) normally resume at line 600. Before this patch the HDR
infoframe was written before the evasion, so it could go out early in
more cases, and more than one frame early.

I don't know if this happens on the machine that I tested (Alder Lake-N,
display 13). The ACM PRM, also display 13, marks the DIP data registers
and the VIDEO_DIP_CTL enable bits as double buffered (Vol 2c), and says
"HDR (GMP) metadata, VSC and AVI are double buffered. Most recent update
at DB point will be used by HW" (Vol 12). Vol 12 gives the delayed
vblank as the double-buffer update point, so if that applies to the
DIPs, they latch with the rest of the commit. In the TGL and DG1 PRMs,
the DIP data registers are plain R/W.

For the older platforms, the TGL PRM (Vol 12) gives a sequence for
"MMIO programming of dynamic DIPs" that starts with "Wait to be outside
the VBlank region". Should a fastset that writes DIPs on those platforms
also avoid the vblank?

On a torn infoframe: the same section says "Partial DIPs are never sent
out while the port is enabled. Disabling the DIP at the same time it is
being transferred will result in the DIP being completed before the
function is disabled", and that a DIP enabled when it would have been
sent goes out on the following frame. It doesn't say whether rewriting
the data during the transfer is safe, so I can only say that the driver
disables the DIP before writing it. Where the data is double buffered,
the hardware takes the data at the update point, so it shouldn't tear.

> Should this include:
>   Fixes: 82ab75c4520c ("drm/i915/display: Allow fastset for change in HDR infoframe")

I left it out, since the patch narrows the window but doesn't close it.
I can add it if you prefer.
