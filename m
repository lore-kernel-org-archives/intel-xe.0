Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28000606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 16:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AGA2uhab
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1EC610E1CD;
	Tue,  8 Dec 2026 16:22:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE53710FCBF
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 16:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796746959; x=1828282959;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=dkz/FiUwI9sXCd46nwpEEYt5KjRWOKcmA0J7EkYoV8A=;
 b=AGA2uhabXV0gJCwZCqtNKR8LLfCeMcM9NV4kP1FPpDalR3nTnXK1/fUN
 11P8xQChW1swxlFsJnnj0EhcNCQviyG1HbtwHhv/7YJx33WxO5JxY38RH
 imJPUws984wZFHY60AzmpsPuqacEalFlJGbXwOGPqN8SsueovtR68+g6A
 D8PqJKtZhLSlLHVrQQD5/AGEPm7OhOuDBhWqpQ3b6nSSCl+1SmICxIzk4
 UxasrQZxi8Y0b/hYi7OTIC7H6pH18xksBOgE5cfbM76y5LLZeNxe/MA4r
 gD4zcyHYsAQrGrYmuU5Ckd794T2Ae1FVYyuKAnVMy9b3PnEMqjxfF3r/0 A==;
X-CSE-ConnectionGUID: St41XHcESP+H3Rwg5SIScQ==
X-CSE-MsgGUID: cgANpZjISPG0SY/X3dcMJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5611509"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5611509"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:22:38 -0800
X-CSE-ConnectionGUID: ofmLZ98CTY+RDq3RPJOB5A==
X-CSE-MsgGUID: xHA7MwDySIaDk6uJjD04iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15229034"
Received: from black.igk.intel.com ([10.91.253.5])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:22:37 -0800
Date: Tue, 8 Dec 2026 17:22:34 +0100
From: Raag Jadav <raag.jadav@intel.com>
To: Riana Tauro <riana.tauro@intel.com>
Cc: intel-xe@lists.freedesktop.org, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, rodrigo.vivi@intel.com,
 badal.nilawar@intel.com, Alexander Usyskin <alexander.usyskin@intel.com>
Subject: Re: [PATCH] drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
Message-ID: <axguymjk3_ymu0Ga@black.igk.intel.com>
References: <20261208144830.970531-2-riana.tauro@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208144830.970531-2-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:18:31PM +0530, Riana Tauro wrote:
> The nvm auxiliary device provides access to the internal non-volatile
> memory on DGFX. During a PCIe FLR the device is reset and MMIO is
> unavailable, so the aux device must not be left bound while the reset
> happens.
> 
> Unbind the nvm aux device when preparing for FLR, and re-create it once
> the device has been fully re-initialized in the resume flow.

I thought the idea with FLR is to not mess with device model, or did
things change?

Raag
