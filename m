Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41127606A322
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z/ZrVE5o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE76510FE28;
	Thu, 17 Dec 2026 04:43:51 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62C4610FB76
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482610;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
 b=Z/ZrVE5oR+4j4aK9hH1LkiXQu+zvdCmjL0EKA7Q7Nakd6btRac14SvYzQPnVwyzs0gi4IL
 qj4G404C0WOm9xat9ZGORExA9J3m6s6yAjcyqXxs1BMlwhYYpKjWAAStJRzWLqxtJjhX/m
 H1yxIC7i4TcEOxBowOj03ke3fIoeQI4=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-357-8X6r3lVhO3evK3PsWELc5g-1; Thu, 17 Dec 2026 04:43:28 +0000
X-MC-Unique: 8X6r3lVhO3evK3PsWELc5g-1
X-Mimecast-MFC-AGG-ID: 8X6r3lVhO3evK3PsWELc5g_1797482607
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c54c61a9a7so115892e87.2
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482607; x=1798087407;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
 b=YaoqWR/ivjXQoiu+OSlJGXexd+/bAMna+YMVxwGarVw1+Brbpcuzg4NoYHGEgYfr4o
 ghpskJwOsIcW1V695rcuyr3cCteiMmYtoLJxV/O23SJqUi+5bQY3sw/D6urBhKqYS43c
 tCBNcWmRROCF9diSz0fairqdtlVgul/F40ujIOJzF/wRVmsS/vwP7LYfsNxcU0b8JUO3
 qYZpfqxKPuthq9tpy/ABxzFYvgzImYFUx9qfTfPKQy1hvz0QQ2Jc6TRHZQWoMXHVv3uJ
 I2WjP9k/QeXqLHYQNCXnmKr1tgKrNIp/yg/cTvAc0pa1ns6oeGc7gY2O9yTfHVigxBkv
 zXTw==
X-Forwarded-Encrypted: i=1;
 AL+hErEgdEYHotmN78XSIRyPmhXNIoXRBXn/Rg4dbrkpDcs0z4pw+WL2nZRbkUoMxmD2EmU1+TqekvIZJQ==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBoBdiEs3U5BN99n1TCgVdKcJn83kvIwOHuNJzkhrPFGei2OFK
 Gr1IovbY9pJGzqyunxyatP16SNf+D6RxiDMh+EwuUZL+Dk/Dqeety+wwOAMlyX0CrLjcG3x2Fm5
 fOoajKv1i11UJowJZCh4RLJRVq7LKYYZ6Qj2APsDg6bXRjVQdlC6Oh5v1KYg+1ZCENIs=
X-Gm-Gg: AZFdTZfsgR6oGaw5qhH9yrQkzOZ5h20rRKYwlFNk/LV3ri5lV7RtcxpRkWWd8nExDfC
 813CDPfssUZukjr9ezl82OTR+IT4xQtsqXacBTcVm87mkxNxkBwykk/XXzhlS42rqr9BkmN+4Zn
 SD9AichiTzqSqvGFWD4rIAi8VNuk6SgzPptYvu5vl8vJ6CDOh0cuNW7XmMX/co36CvVfQYFiZBP
 CHivOKiDZ4PLgA4S8j29w03dUPHjW/0KYoj/Yq7hqPUIniQli5hW7Wuqgh/hDJ7/Iv9NfQOlCkv
 /XXTedL1puHx725XBm+lp+DTxQSrzNphPFWTRubKpXVRM6ELN+s679swy1f8s9jEY59z6TEd3fW
 5kfLzcyKFmq8WbMi9XKFKR5qnaSKSDMCsihotyzXWzkd2mokyk/1snBUG9M8KnX/2Mzr9Mioz1p
 GsEUNL
X-Received: by 2002:a05:6512:3b94:b0:5c5:4c60:d53c with SMTP id
 2adb3069b0e04-5c55ac75b2bmr156182e87.7.1797482606978; 
 Wed, 16 Dec 2026 20:43:26 -0800 (PST)
X-Received: by 2002:a05:6512:3b94:b0:5c5:4c60:d53c with SMTP id
 2adb3069b0e04-5c55ac75b2bmr156171e87.7.1797482606475; 
 Wed, 16 Dec 2026 20:43:26 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:25 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 16/19] drm/nouveau/nvif: keep the pushbuffer clamped on a
 GPFIFO wait timeout
Date: Thu, 17 Dec 2026 06:42:05 +0200
Message-ID: <20261217044208.3464597-17-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: HIq2OY4Z-Ffa-IMacy3yT_D3KFHPw2lMjeVsEZedmtc_1797482607
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

When the last GPFIFO entry is used, the pushbuffer end is clamped to the
current position, so that the next PUSH_WAIT() comes back to
nvif_chan_gpfifo_wait() and waits for GPFIFO space. That function first
waits for pushbuffer space, which can move the end forward again, and
then for GPFIFO space. If the latter times out, the end stays moved: the
next pushes skip the wait, hit WARN_ON(!chan->gpfifo.free) in the GPFIFO
push and are dropped. Clamp the end again on that timeout.

Fixes: d1fb887a08d8 ("drm/nouveau/nv50-: separate CHANNEL_GPFIFO handling out from CHANNEL_DMA")
Cc: Lyude Paul <lyude@redhat.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nvif/chan.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvif/chan.c b/drivers/gpu/drm/nouveau/nvif/chan.c
index 80c01017d642..8119813d8c24 100644
--- a/drivers/gpu/drm/nouveau/nvif/chan.c
+++ b/drivers/gpu/drm/nouveau/nvif/chan.c
@@ -83,8 +83,14 @@ nvif_chan_gpfifo_wait(struct nvif_chan *chan, u32 gpfifo_nr, u32 push_nr)
 			chan->gpfifo.free += chan->gpfifo.max + 1;
 
 		if (chan->gpfifo.free < gpfifo_nr) {
-			if (!time--)
+			if (!time--) {
+				/*
+				 * Clamped again, as by the GPFIFO push: the
+				 * pushbuffer wait above may have moved the end.
+				 */
+				push->end = push->cur;
 				return -ETIMEDOUT;
+			}
 			udelay(1);
 		}
 	}
-- 
2.55.0

