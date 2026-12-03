Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CC1606A33E
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=AF9TKxAX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 269D710E7B1;
	Thu,  3 Dec 2026 21:51:25 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BBB210E75E
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 16:28:24 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso102762035e9.2
 for <intel-xe@lists.freedesktop.org>; Thu, 03 Dec 2026 08:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=hlavki.eu; s=google; t=1796315303; x=1796920103; darn=lists.freedesktop.org; 
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AMPdqz1FAollLlyyEDGS1ps/4A3MN/X82kY7VDW331s=;
 b=AF9TKxAXdZmmbH+JYDHatH0DdtRs2QKUlQOJ1stTKxSRJua2qllN3/WeBwiKi+XbAA
 LqujdTb59xls/fTJ1D8PXqY3GVuMsGXVwE73J9S7XpmIvAwEZJ1gbYA10YiVOtA8oRRI
 uhBiG5aPSsUhnC0j4Udh68Km5yUzXmg47myeoHfYvj2pUgBfN1Oz5Yzh0XCNrtOVct0H
 KoEKeBvOSX4Ssehit6t4ab40+7Bk0+FagPGEN3Gv/+fW6WzYantG+0DHYpowgo2ioL8i
 Uv609PEVA2bRt3pbui21SjYfyAzUBsq1jjVHjNfQL75KcJMZpchzXzTOmxd5gnX2qRSM
 0q/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796315303; x=1796920103;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AMPdqz1FAollLlyyEDGS1ps/4A3MN/X82kY7VDW331s=;
 b=oDMIaQdApyEebDSC5W5NVX6/mKQ1gomSvKxBTWOJBCvsLpERUdeRpvw3VYcRV9jrBg
 cEis8hDkHwQU2thvYxO+Axm+/bhx/08m847DF7ebb9Q3kR/SBLGvoKWxy5wL61SRGIhu
 QTEG34pBvBtgczOAUPxkUgmatM0SwZu1prM1MybOmxY+Nhx6ed+M5ddEyMRvEbDp/xfr
 zHmLVlKqCZqUqkofqhmmCBg6mBSreCi1N7SqXipt69vrBoFuAv0BABTPpneFH+uhI8rD
 8pfbYaRIkO6b+eSGJhDVaR5H3oCgnZsSYWBP1KWHlgef4jDMJsjCG+Q5I7gmbxugpTs1
 wV4A==
X-Gm-Message-State: APuU4Z9AxWjI8RzFd6d8amqn+zSkHdqnyWBoG8dX0BzSPiIoNbKk/FTK
 MWlLlLOakuR9xy3J/+iehmzhLJLtfcORh4M1AXHLOQzN4JesWKIqYKHsK+TGeEjrHhvtjEKudiQ
 fCD9H03c=
X-Gm-Gg: AZFdTZdQMfg/7Jsslqy/zuxFD1CnWuexVGNSz5ooSpNzOvwu3UAoyKq2WmJk0BlJAGq
 IOlQfDHnpxGIuWm/wihM3L6mZTY9oxtwTnqjL4K75OBOxuUy0hpmioZ/n1cPfNbPW0suYxdaLcW
 V9ZAumZOKs2sv1+HANO+sZBOutSaI8Ii7PvUQ2opHz119JMY5KMt2Z6iKgxCNNkspv2Aw2rJpSb
 r9R1w+C22EjPs+d01+4u4nnHe0ple3sZ3t8OVx/ypQ2mUg6AyAwx8/L4OBY0RCQ6lJreC1cxpiD
 n2KgPakLsikaUcNyJvVvyyNzos3Ok0t54RkzuQIyGT/12ChVGQvkroJCks39H7nZdhmQ/hfPTJF
 lzZocRO9933LKKE16HH/VeZaomndRvxmI6MOf60LtkdUcpsB0l0UIAAFPKExLgeVScwv80C77U4
 A0S7RpjWusEg0pUnbg5HP+gJJvB8GSNAsDIeqsbCcURmTD0jCeCjTs7t0Olb9rBmtOkkkYZJlPb
 ncCg02re+Do9h7lqnNaFlHggKN/UnM6xEiqNDpla3jsRuGKwyg5FZvS2V08Y3wFnQhSF5Rp+DnX
 9nS2U6AQV/JDvfdgJSBjO7iUqKIWgJg7CuoqrTVU7kV5DJ+uBJg4Iwk4MmuDqnCmzyz6gxmPcQS
 aIJnw4kYwk6Hsha2XK8zwM1iS039zoOXtSOs8QxS4qpASBlmNbKihOYqPtPXn5fb8
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id
 5b1f17b1804b1-4bb888120famr886466875e9.16.1796315302451; 
 Thu, 03 Dec 2026 08:28:22 -0800 (PST)
Received: from hlknb.localnet
 (2001-1aef-176-5258-e166-df08-8aee-de85.ip6.tmcz.cz.
 [2001:1aef:176:5258:e166:df08:8aee:de85])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm69690f8f.24.2026.12.03.08.28.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 08:28:21 -0800 (PST)
From: Michal Hlavac <miso@hlavki.eu>
To: sashiko-reviews@lists.linux.dev
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH RFC 2/2] drm/xe/pmu: Don't hold forcewake while events are
 open
Date: Thu, 03 Dec 2026 17:28:05 +0100
Message-ID: <KFibrOhyQ2uKB6d0AHAQHA@hlavki.eu>
In-Reply-To: <sashiko-outbox-247880@kernel.org>
References: <20261202-xe-pmu-forcewake-rfc-v1-0-d048943a313f@hlavki.eu>
 <20261202-xe-pmu-forcewake-rfc-v1-2-d048943a313f@hlavki.eu>
 <sashiko-outbox-247880@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-Mailman-Approved-At: Thu, 03 Dec 2026 21:51:23 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review.

Both points are about patch 2 only. Before going into them I would like to
ask the maintainers which of the two fixes they prefer:

 - patch 1 alone: keep the forcewake and release it across system suspend, or
 - patch 2: no forcewake in the PMU at all.

If it is patch 1, these two points don't apply. If it is patch 2, we can
discuss what needs to be fixed there and I will send a v2.

The series did not get a CI run because my address is not on the allowlist
(LGCI.VerificationFailed). Could someone trigger a retest on
https://patchwork.freedesktop.org/series/180417/ ?

Thanks,
Michal

  On Thu, 03 Dec 2026, sashiko-bot wrote:
  > Sashiko AI review found 2 potential issues to consider:



