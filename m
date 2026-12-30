Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C35C606A695
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 10:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZGEXAnh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 601D310E6B1;
	Wed, 30 Dec 2026 10:27:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAE1810E6B1
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 10:27:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9580B4359B;
 Wed, 30 Dec 2026 10:27:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64EF81F000D9;
 Wed, 30 Dec 2026 10:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798626445;
 bh=dd49aNAFiFRuLl4TTPxW9QaUxoD03gBV/EtWsiFg7fc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RZGEXAnhQjkPHwXZZShHQst/7EztXed/fgzSNlTIdozaQpnHYKM9CRpk9VomUPovA
 dA4mlLOpmQlnvKqrQ+p2fzl2IORQvdz5UA105RpREyetYVzuylxeXDKx/sllf47SRq
 nNxcdG1IGedK3LQJrUrK60YltPyPsj739DO7JcIGronoyOrDqmU1GaLA3PfPepUxh/
 JT+hObqcu9JzzkfsnpYLgARtAFGu/9rT2ih+8tqaAUJJ8q1ghEmJJY+v39YJVJepvH
 Ti0vZhAt9isiyZAKC656W9H1wCVGovXokPx12sXI77Q36z139r7BQHA0+WOeuG61LE
 FErk2ruh/93ug==
Message-ID: <sashiko-outbox-292691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/xe/hwmon: Expose memory voltage
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261230102313.1730533-3-karthik.poosa@intel.com>
References: <20261230102313.1730533-1-karthik.poosa@intel.com>
 <20261230102313.1730533-3-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:27:25 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/hwmon: commit message label names contradict
  xe_hwmon_read_label()
--

commit aa8d08951e8ed705675f569212ce78e243a952be
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Expose memory voltage

This commit exposes the VCCDDRQX and VCCDDRQ memory voltages read from
PMT telemetry as hwmon in2 and in3 channels on Crescent Island.

> Expose memory voltages VCCDDRQX, VCCDDRQ, read from the PMT telemetry,
> as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.

[Severity: Low]
The commit message lists the labels as mem_vccdrqx and mem_vccdrq, whereas
xe_hwmon_read_label() and the ABI documentation expose mem_vccddrqx and
mem_vccddrq.  Should the commit message be updated to match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230102313.1730=
533-1-karthik.poosa@intel.com?part=3D2
