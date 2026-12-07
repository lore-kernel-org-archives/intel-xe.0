Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF4F606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMedUH3Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C78E310F252;
	Mon,  7 Dec 2026 11:10:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 329E910E515
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:09:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C96B61252;
 Mon,  7 Dec 2026 11:09:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404701F0093B;
 Mon,  7 Dec 2026 11:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796641796;
 bh=vvwL7/o7XMQBqZI7ONQVD16PA60VkbjwNhBLVK9Kxio=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SMedUH3ZehTXd4FUSrmOLbDZGo5/4scRMhVOdjb6RrKT67MbmIyjiE78caW+EVXiP
 tXr++j4Wx0No7z7dZBTo+KlOOAd/QaPE07WlT0vXYxwOlBTCO5b3YazLmujWpD8IWX
 RQWNWyBdZRpl35P1F+KdNTLlOJp6S0GaTSrGxLJ9VaUmF1EytmiKit970w5imsm5Do
 KFQOKvUU3cnts1PuNEuhQ7cV2Gr7Acrs6bdCU/tZ1P0z5z7UWMpnrzlRFZE9yf+QgA
 0SwSQxuPkHI9PdNGhHHIb/9VD5K4WlNhaa4lrNmkd+f7q3IO/z0+8kHGe/eN/Etp5y
 RGUqjBsHcgqxg==
Message-ID: <sashiko-outbox-253864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 10/12] drm/xe/pf: Import VGPU profiles using debugfs
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207104626.649886-11-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
 <20261207104626.649886-11-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:09:55 +0000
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
- [Medium] drm/xe/pf: failed open() with O_TRUNC deletes all VGPU
  profiles on release
- [Medium] drm/xe/pf: write errors in profiles_import do not abort
  pending replace/import
--

commit 757b3ec964e121a479c88aee13a107ef6f7ced05
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Import VGPU profiles using debugfs

This commit adds a write-only debugfs file profiles_import for SR-IOV PFs to
collect VGPU profile blobs across writes and import or replace them when the
last file descriptor is closed.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/x=
e/xe_sriov_pf_debugfs.c
> index e9a295e6e85a3..1d59b5826b0ea 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c

[ ... ]

> +static ssize_t pf_profiles_import_write_locked(struct profiles_import *p=
i, loff_t *pos,
> +					       const char __user *buf, size_t count)
> +{
> +	ssize_t ret;
> +
> +	lockdep_assert_held(&pi->lock);
> +
> +	/* only append */
> +	if (*pos !=3D pi->used)
> +		return -EINVAL;
> +
> +	if (*pos + count > XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE)
> +		return -EFBIG;
> +
> +	if (pi->used + count > pi->size) {
> +		size_t size =3D min_t(size_t, round_up(pi->used + count, SZ_4K),
> +				    XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE);
> +		u8 *blob;
> +
> +		blob =3D kvrealloc(pi->blob, size, GFP_KERNEL | __GFP_ZERO);
> +		if (!blob)
> +			return -ENOMEM;
> +
> +		pi->blob =3D blob;
> +		pi->size =3D size;
> +	}
> +
> +	ret =3D simple_write_to_buffer(pi->blob, pi->size, pos, buf, count);
> +	if (ret < 0)
> +		return ret;
> +	pi->used +=3D ret;
> +
> +	return ret;
> +}

[Severity: Medium]
Can a failed write() leave a pending replace or partial blob that close()
still commits?

When pf_profiles_import_write_locked() fails with -EFBIG (such as "cat
oversized.bin > profiles_import" on a file larger than 64 KiB), nothing
records the error or clears pi->replace.

When userspace closes the fd, profiles_import_flush() runs
pf_profiles_import_pending() with pi->replace true and pi->used =3D=3D 0,
silently deleting all existing VGPU profiles and returning 0.

If an earlier write succeeded before a later write failed, close() commits
that truncated prefix instead.  Recording a sticky write error in struct
profiles_import and aborting the pending import in
pf_profiles_import_pending() would avoid both outcomes.

[ ... ]

> +static int profiles_import_release(struct inode *inode, struct file *fil=
e)
> +{
> +	struct profiles_import *pi =3D file->private_data;
> +
> +	/* in case the last flush was skipped due to a transient file reference=
 */
> +	pf_profiles_import_pending(file);
> +
> +	mutex_destroy(&pi->lock);
> +	kvfree(pi->blob);
> +	kfree(pi);
> +	return 0;
> +}

[Severity: Medium]
Does profiles_import_release() delete all VGPU profiles if open() fails
after profiles_import_open() succeeds?

In do_dentry_open(), FMODE_OPENED is set once profiles_import_open() returns
0 (with pi->replace set for O_TRUNC).  If a later check fails, such as
O_DIRECT rejection in do_dentry_open() or an LSM denial in do_open(),
path_openat() calls fput_close() -> __fput() -> profiles_import_release().

Because profiles_import_release() unconditionally calls
pf_profiles_import_pending(), it runs xe_sriov_pf_profiles_replace() with a
zero-length blob and wipes all available VGPU profiles even though open()
failed without ever returning an fd.

Skipping pf_profiles_import_pending() in profiles_import_release() unless
profiles_import_flush() was entered would prevent a failed open() from
modifying profiles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104626.6498=
86-1-piotr.piorkowski@intel.com?part=3D10
