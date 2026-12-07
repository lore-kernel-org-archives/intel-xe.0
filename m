Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DA5606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 13:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJSlsX7w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0DC110E657;
	Mon,  7 Dec 2026 13:13:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5554F10E657
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 13:13:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 77CCE60D52;
 Mon,  7 Dec 2026 13:13:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8661F00936;
 Mon,  7 Dec 2026 13:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796649183;
 bh=CwqP4b+lntSJh9Hh5KvlsoYNYSPWDJj67H6bkEefUH8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EJSlsX7wSIZsl0IcSXZHjrevpU1BB8BepM1maDcqdwtM2Xaz9fQAh1t4lccip4LdA
 L4SHnblCy8NKS7HxT5+ctnGQbuiR/WUyz7CrbdkJH1AolQLvL2xE2oHdN4f0BSW8dd
 6+vxTvZwLeHVrXmOenwS/J/eqgOuzcoTMb/IEsyjbzPwhZEopEfungI13ZV+bXeiKF
 rNpLLaIpPlZ2Ul2/89B5bL0SZlW4G5sbqi50m2RMDS+zQFmXE+zRr9ppz49SpzwMZn
 b74zH9So+hdthh8SjnkXApU12KAKmZN16jVQgtJrvbcvJm7dsdTkZmQIJWtRtSaoYQ
 e7qRCCCpYjEew==
Message-ID: <sashiko-outbox-254107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/xe/ras: Report page offline list is full at
 probe
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261207121550.2274185-6-soham.purkait@intel.com>
References: <20261207121550.2274185-4-soham.purkait@intel.com>
 <20261207121550.2274185-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:13:02 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe/ras: full-list check in process_offline_pages() bypassed
  on errors
- [Low] drm/xe: process_offline_pages() ignores disabled vram page
  offline policy
--

commit 4c98f966621656495716ea9fd1c09ab175983c59
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Report page offline list is full at probe

This commit logs an error message during probe in process_offline_pages()
when the firmware's permanently offlined page list has reached
state->max_pages.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 629c2be23928b..ee95b69d3ecef 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -473,6 +473,9 @@ static void process_offline_pages(struct xe_device *x=
e, u32 cmd, void *req, size
>  			return;
>  		}
>  	} while (common->additional_data);
> +
> +	if (list_req && state->max_pages && total_pages >=3D state->max_pages)
> +		xe_err(xe, "[RAS]: page offline list is full\n");
>  }

[Severity: Low]
Can this full-list report be bypassed on a subsequent-chunk error or an
empty first response?

Both state->max_pages and common->total_pages are available on the first
mailbox response.  Because the check runs after the loop, an early return
on a later chunk (such as xe_sysctrl_send_command() failing) exits before
logging that the list is full.

A first response with common->pages_returned =3D=3D 0 also breaks out before
total_pages is assigned, leaving total_pages at 0 and skipping the
message.

Checking once on the first response after state->max_pages and total_pages
are populated avoids both bypasses while still processing all chunks.

[Severity: Low]
As reported by Rodrigo Vivi on v3 [1], should this check also be gated on
xe_ras_get_enable_vram_page_offline(xe)?

xe_ras_init() populates state->enable_vram_page_offline from configfs
before calling get_offline_list().  When page offlining is disabled,
handle_page_offline() sends XE_RAS_PAGE_ACTION_REMOVE instead of offlining
new pages, so this probe xe_err() logs spurious error noise.

[1] https://lore.kernel.org/r/axGGRY3qxNzwtLmz@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121550.2274=
185-4-soham.purkait@intel.com?part=3D2
