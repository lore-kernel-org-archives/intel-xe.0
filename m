Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1744C606A33F
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 00:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfjDaBks
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C71ED10E3D0;
	Wed,  2 Dec 2026 00:47:48 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41BA110E3D0
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 00:47:43 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-53664b4860bso133446101cf.1
 for <intel-xe@lists.freedesktop.org>; Tue, 01 Dec 2026 16:47:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796172462; cv=none;
 d=google.com; s=arc-20260327;
 b=JelNLRvpitYZ9+PeHJXjsIIhCRMjvPKHrYmAVC52OvUEwcYQJ7YaHr+GXaFI0tBjs4
 +jb8EDPu5/pKJ+c7sX+5D5XhuTHo+jJT8INgFEf0MxNALWvDhU4Tx4jqs4t4zmfoZfc9
 SCXMJFBPVAIQT5N17VvNOKQVyo7LyTq6XxPxzUtvvRInVW5jwYPheOHS8fjRwoSrBOoi
 YF+jK5bOGqoZH8TLbhGrYr/3TpKRDfgs6UARxsgE3NjtxXOJ2Anwv2DaegrApkiGrH3B
 epqMaohB3uvG7nYl3z4Yzg+x2p2gACTLn+IrpUiv6zDUGgTEcwigaDWK4KD/rPKL3UKf
 GJoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
 fh=AR3FI8/banHSv2QYqpCX9NDV8bK36A/8iKuSQPwUhEc=;
 b=QrURfMvwCTBkRrNLVsFSxuimeT7jj0XwpStXAO5grSEt2lJeCvpHpV+R3FBcl97KYk
 oQUvm5X1MZbb3Fb6kEPy87bqAupd81lHZ4nZ1FYAdsaQAcrvYD40qXY5avxO5FKT10c1
 iBEgrBh3CxG14A8bXOouc2x2cl5a7LFeFUkN478zLxyd0pwbX0kGO/Is6G4m2y6+Zx6L
 HLxa2l51w9KFcG56moWfn9OTqrLT+iRY+YiKj8zBHKeKoO9/HPdk1JK1EKPkYkZX4VlO
 O018Aj8p0W1p2VcrQc91eIUfHqj8SIdt56DGtJ36AaV84GQNBTFQV8/I5lur4dMkGrab
 kPFQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796172462; x=1796777262; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
 b=CfjDaBks1ihOFjUcemVcgNcmRZ0zHYnVa97IXdLvOI+NTJPbTEVM3jns8fyOkvWBjM
 2xUz4TmaqcJruMb9VGM6lZGGqEkrKyjj8DHo9TFk2HuprsGTMTsRj+VKyE+Y7cSZN8fi
 Yy96KsZE2425wMDzmj6BoDBZCJap63AADb75H5Zdzfq3nfgXSJLR59m9MP2WZBMmE/Yj
 HlA0yAfVTzj7XxnhovVanieDElKJ8d2pGF6h3mMjcPm23AD3KpJSHx3eJ4nkXWKpADl0
 dTVeO8EdKoz31DV+NcMbsoOmqtzL7Cn7Rcm2h/etdZZcRjTpxXcmg7Ib/CblA9o6aEIc
 nC8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796172462; x=1796777262;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
 b=aZ2LbDoYIaKpDLZFo4IoaGb0YQ47natHvmmfI7vzfDCV/Le7xLhckeIYPlYs8b+wfP
 ZbH1wKOkn+L7ShZkbP2bTxhEx97b3Zrh2RwPygbra0xTdNAvUdem6AbfBzE4FVEMW937
 VuwYW18neC8UdQm/nuRKmX4NcRhEGe1tmZ4ZHHPVlLa/YcXZZlg2yLuW7XC9qJwhGJZ8
 12m94FFN5ffXwoicbrv3ERnso/gPuCnrKZ6/xBIypHNdupt1zsehu8M1MQ+cD+BgNPmx
 /kVBttROKuuSwwy/y4wpDHPp4W6DYtlcZBv078wrNf3mgVCDZS36xymBu1pjlJtlzvOw
 yIHA==
X-Forwarded-Encrypted: i=1;
 AL+hErE4Z06/yBAErhPgEiWpWif+WPgXuXyDIjUE/on0sbbvvkqFjIgakk1VtCjzMW5JSdx6R2NYwnZSnw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8kjkUf0Z9ebbQ9XqHw8XV5c5oCwq1Nzh9Jbj/r07vHuzKf4Cav
 kOTCjyZpj+q3lWyADPkjofH2FYUugtFgSA1N1nq51buGz5fSUHIikROWn8hdkQ0Tb7VDS/Ze0Ng
 Qo9zRDaEjB0K7d5elNmRy/JkAtqaO/CY=
X-Gm-Gg: AZFdTZdAqG9p4bF46dndiPSV8fXoSuxlwkkEDosyaTnVn+ydh7rdM9bma5B/H+2PCpZ
 ZSS41QSxoZNYWqtCJRe37gfK0zwef/5dyo5pqkWzIimlINPh1Zw5iplXoGbg4jLgY8EAaCtj58T
 POW1SmcU9pxIM6+2L+X1GcMZk+g6NxJOSvPexB6k6qLGmbgyj+C8mCQI45uPtBKXQ9s1BLLH0il
 Ch8yLBhyCOPBpeZ2Pk9XorX8WPrj15nkR1d9zot0InYIG6Chsq50mEK+01iRSRPHp7rg0PCg+Zi
 2rUMQdKr9lFvsRf5AkwdCh508uWi740HvWPTl8O/3e+dff9y74JYbssrp6Dv39rUCJyfcT9OzYa
 OgC4SvUPg/fuh96uq4cXztlLGCzlHs+crlWQM8k+uDqOOD/iJusr/wKpXM/koJX2LPj0BNqdI20
 FlZBzjTkcaCeaZAt65ikFF9g==
X-Received: by 2002:ac8:6906:0:b0:551:53f5:7e4f with SMTP id
 d75a77b69052e-55d76a269eamr645222151cf.22.1796172462067; Tue, 01 Dec 2026
 16:47:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 10:47:28 +1000
X-Gm-Features: Aa3M54qmUPEoBGH-IsZUx4oBESfv_rPJJ2QJl1jfdsOqORh1OzgdLVC_fx7cFcA
Message-ID: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dongwon Kim <dongwon.kim@intel.com>, 
 Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, 
 Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
 Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com,
 jhubbard@nvidia.com, 
 chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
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
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 at 23:25, Christian K=C3=B6nig <christian.koenig@amd.com=
> wrote:
>
> On 12/1/26 10:33, Alistair Popple wrote:
> > On 2026-12-01 at 19:11 +1100, Christian K=C3=B6nig <christian.koenig@am=
d.com> wrote...
> >> On 12/1/26 08:13, Alistair Popple wrote:
> >>> On 2026-12-01 at 15:05 +1100, Dave Airlie <airlied@gmail.com> wrote..=
.
> >>>>> The problem is I can't figure out how to build that low level API.
> >>
> >> Seconded.
> >>
> >> I can give you quite a bunch of requirements based on what the high le=
vel DMA-buf API and uAPI has on functionality and based on what I have seen=
 on use cases in the wild.
> >
> > I think a bunch of requirements would be helpful, because they've kind =
of been
> > scattered across threads at this point and I concluded it was kind of i=
mpossible
> > to build given the constraints.
> >
> > In particular the one thing that PCIe P2P, IOMMUFD, KVM, etc. all need =
is the
> > physical address. That is the vendor agnostic thing below but providing=
 that has
> > been consistently NACKed and I can't see how you can make any low level=
 API work
> > without having the physical address.
>
> Yeah good point, let's start with that one. There are multiple problems w=
ith using physical addresses.
>
> First of all a physical address is only what the CPU can see, but there a=
re a lot of use cases where you need to access resources the CPU can't reac=
h. For example hidden device memory or even system memory where the CPU int=
entionally has no address for because of digital rights management reasons =
etc... Taking a look at all the use cases I have seen I would say that DMA-=
buf actually contains more non CPU accessible resources than CPU accessible=
 ones.
>
> Then especially for PCI a physical address is only halve the information =
you need. The importer can also need additional info to stitch together the=
 TLP, like SH, snooping bit, atomic access ops etc....
>
> Then there is the reason that we have seen a tremendous amount of cases w=
here importers abused the physical address and/or struct page pointer which=
 was unfortunately accessible through the SGT. To be honest I can't count t=
he number of CVE entries given to such bugs.
>
> There are some use cases for KVM for example which need physical addresse=
s, but to be honest they look like corner cases.
>
> Ideally even the exporter shouldn't work with physically addresses I thin=
k. For example even when you have a PCI P2P API which fills in your mapping=
 it should work with PCI BAR, offset and length and and not a physical addr=
ess into the BAR.
>
> > I know in the past you've suggested passing all the importer context th=
rough to
> > the exporter, but that is also a complete non-starter. It lets arbitrar=
y drivers
> > implement the mapping wrong and likely get all the life-times, which be=
long to
> > the importer, wrong. So until we can solve that I'm not really seeing m=
uch of
> > way forward here.
>
> WOW, wait a second. With the exception of the old interface which pins th=
ings down the lifetime of the mapping belongs to the exporter and not the i=
mporter!

I think this is clearly where the divide is. I'm with Christian here,
the exporter allocate the resource, then it owns the lifetime of the
resource. In order for it to have complete ownership of the lifetime
of the resource it needs the ability to remove the resource from other
users (i.e. importers). If the exporter wasn't to free some pages, it
should have all the information necessary to do so but traversing a
list of places the object has been imported and a method to forcible
unlink it from that side.

This directly conflicts with Jason's idea that I'm not giving
exporters the importers iommu_domain. I think we have to break this
deadlock to move forward.

I think I'm still with Christian though. I think you need to export a
"dma-buf" with a list of supported both platform and device specific
types that it can be imported into.

Then the importer has to give the exporter the "dma-buf", the type of
import and a set of meta-data about the type so the exporter can
create the mapping and track it, so it can clean it up later no matter
what the importer does. The exporter owns the lifetime of the object
and all things created from it. The exporter then gives back to the
importer a result of per-type meta-data.

for dma-buf the import meta-data is the struct device, the output
meta-data is a mapped sg for  that device.
for PCI P2P, import meta-data might be just the PCI address of the
importer, snooping, atomic access?, maybe we validate it can be
reached, but then we return PCI BAR + offset/length lists.
for iommufd, import meta-data is the iommu_domain, the exporter maps,
and hands back the correct table of addresses
for UALINK, import meta-data is some ualink handle, and the result is
some other ualink handle.

The common theme being the exporter has enough information to always
be able to clean up anything it exported.

If neither side gives on this I think it will continue to be stuck.

Dave.
