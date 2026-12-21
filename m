Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C49606A330
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 16:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UQz7GQ1h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A217D10F7A7;
	Mon, 21 Dec 2026 16:55:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6D0C10F7A7
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 16:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797872112; x=1829408112;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=rAtYcMl4FHFM4r1xaJZk1wSpP7Qwy6szrZ5oG81KDCI=;
 b=UQz7GQ1hHSEoZPot3+DFXTgzL5iXt+rJ31K+OTFljkWro4vfiHO/n3hr
 zOfD3t5Ak9NpRbdy5C+jGRBSyWWZfTY4jiBJdNjgzvMrLcpFSc/w0O1SR
 QXbiMJFb9DZITD0/r/auaiVFNOBLTXZ01l9q4UgC4Muh9sDf5MYJhtaDk
 1FOaxmNyaQzQWZEZjCPX7YQinsppdXMe+rx2SQzMFK5bhXRlh9qzUd5kj
 58HaXznBtx4fxZaoq878FmZisg5Isb6TUNZ+rInll/Ks8HrdZSUx882BD
 VhwTwHQ0SWCuE1tGOwYnBjDNy99puPxKrBXp13QyYDMreWY4sg3+/yNKo w==;
X-CSE-ConnectionGUID: nzirZCrzRpydrNs133Kndg==
X-CSE-MsgGUID: VMMWZvjORAmOcJKj5BuSQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6968975"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6968975"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:55:12 -0800
X-CSE-ConnectionGUID: umXRPtVHT7C5+FAdHrVAiQ==
X-CSE-MsgGUID: mRj4fW7pRACXjTFciXMyNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18685115"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.152])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:55:10 -0800
Message-ID: <da9eabc0-93f0-418b-ac65-c95fd3e786c4@intel.com>
Date: Mon, 21 Dec 2026 16:55:07 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/7] drm/xe: Scale schedule-disable waits with the
 preempt timeout
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-13-himal.prasad.ghimiray@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261214112718.4100250-13-himal.prasad.ghimiray@intel.com>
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
> A schedule disable is only acked by GuC once the context is preempted,
> which may take up to its preempt timeout. The TDR and deregister paths
> wait a fixed 5s for that ack and trigger a GT reset when it expires, so
> a preempt timeout above 5s, whether from the engine class default or
> sysfs, turns every timed out job of such a context into a GT reset.
> 
> Wait 5s plus the queue's preempt timeout, as
> guc_exec_queue_wait_suspend_done() already does.
> 
> v2:
> - Keep the full 5s GuC response slack and use usecs_to_jiffies() to
>    avoid a 32-bit overflow (Sashiko)
> - Drop the stale exec queue property reference (Sashiko)
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
