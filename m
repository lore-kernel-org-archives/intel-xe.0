Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A697606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zmp4VYy9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F105011212B;
	Tue, 15 Dec 2026 17:13:48 +0000 (UTC)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com
 [209.85.217.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C91191120AA
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 16:04:17 +0000 (UTC)
Received: by mail-vs1-f44.google.com with SMTP id
 ada2fe7eead31-7777fa8f1ccso278554137.3
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 08:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797350657; x=1797955457; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pa6GuK5Zyd83kjTEgCsOmNvISFlreBAn02r62xYsZUI=;
 b=Zmp4VYy9+yH/kXJSIqNPt5XjgGGery/Vjz4RdFJbGCELtH5f3+CbCkd8JFX6tlC1+j
 7GjaFYkxB+cA+qhIkCPkz870vhnWHzGCcSPeZaRs9LYAKwQ5vTH0dCXncmywAQryvkpT
 r47V0iv1G5Px09/Ww506FwIFHrMmJeFUdbvKnqg5JlMgW1sx/cNc0kNiD5iNW51LSUpY
 F9CmhQk5SSmLndLO/REEXUDhsCpByH25fDpbQlQw+B+e7bYvlL5h/mBdmHBOz+IZV7FE
 5/M9yABGF4akYSq9R2J8KZgisBb9yWuL5U1dZ596hRURCka1GUpD5Ik/K8JWraI4e1dN
 BX1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350657; x=1797955457;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pa6GuK5Zyd83kjTEgCsOmNvISFlreBAn02r62xYsZUI=;
 b=h6PQw8ZlUVR0QjcLX7WkttvQQYX+nMIteR+UfjTO5wC8fl5qAhpcZrOkcWENg7ikUb
 aQTQZYKxybEoeiBOS69YAuOJkh4aUB+NeB+eu9ICKhmtbjSDSEhsYZz3mJ21YskWtVA8
 wBGUJCFP1e2aSJtxIrGx7x1lh3AVBsYeHaYysBkYjBzpkAyC9nM8662uoAjmP7f7K8fS
 uUmIYkYpyScoDi6PWqTBLY4tKqPxcEBxSAOnITKQn1YxkKSn8rEQgnKv5bYL+ey5DvPb
 5vdl0DsGyzBLqj5OhcKT8YaCIGfAPjBW1Sk6H3Y8XUZnkoBdy8URmdyNQ/acOKP2aKH8
 dffQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWkTgXXUD+Nz0Z77wc3dh/tYSHoHtDio0gp+pH2ng4VylNSeMvpQmShq20h5Zwojt6RchDXQdkUQ==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGS2JSL08Ge306LSxF2KEQ32zq0Yzwwqzayj5DOHwMtrYassgle
 CNb8QoGV0xBJg4tXlcdwuKppH9dGMFpdy0pw5cw0A/XIHciUp0DzpV3kpf/yhax8jww=
X-Gm-Gg: AZFdTZekxM2cXbEV0u3AmFSOYnTPp/u59TadNbcJQTk1C20tXCkb/UPWMO71pATJlPj
 rY0gEL6duRgVJSpv4dOGIhji0ZLRm6CWDHiYpr3LwL6MLBA6fw5uBU6HW3zNBkeCAQiBJNU0F72
 Q/UH1dhaDQf0/M8UA5GZT8Rvn6BRnTIzxaCPvUUu0YXl8MkCWIR8CmCLkzm9gCmOqGry5K95GuM
 RbwQ6kr+wz3NXB36xcN6i6eHWko9xJ8M3cNUfoNqOUnRtC3dDrg7HrSZxSTOh0gKqpq8G7Q/xwK
 ZmU3hqywjm+O3MP8pkfYDiNpSlEYijtXzRWhgjZf8Aen5SnsjKlG9b9cXbg5ZWMBOBNA9rulddl
 AYwJJmzTR3cRChuOCrZha1+vnQiYd2wLsfsrIpAS4rEUPbe2oETCZBPRge311VUaD6cqT3/Slof
 FLTVZg88ra5eYRbI47kDWOfmTxxqJVY2P6xAarWVDBLFHJ8l4cULm1afbyFfTNBXmrbvVk8DSLj
 zwnP+rXpQsSE1iGxtjvfOs+wnNbevh4vsffniUiI8aALsh2MI16TnLWVnBTdeUUSDk5iRGyUb7t
 kci3QCMp7UKK8VkEILc0fvZ3pfthJZBXlAQqpD3cXlMn0Ts8jQ+Ik8HJRiuNBOKINhICVAlC5SF
 aOp5uTnlGZN8exks7LIJxvWALBecWPNCPwgpSjw5zMlY9NTsI5C4sINEHtH4YfzzttNQjhk/SEj
 LN7v03Ghs=
X-Received: by 2002:a05:6102:f8b:b0:7db:2e75:9da2 with SMTP id
 ada2fe7eead31-7dbbf339967mr984811137.26.1797350656703; 
 Tue, 15 Dec 2026 08:04:16 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924269d64fdsm13617466d6.12.2026.12.15.08.04.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:04:16 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 11:04:13 -0500
Message-ID: <20261215160414.1777848-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152539.1736889-2-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <sashiko-outbox-269989@kernel.org>
 <20261215152539.1736889-2-alexandre.bury@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I managed to test one of the platforms that take the mmio lock: a=0D
Jasper Lake mini PC (display 11) with an HDMI monitor at 1920x1080,=0D
under i915. Same test as above, average and longest update without and=0D
with the rewrites (1000 commits each):=0D
- idle: 13.1 and 26.4 us without, 28.9 and 47.6 us with.=0D
- all CPUs busy: 9.1 and 14.4 us without, 18.4 and 29.0 us with.=0D
- CONFIG_PROVE_LOCKING (budget 250 us), idle: 30.8 and 62.8 us=0D
  without, 77.4 and 100.8 us with.=0D
- CONFIG_PROVE_LOCKING, all CPUs busy: 25.2 and 36.0 us without, 71.3=0D
  and 75.5 us with.=0D
=0D
So GCP and the four infoframes take 9 to 16 us there, and about 46 us=0D
with lockdep. No run went over the budget, and the longest update stayed=0D
under half of it.=0D
