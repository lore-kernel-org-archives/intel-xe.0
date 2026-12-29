Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA02E606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 12:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kait2en.org header.i=@kait2en.org header.a=rsa-sha256 header.s=dkim header.b=bBfmX8f7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA43E10E57E;
	Tue, 29 Dec 2026 12:34:11 +0000 (UTC)
X-Greylist: delayed 317 seconds by postgrey-1.36 at gabe;
 Tue, 29 Dec 2026 12:34:00 UTC
Received: from sirius.syn-flut.de (sirius.syn-flut.de [94.125.25.230])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95C8410E258;
 Tue, 29 Dec 2026 12:34:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 00BC1140137; Tue, 29 Dec 2026 13:28:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kait2en.org; s=dkim;
 t=1798547320; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=B44Jg2r5V53MrlTrBdgutrhR8E8T18d/mARQB2vdPZg=;
 b=bBfmX8f7hFApU8KCw2hGyQX/YVc1GiaqOHNQmjyaNKoznjMVoyDeG8AjhDGRKxdywPYkXl
 zgXIjZ9WXupQ5PFJ7c7MXX+1b7iVCSd2IjNMWjfily6PLcAYT3xvu6G29yAbpxY2vhlMVn
 qGl7dTGc3T3+xgxt2HuQuoJ/q1z4+ICnfbTsabJtMXz2+AjS+8eJsc7PxkjjdRVaNeMua+
 cRNHmie4h+OTmlzx2iLP59PNF6MJk4uTGC/Dtf+ptg9Ynd0se2Z1CtdpBs4bf/v9L+7HTV
 zr6XN4bO1TWM1NrMOBsxY/zawmX7CfZzpx/AKaEHhHjN7M1RKO27LLMosOBPIQ==
Message-ID: <b7c697336e61c2d1911a0003bf5b847d72f9dd5b.camel@kait2en.org>
Subject: Re: [PATCH RESEND] drm/i915/psr: enable PSR on Apple T2 eDP panels
From: Alexander Fischer <alexander.fischer@kait2en.org>
To: Daniel Betz <dnlbtz@gmail.com>, Ville =?ISO-8859-1?Q?Syrj=E4l=E4?=
 <ville.syrjala@linux.intel.com>
Cc: Aditya Garg <aditya.garg@linux.dev>, Andre Eikmeyer <dev@deq.rocks>, 
 Raymond Berger <ray.berger@archive.org>, Lukas Wunner <lukas@wunner.de>,
 Jouni =?ISO-8859-1?Q?H=F6gander?=	 <jouni.hogander@intel.com>, Jani Nikula
 <jani.nikula@linux.intel.com>,  Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma
 Shankar <uma.shankar@intel.com>, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
Date: Tue, 29 Dec 2026 13:28:37 +0100
In-Reply-To: <20261222231249.1301998-1-dnlbtz@gmail.com>
References: <20261112165956.61633-1-aditya.garg@linux.dev>
 <avcpZt3CkBJvz49o@intel.com>
 <b58095131bb7a588aafd5b5b0a8cd5f754c21971.camel@kait2en.org>
 <20261222231249.1301998-1-dnlbtz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Thanks for the trace and for narrowing this down to two writes.

> Could you try that on the T2 panels?

This works on my MacBookPro16,2 (T2) on Fedora 45, kernel 7.3.11.
I wrote 0x01 to 0x4d2 before the normal i915 PSR enable sequence
and 0x01 to 0x4d4 afterwards. I dropped the writes to 0x321 and
0x4d1 and left CRC verification enabled.

DP_PSR_EN_CFG read 0x05. All 42 samples before S3 and all 52 after
resume showed sink state 3 and no sink errors. The picture was fine
throughout, including after resume.

After resume I also read back 00 aa 01 at 0x300-0x302, 00 at 0x321
and 07 at 0x4d1. So the two sink writes are enough on this panel
with i915's usual source OUI.

> Could you add the entry to your next version?

Yes, I've included your MacBookPro14,3 entry in my local tree. I
used Ville's suggestion to match on GPU and subsystem IDs plus the
Apple sink OUI. My MacBookPro16,2 has 8086:8a53, subsystem 106b:0211.
I'll ask the other T2 testers to try the shorter sequence and send
their IDs.

Thanks for the Tested-by. Could you give v5 another run on the
MacBookPro14,3 when I post it?

Best regards,
Alex
