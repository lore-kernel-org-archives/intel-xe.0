Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AF2606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc4wg37f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B025D10F32B;
	Sat, 19 Dec 2026 15:51:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E63D10F32B
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:51:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5732341471;
 Sat, 19 Dec 2026 15:51:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 293AC1F000D9;
 Sat, 19 Dec 2026 15:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695470;
 bh=nvl8ONGK2kr2YVkskg20OY1Evur7Qr+WNMhFlytgdAo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Vc4wg37fyD3/cgUuHFVTiD2GfQ5fxCEigQG+4Nvjd1PqM5Msf5050RkvR2Sx5YPLW
 PUNMHVQH86DiuWcH+hZB92Dr+A8j96Ph088W8MVCcemG7vCMWR7xVNq2Z+beiKMLlA
 F3AqwJRHaVdjRckd9Ys9NxvQwYA0Ur72fPl9K2mdMmiDmadjf0jzPjzJXR6AE9SA9u
 kFeDWxvO00+JipCsboSET2GNB+LFdasEYslhR3QOp71jGkN0OpAnipJRE9WzNCtqaD
 wuDYI1s0GCYbtRPdQrUER/DVe2xiXxc2E+neNd1nrYosB/j6YgpPTRJrKJog0PG6l+
 O+/12/U5KRJyA==
Message-ID: <sashiko-outbox-279622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/13] drm/xe/guc: Don't reply to failed relay events
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261219153903.359273-12-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-12-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:51:09 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/guc: missing Fixes trailer for
  relay_process_incoming_action() fix
--

commit 4ffa9949759001bc06e6acb9ebd959ead25740bd
Author: Lukasz Laguna <lukasz.laguna@intel.com>

> drm/xe/guc: Don't reply to failed relay events
>
> When handling of an incoming relay action fails, an error reply is
> sent back to the sender, regardless of the action type. However, the
> HXG Failure message is only defined as a reply to a request, and an
> event doesn't involve any confirmation. The sender doesn't keep track
> of sent events, so it fails to match the error reply to any pending
> transaction and reports a G2H processing failure.
>
> Don't send the error reply if the failed action is an event.
>
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>

[Severity: Low]
This fixes a bug in relay_process_incoming_action() where failed incoming
events triggered an error reply.  Should this include:

  Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IO=
V")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219153903.3592=
73-1-lukasz.laguna@intel.com?part=3D11
