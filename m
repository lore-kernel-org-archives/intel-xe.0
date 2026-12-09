Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F545606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:49:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 131A81120B8;
	Wed,  9 Dec 2026 09:49:10 +0000 (UTC)
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net
 [144.76.133.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEF7D10E2FA
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 09:49:08 +0000 (UTC)
Received: from h08.hostsharing.net (h08.hostsharing.net
 [IPv6:2a01:37:1000::53df:5f1c:0])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
 client-signature ECDSA (secp384r1) client-digest SHA384)
 (Client CN "*.hostsharing.net",
 Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
 by mailout3.hostsharing.net (Postfix) with ESMTPS id 395515FC;
 Wed, 09 Dec 2026 10:49:07 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
 id 11F28600E53A; Wed,  9 Dec 2026 10:49:07 +0100 (CET)
Date: Wed, 9 Dec 2026 10:49:07 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Soham Purkait <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org,
 riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, rodrigo.vivi@intel.com
Subject: Re: [PATCH 1/2] drm/xe/ras: Add RAS config command to downgrade AER
 uncorrectable internal error
Message-ID: <axkkE9NJwX_r0glA@wunner.de>
References: <20261203174452.1398280-5-soham.purkait@intel.com>
 <20261208181821.GA1574150@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208181821.GA1574150@bhelgaas>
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

On Tue, Dec 08, 2026 at 12:18:21PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 03, 2026 at 11:14:51PM +0530, Soham Purkait wrote:
> > The OS does not have native control of AER when the platform uses firmware
> > first error handling or when native AER is disabled (pcie_ports=compat).
> > In these cases the driver cannot program the USP AER registers, so request
> > the firmware to downgrade the error instead.
> 
> IIUC the first "firmware" refers to platform firmware (doing
> firmware-first error handling), while the second "firmware" refers to
> something on the GPU itself, which is a little bit confusing.

Right, the commit message should use terms like "platform firmware"
and "GPU firmware" to avoid ambiguity.

> In the "!pcie_aer_is_native()" case (e.g., firmware-first handling),
> does XE_SYSCTRL_CMD_RAS_CONFIG change the architected AER
> PCI_ERR_UNCOR_SEVER and PCI_ERR_UNCOR_MASK registers internally?  If
> we read them later with lspci, do we see them changed?  If so, it
> sounds like this breaks the _OSC-based BIOS expectation that it should
> be able to see and log all errors.

Platform firmware does see and log all errors, it's just that
Uncorrectable Internal Errors will have Non-Fatal severity
instead of Fatal (the default per spec).

PCI Firmware Spec r3.3 sec 4.5.1 table 4-6 bit 3 says:

   "If control of this feature was requested and denied or was not
    requested, firmware returns this bit set to 0, and the operating
    system must not modify the Advanced Error Reporting Capability
    or the other error enable/status bits listed above."

Since the spec singles out the "operating system" as not being allowed
to modify the AER Extended Capability, a modification by device firmware
would seem fine.

But perhaps one could argue that changing the severity is not compliant
with PCIe r7.1 sec 7.8.4.4, which says the severity defaults to Fatal.

Thanks,

Lukas
