Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3530A606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 23:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuAUKDFn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC57210E4AF;
	Mon,  7 Dec 2026 23:48:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 545A610E4AF;
 Mon,  7 Dec 2026 23:48:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C8B861247;
 Mon,  7 Dec 2026 23:48:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08FA01F00936;
 Mon,  7 Dec 2026 23:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796687326;
 bh=xqosPJ3JJBRRWCZDNGZQ5Hx7/+tdSgWPJI8McAsG2/U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LuAUKDFncgHTai8twgiZxTb7UxHHmWRv3OesV9Q81CJ5t9+I2JL/OLrxny6pT0u7z
 g251EAOZg9+NIarnM0t5WZbX1ZU9NRi1NZAOP2L2wJpDxgwp145sLvfkLtQRKMv8ii
 Rx3/l2JTG1UUl6fqhXzWL8OlWcipQDsCguky0/MBKQ7p7w6NQccbihqGxCLt5q1Arl
 lUyR8+4vz46N5WJL8pIJ3pBVngsIewK0nOKrpV+5IN0WEnk2duVP/YASyWYCNu1aFp
 2oUa9nlQfL4CbiWOD4mSLwAhLX1q8joWCzucbyNh2Kofy7jzgwZHFDC6bALXzRlkOn
 ZbwaYgFY3UzbQ==
Message-ID: <sashiko-outbox-255414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/13] drm/i915/ddi_mgr: Enable dynamic DDI
 allocation at load
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-14-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-14-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:48:45 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/ddi_mgr: commit message misstates resume and GMBUS
  changes
--

commit 7cebc27e43bd0d9bed8e51312d1d78d3d3c80b43
Author: Imre Deak <imre.deak@intel.com>

drm/i915/ddi_mgr: Enable dynamic DDI allocation at load

This commit calls intel_ddi_mgr_init() during display driver probe in
intel_display_driver_probe_nogem().

> Initialize and enable the DDI manager before GMBUS and output setup so
> legacy DDI allocations and HPD source mappings are ready when adapters
> and encoders are created. Reconfigure the DDI assignments and encoder
> mappings during system resume.

[Severity: Low]
Does this paragraph accurately describe what the patch changes?

This patch only adds the intel_ddi_mgr_init() call in
intel_display_driver_probe_nogem().  The system resume reconfiguration
via intel_ddi_mgr_resume() was already added in commit
"drm/i915/ddi_mgr: Handle DDI pool system suspend and resume".

Also, intel_gmbus_setup() does not consult display->ddi_mgr; DDI pool DDC
proxy adapters are created later during intel_setup_outputs().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D13
