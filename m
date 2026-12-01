Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF104606A334
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 04:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAO0uevI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 931FD10E166;
	Tue,  1 Dec 2026 04:06:00 +0000 (UTC)
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C06F810E1D4
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-55d2d380f6aso120664281cf.2
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
 d=google.com; s=arc-20260327;
 b=OTpm+yGXHo6N5cTcLqTNiqHYSIInOrxjD8szvxhBGiQ39yG3QyxVDYBzZQMPgEd9vm
 2zSh2Un/BwjRI3/FJVyCfbCXO4xE19StjUzJmL6KhiF/KXSSthicpMiIfSG7B2QIeqKE
 x575oZ1gdMqSW7nWCE73QiLedzon11p3HxyPeFexXtXTt+nDYyfDOl5YF9a+04UoA6uw
 XCo/ZKfO9Awu8DGxLpyb0FOO9CdaA3AnsvjlvBmDOAzZJ1qovExOtXOpYLeKiitkxt7g
 PybmdeBrFje+9yWPA7DXrFkr4djDufLPS8fhG3lkz61vilZwn0WNh+91HR0Zj8ZhPWaw
 dAng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 fh=LTWcYp3hOIBgjrLpk/sEjIcYiQMxeqtOkCjq6ispsDE=;
 b=BatdMq3BHCMsJG+A72npOLby1dUYltJpq2NewQQiNrfE5sjxFXVhlY6mUPfzS9dic3
 IW5CLOk3PKRbk2MZ7QfKXqeDd1J4mDTwD03wwTPMGg4Hk+snWwOxnaX26ivs6+4MyyeC
 8C7wVwaFWEcUGNvkCzZveS7f/CVMbobX6/BagS3EeFRIlnFBmznpu8wpxRcn8N3rTFY6
 OiiKdWWrDg4wlgS3ghtxedapK9jDzmLy69LJRZ7yibcfnKw+SxdPpaOa0ZUBISlQ6XKA
 ULR+gObRjlw8go98FH5rHGaVQA1CDl7YFj/IfcHm+H/Pgf3rhz4U1fxBo5vQ15LIEgoz
 brow==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 b=rAO0uevIA31aIltH01e8BGzBrIBcpzUMl1OBBeNPK8vLmO4ugN1Ki+L2IwV53iD0n3
 2P3N3drXlINVYukV+7R6K3Fvd9MY+pLewH5ftSpWRF4B/pnVp9wxggHm4k/8A02/Skr6
 TNqdtq3bauK4R1rV7jUDJU5UF3nn3JQCBZbdZ0QvG4wT/Z1R2lU9UfYRdwkLaoaFY7tq
 eFVU0zE29smv+sJDKkP91aZzI1KBQoN4MRiP9YyKrbDj69U+PpQlCeidxmJXY5Mul86Y
 zZJzRgmo3HmBkNhLijD9cth4z2kKzpJgLykxzu2kqXtLr/OgW6pgEHZsLAx1vwfDHVan
 /wrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097954; x=1796702754;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 b=v6J4Ehsaey8u2NgRAwyv5Bmm+Nx1vVYCcfxzJI2C60ivs/q6C3ESEWXVN7FqhFw5bT
 +flfqqrhp9FaoBrRQeOvAOX4rlkZN2l5NO77a6hefliopuGnW7fqPaLJ6B9P2fPivNv8
 e5kyVV5olQtBPJZAtLs9OfUxc1sU2waTBAKfD76lQC9d19N6CQ4nnKdQnvVrG88MVozy
 GEoftCYfYjQBlLL+REfmKt4vGE7FaB5xCQet2lDHjAfH2nCOutdiUKhGwVlXZD2uSwBn
 1eptYR3Bb/st0D9ZkjPE2k4lFrr3YCh0/3u2eCkAE3LJb1kuOuLadcqHqk449053D5DY
 0u3w==
X-Forwarded-Encrypted: i=1;
 AL+hErFVdXcifMZlQKkKA6qXd3G7nYLxt8uaH8fu/Lg/1J9bMYCG0RcnzNyQrPfHmYFEZQPl8Hd2eQh3wA==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9a9e3UazwzR6oCxkk13L4SSG8+vmwIkfs/HIi5VK5WPpjp1YDC
 4EI0VaQ0bMTNUZAbT/6uAFi4pojrZFQ92H1T0zJCEKAvIDrl6Pi5tguEQ3O3oGF9ir/S/Bs3Veg
 t6eBG8N9D/QZU15ujqdnRzVrYasv5WfI=
X-Gm-Gg: AZFdTZeeyPQQhDkeWMxMfrm9Za2pib6snqd//NLwratsnU4LwKmsDvJmeJqiR7fGHAv
 blxlxZbfUo6Oo5iUuWJ6i5UX4tCaEpi2Z2ciuT379EAKPAtF0h6me91L61/4Pp1stN8wl/zkDh8
 Z0yvjloyUPDkXqCqI59dNqEocrgBGAdo/pGkNOkJFQwuaNv73U+4ue87GSU9i/LKzgHRZ0ahReA
 qmTdKqwTfkZoQ93JlZ7dT6PglGwkKtIRsMgNVbR3Q/URYNonzO+ypvQAhi5LYMFrAv27HgGW/y3
 jZ7e0dIoQFdNU/02Zr97IUhrVaBc0UJnUIrSw8OcvIBWjjpccln2DaDRw+FYT4QbPyxWh9UV94w
 Wd9bOViwzZ+j33wy4V0hrGRrPjtFhQneWdUWiV1jdrhYrbEHxwdAo69iDrnAN+G6P6HFXPVRkHR
 PCaVeFo214wo2NFeOOTQ+fI69KxDd97WvdGFAGaNMYZv0=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com>
 <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com>
 <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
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

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
