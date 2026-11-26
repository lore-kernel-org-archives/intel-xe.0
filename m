Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D43D606A338
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWRe8GZg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6C3510F0B4;
	Mon, 30 Nov 2026 14:00:04 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9827310E45D
 for <intel-xe@lists.freedesktop.org>; Thu, 26 Nov 2026 20:58:18 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso58270585e9.0
 for <intel-xe@lists.freedesktop.org>; Thu, 26 Nov 2026 12:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795726697; x=1796331497; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z+QCDtjAYF4EgrAPbxgbLrZU1SIoHOt/s5+B/HO2kdU=;
 b=LWRe8GZg3rwM9Ue0AGPd0v0Lq6WddsgpA/AkVdNKo2lGmVEDVbF/2IeFzvZjvVEr7G
 3LldE5r/c5VbQrWSt+yhJXUMsNOe+bDccRvtXaAyCww9kt+WiY1IL+Yt/BXox/y7ri0D
 wXEFImwc5uNcyTdlYnhv6GW8nXDABegC3ajS4qVT1K8rVv8YVoAe7qUydZq9DK55I/II
 oxehHHxuAGex6T7tOirddREdZaRMhJwMD3olvoUnepUeA6uBr1zAMUk88n1RVnhy/n8X
 3Tma2n5IlmOvwKvfNhIdNFWkwIcxbfAAAWv4nGif2W5GxSxAOiGY4nqdtRqSuRcEkGlm
 xb9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795726697; x=1796331497;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z+QCDtjAYF4EgrAPbxgbLrZU1SIoHOt/s5+B/HO2kdU=;
 b=nQBBHlr4sPuXQmaqc6zIXJ78VYzpySudLtJioTkYx9rk51kdG+AQpMAVODBVZ29r48
 cR6wEHgVe3p/TT8tkqLey1vm/FJ9/dqw9qtut6Qd1v+X1PuHNukbVlYtqaDeWBrm+OyD
 oXVJYFSHSgtxrg5PmI2zhVnt/legNNVV3ydJDtgwRc6Zvf+0L14setqsJ/t8CuBpgFXL
 tUvHysC8Q2RirXIOp8d1UUPW0nExcbzNNTDTvCDzB0XnqF1fUHkzN6/OQyBeAVoofw2H
 sZtFSRPl6e5Har2KSHZC0gmdRam6Lrmo5Ue7lvFknmMJagb0qF4CKDV0/V0VMqfiFo62
 sVig==
X-Gm-Message-State: APuU4Z+ZPhYMkFG+IhNzdcVdho44x3Xb0hkjJhJGTNMFHoLL0fq82Rf2
 kVC9k4fYarLzCcyBxS/rqHPzXe8SwbhKm4Jm/LeFoZWgTjW6eaUPqT34kPFbYSykcPY=
X-Gm-Gg: AZFdTZdDHZE/X5VUFm7lbf2Oq/VLL1asP0Xky+qe/GQayHMxWasv1C8u54rynUFSkfr
 LvEtncXQ7h+5HKgUNoi998PnYnvYQzpFax0RdVY6+1Tun1tCT9qQ1kqblmbJJqgzkbmM4i27kkL
 9XK6hKCYpDOblQzxGWKuuHu9tIkpsmRe7U8AuvJT4E60A0Fc2NDuhzBmpeXKWWnCTT7sxruNeUE
 Dv6+zVxa8QZX813/LsEesOHNZ1n2IdGFgHcPw2xFaWAxwLHeNB7Q0AjXXXv5uZwiBTCxyO5ea5A
 T820DylShobXNwAaf4aQqfl6Bhu0gtMiYjCkT6aW21fe5QtcKzwHKmNCy4tobivclcesj1HCV95
 jJFE0uTp3FgCb/CZbE8EmCdMxddneJJlWjE1aORSbO4x3WhpaRQeQ6tyyEFkQuNmOhYZshNTdoT
 WWpm27lDHfwFamawKGLmB4L0FcPsbYS2pWBWeK2+6zROWf9cI/aVvQlLm86ZdvBfCDLOxz+uXjS
 TtnNFL5R5tHpiRHOoOg5wznB3Fq7Ri8wykf9qtM7fckn5KaU9frmGWrVvkZ5CZ2ezCSCqvMf03O
 7ddzR49+S1hXCvVhjn8nr2IgG3Ss9pBFEU7pibXVpFGYuIsEljCRNmWWjx2x81a3e3zyIUIZ52D
 Vtyk=
X-Received: by 2002:a05:600c:4f84:b0:4bb:5f3b:25a9 with SMTP id
 5b1f17b1804b1-4bb88820f39mr423362785e9.30.1795726696806; 
 Thu, 26 Nov 2026 12:58:16 -0800 (PST)
Received: from localhost (2001-1ae9-5b-ad10--33.ip6.tmcz.cz.
 [2001:1ae9:5b:ad10::33]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb85399d52sm611178075e9.6.2026.11.26.12.58.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Nov 2026 12:58:16 -0800 (PST)
From: Arisa Snowbell <arisa.snowbell@gmail.com>
To: intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Arisa Snowbell <arisa.snowbell@gmail.com>,
 Alexander Usyskin <alexander.usyskin@intel.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] mei: gsc: bind the xe HECI1 device
Date: Thu, 26 Nov 2026 21:57:54 +0100
Message-ID: <20261126205758.49845-3-arisa.snowbell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126205758.49845-1-arisa.snowbell@gmail.com>
References: <20261126205758.49845-1-arisa.snowbell@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:59:48 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe now exposes the DG2 HECI1 interface as "xe.mei-gsc", the same
interface i915 exposes as "i915.mei-gsc".

Signed-off-by: Arisa Snowbell <arisa.snowbell@gmail.com>
---
 drivers/misc/mei/gsc-me.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/misc/mei/gsc-me.c b/drivers/misc/mei/gsc-me.c
index b38ddb04f..69019d5c4 100644
--- a/drivers/misc/mei/gsc-me.c
+++ b/drivers/misc/mei/gsc-me.c
@@ -276,6 +276,10 @@ static const struct auxiliary_device_id mei_gsc_id_table[] = {
 		.name = "xe.mei-gscfi",
 		.driver_data = MEI_ME_GSCFI_CFG,
 	},
+	{
+		.name = "xe.mei-gsc",
+		.driver_data = MEI_ME_GSC_CFG,
+	},
 	{
 		/* sentinel */
 	}
@@ -297,5 +301,6 @@ MODULE_AUTHOR("Intel Corporation");
 MODULE_ALIAS("auxiliary:i915.mei-gsc");
 MODULE_ALIAS("auxiliary:i915.mei-gscfi");
 MODULE_ALIAS("auxiliary:xe.mei-gscfi");
+MODULE_ALIAS("auxiliary:xe.mei-gsc");
 MODULE_DESCRIPTION("Intel(R) Graphics System Controller");
 MODULE_LICENSE("GPL");
-- 
2.56.1

