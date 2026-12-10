Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2F5606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EXplYS7S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A091610E87E;
	Thu, 10 Dec 2026 11:42:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AEA910E3DC;
 Thu, 10 Dec 2026 11:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796902963; x=1828438963;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=3kkK2SRb8h4v6ptXI+j1XB1/23s6eOcoi1TGxAhv81E=;
 b=EXplYS7SGqi4BfIyLyDgDFLhZjoaLIIeNTQnDmFoxwMxxKA5F1+b8fjx
 zzBTFJxpdaWU+wS8wHxARMaT2Zv91jlCKsuAD8w9j8U17W6PTiDIgYAGj
 38MdY+Epyg84rX68rVgd8tVIkXkaTAXH01/DGiyLBE0C/NM6l/Nh4OmcZ
 Ff8JwYNMfn9uCY2ORs5eY3O0QsZ8Sg5i94pRv86eECJIInL4RrqV8w00Q
 SmtTfpZtQKqyZer28MuIc5gR8dX2chqc4mqdSjt0apGUTuy2copR40GWH
 DKoHrslSLxt3h494Pm1RyTdrtgv9ukMjRxANF8BFCEAQIysWuNWK6VpJp w==;
X-CSE-ConnectionGUID: UJ7ghDU7TT6I8ANvN6EFng==
X-CSE-MsgGUID: TWw7OPB7S/CzDj2WUVr0hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5821304"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5821304"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:42:43 -0800
X-CSE-ConnectionGUID: mnOKUBi2QFuX4+N1hqD+fQ==
X-CSE-MsgGUID: X+KwZ/TCRJKSzJYv1GxNEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15364468"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.32])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:42:41 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>, Uma
 Shankar <uma.shankar@intel.com>
Subject: Re: [PATCH v8 00/17] drm/i915/display: Sync tiled displays with
 pipelock
In-Reply-To: <20261210064158.3725998-1-suraj.kandpal@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
Date: Thu, 10 Dec 2026 13:42:37 +0200
Message-ID: <b365b2a9c713892f74aacbf12e9a62e4ad565ef8@intel.com>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Suraj Kandpal <suraj.kandpal@intel.com> wrote:
> Port sync is deprecated from Xe3p onwards and replaced by pipelock, so
> the tiles of a DP tiled display currently run unsynchronized on NVL.
> This series syncs them with pipelock instead.

Seven (7) versions of a patch series posted in the space of two days is
too much. Like way, way too much.

There are no rigid rules, really, but as a rule of thumb, something like
two versions per week is reasonable. It will let CI run through, it will
let Sashiko and build bots to run through, it will let humans
review. The longer the series, the more time you should let pass between
versions.

Patch bombing the mailing list does not help you move faster. I believe
the opposite is true. Put more attention to polishing the series and
less into getting a new version out. I haven't really looked into the
code here, but my immediate reaction to seeing so many versions is,
"this is in a state of flux, it's just drafting, it's not worth my time
to even have a look".


BR,
Jani.

-- 
Jani Nikula, Intel
