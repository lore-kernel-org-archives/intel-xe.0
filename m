Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FB7606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 10:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4IF4p8q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2083210F171;
	Wed, 23 Dec 2026 10:41:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB57A10F171
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 10:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798022485; x=1829558485;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=Eqni+D4yeMZBAKs5W65SQXMbrVKjzKUcP3Wpy2WvUBs=;
 b=b4IF4p8qb7vKOOLgy2LtImio2Ce9Lx7HKlhcLQSCuYmEjD9oqLvpisgV
 o20Jv4zojYJlhZesL868xWYAmstqCK3tgOoH2wTmOg32Am2tBR8TXptvd
 2oWmOXURs62yo7v3z7n2zvWRJEDQN5C5HNkQS7xz2OFARn5nL7zDruItp
 4yVH4Od1erig311bcuZJA5PBD3qWJmCH5lBdWHEJ6klMkO2LGpd/08dWe
 VMM400plWkX0C5LlyOlySHmtXKLSVcAheG0yjrdoqC0DzmJQAy845V9fI
 a4p32u3GqlJxvTjbBD5Sbbo9m5flI2cAyoCT8vaBPysS/PbpS4bd1+QW3 A==;
X-CSE-ConnectionGUID: cFG6JSgKRAaZ04Y6/KFPVA==
X-CSE-MsgGUID: IatPUJ9uTdmYLd3GL4w2tA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7100455"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7100455"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:41:21 -0800
X-CSE-ConnectionGUID: /33FsTi2TNyblgwD8n5fDQ==
X-CSE-MsgGUID: 3D8Y1df5SqC5mbKsmieCKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19376434"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.182])
 ([10.245.244.182])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:41:21 -0800
Message-ID: <a29be40d-dda0-48bf-b802-d8de6d001255@intel.com>
Date: Wed, 23 Dec 2026 10:41:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/8] drm/xe/vram: Make VRAM pools the allocation handle
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-5-piotr.piorkowski@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261208120838.1094716-5-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> Convert tile->mem.vram, tile->mem.kernel_vram and the BO placement paths
> from struct xe_vram_region to struct xe_vram_pool, so that a region can
> later be split without touching every user again. Callers that need the
> physical properties of the region (BAR mapping, DPA base, stolen and CCS
> layout, debugfs) now go through pool->region explicitly.
> 
> For now each tile region has a single zones[0] spanning its whole usable
> range, and kernel_vram aliases the general pool. xe_vram_pool_place()
> sets the memory type and clamps fpfn/lpfn to the pool's zone without
> widening a range already set by the caller, such as the CPU visible
> range on small BAR.
> 
> BO creation and BO migration resolve the pool through the same helper,
> so they always agree on the target zone. The PF reports the free VRAM of
> the pool backing VF LMEM.
> 
> An exact address of a fixed placement (e.g. the BIOS initial plane or
> the memtest BO) is dictated externally, not by the BO type, so
> __xe_bo_fixed_placement() places it in the zone containing that address
> and rejects it if it crosses the zone end. A fixed range is narrowed to
> the zone of the pool, like any other placement.
> 
> No functional change intended.
> 
> v2:
>   - Handle tiles without a VRAM pool on integrated GPUs (Sashiko).
> v3:
>   - Place fixed placements in the pool covering their address, not in the
>     pool serving their purpose (Sashiko).
> v5:
>   - Take the range of a pool from its zone instead of keeping a copy in
>     the pool, and look up the zone by address for fixed placements
>     (Matthew Auld).
>   - Reword commit message (Matthew Auld).
>   - Look up the zone by address only for an exact fixed placement, and
>     narrow a fixed range to the zone of the pool. Reject a range that
>     does not fit in that zone with -EINVAL, whether the region is split or
>     not, and a range that ends before it starts.
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
