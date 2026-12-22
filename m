Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC97606A339
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 16:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQGNSUay
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D232510E3ED;
	Tue, 22 Dec 2026 16:20:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ADBC10E3ED
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 16:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797956443; x=1829492443;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=f+IxOmYTJET4y0kxsK+UYdQri1Nc/Ef0v3/CR51Qluo=;
 b=dQGNSUayBOuD3ZFUAI5kaxn/07IRlcaenz0sW5V8gDZrWtFHrKYUsbn3
 +NvgPeZXNoV8QPHlXeeWauQBPchLsqSarLGGOkQvdjJjGfz67QdjdrUoP
 M0cPz7lb4o1kSCeTphfUK5+9kKI8n7TkE7tVOvLRxAIq3UyEm0Z2d4fYU
 u42F5ZeCeRX7Hhx1TpdxnLpLJZYKbrAAGuSyztKgRY7K4vbYAWqZzRZWk
 D+2mQ672nP3KXeNlLGBJ7UyO7ARwVEuzG6QUK+tUGeTsCSAACXtazKYEp
 0SUzw7nmSjDuMq3gpgWMYb/hQ6RlKNXUrZ+/Sf3QRbzTMLRM2E0ikudcc g==;
X-CSE-ConnectionGUID: ZwQVi/FwQkKYskzE5lUKew==
X-CSE-MsgGUID: 8UreF+AIQQaSi4Y1D7JmKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6954781"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6954781"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:20:42 -0800
X-CSE-ConnectionGUID: 4qMOM//rQj6fdNC6rLDzbQ==
X-CSE-MsgGUID: RlLiXq9oTHCd9Y9dSCAyAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20803458"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.244.51])
 ([10.245.244.51])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:20:41 -0800
Message-ID: <2ae25641-6ee3-4a7d-8067-81126c48e84a@intel.com>
Date: Tue, 22 Dec 2026 16:20:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 7/8] drm/xe/kunit: Test zoned VRAM manager
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-8-piotr.piorkowski@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261208120838.1094716-8-piotr.piorkowski@intel.com>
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> Add KUnit coverage for the zone handling in xe_ttm_vram_mgr: carving
> zones out of a region (including invalid sizes and alignment), picking
> the zone for a placement range, address to zone lookup, per-pool total
> and CPU visible usage across the small BAR boundary, and intersects() and
> compatible() for places inside, outside and across the zone of a
> resource, including places without an upper limit and resources that
> are only partly CPU visible.
> 
> v2:
>   - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
>     that the suite is not built into xe.ko when the KUnit tests are
>     modular (Sashiko).
> v5:
>   - Follow the move of the zone layout to the VRAM manager, and test
>     adding zones (Matthew Auld).
>   - Release the buddy allocators and the lock with KUnit actions, so that
>     a failed assertion does not leak them.
>   - Rename the test file to tests/xe_ttm_vram_mgr_kunit.c.
>   - Test intersects() and compatible().
> v6:
>   - Test carving a zone out of the top of a region (Sashiko).
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

