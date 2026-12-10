Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98D1606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 17:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmWhLNnR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3E5C10ED70;
	Thu, 10 Dec 2026 17:47:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F23510ED70
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 17:47:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 86C3061218;
 Thu, 10 Dec 2026 17:47:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2421F0092B;
 Thu, 10 Dec 2026 17:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924835;
 bh=TGaf7pW+zn++x0NKX5QfOlCD4rXZZiQiKSjoO+p5HDA=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=WmWhLNnRU2Jo6vWfeklofsoTg4GOhrVil3XYiWCbvoWS0+SG2xWH54eJgh1NjPHpm
 V70yj+L9Hwu4p5AUatQmMYZ51UQSlEjlaD8PwzPlaf4dlXqkNiYMKrjUqaOsTkwFTh
 ofgwtxuXuTytFQmbm/AunHRr0tpx66sWyr+xqcClUANE4XOBjOoXJiZkzLcWGZsTr6
 WiTQJBPLs04G/GUAXwh5d9zC2EeMrLwv/GRyitOWyiWLvAnQa3BaylCTTrib0VakfK
 EOevv1i9m7kJTMi053yv0ZQDrUTVAhI9l6zZstm/s4VtFHR68o4AhLj8KKg5rQiytn
 zK+Wm5rjgfKlw==
Date: Thu, 10 Dec 2026 11:47:13 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Riana Tauro <riana.tauro@intel.com>
Cc: linux-pci@vger.kernel.org, lukas@wunner.de, dave.jiang@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 mattc@purestorage.com, sathyanarayanan.kuppuswamy@linux.intel.com,
 yurypm@arista.com, terry.bowman@amd.com,
 intel-xe@lists.freedesktop.org, raag.jadav@intel.com,
 badal.nilawar@intel.com, soham.purkait@intel.com
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
Message-ID: <20261210174713.GA1745673@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207053236.250114-2-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:02:37AM +0530, Riana Tauro wrote:
> Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
> pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
> driver could check whether the operating system owns AER.
> 
> After the rework in [1], the helper is a trivial wrapper around the
> native_aer flag of the host bridge. There is now a use case outside of
> CXL: Xe driver needs to check whether the OS owns AER before programming
> the AER registers of a device directly [2].  Requiring such drivers to
> import the CXL symbol namespace for a generic PCI check is not
> appropriate.

I'm hesitating here because I think the PCI core should provide
higher-level interfaces for whatever AER things drivers need, so it's
not clear to me that drivers should care about this.

This is related to the conversation at
https://lore.kernel.org/all/36faaa53-159f-4708-94b0-403bd4831898@intel.com/t/#u

> As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
> static inline bool function so that any driver can use it without a
> namespaced export.
> 
> [1] https://lore.kernel.org/r/6a21637111397810d75679d1ca597766f3bf5605.1790531238.git.lukas@wunner.de/
> [2] https://lore.kernel.org/intel-xe/20261203174452.1398280-5-soham.purkait@intel.com/
> 
> Suggested-by: Lukas Wunner <lukas@wunner.de>
> Signed-off-by: Riana Tauro <riana.tauro@intel.com>
> ---
>  drivers/pci/pcie/aer.c |  8 --------
>  include/linux/aer.h    | 10 ++++++++--
>  2 files changed, 8 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
> index 1973b6eba6b3..28c2abc024e9 100644
> --- a/drivers/pci/pcie/aer.c
> +++ b/drivers/pci/pcie/aer.c
> @@ -259,14 +259,6 @@ void pcie_ecrc_get_policy(char *str)
>  }
>  #endif	/* CONFIG_PCIE_ECRC */
>  
> -int pcie_aer_is_native(struct pci_dev *dev)
> -{
> -	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
> -
> -	return host->native_aer;
> -}
> -EXPORT_SYMBOL_NS_GPL(pcie_aer_is_native, "CXL");
> -
>  static int pci_enable_pcie_error_reporting(struct pci_dev *dev)
>  {
>  	int rc;
> diff --git a/include/linux/aer.h b/include/linux/aer.h
> index 043ee76b6f53..ae9c57706026 100644
> --- a/include/linux/aer.h
> +++ b/include/linux/aer.h
> @@ -9,6 +9,7 @@
>  #define _AER_H_
>  
>  #include <linux/errno.h>
> +#include <linux/pci.h>
>  #include <linux/types.h>
>  
>  #define AER_NONFATAL			0
> @@ -62,14 +63,19 @@ struct aer_capability_regs {
>  
>  #if defined(CONFIG_PCIEAER)
>  int pci_aer_clear_nonfatal_status(struct pci_dev *dev);
> -int pcie_aer_is_native(struct pci_dev *dev);
> +static inline bool pcie_aer_is_native(struct pci_dev *dev)
> +{
> +	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
> +
> +	return host->native_aer;
> +}
>  void pci_aer_unmask_internal_errors(struct pci_dev *dev);
>  #else
>  static inline int pci_aer_clear_nonfatal_status(struct pci_dev *dev)
>  {
>  	return -EINVAL;
>  }
> -static inline int pcie_aer_is_native(struct pci_dev *dev) { return 0; }
> +static inline bool pcie_aer_is_native(struct pci_dev *dev) { return false; }
>  static inline void pci_aer_unmask_internal_errors(struct pci_dev *dev) { }
>  #endif
>  
> -- 
> 2.47.1
> 
