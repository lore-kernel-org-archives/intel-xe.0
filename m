Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50200606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKjuTUZC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1295B10E9DC;
	Mon, 21 Dec 2026 20:46:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBAD910E9DC
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:46:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A6B76605E7;
 Mon, 21 Dec 2026 20:46:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484691F000D9;
 Mon, 21 Dec 2026 20:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797885985;
 bh=6ZjBnAjkFGOIAP9GAXoVu0xlOZ0zB2rRbu6Kw94LPqM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CKjuTUZCsJU3lCoscwEpijcuPb93pVVEWuG3ouyy2yB7w9x3EYDqo4D+d9febw1kq
 opFDnFl2DJ9cWl0tMS1cIqsbdJDzj+gtC5T5nBkCZsoCE4bL4/Cw5aDtrk/V/gdefr
 0QZOnEjWU9nOP6btGw8G5fetJ3h/4IuQ5W35XlUroR8OgLmjO7p2Q7m1vt1k3K0djb
 oPvIZ6QmROe4LyNfBv2RZnoyVUJDEHm93Igjr/0lFDvndc1CU8GoqXQt4OtaGK+Gwj
 Qvq5TZAfMqnFL+zFZ8u/YAbTSBD7BUHX2dBav3ZTD2ZDckJszCLHGEfI9ZrQbgG1qK
 zyifsX5uuoWSw==
Message-ID: <sashiko-outbox-283296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/13] drm/xe/guc: Don't reply to failed relay events
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221201453.691515-12-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-12-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:46:24 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/guc: missing Fixes trailer for
  relay_process_incoming_action() fix
--

commit 2275c420074b630ee5c5191feccc961c2ddb2e57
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

[Severity: Low]
This fixes a pre-existing bug in relay_process_incoming_action() where
failed incoming relay events still triggered an HXG Failure reply.  Should
this include:

  Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IO=
V")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221201453.6915=
15-1-lukasz.laguna@intel.com?part=3D11
