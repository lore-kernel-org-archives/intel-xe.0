Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEAA606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Or/oF8VA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F30A911212C;
	Tue, 15 Dec 2026 17:13:48 +0000 (UTC)
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com
 [209.85.222.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A2B1112046
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 15:25:44 +0000 (UTC)
Received: by mail-qk1-f171.google.com with SMTP id
 af79cd13be357-94960131b30so82929785a.0
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 07:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348343; x=1797953143; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
 b=Or/oF8VAfkwn1t79g5yDOjgx3981yvVsj53AZQ1LfEQV5DtFEA7U7b3N10PDI47fPB
 A+6+MiGqDrH2/XucpyyxHX/+GZuWEckkF3GGCs2jBmfeZOrOKqExsILH/hpzCmYskVrE
 FghFanKHymQ6xwiFABTlI1XCr8DPZPgsIAT4OM/Vqj0pDAQ6NtRrmTPezFvbZ8W0jlez
 speyfAi9aAKi2rLe6PyO4nKOlGZge+2kptybpC3GmmEY+l7gFyqRyrgf37Bc09v3DCbd
 Z3mbV3cH16fb8W+ovCs50gD5+9HRzvJOzWt/timrv6DV1JOaQ/+fCMwkjC+Vp4Z1T9Bp
 3lDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348343; x=1797953143;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
 b=fTL4KRzRvZFgRlevlWvo0x2vMItjuWiXBmr52ZroymDfpcqXsSYcnOn1H5g3PurC8U
 4E/rpGoI/n01J3qMrttasge3ftTKShJZ115xas0EU2FEgr2OgwexJjgAdPtBSZNrQ3yC
 SZWjGVM0y09mahTkRaud9mYaL6ToOX9IQR56Pbd6QiU7qX68o+urKSg8I3UW5zSJLmbm
 AINVn0x5UYoX9fk0rSJmtC2cplkEyWWVsK0/q+kWAT1j2aBIDwIvVoQpwPp6KYAH7/aV
 KKx4kxHBK5VFxf6+CWWOQouK6TKK+rTrpMNTZxTZJHso47yMs59E09rn5X4AqBgmQ2q4
 n7Ew==
X-Forwarded-Encrypted: i=1;
 AL+hErFLdTnb6F+zmTfeJh5LYkixpniG90uoq0k4pBPwEvyPUwfgT6nGih9eFsbCI83jmwK9E0iAr58blg==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHOXQqRDLj9f/goutRzNG/dmUVWvGb7V0ahMQdfC3ewiGL8nJ9l
 +9HsIVVAU4VpQP3pJvrCcaRKD4jo5+FmUjaqAIMpbNl/7kMYOPdxv+iG
X-Gm-Gg: AZFdTZdkSJlnZi0kDVsqJO5c2A0EE66Z0SzNP+IcnNMyYBEN2+VtAT3av1lDUuNs4qI
 gSzngN084urmGoEb0ZqghXJLHVOP3Bi1WYtXeJbyG9xOve/j0ggNflf3Nle/E0hLrOMXO3gHOqa
 tyLrpjoblGwiQwmBtycfmB4CiCYUQOvNShkZK0VCh8hsBHHF05xI5Xt6zzihW2tdTAYGxeXHCKc
 SMejXgYm9ysBdFk/dQK6m4IeRSpwrplynnU2yJCrWjwQ6gT44nHYUTW87FQZaHouJ6cq6tvmKzs
 e1ZKi8QoYSzaha65Uv3jC74AldekYlVqGmBgoycItVwh0vkjtbzoZRZQnuxvHHUEWLOXvf7aWxC
 3suhgfoK8VqWqvwgVQwG5+HmC8wvhg9Smoy1I/qxvFQ4BJGHGg1smioO4P+qsHUNEg6jVdOTsLT
 tTpIgvPm/hI7zILkKKUgATKMTEiz4RWkoKvgtRko+QN9yE9oMeV174WBi5VbZzK3G37ySmR1NfL
 phrrE2d0Sy5BKtLbTdoFtCMnt6e+CpbD0guryflCmXBLKg+YpA1qAUqPzNkwkwFF5C1PzBcsxWh
 ZuReUsU6tQZdrIilT02PQWuimp/vXPdzQTk8RrIUfwIIsekqMyy5eqRjiF/iA4wxWmBsudtMH8b
 1EUdD5S6aKi9Y6O2CN0HMcqT0z+/fukVzvv5I/cIkcOV+DmysGpnYXuxhltfe+7w=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94b003529c3mr1967977885a.34.1797348342677; 
 Tue, 15 Dec 2026 07:25:42 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:25:42 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 10:25:38 -0500
Message-ID: <20261215152539.1736889-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269989@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <sashiko-outbox-269989@kernel.org>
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

> Can updating up to four infoframes sequentially via intel_write_infoframe()
> exceed the 100 us vblank evasion budget in commit_pipe_pre_planes()?

Not on the machine that I tested, an Alder Lake-N mini PC (N100,
display 13) with an HDMI panel at 1024x600.

In practice a fastset writes at most three infoframes: SPD data is
constant, so it only changes on the first commit after boot, and a
fastset can't turn the HDR infoframe on or off. Four would need firmware
that already sends HDR metadata.

To time more than that, I added a test-only module parameter that
rewrites GCP and every enabled infoframe on each fastset, with AVI, SPD,
vendor and HDR all enabled, and measured with
CONFIG_DRM_I915_DEBUG_VBLANK_EVADE. Average and longest update under
vblank evasion, without and with the rewrites (1000 commits each):
- i915, idle: 7.4 and 16.9 us without, 14.7 and 23.9 us with.
- i915, all CPUs busy: 6.5 and 11.6 us without, 14.9 and 41.9 us with.
- xe, idle: 8.3 and 32.6 us without, 15.4 and 25.8 us with.
- xe, all CPUs busy: 6.7 and 31.4 us without, 14.8 and 40.4 us with.

So GCP and the four infoframes take 7 to 8 us, and the longest updates
depend more on the load than on the infoframes. None went over the
budget.

On this machine neither driver takes a lock per MMIO access (display
12+), so this doesn't cover HSW to ICL under i915, which take the mmio
lock on each access, or LNL and later, which take the DMC wakelock (and
on LNL do four dummy writes before each read). I can't measure those.
Batching would need a fastset version of hsw_write_infoframe(), so I'd
rather keep the shared path unless a platform comes close to the budget.
