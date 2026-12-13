Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944C9606A32E
	for <intel-xe@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=HNmayltE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D348710F233;
	Sun, 13 Dec 2026 17:33:26 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11DB710E386
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 03:23:46 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b877050391so1157577a91.0
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 19:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=markrose.ca; s=google; t=1797132225; x=1797737025; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d9574ajJUtm8DQtABCw1ESeRSWJ2aztASLkP9eVtDag=;
 b=HNmayltEGB8Zj52g8TAZPizBNcGjvDU/xXTuRSEQ6Q5bDALRbfcQl+69NqYVzt7p9R
 JMqfAPbmjORoSaZzEYMEtn+BXM6Pla2qf6zeyJ0S3jIaJtlCn7gYb8h/ct4DEL4hR5xz
 E+JgOWsslHqabW0NXJnCk0iLavG6H+a+BbAHU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797132225; x=1797737025;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d9574ajJUtm8DQtABCw1ESeRSWJ2aztASLkP9eVtDag=;
 b=RffOx3CkVr9wQ6ajDoFld7q2RXyhRJgDOMcz9jug/z8oZUr3AqWFQU3zqe8mSEbIGX
 Ttop1TsZoVFtMbGLBxkP6mXlzk5f9QzMetpDNfJLKS9vRLgboakZ2dXEOm9PV5oaQ9rl
 3GyZ7UBLojrH45H/ge2qXkrkRjpRgIiL5AeHGSaVeNJHyK8DzJ3EusOCY2OGTmA/CC9n
 9ceRwbyJh3w6FnPjPB0G0noug1TMnuOdkKwNBKT7ZlCM1HjkMI3078TY9/ISsPH3jE9S
 plJHkp7dWnMtiODNGEWJW5sHPk/WgdPnWck+NX9jO+E/0BvnH1ZLe1pqrjaagV/G0WPx
 jHTA==
X-Forwarded-Encrypted: i=1;
 AL+hErFDY0wEQ11aZJVrdA374D1d3/UF2vuUPfQQEQINSydT2QHPaYAJoMoHdd/3Eiki1Fbf6r3eJ9ng/Q==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGT53wJ9QTV16w0bCi/7MOgIghE6jIO5ex/YjwGTtGMUfwzUbGL
 Vv7w+llXQlK0zLrcN5rsszlMKMmIGH4cMlJ5msbRecUwOtTxJC9iwwxvVtZbMicoKN4=
X-Gm-Gg: AZFdTZcoXgcaeNQuA0HZ7YYrwnOc6RB8JhdRSj2iAUUksBaJC6OTsIgxlAIo6FE+YW2
 1QnGqsC1j/5a0fy54RNOKLNeXpo/HP5TIFt9TB5eM3kQJG69InfbfEzThK75XmMpr4Jxjx2Nq7a
 5DMtfLsdUxRu6Q1kxEtkioYtwb6L+ffhRUKfD72G5DT+JlM1ANZkLWw7Uz75Aq1sxujtelkjvti
 jwHRhxlkE3w1eT3RhRHHpGCG4epslopw/tBx/k6Dpd/AOj9KXiH4U6gSD97u0YZ36H5/STB77eG
 hQi9xA1ovQM02NimDr4ka+SxgHbbEYAvwbdGfZ4AeKAN+OUeA/CuDBh2fkT/Avg/ALAA9X7U9rm
 NnacKxqoB/ruJgUaGM+fJWvwuBc4bf3Bj2Dhnc4C7HkL3KkNnS/MMzjU5MEibb3U/v1AoVucbvp
 q4jWGe7TuSQIo7zMsDs0q1/ut6yy5UlLtMgpcH0/umuHOptKAWM7CkQaJ+UpaGJ6f7ye3/PVkbc
 L1VvZHASSdOpTn/Q/HaLJ5717BUwrYwohvAV63hlpsWub/fYUWGXTSmjRStEL9v6iMRB4HAzE6Y
 XhZFkhliOA6U9Fu3QHdzf9oObgEjZq109+jXLAroVJJD+SxcFraIyyw=
X-Received: by 2002:a17:90b:17cb:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b8dd8d3c47mr1981371a91.41.1797132225442; 
 Sat, 12 Dec 2026 19:23:45 -0800 (PST)
Received: from mark-precision7750.localdomain ([44.32.181.45])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf05b3edsm10210194a91.7.2026.12.12.19.23.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 19:23:44 -0800 (PST)
From: Mark Rose <markrose@markrose.ca>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maarten Lankhorst <dev@lankhorst.se>
Subject: Re: [PATCH 1/4] drm/i915/display: stop using the configurable fence
 timeout
Date: Sat, 12 Dec 2026 21:23:43 -0600
Message-ID: <20261213032343.9789-1-markrose@markrose.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1880e49c9270049d5dfd944a1cbf712d664d02aa.1789069102.git.jani.nikula@intel.com>
References: <1880e49c9270049d5dfd944a1cbf712d664d02aa.1789069102.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 13 Dec 2026 17:33:25 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jani,

Since this went into v7.4-rc1, intel_atomic_commit_fence_wait() waits
for each plane fence with dma_fence_wait(fence, false), and nothing else
bounds that wait. The full wedge on display reset from 3aef9c94c02b
signals every i915 fence, but it can't signal a fence from another
driver: with a PRIME/dma-buf framebuffer whose exporter never signals,
the commit now waits forever. In 7.3 it went ahead after
i915_fence_timeout(), whose Kconfig entry describes it as the "Timeout
for unsignaled foreign fences".

The wait is in commit_tail, uninterruptible. A stuck flip freezes that
CRTC. A stuck nonblocking modeset holds the ordered i915_modeset
workqueue, and every later blocking modeset waits for it in
flush_workqueue(), including the one from drm_atomic_helper_suspend(),
so suspend hangs too.

I see the aim is to match xe, which runs this same code and has always
waited without a limit, so xe has the same exposure, and
drm_atomic_helper_wait_for_fences() doesn't bound the wait either. Was
that intended for foreign fences? If not, the options I see are to keep
a timeout for foreign fences in both drivers, to time out and wedge, or
to make the wait interruptible so the commit can be abandoned. I'm happy
to test a patch on a Comet Lake laptop.

Thanks,
Mark

---
This was found by an AI-assisted review (Claude) of the i915 driver,
from the code; I have not reproduced a stuck fence on hardware yet.
