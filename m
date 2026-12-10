Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DCA606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZyP16kKe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79E32112225;
	Thu, 10 Dec 2026 09:48:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E5E4112225
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 09:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796896087; x=1828432087;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=iCoDASfjJSGwjgliHNrbp45sA9qsJn1MySKco5J1I5c=;
 b=ZyP16kKeH+N8MSc06hHhB8eJJg9KJyekU36iUCbFhlQu/FYqxFNmdi8C
 c1r6xGyKB13GAFgYoCIr1fLNu93SeY071ZB0cyaFGxoZVSBnBA0S3J8XM
 OANVgU9xkKMNTUOAOPjX5a/7IqSUBtR4bMx1kT8Y4lypAUEkFMcAQj0Gu
 /cLnuRoPZEOz7xIQGLu1V0CBNE61GHDlWHvaCdYHkVx4DZgulwNWRvXMd
 nNaY0VmGGQtRC0v7WlhxIams5hQlF55faLJB2sy94by7Pfzmx39nkbIxB
 GwAvQd8fLSpOMiT6DZF51apEXG8hzne2MkvyRJMKwkvs8Ensyr3P1ngtm Q==;
X-CSE-ConnectionGUID: 9TeVwIxDRra4S2CqgIE8Uw==
X-CSE-MsgGUID: ZFDvppjnQgS9fspDlcwH1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5792607"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5792607"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:48:06 -0800
X-CSE-ConnectionGUID: /Xzk+zkRQ/C5Qf7dahyoMA==
X-CSE-MsgGUID: +4PstOMtTLiQw2HsLFvxvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15568033"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.3])
 ([10.245.244.3])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:48:05 -0800
Message-ID: <953ea754-9243-4153-a0db-0f29477b8963@intel.com>
Date: Thu, 10 Dec 2026 09:48:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/xe/vram: Check the last page of each usable VRAM
 region
To: David Meriin <david.meriin@intel.com>, intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Robert Zmuda Trzebiatowski <robert.zmuda.trzebiatowski@intel.com>
References: <20261209235015.638254-1-david.meriin@intel.com>
 <20261209235015.638254-3-david.meriin@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261209235015.638254-3-david.meriin@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 23:50, David Meriin wrote:
> Run the VRAM memtest on the last page of each usable VRAM region,
> including a separate kernel VRAM region, and keep the memtest BO in the
> region instead of the tile.
> 
> The memtest reserves a kernel BO at the end of the main VRAM region of
> each tile. When the tile has a separate kernel VRAM region, kernel BOs
> are placed there, the reservation at that offset fails and the memtest
> does not run.
> 
> Reserve the BO in the main region with XE_BO_FLAG_FORCE_USER_VRAM and
> keep the CCS overlap check on the main VRAM of tile 0. Also skip regions
> smaller than the 64K BO, and check the last byte of the BO after the GPU
> clear.
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Signed-off-by: David Meriin <david.meriin@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

