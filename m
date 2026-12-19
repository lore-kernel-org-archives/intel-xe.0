Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F89606A687
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMRI9qms
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDD5D10F336;
	Sat, 19 Dec 2026 15:55:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDD2710F336
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:55:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 606096194A;
 Sat, 19 Dec 2026 15:55:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025641F000D9;
 Sat, 19 Dec 2026 15:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695724;
 bh=mW29BbKDXiI0vGft4daylNB7dru3N/YVxZ2lSveAlZM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mMRI9qmseSrPT3nxolmlYSWN3ZzPybIGBGJ8TKM0O2MwvPo6YQmHTVssUUNm284/B
 G0+C0/pNY2vPe+AzHbvhb+F5Sko6PJY43/MQnZlx1+VIPbYeCixGfQF0VI+3lP6Kln
 t7UlpR3/dH9Njio+y/I+QiDHK/we5kh6DsbdqDWyZACFhugvILEKShXwrFxNvpmgRZ
 +rPZFvawMPjN+1QhAKtuH2b1J1NekIqdahEj/S6WDGoP0Ad+FNZNKOG8FsWetEYMsw
 vli+j5Jg7UocEZVwnqFtdlHND3nR3rYjbGGNfljJYcMj25+cTtg/mKL94av7Lsr1+9
 yP6+YAUfCtcnA==
Message-ID: <sashiko-outbox-279629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/13] drm/xe/guc: Stop the relay worker on device
 teardown
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261219153903.359273-8-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-8-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:55:23 +0000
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
- [Low] drm/xe/guc: missing Fixes trailer for relay worker teardown fix
--

commit 0171f2b21523c048e5a2b24f8b64d9d73c55fe9f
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
As reported by Piotr Pi=C3=B3rkowski on v2 [1], this fixes a pre-existing
teardown use-after-free on both PF and VF paths (pf_disable_vfs() does not
flush relay->worker, and xe_guc_relay_process_guc2vf() queues incoming
host messages onto it).  Should this include:

  Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IO=
V")

[1] https://lore.kernel.org/r/20261218132501.bkpqgvvb4odip5ki@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219153903.3592=
73-1-lukasz.laguna@intel.com?part=3D7
