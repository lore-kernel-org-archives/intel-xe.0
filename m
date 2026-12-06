Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0423606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwYHk6l8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A6A110E928;
	Sun,  6 Dec 2026 10:41:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94CCF10E8F4
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:41:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 605FA44E01;
 Sun,  6 Dec 2026 10:41:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313B31F0092B;
 Sun,  6 Dec 2026 10:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796553691;
 bh=pJCB/GV2jC27sPNWMKOTbx1QfiuXXcbVStsu9B6L960=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DwYHk6l85dWz3BB3EGhH/VqgnqURRoYq+k8LltdeIKgOZGBjS+RD6UCcLugebFBur
 cyShac4N87s73qeaYjJu5MvCbknmiKEQp4lx7SwfKSZUlPfZv8u82zCko3PYlz0YAR
 AiXbX8M+ewGQDqSO/5hsHrfkNpMC854PkSxwtREWXFrYdPMlVYNr3SEYftzRHZW+O0
 T9KNPHftZwHazoXeJvmpDG6vIMRtIBVM7TytQRthoW01bCl24jSs63i3SZ/tZzz25X
 gFfYJrq7pFKrQdCcAqx67Uiq6oIFVSCTwoTX87xigYszFg+an9n3tGl1awAUzM6xge
 ha8qt/p09UF/g==
Message-ID: <sashiko-outbox-252366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 1/6] drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action
 definitions
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261206102648.274371-9-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-9-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:41:30 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe/abi: missing Signed-off-by trailer in commit message
- [Medium] drm/xe/abi: unspecified VF_PFN page size in
  VF2PF_QUERY_BAD_PAGES
- [Low] drm/xe/abi: empty commit message body lacks ABI rationale
- [Low] drm/xe/abi: omit ABI version 1.1 note in DOC:
  VF2PF_QUERY_BAD_PAGES
--

commit 323376a2b1528b7dab034a672d5c495234e9c0fc
Author: Lukasz Laguna <lukasz.laguna@intel.com>

> drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action definitions

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by the
Developer's Certificate of Origin before it can be merged.

[Severity: Low]
Could the commit message include a brief body explaining why
VF2PF_QUERY_BAD_PAGES is being added and which VF/PF ABI version exposes
it?  Right now it only has a subject line.

> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu=
/drm/xe/abi/guc_relay_actions_abi.h
> index 6c28346130817..b7e9ea588d709 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -174,6 +174,87 @@

[ ... ]

> + * the LMEM range provisioned to the VF, reports them as 0-based page of=
fsets
> + * @VF_PFN within that range, so the VF driver can avoid allocating thos=
e pages.

[Severity: Medium]
Should this specify a fixed page size in bytes for VF_PFN (for example,
4 KiB)?

GuC Relay is a cross-OS wire ABI, and Xe mixes 4 KiB XE_PAGE_SIZE in
handle_page_offline() with host PAGE_SIZE in vram_bad_pages_show().  If
PF and VF drivers disagree on the granularity, the VF will compute wrong
LMEM offsets, retiring healthy pages and leaving faulty ones allocatable.

[ ... ]

> + * The VF driver can use @LIMIT field to limit number of returned entrie=
s.
> + * If @LIMIT is unset then PF decides about number of returned entries.
> + *
> + *  +---+-------+-------------------------------------------------------=
-------+

[Severity: Low]
Should DOC: VF2PF_QUERY_BAD_PAGES also state "This message definition is
supported from ABI version 1.1." before the message layout table?

DOC: VF2PF_QUERY_RUNTIME and the sibling 1.1 actions added later in the
series include that version line, and commit "drm/xe/pf: Handle
VF2PF_QUERY_BAD_PAGES relay action" enforces ABI 1.1 in
pf_process_bad_pages_query_msg().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206102648.2743=
71-8-tejas.upadhyay@intel.com?part=3D1
