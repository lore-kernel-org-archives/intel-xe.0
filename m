Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994DD606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 19:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbhnGohY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63BF010EEF1;
	Fri, 11 Dec 2026 19:36:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62B7C10EEDA
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 19:34:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E6656111E;
 Fri, 11 Dec 2026 19:33:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0202B1F01562;
 Fri, 11 Dec 2026 19:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797017639;
 bh=lBZpTAYBLJMBx1wRPcQOCwtuBW8yvQwtRK48FvbViXw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DbhnGohYU4JGcOUzznyjo1sNYPeEd7TPD2HZUs6jLe5jO+Dxso7C4FByZszpYVHBK
 p8twxZLW9MEvNfYmWOoQ7IksUmI7myAMIAVNa+8krFHkN9e95kfDiKkOGa4DaiB38Y
 4W5/q7H2apMlcm8SuezreeBuOsEqeXistziwdT+GcfhIHPIb7SfZwsl8c2OsqIcmXF
 dGxpvFRA/56+vlOMZ7TD8IvDdXWC+QbpormfHWdt0Xf4MXbkLsMdDjZbj387qj1djQ
 V0H1rEcEdjNMXA+MONXhKwYyTX+xjTZfrFYtxahH32z/ZDmZs2ZRqtmilaPZq9kUUg
 hsKkZWu/93csw==
Message-ID: <sashiko-outbox-264420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] drm/xe: Assign media engine logical IDs by SCMI
To: "Matt Roper" <matthew.d.roper@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211-engines_per_scmi-v2-5-ded0c1b7b363@intel.com>
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
 <20261211-engines_per_scmi-v2-5-ded0c1b7b363@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:33:58 +0000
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
- [High] drm/xe: query_engines() returns unsorted media engine_instance
  values
--

commit c980c78ca56395cb59fad0ee478a3df6721d3e4f
Author: Matt Roper <matthew.d.roper@intel.com>

drm/xe: Assign media engine logical IDs by SCMI

This commit assigns logical IDs for VCS and VECS media engines in a
breadth-first order across SCMIs instead of sequentially by physical
engine ID.

> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw=
_engine.c
> index 959661ecb1a26..c792102a12bce 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -742,6 +742,40 @@ static int hw_engine_init(struct xe_gt *gt, struct x=
e_hw_engine *hwe,
>  	return err;
>  }
> =20
> +/*
> + * Assign VCS/VECS logical IDs by interleaving across SCMIs: the first e=
ngine
> + * of each SCMI, then the second engine of each SCMI, and so on.  Engine=
s that
> + * are fused off are simply skipped.
> + */
> +static void __setup_media_logical_order(struct xe_gt *gt,
> +					unsigned long id_mask,
> +					unsigned long type_present_mask,
> +					int num_per_scmi)
> +{
> +	struct xe_hw_engine *hwe;
> +	int total_scmi =3D DIV_ROUND_UP(hweight_long(id_mask), num_per_scmi);
> +	int id, next_logical =3D 0;
> +	int logical[8] =3D {};
> +
> +	for (int scmi_hwe =3D 0; scmi_hwe < num_per_scmi; scmi_hwe++) {
> +		for (int scmi =3D 0; scmi < total_scmi; scmi++) {
> +			int instance =3D scmi * num_per_scmi + scmi_hwe;
> +
> +			if (type_present_mask & BIT(instance))
> +				logical[instance] =3D next_logical++;
> +		}
> +	}
> +
> +	for_each_hw_engine(hwe, gt, id)
> +		if (test_bit(id, &id_mask))
> +			hwe->logical_instance =3D logical[hwe->instance];
> +}

[Severity: High]
Does this cause query_engines() in drivers/gpu/drm/xe/xe_query.c to return
unsorted media engine_instance values?

query_engines() iterates for_each_hw_engine() in physical ID order and
copies hwe->logical_instance directly.  With 4 VCS engines and
physical_vd_per_scmi =3D=3D 2, physical engines 0..3 get logical instances
0, 2, 1, 3, so DRM_XE_DEVICE_QUERY_ENGINES now returns them out of order.

calc_validate_logical_mask() in drivers/gpu/drm/xe/xe_exec_queue.c rejects
parallel (width > 1) exec_queue creation unless logical instances are
ascending and contiguous (current_mask =3D=3D prev_mask << 1), so userspace
passing consecutive queried engines without re-sorting now gets -EINVAL.

Should query_engines() emit engines sorted by hwe->logical_instance per
(gt_id, engine_class) to preserve ascending logical order?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-engines_pe=
r_scmi-v2-0-ded0c1b7b363@intel.com?part=3D5
