Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB244606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 14:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=Vj0jQTK2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95C99113123;
	Thu, 17 Dec 2026 14:47:08 +0000 (UTC)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com
 [209.85.208.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4000910E9FF
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:28:08 +0000 (UTC)
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3b2069b8551so596961fa.1
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 12:28:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797452886; cv=none;
 d=google.com; s=arc-20260327;
 b=GHyA41wqkEPP3aG9Xcp79z5DsWPIaGhm88jnIip4ibhXwcmiORMz8c61GVkUsQLDCY
 Yo6p9F7+cfcYERqlGiwbPc2Ypx6Nsr1/4v1cBRNZcCauigF64LI3bT4R0GYuk40VnoZE
 I+G7c3Ps4QFDYyeXzKostoDsN3bJ2moVlFnCxrHJOs/96cRr6+tcQuJKpArspXLSg9Ua
 3IO2N/teSxAImYXT5S3vqYe4AM/T2BAFL8Nuc2Val67IKIGqUX+yMsl9z2TRFHlvGYWW
 m78e56T+PSgZrkvNnBE6UgeTNpn37HMv8MXPkHMlCrXLIxPCuu4csgscJAaEH4MiEfzX
 QxCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
 fh=xZE5DxoFfYq3b1hhaU5PXcw7d3BbFnrxZeKnHZKNTiU=;
 b=X5h+HtcDZkIF+khqxPHRJKoMHOOmBKXfM9FJLYMDLz8y+TLPheVf4F5ZCKJgZ15Y3M
 NIXUNCLplhmatckTaI6YVtRVEbRvACHjzQSpX85eUgf+4tDBe91tScyOmwMAyF+7ZoLM
 QS7Q3YCNcT+vrUeb9BlP+8NAuWTQeVr8Qw+JC94inUss1qGQdwAnWudPKJd3N4w97FOh
 NRU3iFiP7zjpvmrHqcK1zOGp5Vz92I3y1WqaiAvDiI3m9gZhEYNcE7S5WIT1SQN3e4rQ
 OaX7QJWh7jOMYz7vzislGouHcts3g6c823AwxBGLVVICIGYLaUaEifCvzm9PF0vqK9Lp
 bDDQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bagus.my.id; s=google; t=1797452886; x=1798057686; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
 b=Vj0jQTK2x5jBDgE72U1JdAy4uob/D9xyHAjuFgi1An9OVKUoqaAdiMTcVhdpYmpYx/
 KG34n35/qOw7sBUpZGLgHUAlbWvrEuEkHSXw2l5WCDcTOtn/7mBkGPCP2gAHpiFQJgYr
 fAw+RkfGX47BwT0QWB1343UBtVbuyTV8kA8Vw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452886; x=1798057686;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
 b=n/fhh3ITcOXlYV82NBDZtzrk5Q1Wm85mNGTixai/fiZbRr1T7JC7/9NT9vWg9YcnDK
 KTIvfFPQqzCxpH1x+CgtPU70IbI7ijXpnrlCJYVGQhRVPJi5Y/ZgtuChaKYnh/LWwIN/
 WaeEosGvgRrMeJnfoWuxDSt+SrbaL7wOJgQjm6vjeFFS3ufg+JQ0+7a5xx6wvpvhzhjI
 OHO+cE6r8KnuAQ8fhj5v2ubaUqpIpJKPyf6yGzaqPT1X5/DhEpMx++RTjbIHz1vrDnrM
 Z38kIQiUXjg9SdO62751OxaBulsEy2/oa8mi9TpGtICtnjQP2J2eCy9xX2O7qWWIzYLH
 DPJw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJEd0ifccQ2p+J/L10GQRCfaHeHMrYBBvA0UsI2hVGH3QvOZGA6gbmVdHHT0Di2J/sS08lEy2//w==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFO++9QPiQ63Y4SIVU2GP+YrfWgZaRjhJvWfZy5nJUxELoYIJmT
 2/Pp1iJ44ubBCy3EW1W4vyElEv/Op2erVpHUJaXvVeHKxDvw9bwdEzX8bC8KCIPNQCg+qa0f6DM
 4aSAE6/2zYH8o0Dz3tvFdCQ+nZnNr1h+uTRjuVu/NEw==
X-Gm-Gg: AZFdTZe0pmM8kE6e3AsR0NS2xrfywseeWjpe1wD368lO9V59p+Qv8iQUlYj6xcc3ULY
 Aj1SqRBhzFmeKZF0b+2J6AOQ4a3YVL0YOu52UKjyqG1/ugLGe7QuJYPiAY1MN1wbacPHG/Gp607
 u40nENuovEoYokDpl9YcEsFgJN+SDGhHncIGcoyaQrh7c1ZoJaSat/Iht10IegINo3W1DVpB8eW
 XME1Pl34Rc3faoeb3sAqRWPNWLusgRluqgXZzN9JnDubMvr/gqRK1WzJB6ZurV1Srh4Pk3kQToX
 GLRHVabVfYB/IvDpvkNyjbIKXZBvrFAVYuNc/MJ0qzkZNC3/rulN2n09Bb81BEissVVJZR9zBqA
 2z0sr3pdahCUJyW2yj+8QXOrUx5J9wpuRrXROcdOSAIEp/p0UH/Z+jHp0
X-Received: by 2002:a05:651c:2103:b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3b9c9ee0b56mr12037811fa.24.1797452886009; Wed, 16 Dec 2026
 12:28:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
 <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
In-Reply-To: <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
From: Bagus Hanindhito <hanindhito@bagus.my.id>
Date: Wed, 16 Dec 2026 14:27:30 -0600
X-Gm-Features: Aa3M54rekEPa0glZy4tFho9mpp70y1d8mhONtShVwamD2sKwZI7mvNkTTp6kIzU
Message-ID: <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 14:47:05 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> > On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
[...]
> > > Drivers that do not call dma_set_max_seg_size() get the default limit
> > > of 64 KiB, which is also the PCI default, so their exported sg tables
> > > can have more and smaller segments than before.
> >
> > Yeah that is clearly a no-go.
> TBH, for the regularity with which this seems to come up, if we don't
> anticipate any real DRM device having the DMA limitations of a 1990s ATA
> controller, I wonder whether we shouldn't just do something like the
> below...

Thanks, that would solve the 64 KiB problem. For PCI devices the
default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
then use dma_get_max_seg_size() without hurting drivers that never set
it.

One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
dev->dma_dev for drivers like udl and gud, so the check would need to
look at that device rather than dev->dev.

Christian, thanks for the swiotlb note. I will drop that comment.

If you are both fine with this direction, I can send a v2 as a series
with Robin's change first and the drm_prime change on top, and test it
on the B70 setup again. Robin, would you rather send your patch
yourself, or may I include it with your Signed-off-by?

Thanks,
Bagus

On Wed, Dec 16, 2026 at 11:08=E2=80=AFAM Robin Murphy <robin.murphy@arm.com=
> wrote:
>
> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> > On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> >> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> >>
> >> drm_prime_pages_to_sg() limits the segments of the sg table it builds
> >> with dma_max_mapping_size(). That is the largest mapping the DMA backe=
nd
> >> can handle, and the direct and IOMMU backends return SIZE_MAX for it
> >> unless swiotlb bounce buffering is used. The segment size limit that
> >> drivers set with dma_set_max_seg_size() is not used, so physically
> >> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
> >>
> >> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
> >> padding that iommu_dma_map_sg() adds for the segment boundary can
> >> overflow the 32-bit sg->length. Its dma-buf exports of system memory
> >> BOs did not get the limit, and a second GPU behind an IOMMU failed to
> >> import BOs larger than 4 GiB. A pending xe fix builds that sg table
> >> itself [1].
> >>
> >> Use the smaller of the two limits, min_not_zero() of
> >> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
> >> the same code in videobuf2 [2].
> >>
> >> Drivers that do not call dma_set_max_seg_size() get the default limit
> >> of 64 KiB, which is also the PCI default, so their exported sg tables
> >> can have more and smaller segments than before.
> >
> > Yeah that is clearly a no-go.
> TBH, for the regularity with which this seems to come up, if we don't
> anticipate any real DRM device having the DMA limitations of a 1990s ATA
> controller, I wonder whether we shouldn't just do something like the
> below...
>
> Cheers,
> Robin.
>
>
> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
> index 0cdc606af8d1..d52be252fc31 100644
> --- a/drivers/gpu/drm/drm_drv.c
> +++ b/drivers/gpu/drm/drm_drv.c
> @@ -29,6 +29,7 @@
>   #include <linux/bitops.h>
>   #include <linux/cgroup_dmem.h>
>   #include <linux/debugfs.h>
> +#include <linux/dma-mapping.h>
>   #include <linux/export.h>
>   #include <linux/fs.h>
>   #include <linux/module.h>
> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_=
device *dev)
>         kfree(name);
>   }
>
> +/* Drivers forgetting to set max_seg_size is a common issue */
> +static void drm_dev_check_dma_parms(struct device *dev)
> +{
> +       size_t sz;
> +
> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) !=3D SZ_64K)
> +               return;
> +
> +       sz =3D rounddown_pow_of_two(dma_get_seg_boundary(dev));
> +       if (sz =3D=3D SZ_64K)
> +               return;
> +
> +       dma_set_max_seg_size(dev, sz);
> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjuste=
d to %zu\n", sz);
> +}
> +
>   /**
>    * drm_dev_register - Register DRM device
>    * @dev: Device to register
> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsign=
ed long flags)
>         drm_panic_register(dev);
>         drm_client_sysrq_register(dev);
>
> +       drm_dev_check_dma_parms(dev->dev);
> +
>         DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>                  driver->name, driver->major, driver->minor,
>                  driver->patchlevel,
>

Bagus sent from smartphone; Apologize for brevity.
