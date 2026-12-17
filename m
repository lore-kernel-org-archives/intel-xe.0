Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C21606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=auciYESj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10D5810EE49;
	Thu, 17 Dec 2026 15:18:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71FB710EE49;
 Thu, 17 Dec 2026 15:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797520678; x=1829056678;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=75ttwGQvUxGLv2VeU+wFx35IosevvF9e0YRfH5TmDyQ=;
 b=auciYESjiIkR/SjIzDYQtr/zcf2gr9p3P5uekkeH948yPJW2K/81uX1I
 F0rcHPwRM5O82935KceAZA8Jl6ZMYztAy9GxrwPCHDBH3D1BbwlH7sBUm
 eygexBSSOCUFDW//dG5qu/09WheKBbDXWEpbkFLISnPN1evgGsvNZ8xxq
 jBulHesnIs83OxDUTGiG9NH3mpzwdKIUJ2DzsqkF1MIy3povTfA5FtAea
 a/qY95OEBekD1SOZW3n66T2EU7FyNsQuj1V+o6gDBHBreD9NqbdY2EpvN
 Ac/FAWi0qkuKeSR1HLQJH03jVNHPMoKy5RSGJOsZvqH2hGHXF7Gex57zH w==;
X-CSE-ConnectionGUID: u+Mwpo7OQ1G6ug5ELiA6TQ==
X-CSE-MsgGUID: Fyvq12HUQmGZ8jj2epsmEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6543946"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6543946"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:17:58 -0800
X-CSE-ConnectionGUID: UIT2hjlHRV6iHRtPQwcRDg==
X-CSE-MsgGUID: BsXz3mBhSqSKyOy/XIGLEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18233573"
Received: from xiaolu.sh.intel.com ([10.239.146.103])
 by fmviesa006.fm.intel.com with ESMTP; 17 Dec 2026 07:17:56 -0800
From: Eriksen Xie <xiaolu.xie@intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Imre Deak <imre.deak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>
Subject: Re: [RFC PATCH] drm/i915/dp_aux: Don't wait the whole software
 timeout for a missing AUX interrupt
Date: Thu, 17 Dec 2026 23:16:01 +0800
Message-ID: <20261217151601.1397535-1-xiaolu.xie@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b7473102d743305ae4bd2c1547f5bb6c15b24be9@intel.com>
References: <b7473102d743305ae4bd2c1547f5bb6c15b24be9@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jani,

Yes, when the interrupt is missing it is effectively polling every 200 us.

The problem it solves: if the AUX interrupt is not signalled for a failed
transfer (e.g. nothing answers on the port), we sleep for the whole 10 ms
software timeout, although the hardware has given up after about 400 us.
Every such transfer is then about 25 times slower than needed, and since
detection of unconnected ports does many of them, it adds up to a visible
delay at boot and on probing.

With this patch a failed transfer ends within one 200 us slice after the
hardware is done. When the interrupt does arrive, nothing changes: we
still sleep until it wakes us. The 10 ms timeout remains as the upper
bound.

It does not explain why the interrupt is missing, it only limits what
that costs.

Thanks,
Eriksen
