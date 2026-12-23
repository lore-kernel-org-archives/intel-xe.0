Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4DB606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 10:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HF5cctfa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 001F010E41B;
	Wed, 23 Dec 2026 10:52:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3749210E4B8
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 10:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798023174; x=1829559174;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=JJf2O3xsNW0qiAflJc2qWFrPsZ751eXTfv3doe/J3lQ=;
 b=HF5cctfa5A3DizWRymunpWBSuqtuHNAwwQGabe2b2wvSPsk7h7gAlkAB
 v9NFkGlCrC6Wv5uHGh5fLVc8hmQYMGqGpd6hnsehFiiXkiBFWe6mzvY+/
 bYQrbiod1vl9aK4mPHOrL5WabZhaDKwCQ8hdY09jjo6434Dpu6VB8id5O
 hbFcnlKTzhp9cftJ1MoiGq4voamK5VCD7B5cop7Y/maJ60pZ8/FZphzkl
 oJMRH6dZ/wEKNWpFBB8f6ZXoOLFYhsX8/OoP9X23JOGR3RvJJXRO9JpQH
 Ve8KgBEKq9N4iVhVZZ/6LLc9bho3J4i7NLKZOsgdjj5NogIw0ABfH2xLg g==;
X-CSE-ConnectionGUID: uJ47qsDoTV6GS/HMTNAIpg==
X-CSE-MsgGUID: X6AP+11ZTjq7CdzQt1MpAw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7067742"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7067742"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:52:54 -0800
X-CSE-ConnectionGUID: +fxYdm1ZRrqwr8W3oIZxVA==
X-CSE-MsgGUID: EUA45kHDRq+Ss0dbnEUQ3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19202790"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.182])
 ([10.245.244.182])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:52:52 -0800
Message-ID: <8571b639-f916-4cbb-a1f2-a8f5fe465deb@intel.com>
Date: Wed, 23 Dec 2026 10:52:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 8/8] drm/xe/kunit: Test VRAM pool allocation
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-9-piotr.piorkowski@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261208120838.1094716-9-piotr.piorkowski@intel.com>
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
> Add KUnit coverage for the VRAM pools of a tile: the default general
> pool and the kernel pool aliasing it, carving out dedicated pools up to
> XE_TTM_VRAM_MGR_MAX_ZONES, also on small BAR, rejecting invalid pools,
> and fpfn/lpfn clamping in xe_vram_pool_place().
> 
> v2:
>   - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
>     that the suite is not built into xe.ko when the KUnit tests are
>     modular (Sashiko).
> v5:
>   - Follow the move of the zone layout to the VRAM manager, finding the
>     zone of an address is now tested with the manager (Matthew Auld).
>   - Rename the test file to tests/xe_vram_kunit.c.
>   - Test carving pools on a small BAR and the rejection of invalid pool
>     purposes.
>   - Keep the fake device data static and include the test headers with
>     the tests/ prefix.
> v6:
>   - Expect the new pool at the top of the region, unless on small BAR
>     (Sashiko).
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
