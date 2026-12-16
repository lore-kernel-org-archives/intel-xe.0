Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB79606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 09:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YlV+lPfh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91C711125F1;
	Wed, 16 Dec 2026 09:17:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36A2111260E;
 Wed, 16 Dec 2026 09:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797412658; x=1828948658;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=y+znx8FYr/CF3Na3SS+1kHaf+1pFDHjM+5PZdzK5uHE=;
 b=YlV+lPfhtJOfZn7eD2DfpLtPCrhs6i/wDeFb6jKG8BM0K9oe13zO6w88
 mPxEvK7c71HZXygjPGy73lnB/W3e+k7/VDs5KynYyA6MoIg9u3dA/xXsb
 x6h4zNqYwbga0YAMSgRgtn56adAJNgGW4Q+NvG2Q44OdzLDnwZaf1ctWV
 bg+raDSz/GSZ/zmJ7Cq03Laxa9oOeq8jkMU/GsJVb4aXUc86IPtHbtg7+
 v5aX5Pv8sD4JCvMQAj9qE3u+fAYeoD5eA/iMHKXsN8DV5ZobNq1Uucr9t
 lY0uijmwjwVgMqjD97p1hJzBh1T2/QiK16X4Mj+i9RhEL7nwOq9x5z6qh w==;
X-CSE-ConnectionGUID: xxKaVNCLRX2ZWB/odDPPNA==
X-CSE-MsgGUID: ARVgXeQ1RoKeScHKtuh0/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6495648"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6495648"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:17:37 -0800
X-CSE-ConnectionGUID: 4VTS2uTgQn2kgPsceND7Rg==
X-CSE-MsgGUID: XoGILV8/QFmDY+ADpfkXFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="19278765"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.20])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:17:36 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 2/4] drm/xe: Call
 intel_display_driver_mmio_{suspend_late, resume_early}()
In-Reply-To: <20261215153745.13501-2-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <20261215153745.13501-2-ville.syrjala@linux.intel.com>
Date: Wed, 16 Dec 2026 11:17:33 +0200
Message-ID: <14a5abed80f617ae597054bae42775b497c56800@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> Add the intel_display_driver_mmio_{suspend_late,resume_early}()
> calls to xe as well. These just check/clear the unclaimed
> register detection. On xe let's simply call these back to back
> with the intel_display_driver_*pm*() functions.
>
> TODO: see if we can reorganize the i915 code to do things in
> a similar fashion and then hoover these into the existing
> intel_display_driver_*pm*() functions.

Yeah, been on my todo list for other things for a while now... not a
blocker to display module conversion, but it's annoying.

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/xe/display/xe_display.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe=
/display/xe_display.c
> index 9f452a1317f8..9469173bc8da 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -271,6 +271,7 @@ void xe_display_pm_suspend_late(struct xe_device *xe)
>  		return;
>=20=20
>  	intel_display_driver_pm_suspend_late(display, s2idle);
> +	intel_display_driver_mmio_suspend_late(display);
>  }
>=20=20
>  void xe_display_pm_resume_early(struct xe_device *xe)
> @@ -280,6 +281,7 @@ void xe_display_pm_resume_early(struct xe_device *xe)
>  	if (!xe->info.probe_display)
>  		return;
>=20=20
> +	intel_display_driver_mmio_resume_early(display);
>  	intel_display_driver_pm_resume_early(display);
>  }
>=20=20
> @@ -379,6 +381,7 @@ void xe_display_pm_runtime_suspend_late(struct xe_dev=
ice *xe)
>  	}
>=20=20
>  	intel_display_driver_pm_runtime_suspend_late(display);
> +	intel_display_driver_mmio_suspend_late(display);
>  }
>=20=20
>  /* before irq resume */
> @@ -392,6 +395,7 @@ void xe_display_pm_runtime_resume_early(struct xe_dev=
ice *xe)
>  	if (xe->d3cold.allowed)
>  		return;
>=20=20
> +	intel_display_driver_mmio_resume_early(display);
>  	intel_display_driver_pm_runtime_resume_early(display);
>  }

--=20
Jani Nikula, Intel
