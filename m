Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CF606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 20:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cpYVqo9U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18E971133A1;
	Thu, 17 Dec 2026 20:46:00 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id E3FAE1133A3
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 20:45:53 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A6BC0143D;
 Thu, 17 Dec 2026 12:45:50 -0800 (PST)
Received: from [10.57.33.50] (unknown [10.57.33.50])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8A2163F628;
 Thu, 17 Dec 2026 12:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797540353; bh=BmUN406mXjehgXrzwyqPN8EvTsSQSKG2WAzhuHfBM+Q=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=cpYVqo9UBCQ5fwhK84M7AVgu/UUdFvJtE685/9RA1+Y9kDDPUEiT/7nfMc+J0ttro
 LWXk47BYKSt8NkoXrUF4JzkZIYGmot5eb/Jrt72bEhvMe2E0HH6lq5NPqFO6RBMtDZ
 f0rh6/+bASUJv3xZxqxpGdr0Jk2tdiuO6iat15+w=
Message-ID: <e358830e-9d52-4caf-8d76-468a7501e05f@arm.com>
Date: Thu, 17 Dec 2026 20:45:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Logan Gunthorpe <logang@deltatee.com>, Bjorn Helgaas
 <helgaas@kernel.org>, Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
 Marek Szyprowski <m.szyprowski@samsung.com>
References: <20261217184021.GA2764435@bhelgaas>
 <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 8:27 pm, Logan Gunthorpe wrote:
> 
> 
> On 2026-12-17 12:40 p.m., Bjorn Helgaas wrote:
>> [+cc other P2PDMA and DMA mapping folks]
>>
>> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>>> narrower than the provider's BAR bus address is handed an address it cannot
>>> reach, and silently truncates it.
>>>
>>> Return DMA_MAPPING_ERROR if the client can't support the address width
>>> requested.
>>>
>>> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> 
> I think the changes make sense to me. I have one minor nit below:
> 
>>> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
>>> +			dma_addr_t bus_addr;
>>> +
>>> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
>>> +							   dev, sg_phys(s),
>>> +							   s->length);
>>> +			if (bus_addr == DMA_MAPPING_ERROR) {
>>> +				ret = -EREMOTEIO;
>>> +				goto out_restore_sg;
>>> +			}
>>> +
> 
> I'd personally prefer if bus_addr was declared above the switch instead
> of inside the case. Really, I try to avoid declarations inside
> functions, to help reduce complexity, but this function has a lot of
> variables declared all over the place already so maybe others disagree
> with me on that. Still, not adding to the problem here may be worth it.

Yeah, I don't think the extra variable is needed - as long as we add the 
check after the sg_dma_mark_bus_address(), then it's fine if s->address 
== DMA_MAPPING_ERROR, since the error path will do nothing with a "bus 
address" other than overwrite it with DMA_MAPPING_ERROR anyway.

Thanks,
Robin.
