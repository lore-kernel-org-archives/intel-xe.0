Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CB1606A31C
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 21:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHHrcxWI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D3E710F6E3;
	Mon,  7 Dec 2026 21:54:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3CC810F6D6;
 Mon,  7 Dec 2026 21:54:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A77A041149;
 Mon,  7 Dec 2026 21:54:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3B31F00936;
 Mon,  7 Dec 2026 21:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796680473;
 bh=mnO6cFmDz8d12Bepn4ZsErvV82kdNVelSUOjqqoLdwg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fHHrcxWIlAQVP+s4pCIBGf7lgNsNB9dxSUOR/Wi+JUa0Jf9UN4OjmY3xLFg+953CF
 Hp1qB4ri1czUxDnePQWe+VjLZuzztntJ9qF4uV4KKCbuxp3VkFjIpjIH7WVOtAglgT
 i5HuCp7pVEbKc65jkpghXkkdAjk0VHKkGvCFy8kPamkbLnkc4YO2m3gH22+EqaeMln
 rljv+M7K5DmKpl5ShdvEfDHI0/jK6uD5tISYa9ZxRVSi8/f59hSlulWZQ2GKc2Cz6p
 5DN2co+kDCJUIog/jPMxDZgdBJZEHI885Dy57JcsTh5ktYi6rUp/Yg7zWavr7ZGOv2
 BHqxxFQ+okxig==
Message-ID: <sashiko-outbox-255214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/13] drm/i915/hdmi: Add a proxy DDC/I2C adapter for
 DDI pool connectors
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-8-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-8-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:54:32 +0000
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
- [Medium] drm/i915/hdmi: hdmi_gmbus_ddc() unlocks proxy bus before AKSV
  transfer
--

commit 7b2e0a489666a03b86aa9000329343a8c36fdc70
Author: Imre Deak <imre.deak@intel.com>

drm/i915/hdmi: Add a proxy DDC/I2C adapter for DDI pool connectors

This patch registers a proxy I2C adapter for DDI pool HDMI connectors so
their DDC adapter stays stable across legacy PHY route changes, using
the proxy's I2C segment lock to serialize route updates and transfers.

> diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/=
i915/display/intel_hdmi.c
> index 977dba7073adf..d922987433747 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdmi.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdmi.c

[ ... ]

> +static struct i2c_adapter *hdmi_gmbus_ddc(struct i2c_adapter *ddc)
> +{
> +	struct i2c_adapter *gmbus;
> +
> +	if (!intel_hdmi_ddc_is_proxy(ddc))
> +		return ddc;
> +
> +	i2c_lock_bus(ddc, I2C_LOCK_SEGMENT);
> +	gmbus =3D i2c_to_proxy(ddc)->gmbus_ddc;
> +	i2c_unlock_bus(ddc, I2C_LOCK_SEGMENT);
> +
> +	return gmbus;
> +}

[ ... ]

> @@ -1395,6 +1497,10 @@ int intel_hdmi_hdcp_write_an_aksv(struct intel_dig=
ital_port *dig_port,
>  		return ret;
>  	}
> =20
> +	ddc =3D hdmi_gmbus_ddc(hdmi->attached_connector->base.ddc);
> +	if (!ddc)
> +		return -ENXIO;
> +
>  	ret =3D intel_gmbus_output_aksv(ddc);
>  	if (ret < 0) {
>  		drm_dbg_kms(display->drm, "Failed to output aksv (%d)\n", ret);

[Severity: Medium]
Can intel_hdmi_hdcp_write_an_aksv() race with intel_hdmi_set_ddc_pin() and
write AKSV to a detached or reassigned GMBUS pin?

hdmi_gmbus_ddc() drops I2C_LOCK_SEGMENT before returning proxy->gmbus_ddc,
so intel_gmbus_output_aksv() runs without holding the proxy lock that
intel_hdmi_set_ddc_pin() relies on to quiesce in-flight transfers.

In commit "drm/i915/ddi_mgr: Handle DDI pool system suspend and resume",
intel_ddi_mgr_suspend() and intel_ddi_mgr_resume() update routes via
intel_hdmi_set_ddc_pin().

If drm_atomic_helper_suspend() fails in __intel_display_driver_pm_suspend(),
active CRTCs are not disabled and hdcp->check_work keeps running on the
non-freezable display->wq.unordered workqueue while suspend proceeds:

CPU0                                CPU1
intel_hdcp_check_work()             intel_ddi_mgr_suspend()
  ...
  intel_hdmi_hdcp_write_an_aksv()
    intel_hdmi_hdcp_write(...)
    hdmi_gmbus_ddc()
      i2c_lock_bus(...)
      gmbus =3D proxy->gmbus_ddc
      i2c_unlock_bus(...)
                                      ...
                                      intel_hdmi_set_ddc_pin(hdmi, 0)
                                        i2c_lock_bus(...)
                                        proxy->gmbus_ddc =3D NULL
                                        i2c_unlock_bus(...)
    intel_gmbus_output_aksv(gmbus)  <-- writes to detached GMBUS pin

Across a route update during intel_ddi_mgr_resume(), An and AKSV can also
target different PHYs or send AKSV to a pin reassigned to another connector.

Holding I2C_LOCK_SEGMENT across reading proxy->gmbus_ddc and calling
intel_gmbus_output_aksv() (or across both An and AKSV writes) follows the
proxy lock -> display->gmbus.mutex ordering already used by hdmi_ddc_xfer().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D7
