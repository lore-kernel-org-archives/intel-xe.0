Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E57606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 23:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Aw4eErbJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFB2510E4AF;
	Mon,  7 Dec 2026 23:43:42 +0000 (UTC)
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1970310E4AF
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 23:43:35 +0000 (UTC)
X-Envelope-To: intel-xe@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=I+kf8JSCpRfSKwVXymOFkLUEA0jKcQ6SaH1NpRbArQU=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796687012; v=1; x=1797291812;
 b=Aw4eErbJMGoSxMSxzVpF9LhCxLcJ4164e9DSj4gGCIPzmKyv0ptfkCBVXGJkqvEaZzWnDjWW
 CRc/Ib7buDmHpvJ+0dnt8QrwBqNDQa+Z6c3WIaZRKK3rlvv9GbtOxgnc8GRHbg6U3gUq6bSsrr1
 800y2wMnQjqhAdgOHZtOMIDg=
X-Envelope-To: intel-xe@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id e1f65e8c040ee063;
 Mon, 07 Dec 2026 23:43:32 +0000
X-Mizu-Trace-ID: e1f65e8c040ee063
X-Migadu-Flow: FLOW_OUT
Message-ID: <ef405450-e6fb-41a9-9fed-9cbdb365321c@linux.dev>
Date: Mon, 7 Dec 2026 15:43:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] drm/i915/color: load the 3D LUT in the order the
 hardware indexes it
To: Jani Nikula <jani.nikula@linux.intel.com>,
 "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
 <20261202143225.3049308-3-chaitanya.kumar.borah@intel.com>
 <43e532b1f53ef3bdfca5b7a2438cd877c023cbf3@intel.com>
 <68c3f6d5-4ef9-42a6-9fb1-c6ee13bdfed0@intel.com>
 <0e7acc53de4bc5701363bc276ab5027340148e9f@intel.com>
Content-Language: en-US
From: Matthew Schwartz <matthew.schwartz@linux.dev>
In-Reply-To: <0e7acc53de4bc5701363bc276ab5027340148e9f@intel.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:04 AM, Jani Nikula wrote:
> With the previous loop, the code does rely on the core checks, but is
> *also* locally and obviously correct. I'm sure this could be written in
> a way that satisfies both.

This should satisfy both. Chaitanya, could you fold it into patch 2 for
the next version?

--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -4115,3 +4115,7 @@ static void glk_load_lut_3d(
        enum pipe pipe = crtc->pipe;
        int r, g, b;
+
+       if (drm_WARN_ON(display->drm, drm_color_lut32_size(blob) !=
+                       LUT_3D_SIZE * LUT_3D_SIZE * LUT_3D_SIZE))
+               return;

Matt
