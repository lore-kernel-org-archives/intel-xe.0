Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CE4606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 12:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C9iIK7bc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1459510F566;
	Mon, 14 Dec 2026 12:05:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8E8810F551;
 Mon, 14 Dec 2026 12:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797249948; x=1828785948;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=fzEcgKgAV9hHkMpIypmD6myzIPOh+Yh9Xsj0IUl321I=;
 b=C9iIK7bcKBOWaBcwDdiM0/VDW7OnKkiUNMiSOZVuDofC29dl0nIif3nz
 WC+bkeyEixXPTSU9FX5kBrsVg1OjJIys/G010BPX5kiOp89dJdWqH8yDO
 xuKX0UKDjjCSWyXToRU8+UlC3G0zlBRk7KrGjbQG7wv3dffecxRwOJbSR
 8lhLi4vHj8vHolF2Ll0JBg/Yn2xTTPESq6sMZcQ+rIwoTpkgWpBPNG/bl
 6xZhmGYMkrWdiS58rrr+HQk36GgxATjMP7cUhFcxyREnMdrpgkN+oOX6S
 pJyAH2ZJIHj6PYzp3up8iZ8Kew9UoKgz9TUjQuBxuGxDFZLL5VKidIwkQ w==;
X-CSE-ConnectionGUID: PnrOKT5AR0SK5x4luUajzA==
X-CSE-MsgGUID: A227SpFnRHW84aLNqNU8ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6185078"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6185078"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:03:56 -0800
X-CSE-ConnectionGUID: ybobsadGRZSP++hewLp/sA==
X-CSE-MsgGUID: 4VSbHiW9S9yMHArO3LniMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16557587"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:03:53 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Michael Milton <michael.r.milton@gmail.com>, rodrigo.vivi@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, Uma
 Shankar <uma.shankar@intel.com>
Subject: Re: PROBLEM: `Can't reduce link training parameters after failure`
 with HDMI monitor connected through USB Hub
In-Reply-To: <CAJBgxBkwj+qhkzoB3TT-Gne=KM=_R=9FV_jV3kaHSRB4vnFLkQ@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <CAJBgxBkwj+qhkzoB3TT-Gne=KM=_R=9FV_jV3kaHSRB4vnFLkQ@mail.gmail.com>
Date: Mon, 14 Dec 2026 14:03:50 +0200
Message-ID: <4c4f9f5647b145503ef417e308334d0e88071cc9@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026, Michael Milton <michael.r.milton@gmail.com> wrote:
> [1.] One line summary of the problem
> `Can't reduce link training parameters after failure` with HDMI
> monitor connected through USB Hub.

Please file bug reports as described at [1].

BR,
Jani.


[1] https://drm.pages.freedesktop.org/intel-docs/how-to-file-i915-bugs.html


-- 
Jani Nikula, Intel
