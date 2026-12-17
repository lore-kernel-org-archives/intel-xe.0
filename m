Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9BF606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 20:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=fySoEOsn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53ECE10E714;
	Thu, 17 Dec 2026 20:57:56 +0000 (UTC)
X-Greylist: delayed 1770 seconds by postgrey-1.36 at gabe;
 Thu, 17 Dec 2026 20:57:50 UTC
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50A781133CD
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 20:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
 MIME-Version:Date:Message-ID:content-disposition;
 bh=7Cng5tSGJwXpUZcg0p8Pa+Je1gJfoIj+KPNhGGsZDgk=; b=fySoEOsnx7pYUdVFHlBWHRVErq
 CXfXAazo8pK6OaSWoUk18IYUz1CCbumMWAcXdwmjTgUgqbMhgIT19rp4MdqL7YLsServMzq0tU+Lc
 66Hi0dUYLndtDL/suXXJChcm3UKRmZJgznp+jjs9KO78duo3i29hgZ1JcoqaEyzYM9YXTYykpmYbu
 7H9mxbCNxCcL5U4Vmr0cvZesmEI1rhwvX4MDz1s5t788s4ZhPVXKrQSAYi6KcLUqxrRK+11Fu8o/q
 earbxptZe2754i82hddvV2adxWNJaz7+v7UN1LO++tWvPUCLTt0Y6X7p6xLGfOlz1Y6dj1vrTt/24
 nFhnm6zw==;
Received: from [104.157.31.28] (helo=[192.168.1.251])
 by ale.deltatee.com with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <logang@deltatee.com>) id 1xeI5J-00000002pDd-0qwH;
 Thu, 17 Dec 2026 14:28:18 -0600
Message-ID: <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
Date: Thu, 17 Dec 2026 14:27:50 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bjorn Helgaas <helgaas@kernel.org>,
 Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>
References: <20261217184021.GA2764435@bhelgaas>
From: Logan Gunthorpe <logang@deltatee.com>
Content-Language: en-CA
In-Reply-To: <20261217184021.GA2764435@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 104.157.31.28
X-SA-Exim-Rcpt-To: helgaas@kernel.org, stuart.summers@intel.com,
 intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, leonro@nvidia.com, jgg@ziepe.ca, lukas@wunner.de,
 m.szyprowski@samsung.com, robin.murphy@arm.com
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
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



On 2026-12-17 12:40 p.m., Bjorn Helgaas wrote:
> [+cc other P2PDMA and DMA mapping folks]
> 
> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>> narrower than the provider's BAR bus address is handed an address it cannot
>> reach, and silently truncates it.
>>
>> Return DMA_MAPPING_ERROR if the client can't support the address width
>> requested.
>>
>> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

I think the changes make sense to me. I have one minor nit below:

>> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
>> +			dma_addr_t bus_addr;
>> +
>> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
>> +							   dev, sg_phys(s),
>> +							   s->length);
>> +			if (bus_addr == DMA_MAPPING_ERROR) {
>> +				ret = -EREMOTEIO;
>> +				goto out_restore_sg;
>> +			}
>> +

I'd personally prefer if bus_addr was declared above the switch instead
of inside the case. Really, I try to avoid declarations inside
functions, to help reduce complexity, but this function has a lot of
variables declared all over the place already so maybe others disagree
with me on that. Still, not adding to the problem here may be worth it.

Thanks,

Logan
