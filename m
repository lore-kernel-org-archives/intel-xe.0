Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A93606A680
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 16:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jv793ir/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAD5B11324B;
	Thu, 17 Dec 2026 16:56:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C754711324B
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:56:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E91E40C1B;
 Thu, 17 Dec 2026 16:56:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC361F000D9;
 Thu, 17 Dec 2026 16:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797526566;
 bh=AOuvjVVwNvmZrEWhW8pgMIwFP/cRFWqZff/cwtxGlys=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Jv793ir/OBZBQUBBttYptMkHulC1XKSlcOoi1H8OnyWyaeW0zfjDyenqw83Z8fNWl
 EOy6+c5zs+ZyrUxydeF/3NkM81FknwmIogL7/9KQRtKakWy61B8lL6YJo8xfvo251R
 jwfA5QAD5wPXcSjvpTdTcrKbiXYqHObilneZvAE+31pYr9nao6n8iGElbBsDUGnOT6
 J+e1HMTFWntY9KQU28VRiLmlKhteIc0XsoB6FSKrZBkhbgACZGK2bjGHY6MohJWj4F
 +Kz0ghdM/MJrqfsx/5h9GroaWv59mKxFUUDK3jw1huCNi+pR9l5dwqmzXzvX7j2nNy
 U7bkY9VR4vGIA==
Message-ID: <sashiko-outbox-275710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] drm/xe/guc: Stop the relay worker on device
 teardown
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217164428.4126895-7-lukasz.laguna@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-7-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:56:05 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/guc: missing Fixes trailer for relay worker teardown fix
--

commit 6fc6ef7e36785b98e921202f0223d968d97323ab
Author: Lukasz Laguna <lukasz.laguna@intel.com>

> drm/xe/guc: Stop the relay worker on device teardown
>
> Incoming relay actions are handled by the relay worker, but nothing
> stops it during the device teardown. The worker runs on the SR-IOV
> workqueue, which is only drained in fini_sriov(), one of the last drmm
> actions. A queued action may therefore be handled after other drmm
> managed resources, used by the action handlers, were already released.
>
> Add a devm action that disables the worker and releases all pending
> incoming transactions. It is registered before the CT, so it runs after
> the CT is disabled, when no new incoming actions can be queued, and
> before any drmm cleanup.
>
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>

[Severity: Low]
This looks like a bug fix for relay worker teardown, where incoming
actions can still run after drmm-managed resources are released.  Should
this include:

  Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IO=
V")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217164428.4126=
895-1-lukasz.laguna@intel.com?part=3D6
