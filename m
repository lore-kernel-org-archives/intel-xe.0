Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE2C606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SD+lSNek
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A37AD112EB1;
	Thu, 10 Dec 2026 20:50:00 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C79A0112EAB
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:50 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921dd762487so6603126d6.0
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935790; x=1797540590;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lddnmPdmiOYjaAuBWWtb1DaiwySxnI0TT4fwoHAi8rg=;
 b=SD+lSNek/gjERkxshlUd8/auuSgmfsSz5LGZUOjJYd2VLIxsV8NanrMCt8hCxpak4g
 V1XQX5JitTChGJx8ZYlhLb+iw8uYX+w4jm2HYI5JNVg0QqTSA6h5hgyji4QHPfuT1Tpi
 e63K1/FOC1e2WJ+YktoNCBH55YnzfHs+exELJJ2USqeG0YSc5puG/DkE+RvOrsrq8Ie3
 pa0ef7jCD+TSZ/IHyfn94FOJUeW0sV+ukk+FGeDF14lmSLfCWcVoOe43ajwOw/apwBrh
 vw3qHVeVruYwQruaWyD7Nq9/q4dt7ttEd8b8jHJ5sXuLjvO49zhNClOCtMjIQFbYZUsm
 Ks5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935790; x=1797540590;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lddnmPdmiOYjaAuBWWtb1DaiwySxnI0TT4fwoHAi8rg=;
 b=fhrxOG5BC8rHSQxC2y9LYTd5jCvN4lDosh8sCVrjOcmFs1Ye9pAgWX3y8QwRMDVQxL
 CSW/+/PrMyUOtXjAKXM3+mkTMSi6pkrW2JS07G6voackoUaZi0IBiWFaURscPy1s8jgn
 jKzefAGRoQ4BcInIv183iBKvzg84dLBy9b+lH7oH3gWSTDHSPl9VpUyk/aBxnw9mrkOJ
 8nbs9bcdV0Nt40P0jC+6aC9Ka+0bpjdOwNgsyEh2EUJ5oHHa5Gf/BaVojNxU17Opgs2d
 LsUfhe3q8/KQ5by+La+2mOzuIbS/cnzo1aP34dXGyf0vUpdBbgTAuZ9PXkRnPCf/wutY
 VO2A==
X-Forwarded-Encrypted: i=1;
 AL+hErH/44GH6Wa0peurzMhexK3tArmyP7w+r7mT6+jP4VYZ8NH5vwJYerl9hPj7G9+g57PynZVgdkVaTw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9NRtNZ0dL6ChyerHgIIYoYG7cVnP6KjSFHykuoSjAduYDh/uiY
 Ef2N98AxPioEkxQGYGhtpdH4dKeWKhsHwDWnQZf1fN7t3KrGGttMbGAFAEa7DnxSSlCUGGKNURX
 6ybYJyI62WGKpOg==
X-Received: from qkcg16-n2.prod.google.com
 ([2002:a05:620a:a8d0:20b0:93f:2ede:1069])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:7082:b0:947:8344:17a7 with SMTP id
 af79cd13be357-94ae6aa8037mr40178185a.11.1796935789574; 
 Thu, 10 Dec 2026 12:49:49 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:48 -0500
In-Reply-To: <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204948.1271539-1-gildekel@google.com>
Subject: Re: [PATCH v1 5/8] drm/i915/color: Copy plane color_mgmt_changed to
 joiner secondary planes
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

> @@ -1007,6 +1007,9 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>  					  new_primary_crtc_plane_state,
>  					  crtc);
>  
> +	new_plane_state->uapi.color_mgmt_changed =
> +		new_primary_crtc_plane_state->uapi.color_mgmt_changed;

Separate follow-up note for joiner secondary planes:
intel_color_load_3dlut() and intel_color_plane_commit_arm() read
plane_state->uapi.crtc (NULL on joiner secondary planes instead of
hw.crtc), and glk_plane_color_ctl_input_csc() checks the secondary
plane's own uapi.color_pipeline (also NULL).

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
