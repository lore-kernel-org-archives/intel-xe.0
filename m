Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18116606A31C
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 20:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gReiMBqo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1F0310F6A0;
	Mon,  7 Dec 2026 20:55:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 343F410F62F;
 Mon,  7 Dec 2026 20:55:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A702361E61;
 Mon,  7 Dec 2026 20:55:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439D81F00936;
 Mon,  7 Dec 2026 20:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796676910;
 bh=CxbyKoAPOL0jOZfn9Orw7KmUHjo+xtHHXNjWNY1JLMM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gReiMBqoLWeYa9tHOM30/VmgSBkEvGq6A5K3EEd3VM5VDEuCiTrEjadpVjLrXf9de
 bXLvSDH0G3zEIhmKQbS+IErfqVZXDZyohq9HgERvhtf2VeVtSPizl5JMdMKxnTr68N
 kdPsYHkYrI75dn3OhcnQITtlBOhkrM5T4Yqzn59snsxwq0M34ylb/KgrE3bvVuK/pt
 LUWwejvX2bYakCFEZH8hMVDd0NcLPzWh8AiClq8p7CUmuG85fcGhnIIk0HUbXvYop/
 RpO6oad8m2tc0t+EwecUbfhHBCOKaYwHGmCQ6FVJDfG8hLpjYEospQLHxU1iHI28rN
 rT9B5a02ypKYQ==
Message-ID: <sashiko-outbox-255079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/13] drm/i915/nvl+: Add support for remapping
 logical HPD pins to HW pins
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-4-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-4-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:55:09 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/display: undocumented sync contract in
  intel_hpd_set_pin_sources()
--

commit ae9f27eab7700bfbe9d753ecbe340d91ef326210
Author: Imre Deak <imre.deak@intel.com>

drm/i915/nvl+: Add support for remapping logical HPD pins to HW pins

This commit adds mutable north and PCH HPD pin mapping tables on NVL+ along
with intel_hpd_set_pin_sources() to remap a logical TC HPD pin to different
hardware HPD sources.

> diff --git a/drivers/gpu/drm/i915/display/intel_display_core.h b/drivers/=
gpu/drm/i915/display/intel_display_core.h
> index 99fda50b0d1f3..f654349b18c37 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_core.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_core.h
> @@ -167,6 +167,11 @@ struct intel_hotplug {
>  	struct delayed_work hotplug_work;
> =20
>  	const u32 *hpd, *pch_hpd;
> +	/* Mutable hardware sources for stable logical pins on NVL+. */
> +	u32 hpd_map[HPD_NUM_PINS];
> +	u32 pch_hpd_map[HPD_NUM_PINS];
> +	/* Logical to physical PCH pin; HPD_NONE means no south source. */
> +	enum hpd_pin pch_pin_map[HPD_NUM_PINS];
> =20
>  	struct {
>  		unsigned long last_jiffies;
> diff --git a/drivers/gpu/drm/i915/display/intel_hotplug_irq.c b/drivers/g=
pu/drm/i915/display/intel_hotplug_irq.c
> index 81aaf38f1b130..9f24d1cdb687b 100644
> --- a/drivers/gpu/drm/i915/display/intel_hotplug_irq.c
> +++ b/drivers/gpu/drm/i915/display/intel_hotplug_irq.c

[ ... ]

> @@ -181,6 +203,40 @@ static void intel_hpd_init_pins(struct intel_display=
 *display)
>  		MISSING_CASE(INTEL_PCH_TYPE(display));
>  }
> =20
> +static bool is_xelpdp_pica_hpd_pin(enum hpd_pin hpd_pin);
> +
> +/*
> + * Remap an encoder's logical TC HPD pin to separate north and PCH HW HPD
> + * pins. The north mapping must be an identity mapping or disable the
> + * source. The PCH mapping may select any TC HW pin or disable the sourc=
e.
> + * Either source is disabled by mapping it to HPD_NONE.
> + *
> + * TODO: Make the remapping generic and independent of the platform.
> + */
> +void intel_hpd_set_pin_sources(struct intel_display *display, enum
> +			       hpd_pin logical_pin, enum hpd_pin hw_pin,
> +			       enum hpd_pin pch_hw_pin)
> +{
> +	struct intel_hotplug *hpd =3D &display->hotplug;
> +
> +	if (drm_WARN_ON(display->drm, DISPLAY_VER(display) < 35))
> +		return;
> +
> +	if (drm_WARN_ON(display->drm, !is_xelpdp_pica_hpd_pin(logical_pin)))
> +		return;
> +
> +	if (drm_WARN_ON(display->drm, hw_pin !=3D HPD_NONE && logical_pin !=3D =
hw_pin))
> +		return;
> +
> +	if (drm_WARN_ON(display->drm, pch_hw_pin !=3D HPD_NONE &&
> +				      !is_xelpdp_pica_hpd_pin(pch_hw_pin)))
> +		return;
> +
> +	hpd->hpd_map[logical_pin] =3D hpd_xelpdp[hw_pin];
> +	hpd->pch_pin_map[logical_pin] =3D pch_hw_pin;
> +	hpd->pch_hpd_map[logical_pin] =3D hpd_mtp[pch_hw_pin];
> +}

[Severity: Low]
Should intel_hpd_set_pin_sources() and the new mutable mapping arrays in
struct intel_hotplug document their synchronization and lifecycle contract?

hpd_map[], pch_hpd_map[], and pch_pin_map[] are updated without a lock, whi=
le
hardirq handlers such as xelpdp_pica_irq_handler() and xe3plpd_tc_hpd_pins()
read them directly.  The function also only updates the software tables and
does not reprogram interrupt mask or hotplug control registers.

Documenting that callers must invoke intel_hpd_set_pin_sources() only while
HPD interrupts are masked and no HPD/TC readers are active, and follow up
with intel_hpd_init() or intel_hpd_irq_setup(), would help avoid data races
or stale interrupt masks when runtime remapping is added later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D3
