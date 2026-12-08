Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C47606A682
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSuHAidZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAAC110FA55;
	Tue,  8 Dec 2026 13:41:18 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 223D510F8F1
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:24:23 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so441386f8f.0
 for <intel-xe@lists.freedesktop.org>; Tue, 08 Dec 2026 02:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796725461; x=1797330261; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ye+nTJVyL9ByUUCQIRErWaXdFszm8dzDLCpFr8xWG0I=;
 b=lSuHAidZiEMuuKBlBYgX5edBVfs7zPSipQpsbY0ULkl6U5Kz0edSBS0LCw7wVHmIOf
 t79HPaTC/Z7C6kOzt7flPwyFrdgrOWgEAtm7/TyfLmkFluNCe7h3kENKsB651NRlvOr2
 VrFWBFWlLnl5IPLsyzBYawBBr7y0adC9MACI8121gmWWcVCt0DRUSxkVsv+ZYBaidkmH
 r8lg5EJjzivg1dHqu/MVvlwnKkmtSjnf0DUXkWOd2YfmqnV5UgwUoajxKluCS5Wusdvo
 aDejNJfGLbJBkpU2dIiRbGbs7fdZEalQTWgRH8+BF5dmo9Chc6jkKYPtpeZ8UDWBCbEB
 nBgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796725461; x=1797330261;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ye+nTJVyL9ByUUCQIRErWaXdFszm8dzDLCpFr8xWG0I=;
 b=0Nex7I0OnWIBXV8P+T2fb1qPS+nr3qJkuO4K1JXrdDYu0SrCykfSxwadQKdu9aRf/o
 dg6HAi45lnF22aSIOavEGOFJOsPt1UQQJ1PMrL8HxOxaiFIDUnhPzuE9iEBtn9ZC2jJj
 u8K0bMHT9Kxl2ceyGdvEKMueqQsYkA+7aDyDCKN2nEidd/fIoGOVP8wqZ1SCzgHfjQGW
 u1Gt4AWZn5Vn6HBRxhR9IeyI+eDQm9sujY0J47MS5kzXvZXZcSRs4Rvs/RfidB+C7dHe
 xjGueHiqL5U6yMWlbEHPoZcX3ylJQc0PXRpqAK4b/e4lTQ0+bZnINxj1EQdyfwFJ41u0
 02GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH9z/fi6yG2K2s2iOFHqMD+3OUcFEETcXRDANF8x4mi/9/2cU5TgoyhS//52WKIsNvHtJMaZtB5Vg==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8BDtghUP6eLrUcXFTTjbjVAOhBSbNS9utUiQOd0z1dz3yy5FNX
 HcSmYpy/hLg5Pt3nmUWfjmDOLx7+TemdylHZWvHSYl5FuJB7jmg4mBIv
X-Gm-Gg: AZFdTZfBZOy/cVrC/zFGKBI1nQCnCkuaNPYk/Rmoj1vHt7Avr0ZO+Hy3iYPW5In4dId
 tP2ecHgD4nTSNHrFVEntR/Ovpu3NOmm/n/WSYuP37UH9om6wxBeuv3cMBoj0bIOX1wAhuJecF4q
 Ckku0fmiyTQiAA5EDBBKeSBzIrdGYj3JPWl/dyvYCrFfhfFYnIV99LlFTmX0HZqcTi/xj1jEO78
 jPxe+01F4SvjcMIcckdnR8a7AIeSZ3TwmuLcW5OSwzR/O5h9u2Oj/VJ/l5z5zQPPRT6DiLsGCzt
 na9JAuLUK4D+2m/PCjucxxcYML9LhAvKeQkeFU6U+IPZgZ1yIS9nbWabm8s07S82lZWlxMG9kcx
 Z9ZtYuT2zr/xd5uN7BmphDvTFvAZgZNXSBHxHcpWE6EPV/AUh5F36oT8VsM7hfUbhYpZ3wPvRbz
 lk2T03r6RppCLvX+0CRO0kBgcepjhwAQr4UM3752tu814Hpk5eMNSybMeTqpSeRc6pp7P9vgHsS
 z2Jf9w80RZqs85TYuky4td/2g0zBa2RLlGdHqrs4TErJpG9dF9dmSV4uFHruKfYIs36LppELVVV
 a5ftJMPs08mNbJrWUqkKt7JFJqT7ZBC5D1Gf5TP5r9gW903F50dha+P2uQAW
X-Received: by 2002:a05:600c:4848:b0:4bb:7f4a:63eb with SMTP id
 5b1f17b1804b1-4bc06d7f306mr30757685e9.9.1796725461055; 
 Tue, 08 Dec 2026 02:24:21 -0800 (PST)
Received: from SheldonCooper ([185.4.35.110]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d6asm30668196f8f.25.2026.12.08.02.24.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:24:20 -0800 (PST)
From: Victor Carreras <vicajilau@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Arun R Murthy <arun.r.murthy@intel.com>,
 Uma Shankar <uma.shankar@intel.com>, imre.deak@intel.com
Subject: Re: [PATCH 0/3] drm/i915/tc: Ignore a legacy TC port whose PHY never
 becomes ready
Date: Tue,  8 Dec 2026 11:24:18 +0100
Message-ID: <20261208102418.14235-1-vicajilau@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:41:11 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:44:49AM +0530, Arun R Murthy wrote:
> This series marks such a port as having an unavailable PHY, so it is
> reported as disconnected and no further connect attempts are made:

Tested the whole series on the MSI Prestige 16 Studio A13VE (RPL-P) from
the issue, on a 7.3.0 tree with only i915.ko rebuilt, booted with
drm.debug=0xe and two s2idle suspend/resume cycles:

- At boot, a single "Port G/TC#4: legacy PHY never became ready,
  ignoring the port (wrong VBT?)" at info level, and no *ERROR*.
- On each resume, only the debug "timeout waiting for legacy PHY ready".
- No WARNING, no unclaimed register access, no AUX_USBC4 power well
  timeout and no TC#4 mode resets.
- card1-DP-2 stays disconnected.
- An external monitor on Port D/TC#1 (1920x1200) keeps working across
  both resumes.

Tested-by: Victor Carreras <vicajilau@gmail.com>

Thanks,
Victor
