Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EB2606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 18:25:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1710D10FD73;
	Tue,  8 Dec 2026 18:25:52 +0000 (UTC)
X-Greylist: delayed 500 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 18:25:50 UTC
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net
 [144.76.133.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC03810FD89
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 18:25:50 +0000 (UTC)
Received: from h08.hostsharing.net (h08.hostsharing.net
 [IPv6:2a01:37:1000::53df:5f1c:0])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
 client-signature ECDSA (secp384r1) client-digest SHA384)
 (Client CN "*.hostsharing.net",
 Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
 by mailout3.hostsharing.net (Postfix) with ESMTPS id DF948E98;
 Tue, 08 Dec 2026 19:17:28 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
 id 9888060B481A; Tue,  8 Dec 2026 19:17:28 +0100 (CET)
Date: Tue, 8 Dec 2026 19:17:28 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Riana Tauro <riana.tauro@intel.com>
Cc: linux-pci@vger.kernel.org, helgaas@kernel.org, dave.jiang@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 mattc@purestorage.com, sathyanarayanan.kuppuswamy@linux.intel.com,
 yurypm@arista.com, terry.bowman@amd.com,
 intel-xe@lists.freedesktop.org, raag.jadav@intel.com,
 badal.nilawar@intel.com, soham.purkait@intel.com
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
Message-ID: <axhJuHMLe_0HH_1v@wunner.de>
References: <20261207053236.250114-2-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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
> 
> As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
> static inline bool function so that any driver can use it without a
> namespaced export.

Code change itself looks fine to me, but commit message could be
a little more precise:

It refers to a pending series to explain that the xe driver needs to
modify AER registers, but more relevant than the pending series is
upstream commit 7d8c45885481.  So linking to that pending series seems
confusing.  Also, instead of references in square brackets, just
add a Link: tag at the bottom of the commit message.

How about something like the below?

-- >8 --

Commit 7d8c45885481 ("drm/xe/xe_ras: Initialize Uncorrectable AER
Registers") amended the xe driver to unmask Uncorrectable Internal Errors
in the AER Extended Capability and change their severity.

The driver should only do that if the platform has granted AER control to
the operating system (PCI Firmware r3.3 sec 4.5.1 table 4-6 bit 3).  But
the helper to check for AER control, pcie_aer_is_native(), is confined to
the CXL namespace and thus unusable by the xe driver.

Move the helper to <linux/aer.h> and turn it into a static inline.  This
is more appropriate than changing its namespace because its size has
shrunk to a two-liner with commit d1073f5e3fa3 ("PCI/AER: Move AER
capability check out of pcie_aer_is_native()").

Link: https://lore.kernel.org/r/avs1MPhrZtf7u_uB@wunner.de/
Suggested-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
