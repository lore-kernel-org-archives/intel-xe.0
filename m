Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524A2606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 16:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XH+EDUWs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A6D010FD01;
	Tue,  8 Dec 2026 16:40:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD3BC10FD01
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 16:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796748040; x=1828284040;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=BOZ5yBk9ImHQVsk5PbJfwbmPV/S8X7LH/QsMa/n7ArI=;
 b=XH+EDUWsmS+qhMnFStUzzDOhQgBv5vX2EDFc6UGyG5feVUEoy/3KURu5
 dEjBvf9YvLPQnGZbSed2+ucssr2HPs/0/3msYiSng9cmYy6FQYKm+Y/vK
 BpO7NDK9z5GjaJCVjXblygIsRur/aLtvIynkk5ne1QhBjehCic2tlOSu4
 xmb7F+28EmWVgyM9j/+lMmyEfx4yQml/EOfhg/oElUNsbNDrWavC4/+ks
 gkqS3tf/keUJwjsZklq5SSMhm0TQAzTW3u3T/oxGZSiVgb2ACRb+XVXox
 GegjIycX8w8soWqWXtMd5iL7fOLvUbAj6u808sS70OhDs+J0bo53iK3a+ w==;
X-CSE-ConnectionGUID: uHObqFCHSWGFx6CijZIQzQ==
X-CSE-MsgGUID: 4qnQ/O97QrKvFOG7i11rxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5806597"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5806597"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:40:37 -0800
X-CSE-ConnectionGUID: FSmLMHwmRw65JD/kQeX7EQ==
X-CSE-MsgGUID: 7r0mS0pxTCS6KYxGv2/iZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15328959"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO [10.245.244.170])
 ([10.245.244.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:40:35 -0800
Message-ID: <dd774770-d1c5-463b-be0b-a16545bc4e37@intel.com>
Date: Tue, 8 Dec 2026 16:40:33 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/8] drm/xe/ttm: Treat zero lpfn as unbounded in
 intersects/compatible
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-2-piotr.piorkowski@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261208120838.1094716-2-piotr.piorkowski@intel.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> TTM defines a zero lpfn as no upper limit. xe_ttm_vram_mgr_new() already
> follows that, but xe_ttm_vram_mgr_intersects() and
> xe_ttm_vram_mgr_compatible() only special-case fpfn == 0 && lpfn == 0.
> With a non-zero fpfn and a zero lpfn they compare the blocks against
> lpfn == 0 literally, so intersects() never reports an overlap and
> compatible() never reports a match.
> 
> Clamp a zero lpfn to the end of the manager before walking the blocks.
> 
> No current caller passes such a placement, so there is no functional
> change.
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

