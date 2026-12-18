Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB083606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 09:45:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B74391127EA;
	Fri, 18 Dec 2026 09:45:20 +0000 (UTC)
X-Greylist: delayed 590 seconds by postgrey-1.36 at gabe;
 Fri, 18 Dec 2026 09:45:19 UTC
Received: from psionic.psi5.com (psionic.psi5.com [185.187.169.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C12A1127EA
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 09:45:19 +0000 (UTC)
Received: from [10.70.30.207] (222-230-65-153.east.xps.vectant.ne.jp
 [222.230.65.153])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by psionic.psi5.com (Postfix) with ESMTPSA id CD14F3F123;
 Fri, 18 Dec 2026 10:35:23 +0100 (CET)
Message-ID: <5f9b0e20-7e36-4b85-971c-14fd7cc41bb1@hogyros.de>
Date: Fri, 18 Dec 2026 18:35:19 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Stuart Summers <stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
Content-Language: en-US
From: Simon Richter <Simon.Richter@hogyros.de>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 linux-pci@vger.kernel.org, iommu@lists.linux.dev,
 linux-block@vger.kernel.org, linux-mm@kvack.org,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com,
 Matt Roper <matthew.d.roper@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 6:58 AM, Stuart Summers wrote:

> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cannot
> reach, and silently truncates it.

So, I have a weird example that is largely hypothetical (and definitely 
not a blocker) because I don't really have a 32 bit P2PDMA client in the 
same domain, but maybe still worth looking at in this context:

My machine has an address translation for CPU->PCIe like

     /
       #address-cells    2
       #size-cells       2
     /pciex@620c3c0000000/
       #address-cells    3
       #size-cells       2
       ranges            02000000 00000000 80000000
                         000620c0 00000000
                         00000000 7fff0000
     /pciex@620c3c0000000/pci@0/
       #address-cells    3
       #size-cells       2
       ranges            02000000 00000000 00000000
                         02000000 00000000 00000000
                         f0000000 00000000
     ...
     /pciex@620c3c0000000/pci@0/pci@0/pci@1/vga@0/
       reg               00030000 00000000 00000000
                         00000000 00000000

The "ranges" property is a list of (child-addr parent-addr size) tuples, 
and PCI uses an extra 32 bits to encode the BAR type and device address, 
that should explain the format.

So if I interpret this correctly, that PCIe root complex decodes the 
range from 0x620c000000000 to 0x620c07fff0000, and generates 32-bit 
(3DW) addresses on the PCI side, from 0x80000000 to 0xffff0000. The 
"pci@0" device below that then provides a 15 Exabyte identity mapping, 
and so do the other PCI bridges below, which I've omitted.

The "reg" property on the actual device appears to be somewhat garbage, 
it has the correct bus number (3), but no address or size. Presumably, 
the firmware leaves it uninitialized, and after Linux takes over, the 
device tree is not updated.

BAR0 on the VGA card is 04 00 00 80 00 00 00 00 (0x80000004), so a 
non-prefetchable 64-bit BAR at 0x80000000. My expectation would be that 
a card that supports 32-bit addressing only would be able to address 
this BAR, provided it is inside the same PCI domain.

BAR2 on the VGA card is 0c 00 00 00 04 20 06 00 (0x6200400000000c), 
which is a CPU physical address, so apparently there is also an identity 
mapping inside the root complex that is created after Linux boots.

lspci shows the expected CPU visible addresses:
         Memory at 620c000000000 (64-bit, non-prefetchable) [size=16M]
         Memory at 6200400000000 (64-bit, prefetchable) [size=16G]

> -	return paddr + provider->bus_offset;
> +	dma_addr_t addr = paddr + provider->bus_offset;
> +
> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> +					   dev->bus_dma_limit))
> +		return DMA_MAPPING_ERROR;
So in my case, "paddr + provider->bus_offset" would need to evaluate to 
0x80000000 for BAR0, and 6200400000000 for BAR2 for this test to work 
correctly, and accept BAR0 and reject BAR2.

Presumably, paddr is a CPU-side DMA address, which would be 
620c000000000 for BAR0, so provider->bus_offset would have to be 
0xfff9df4000000000. This accidentally works for BAR2, because the result 
is 0xffffff4400000000, which does not fit into 32 bits, but it still 
gives me an uneasy feeling.

Am I reading any of this wrong, or is there a horrible deep rabbithole here?

    Simon
