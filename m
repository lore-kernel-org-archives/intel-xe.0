Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640FA606A32C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 05:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZdMIRMta
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 240A110FE09;
	Fri, 18 Dec 2026 05:45:10 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57EA010E71F
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 05:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797572702;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
 b=ZdMIRMtalAOfbl392Xr/aon163lexFvrLCPPUjvhah6U503tadHo3kt/ZIWQdMJTkSGB4G
 VSgnIFulrzg8MWZpr0gAsu4uN6G9d3vcsxtXoKDNM9+Wd9PTDGfltmY6EAh0ZuLqp3XWxv
 +ZYk9H5Te7OA+SoOkAiBmPaMy7mrRrQ=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-408-SKI0B75tNq63r6O5OkbwPw-1; Fri, 18 Dec 2026 05:45:00 +0000
X-MC-Unique: SKI0B75tNq63r6O5OkbwPw-1
X-Mimecast-MFC-AGG-ID: SKI0B75tNq63r6O5OkbwPw_1797572699
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c565bb1987so61586e87.1
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 21:45:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797572699; x=1798177499;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
 b=Wf9hiB+M5ekpKGmTU0u04f7z0HP3sGoM3KQ84v+VuEWjo4gDNGsKE3/jAMYZ0IWUp1
 3sPgXg2+jQKs0uuoJ1DM/N92OV4V8Royp/fgpLg5DqLU1GDD2ce/ucvSiLxgmEmP1GGz
 zdio8pNRfW9LUDYGl+MUBlFrsFEaOQJ0WEWX4sdvFDGdbw0SJSj6gswm4tWZTNRYd9Lb
 B0MetY39HodvJ0K7YW66I2Z4nlr+4tD1ARiBK1JkLEnFkL1hZxGX96NG1IYaVGucP/MZ
 NOGexVATmbwTgSgYwSFf+IOfec6kGQN+hqNsm7fBBGd7JSBBk2r566i4GFBQxPzhFTKH
 XrOw==
X-Forwarded-Encrypted: i=1;
 AL+hErFXPQ6Ag2OZU+AAiqvyczItGx66jiJqE5e/oq+F0mpuve0XVJapxbxBxt3ZHwsfdL8+qfV74uW0yA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEm3Cye5GlEkkjLL+A8fmPgW+y40/6m5geUQZ0mhVtqaOwVg5Jw
 KtQ4vpxolbiqTkGEQV+VD0wVYXIx7AvxJLw8vt3eDWXbzl4dYgpeB64QN6XtwgF+fJepDUfy1LV
 WT3C7nnys5GHFjhSPxH4dDUliO6UtKcHmgDh22bvhRaVrZoSATv+fsiCCutUOD/Dbf6Y=
X-Gm-Gg: AZFdTZeBjpMZ5XwV4obYDh1BfAp2masCO1a0cIJ7fZnmJESDGKMK4MnX7Fb9w36/X0+
 Mgx6OxPIFycrOFUhkGThqcnRYFxn7GGLm72a0XeHWD1ReFyVbbzbGW2fZS6HLfRoKECpwriDpq1
 rhi/FEeOJa6sWgc5/9VbI7l5Tjfs9m2I0YRrN0ZkR4tzuyDlQlCwg0F7ERxmWvaSVBxY+x0CTMt
 sPgl/4+MtqAtUjmyBCc5EmoWR5x8yC2CCYiW1OS7PtIjQfsZMp+3Df0uVtjiOgBJqgm3AU3wwo+
 S9Ms/HlUPQgJn1Vm/eaBv5Gb+8J0JsyMFgZNVsfTAyM5Mm2dSaDQjSZdd+Yz0N/V2ZY6AEvY1Yj
 D8QoVQpEuQBM6QkZHNtyhMKWt+PA1jEVyAW94KqEocI1VfxgJIPVB/ZxjhiSf7R/B+cNR0rcjdn
 0RWbmErc/p+9+Cc0E=
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id
 2adb3069b0e04-5c5554ffe52mr1081563e87.6.1797572699307; 
 Thu, 17 Dec 2026 21:44:59 -0800 (PST)
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id
 2adb3069b0e04-5c5554ffe52mr1081554e87.6.1797572698777; 
 Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5403f2a07sm2279580e87.28.2026.12.17.21.44.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Message-ID: <510f5987-2e30-4b69-8768-0b768e5e3735@redhat.com>
Date: Fri, 18 Dec 2026 07:44:57 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram() only
 after the copy is confirmed
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-18-mpenttil@redhat.com>
 <sashiko-outbox-276729@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276729@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: O6U00j4DsdYvhzyN7Ov5c0cI0Xjzx4Wm8CVNrbJy180_1797572699
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/nouveau: unbounded folio and DMA leak in
>   nouveau_dmem_migrate_abort()
> --
> 
> commit 9c1168da5ddeb287b6e798d13b249b09bef4cd2e
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
> 
> This commit pre-allocates the migration fence, holds the copy channel lock
> across queuing the copy and emitting the fence, and waits for the fence to
> confirm the copy before committing the migration in
> nouveau_dmem_migrate_to_ram().  If the copy cannot be confirmed, it aborts
> the migration so the device-private PTE is restored.
> 
>> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> index ec6332d7d5b3c..218e016475f07 100644
>> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> 
> [ ... ]
> 
>> +static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
>> +				       struct migrate_vma *args)
>> +{
>> +	unsigned long i;
>> +
>> +	for (i = 0; i < args->npages; i++) {
>> +		struct page *dpage = migrate_pfn_to_page(args->dst[i]);
>> +
>> +		if (dpage) {
>> +			folio_unlock(page_folio(dpage));
>> +			args->dst[i] = 0;
>> +		}
>> +	}
>> +	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
>> +}
> 
> [ ... ]
> 
>> +	/*
>> +	 * Commit the migration only once the copy is confirmed. Without a
>> +	 * fence the copy can't be confirmed: treat it as failed.
>> +	 */
>> +	fret = nouveau_fence_emit(fence);
>> +	mutex_unlock(&drm->ttm.chan_lock);
>> +	if (fret)
>> +		nouveau_fence_unref(&fence);
>> +	if (!fret)
>> +		fret = nouveau_dmem_fence_confirm(&fence);
>> +	if (fret) {
>> +		/* finalize restores the device private pte, data intact */
>> +		nouveau_dmem_migrate_abort(drm, &args);
>> +		ret = VM_FAULT_SIGBUS;
>> +	} else {
>> +		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
>> +			       DMA_BIDIRECTIONAL);
>> +	}
> 
> [Severity: Medium]
> Can this leak destination folios and active DMA mappings without bound?

Deliberate and documented (see nouveau_dmem_migrate_abort()): with the
copy unconfirmed, the engine may still write the destination, so it
can't be freed or unmapped safely. It only happens with a stuck copy
engine, which needs a reset anyway, and it has never been hit in testing.


> 
> When nouveau_fence_emit() fails or nouveau_dmem_fence_confirm() times out,
> nouveau_dmem_migrate_abort() clears args->dst[] without freeing the folio
> or recording it for teardown, and dma_unmap_page() is skipped.
> 
> Because neither failure sets dmem->migrate.chan->killed, a process catching
> SIGBUS and re-faulting the restored device-private PTE can repeat this
> indefinitely, leaking up to 2 MiB of host memory and an active DMA mapping
> per fault and leaving dangling mappings on device unbind.
> 
> Could the abort path latch a failure state so later faults bail out before
> allocating new destinations, and track aborted entries for cleanup on
> device teardown?
> 

