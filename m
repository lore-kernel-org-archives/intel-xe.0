Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50046606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 20:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9MhivTq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1448A10E749;
	Tue, 15 Dec 2026 20:11:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1B0010EDC2
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 20:11:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C62B6612FB;
 Tue, 15 Dec 2026 20:11:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BE31F00936;
 Tue, 15 Dec 2026 20:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797365481;
 bh=tCFECpMyy+uDFinQ87UaOVYFril1s6gWNgUkJCJ1BHQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n9MhivTqGoO02bnQcXtocvLQH3QVzU6hojIfKevscjFDY+6IBND36O+lI2oUJWgF/
 MngFxSVACzAPTLNKOXVvsbjyyWN2v2zIA4vg2EeJWXd8Mm2xNmof2xK9XtboJnBgIg
 bU8H852r7qQNoVylpa2fBkSchoFfnXEF3hPEy+Sn95hqSBQl4gi6zofzkEtlDJBTny
 6U4dw529+ScQgxTi6g0GMwsshdkzWelyk70E5R3LQobw3yUPB/Mgqix37RKz5cIYg0
 HWT052KStSwtdl/SQvrwTQySo1o4bywfdC97zlFQiV+sRV09MNqrZVG7Mhi+c0lqGS
 X5/2y+LrdGNtA==
Message-ID: <sashiko-outbox-271426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/xe: Only set up media interrupts on the primary
 GT when media exists
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261215195855.43321-5-stuart.summers@intel.com>
References: <20261215195855.43321-4-stuart.summers@intel.com>
 <20261215195855.43321-5-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 20:11:21 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: missing Fixes trailer for MEDIA_VER bug in
  xe_irq_enable_hwe()
--

commit faf46610372a055473c1670a1518fc39262c369b
Author: Stuart Summers <stuart.summers@intel.com>

> drm/xe: Only set up media interrupts on the primary GT when media exists
>
> Media can be disabled with configfs which causes the media version
> to show 0. This media version is checked when setting up the interrupts
> for platforms that integrate the media into the primary GT.
>
> Split the HECI/GSCFI (which sit on the primary GT) out and add an
> explicit non-zero media GMDID check here.
>
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

[Severity: Low]
This fixes a bug in xe_irq_enable_hwe() where a zero MEDIA_VER(xe)
satisfied MEDIA_VER(xe) < 13 on the primary GT and programmed media
interrupt registers without media present.  Should this include:

  Fixes: 3e29c149b3d8 ("drm/xe: Replace xe_gt_irq_postinstall with xe_irq_e=
nable_hwe")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215195855.4332=
1-4-stuart.summers@intel.com?part=3D1
