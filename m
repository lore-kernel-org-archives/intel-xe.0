Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E415606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 09:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjS+JkVT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1100110E260;
	Tue, 15 Dec 2026 09:12:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52F0A10E260
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 09:12:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A623A618EC;
 Tue, 15 Dec 2026 09:12:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC9C1F0156A;
 Tue, 15 Dec 2026 09:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797325923;
 bh=01uwvkT/3LpaOBziQTCgkGkXVgzq/scC3w1S2emgluQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BjS+JkVTs6nyt9JE3dCTGp+xTJ3aes3G0vmPY74gUG0GdIVhth8iND7VKTsrF0Wsw
 DFaMiBqMJ+iABjXkwHyYhCWEoCxw2b/dAXToaNmAeCyA9k3hkwwZFGnjcWNmP6CXnz
 j1j6XK7HciEvFlkavGA7DcAFDbwnxSShitE+3dsSE5j6Bfuu8du7p37yW2u+WyvRHF
 aVKqXX0Cvo0JrQ5W4s5Ej6wBEnf6HDO5lvKnwdECY6tuUkOgyWbHp9VeRUU7pxCH7k
 Hsi69aKll9haScOWJIR4aJeRtftoe57gdJ2MA8hE3y04eISN1plALrf8rOuRd3WO2N
 jVsw40A3Zq1SA==
Message-ID: <sashiko-outbox-270279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] drm/xe/ras: Improve error log messages
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215090625.2578950-2-mallesh.koujalagi@intel.com>
References: <20261215090625.2578950-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:12:02 +0000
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/ras: commit message inaccurately claims SoC raw value is
  newly logged
--

commit eb1bd0ceb96b957a041e094eb5952b782cad9e7f
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/ras: Improve error log messages

This commit updates the default RAS error log messages in
handle_soc_internal_errors() and handle_device_memory_errors(), removing
"Unknown" from both and adding info->category to the device memory log.

> Replace generic "Unknown error" messages with more useful error
> information for SoC internal and device memory errors.
>
> Log the raw error value for SoC errors and the error category for
> device memory errors to help with debugging.

[Severity: Low]
Is the commit message accurate about logging the raw error value for SoC
errors?  handle_soc_internal_errors() already logs raw_source before this
patch, so the change there only removes "Unknown" from the format string
without adding new error information.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215090625.2578=
950-2-mallesh.koujalagi@intel.com?part=3D1
