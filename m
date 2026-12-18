Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4E4606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 21:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Agsh29LF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CC5B10EB48;
	Fri, 18 Dec 2026 21:47:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD30E10EB3D
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 21:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797630430; x=1829166430;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XNFIBjFCTCXGnDN09Vi6zHVvUuiywuLmYJl2jyAOAjg=;
 b=Agsh29LFEysNjks9OAIYhCmtFyvnUjeLUgkChfQx4lYej9YbPcOoLFLM
 oH0SJB5Qv1KX52CTdNSC45ueJx0JkyxmRB+E/16eDrtMEjVXh1fX6u0E9
 jOFICmu/8KPk+tPpfVpYJNDK/843/eL2FGlZxGmPFonzrKwHBT2nldCr7
 NB2C9HRvRuWZ0vGHgKWog9BlWfdmETOK3lEastFZLtnhKaMItLtaIc7UR
 G7nQqfmvfguVpPZZCkH9V2ze0Wg+nTgmjRVjq6DPQCTbCVA7PD2/btJDY
 zT2l3esEISXRWzkHB5N7JQSSDsdfJ93GbN77pVE9PUu05giRYewOhqDdS Q==;
X-CSE-ConnectionGUID: x0nmnWGgR+Se8otuCqncDw==
X-CSE-MsgGUID: 5EOkSpTaRaKOyqyf7Bj6EA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670396"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670396"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 13:47:05 -0800
X-CSE-ConnectionGUID: 4MLAPnJXQ8e1eU6+vMtx3g==
X-CSE-MsgGUID: ZVXdtb2jQbqPJ4Pghn2k1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18029612"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 13:47:05 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, leonro@nvidia.com, logang@deltatee.com,
 jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com,
 robin.murphy@arm.com, Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 4/4] PCI/P2PDMA: Reject bus addresses beyond the client DMA
 mask
Date: Fri, 18 Dec 2026 21:47:05 +0000
Message-ID: <20261218214701.316110-10-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
with no IOVA allocation or dma_capable() check. A client with a DMA mask
narrower than the provider's BAR bus address is handed an address it cannot
reach, and silently truncates it.

Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the address width
requested.

Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
v2:
 - Move the calculation up to pci_p2pdma_map_type() to prevent clients
   from attempting to map.
 - Drop bus_dma_limit check.
---
 drivers/pci/p2pdma.c       | 11 ++++++++++-
 include/linux/pci-p2pdma.h |  2 ++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 9e6e22542a92..a6558bbaef73 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -286,6 +286,8 @@ int pcim_p2pdma_init(struct pci_dev *pdev)
 		p2p->mem[i].owner = &pdev->dev;
 		p2p->mem[i].bus_offset =
 			pci_bus_address(pdev, i) - pci_resource_start(pdev, i);
+		p2p->mem[i].bus_end =
+			pci_resource_end(pdev, i) + p2p->mem[i].bus_offset;
 	}
 
 	ret = devm_add_action_or_reset(&pdev->dev, pci_p2pdma_release, pdev);
@@ -1149,7 +1151,14 @@ enum pci_p2pdma_map_type pci_p2pdma_map_type(struct p2pdma_provider *provider,
 	rcu_read_unlock();
 
 	if (type == PCI_P2PDMA_MAP_UNKNOWN)
-		return calc_map_type_and_dist(pdev, client, &dist, true);
+		type = calc_map_type_and_dist(pdev, client, &dist, true);
+
+	if (type == PCI_P2PDMA_MAP_BUS_ADDR &&
+	    provider->bus_end > dma_get_mask(dev)) {
+		pci_dbg(client, "cannot reach P2PDMA bus address %#llx of %s within its DMA mask\n",
+			provider->bus_end, pci_name(pdev));
+		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+	}
 
 	return type;
 }
diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
index 873de20a2247..58f2d1ce936e 100644
--- a/include/linux/pci-p2pdma.h
+++ b/include/linux/pci-p2pdma.h
@@ -22,10 +22,12 @@ struct scatterlist;
  * A p2pdma provider is a range of MMIO address space available to the CPU.
  * @owner: Device to which this provider belongs.
  * @bus_offset: Bus offset for p2p communication.
+ * @bus_end: Last bus address of the BAR backing this provider.
  */
 struct p2pdma_provider {
 	struct device *owner;
 	u64 bus_offset;
+	u64 bus_end;
 };
 
 enum pci_p2pdma_map_type {
-- 
2.43.0

