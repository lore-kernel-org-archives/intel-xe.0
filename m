Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E61606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 03:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/2VYnYL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B56910E2B7;
	Fri, 11 Dec 2026 03:34:45 +0000 (UTC)
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com
 [74.125.224.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7BFA10EDFA
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:56:07 +0000 (UTC)
Received: by mail-yx1-f45.google.com with SMTP id
 956f58d0204a3-67921b515a7so438561d50.2
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 16:56:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950567; cv=none;
 d=google.com; s=arc-20260327;
 b=MdZh+4h3hff4NK3l8ZbaYRDlSGnO1T1APvgieZFw/Lnu1VKo0uKhGFtbDErhzYcG+K
 YJgsTUKBGSBvsVu3DN5hGOH5btleBvrfIIhSH74BvTqoq7ORSt1XSwfShnLKspuV+63w
 AuveojyKXLH5sBsB0HvwprFBnqZsCZZd0wOGqnn0LkcpDbLEVTMQfukpzzjE4V/UbI2b
 0+JRAthp3x33suAZ2uU9+vM0hRbWpruU0A2QYg/YaFmUisNq7uvrWNVck5e/+s7DXCi9
 K4uSysbSQucDZMHXP1AR4fDkMwo548kl0eQCSX+yKJMFzma9vk2PTKZO6veafQkfyeUU
 DN7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6bXx7KbhdJTQXH0US6F5hju+LegBltUTh6sAAaaxTHc=;
 fh=ivLYtDbPZgywBl05Vs+4mkxxf3NC3MkYIgQv0REVsKs=;
 b=WzZsIyaxe6vtZJIUi9fHd7Z6nL3Cb903v8UGk0o4Ak8c5W5m3qQrD07BSYnbAZyG3D
 PdPfQO1n2OK1RdMcJmDq/ChnYwmdOlc8T0ofire9FK0/lfz7ugluyogBSZfsYGcEvD5+
 GRDXPiBo1Q/qCdV11nWWJyJavsQD2TlGnqnwI8IJn4o52IqVY81F+CMUysfOb6mhlO9Q
 tND1/QxX12lExyR2UtkDXH6rHJ0CzU2cEs0BWZpFt2woOSrlvLNC/v2pGcQa4PWLDoDq
 sFUsugcPMbBUJAvyskNDMHUM+/KEotzplkU2/RIccn11Psr2bRSdUWxuNOsQr9FT4xMw
 VjOg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796950567; x=1797555367; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6bXx7KbhdJTQXH0US6F5hju+LegBltUTh6sAAaaxTHc=;
 b=o/2VYnYLvgneas1gyladJJHYmdQVntK7RELQ0UoxwIuU1acYbZ3gPuyE7UWg1iHcfy
 q/fCtOlTdlw8OD+BwDdC4oBMMnNQgpJwAYW/vSQVHaN451O2NNvKL1csTwC+hQx7DzP7
 rgDbOvO1QwQdlDnTntBLExQUZgh9umtGyvi+TN81513OX+LrMHECPy1WtDZJu80kVriY
 mq+yqP4KUutlhyrpLuvCsDeghbIJFxmOsNHvS6n0rTCucC+Cu/MX8God2SN05z6GKnKm
 n61w7SPmqTO0Ij9aXPxHKeQq6Bi2irq2z0n3AQluXp5dVO6V5sG4jM0bIorGL0OIELuX
 WqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796950567; x=1797555367;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6bXx7KbhdJTQXH0US6F5hju+LegBltUTh6sAAaaxTHc=;
 b=SV3Hkj6abt8+JoLYEkgKAEaYL0fhx+C/9SSE8NBVy5T+2yRngK/RF4zPeE6ttikNIR
 UDOkPL0GxD4QACR3rf6u8EV8eJXHomWJLvKncAt8EaWfRLazPm2hwt2L3YJJmKa7j0Nf
 sHmSmZ+zngFHz/uMvUp1x6PwnvQzVR7QKtmkwnT9mboL5X4ju3VR7yDsEzxT9bpGpREW
 FXlKedn1OS5+/OLIG8424UnVn/2Vrl1kq7WGOze7qwCti5FSEkkuN1YKXGa3mU1QuBUP
 Mjd37yN+eGf7Js5k1chiTYYXZEvqElQrZ9st72qh73K/xmEXV39699Fi3dBE4aE1LZFb
 BsxA==
X-Forwarded-Encrypted: i=1;
 AL+hErEZofBfYebXtUJrHQCYr9ZhUM+coO4ECSan0qwADLQa+4a1FkiIalXDk/CM3zwgxViwbbDvlCDMCw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+R3bnPECzqTfNXaV/bxzYAZOBSEFCdiV39kWWUWE506lN4bzS6
 Od6RP1ZOJjvpT8Pnp94A/5vsI0bpDVh4zsE2u+zwCuC0pOOSpQolgI4yHhNoBWh8nGDZutheGSl
 I7zTguRQokZvowqG8FM8G9tKjjiyUuaE=
X-Gm-Gg: AZFdTZdJR/qk78aRaqDyXGYEHeQG1wRzcQ0ZRzXI+byLK4VZAuqBxgjaUhBYh6T6wND
 VTO4HK2161a3NAAc3Ysl82Q0S4xrcyk4tXgRxyDLEmUG5e0yw24jqyygtHYiq/aP/nITIGLRTXF
 MTnEu2mMhnAQdmy3gjNwf6M0nKZYrIkAulpqjcujHzM0kPaREGsRda/Y1okdBqQ0S5mOBWmxLXl
 Ste8ZOFpfGrfJZ2aDzy7o7xzPM+vMQq/jHXNxgnU2sSYTzpYZGGArGwH6EK/uMurKpm+LWOnnib
 9TS8bHmX2z11TbT7RpOxVPUYQx246lkyLpdwugDJZIzrY1RBzellrUo/ExxvxGytkU/orupKHGU
 nLFWbVU/Ar/Lpql53U3ZQ5hgUqQfJ2zOWDUoVgQ==
X-Received: by 2002:a05:690e:4011:b0:680:3741:9731 with SMTP id
 956f58d0204a3-680500e9a61mr751968d50.48.1796950566578; Thu, 10 Dec 2026
 16:56:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
In-Reply-To: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Fri, 11 Dec 2026 01:55:40 +0100
X-Gm-Features: Aa3M54ow6Bo6JY9tElEhO1HFRLJlY0YuMn-eWHICeLO_-uuJKe6JRFdmtv6rXzQ
Message-ID: <CAMmVqTF5u_GO6xFwQm_2BpaM_-uPi-gU6B1-=6HdrM93EUc3uw@mail.gmail.com>
Subject: Re: [PATCH] drm/xe/pm: Skip flat CCS TT eviction for suspend-to-idle
To: lsobala1@gmail.com
Cc: Matthew Brost <matthew.brost@intel.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthew Auld <matthew.auld@intel.com>, 
 Lucas De Marchi <demarchi@kernel.org>, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 11 Dec 2026 03:34:37 +0000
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

The Sashiko review [1] is correct: SR-IOV VFs still need the eviction for
s2idle. I will address this in v2, after other feedback.

[1] https://lore.kernel.org/all/sashiko-outbox-262182@kernel.org/
