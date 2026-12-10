Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E447F606A327
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OyAyjJNH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97484112EB4;
	Thu, 10 Dec 2026 20:50:02 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53F21112E9C
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:52 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55e6eed6e76so3450851cf.1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935791; x=1797540591;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MQC26Q9rMZ33a4sastRX3CzHVJPlhqr4j1tcXBF8Mjo=;
 b=OyAyjJNHOvLU38GzEmZaKqCFNVdLILMCTzDdJErZBpuVUa7+E79CiBfEUYam611abj
 ds1D6vT2J5L9HSfdY7AKXRCzruVVLkJRzE67to4J/CEEVtByPely+e/fk4QA18IkG2PY
 LxfbyWviHDQo0fH50NaQ3LXthYM0TBYzQsnfSE29RwcdMqcq5e1RjVnp5qxt2gilPjwE
 ap6bny7dddO4VK3yaRSGiecMXWyIAWG7fMUn92D1juIFC5PKsXyPsTstO/MNlPVEEkUW
 mzqCXAJ0oTu7KFNu8gt0Flvht5PrvF86giDsVSjXlVulrzSpWIGjU5uSfxzyxptsOe2v
 WJFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935791; x=1797540591;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MQC26Q9rMZ33a4sastRX3CzHVJPlhqr4j1tcXBF8Mjo=;
 b=oANQJT0+Tp+CIhL2RpvskZyicsGj88E8KEor4LE3vBpErBS+VzZOIpGuTMUYS1sAPR
 8bj5Ukl0fAUwLG4nUN+78gcY7vvNLf9bxJII0WVx5ujHdpB8FEWLTv9swTHMFTftAZ/j
 HGbswt7F4IeSykH9U7qLe4RNieSzRm0iqqRtjkAG+lQtllpi3o8k/eUSsTY1RfJpNLM8
 fH68/cn4MoQ3OpM/GEWXZsJKwXLbQObULqZ09dZIWLfQYSc5h5nYcQWFH2UbcOmOw4SS
 azABLLOxEmKCSpZoifSsq4Siku8wsfEp9JsE79CdiCzX7iQ79dzm7n94HeQODuTQj8nz
 6lfw==
X-Forwarded-Encrypted: i=1;
 AL+hErGjPxXPzZd9BMxMh/8iMrYnJxWBGbuoiiGhEWXudwFd/g7p4+/ddejOAQARtd+0AsApy4WlTk30og==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9fY8Lc9WWgS35CGI41lTrpeMqicKvKxNiGnibfv8XcmxfnD6dF
 kAdQY/NJy7m8vMys0EaIPFXd6CA0zth70pMWPtvQH5j07R2Wp5mDl++0j//LJajzZaKjjI6TKTB
 QJ5yQ+UCkgnh/Nw==
X-Received: from qvpu18.prod.google.com ([2002:a0c:ea52:0:b0:921:d257:5da9])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:164f:b0:537:b9f5:cd69 with SMTP id
 d75a77b69052e-55e9913a0d4mr15985041cf.75.1796935791032; 
 Thu, 10 Dec 2026 12:49:51 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:49 -0500
In-Reply-To: <20261210091340.1257377-7-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-7-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204950.1271819-1-gildekel@google.com>
Subject: Re: [PATCH v1 6/8] drm/i915/color: Mark plane color for update when
 the plane turns on
From: Gil Dekel <gildekel@google.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>, 
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Vidya Srinivas <vidya.srinivas@intel.com>, 
 Khaled Almahallawy <khaled.almahallawy@intel.com>,
 Sasha McIntosh <sashamcintosh@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

> @@ -839,6 +839,9 @@ static int intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
>  	turn_off = was_visible && (!visible || mode_changed);
>  	turn_on = visible && (!was_visible || mode_changed);
>  
> +	if (visible && !was_visible)
> +		new_plane_state->uapi.color_mgmt_changed = true;

Two requests for v2:

1. Include inherited hardware state here as well:
   if (visible && (!was_visible || old_crtc_state->inherited))

   On resume over a firmware-lit pipe (e.g. hibernate with GOP or BIOS
   re-POST), readout leaves the primary plane visible with
   old_crtc_state->inherited set, and intel_crtc_check_fastset()
   downgrades the restore commit to a fastset. Checking
   old_crtc_state->inherited ensures the plane LUT/CSC/3D LUT tables
   are restored without reprogramming them on runtime fastsets (more
   details on patch 8/8).

2. Prefer a driver-private flag on intel_plane_state (seeded from the
   primary plane's uapi.color_mgmt_changed and cleared in
   intel_plane_duplicate_state()) rather than mutating
   uapi.color_mgmt_changed in place. Because plane_atomic_check() runs
   in ascending drm_plane.index order, mutating the primary's uapi flag
   here leaks into the joiner secondary copy in patch 5/8 when the
   primary is checked first.

Assisted-by: Gemini, Claude
