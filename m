Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F018606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 01:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqlsuYyq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 168CE10EA00;
	Wed,  2 Dec 2026 01:42:07 +0000 (UTC)
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com
 [209.85.219.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB9E310EA00
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 01:42:00 +0000 (UTC)
Received: by mail-qv1-f52.google.com with SMTP id
 6a1803df08f44-9213922de73so115398606d6.1
 for <intel-xe@lists.freedesktop.org>; Tue, 01 Dec 2026 17:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175720; cv=none;
 d=google.com; s=arc-20260327;
 b=mVnfaRVW2H8X72lTKkUcDFzIbHwl6zyNXwKW4zhD06aFJde3z1fjJ0E/mVlWNULegt
 /nMK4LPTw/ecHKmjVB4wHhXhAD6rZXb1CzIb1eGtsJq6vwYsyZbcVbbBIgUXDrJ3N1wN
 4bQOOTJvmuYJWGN8Z9A1pcUmI1C03xE8STHjJ9duEEDyFWJFJYUz+EHEK9wMSqT0JSE2
 KNl4t5/y/ghxVrIp1S5Arh3mpGHr8YhOUqP5RTBxuD1PfRBYWtVaMnSjoO3oZktWPy5P
 epgmZ0m1Lr7ea3lI6FM8sXjNrf4F6w2GF8ZFrcKZ87IBQbFrjKmNHWBAR326GFeLbtry
 qM1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
 fh=kHfgVvA1aqPwQvEP2Hms6WZ7wV2c77bx98up9EUa020=;
 b=FWL6+Fy34Hv9lbDJ6t0tUvX0DviUjiGm20WN3UxGta6ipJfdYaYyIwd7Er2NRIItdR
 gwjAVyh3yHV32kj3GyEMOeLnoJPQ97+6kv5U/fcTRung9DTYlIHSn9XVTp1KIwUD60ob
 Fsli9NXYcEc/wrmX66hOS39MKFh7fafd01q4QEFWr2zohCBSayXPy8byQfFEMNcB9/1o
 aHoxVXQgp0/gHg3yoNX6NEBrsWsYw3oDnrGuqald/eFwgeuDoKlVD63zU7KEVNwBwiFx
 xzbu+XbE57QKfSepX9337Maa8HPpqpe95Ms/f63WllL+hrq/Pxwk6e4txI6DfEbdU8zQ
 ACwg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796175720; x=1796780520; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
 b=cqlsuYyqYAsyrFikXV5nV3e4aCj1HUmTWxyWcI9cOVmq21zq4Ye5g+qLcAJ2roBbuQ
 1tYPH6k+Ye6krRBLGyfxdabnio0Eh2DpcSqQUjfjJH94y9uvD3E3SPW/sMUfly2X6DdS
 EEaW5fq3/yhJ6YBxH2kIwly345S6APhtR0bMSZPJoiWAMdUr6iYNNIL6NR6U3Ng+iwzH
 YMFlRHF2KJZ3U3NECu0JR4YX0DFCe5RwQfJzYZRxiVFZ2FfCfnwHvqg9cJgZdNolP6Bz
 prCt+5TpONLiFeKJUIBQHZ+cuvWiw2FE3rXffzqYJDVCx9kUuOMeprFRiU9UkP8JY4yl
 kcqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796175720; x=1796780520;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
 b=ffsQwdGucCfw2obFEJPAooxQBKA3IJyoxrx+WT4Q80FFRxUQ1urUIT8BhiUV0S1ab/
 adjHfjJBmz9bHndQFwoZy1LIx5675wqsbLICo4hutYbXQKEJtCGTqXLc+gYK2YftzPxB
 wu0+hc5g7SPJ/6f1tbw3Mc0yY2Ux/Vliv9qw6iRxCfaVT22atVNfgFJix9DK66EyA9e4
 7yPtA41XlJ21OpN4eGKp3ggnLiSdIp/9hVrc5kmZDlleAuoUgW1FwzHor5x4abAeknpj
 ssAgvrogqrGLrQe02KtfB4wWu6zBBISR1oRbKYcL23ck07iGtZ/mM8eH5GJ/nIOwDJad
 wx2w==
X-Forwarded-Encrypted: i=1;
 AL+hErFNIVDF3BZrwGdEfAViPtnOrv95EkY8A5hEeoLsSRzniNiS9cRYlKqvv5UQPcMhAGZE6TEZrx6nHw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+/yXSYNIE0WLqJdeoKQt59id4Ti2oivAN00TdH8edvAyhnTgJb
 B0yP+junaY/xR1HN36Wr7lcrwiLDMYjy6nBSqT91qjR/tMELjW2/6wrsnMBQuBNSOdF202pGz9s
 /Zv0oUCiIameJcnZXX7oe5MbJJUWDvus=
X-Gm-Gg: AZFdTZfUQKXdVZXJYA3HDk7NvqHDlmGjJrdqhHoOBOyF+6sUc23AZcYXaCmXZnuC995
 odtNyZrCgGDweCy3lNpLMizZG9HFwsB9HGlq2pl3D7T+wKt4wpT92CXKd2ZjOMLvQ4vp7iTLLHo
 eGTh6ih1TvIsepZU5SXIeSI6EIAkxnoWonLrpq8ULF8OfBTqdXK6RuL6i253lbFz2EmkA1Jy6qv
 /2C1kqWGe9/VM0m/tjjwKQFNjrgBFPsNlcTjYYYtc53M9+c1OsffuH8C3pdQQ9pSh0LS8oxCzxn
 cGalJ5XChNND0sGisJPqwwoMJLfQxtY6RZy8X0AoGHG9RYkfXtS7+IPMhBq+3FtPwGnrTsRkcQ/
 uWO9Zzeee61suq3BjdoCqGM5GY4y4ABYkXpvbxE4KSiDTaeJmDN9OSTboiFhY3MjQi7y2zJqKwR
 5BEtrM0Val4ENaaJ+W2DVl9Q==
X-Received: by 2002:ad4:5949:0:b0:920:a7c3:669e with SMTP id
 6a1803df08f44-92134af7bdemr721104176d6.37.1796175719727; Tue, 01 Dec 2026
 17:41:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
In-Reply-To: <20261202013043.GC351887@ziepe.ca>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 11:41:46 +1000
X-Gm-Features: Aa3M54odhkQNsBt0EDBRQFJ7hlBehml-tWvzhsMJ1epnsVBq1GlpzSa54ARCfe8
Message-ID: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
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

On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
>
> On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
>
> > I think this is clearly where the divide is. I'm with Christian here,
> > the exporter allocate the resource, then it owns the lifetime of the
> > resource. In order for it to have complete ownership of the lifetime
> > of the resource it needs the ability to remove the resource from other
> > users (i.e. importers). If the exporter wasn't to free some pages, it
> > should have all the information necessary to do so but traversing a
> > list of places the object has been imported and a method to forcible
> > unlink it from that side.
>
> If you change iommu mappings without telling the driver you will
> create data corruption as new mappings can fall to places the device
> is still doing DMA.
>
> The driver MUST be involved in any reclaim/move/revoke process and
> DMABUF already has APIs for that. Managing this lifetime is one of the
> main things it does.
>
> I don't like this notion we can trust one side more than the other, it
> isn't like the exporter drivers are amazing clean things either. There
> is a reasonable level of nannying..

This isn't just about trust, it's about lifetime and ownership. If the
exporter owns the resource, the exporter should have all necessary
information to invalidate the resource and give it back to the system.

> Importers are expected to unmap. I think we have to consider any one
> that doesn't to be broken. You can't fix broken with more broken
> things like force DMA unmapping and hoping that there is an iommu,
> then hoping no corruption happens to crash the system.

But we should allow the exporter to tell the imported to invalidate,
wait for a response and then have the exporter free it. What the
importer does in the invalidate is up to it, but the exporter controls
the resource lifetime and any things bound to it. If the importer
fails to invalidate the resource then that is a clear problem. But an
exporter can at least control all the mappings for the resource and
tear them down without leaking things.

>
> I just saw someone in drivers/media do the most insane thing with the
> new DMA API, unbelievable. No matter what we build someone will find a
> creative way to abuse it.
>
> We need to have a 3rd party "Switzerland" if you want to keep this
> direction that limits the exposure of either side to the details.

If I had rust for this I'd be happier, but we don't get a switzerland,
but we should at least be speaking in terms of ownership and lifetime
of resources and what can reasonable be defended against.

>
> > I think I'm still with Christian though. I think you need to export a
> > "dma-buf" with a list of supported both platform and device specific
> > types that it can be imported into.
>
> This was the entire idea behind the mapping type series, it came out
> of Intel asking for support for ualink.
>
> > for dma-buf the import meta-data is the struct device, the output
> > meta-data is a mapped sg for  that device.
> > for PCI P2P, import meta-data might be just the PCI address of the
> > importer, snooping, atomic access?, maybe we validate it can be
> > reached, but then we return PCI BAR + offset/length lists.
>
> No, the output is always a dma_addr_t, the dma api natively supports
> P2P. You have to decorate it in a special flow to make it work.
>
> Also nothing uses PCI BAR + offset/length. If you want to make that
> you can in your own "Switzerland" <shrug> but it is an unnatural
> interface in practice.

Okay maybe on that one we can give in, I do think path + offset/length
lists might make sense for things like NVLINK/UALINK though were there
is more arbitrary path to the resource than just what is CPU visible,
but maybe dma_addr_t can encapsulate that, but for some things it
might still make sense. A lot of this ends up being just "path cookie"
+ offset/length pairs of arbitary address that make sense for that
path.

> Even the P2P permitted placement selection shouldn't be open coded in
> drivers, this is a bit tricky to do well and none of the DRM drivers
> get there.

Because nobody has written the code to do it?

>
> > for iommufd, import meta-data is the iommu_domain, the exporter maps,
> > and hands back the correct table of addresses
>
> FWIW it is a huge pita to make things work like this inside iommufd
> and if it gets messed up then iommufd will explode in a bad way.
> It is so much easier to feed through phys_addr_t since we already have
> this infrastructure.

It's easier, but you don't respect lifetimes then.

> But if that end up being the only thing that we disagree on then fine,
> but no giving it directly to any DRM drivers.

Most likely DRM drivers or any exporter will just want to add it to
the mapping list and call a generic iommu interface to do the work.
The big thing being they can control undoing it later.

Dave.
