Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97173606A32D
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 00:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h6Xpbhbk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E0AA10EF33;
	Sat, 19 Dec 2026 00:32:37 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28C6B10E617
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 00:32:31 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-3874cf7625cso3436014eec.0
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797640350; x=1798245150;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6nn8lP87v6ILfmks5I0WxYs+YnyJXPQNxsPMWJhTvDs=;
 b=h6XpbhbkxF9NIw/U797G4WzUoU3QewDNQJUGjcTH0WDfqQ9s0g7XZWK8UJ/5uj8KpP
 mHYSMHI3EnKYudrch4JnU7+QM5P0k1ohoirM564lLm2h4pEgl/Wg5X3lolnqRALVIolp
 73iAxMO9oWKI42jIHQD+EZh+WriIs7EUdTzdSAGkaGURbeHDS23zcPg7uzPpoySDGCYl
 FDDipuYO6aofBBIfQ4eaMY9CeG0c2RgcaAkhi6FUeTfjPsAZ5zCSsxqrvjzTPJjEDUxQ
 iIeYWND654p6Q098gGW5h1Xf8mYhJYn/hG3frIoqVke4lpJHxkBmgIeWN414JneXQ9Jd
 yWNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797640350; x=1798245150;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6nn8lP87v6ILfmks5I0WxYs+YnyJXPQNxsPMWJhTvDs=;
 b=L0F1WfmcwvJhSmOjfyxTrwo+jTzXayIVM6G3iUn12k5pm90/NbAM9npQkEn+yH1giP
 Gubl8JAaGrYp5SmwnklnTRhG8jcK3AnqWfb6pf32ilrrqbuEd46bhuZt2+n42k/CGFd/
 aOE8B19W60Uo0K1rK/g7pKNzH8MFtj52dwnFKHxV+1ADn9oZF+2l/ShzoPWRtmaemK0z
 E2/Su51GVc7XN3AMmOI5UFS/CG+dYu8NOuYSqSepf09TPxp9FEX/Ahpbcj0FqRmNIZKV
 Hc5N7XkoiU9JlhdvHdJMjrr3Xy6h5r5AJLVGOKuOb0BAfak42ASRFWSoZsMQiUXQBUfY
 YtGw==
X-Forwarded-Encrypted: i=1;
 AL+hErE7/FKvNiEpMwPSMMS5vbVzhvGqbHmwy0JmwRN7frvLbvzmSh1JKzpYFSPNCbL9R0h5XU9OZcHErA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEeNmhbptQOS8LFkN9t54qIVfjld5zZ3PjTOm8DL47OkvnKGeiv
 WnEh+iN+qgIHFWUbiG4DCgOZtXA9UHaQThrDuC3GtR79w/xr7U6uzzXqaU0+Q/jlpQ==
X-Gm-Gg: AZFdTZeEtP0gzRjbZn79CslvWfxFUmaUZC7w7tSNc8AWuv6yFcVd0NqNZyHaBSav5/3
 Ae2x+6NpbXE0sqYdU1/+SP/SFmcj6nz7pmuomrcizcxgpGS8HZC/i/by5b59BHZ+hEOUvEaSOpC
 lmu4+YRU4xXMdbWXfZgbKlYbSEvVtRO5tNEE5Vy6zNsrOwqR99U3Ic+HIIWdARTCbJbF+MlF8Ah
 12Z5ECH1v16sbVkYraUit2z7whqHGB8yxo1/JGVQPhgM14d1QkygKB7MXOvv39vTQSzk46HAiMK
 GNTt9dxFW+WCfgZqDdEk7IiC/bg7q1BvJMu3SEeE0TSesxgf1SiRUe/AxY4MWYiuFz7hL+mvRUE
 ThDP026pgQa+1f2quqKUNv3BiwgBxvNnb89crJJ4JFI5XWBhTFWvZqVzV6NQ1sniPRMfdg8ZcfP
 GR1jUD7JkR2TR8osNU5jcwQB7zfKXhFCOODPS3fvyK3VdWh+aMk2cCumaf3EXZMwLNn4lkbpx6S
 zeHs0Sj67J53Z6pNOW13MeHW4o/BDqetBZdqQP0mTsOrRIGIx6C4i3j4pGuR+KxOwh4RJPYnHPR
 j2b/mJeJoVjAXR5CgARb2NNzj2jYxEOAxmu3ol+2VgVx4nnF8U8SNHfrKVs9Jr2uRG2/o3EGo7t
 3QIgGJbbZsKuyKjhNU0n3/wurxCTgdw==
X-Received: by 2002:a05:7300:50a:b0:379:f7aa:1013 with SMTP id
 5a478bee46e88-38a9a36253dmr298576eec.15.1797640349369; 
 Fri, 18 Dec 2026 16:32:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e8ce:d07a:7401:ca32])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30051csm561280eec.5.2026.12.18.16.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 16:32:28 -0800 (PST)
Date: Fri, 18 Dec 2026 16:32:22 -0800
From: Ryan Neph <ryanneph@google.com>
To: Dave Airlie <airlied@gmail.com>
Cc: Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 dri-devel@lists.freedesktop.org, tj@kernel.org, christian.koenig@amd.com, 
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org,
 Waiman Long <longman@redhat.com>, 
 simona@ffwll.ch, intel-xe@lists.freedesktop.org, 
 Albert Esteve <aesteve@redhat.com>,
 Pranjal Arya <pranjal.arya@oss.qualcomm.com>, 
 "T.J. Mercier" <tjmercier@google.com>, Matthew Brost <matthew.brost@intel.com>
Subject: Re: drm/ttm/memcg/lru: enable memcg tracking for ttm, xe and amdgpu
 driver (part 2) (v2).
Message-ID: <ayXIbwgDY47gAHcg@google.com>
References: <20260706052330.1110909-1-airlied@gmail.com>
 <02ba25604e746fefa1a0ba54a76ad486154954ef.camel@linux.intel.com>
 <CAPM=9txH=ZMJB84YJ26UqVrD8JM8foNY4qd_s-d5trigz5tDNw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPM=9txH=ZMJB84YJ26UqVrD8JM8foNY4qd_s-d5trigz5tDNw@mail.gmail.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, all,

On Sun, Jul 26, 2026 at 05:13:45PM +1000, Dave Airlie wrote:
> > 3) IIRC I noticed a patch for dma-heaps where dmemcg was suggested for
> > android, since it separates GPU memory and system memory. Do we plan
> > simething similar here, based on config options?
> 
> I think that is Christian's concern, that we shouldn't do this at all
> here, and we should do it with dmemcg instead, but it seemed a bit
> handwavy and I'm not sure how to turn it into a concrete way forward.
> 
> Dave.

Hoping to revive this thread to share some interest from the Android side
and check on the status.

I'm looking forward to seeing this series land to provide the core memcg
GPU accounting helpers ({charge,uncharge,move}_gpu_page), memory.stat
gauges and the TTM/Xe integration.

For Android's use, I see the per-process private GPU sysmem accounting in
memcg as a useful stepping stone on its own to complement the shared
dma-buf/heap memcg accounting work of [1]. Having a standard memcg API for
GPU system memory gets TTM-backed drivers (like Xe) and others converged on
a single accounting interface that fits in well with Android's recent
adoption for non-GPU use-cases [2].

I'll be happy to help move this forward any way I can.
A few questions to kick things off again:

1. Dave, are you still planning a respin/revive for this? I can help
   with Xe-focused testing if that is a bottleneck.

2. Perhaps we can focus first on the memcg helper API. Should we get the
   cgroups/mm maintainers to take a look at the shape of those in this v2
   and make any adjustments?

3. Regarding Pranjal's earlier question [3] about per-memcg TTM pool
   partitioning vs. keeping the pool memcg-agnostic:
   What are your feelings on whether pooled pages should stay charged to
   the giving cgroup?

We're still working out exactly what the story should be regarding memcg
and GPU shrinkers. But until then, I think the _accounting_ aspect here
holds a lot of value on its own.

[1] https://lore.kernel.org/all/20261124-v2_20230123_tjmercier_google_com-v6-0-dce12fa03ad6@redhat.com/
[2] https://source.android.com/docs/core/perf/memory-limiter
[3] https://lore.kernel.org/all/b8234908-56da-45e9-9e80-0e28f770646e@oss.qualcomm.com/

Ryan Neph
