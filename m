Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A6A606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 18:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrRFNXCl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B98710E4D6;
	Tue,  8 Dec 2026 18:41:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C0CE10E53A
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 18:41:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3AFC6111B;
 Tue,  8 Dec 2026 18:41:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD671F00936;
 Tue,  8 Dec 2026 18:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796755269;
 bh=v7zOu3CcU8nrHw1uRrTSb5cuT0Jlo7h/H07rppbQUpU=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=ZrRFNXClAbxpxUkR0D2EvI6luSaf/Mfc1QAzIJvr4nzBf3itkwsbjdgXUiih77B/D
 4FHx2KM1aBo19nT22VK1K9olMsGLH15oRwbIkEJJ2h0mjpmA9src2ajXpDza+9dbPJ
 wvWnDxEcer8ZXinNR0zCU9hKwX2GNFzekn//gw1EnmQR17O2UP30xQW0Q7MCybr82e
 BMJLFQtYhvpr3CIVArdnJoWn0njPrtzHooSMecq721/Ad3a8xd6YTxL30MZFDvvihG
 pWmuuacBd80zSFfYjU1WRbZpExXg8KXCcnQIhRI2diaIMSv7bfLej6q32HnqpYRhsj
 4GqKY9gP/zbgg==
Date: Tue, 8 Dec 2026 12:41:06 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Soham Purkait <soham.purkait@intel.com>
Cc: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Subject: Re: [PATCH 1/2] drm/xe/ras: Add RAS config command to downgrade AER
 uncorrectable internal error
Message-ID: <20261208184106.GA1578534@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203174452.1398280-5-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:14:51PM +0530, Soham Purkait wrote:
> From: Riana Tauro <riana.tauro@intel.com>
> 
> The driver downgrades the AER uncorrectable internal error severity of the
> upstream switch port (USP) to non-fatal, so that errors can be handled
> by the driver. This is done by writing the AER registers of the USP
> directly, which is only allowed when the OS has native control of AER.
> 
> The OS does not have native control of AER when the platform uses firmware
> first error handling or when native AER is disabled (pcie_ports=compat).
> In these cases the driver cannot program the USP AER registers, so request
> the firmware to downgrade the error instead.
> 
> The firmware provides a generic configuration command to get or set
> firmware owned RAS configuration settings. Add support for this
> configuration command and use it to request the firmware to downgrade the
> severity when the OS does not have native control of AER.
> 
> Signed-off-by: Riana Tauro <riana.tauro@intel.com>

Also, minor nit, since it looks like you're propagating work done by
Riana, I think this should have your "Signed-off-by: Soham ..." here
per
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/process/submitting-patches.rst?id=v7.3#n396
