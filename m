Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A684606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuyqZihd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 123FD112119;
	Tue, 15 Dec 2026 17:13:47 +0000 (UTC)
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com
 [209.85.222.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 007AF112051
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 15:25:44 +0000 (UTC)
Received: by mail-qk1-f175.google.com with SMTP id
 af79cd13be357-94c71ef500aso63027385a.2
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 07:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348344; x=1797953144; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gfC4LT9fsLp225wE60OMbVY8Qf3+OFIe4bjWdn3W51c=;
 b=SuyqZihdPOucpM0UZzcW2bVvgovFkefS9wSmm3SGTv1CpY/DVnqCGRffoV4Ol4KgJ7
 xzfpGtWb6lYxr9WcMFH2Ws1R2hkZlRCgjVwf+YVmCQ/XqruNWvDDQMQoAgiNcIqG3S6A
 kxl+3wBU4ZRAIph48d2nsD5N6AwYsjRnNOFyUI8TpUFIKUtT/TvyqsYVoLXUIBHOqEdM
 UWlrdPVvF4igwr+ggWPyrulgzl4GiGKVOOR1iIMPD0WU1cfJnfFoszHtXxrcgaF7d/PG
 +0UuQhvK51DKbvRaX1fb6nVmM3KX09UTSrEG1oZp6O5DsKXQ1TfiFV6ZCzBaFPTI0gIl
 7EGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348344; x=1797953144;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gfC4LT9fsLp225wE60OMbVY8Qf3+OFIe4bjWdn3W51c=;
 b=z5E3L86pALjLjCMxI7GsNVZklf7LBioIYfo3to7LPs0rhaaVLOC8F17yy4bQ1/cJdM
 KWodtT6l9XQw0CeJ6vM1Hev/SSlO0YglA7UiXAuiOI6iDjG6EVhVPAKvYi+txDAYp8Ef
 kiqmPPaSpM9re08diI8V3eUQ0jxd1WBhSmwpkO8TKXYvaUU2z9sU3K5WvdMliq5HMlAX
 rRfuh0ffDVJb43ehPIu5vPV6a5TlzUyxdAC1gWcFJbBuDNiV6RcDnxgieaCJcNw7zmAc
 ucIJZ9WiQGKYe+ChYhteos8UUcolxanQXy5GfsfT9uVonhMtwPcDIEGPPWolvwQgdnLo
 4GkA==
X-Forwarded-Encrypted: i=1;
 AL+hErFuQJKH5glLTYhAcLBd7wNHHvIASwcFBEO387I4SUqHxdSAT9wCYhXwMmkLjseLjg9scw8w7AcCiQ==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHv00gcBsZXLERieuYNqpREIa1Lm9RrKmO7LxI8SBEHhcjo0lTQ
 ZqUoN9OEGy4FtC8uGqH925LKG7bH/D4hbmxyvZX7uoT2iiWoFdQka8uo
X-Gm-Gg: AZFdTZfy5PH6PdWS2ymp7eGlB/Dz5wXOeySPQMSpXI9VnDEJQTsEGamwTque5KeSENb
 4gt3iG08QScjEPSMeGrOD+QiwzdQ6UZ2O3falotRvOeuwAoX9Cz9myQqu7IchKnavmhbV6VLMf8
 3Aq23hAnrrP48cjHeXmyI1z/HrC6cR9ua+E+AHVruB4a4q6xyQfiKhi0povjX/CwCImKeGjr9ov
 bMAUwEdY7eHEvuS6tdmFq3MT0JIsQ6iq0iKXTAqTjffA4yReBK2ybVfxX+6gbSXlTCOXfVFZLOI
 OP80uxh4zBHdq4By9x9U4x3lwEeyY7Exnkppqe8G7S9jjhnbOAVptGkoX4he1DN6Y5ChfcV9Tat
 yi3eXexqFU2mZhX4OCmJ2xmSM7CfMcwkUDOd7yFNwY7YXUt1zliKwFqnQ3Yyd49SiuXPoSqO7m7
 pK1QDey1vz90rEr+XgFJKKYYFv//c85bViO70r+O9EqNypoIiUSjGFpKmY63upS25vQjQyL1UqD
 eVEnJx3rEVLQZDRclbsqsUHv9gemMW+WyPbJF7LfaT95iYZ+YV4ZU4KH2PlTbWN3w2St7ip62Hl
 QjAkhOdLD/D3rau5qilCBTpHrBIBcPVy7Wl9IYRD4ynb//Z2wmgGJeVXEyVQw3bNAqBs4xUNsCR
 o3w5eB0WfSq6o1RNWD8b7OSuaIoKBTyNMb/2We9JVFoPacpBjEOSc9DlMsBRqJA==
X-Received: by 2002:a05:620a:4096:b0:94c:94f1:8448 with SMTP id
 af79cd13be357-94c94f19757mr1284624385a.19.1797348343779; 
 Tue, 15 Dec 2026 07:25:43 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:25:43 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
Date: Tue, 15 Dec 2026 10:25:39 -0500
Message-ID: <20261215152539.1736889-3-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269990@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-4-alexandre.bury@gmail.com>
 <sashiko-outbox-269990@kernel.org>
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

> Is toggling VIDEO_DIP_ENABLE_GCP_HSW on a live transcoder in
> hsw_update_gcp() actually supported at 8 bpc across all HAS_DDI platforms?

I haven't found anything that says so. The VIDEO_DIP_CTL bit 16 text is
the same in the SKL, KBL, ICL, DG1, TGL and ACM PRMs: "GCP is only
supported with HDMI when the bits per color is not equal to 8. GCP must
be enabled prior to enabling TRANS_DDI_FUNC_CTL for HDMI with bits per
color not equal to 8 and disabled after disabling TRANS_DDI_FUNC_CTL".
The BDW PRM limits it to "HDMI 12 BPC mode", and I couldn't find the HSW
one. So the ordering rule doesn't cover 8 bpc, but neither does the
support statement, even though i915 already enables GCP at 8 bpc, with
empty data, on every DDI HDMI modeset. 8fc0aa6eaa56 also reads bit 16
more broadly ("The only requirement by BSpec for setting the HDMI
infoframes is on DDI platforms to do that before enabling the HDMI
transcoder function"), and hsw_set_infoframes() checks that at any
depth. The HDR infoframe and the DP SDPs are already rewritten on a live
transcoder, though.

The ACM PRM (also display 13) marks bit 16 and the GCP data as double
buffered, so if they latch at the delayed vblank like the other
double-buffered registers, they change with the rest of the fastset.
I've only tested the live change on Alder Lake-N.

Not sending GCP at 8 bpc would also work on my machine, where the
firmware leaves it off. It would change what every DDI HDMI output
sends at 8 bpc, and with firmware that does send GCP at 8 bpc the first
commit would stay a full modeset. I can do that instead, limit the live
change to DISPLAY_VER >= 13, or drop patch 3. Patches 1 and 2 don't
depend on it, but without it the boot commit on my machine stays a full
modeset.
