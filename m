Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B686606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcCcp73+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FD3010E342;
	Wed, 23 Dec 2026 11:08:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2324C10E342;
 Wed, 23 Dec 2026 11:08:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC0FF446CD;
 Wed, 23 Dec 2026 11:08:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92E501F000DA;
 Wed, 23 Dec 2026 11:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798024130;
 bh=JLCrmtfx7T2q9zlHhyvZlbrVM3FsUQx+ohtZQRV5mE4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bcCcp73+yuX6UM3twmhPx4bc5aoWSnX7VgAd8jh5BWTsUkQOrYmQXZLqIqgRKgbRG
 9hc1zFKlXSg0fhuxcOMPzR9ewAYNA/moTHWBXZWf/7KS0oGwgQiC9NVI6GkE4cFMus
 KDiNt0G9uDwwvv8WRnq0Kgj4wEYQmZdQxGDj4mxaeak6JZQk3YHrZnZ7zbgy5sAsnc
 Ll+SZVmKdRNmxW1SdT8vumI5ScvGy0PU6hvTp3lQKaaSvnd7CMaufSDaCnaoMhMXYh
 lG7ERP6aC4pJiWuiQRV8N7uCsINgGrF8MaUPvNIXzU/b5aeO/InmuYG+iJ0ACaKWSK
 AJZ1zlZ+GSeBQ==
Message-ID: <sashiko-outbox-285954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/2] drm/i915/pmdemand: Use the pmdemand state's
 own serialization
To: "Vidya Srinivas" <vidya.srinivas@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223103821.2225036-2-vidya.srinivas@intel.com>
References: <20261221163905.2214677-1-vidya.srinivas@intel.com>
 <20261223103821.2225036-1-vidya.srinivas@intel.com>
 <20261223103821.2225036-2-vidya.srinivas@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:08:50 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/pmdemand: cross-CRTC race in
  intel_pmdemand_pre_plane_update()
--

commit 84f76fb210d6380f3edf0ab882e3de0e68426135
Author: Vidya Srinivas <vidya.srinivas@intel.com>

drm/i915/pmdemand: Use the pmdemand state's own serialization

This commit replaces intel_atomic_global_state_is_serialized() with
new_pmdemand_state->base.serialized in the PM Demand pre- and post-plane
update paths, and allows serialized commits to reprogram PM Demand
registers even when the software state did not change.

> diff --git a/drivers/gpu/drm/i915/display/intel_pmdemand.c b/drivers/gpu/=
drm/i915/display/intel_pmdemand.c
> index 4916f145f9709..a469f9691ac3c 100644
> --- a/drivers/gpu/drm/i915/display/intel_pmdemand.c
> +++ b/drivers/gpu/drm/i915/display/intel_pmdemand.c
> @@ -640,7 +640,11 @@ void intel_pmdemand_pre_plane_update(struct intel_at=
omic_state *state)
>  	if (!HAS_PMDEMAND(display))
>  		return;
> =20
> -	if (!new_pmdemand_state ||
> +	if (!new_pmdemand_state)
> +		return;
> +
> +	/* The hardware may still hold higher values, e.g. from firmware */
> +	if (!new_pmdemand_state->base.serialized &&
>  	    !intel_pmdemand_state_changed(new_pmdemand_state,
>  					  old_pmdemand_state))
>  		return;
> @@ -649,7 +653,7 @@ void intel_pmdemand_pre_plane_update(struct intel_ato=
mic_state *state)
> =20
>  	intel_pmdemand_program_params(display, new_pmdemand_state,
>  				      old_pmdemand_state,
> -				      intel_atomic_global_state_is_serialized(state));
> +				      new_pmdemand_state->base.serialized);
>  }
> =20
>  void intel_pmdemand_post_plane_update(struct intel_atomic_state *state)
> @@ -663,7 +667,10 @@ void intel_pmdemand_post_plane_update(struct intel_a=
tomic_state *state)
>  	if (!HAS_PMDEMAND(display))
>  		return;
> =20
> -	if (!new_pmdemand_state ||
> +	if (!new_pmdemand_state)
> +		return;
> +
> +	if (!new_pmdemand_state->base.serialized &&
>  	    !intel_pmdemand_state_changed(new_pmdemand_state,
>  					  old_pmdemand_state))
>  		return;
> @@ -671,5 +678,5 @@ void intel_pmdemand_post_plane_update(struct intel_at=
omic_state *state)
>  	WARN_ON(!new_pmdemand_state->base.changed);
> =20
>  	intel_pmdemand_program_params(display, new_pmdemand_state, NULL,
> -				      intel_atomic_global_state_is_serialized(state));
> +				      new_pmdemand_state->base.serialized);
>  }

[Severity: Medium]
Can passing new_pmdemand_state->base.serialized here lower PM Demand
parameters while an unserialized commit on another CRTC is still in flight?

intel_pmdemand_atomic_check() only calls intel_atomic_serialize_global_stat=
e()
when state->base.allow_modeset is true, leaving non-modeset plane updates
unserialized via intel_atomic_lock_global_state().

In intel_atomic_global_state_setup_commit(), unserialized global state
changes inherit old_obj_state->commit instead of allocating a new completio=
n,
so a later serialized commit on another CRTC does not wait for them:

Commit A (wq.flip, CRTC 0)        Commit B (CRTC 1, allow_modeset)
intel_pmdemand_atomic_check()
  intel_atomic_lock_global_state()
  swap state -> S_A (bw=3D1000)
  queued on wq.flip
  (CRTC 0 still scans out 5000)
                                  intel_pmdemand_atomic_check()
                                    intel_atomic_serialize_global_state()
                                  intel_atomic_commit_tail()
                                    wait_for_dependencies() (skips A)
                                    intel_pmdemand_pre_plane_update()
                                      program_params(..., true)
                                      writes bw=3D1000  <-- CRTC 0 needs 50=
00

Because intel_pmdemand_update_params() sets current_val to 0 when serialized
is true, Commit B immediately lowers hardware QCLK GV BW while CRTC 0 still
scans out higher-bandwidth planes, risking FIFO underruns.

Conversely, if Commit B lowers PM Demand fields and finishes before delayed
Commit A runs intel_pmdemand_post_plane_update(), Commit A can overwrite the
hardware registers back up with its stale values.

Since intel_atomic_serialize_global_state() no longer pulls extra CRTCs into
the commit, intel_pmdemand_atomic_check() could serialize the pmdemand state
unconditionally regardless of state->base.allow_modeset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223103821.2225=
036-1-vidya.srinivas@intel.com?part=3D1
