Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3259B606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 20:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OtSv/0KJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA2FD10E72D;
	Thu, 17 Dec 2026 20:33:53 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 54A8010E72D
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 20:33:47 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 01FB5143D;
 Thu, 17 Dec 2026 12:33:44 -0800 (PST)
Received: from [10.57.33.50] (unknown [10.57.33.50])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D4C8B3F628;
 Thu, 17 Dec 2026 12:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797539626; bh=MvOEpc4ncYuqR8xPe5jPAMwuhVuwFHA+Dqe88SMucQM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=OtSv/0KJf2xADKXrJNKv4Sa42+tmB31jYM6JGV25AObaYPFaMHb1dzNCqOSjS32Mv
 vxPSA/+RSZeMn0xak52jhuEb5SWxK04IDtEGuleq9vs+0hp8QsKXKzOLQTuJFxgVjC
 1Cvq1DepZ1NFlREkxyAkhWUlWnqQ1XK+To5RdHLw=
Message-ID: <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
Date: Thu, 17 Dec 2026 20:33:41 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Bjorn Helgaas <helgaas@kernel.org>,
 Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Logan Gunthorpe <logang@deltatee.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Lukas Wunner <lukas@wunner.de>, Marek Szyprowski <m.szyprowski@samsung.com>
References: <20261217184021.GA2764435@bhelgaas>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261217184021.GA2764435@bhelgaas>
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
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> [+cc other P2PDMA and DMA mapping folks]

Thanks Bjorn.

> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>> narrower than the provider's BAR bus address is handed an address it cannot
>> reach, and silently truncates it.
>>
>> Return DMA_MAPPING_ERROR if the client can't support the address width
>> requested.

The general principle seems sound, however I'm not sure what the current 
expectations are WRT whether devices with significant DMA limitations 
are expected to be supported for P2P at all...

[...]
>> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
>> index 873de20a2247..942674d9c058 100644
>> --- a/include/linux/pci-p2pdma.h
>> +++ b/include/linux/pci-p2pdma.h
>> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
>>    * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
>>    *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
>>    * @provider:	P2P provider structure
>> + * @dev:	client device performing the DMA
>>    * @paddr:	physical address to map
>> + * @size:	length of the range
>>    *
>>    * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
>> + *
>> + * Such a transfer bypasses IOVA allocation and DMA address translation, so
>> + * nothing else ensures that the provider's bus address fits within the
>> + * client's DMA mask.
>> + *
>> + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
>>    */
>>   static inline dma_addr_t
>> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
>> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
>> +			phys_addr_t paddr, size_t size)
>>   {
>> -	return paddr + provider->bus_offset;
>> +	dma_addr_t addr = paddr + provider->bus_offset;
>> +
>> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
>> +					   dev->bus_dma_limit))

For PCI, bus_dma_limit almost always represents a constraint of how the 
host bridge is wired to the upstream system interconnect beyond; I don't 
believe PCI bridges are allowed to truncate addresses *within* a 
hierarchy so I wouldn't think it applies here.

Thanks,
Robin.

>> +		return DMA_MAPPING_ERROR;
>> +
>> +	return addr;
>>   }
>>   
>>   #endif /* _LINUX_PCI_P2P_H */
