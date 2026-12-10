Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBEF606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 05:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEegR6qd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DAAF10E14E;
	Thu, 10 Dec 2026 05:05:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 923B310E14E
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 05:05:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D864860F6B;
 Thu, 10 Dec 2026 05:05:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF4E1F00936;
 Thu, 10 Dec 2026 05:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796879140;
 bh=j+//iMlrRwLGz/umjwryM5SMtsqWxCECZTKgqYyUf+E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LEegR6qdOSEygsRxWkJBScabcivhGlvMIniY2Xgb3c+c3eapLeQklpmCO+qHL8tqS
 ID9nmhFmCJvtIbBf7hJwg/jDJ4uS0iwdVrdR+JZUEOqJcGIXUPKHAD34pfh7qYJEVQ
 LD8DSkVlXw0Et2qXGG0EIWGAQHMJ1hCk0N+nVbNJRUJzHxBGl0rzdoTRDJYPnzMbbN
 L3+l8aSJSaBWoZiYI3Z1rq8uF1yxIgg4zCYMmrUSoEUbWvdJNed1TjPN+f+Ow7lasm
 bc0vdzsDAt/wkPpZz4gXTQToKG2XvKTdrLhyeciWms33SRaewCSres+p/1/gHfrzKU
 YTjlltY7eWkZg==
Message-ID: <sashiko-outbox-260219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe: Expose realtime exec queue priority to user space
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210045107.556129-1-matthew.brost@intel.com>
References: <20261210045107.556129-1-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 05:05:40 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: GuC blitter page-fault deadlock on pre-NVL USM realtime
  copy queues
--

commit 43ad6c9f16d4d8f91e0574590f4b28cfe8e96b61
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Expose realtime exec queue priority to user space

This commit renames XE_EXEC_QUEUE_PRIORITY_KERNEL to
XE_EXEC_QUEUE_PRIORITY_REALTIME and permits CAP_SYS_NICE callers to
assign it to user exec queues.

> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_e=
xec_queue.c
> index b1a8ef66ea474..5fdf560019794 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c

[ ... ]

> @@ -784,19 +784,19 @@ struct xe_exec_queue *xe_exec_queue_lookup(struct x=
e_file *xef, u32 id)
>   *
>   * Returns the maximum priority level that can be assigned to an exec qu=
eues.
>   *
> - * Return: Maximum priority level (HIGH if CAP_SYS_NICE, NORMAL otherwis=
e)
> + * Return: Maximum priority level (REALTIME if CAP_SYS_NICE, NORMAL othe=
rwise)
>   */
>  enum xe_exec_queue_priority
>  xe_exec_queue_device_get_max_priority(struct xe_device *xe)
>  {
> -	return capable(CAP_SYS_NICE) ? XE_EXEC_QUEUE_PRIORITY_HIGH :
> +	return capable(CAP_SYS_NICE) ? XE_EXEC_QUEUE_PRIORITY_REALTIME :
>  				       XE_EXEC_QUEUE_PRIORITY_NORMAL;
>  }
> =20
>  static int exec_queue_set_priority(struct xe_device *xe, struct xe_exec_=
queue *q,
>  				   u64 value)
>  {
> -	if (XE_IOCTL_DBG(xe, value > XE_EXEC_QUEUE_PRIORITY_HIGH))
> +	if (XE_IOCTL_DBG(xe, value > XE_EXEC_QUEUE_PRIORITY_REALTIME))
>  		return -EINVAL;
> =20
>  	if (XE_IOCTL_DBG(xe, value > xe_exec_queue_device_get_max_priority(xe)))

[Severity: High]
Can exposing XE_EXEC_QUEUE_PRIORITY_REALTIME to user copy queues reintroduce
the GuC blitter page-fault deadlock on pre-NovaLake-S USM platforms?

xe_hwe_to_guc_class() only maps the reserved USM paging engine to
GUC_PAGING_CLASS when xe_guc_has_paging_engine() is true (XE_NOVALAKE_S+
with GuC >=3D 70.69.0).  On earlier USM platforms (such as LNL, BMG, PTL,
and PVC), tile->migrate->q still shares GUC_BLITTER_CLASS with user copies.

As noted in b4eecedc75c1 ("drm/xe: Fix potential deadlock handling page
faults"), GuC halts a class priority queue when its head cannot run.  A
CAP_SYS_NICE user copy queue at GUC_CLIENT_PRIORITY_KMD_HIGH shares that
queue with tile->migrate->q, so faulting copy jobs can stall fault handling.

Should XE_EXEC_QUEUE_PRIORITY_REALTIME be gated on xe_guc_has_paging_engine=
()
or !xe->info.has_usm?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210045107.5561=
29-1-matthew.brost@intel.com?part=3D1
