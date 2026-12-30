Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38324606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 10:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLn6F/jW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0233D10EC2B;
	Wed, 30 Dec 2026 10:29:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 236AE10EC2B
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 10:29:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E37C6018B;
 Wed, 30 Dec 2026 10:29:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56B61F000D9;
 Wed, 30 Dec 2026 10:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798626583;
 bh=ICccN2toTtUv3ynMedyrXqaLt3seavxVQ2AlqjSMI3Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HLn6F/jWPwy52FiRuzkfme4w/llVaFxTqiuPiSGHTxaNRk8/KqEzJsBT+Zwp5BAHy
 ygqBICDHjodRIVVCqDaDEiFWhMwFOavP2fLRETcqA4Hyxrn3+ssFMaI/1HXECx3W7q
 snwT2HpTIwxIDGC4gbrheZw/k8wM0P3bGlOTWpTfUVUiMbK1OqwLQhJkr2yilXdWFN
 C81+htOyi/+yalZPHAucMOTwheyYoeKDUrNh8q4Uhd5S998gpjIpVhCue5jq3CCSv5
 4F/R0Sj4OA2b4eM7rJ415JWJSAJmOhAw4gqUXcOeh2QspY8fDgcsYlZlxIItqDxb43
 Dzfblk9Rr/wmQ==
Message-ID: <sashiko-outbox-292694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261230102313.1730533-2-karthik.poosa@intel.com>
References: <20261230102313.1730533-1-karthik.poosa@intel.com>
 <20261230102313.1730533-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:29:42 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/hwmon: get_pmt_temp() duplicates synchronous sysctrl FW
  readiness IPC
--

commit 9e3b45c77989345888f9e83ce8be3c3a22964354
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Expose platform VR and composite temperature

This patch exposes platform voltage regulator (VR 0-3) and composite
temperatures on Crescent Island via PMT telemetry as temp86_input through
temp90_input with corresponding labels.

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 30b2cbe9ec7a8..07c9fd7e5e7b6 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c

[ ... ]

> @@ -410,6 +416,14 @@ struct xe_hwmon {
>  	const struct attribute_group *groups[3];
>  };
> =20
> +static int xe_hwmon_pmt_check_fw(struct xe_hwmon *hwmon)
> +{
> +	if (hwmon->xe->info.platform =3D=3D XE_CRESCENTISLAND &&
> +	    !xe_sysctrl_is_oobmsm_fw_ready(hwmon->xe))
> +		return -ENODATA;
> +	return 0;
> +}

[ ... ]

> @@ -1171,6 +1188,61 @@ static u8 xe_hwmon_pcie_temp_index(const struct xe=
_hwmon *hwmon)
>  	return TEMP_INDEX_PCIE;
>  }
> =20
> +/* Platform VR temperature from PMT in IEEE 754 format. */
> +static int get_pmt_temp(struct xe_hwmon *hwmon, int channel, long *val)
> +{
> +	enum xe_pmt_sample sample;
> +	u64 pmt_val;
> +	long temperature;
> +	int ret;
> +
> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform !=3D XE_CRESCENT=
ISLAND)
> +		return -EOPNOTSUPP;
> +
> +	ret =3D xe_hwmon_pmt_check_fw(hwmon);
> +	if (ret)
> +		return ret;

[ ... ]

> +	ret =3D xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);

[Severity: Low]
Does calling xe_hwmon_pmt_check_fw() here duplicate the firmware readiness
IPC that xe_pmt_read_sample() already performs?

xe_pmt_read_sample() already calls xe_pmt_telem_read() -> wait_for_fw() ->
xe_sysctrl_is_oobmsm_fw_ready() on every Crescent Island read (and
xe_pmt_get_telem_guid() -> wait_for_fw() before the GUID is cached).

Each xe_sysctrl_is_oobmsm_fw_ready() call sends a synchronous sysctrl
mailbox command under the device-wide sc->cmd_lock mutex in
xe_sysctrl_send_command(), doubling steady-state mailbox round-trips and
sc->cmd_lock contention on every temp86_input through temp90_input read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230102313.1730=
533-1-karthik.poosa@intel.com?part=3D1
