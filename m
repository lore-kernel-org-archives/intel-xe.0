Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44280606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 22:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbA+Sigp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C58610E418;
	Fri, 11 Dec 2026 22:58:03 +0000 (UTC)
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com
 [209.85.128.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF7AD1133B5
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 13:32:59 +0000 (UTC)
Received: by mail-yw1-f182.google.com with SMTP id
 00721157ae682-8b4d543b6b6so5860677b3.3
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 05:32:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796995978; cv=none;
 d=google.com; s=arc-20260327;
 b=CVyQMhN4IdXQ0bPb9Jd/VCRJQNF58jEuJKyZMzqF1BmPAYcHhbia35julTanMhuimK
 eOBt2uI8ZZzC559DF24SNYrBn1fbQl+5U9Io80nE2JSQJ0C9prex1EVDF2KJBvn8p1le
 ebjCJVbqmEueXgu1x3kk/OLm6bhZgvFOnhmsufVkhwmHbGb6qT+pewYclIqaiMp04Dnj
 6x0Pmm+ELfBmgtGaDOU8XPsaP2TKDQva/5J9o1750KYp0N05rmZ1xng8GOJcOVV/ARrS
 OmJznGGN3MRiEUgDxlkAR6aZ7afqdpR7oplik3inuEhPWVT0yBMA5c9fCK1/JKGros2e
 phSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=lsiktFzkUzyHUsJAlKL7VxlMOgdY14LhkUit8weQQCw=;
 fh=aNxJmmY7nou5rAnFkLbkU20Z69LI2nB5VaGIrS02gKk=;
 b=i9Idiu61KMKYc6eSBzINZ4G4nqYF5YDC27uxQ3hHPNM8RiE9+a9rAXKY8HUwdon3LU
 bAQaaiBsQFzBTdEkkT9yVX72o4fFFBwMlXgJdX3/YbWm8dC6rnc6fPC8xNToJXTEGMpW
 cfIkw6PcRh6OfJorSKfX3R/1JM4OqWMET3A3+cDU5l5PSf2/8sYgHXQHGnC0d0SEVsjM
 t9RTzaI18QRwqfQQNiAgw1wo8L1mgJOkvo3PDD7kfbhwC7LZNATsTNlFNyx/pJGvoTh0
 j3xe9eiSeEqt3Z8N4vNd2ZqBVwc4JaFqcAQHmWpkQAwyPVgczeGqDxwHqTxnKI5WzQSM
 SC9Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796995978; x=1797600778; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lsiktFzkUzyHUsJAlKL7VxlMOgdY14LhkUit8weQQCw=;
 b=NbA+SigpMZB6v2CO7S1JulUnvoyEFsLNqvODCGegU9knUw9alpew50lc68mvELu7fA
 IvVh/rRJat7q/r8wqq3ex7GqcgZW5bWdYB+zhgQ6IfmV/fzFqhk/3k6ZbuAz7ahqUVqg
 Qmv+H+O6QMZ5YllrsrPX8MznwJ/uRvqv1tVZQrba4U6RiVtT4qElR7XeHqIHnKx31qS9
 OhHhT6GVXuKQzB8jzitR5WUYL2XMPyTwzrjZHFHZxU1IO7A2Hsg4SQ0bw9GwKwjmdN7x
 2czBlSjQN4QP/6o7VsmtA8X5ycbTEdLZGM1+RYkpYWC5KOOZBtvCGDa+UoBiVEqokDre
 7ltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995978; x=1797600778;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lsiktFzkUzyHUsJAlKL7VxlMOgdY14LhkUit8weQQCw=;
 b=baN0/EPdc7jlo2cbM5Xwnf6zIthiZDNjOoe6mmP/CoGYyPA54ogJbt7Rc7mvZGydvT
 BS6w7ZaJNblap5MiAL0zRo1+LgbzBoJKnh6d1vnN0bE2IQsrnxPb/P5vpmPHVoS9ujDw
 3iwT5B1jO0gvIqoE31Xl2iEqcgwdf3pXVIGxg6IwF4h8Hwz0KyKy72Vm3CWVIIjZYsin
 yDbUGw7zV5MdFfZTI8fAsCZbp9idcMNDiAVGaQXvvp5LpkEjEuWaVCiDWGQxqw/UODXO
 QMSMnxng4V8ImfSrc/ZS3wovySDNQrpklt8YXuyYYMmGIB8MrlyZ4yusL6dU1fBqsqZS
 Nv7w==
X-Forwarded-Encrypted: i=1;
 AL+hErFHGVSlV3cVMI2e2wD7k/ZVwWiMqkpeTc4ipVoH0C6OVXTgE5f2CVoGSqx6ghYXsCN8saLxpDR6DA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH6fxwLe6j8epbyfaYviOAcWHhgZoUQynh9MzaP0VThKw0K4TnA
 1pSsKhxCfhn++bgkSFy/QHJm1FFTVLQHhD7zfLM27IvyG6rGntreT0TGBUteMEKce/ti+KFNGjT
 UyZPJDOUXbeGkMCzWgp4iJkwJgdX3g6A=
X-Gm-Gg: AZFdTZeezhD0kWoN3mqC+7IpFLmDe3eVt1PW2K0xsdLdOKaJPr0sCKpez8E+c6komfe
 NcVBIFA/40Gefz+dGM8uql12/k9SX4BGYqEDIC3p8oommnu82JL5MKef5PwJ1JrOElnJFtVSNOq
 Ycq+wcaG7oGlkwueSpuaSEZyrDrPxXaeXYExTWlZHdAp0HtXtJvGrZW5q3zzBDoxkb94KCh5Nki
 K7gTmx7nuqK0HM5alOqCcAAPLd9bSZhlApIB18OeJ1tdEwNXK5WWZ8/6SZd6b7pf4/gOLoFTt1T
 IqtrjpXbwNBMwzaRKtfq02vp2mzcXPjA45mx3aIS0OpMLUSMJD5R8vK5iqpmH7HQ6CECCf4fJjS
 Exl1CWRPtfnKVdsEr4Ge9IySn+kzDuSDN3J8lJA==
X-Received: by 2002:a05:690c:c4f9:b0:8b5:f6bc:d6f8 with SMTP id
 00721157ae682-8b75eacb00cmr14193127b3.51.1796995978600; Fri, 11 Dec 2026
 05:32:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
 <e51fdb4d-8cff-43e5-96bb-d10919869cbb@intel.com>
In-Reply-To: <e51fdb4d-8cff-43e5-96bb-d10919869cbb@intel.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Fri, 11 Dec 2026 14:32:31 +0100
X-Gm-Features: Aa3M54p_DIGLpqTPiorntcOVeOz3U1qhUbeXA-wm3u8_qVjN32zrpgC-zhiTr_M
Message-ID: <CAMmVqTHDgtA0wS5_VdhtZH3fGytmR1a1H02O=oX+S-Pw8dY4OQ@mail.gmail.com>
Subject: Re: [PATCH] drm/xe/pm: Skip flat CCS TT eviction for suspend-to-idle
To: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Lucas De Marchi <demarchi@kernel.org>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 11 Dec 2026 22:58:02 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you. The patch was based on mainline v7.4-rc6. I missed that this was
already in drm-xe-next. drm-tip works well as well. I will send the VF
fix on top of drm-tip.
