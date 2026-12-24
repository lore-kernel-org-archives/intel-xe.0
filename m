Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF32606A321
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 09:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YXqJvudw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FDBC10E43C;
	Thu, 24 Dec 2026 09:46:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41A5E10E43C
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 09:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798105555; x=1829641555;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=nupudJQORjHZC2u43uFP1+ntKHum7765ds9qUv3WdvI=;
 b=YXqJvudw1NRUuNAovR6f9hbP9w2DdrhNpHe3upnP7vlX2xN/1eFuNt/y
 s3IZ08pKIQy6/bFHBQ6OvQSzhqnLZklL9OcNtXW9PhDcUaBzvepD8fph1
 Kv1+TT+LPrzM2tYZTN5ZQfMVdIgQjXWG1gQC0oYpHZKQnmkgZLBawk4f2
 q9erqQ12ufLi20oE9TZ6SW2+KFvThkBQ8y9ICNr5PH0MzhDLumXzUmr1T
 PZ/kY2kwjUMgNgqxT3ErqRScrYwcO60wNhuAg5Oab/bf3lesuAxznyK1L
 WqNdYdcSbkIXdg9gg7VZDXb+fJ/ngDaikAuBB22ThZ4Ur7r9vGz/dxL+i A==;
X-CSE-ConnectionGUID: hWtY3N7VQaKRrBisokxcgw==
X-CSE-MsgGUID: /AW5Shm7Tu2fWNTl6XvgZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7103174"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7103174"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:45:54 -0800
X-CSE-ConnectionGUID: u6D+SGlxQFuUuecdnPCX0A==
X-CSE-MsgGUID: vJYe3xjMSbiVDHxiyYax7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19783976"
Received: from alekseim-mobl.ger.corp.intel.com (HELO [10.245.245.3])
 ([10.245.245.3])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:45:53 -0800
Message-ID: <042d3bea-2d61-470e-be78-7a637ebeb5d4@intel.com>
Date: Thu, 24 Dec 2026 09:45:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/8] drm/xe/oa: Wait out the preemption hold-off when
 draining the stream
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-14-himal.prasad.ghimiray@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261222165518.2200388-14-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/2026 16:55, Himal Prasad Ghimiray wrote:
> The TDR now holds off a job that has not started for up to the
> preemption hold-off bound before escalating. On RCS with the 7.5s
> compute preempt timeout this exceeds the job timeout plus one second
> that xe_oa_stream_drain() waits for the last OA batch, so the stream can
> be torn down while the batch is still pending and later reprograms OA.
> 
> Wait for the hold-off bound on top of the job timeout.
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>


