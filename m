Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22807606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jA+Rp3of
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB80610ECEA;
	Wed,  9 Dec 2026 23:00:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0042811274F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:00:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE774445F7;
 Wed,  9 Dec 2026 23:00:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCCC1F00936;
 Wed,  9 Dec 2026 23:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796857207;
 bh=r75kWd+lkd0vg20ltoug90w8VV8Bh+xcdhNzPVd6WY0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jA+Rp3of7W+UOKntGHpbVaF95XSNk6FvooIcZuiOARDywsmUHTLR7x+lhujL6Qahn
 WuCvvJBwzXxgp0F8T9yh7q3Pw0c9r6H2S8Lyt5L9jOGG6f6QOc0KO+GQumhTdk8WnL
 66mPOHckcLoHPOH6ZFYHj2ZYuqj5wje2jwT4ln6zQH8EfeOUSCLIs01h53+hayf5u5
 nm185R3cSE4oXI/x1jzHOVdgfK7jVEguXpUdMoU9r7uuP9tRpc7ECysyme4VK0oUmR
 yPceSnPJsFfuVJWu2INLC4SkOVS9verezxxA84tzzJiAsDa+OCMWtP6KzezqggwoEo
 0dgkgiObFiQ5g==
Message-ID: <sashiko-outbox-259842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/14] drm/xe/debugfs: Only show the BMG G7 residency
 where the PMT telemetry has it
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209224247.164784-29-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-29-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 23:00:07 +0000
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
- [Low] drm/xe/debugfs: missing Fixes trailer for BMG G7 residency bug
--

commit 1ebdc805624ae1e41ea69b4bda5903a402b0fd06
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

> drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry ha=
s it
>
> The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
> 0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
> read, the PMT telemetry has ADM_C6_RESIDENCY instead.
>
> Leave the G7 residency out of the definition of the first two, and leave
> out of the residencies in debugfs the ones the telemetry of the device
> does not have.
>
> Behavior change: on BMG with the first or second PUNIT telemetry,
> dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
> ADM C6 residency. Nothing changes with the third one.
>
> v2 (Rodrigo+LLM):
>  - Log at debug level the residencies the telemetry does not have
>    (Karthik).
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

[Severity: Low]
This fixes a bug where dgfx_pkg_residencies reported the wrong counter as
Package G7 on the first two telemetry revisions.  Should this include:

  Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residenc=
y counter through debugfs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209224247.1647=
84-16-rodrigo.vivi@intel.com?part=3D13
