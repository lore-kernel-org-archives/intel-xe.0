Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93520606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 16:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1AQM0w0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DC7E10F7A7;
	Mon, 21 Dec 2026 16:56:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B36B110F7A7
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 16:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797872184; x=1829408184;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=Lc9jVL62r7gFTHpbSPADBFoLupYdiyn8RLQjJfc8Kr8=;
 b=c1AQM0w0aAoUJp/AWYZOPx88RPiaj1yEYKxbhkTGCKir8woEEGuZluKw
 JlXpv4JrkCaIXVAuzOdx2896YCHJ0YNb4f3MbF2yi40bB13krzvzADYOS
 xQLQQ6OxhxjUAux1/rA5+iEZPytSumrB6VC7q4ETweDaB3oUAcrRaSYKB
 +RbHvM9M+BKZ0C/GEiBqfgSjvRWtXqQMI+844+NVY8+NTgFbwsJ14pZ/Q
 F9A0nfItRKcQlK+oSuC4KAmKTzcb4rHIdkq49aDMj5++J44uo/AeiG+9o
 mNoBGoxfDtczJ4E8Ou/0fUyvSBgznKGJcngHKybMAypSfmkdqkaDteIva w==;
X-CSE-ConnectionGUID: 75oRWBX/RsOSPkNZyM4/0A==
X-CSE-MsgGUID: CjciP/72QeqEWwv2p8ihFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6969031"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6969031"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:56:24 -0800
X-CSE-ConnectionGUID: 3uqLkjMeS6eZ9mtm+FMDbA==
X-CSE-MsgGUID: 6NekI6ItTt+7TxurffklZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18685307"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.152])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:56:22 -0800
Message-ID: <3c33aec7-cd46-4f86-b339-57b2a2087b19@intel.com>
Date: Mon, 21 Dec 2026 16:56:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/7] Revert "drm/xe/cri: Increase default CCS preempt
 timeout to 7.5s"
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-14-himal.prasad.ghimiray@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261214112718.4100250-14-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 11:27, Himal Prasad Ghimiray wrote:
> This reverts commit 2868e2fa60eb.
> 
> Thread-group preemption is selected by userspace per context and is not
> specific to CRI, so instead of  CRI-only override replaces it with a
> Kconfig default for the compute engine class on all platforms.
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

