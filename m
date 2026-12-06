Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2421C606A322
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 17:03:19 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7A0589089;
	Sun,  6 Dec 2026 17:03:18 +0000 (UTC)
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com
 [209.85.221.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A373C89089
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 17:03:18 +0000 (UTC)
Received: by mail-vk1-f175.google.com with SMTP id
 71dfb90a1353d-5ee36376a0dso1490767e0c.0
 for <intel-xe@lists.freedesktop.org>; Sun, 06 Dec 2026 09:03:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796576597; x=1797181397;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
 b=Hbyv7V9tnOzKzRntSVx9X/3d3rAMr0L1nM01WVlPtTb5VZzecOyZ+MtGuP6FdtEvc6
 kI1qwF/J4UPk4wUiheGBe7wvPCWu1JsrZqnxXac166aMfilTqn9dDlW0KjU/HvIc2Qnh
 FxHw2akEEQ5o0LKLgB413TvD3V015yPrMQSXIg1lxMgdL+5j83jK+XX76rLNbKXRHwlr
 c1YItnprFwNwdjgx/wntb9ptQd991m+hqT7YMoKW8GNBRzMehe2Df9FtOWkga+ZYULfP
 kNdKsclWOMzQNuS6xdZHjCGvagU+YTUk8V7lIIIYWLZyKahZrzkGsWQ12sSSMzn3xDQy
 xu4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGfKDveGJcDS9YCPzrQTs5LTxJJmQrEZxYT7zL3LNeCjBZYubUxWxLVHxxO3FNdNv/DbwezH+JJAg==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF2YZDmZ9lVTu8ds6M5r8ZzT4wg7MOwfGz6KhknjDZ7QwiaSZo6
 J/bZY7wlTiYaj+L4Lis+EbTNriJx2gulgWKp/TPvW2tbHs39q5igOk+pleFrkOp3
X-Gm-Gg: AZFdTZd8X6N8KecZcv/z0NN7fkEnBs1nhtNaQ4GZimzhEu+P4VK0cKPM+Ff6L50FaPH
 Ogs+ErZAyn398w0QfHE4Pp78Ryn7X4DKy4Aw9b3F4Z1M+xB7cF1Lfruvy32bXDEZPnd74YVNtjm
 3edSZi0VvsmjDjdoOGLC0LX/n/VyQ6+4wDj7cnDS0t8X6jxhh5ZznG+HrrVoJf2H3+SDCEcaOrt
 BXzVprpyg0cWVKVXYBXNhB0SzbI7p2rTG1A5uEvABJHzAVLVkhfz3qPfvsYY5Kp4iijqXQKlAWx
 p/tq2TEZLzB1jLHa1P+gVGcIunKg6/zH8LgZ+/zdbfDduwqjJJLsx8u3ntjIrKRpp6+N2PyyXRm
 s9aYECUT/MwAUl1xr/ZOWrLlnX+MtLusBX196WhrUw9yyZHEDKlp27dnBAp29SclvC9DY4Sp+fs
 onSYULuzAxZgcurKQyilNUlDlj16hX+gm0cka344KHsoTWoBXEon3iTQtnSrbCljwFPdgRvuyxd
 aPMsIhFVFZjincgxQQEECSwoDzj8bIMW4ZuvQYMxr0vHlHswDF3IaA3U5wVq5q5mHHDPYxw/E8+
 QEgNHayB2pG3cYNs9EDLbnhQiu/Oq+7z6TpVxzCijeAcp7pRG9GBEOXdeDEmaG/uB/tUxQ==
X-Received: by 2002:a05:6122:8b1c:b0:5cd:590:c22e with SMTP id
 71dfb90a1353d-5f01d0fb74bmr8039659e0c.21.1796576597402; 
 Sun, 06 Dec 2026 09:03:17 -0800 (PST)
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com.
 [209.85.221.176]) by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5f01d3bf3dasm4704999e0c.7.2026.12.06.09.03.16
 for <intel-xe@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 09:03:16 -0800 (PST)
Received: by mail-vk1-f176.google.com with SMTP id
 71dfb90a1353d-5ee36376a0dso1490750e0c.0
 for <intel-xe@lists.freedesktop.org>; Sun, 06 Dec 2026 09:03:16 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErEkaiX/JPx38WEB8j0xpccbyRzfrCXAW7yS4xm0nn0hc6YZOuNOh/lsvVXA29P8wgvQSDVdLzMe4g==@lists.freedesktop.org
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 18:03:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
X-Gm-Features: Aa3M54okaRYTOYzVCrKLcRHtLjgZ1WFjwdlwXxYT1fu5-sIdY3J6jFlBUyf-FSA
Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alex Williamson <alex@shazbot.org>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 kvm@vger.kernel.org, iommu@lists.linux.dev, 
 Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
 Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
 Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>,
 jhubbard@nvidia.com, Karl Mehltretter <kmehltretter@gmail.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alistair,

On Tue, 1 Dec 2026 at 08:08, Alistair Popple <apopple@nvidia.com> wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
>
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
>
> Add the dma-shared-buf as a library to handle this. A new type to
> replace the exporter's sg_table, struct dma_shared_buf, is added
> to describe a range of physical regions for mapping by the library.
> dma_shared_buf_map() can then be used to map this for a particular
> device.
>
> The mapping function handles either direct P2P mappings using the PCI
> peer-to-peer core if a p2pdma provider is listed, or system memory
> otherwise. This allows dma-buf exporters to use common logic to
> create mappings instead of open-coding it which is hard to get right,
> especially for P2P cases with complex routing and IOMMU requirements.
>
> This is kept in a file of its own as none of it depends on a DMA-buf and
> it could be a library elsewhere.
>
> Signed-off-by: Alistair Popple <apopple@nvidia.com>

Thanks for your patch!

> +/**
> + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> + *                        space
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @priv: For the owner of the list, which is whoever called
> + *        dma_shared_buf_map() or built the list itself
> + * @state: IOVA state when the list was linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> + * @ranges: The DMA addresses covering the memory in order. For a mapped
> + *          dma_shared_buf that is one entry per range of it, or a single
> + *          entry when it was linked into one IOVA.
> + *
> + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> + */
> +struct dma_addr_list {
> +       size_t size;
> +       unsigned int nr_ranges;
> +       void *priv;
> +       struct dma_iova_state state;
> +       unsigned long attrs;
> +       bool bus_addr;
> +       struct dma_addr_range ranges[] __counted_by(nr_ranges);
> +};

Please keep nr_ranges and bus_addr together, to reduce holes.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
