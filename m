Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F8C606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 13:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGEu25ZS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E8321121A9;
	Wed,  2 Dec 2026 13:16:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 531841121A9
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 13:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796217411; x=1827753411;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=wL5dA/6Nkltgh1vAYPL7NUtcEr/alvbiUihY9dn7U10=;
 b=XGEu25ZSGqolM5lIh7VOiQ6aVFUJ6JM43G1KS88Yxb50IpIkHDDPDniq
 s+Y7+KzHOUZCDfazfxwrto8PqvHv66focB74lYjDjWe58V9sN/ZWUpwz6
 99WBcyKWq80YKl7Swbp9gGJ8sVdcOZOWtDUtmrA1i2MjIjp8T08jTA/kb
 NcwTsag13xFumqhvxE5Gm62ZZaWSNstJxLEnzosNwEx1rcJh/1rFgF2VJ
 /d8d/zXMt9MnMhmwQd3nKo+rwyss7iTOwg6YdU+KtjFXciQssjw8AfFpv
 NuK8FD+xLZCXMp1WpEkqwdxRL/+PCGu9kAtHkqIHSooCQ63PCvywEoNmw A==;
X-CSE-ConnectionGUID: fEFDkUpbTu6RJKczrmmwSw==
X-CSE-MsgGUID: I5U15qzKRxKwGuNP5mruJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5245958"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5245958"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:16:50 -0800
X-CSE-ConnectionGUID: GCyMX1j/RWygg1HFwhFXwQ==
X-CSE-MsgGUID: D+oDMMa/SRKDHOPw9hq7ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="14046871"
Received: from black.igk.intel.com ([10.91.253.5])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:16:48 -0800
Date: Wed, 2 Dec 2026 14:16:44 +0100
From: Raag Jadav <raag.jadav@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com,
 sk.anirban@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com
Subject: Re: [PATCH v1 1/4] drm/xe/ras: Add helper to check hard-offlined pages
Message-ID: <axAaPPhnhjHtkLzA@black.igk.intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:27:16PM +0530, Mallesh Koujalagi wrote:
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> 
> Introduce page_is_hard_offlined() to encapsulate the lookup of
> hard-offlined pages in the offlined_pages xarray.
> 
> Cc: Raag Jadav <raag.jadav@intel.com>

Not sure why I'm here? I know nothing about this feature :)

Raag
