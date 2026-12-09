Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C56D606A687
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 12:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqEJ1nLJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D16410E847;
	Wed,  9 Dec 2026 12:51:49 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C8BB112293
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 12:45:17 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so760679f8f.1
 for <intel-xe@lists.freedesktop.org>; Wed, 09 Dec 2026 04:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796820315; x=1797425115; darn=lists.freedesktop.org;
 h=content-type:in-reply-to:content-language:references:cc:to:subject
 :from:user-agent:mime-version:date:message-id:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
 b=nqEJ1nLJFBX/hk0zxsZ1G6GkjU8AfWxUgm4Q68GfJEL+sCm4BChAjyGEiyeU8Xuj4h
 kuh3Qp3vO+6SBXiCQvwrkjzIsBkNJmtQmFZB06YAlk4kn4y3V98gMYjV77iG19+Y3n8a
 8OK0Eq1nZDgNVKrsmvbdOublm7unbTGrIT8UtpOVz6DEUu6AUSeo6dO47ItKvV6FDQML
 kvN0doJvC9IR3i0vBQLnFwWuzujIYYYTptBBsvVRMV6PlM1tXE0zvf3hvC4gnUGoaZpm
 Eku7LaSqm1qz7B+XyoN/dUZ+IKVkFuXCWkktIwHf6PJsSHiLf+Z49C3XGw14UOnp9+5y
 4zBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796820315; x=1797425115;
 h=content-type:in-reply-to:content-language:references:cc:to:subject
 :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
 b=Nj1HX9WwLwflG3NbjfvgJJQnjYPm0YuTdKXY36CcCgzfghWYb0TeioMLaHtQxybAKY
 /sJjJnvBTzaF+/OP9beDCodyGRJmQHNBOqQTuEFw29I7Csozbet0y1f1f9UEOpJqNk1c
 R7dCc+5fKyrrz/+26OmGDKKElKEPUfisqCz50w6oMYSMNqlMqVQD0Y8Ka4+HYyyI4HQn
 wDGiGHM7W7xa950HQHeIUTRcU2uuiy/RooCNf2/y1QwqwhCI2Ez9a4trGK6pBqUaArXk
 zMcbD1q5Xnrg1WWY4iH8gZ1yWf8xqHHO23wxAXex626RJLXPWoD/ayFBXmCaTXYzpqrO
 frYw==
X-Forwarded-Encrypted: i=1;
 AL+hErF/DdOfMjKY8Jf0COjz0EF2RNEZXznbLH6VITLSjrhIep9u3qEmkdiugepC+EHAh9kfhLrZk8AOwA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFtjEFxmxPb5GufjCI69SmiD18sJTSDa0lL4yt3uXN1unoABjpK
 4ko8s22VMqtv1KTD48OmXJ4DvsrWlkYhyD6MS+H8j5W2IxSocc32PI9R
X-Gm-Gg: AZFdTZeYP5bNLRz6XfL/x2mkeM+J07hujNflqObpWxVq0WLWS9UDh3BZGgcU4D+xV2M
 EBkmmvUeycDABz8z5l61w3YRs7iSqE6IuxdXxz98Wb9Hws+7TOdSQCodObgxHRlhg7OyJGjbKsG
 ff+PLP/nsoa5rffKpHcbxyhxSMxYn+XjVxnQRn8i3mFtPGp6b74o+ZP6cKzClMQbdd93oqvWVPp
 qZRvsTUJpDWjR6tilUfc6gICQBgcH06hPjgyBkKMP+gkSpnlY4KxfqTGFJwvbkPiXpfVyd5uVMA
 xuNIVRBq2+C1YlHYj2EDq0ZYZnVSByQm0LpQaK3h5RBtwqCNFtn1XCjjwMDWKUd2vzptKqohtXu
 NuVGisPEpS6IionWZTuagBw/b7kChTmQebaUdJ0i7cpAO/a95kfWwbsyEANieWHh0+D1XKCb7ji
 bwGx8pS6Hp6wVzf8PNv3Huus1/pTe+tC+G2NyB2T2m3kaV8BDgaS+fovxah6wRcIGZYStf6Um31
 jANL0Bf6qLLDrxtndiJN4ICpQgQddbvz0xbOXmco50TUHwFDeL+NETmUmke5DjXfM+8zSAlXDAY
 6GemBNb11daEKayUB+EZuThin4lIcdt41BTPPueUkZDZxdb1T2juNlQ0A5MYs6jyANw2HevM59F
 9IUDCp4lS2IDZEutc
X-Received: by 2002:a05:6000:1aca:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4e03cb9e859mr5469333f8f.0.1796820315267; 
 Wed, 09 Dec 2026 04:45:15 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c20sm6688709f8f.6.2026.12.09.04.45.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 04:45:14 -0800 (PST)
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------VzdfgdyrvrcVoJm0wARDB4fc"
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:51:48 +0000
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
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: multipart/mixed; boundary="------------pktOFxhE50Udl4fV048yBPZ0";
 protected-headers="v1"; hp="clear"
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>

--------------pktOFxhE50Udl4fV048yBPZ0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/8/26 21:59, Nathan Chancellor wrote:
> Hi Jani,
>=20
> + Julian, in case he has some thoughts

Thanks for the CC -- I have many thoughts, as usual:

>=20
> On Mon, Dec 07, 2026 at 04:48:12PM +0200, Jani Nikula wrote:
>> I'm trying to use the "transitional" kconfig symbols, seems like a
>> useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfi=
g
>> and drivers/gpu/drm/xe/Kconfig.
>>
>> Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
>> block, and that is in turn included from drivers/video/Kconfig inside =
an
>> "if HAS_IOMEM" block.
>>
>> It took me a while to realize those if clauses were the cause for the
>> "error: transitional symbols can only have help sections"
>> messages. Apparently they effectively turn into dependencies for the
>> transitional symbols which you can't have. The error messages weren't
>> really helpful at all, but I figured it out.
> Thanks for trying to use this and reporting the poor experience. It
> definitely seems like we should do better here. I am not sure how
> quickly I will be able to look into this though.

I've got this one, will send something soon

>=20
>> The bigger problem is that I'd have to move the relevant kconfig symbo=
ls
>> somewhere pretty detached from the driver Kconfig files to not have th=
e
>> dependency. It's ugly, and I fear they'll also be forgotten there.

Yeah... it doesn't make sense that 'transitional' simply can't be used
in drm

>>
>> Is there a way to ignore the dependencies for transitional symbols tha=
t
>> are not immediately in the kconfig description itself? I think we'd wa=
nt

Kconfig is already full of hidden complications so I'd be afraid to add
a caveat to 'if..endif' being syntactic sugar for repeated 'depends on'.

But, I think we could effectively reach the same UX result by making
'transitional' simply *ignore dependencies*.

And then add a (more helpful) warning message if the user adds an
explicit 'depends on' to a 'transitional' option.

>> to use the feature all over the place in the drm subsystem, but as it
>> is, this requires a separate "Kconfig.transitional" dumping ground
>> Kconfig files included somewhere high up or similar.
> It is possible that we may want a Kconfig.transitional file anyways if
> we want to clean these symbols up periodically. We had briefly talked
> about  letting them proliferate to a certain number of LTS releases so
> that configs could get updated then removing them at some point upstrea=
m
> but it has not been long enough to actually consider doing that yet.

Another workaround: the drm subsystem currently has 100+ duplicate
dependencies on DRM. I sent a cleanup patch earlier this year, but the
maintainer would prefer to get rid of the 'if..endif' rather than the
explicit 'depends on' lines. [1]

The maintainer's approach would also resolve Jani's issue.

[1]
https://lore.kernel.org/all/9937cd6d-7724-47bf-8bf6-a5d0580bdd60@suse.de/=


- Julian Braha




--------------pktOFxhE50Udl4fV048yBPZ0--

--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxlNWAUDAAAAAAAKCRDElYPCBXNxIDdw
AP4+pL6CqgJEwaHiauSKUC5leEnnEq/BcqZl/VydwwqdTQD+NmMUMXY7HTio3W4K3Xka8GY0taAT
nM9HwsPTPf3cEwA=
=Qswa
-----END PGP SIGNATURE-----

--------------VzdfgdyrvrcVoJm0wARDB4fc--
