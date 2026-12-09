Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88CF606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1QK+Op9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8378910EBE8;
	Wed,  9 Dec 2026 17:18:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C51010EBE8;
 Wed,  9 Dec 2026 17:18:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EA9E341E48;
 Wed,  9 Dec 2026 17:18:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2E251F00936;
 Wed,  9 Dec 2026 17:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796836698;
 bh=O8pA/fp2mJ7vhZ4/Ou7R5HF2aYUGtWK2lt5+3Qk/fIg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S1QK+Op9wLkcUMbBMLE00wNC5fHS20Dvjj+ET4g3/ywYqbuenf9XNXh4M02oQh2Ou
 RfqOaZoP8r11IHkFw4oMwPjGW+BsrA5OhdkUX0S5eaiyCELNHRqB7aIOg+Gp+f5sbt
 zQmNqcRTLR4d1g7AvpaSgAnxERneJocIfkaYcLGAgGWYKG3epWLk+ltL6QiD9FAhAv
 AP8n417ktMmNWJSkW9I3emGViAbTnDsyH4dIXmgBwfIHV19IfJuwBm6iMXpZzYfJ2e
 PTmmW7ud8sAryKUFDUqXJAG46tbfSkw4QUPGRajpxyJTa4D/d70mBN7jWKyPvzP3oo
 istRLIRTvLN5g==
Message-ID: <sashiko-outbox-259259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] drm/i915/dvo: reduce includes in intel_dvo_dev.h
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <6d285c8d28179a20b07c1092df584ec8fb588bbd.1796836312.git.jani.nikula@intel.com>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <6d285c8d28179a20b07c1092df584ec8fb588bbd.1796836312.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:18:18 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dvo: commit message misnames intel_display_reg_defs.h
--

commit a12e78c2de69f04e0ddd92b584e63e8ccbe4df63
Author: Jani Nikula <jani.nikula@intel.com>

drm/i915/dvo: reduce includes in intel_dvo_dev.h

This commit replaces the intel_display_reg_defs.h include in intel_dvo_dev.h
with <linux/types.h>.

> Replace intel_display_ref_defs.h with <linux/types.h>.

[Severity: Low]
Should this say intel_display_reg_defs.h instead of intel_display_ref_defs.=
h?
The diff removes intel_display_reg_defs.h, and the typo breaks git log
searches for that header.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796836312.gi=
t.jani.nikula@intel.com?part=3D5
