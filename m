Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EEE606A333
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lagy9xrV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75CA510F596;
	Mon, 21 Dec 2026 11:57:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94B0D10E936
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797854238; x=1829390238;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=c5iIGL2VuyU6XRTqNGBHYmBRAAJNhu1WDlN7CJMfWrM=;
 b=lagy9xrVDDbMOUQFxxqBtn05Ugb7HdoCP1z6kIXeHg3IiZSs121b/k/u
 3KUJgLP73OOC7KJdZaHh2b56r65ZyEm2mOn49yzdTNat/G0UYP14XSkNd
 M+6sRXWZQYdxiBlRpKw3oDi/M70n9CNgdLEIDMuPm6cudEsJhy6UDa1AF
 LAeZZ2ncVW7U7zvHxUjQmoCZ2WdiXzZBbmEmAkoj3wE5HE9+y/2WEP5xT
 kg9jp8vQLC8aqcKsyzmhf8mNxrYMKx2ItaOEzuANN2rAPKTqw3W6SrG0Y
 s6sMSrxxHdTCLUbjfAy0b/sOj6Opsonmo5+bezhcofNNl6MCYZGvyl4+S A==;
X-CSE-ConnectionGUID: Tf2G2iKgSRyWJvo1c4mCtQ==
X-CSE-MsgGUID: bDm7UYVPShm8cJFK5CLYsg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="213822"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="213822"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 03:57:18 -0800
X-CSE-ConnectionGUID: VjQpnkV9RkmEad0s4w+zBQ==
X-CSE-MsgGUID: GxZMBdp/QjCLAy8rB5pxyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20366996"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.152])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 03:57:15 -0800
Message-ID: <4686d3cc-f8ab-46e4-ae97-b1543d475a5e@intel.com>
Date: Mon, 21 Dec 2026 11:57:13 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/7] drm/xe: Keep preempt timeout below job timeout for
 non-LR exec queues
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-10-himal.prasad.ghimiray@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261214112718.4100250-10-himal.prasad.ghimiray@intel.com>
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
> A job waiting behind a non-yielding context only runs once GuC resets
> that context at its preempt timeout. If that is not below the job
> timeout, the waiting job's TDR fires first.
> 
> Clamp the preempt timeout of non-LR exec queues to the job timeout minus
> min(1s, job_timeout_ms / 2) and notify once when this happens.
> 
> v2:
> - Leave a margin below the job timeout
> - Fix commit message
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
