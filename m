Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A6A606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R82vtjn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26075112758;
	Wed,  9 Dec 2026 23:00:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3894510E8D5
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:00:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78750612A1;
 Wed,  9 Dec 2026 23:00:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186421F00936;
 Wed,  9 Dec 2026 23:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796857223;
 bh=4RZY/6GKujsS8YrwMBl0Ed2l03KeQjBfzJ5SFiTVN5A=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=R82vtjn8iDGkh0KlZurlMUDFSv5KreHefyBc+msY4KfInYQEZQ36mp7nH2OZaoftH
 +QJ078GmTohzMV6CAFJ5+Jo2bdMJzAWrr1ygU9LrlXKOHL018iUMLat3MeBEnZXLlQ
 hrIuHhAWvoVV+48LhRXLjohbtb0bhs/B7eLeHpvG0mz0Slb+F1V/ByK7uURULqIvZ/
 6Sr92Ng7/4b0KOrz1aBbjlWSIIyaVXEtSzu272h7P89PRBYj3jL3pwJnx0QJvRsRTK
 DcBIq8eHXqXYlXYP3ql71mktZaJtA9ZQ16p65KvKhpt81iQ0LXBAGkzp18PQWn3TQM
 mfnBXDIQdXL2A==
Message-ID: <sashiko-outbox-259843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/14] drm/xe/debugfs: Read the CRI residencies at
 their offsets
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-30-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-30-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 23:00:22 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: missing Fixes trailer for CRI residency PMT offset fix
--

commit fb684b55de7a0a43453952105f29199b0cd742b6
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

> drm/xe/debugfs: Read the CRI residencies at their offsets
>
> The package and PCIe link residencies are read at the BMG offsets on CRI
> too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
> at other offsets, and most of the BMG ones are past its end.
>
> Define the CRI residencies at their offsets in the CRI PUNIT telemetry.
>
> Behavior change: on CRI, dgfx_pkg_residencies and
> dgfx_pcie_link_residencies show the residencies, instead of what was read
> at the BMG offsets. Nothing changes on BMG.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

[Severity: Low]
This fixes a bug introduced when 8b32e21280b6 ("drm/xe/vsec: Refactor
platform check") enabled debugfs_residencies for XE_CRESCENTISLAND in
xe_debugfs_register() while the residency readers still used BMG offsets.
Should this include:

  Fixes: 8b32e21280b6 ("drm/xe/vsec: Refactor platform check")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D14
