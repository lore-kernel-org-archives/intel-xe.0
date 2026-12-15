Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263C1606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 11:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOqV41Ic
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 620A910FDDE;
	Tue, 15 Dec 2026 11:44:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE13710E45A;
 Tue, 15 Dec 2026 11:43:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DD5E260E00;
 Tue, 15 Dec 2026 11:43:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791091F00936;
 Tue, 15 Dec 2026 11:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797335038;
 bh=Vrw/kZhXYQ/57WOSuHQeg5VnIwc6ROotW+EIKuXapg0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AOqV41IcRuDZpOtJ/a8JzBQ61uBX18CVhqWo0nfj1s5l6Exs6DQ3xJhB6VIs2CI+C
 J/PT6fJ4Ripq4S7XTqcBWw0eeb0JNb9XaFGh5BXtkWKcMzrOS23F7OZXFOH+J8QMX9
 sMGbDNXK//CpCQRSZcOMI2SnxArnawS5u/E5HaLaU4aYBG8ltH+75glkNawQId9qAz
 1IK4Iqxc2ocrwDQaH+rr8rPNUdYKDGXrRsNUJfHwTC11Egygytmo/rJbiclPsAqIpJ
 dE4UrAXaSqzaCqYYgE6+m61HQ4WtA/Vwi8SxCyKLjArTsdK+ZUUAHHu+GRtN7wR68X
 GCRaEl1NWypmA==
Message-ID: <sashiko-outbox-270519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe: Share frontbuffer tracking per BO
To: "Vinod Govindapillai" <vinod.govindapillai@intel.com>,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261215113255.446291-1-vinod.govindapillai@intel.com>
References: <20261215113255.446291-1-vinod.govindapillai@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:43:58 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: IRQ-unsafe frontbuffer_lock in
  xe_frontbuffer_get()/put()
- [Low] drm/xe: missing Fixes trailer for cd494efdb843 in commit message
- [Low] drm/xe: __releases annotation in frontbuffer_release() uses
  out-of-scope xe
- [Low] drm/xe: unguarded frontbuffer field and wrong lock name in
  struct xe_bo
--

commit 90cd2ca83795bc0df5da5b15a79abee07e5af308
Author: Vinod Govindapillai <vinod.govindapillai@intel.com>

> drm/xe: Share frontbuffer tracking per BO
>
> Multiple framebuffers can reference the same XE buffer object. Track
> frontbuffer plane bits on the BO rather than separately for each
> framebuffer, so DIRTYFB notifications reach FBC and PSR correctly.
>
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/8282
> Suggested-by: Uma Shankar <uma.shankar@intel.com>
> Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>

[Severity: Low]
This looks like a bug fix for per-BO frontbuffer tracking.  Should it
include:

  Fixes: cd494efdb843 ("drm/xe/display: Add frontbuffer setter/getter for x=
e_bo")

[ ... ]

> diff --git a/drivers/gpu/drm/xe/display/xe_frontbuffer.c b/drivers/gpu/dr=
m/xe/display/xe_frontbuffer.c
> index 113fc017ee948..74cd4b6dd2970 100644
> --- a/drivers/gpu/drm/xe/display/xe_frontbuffer.c
> +++ b/drivers/gpu/drm/xe/display/xe_frontbuffer.c

[ ... ]

> @@ -40,9 +70,15 @@ static void xe_frontbuffer_ref(struct intel_frontbuffe=
r *_front)
>  }
> =20
>  static void frontbuffer_release(struct kref *ref)
> +	__releases(&xe->frontbuffer_lock)
>  {
>  	struct xe_frontbuffer *front =3D
>  		container_of(ref, typeof(*front), ref);
> +	struct xe_bo *bo =3D gem_to_xe_bo(front->obj);
> +	struct xe_device *xe =3D xe_bo_device(bo);

[Severity: Low]
Does __releases(&xe->frontbuffer_lock) break Clang context-analysis
builds?

xe is a local variable declared inside frontbuffer_release(), so it is
not in scope when Clang evaluates the release_capability attribute on
the function declaration under CONFIG_WARN_CONTEXT_ANALYSIS.

[ ... ]

> @@ -55,8 +91,10 @@ static void xe_frontbuffer_put(struct intel_frontbuffe=
r *_front)
>  {
>  	struct xe_frontbuffer *front =3D
>  		container_of(_front, typeof(*front), base);
> +	struct xe_bo *bo =3D gem_to_xe_bo(front->obj);
> +	struct xe_device *xe =3D xe_bo_device(bo);
> =20
> -	kref_put(&front->ref, frontbuffer_release);
> +	kref_put_lock(&front->ref, frontbuffer_release, &xe->frontbuffer_lock);
>  }

[Severity: High]
Can xe->frontbuffer_lock deadlock when xe_frontbuffer_put() is called
from a dma_fence callback in hardirq context?

xe_frontbuffer_get() and xe_frontbuffer_put() both acquire
xe->frontbuffer_lock with IRQs enabled via spin_lock() and
kref_put_lock().  However, intel_user_framebuffer_dirty() registers
intel_user_framebuffer_fence_wake() as a dma_fence callback, which runs
in hardirq context when hw_fence_irq_run_cb() signals the fence:

xe_frontbuffer_get()
  spin_lock(&xe->frontbuffer_lock)
  <hardirq>
    hw_fence_irq_run_cb()
      ...
        intel_user_framebuffer_fence_wake()
          intel_frontbuffer_queue_flush()
            xe_frontbuffer_put()
              kref_put_lock(..., &xe->frontbuffer_lock)  <-- spins forever

In intel_frontbuffer_queue_flush(), if flush_work is already scheduled
it drops its reference via xe_frontbuffer_put().  If the framebuffers
were destroyed and flush_work finishes on another CPU first, that put
drops the last reference and takes xe->frontbuffer_lock in hardirq
context, deadlocking on the same CPU and triggering a lockdep hardirq
inversion warning.

Using spin_lock_irqsave() and refcount_dec_and_lock_irqsave() for
xe->frontbuffer_lock, or deferring the release out of the dma_fence
callback, would avoid the deadlock.

> diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_=
types.h
> index beae25d3ad4be..46ffeeb184508 100644
> --- a/drivers/gpu/drm/xe/xe_bo_types.h
> +++ b/drivers/gpu/drm/xe/xe_bo_types.h

[ ... ]

> @@ -39,6 +40,8 @@ struct xe_exec_queue;
>  struct xe_bo {
>  	/** @ttm: TTM base buffer object */
>  	struct ttm_buffer_object ttm;
> +	/** @frontbuffer: Shared display frontbuffer, protected by xe_frontbuff=
er_lock */
> +	struct xe_frontbuffer *frontbuffer;

[Severity: Low]
Should frontbuffer be guarded by #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)?

frontbuffer_lock in struct xe_device and display/xe_frontbuffer.o are
both conditional on CONFIG_DRM_XE_DISPLAY, so this leaves an unused
pointer in every struct xe_bo when display support is disabled.

Also, the kernel-doc comment names xe_frontbuffer_lock, whereas the lock
added in struct xe_device is frontbuffer_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215113255.4462=
91-1-vinod.govindapillai@intel.com?part=3D1
