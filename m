Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D30606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASNqCwRd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AA3E112116;
	Tue, 15 Dec 2026 17:13:47 +0000 (UTC)
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com
 [209.85.219.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F7911120AD
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 16:04:19 +0000 (UTC)
Received: by mail-qv1-f43.google.com with SMTP id
 6a1803df08f44-91e7af9a67fso5313806d6.2
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 08:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797350658; x=1797955458; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U42S2kVHV6+oMAUixSdcwVKeyDsNh93WUVIn6AYR1fs=;
 b=ASNqCwRd1M8qs8u454XDfyxd70U724NZUQKjKcomArODaBeQj1aHuORUwBQ6KhiiTi
 Ri5vFpUZvy5qGGMD/9tX/DcSKp55uCaK9I+znMwqlyU+G2RcB3Re9hdn0WKNf37btAIu
 Na56pdR/QitVPZExKRbHwsFDlTqes1x7Sv7dcmbfH3E8vLmiVQuPWVhRMq21z3L0pSZZ
 ZrdKPL0svF7ojV2AdF7SdbjsOhQ/a/TL/ItWJvnzouOcG706YwYEq47Xsarj9Iw6B5bu
 NNmB5ai8wuh1XlMyrGdx7RGFnMTVDs/uw/PoLPN1mhZR/BimNXeZFaaFgX4QNZy7nAkB
 h24g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350658; x=1797955458;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U42S2kVHV6+oMAUixSdcwVKeyDsNh93WUVIn6AYR1fs=;
 b=los0u4C8JMtByadUsgjhDeS9/0GK9fB1wAQvpzDrN+lIQBs1N4MQBa1IP71ZeCHsiZ
 RTuKRhfjMPN86SEDnymvE4RrgNV2rHTc8Vh6tNSaHWQzcfXXFbs+sNKTK593/9CpmzjA
 d5MYd3Ja514eAdYhCLHmMdTC2hlxyl0Fa5EG82DUt9x8kvBJzzB6zFISPF2D9LGndHgZ
 d5xv1V1E9IV1bxAji9T/Pu1+Gz5bfX/sUZrFDuZFcGwvJOKQHhIuzslCXIyKzX31i9IU
 jxTFj9sz+LToEALcSh4hSsEP0hgupaWlRliO1BtN9rESKT2dBEUh3e4h6QjhYtnZ4XRJ
 gDvA==
X-Forwarded-Encrypted: i=1;
 AL+hErFffE2X51nSytewbhDvYjBLuPHh4nP/FKqw4121qULSvsXRltk/MGqUxvNOGpFF/jehst/zYUqIZQ==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEQGDGwmhOtrHLCwyPHnSsYLUNg95XHx+zOKS7tqXQ56GgywbOI
 6i11hI93GjKBcOMMbJ+pB15nQ4u3QBN5w4FWJE1uF7i5YcaFJfu1F2k9
X-Gm-Gg: AZFdTZeOzlAIOs8ULnI+ZIeSC45uo+LeQi4+gy28MXdDrWWik//+UXCaeX2UrH8ZKRZ
 Dz/ZQ55/wjzv+/ThOz5bXA+WRyOm3A5b3cd2til+YLdIRt4WxH2hhlutyqMaL7/m+9uSV8vNdlO
 Rezb8R0ox09Lrm3Dc9X7zJ0quuuHAPVBUxtSEKma8KThJhXHNxdAzpXJ08SYEmYJhcuY1C1pTkr
 N84NvK7msvZFv3MvxSBJ7oQAG8RD4Rh5xNhltJ3sg3PPfabdpNZdADVFQy72RghCn1Iipybz47u
 +KcbHNMGiyEIYBRW2YntL24XdQK9IOP56qXwYqoo/zAc4ON6d3gTkCvl9IROobJQ1aBtNYOQvoV
 mejJDobAvro+znYvg8sLmNCDCy7bxIRxOnoanP47Jwey+7WKxIWkJmJubrh2ZWXRMinIGk0v5rG
 3VRoD9m3wWsq+znKsmYEHGXCrV60ExVR9qWi41KwbJJLycEsdRWMb+4R1sUO2hvjff0+PKbRaAV
 Q6trW5Z0Vp1hx2Vk4G+T67oXCrBVy4IVEWKjnLHJDQj0Nxg4NINxBDLfdZCR9wEiym7esunotZw
 Thg4i3TT42dzZkpjoQG7ORMPuzywn7Blgdbv+LgHZbXe2m2+zL2gxhC42Z/CdvLE/x0yhgtknpy
 YVVAhTMBDP4X7eGJHYGqYQ1hAH9HVLDByAk7K54TZbQKu/kTIdeRNITaro7CZyaKdKcGHwD8ho8
 a0p/WI4vJ1
X-Received: by 2002:a05:6214:3d89:b0:921:2f46:6c7b with SMTP id
 6a1803df08f44-923fc077628mr182781746d6.26.1797350657843; 
 Tue, 15 Dec 2026 08:04:17 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924269d64fdsm13617466d6.12.2026.12.15.08.04.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:04:17 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
Date: Tue, 15 Dec 2026 11:04:14 -0500
Message-ID: <20261215160414.1777848-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152539.1736889-3-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-4-alexandre.bury@gmail.com>
 <sashiko-outbox-269990@kernel.org>
 <20261215152539.1736889-3-alexandre.bury@gmail.com>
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

I've now also tested the live GCP change on an older platform: a Jasper
Lake mini PC (display 11) with an HDMI monitor at 1920x1080 and 8 bpc.
Its firmware lights the monitor on pipe B with only the AVI infoframe
enabled. I booted with no fbdev client (drm_client_lib.active=none) and
no compositor, so that the first commit after boot was a property change
on that pipe, without DRM_MODE_ATOMIC_ALLOW_MODESET.

With the series, that commit was a fastset: it enabled GCP and SPD and
rewrote AVI on the running transcoder (infoframes enabled 0x10 to 0x31),
with no state checker mismatch, and the next property commit was a
fastset too. Without the series, the same commit fails, on
infoframes.enable, avi and spd.

That first commit also has to turn HDMI audio off: with audio on, it
raises the minimum CDCLK from 74.25 to 192 MHz, and a CDCLK change needs
a full modeset on that platform, with or without this series.
