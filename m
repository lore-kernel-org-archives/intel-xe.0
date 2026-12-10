Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9DD606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 00:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+wXUzY0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D91A112793;
	Thu, 10 Dec 2026 00:12:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C39DE10ECD1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 00:11:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C404E60126;
 Thu, 10 Dec 2026 00:11:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB4B1F00A04;
 Thu, 10 Dec 2026 00:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796861513;
 bh=XvbyKeuoSOQui1K1qB8Ygjd4yX35sZRbW+9dUPBhdNQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Q+wXUzY0mRkydAf7Vqc4sjtXuO9ZOKZjaU17A1qkPm70ewtkjFXJ3mr8nPrkb40Mr
 ojJrqcy/f4H2yCjc+kFjnIT+2Z5qNoZoXNT+85i8+m8SQ3/pPpNJBWlTbinpXi/2Yf
 KYdFoMHdZWpZfk6NQ7vTx1pK2EeLOSNf31/rEfXDvZEc8zwb/ae5lMwDHnXInZC0CO
 vCSOdF58X4EjaLb2HFMgDd/jzLM6UNg3vDOVHU6q9iaPwyOQA8L26kqgZdzotkYy03
 lUbWutxV+qwvVHn62vVErNoVP7YK5IvZCsujZnsXKo5i7lvWYONwP3rfinQpY2aPfB
 3IsbrEg9QxHug==
Message-ID: <sashiko-outbox-259902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] drm/xe: Assign media engine logical IDs by SCMI
To: "Matt Roper" <matthew.d.roper@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209-engines_per_scmi-v1-5-727f612b7bc0@intel.com>
References: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
 <20261209-engines_per_scmi-v1-5-727f612b7bc0@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:11:53 +0000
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

commit dee9d36e85b9624e9090d352393715f75c874e76
Author: Matt Roper <matthew.d.roper@intel.com>

drm/xe: Assign media engine logical IDs by SCMI

This commit changes VCS and VECS logical instance assignment to interleave
across SCMIs instead of assigning them sequentially by physical engine ID.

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
Does interleaving logical_instance across SCMIs cause query_engines() to
return unsorted engine_instance values to userspace?

query_engines() in drivers/gpu/drm/xe/xe_query.c iterates in physical
for_each_hw_engine() order while reporting hwe->logical_instance.  On a GT
with four VCS engines and two per SCMI, DRM_XE_DEVICE_QUERY_ENGINES now
returns engine_instance values as 0, 2, 1, 3 instead of ascending order.

calc_validate_logical_mask() in drivers/gpu/drm/xe/xe_exec_queue.c requires
parallel (width > 1) submissions to supply engines in strictly ascending
contiguous logical order, so userspace passing the first two queried engines
(0 and 2) to DRM_IOCTL_XE_EXEC_QUEUE_CREATE now fails with -EINVAL.

Should query_engines() emit engines ordered by logical_instance per GT and
engine class to preserve the existing ascending UAPI ordering?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-engines_pe=
r_scmi-v1-0-727f612b7bc0@intel.com?part=3D5
