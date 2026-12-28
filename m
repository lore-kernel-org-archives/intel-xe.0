Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E1A606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 19:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxNaKUkD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5812D10E74D;
	Mon, 28 Dec 2026 19:19:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 367DC10E74D;
 Mon, 28 Dec 2026 19:18:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B500600F0;
 Mon, 28 Dec 2026 19:18:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DCEC1F000DB;
 Mon, 28 Dec 2026 19:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798485532;
 bh=7fzHHYAZ4sJLv8/9IyIf9RgrkKsgO6YS7cRKZ8ZkmrA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=UxNaKUkDC37KKseXgrmGVBfI9v54eL0uA2njuT1hCSpbaYBiajOgFf7pXGpoLnsP0
 9r1MJf0c6xW07tVuukcr8sQlfNlJ57l0KHiu/WrS8pc2kefLLaPACKl9hrxHIhbmWZ
 DBIYy4XVAmyIlbjHqdjPv6RTst6SiHkqa6g8cbAe716Wf7idrq84SgrCOSW33DlGNJ
 aKbKup16zZbL04C46WeBNyeqlzVSghTZFK/ERcFYkdJtmaa064laTvE7ZKMDrE4Zq1
 qgKqftwVquAJwF2rH7qPLS6KV0nIgqYyTuhUKjnGH+F8ylxDKEFYXK14pr0873nAhG
 u+0SRkhhhpg4A==
Message-ID: <4cc37530-e50d-43d1-91b1-6f14212fca34@kernel.org>
Date: Mon, 28 Dec 2026 20:18:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/chv: Keep an unused PHY out of the INIT power
 domain
To: Mateus Seiboth <mateusseiboth@gmail.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 Tsuchiya Yuto <kitakar@gmail.com>, Jani Nikula
 <jani.nikula@linux.intel.com>, Imre Deak <imre.deak@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>
References: <20261228131158.2860944-1-mateusseiboth@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261228131158.2860944-1-mateusseiboth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 28-Dec-26 14:11, Mateus Seiboth wrote:
> On a Cherry Trail tablet whose only output is a DSI panel (Xiaomi Mi Pad
> 2, x5-Z8500, VBT with one MIPI child device and no DP/HDMI on ports B
> and C) the system freezes while i915 loads:
> 
>   i915 0000:00:02.0: [drm] *ERROR* timeout setting power well state 00000000 (fffff3ff)
>   i915 0000:00:02.0: [drm] *ERROR* Display PHY 0 is not power up
>   i915 0000:00:02.0: DPIO read pipe A reg 0x8170 == 0xffffffff
> 
> followed by the same timeout for PHY1. The board has nothing behind
> PHY0, which drives ports B and C, and asking the P-Unit to power its
> common lane hangs the P-Unit; every later P-Unit request times out
> until the system freezes.
> 
> Nothing needs that PHY at init. The INIT domain takes every power well
> during probe and resume so that whatever the firmware left on stays on
> until its state is read out. A PHY common lane well that the firmware
> left off has no state to read out, and when no port of the VBT is on
> it, a port found later still gets it through its own power domain.
> 
> At the first init, before INIT is taken, mark a CHV PHY common lane well
> (dpio-common-bc for ports B and C, dpio-common-d for port D) that is off
> in the hardware and has no port in the VBT, and skip it in the INIT
> domain's get, put and in the power well state check. A board whose VBT
> lists a DP, HDMI or eDP port on the PHY, or whose firmware powered the
> PHY, keeps the old behaviour. Without a VBT the default child devices
> cover every port, so nothing changes there either. dmesg says
> "dpio-common-bc: no port uses PHY0, not powered for init" when the rule
> applies.
> 
> This replaces the DMI quirk approach of
> https://lore.kernel.org/intel-gfx/20211024155010.126275-1-hdegoede@redhat.com/
> with a rule based on the VBT.
> 
> Reported-by: Tsuchiya Yuto <kitakar@gmail.com>
> Link: https://lore.kernel.org/intel-gfx/20211024155010.126275-1-hdegoede@redhat.com/
> Reported-by: Hans de Goede <hansg@kernel.org>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4385
> Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>

Nice, thank you for working on this.

Patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> 
> Notes:
>     Tested on the Xiaomi Mi Pad 2 by a user of a downstream 7.2.15 based
>     kernel that carries this change: the default boot reaches the desktop
>     with i915 loaded, and dmesg shows
>     
>       i915 0000:00:02.0: [drm] dpio-common-bc: no port uses PHY0, not powered for init
>       i915 0000:00:02.0: [drm] dpio-common-d: no port uses PHY1, not powered for init
>     
>     On drm-tip itself the change was only compile checked.
>     
>     Ville's DPLL SSC reference clock experiment from the 2021 thread was not
>     tried; it can be tested on the Mi Pad 2 if it would help.
> 
>  .../drm/i915/display/intel_display_power.c    | 81 ++++++++++++++++++-
>  .../drm/i915/display/intel_display_power.h    |  6 ++
>  2 files changed, 84 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display_power.c b/drivers/gpu/drm/i915/display/intel_display_power.c
> index 4d6ceba..a5c9824 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_power.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_power.c
> @@ -13,6 +13,7 @@
>  
>  #include "intel_alpm.h"
>  #include "intel_backlight_regs.h"
> +#include "intel_bios.h"
>  #include "intel_cdclk.h"
>  #include "intel_combo_phy.h"
>  #include "intel_crtc.h"
> @@ -696,6 +697,18 @@ out_verify:
>  	return ret;
>  }
>  
> +/* The INIT domain's get, put and state check all skip the same wells. */
> +static bool skip_init_power_well(struct intel_display *display,
> +				 enum intel_display_power_domain domain,
> +				 struct i915_power_well *power_well)
> +{
> +	struct i915_power_domains *power_domains = &display->power.domains;
> +
> +	return domain == POWER_DOMAIN_INIT &&
> +	       test_bit(power_well - power_domains->power_wells,
> +			&power_domains->init_unused_wells);
> +}
> +
>  static void
>  __intel_display_power_get_domain(struct intel_display *display,
>  				 enum intel_display_power_domain domain)
> @@ -706,8 +719,11 @@ __intel_display_power_get_domain(struct intel_display *display,
>  	if (intel_display_power_grab_async_put_ref(display, domain))
>  		return;
>  
> -	for_each_power_domain_well(display, power_well, domain)
> +	for_each_power_domain_well(display, power_well, domain) {
> +		if (skip_init_power_well(display, domain, power_well))
> +			continue;
>  		intel_power_well_get(display, power_well);
> +	}
>  
>  	power_domains->domain_use_count[domain]++;
>  }
> @@ -802,8 +818,11 @@ __intel_display_power_put_domain(struct intel_display *display,
>  
>  	power_domains->domain_use_count[domain]--;
>  
> -	for_each_power_domain_well_reverse(display, power_well, domain)
> +	for_each_power_domain_well_reverse(display, power_well, domain) {
> +		if (skip_init_power_well(display, domain, power_well))
> +			continue;
>  		intel_power_well_put(display, power_well);
> +	}
>  }
>  
>  static void __intel_display_power_put(struct intel_display *display,
> @@ -2042,6 +2061,56 @@ static void chv_phy_control_init(struct intel_display *display)
>  	/* Defer application of initial phy_control to enabling the powerwell */
>  }
>  
> +static bool chv_phy_has_port(struct intel_display *display, enum dpio_phy phy)
> +{
> +	if (phy == DPIO_PHY0)
> +		return intel_bios_is_port_present(display, PORT_B) ||
> +		       intel_bios_is_port_present(display, PORT_C);
> +
> +	return intel_bios_is_port_present(display, PORT_D);
> +}
> +
> +/*
> + * The INIT domain holds every power well, so that the hardware the firmware
> + * left on stays on until its state is read out. A PHY's common lane that the
> + * firmware left off and that no port of the VBT uses (PHY0 drives ports B and
> + * C, PHY1 port D) has nothing to read out: it is powered when a port asks for
> + * it, as any other time. Powering it here anyway hangs the P-Unit when the
> + * board has no supply for that PHY: "timeout setting power well state",
> + * "Display PHY 0 is not power up", DPIO reads of 0xffffffff, and every later
> + * P-Unit request times out until the system freezes (a DSI only tablet with
> + * no DP or HDMI port, drm/intel#4385). A VBT that lists a port on the PHY, or
> + * a PHY the firmware powered, keeps it in INIT as before.
> + */
> +static void chv_init_unused_phy_wells(struct intel_display *display)
> +{
> +	static const struct {
> +		enum i915_power_well_id id;
> +		enum dpio_phy phy;
> +	} phys[] = {
> +		{ VLV_DISP_PW_DPIO_CMN_BC, DPIO_PHY0 },
> +		{ CHV_DISP_PW_DPIO_CMN_D, DPIO_PHY1 },
> +	};
> +	struct i915_power_domains *power_domains = &display->power.domains;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(phys); i++) {
> +		struct i915_power_well *power_well =
> +			lookup_power_well(display, phys[i].id);
> +		long idx = power_well - power_domains->power_wells;
> +
> +		if (chv_phy_has_port(display, phys[i].phy) ||
> +		    intel_power_well_is_enabled(display, power_well) ||
> +		    drm_WARN_ON(display->drm, idx >= BITS_PER_LONG))
> +			continue;
> +
> +		__set_bit(idx, &power_domains->init_unused_wells);
> +		drm_info(display->drm,
> +			 "%s: no port uses PHY%d, not powered for init\n",
> +			 intel_power_well_name(power_well), phys[i].phy);
> +	}
> +}
> +
>  static void vlv_cmnlane_wa(struct intel_display *display)
>  {
>  	struct i915_power_well *cmn =
> @@ -2118,6 +2187,9 @@ static void __intel_display_power_init_hw(struct intel_display *display, bool re
>  	} else if (display->platform.cherryview) {
>  		mutex_lock(&power_domains->lock);
>  		chv_phy_control_init(display);
> +		/* once: INIT must get and put the same wells */
> +		if (!resume)
> +			chv_init_unused_phy_wells(display);
>  		mutex_unlock(&power_domains->lock);
>  		assert_isp_power_gated(display);
>  	} else if (display->platform.valleyview) {
> @@ -2407,8 +2479,11 @@ static void intel_power_domains_verify_state(struct intel_display *display)
>  				intel_power_well_refcount(power_well), enabled);
>  
>  		domains_count = 0;
> -		for_each_power_domain(domain, intel_power_well_domains(power_well))
> +		for_each_power_domain(domain, intel_power_well_domains(power_well)) {
> +			if (skip_init_power_well(display, domain, power_well))
> +				continue;
>  			domains_count += power_domains->domain_use_count[domain];
> +		}
>  
>  		if (intel_power_well_refcount(power_well) != domains_count) {
>  			drm_err(display->drm,
> diff --git a/drivers/gpu/drm/i915/display/intel_display_power.h b/drivers/gpu/drm/i915/display/intel_display_power.h
> index 546af67..0074995 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_power.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_power.h
> @@ -190,6 +190,12 @@ struct i915_power_domains {
>  	int async_put_next_delay;
>  
>  	struct i915_power_well *power_wells;
> +
> +	/*
> +	 * Wells the INIT domain leaves alone, by index in power_wells: a PHY
> +	 * common lane no port uses (chv_init_unused_phy_wells()).
> +	 */
> +	unsigned long init_unused_wells;
>  };
>  
>  struct intel_display_power_domain_set {

