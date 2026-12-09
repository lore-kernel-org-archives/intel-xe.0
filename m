Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC7E606A685
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 20:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9RJ9sv1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ECFA10E068;
	Wed,  9 Dec 2026 20:34:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60ACD10E068
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 20:34:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0698145306;
 Wed,  9 Dec 2026 20:34:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF071F00A18;
 Wed,  9 Dec 2026 20:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796848465;
 bh=GFDxp9P/TFssJ+682/dNz7Gu7MnQVbuWjZObybQ5FvI=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=Q9RJ9sv1FIfqC8Vu75uOVWL/TztVU2BFVBUVrWHwT+cZLidM+Sk7zLC114Ppb0f3u
 bMGpEXUo/CF4rkkFoi+pCduJ+dGTtcXbdF1n9y7cRbvGX3FHhEwjOgpU3V7/fn14cm
 8If8I0arHdn/WXh8XNcz2zqjuNhWzN7NALwp/oUrB6/UNpfq8m5TFl3LCpFct+1gZU
 8YgfQnHz/c2t+oA5oKtp/nDcN53howKxoV3Q+7GgNBQMOTrOYiTk65sc6b/50VoJr8
 gV5/453Q16hAQrauRLwU1TYkHVum9/9oMoR6Yl0AsYYmpo7qfH3KLNt9DqFA0uo1vy
 FTlWqEQcGsfQg==
Date: Wed, 9 Dec 2026 14:34:24 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
Cc: Soham Purkait <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org,
 riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, rodrigo.vivi@intel.com
Subject: Re: [PATCH 1/2] drm/xe/ras: Add RAS config command to downgrade AER
 uncorrectable internal error
Message-ID: <20261209203424.GA1667725@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axkkE9NJwX_r0glA@wunner.de>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:49:07AM +0100, Lukas Wunner wrote:
> On Tue, Dec 08, 2026 at 12:18:21PM -0600, Bjorn Helgaas wrote:
> > On Thu, Dec 03, 2026 at 11:14:51PM +0530, Soham Purkait wrote:
> > > The OS does not have native control of AER when the platform
> > > uses firmware first error handling or when native AER is
> > > disabled (pcie_ports=compat).  In these cases the driver cannot
> > > program the USP AER registers, so request the firmware to
> > > downgrade the error instead.
> ...

> > In the "!pcie_aer_is_native()" case (e.g., firmware-first
> > handling), does XE_SYSCTRL_CMD_RAS_CONFIG change the architected
> > AER PCI_ERR_UNCOR_SEVER and PCI_ERR_UNCOR_MASK registers
> > internally?  If we read them later with lspci, do we see them
> > changed?  If so, it sounds like this breaks the _OSC-based BIOS
> > expectation that it should be able to see and log all errors.
> 
> Platform firmware does see and log all errors, it's just that
> Uncorrectable Internal Errors will have Non-Fatal severity instead
> of Fatal (the default per spec).
> 
> PCI Firmware Spec r3.3 sec 4.5.1 table 4-6 bit 3 says:
> 
>    "If control of this feature was requested and denied or was not
>     requested, firmware returns this bit set to 0, and the operating
>     system must not modify the Advanced Error Reporting Capability
>     or the other error enable/status bits listed above."
> 
> Since the spec singles out the "operating system" as not being
> allowed to modify the AER Extended Capability, a modification by
> device firmware would seem fine.
> 
> But perhaps one could argue that changing the severity is not
> compliant with PCIe r7.1 sec 7.8.4.4, which says the severity
> defaults to Fatal.

The PCIe spec default is for Uncorrectable Internal Errors to be
masked, in which case those errors wouldn't be recorded or reported at
all, so the fact that 7d8c45885481 ("drm/xe/xe_ras: Initialize
Uncorrectable AER Registers") *unmasked* them suggests that we must
need those ERR_NONFATAL Messages, maybe to get to the
xe_ras_process_errors() when the PCI core AER recovery calls
xe_pci_error_mmio_enabled()?

It would be nicer if internal errors could be reported via a device
interrupt like SYSCTRL_IRQ, but maybe the hardware only supports
reporting via ERR_* Messages.

*This* patch uses ras_config() when the OS doesn't own AER.  Could we
just use ras_config() unconditionally, regardless of who owns AER?
