Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EF0606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 15:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzFig757
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 318511122E5;
	Wed,  9 Dec 2026 15:12:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7010411234B
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 15:12:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 29DF6441DE;
 Wed,  9 Dec 2026 15:12:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFC011F00A07;
 Wed,  9 Dec 2026 15:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796829148;
 bh=RAorAxs/ZrWKEpSLKHWd6nLBt5DJfF2WKHZgAG7Sg28=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dzFig757xSvaUZbmmo66xbrZRADmf/mrEzu9l7GQhK+kc8TUNfUrTzrt7zTryjxo3
 POOpIE2zMv0jpI/iSauvSOT9KNSz9ssmE8SDJ6fCayEXq7ttHAaTAdw2EqQiZ/xUn+
 Fe63u6lEMlSDO7wV+Cp2fp/G/V8i1gwYFSrPv7XSlku/fchq2y7HmmJfF2887qoMdr
 K/kgLFPsrgRmdmtpbBVzCqT56jxR7zuREISwxHsay84gZ0kKKH1kVnw/YQgfUJKKhR
 QAZUMXYg+B3hnRiHfkNwvhgHeMi87w0v7niq/8nxb0FvDXXho8SrBx8tFZ+vDYCruL
 jT5WyVqk9daoQ==
Message-ID: <sashiko-outbox-259007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] drm/xe/guc: Use separate engine activity caches
 per counter source
To: "Marcin Bernatowicz" <marcin.bernatowicz@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209141748.3248864-3-marcin.bernatowicz@linux.intel.com>
References: <20261209141748.3248864-1-marcin.bernatowicz@linux.intel.com>
 <20261209141748.3248864-3-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:12:27 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/guc: engine_activity_reset() zeroes frequency,
  clobbering ea->quanta
- [Low] drm/xe/guc: engine_activity_reset_function_caches() loops
  ktime_get() irq-off
--

commit 54d7f06e6f7df91e2d421be7b7eae63cca7bb678
Author: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

drm/xe/guc: Use separate engine activity caches per counter source

This commit adds a separate software cache for the device-wide GuC engine
activity source so function 0 does not share a cache slot across VF
enable/disable transitions.  It also resets per-function raw caches when a
new function buffer is registered while keeping accumulated totals and quan=
ta.

> diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/dr=
m/xe/xe_guc_engine_activity.c
> index 30f0257e4e192..ff0159308ff59 100644
> --- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
> +++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c

[ ... ]

> @@ -302,17 +335,46 @@ static int enable_function_engine_activity_stats(st=
ruct xe_guc *guc, u32 num_fun
>  	return xe_guc_ct_send_block(&guc->ct, action, ARRAY_SIZE(action));
>  }
> =20
> -static void engine_activity_set_cpu_ts(struct xe_guc *guc, unsigned int =
index)
> +static void engine_activity_set_cpu_ts(struct xe_guc *guc, struct engine=
_activity_group *eag)
>  {
> -	struct xe_guc_engine_activity *engine_activity =3D &guc->engine_activit=
y;
>  	struct xe_hw_engine *hwe;
>  	enum xe_hw_engine_id id;
>  	ktime_t now =3D ktime_get();
> =20
> -	xe_gt_assert(guc_to_gt(guc), index < engine_activity->num_activity_grou=
p);
> -
>  	for_each_hw_engine(hwe, guc_to_gt(guc), id)
> -		hw_engine_to_engine_activity(hwe, index)->last_cpu_ts =3D now;
> +		engine_activity_get(eag, hwe)->last_cpu_ts =3D now;
> +}
> +
> +/*
> + * A newly registered function buffer is a new counter epoch: drop every=
thing
> + * cached from the previous one, otherwise stale change numbers can supp=
ress
> + * updates and stale counters produce bogus deltas. What was already rep=
orted
> + * (the in-flight estimate included) is folded into the software accumul=
ators,
> + * which are kept so they stay monotonic.
> + */
> +static void engine_activity_reset(struct engine_activity *ea)
> +{
> +	ea->total +=3D ea->active;
> +	ea->active =3D 0;
> +	ea->running =3D false;
> +	ea->quanta_remainder_ns =3D 0;
> +	ea->last_cpu_ts =3D ktime_get();
> +	memset(&ea->activity, 0, sizeof(ea->activity));
> +	memset(&ea->metadata, 0, sizeof(ea->metadata));
> +}

[Severity: Medium]
Can zeroing ea->metadata here clobber the preserved ea->quanta on a later VF
epoch?

On VF re-enable, engine_activity_enable_function_stats() allocates a fresh
zeroed function_buffer.metadata_bo.  If get_engine_total_ticks() runs before
GuC populates guc_tsc_frequency_hz for a function, the metadata read returns
0 and ea->quanta is overwritten with 0:

drivers/gpu/drm/xe/xe_guc_engine_activity.c:get_engine_total_ticks() {
	...
	if (!cached_metadata->guc_tsc_frequency_hz)
		cached_metadata->guc_tsc_frequency_hz =3D read_metadata_record(xe, &metad=
ata_map,
									     guc_tsc_frequency_hz);
	...
	ea->quanta =3D cpu_ns_to_guc_tsc_tick(ea->quanta_ns, cached_metadata->guc_=
tsc_frequency_hz);
}

That drops engine-total-ticks back to 0 while ea->quanta_ns retains previous
epochs, causing 64-bit unsigned wraparound in xe_pmu_event_update() for open
events and bogus deltas for newly opened ones once GuC writes the frequency.

Preserving guc_tsc_frequency_hz across engine_activity_reset(), or skipping
the ea->quanta update when the frequency is zero, would keep ea->quanta
monotonic.

> +
> +static void engine_activity_reset_function_caches(struct xe_guc *guc, un=
signed int count)
> +{
> +	struct xe_guc_engine_activity *engine_activity =3D &guc->engine_activit=
y;
> +	struct xe_hw_engine *hwe;
> +	enum xe_hw_engine_id id;
> +	unsigned int n;
> +
> +	xe_gt_assert(guc_to_gt(guc), count <=3D engine_activity->num_activity_g=
roup);
> +
> +	for (n =3D 0; n < count; n++)
> +		for_each_hw_engine(hwe, guc_to_gt(guc), id)
> +			engine_activity_reset(engine_activity_get(&engine_activity->eag[n], h=
we));
>  }

[Severity: Low]
Should ktime_get() be hoisted out of these loops, like in
engine_activity_set_cpu_ts() above?

engine_activity_enable_function_stats() calls this under
raw_spin_lock_irqsave(&engine_activity->lock, flags).  Calling ktime_get()
per entry does num_functions * num_hw_engines clocksource reads with hardir=
qs
disabled and gives functions and engines different epoch start timestamps.

Inverting the loops would also avoid calling xe_hwe_to_guc_class() and
xe_hwe_guc_logical_instance() on every (function, hw_engine) pair instead of
once per engine.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209141748.3248=
864-1-marcin.bernatowicz@linux.intel.com?part=3D2
