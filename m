Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76867606A330
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqXKPXL2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4588210ECD8;
	Fri, 11 Dec 2026 14:24:52 +0000 (UTC)
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com
 [209.85.210.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37B9510ECD8
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 14:24:45 +0000 (UTC)
Received: by mail-ot1-f46.google.com with SMTP id
 46e09a7af769-86156081432so180799a34.0
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 06:24:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999084; cv=none;
 d=google.com; s=arc-20260327;
 b=If5bpIb1aagW/poFXj1pDwT62RDPw26KmPbEQY0txDVFyAn1hiEND+jO0wTU27A9uS
 57NOoCFpvlCWsq44lZNLYzWanQkmLfHzxfZJ5xViJTw8t44QMF9F4wRPc8kkrex8JKJV
 SGApMXxoYAm7BgSFuzt2jXAPN1ZhRq7d/lLm969fPOmjoGJJnFCqpYhR1N6VXBM71o0U
 mUz7QJBqFTZavEzYI9z1+yvaR1ERb3Xl0WSvUKBGGM3NCjlJJ7AqmxqiL118rFBbg+nh
 dllxCqG78LWHEu7r9/ut6oLTeiSUT4YVLerMLm8HkEXQdrZt4pGEE39V0SrZ0Ci1zIpb
 YMmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
 fh=J7heQMvSW5DkURfWQC3GFOFFK3dkZeTcRBgegqr8gvk=;
 b=fPttAe2cXUpczQK4u1JKo7E37rNGHs8b6FqkIwwYdzXKUnTTs7yaw+MbCWiVyP627r
 ExbJ/3Whe5tLqgbr+Yk/j/HAh70ZobMj4Y9Wz95J43ZT0WOFfauH+JV7D/jUi21s/iAG
 2xS3qE1fv0pYyMpHR7AkTJRPECct7fon5ZbXB3sd9sdlBoelH8eW+Cf15C6DK/DDCmtn
 s08lOuitF3JE2RDljghbZziMl/TKa3cW0UBFyvtXtAgCA06QwyPgqNJzVjFoBuKl2zGy
 CFWETrSvWhR8Zw2JEyxnPEVjbAKyGyebL+EpljYBDxe36PuYD5+sVRpbE2CF1G6rhMmH
 iTig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796999084; x=1797603884; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
 b=VqXKPXL26JxQe0hQzQfOGm20SW2gHn3uKtNTPd3+lH8sH5i/gMjkbwE9M/5Qsi/YV4
 eqLbLDmL1m5fkRAsI/JzcOqWgPKZt2BP41qxTS5UgFLB58WhdFRI/szVigMAgKX9ifeW
 BMXle2bGYgB9E7x/UyzxuRrzUU9Xc5CCFzL4wCSTi7IoTtHZ2SHnq21LrcjHoOyjte8B
 dG3yt4ZdX4P+2daOZaz60p/+p+z7uK+MciUp9L/vpgUUaoI0TutS0wBdb9rQUk0LXxVR
 1tKyn2wwC8D7PgjGKKMeV48gXNwV46Y0HetfnxUgh5Oqi3WcPA5fUBcZklUBWycScBOk
 ggQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999084; x=1797603884;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZLfBgWJUVYzuc5h4HxwhXssOa+4T/y0AAoBeFjOsYT8=;
 b=HMzbmptfemdaPcN+8mmvrpd+nb+1nEDB6xdWIHboivUlQWC6CyTgbFaQyTmqyND9io
 pMxnORgJ7B+ks2x7ELnxd8G8F0uJCpYeshd075vAwjZ+PPEAHdhuzOrrEwT8dykgSRuL
 YdTyulwZTAojKZkMdF4ydwUYT/+Gtl/ZqMDw61HDEr9EbjN2x/m+qpJrlkxDbrfkhEcp
 RpfTpJt4W3DcSuQpopfR2xXzgsWuv/YKGLYSV2CONIurDNj8aXHsn4S1XtF3m4GTmGTr
 WlqnQypfH5XGZaz/etcwCNNVQo9RbJH6cnrei3wH9xp5+nQGjttlcVvmgx61kZxeeuVM
 CLlw==
X-Forwarded-Encrypted: i=1;
 AL+hErGsGQYBWHG+kFwM4ErKzLEgR418v2SYDWWmI//mG7KZQbzJCM6MgAEq7UDOuhkZ23qULXplM/M5aw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+otHwZxAfgU6kemSIOwMkaeFXdVwEyOUOOE7snOzMkthzs4JNT
 fbKrB6NDRIgkGvLkB6YxBAamkB0NuOUAUWkaf1BIDpmLWqSCgUjcR31ZrcBiwaYth9WviuxUUxp
 8ih/5xhkWipLxDYUiLvDVr132E0WLgZw=
X-Gm-Gg: AZFdTZc4HLqS6Uha8ZdODvOWpKxi1Ee+hmqA336a/P5wSwA9dP0eeX7cOcenC64ujUL
 VEh57xQRthSDtYs10SV6Hv15TUNX+LYiZL392e1+RuIbaoOJb1wAHBFJpWyNVGZmqAgvLPPjCCp
 kshzDiBH/6BRFsalQ8h4j9n+ozwxEjtXk2Z6RtCzDdCHuKSgkIqejp7sHqXazNKIMhzs3AC/Kwl
 SVfexukMSVttT4+rCgKn5NPnB8+ZICthrJCxQUN+yJ3JeEsO7q66J8C3GCV9JYgOnWm3RQp/MnM
 KjI+pEX2vl+B/eyzq00qA16WCoc8D9ufdQ83M/FzSkeRw8l72cI7UCQCE0qMJXVG4dnSTh580JE
 GWEN04TT2jJm1hQwoC8ZoSqytGlDuJH7MXTcsigSHyIH5CunONlQQUa5tdKDbNn/lNlvvaCyDtz
 dvVRUUFBA+NFWXw1lt2joTu8i2f9l2gTY+XDMmcp4SpYAomJhAWgL8xMywUyY=
X-Received: by 2002:a05:6820:c0c9:10b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71c4cc272d1mr2359167eaf.0.1796999084124; Fri, 11 Dec 2026
 06:24:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
 <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
 <179691164619.136079.9426672205250245524@jlahtine-mobl>
 <1edd47f1-2d0c-4905-afd3-04c518d64d67@amd.com>
 <179697451416.14906.4974993424935964073@jlahtine-mobl>
In-Reply-To: <179697451416.14906.4974993424935964073@jlahtine-mobl>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 11 Dec 2026 09:24:32 -0500
X-Gm-Features: Aa3M54pG0UsfqISctzZ27a9yDSWYnof6YC4v0IQ54FF8dQVETl0vXnHH0hYeRkE
Message-ID: <CADnq5_Pdj1Drw_r3==SRQmdig4BsZfS+Ax+rW+RTQgvmwE9hng@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Mario Limonciello <mario.limonciello@amd.com>,
 Mario Limonciello <superm1@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Tvrtko Ursulin <tursulin@ursulin.net>,
 amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 2:51=E2=80=AFAM Joonas Lahtinen
<joonas.lahtinen@linux.intel.com> wrote:
>
> Quoting Mario Limonciello (2026-12-10 16:25:43)
> >
> >
> > On 12/10/26 08:07, Joonas Lahtinen wrote:
> > > Quoting Lazar, Lijo (2026-12-10 08:06:45)
> > >>
> > >>
> > >> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> > >>>
> > >>>
> > >>> On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> > >>>>
> > >>>>
> > >>>> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> > >>>>> Userspace has no generic way to tell whether a DRM device is a
> > >>>>> discrete or an integrated GPU.  A sysfs file can be read directly=
 by
> > >>>>> scripts and udev rules, while an IOCTL needs a program to open th=
e
> > >>>>> device and issue it.
> > >>>>>
> > >>>>> Add a gpu_type enum to struct drm_device that drivers can set bef=
ore
> > >>>>> registering the device, and expose it as a read-only gpu_type fil=
e on
> > >>>>> the card and render nodes.  It reads "integrated" or "discrete".
> > >>>>>
> > >>>>> The file is only present when a driver sets the type, so a driver=
 that
> > >>>>> has not been converted does not report a wrong answer.
> > >>>>>
> > >>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> > >>>>> ---
> > >>>>>    Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
> > >>>>>    drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++=
+++++
> > >>>>> + ++++++++++
> > >>>>>    include/drm/drm_device.h                  | 25 +++++++++++++++=
+++++
> > >>>>>    3 files changed, 72 insertions(+)
> > >>>>>
> > >>>>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/
> > >>>>> Documentation/ABI/testing/sysfs-class-drm
> > >>>>> index d23fed5e29a74..fc28b32357293 100644
> > >>>>> --- a/Documentation/ABI/testing/sysfs-class-drm
> > >>>>> +++ b/Documentation/ABI/testing/sysfs-class-drm
> > >>>>> @@ -6,3 +6,12 @@ Description:
> > >>>>>            used to display the boot sequence.  If a display conne=
cted to
> > >>>>>            the device was used to display the boot sequence the f=
ile will
> > >>>>>            be present and contain "1".
> > >>>>> +
> > >>>>> +What:        /sys/class/drm/.../gpu_type
> > >>>>
> > >>>> Can this be made as a generic dev_type?
> > >>>>
> > >>>> Thanks,
> > >>>> Lijo
> > >>>>
> > >>>
> > >>> Yeah of course.  Where are you going with this?  I wonder is the en=
um
> > >>> sufficient enough when making this generic?
> > >>
> > >> I thought accel type (+ any variants) could use the same.
> > >
> > > dev_type with "iGPU" or "dGPU" returns for integrated and discrete
> > > GPUs respectively might make this easier to consume, indeed.
> > >
> >
> > As we have other types of accelerators besides GPUs, I'm cautious to us=
e
> > GPU in the name.
>
> But that'd be only returned for the GPU devices? I'd assume you would
> then return "iNPU", "dTPU" or whatever for other class of devices.
>
> > That's why I intentionally picked 'integrated' and 'discrete'.
>
> I'm not sure the classification of integrated vs. discrete is that
> clear cut outside of GPUs, or even within GPUs.
>
> Is it memory access over PCIe vs UMA? Is it presence of VRAM? What
> about accelerator without UMA but no VRAM? Being on same SoC as CPU?
>
> If it's about UMA or not, then wouldn't it make more sense to call
> it "is_uma" or something along those lines.
>

Maybe instead of type, the attribute should be local_memory or
dev_memory or something like that?  I think the presence of local
memory is what we are trying to convey here?

Alex
