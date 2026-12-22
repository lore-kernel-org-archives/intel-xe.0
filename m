Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633AB606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 13:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrhQddtB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28FAD10E5C0;
	Tue, 22 Dec 2026 13:07:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C0D510E5C0
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 13:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797944819; x=1829480819;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=upKjGDTQUUaD/MFxq9w9JE3umNvqXZJrgkPlNHqx8gE=;
 b=OrhQddtBlbmfJrgV5gSwBb1dMGOVDsARpPAERKpFNyEeGctLUUEW0YJ3
 jrdBAHnzeKSxaC/3tg3D5Uwrhx4JKdemTlZRGYvrsyRHhhinvZ5Rtj1iD
 1nbk5WgGsnQC48D8D+I0H8sMZ+1rgAzwig5Ihu41E1lzMGQtN4fgXbYIj
 cjBg/U38b2HaQPFvJ5H0PUEQ8niqQtcBRfKLSJ1f6rPK44MK8cFUL4msa
 s4H1q7rWMpjuM8QHfouXT/c0PUazzsBL5JM9vjr3tF+uETyw26Vt1EShY
 pjo0QKWflcg0FJu2CxJk1e1UneZcDzwiiWaeD+5eAzr15ZFM3uFurDahw A==;
X-CSE-ConnectionGUID: odMqqv5iQcCVVpurzchvFg==
X-CSE-MsgGUID: gHYnH6PESiCGLAz1rdA+PA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7011734"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7011734"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:06:59 -0800
X-CSE-ConnectionGUID: Mas4JbsyQEWcBod22xp/8Q==
X-CSE-MsgGUID: AdyOaNaTRa+csIR/M5nr1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19763213"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.244.51])
 ([10.245.244.51])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:06:57 -0800
Message-ID: <22f916a1-89b0-4554-9dd1-63eba4220438@intel.com>
Date: Tue, 22 Dec 2026 13:06:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/7] drm/xe: Kick timed out jobs off the engine with
 the minimum preempt timeout
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-16-himal.prasad.ghimiray@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261214112718.4100250-16-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 11:27, Himal Prasad Ghimiray wrote:
> The TDR disables scheduling of a timed out queue with the minimum
> preempt timeout only when the timeout check was skipped. This dates
> back to when the schedule disable was issued before the timeout check,
> to sample the context timestamp, and the job could still turn out to
> be healthy, so it had to be preempted gracefully.
> 
> Since commit bb63e7257e63 ("drm/xe: Avoid toggling schedule state to
> check LRC timestamp in TDR") the timeout check and capture are done
> before the schedule disable, which is only reached once the job is
> deemed hung and the queue banned. Nothing depends on the context
> yielding anymore, but GuC still waits out its preempt timeout before
> resetting the engine, delaying recovery by up to that timeout.
> 
> Always use the minimum preempt timeout.
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

