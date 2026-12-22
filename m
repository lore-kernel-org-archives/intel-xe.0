Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777DE606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vg2+LUam
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DB2510EAB6;
	Tue, 22 Dec 2026 18:12:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20AC710EF3B
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:12:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EE906416BC;
 Tue, 22 Dec 2026 18:12:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7731F000D9;
 Tue, 22 Dec 2026 18:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963132;
 bh=yreFMnTpsLY74YyrFg/IzK2bSnyc4LaH84YLrJPtn4I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Vg2+LUamicxGycsVmYDmUWn4oCvQHzIVHl/iwkk4ph5hh8u3W9v5bpESZdEgx9eh8
 r2SI4HOjC7j+ebiGQB8/lijlMoXBSiFil6K3mpYbD+3+pU9f6wnCTm8maQ0XZXXKFi
 ieVCWhRw3PUx3HRv6ha3oUp1/QrNx8HfJ9wbIpl1eLuiZpICKi4A4rOE9Oivw58fwY
 ARIkH4x2tMwzGB/2euCP5kTMa+iL9o1ylIPr7obfcFKdZ4nDOQNIpzDKCzTIhCR5Jb
 rel/B/64vRsshzGjS78GIwqdvI2PFJDOPe4jgguEY5Qmpv8UE5yuOwFxHs/R1jslus
 TvEk5Aeq6O6gQ==
Message-ID: <sashiko-outbox-284784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/13] drm/xe/guc: Don't reply to failed relay events
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222175933.888879-12-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-12-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:12:12 +0000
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

commit 8f0398ae986106963371f8ac9baa616d17a08712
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
> Reviewed-by: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>
> Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

[Severity: Low]
This looks like a bug fix for relay_process_incoming_action() sending error
replies to failed events.  Should this include:

  Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IO=
V")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175933.8888=
79-1-lukasz.laguna@intel.com?part=3D11
