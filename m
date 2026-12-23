Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AEF606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deR/lVHH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8966F10E4F9;
	Wed, 23 Dec 2026 11:41:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 437B610E4F9
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:41:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 58BA2600B9;
 Wed, 23 Dec 2026 11:41:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B341F000D9;
 Wed, 23 Dec 2026 11:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026075;
 bh=jeNGfA+U1diko5XzWvkduNtpk6tWH307B0D5iP5T7pM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=deR/lVHHS+S6r86Ha/sQdFyN9DygIpRmDwA5OmSlro750yE1XmBlxsLTmy3PyuxHQ
 IU0PHzj3qzWnFgs9rVba3720ONHYZNhrQuxtdzXA2i6DC7A+Ix1Be3dN4BVv+BRmhJ
 Lj3cyOMQ77oS3pUB3IzlmzjOB2md8f6dSpHCoo1at2ePPEI9I0gxHDVxevLzthm7lJ
 6ZpzW575bd8em0eV7i0V9OVPoZOpU0e84R1AWr0yYxAKxvn4GS3qhAzlbY9RyfsM4J
 iL2eqSICEJ5bS8HfouPXk0CETYVM5VRgtoskVD3uDL3fIJQL5uH1GigJQuK5XrJ0Bc
 lu8M5rkKwvTvQ==
Message-ID: <sashiko-outbox-286010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/19] drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay
 action
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-36-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-36-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:41:14 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/pf: pf_process_bad_pages_query_msg() crashes on origin
  =3D=3D 0
- [Medium] drm/xe/pf: device-wide master_lock in relay worker causes HOL
  blocking
--

commit 07600be4563665e074317bcd47d95669936afb73
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action

This commit adds PF-side handling for the VF2PF_QUERY_BAD_PAGES GuC relay
action, returning a VF's recorded bad LMEM PFNs in batches on the primary GT
when VRAM page offlining is supported.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/dr=
m/xe/xe_gt_sriov_pf_service.c
> index fba2d5e1e94c8..fa3a7019de6d3 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c

[ ... ]

> @@ -356,6 +358,51 @@ static int pf_process_runtime_query_msg(struct xe_gt=
 *gt, u32 origin,
>  	return VF2PF_QUERY_RUNTIME_RESPONSE_MSG_MIN_LEN + ret * hxg_sizeof(stru=
ct reg_data);
>  }
> =20
> +/* Return: length of the response message or a negative error code on fa=
ilure. */
> +static int pf_process_bad_pages_query_msg(struct xe_gt *gt, u32 origin,
> +					  const u32 *msg, u32 msg_len, u32 *response, u32 resp_size)
> +{

[ ... ]

> +	/* without page offlining there are no bad pages to report */
> +	if (xe_device_has_vram_page_offline(xe))
> +		ret =3D xe_gt_sriov_pf_config_query_lmem_bad_pages(gt, origin, start, =
limit,
> +								 pfns, &remaining);

[Severity: Medium]
Can this trigger a NULL pointer dereference in the PF kernel if origin is 0?

xe_guc_relay_process_guc2pf() only checks the upper bound on origin, so a
non-conforming GuC event with origin =3D=3D 0 can negotiate ABI 1.1 in
xe->sriov.pf.vfs[0] and reach pf_process_bad_pages_query_msg().

xe_gt_sriov_pf_config_query_lmem_bad_pages() only warns on vfid =3D=3D 0 via
xe_gt_assert(), and xe_gt_sriov_pf_bad_pages_init() only initializes
pf_bad_pages_list() for slots 1..totalvfs.  Traversing the zero-initialized
list head at index 0 in xe_gt_sriov_pf_bad_pages_query() dereferences NULL.

[Severity: Medium]
Does taking xe_gt_sriov_pf_master_mutex() inside the relay worker cause
head-of-line blocking for other VFs on this GT?

Unlike existing relay handlers, xe_gt_sriov_pf_config_query_lmem_bad_pages()
calls xe_gt_sriov_pf_bad_pages_query(), which acquires the device-wide
xe->sriov.pf.master_lock.  That mutex is held across slow multi-VF operatio=
ns
such as xe_gt_sriov_pf_config_bulk_set_lmem().

Because relays_worker_fn() processes all VFs' relay requests on a GT serial=
ly
against RELAY_TIMEOUT_MSEC (2500 ms), blocking here stalls unrelated VFs and
can cause their relay requests to time out with -ETIME.  Protecting
bad_pages.list with a dedicated lock would avoid serializing on master_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D15
