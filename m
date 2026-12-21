Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4ABA606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwrNX9Ty
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8608C10E8A2;
	Mon, 21 Dec 2026 20:28:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51D4A10E8A2
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:28:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6AD6560E1D;
 Mon, 21 Dec 2026 20:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEDF1F000D9;
 Mon, 21 Dec 2026 20:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797884923;
 bh=xdZ6JtB0sdYvut9M+ndUvZre2ycx/mLLqjidwiRlGfw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SwrNX9Tyg++sIRsxbHALlukqK/ACAIABaz7Gc7KlMi0OqjiXpeeJZuijiuwCfm/z5
 0wcZMCnsifANy8SLmtiWxJoEAxUyoCSVBTxRnSnHbTLgTzDDl4uoi+MGUhgRt1q9AO
 JbnYuwND/NseiEYCcm+DJj6Uk3GWj8z+0rsoHhC07KPR9pZgKtW6cdbwDWoKLVun0M
 ECLS99ZiPDxzjv0qbw0GxF4G3XjZ3pNW8jlPBVs0A98G5a1iBjgN3KmJ1row5hn2DZ
 2qK16p4DH3sY6u0mTZn6fbqCjp/oB+RHQICcjjv5nNKs+1mA7izrz6ZdAdVAp41dQf
 r3A4ms5tSiyjA==
Message-ID: <sashiko-outbox-283248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/13] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay
 action definitions
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221201453.691515-4-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-4-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:28:42 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/guc: VF2PF_QUERY_BAD_PAGES uses unsafe positional
  index pagination
--

commit 64c8856d96ea5cdab83711dc6f899d133de931b1
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay action definitions

This commit adds the VF2PF_QUERY_BAD_PAGES relay action ABI definitions
for VF/PF ABI version 1.1, allowing a VF to query bad LMEM pages within
its provisioned range.

> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu=
/drm/xe/abi/guc_relay_actions_abi.h
> index 6c28346130817..add68a281ca5f 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h

[ ... ]

> @@ -174,6 +178,89 @@
> +/**
> + * DOC: VF2PF_QUERY_BAD_PAGES

[ ... ]

> + * The VF driver may only initiate the query sequence and indicate in th=
e @START
> + * field the starting index of the next requested bad page from the list
> + * maintained by the PF driver.
> + *
> + * In the response, the PF driver will return @COUNT bad page PFNs, one =
per
> + * dword, along with the number of entries that were not included (@REMA=
INING).
> + * If @REMAINING is non-zero, the VF driver shall send another request w=
ith
> + * @START advanced by the number of already received entries.

[Severity: Medium]
As reported by Upadhyay, Tejas on v3 [1], can positional @START index
pagination skip bad pages if the PF bad-page list changes between
requests?

Unlike VF2PF_QUERY_RUNTIME, the PF's mgr->offlined_pages list is dynamic:
xe_ttm_vram_decay_gc_worker() asynchronously removes expired soft-offlined
entries via list_del().  If an entry before @START decays between two
paginated requests, subsequent entries shift down by one.

The bad page formerly at @START is then silently skipped, even if it is a
permanent hard-offlined page, leaving a faulty LMEM page unreserved in the
VF allocator.  Because this header defines the cross-version VF/PF ABI,
fixing the wire protocol after ABI 1.1 is frozen would be an ABI break.

Should the ABI either define PF snapshot stability rules across pagination
or replace @START with a stateless ascending PFN cursor?

[1] https://lore.kernel.org/r/DM3PPF4C596432856354C41B8AC2AAED3CF81592@DM3P=
PF4C5964328.namprd11.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221201453.6915=
15-1-lukasz.laguna@intel.com?part=3D3
