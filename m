Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAD0606A322
	for <intel-xe@archiver.kernel.org>; Sat,  5 Dec 2026 02:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyjLwaXg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C26A510E224;
	Sat,  5 Dec 2026 02:36:26 +0000 (UTC)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64F0810E249
 for <intel-xe@lists.freedesktop.org>; Sat,  5 Dec 2026 02:36:21 +0000 (UTC)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so31997b3a.1
 for <intel-xe@lists.freedesktop.org>; Fri, 04 Dec 2026 18:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796438181; x=1797042981; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
 b=GyjLwaXgo334MwHZuMD+KmfejSpWEC6Dx83aZ42iV1EDTsN4r1/j6vNc1n6TJBaSFP
 66DVUEiJHeh8H7x2kgDVwbhDwEUiLWZUPa+X0qiW127P1mbGJq/+jDF4L2AIuyOMnJ1n
 QuHwoM2U9DWluHpzrZQ9ojGNwUpFU6wHe8Uav+1Fhgltnm1v2Cs+TMHwNTA0Np/JP44v
 wAF6MWovBQmp5VQbpXPeP+fFpVKfI5/D3zGReOd1RD3M+Q7VSjnSyv7WC5EHmLNvONc1
 6RhjnMN4gyTATNKsd5wSBSb5fyJYRkh+v5tvgxc/veV0nkuF7DpOpOv6S/eZMv7Hq/d9
 D6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796438181; x=1797042981;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
 b=yXYtuxRe9SLGmK8wN9eFUai5gT1rnFgwA3dMVHgTVsvQDzuaYiYYlzrhXqLhFdUxd3
 vg19YyjrHDKG+WLG56jQ+oLAL7qa2Pcg7lORo/9BrzAoOQrXmIkBZbMZ7qmpQiOjcl/x
 NkmuzkMf3pK0MFxgO22ALXZtP5aFv1ncQ9Npq4pCOrd3qbQq2LXbLdPZkEACK4kjWrRB
 G0i7/0n5b0zZICyxw8UZbLjmVuPmIkbILzgiOrHzZNkrLogTrUnqqnnFKHtDU0qK7ouU
 xlIrh8B9YgDD7X7NOpN20sCzD+zJk3hepVyyc8MEh8SjdboRNUcXC+XVxiXzKky6REN2
 xHkg==
X-Forwarded-Encrypted: i=1;
 AL+hErGP0VYO1GcE+/G1aaCwOV/E2OJnOj1N6uml+MgjSi97BWN82KLVrZIGKazg9kLSCdOPzThVVCY28A==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/jcpn61cH5vDrUUc+pCkwfe39gB8f8NqwBB0NWB0Vovcnn5u0K
 ug4zoA4B95SJpM0rcEQs4sVMrZmID71nCv6TKmVUbWmlvsTezbAMxdZE
X-Gm-Gg: AZFdTZdEYPYLV3Rt16KolEZ0+BNTS43zHcbaXPYdxz72bQthwk/gt2BHdup2SLPoaZA
 wv+iCTCwEwcnX9cnksF702pllqfGie6QtANSR19WGr9ijNYoJ6bxkpsaEsovwqyMwBI9QFllgVp
 c71MJd5zV8VGyx390DeqpsjO/nvaLLQiCJrJn1p/iuSlp+5aKT5fqcyByoHkv354aC/1qw1x1oP
 tgvLbdH81l5Jt3VXcgesq9RBtKon1liXl4QmA3ym3u8dbbR5Iwk2KFT1OkGHxSoaQjsZBrXQzIm
 MPs4bS8+jvnCajwOnVVeZgl2SZVQLj1zKwNCE9pJTT2DWWjx9qBugFFpUtX2fWEbUu3hqeSdfAN
 ONLpJ7e5XNuuZlFTw8zndcLlbN1EqvgmxpFSgMcUN2I75FTld+9v/x0hBBmrDkaw2w3qfHfrJFD
 wJQXWpBA6BboBAW5VWkaaJvLp3U3tu65AlvDpRrDFjBdgifRnTJxGcq/1DN7GF+tLe/aDAEk81Q
 hPOP424hBcHESiHalw78uN5N85IYERSxUY3d7r03u7SHGkvqqYBiSC3L9PqI02WaUV070l8Y2bH
 gZKPTLyhz53V+z6YM4RQusSQS/iYdfUv1vkbiMBF2hEJ+GU7
X-Received: by 2002:a05:6a00:1a8a:b0:8b5:f313:9f40 with SMTP id
 d2e1a72fcca58-8de2e4d5b36mr3485500b3a.49.1796438180676; 
 Fri, 04 Dec 2026 18:36:20 -0800 (PST)
Received: from archie.me ([210.87.74.117]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de13788da0sm2661904b3a.51.2026.12.04.18.36.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 18:36:19 -0800 (PST)
Received: by archie.me (Postfix, from userid 1000)
 id 42113424D93B; Sat, 05 Dec 2026 09:36:16 +0700 (WIB)
Date: Sat, 5 Dec 2026 09:36:15 +0700
From: Bagas Sanjaya <bagasdotme@gmail.com>
To: Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev
Cc: Anshuman Gupta <anshuman.gupta@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Badal Nilawar <badal.nilawar@intel.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
Message-ID: <axN4moEWIidn_nn9@archie.me>
References: <20261204200709.1834690-1-rdunlap@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ogXjpBFbPgyn6t9T"
Content-Disposition: inline
In-Reply-To: <20261204200709.1834690-1-rdunlap@infradead.org>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ogXjpBFbPgyn6t9T
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 12:07:08PM -0800, Randy Dunlap wrote:
> Make a proper list of the alert reasons so that they are presented
> correctly instead of being merged into one line (for "Firmware
> Download" thru the end of the list).

Works as intended, thanks!

Tested-by: Bagas Sanjaya <bagasdotme@gmail.com>

--=20
An old man doll... just what I always wanted! - Clara

--ogXjpBFbPgyn6t9T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSSYQ6Cy7oyFNCHrUH2uYlJVVFOowUCaxN4mgAKCRD2uYlJVVFO
o65TAP9iXWEZO7Q18cuLiDCk4Gin2Q6lfz8dKpVdKHb2mpNOBwD/UzGniEdhasEs
87H9b4hU4Id2YU+lUyDhC+rVps9j1wA=
=MeKW
-----END PGP SIGNATURE-----

--ogXjpBFbPgyn6t9T--
