Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82290606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu7/ToIB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CDDA10F960;
	Tue,  8 Dec 2026 13:41:13 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAD3B10EAFF
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:50:04 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso4178495e9.2
 for <intel-xe@lists.freedesktop.org>; Tue, 08 Dec 2026 02:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796727003; x=1797331803; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:subject:references:cc:to:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1+NQ/rGWMiTdExNIhHH6U4Y694MuUW+3gV6UoIQlYEs=;
 b=Xu7/ToIByv3adGbiqwVybUwkgV7c+ztS6souOWUlZMWTPHrdxxD1m2Qn+soYLK3Hk4
 nEA7idkxmPHkYw712JoTQeMjWTnol8wHW2jIC8Yn2wb1NCSzF5ztnY5mdpeuRjYfZ0wJ
 XvrFvr7vvy8phmULKY2Ig1RC58jTslV2C/8Qw6gK4rUk9AuOIQZrlhlOKcyE/njLcTH6
 6bvb/ZuYwx3q7+OcFLNGfOqmEuKJI/qTW1dzGWUhlrD7uqypm11HuS74MHlg9J3Ov6p9
 BEVSVB4TGa5VdhJX/U6Km2NsmFx0Efr0gETcskrNMQgnX4G9luXQsFD2hb5JOE5L6eTw
 5fww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727003; x=1797331803;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:subject:references:cc:to:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1+NQ/rGWMiTdExNIhHH6U4Y694MuUW+3gV6UoIQlYEs=;
 b=2n11cq8LsKK3ot4tO8C7StBTJUfA2nfpv6m662/0sPHP2NQWFXse+Pu0aqpxM/mYfw
 PoEGa9RqNaJCmlkh+PrTKZeNACDa92bqH8hjyKuUFr/viG7YEju8XVKcN8C6jjooYHqI
 lSP7cePky3aElU5XqPFwpI07Mq5B8BTzHONoy74s8etNIUPOXNkwCZThQf5as40ZPgCj
 CvsOWYdpF/BAEJMkVTLFy0uSTb53vHsrmGM6tw/I6kOQG02Z38izaBEl7TmlBKcN3v6G
 FM0sv/sJIMSEggSmixmXSfFHr6IZPCRTZiljbw3b/KylxfR0zWYHDub1QVLq0DTvsKCo
 gSpA==
X-Forwarded-Encrypted: i=1;
 AL+hErFK3OS667EeGDCO/p/3GwGc/8uzaopYJCJFUJfQfr9//WVm8roMbe2EHlmckIStH/n6bNCOT34t6Q==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/smBPPXqarziQ9All6xmqaAM1G5xCe2BDSDcxyYtZMKbijz7pu
 ndBdAHDZEnCvfwO/JcyjfVjaLDHKuw0Q06iIQrGLxGCN/94tslKsfMKl
X-Gm-Gg: AZFdTZeglKKfnWsL7iAy7+ywngnLn91q7WVlPd/w1R36Gv4NHbfaXvlTSGJH6OxPv17
 EMN+uAOnYzVCam2McwjG0+ed//73b1gggszq8c+8XQM08W/qudkPgnXiUU3LBdF1lEWompjLXhk
 DxD7dzctB3wmbqCIWebSQ1x8XghGoK4BwCibGzv5/sFziy40P6zsnYMTiB+A0XW6XwjxSqOUKwM
 uNAVptbnj3AwgSrRKXFENExPX3mln2jquynVOrnrRx0xDJSyAMJbHpFH9qbFFVseQIro7FSinq/
 BiJf33QbmMoZ8gn8iPlP7gRiu++bl22xJMbVa02qZLf3KLE49xfOoB9Tg01fK0xOsXhEuenZ1QT
 RYDkOaVcGn1gMdNolnNBfUJvZAxxoYe5FKpeIUHShgfeMj5kzSFJYhTwahyg1meldKwRKxZcs/v
 xbzevd9SsHyDFHaamlRe+injCsuigzmtEEHeUL/X5VVO61aPcX6oH2+cX2ex34CxJ3pBu7Gy2x7
 zvxRAbszonDcVT/s6qjw1IXTS+5c6TdlC6EcoPdt3qDdCiNsXv4IBDUbr9ordBGagkNJDQ/XMD1
 D6CJIEwkeny+TlctLuSO5IOBYDfWxiXXRfbD0A/MfbJJ3bGfKw==
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bbeb8d0de5mr250691995e9.28.1796727003078; 
 Tue, 08 Dec 2026 02:50:03 -0800 (PST)
Received: from [10.21.229.134] ([57.133.151.69])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm29195239f8f.16.2026.12.08.02.50.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 02:50:02 -0800 (PST)
Message-ID: <591ab5a5-53e1-4ece-a470-a7b578214cb0@gmail.com>
Date: Tue, 8 Dec 2026 11:50:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: xiaolu.xie@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, jani.nikula@linux.intel.com,
 ville.syrjala@linux.intel.com, imre.deak@intel.com,
 Marco Nenciarini <mnencia@kcore.it>
References: <20261020021714.62573-1-xiaolu.xie@intel.com>
 <20261020110418.1272170-1-xiaolu.xie@intel.com>
 <20261020110418.1272170-1-xiaolu.xie@intel.com>
Subject: Re: [PATCH v3] drm/i915/dp: clear and restore MSTM_CTRL around MST
 DPMS off/on
From: Janick Martinez Esturo <janick.martinez.esturo@gmail.com>
Content-Language: en-US
In-Reply-To: <20261020110418.1272170-1-xiaolu.xie@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested v3 on a Dell Pro Precision 7 16 (Panther Lake, xe) with a Dell
Pro Thunderbolt 4 Smart Dock SD25TB4 (Synaptics VMM9430 MST hub, branch
OUI 90:cc:24, dock firmware 01.01.17.01, MST 09.04.03), three monitors
behind the hub (Dell P2722H 1920x1080@60, Lenovo LT2452pwC 1920x1200@60,
iiyama PL2770QS 2560x1440@165). Kernel 7.3.6 (xanmod) with v3 applied.
The only change needed for 7.3.6 was the context of the
intel_dp_mst_verify_dpcd_state() hunk, which still uses
drm_dp_dpcd_readb().

Without the patch all three monitors stay black after a 15 s DPMS off,
on both the old (01.01.04.01) and the current dock firmware; only
replugging the dock's Thunderbolt cable recovers them. With v3, 15 s and
60 s DPMS off both recover all three monitors. The log shows
0x111 <- 04 after the last stream is disabled, and 0x111 <- 07,
POWER_UP_PHY and a LINK_ADDRESS re-probe on wake, with no link retrains.

Details and logs: 
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9915

Tested-by: Janick Martinez Esturo <janick.martinez.esturo@gmail.com>
