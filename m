Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA4F606A33D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 17:47:34 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C87B710E7AA;
	Mon, 14 Dec 2026 17:47:33 +0000 (UTC)
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net
 [144.76.133.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64D6510E7AA
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 17:47:32 +0000 (UTC)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
 client-signature ECDSA (secp384r1) client-digest SHA384)
 (Client CN "*.hostsharing.net",
 Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
 by mailout3.hostsharing.net (Postfix) with ESMTPS id 8BBDB1752;
 Mon, 14 Dec 2026 18:47:30 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
 id 5A10E6031921; Mon, 14 Dec 2026 18:47:30 +0100 (CET)
Date: Mon, 14 Dec 2026 18:47:30 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Riana Tauro <riana.tauro@intel.com>, linux-pci@vger.kernel.org,
 dave.jiang@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, mattc@purestorage.com,
 sathyanarayanan.kuppuswamy@linux.intel.com, yurypm@arista.com,
 terry.bowman@amd.com, intel-xe@lists.freedesktop.org,
 raag.jadav@intel.com, badal.nilawar@intel.com, soham.purkait@intel.com
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
Message-ID: <ayArsursCf0zSLRF@wunner.de>
References: <20261207053236.250114-2-riana.tauro@intel.com>
 <20261210174713.GA1745673@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210174713.GA1745673@bhelgaas>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:47:13AM -0600, Bjorn Helgaas wrote:
> On Mon, Dec 07, 2026 at 11:02:37AM +0530, Riana Tauro wrote:
> > Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
> > pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
> > driver could check whether the operating system owns AER.
> > 
> > After the rework in [1], the helper is a trivial wrapper around the
> > native_aer flag of the host bridge. There is now a use case outside of
> > CXL: Xe driver needs to check whether the OS owns AER before programming
> > the AER registers of a device directly [2].  Requiring such drivers to
> > import the CXL symbol namespace for a generic PCI check is not
> > appropriate.
> 
> I'm hesitating here because I think the PCI core should provide
> higher-level interfaces for whatever AER things drivers need, so it's
> not clear to me that drivers should care about this.

We already have pci_aer_unmask_internal_errors().  It doesn't check
ownership of the AER Extended Capability but requires the caller to do
that in advance.  Additionally, the function is only exported to the
"cxl_core" module.  To be able to use it in the xe driver, the export
needs to be extended and the AER ownership check needs to be added in
the function.

The xe driver would need a separate pci_aer_downgrade_internal_errors()
helper to change the severity to Non-Fatal.  This is done to avoid DPC
triggering on Internal Errors.  Also, when pcie_do_recovery() is called
by the AER driver, it currently allows an opt-in to a Secondary Bus Reset
on Non-Fatal Errors, but no opt-out yet on Fatal Errors.  Not all Internal
Errors require a Secondary Bus Reset, this is decided by the xe driver
in concert with the hardware and the xe driver votes for or against a
reset accordingly.

Thanks,

Lukas
