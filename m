Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AE3606A32E
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 11:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FAVK3tEW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 983D3112F40;
	Thu, 17 Dec 2026 11:03:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9511B10E454
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 11:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797505417; x=1829041417;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XIq7rrv7h2XrKf6l5lP0CntFM9n/I2KZ2Ye1NrSxEgA=;
 b=FAVK3tEW9amiWj0y2KeVNTUBSUmQU5nbc64Q9yiZ49hFVWS6kvCTsEdg
 hYi4fdsueDxwfX4qcztnn64v0uX3ub/Z98dJk4d/bv3LY90kK96qfh5gS
 dTYOnslveHPUUi1CaCkeGm++3HQPhA0X5/RhMwtsuhKYxj2H0PBMm2o3M
 +3b0RoUpQLyQa0MhzYufxVoUBYq8Bk2Jk/kvWc+vylmvUdMqHq/pnpA+c
 fgFFIRL57W1mGk6Ic3/hluxQ0zA8bL4KYaHzopU7bbExcvG7jiq9L5TyB
 ax6g+nOjYy5gZOmxE76jsS1tnbLQKudjNTwkVcxbgBoCB7L6nHFd58Ay3 Q==;
X-CSE-ConnectionGUID: FQk3k2EyRWG4dYo7mWDI5w==
X-CSE-MsgGUID: SNDltq3lRLKVBhhBujAcLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6617146"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6617146"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:03:37 -0800
X-CSE-ConnectionGUID: Mub+Iu1aQTua5kcyEj+H3A==
X-CSE-MsgGUID: juzsWMcGQaWYmRuKK1x0iA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17388982"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:03:36 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:03:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:03:35 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.40) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:03:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wdqBS1Miwhg1uMps3VpS3KnSxC5TuwjMxgKfNvHOEf8xj2uldtOCenvW+FzEyUr8foNUlzFejRjSawBfvw+EsoSglOkZh3C48bf6duXa7F7E27REKQbGXBMFi8nFkY8258xk/HoM/XE+IuvfPRCG3h/kaRbjQcnrYtUUPCFMT9Ruoj+0w7+VLJ0fdcuGQpjj7iozMokeI9+w3JLOGTkxH47f1hOHk1yuNaCjFJaeH3CE2aBMaA9fo7woSRHEuWHyS7qEBqBP7UctKjRttyRKmn+tPc3x7GstiuzBINTf9Oner/iF81lKzV0AZJ/mKZE8FBRvKPDKbYX7bR7FzTiARg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XIq7rrv7h2XrKf6l5lP0CntFM9n/I2KZ2Ye1NrSxEgA=;
 b=JQkJI2OtIGG/f7JwJ/75pkBaASf5C7rxb6oFU/rO59pfGmBw9o6oPSl2mHXMXvKag7Xf3CIj5gL1xyIoeTR6Dh0Kb2gPkk2Ek5BhtBjueKWylQww8cPWrQ5/vWaJvLRlpAr6T/X4zs7aBtsd+3TxsKT3UP0wXjTKWCWmo6saw4e/V3K3C7Kd7ouTWlAiof+TyWHExW2LqzYcDpQKKJZb988Jk115quPl+428JlJnx6WQsSIPc0byIozAcT+ZxoGuKRzHkXdApWW8QmYCIXwmMT22s3GukLxjEk5MMHen25AUf3wzp/3BsifyV55rIPXD9RYytnRUMLa+UvGXArOe4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:03:29 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 11:03:29 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Gote, Nitin R" <nitin.r.gote@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Summers, Stuart" <stuart.summers@intel.com>, "Roper, Matthew D"
 <matthew.d.roper@intel.com>
Subject: RE: [PATCH] drm/xe/xe3p_hpm: Add Wa_16032579288
Thread-Topic: [PATCH] drm/xe/xe3p_hpm: Add Wa_16032579288
Thread-Index: AQHdjU6+9bKuaI3EJ0W4qwdwCHVcz7dhEazQ
Date: Thu, 17 Dec 2026 11:03:29 +0000
Message-ID: <DM3PPF4C596432855123875D871BB558698815D2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261216115451.37933-2-nitin.r.gote@intel.com>
In-Reply-To: <20261216115451.37933-2-nitin.r.gote@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|CO1PR11MB4787:EE_
x-ms-office365-filtering-correlation-id: d8d80a4b-9e40-408c-d2f7-08df5c2d61d1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|56012099006|261009223027099003|38070700021|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261021121427099003|10067099003|261102130727099003|261102123227099003;
x-microsoft-antispam-message-info: Zqulcs7RMCWzILMjixz3CgGJD5xTIDhmDqru1GlkqGKa7H+wPAC0XZtiNi0+ePvDQrTkps5khYoI9RByykqMiWY0OiLhLDQNaNrGlCjb+Jh5nQ5n6x3GAQchBkCj/Bj7CGFWCImcFaWPAwKIO/Eywn2577OE44QPfu2idSBccFpRv7CcWDha6f0RCYACrnxwgiGlVQFxaNOCKHO5LVBYvnkWQMGnjPPGfczTlYPkTw05tVbnC1mZeoWeKSbT3vYQndmLRH5XpBuJYn3u+PqbzuNkbR7pfHq5yjj1fT2crAYXOXrgVIyrodtXcZ+hpxo1xamwnrT7gwwOi/K65OZLheWNXUva8FzqmO8obtjIek3ad8pdDRHPk1NU42oaQkjZIxWpcFuBBjtmqJOPNIxzufFBGp72vZZ0iGyK6ARi687ZfiOk/hFXkQ3Nc76w1o/edBLXU5h45tBZ0bsO/AP8paMeTzEjY09IupF03qGdTtKmrf3T+e1GcNQy+z6AwKzCKW9avdKwAnuNyJMBbd9ffRWBzvT/65DB1R5ldOcWipsfvn5XBiCnmD1RbJ0iBdTVwCCmsPWtXw4ppPwZpy6/xFnQDLA/pyR+PcxjVGOw5AP9FA/VF9STzDZ+DuIrdJ8EeDfebeJu17xtvi6Q/JxequWQW+pfuLR9Fgqy+5g3BmL3+gcrRwZ/cHCPWoZxl+5lo4mMesBcirBqLzOHyxGGSIBFMQ9ti/R/QeKvM9MUSwI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261021121427099003)(10067099003)(261102130727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ISFf2iqJVOP2hEJ5jxHt71gXwT0LzzDqo04S2lqF7mTj7j+kCxWOriIkWt51?=
 =?us-ascii?Q?S0+NqdJIja4cQVMUGlfF2Lfu6jkJUkguczAZ8BsLP5d1wUT5b6zdArrXlKRA?=
 =?us-ascii?Q?dDnrjh9qigJYc2AE8MNr5jIXI+mV/rAG8fRzvL4cExyGreSgsmlYd0khwSy3?=
 =?us-ascii?Q?pBxa996+QiNNM9nuodhDMf1BrMDR3NZ2sNRoazkwz3DIJ0KO2txLpCTiiqJT?=
 =?us-ascii?Q?VMGwTxr3FnFOvc6m1I1BqgcOgKLVUJg91un40h+guWExxJJ4lP6HIy1OTNjz?=
 =?us-ascii?Q?DPTb/JnJvLov/2pm6m8NK3PV+DpMt2ZdycaZLK/A63hsEoHAT5jpac85/xir?=
 =?us-ascii?Q?QL721H+YAViHnxJyyBUBemJtGma6uCJq8Kk/W9PisShLL6Ao3mcLZdDBtZQA?=
 =?us-ascii?Q?F7Kfz5y0yBc21Y2WMmkrI0fn9u//DoAjQbV4wZyf1wETA0JITsk9RnLsbNlw?=
 =?us-ascii?Q?eVzWcsNpL+NDamlfk3+6PrciqK8d1+5UiL3PQAo5CfA4Omkpf9Fj7MwiD5co?=
 =?us-ascii?Q?E7pY0EgndXgnH4pjY68546ZXqZpfnsd7Ylm/Hfn0MTo7/qfaf9+baqJAahU9?=
 =?us-ascii?Q?ss46BZwm//o3VxtvPvpHS0es/tPj/j03Gzyl5Hx54Vst62ouQH3r8sMcP/uM?=
 =?us-ascii?Q?io90RUOHEA8ijZUB/0bNAnJ2TeW8qUBiULqPa11thnvqbtDVgeOc10o7A6sX?=
 =?us-ascii?Q?GmwloFOQ836iLWA4K28XgwdtQz7V6G04CewO8uVW62C/4FRD3zLRzS78A+Bu?=
 =?us-ascii?Q?EiECX4XYZDHCVmhwK9a5bGWjhZqPJRXM6EqN41fOv4wnHX2DzdBeTcdlIV9o?=
 =?us-ascii?Q?+om1ZEreyZQo3h5pQ0Kpk3sdcW72wBn1Cs4pVYqwvX3wXXVryNdcSOxMEigG?=
 =?us-ascii?Q?+VRViNTEdEqpSC0JWMboDl3vwlOFyXTAs2IeTaQuwt3dtyS33vGzeS1mZ2oy?=
 =?us-ascii?Q?HHuh0mpBgd0F64A8Kbw4WjIXnaujGcLXXudyz259pFSyjSgNULhvSsMtAiEz?=
 =?us-ascii?Q?ihIWNygoqbkQsmwQps229OgEHlXzJLsZW2rmg5e/e5mmrPYx2KHwZJFZiNvk?=
 =?us-ascii?Q?r/myauvU4MYaCom9ytdreB2fPodlDjHUUCq6evfMp+ulHw7bZTrGcN9kmER8?=
 =?us-ascii?Q?VjIWCB76+lIxRxS13/pEj49t4vYArQsIx1X2EV2RVO1gxLWmIN318uM5Yutb?=
 =?us-ascii?Q?HeIgDFJSizWGOIV2n1HDIjQfX+aDp1hWaPpVaj57gSK2tYGqlWt9zpSKwVgg?=
 =?us-ascii?Q?Dstjk7Za+mSqqYV+jIPxyRMeXsgSta8p4fKMix0JgjZB8N86IC0RX09lavE/?=
 =?us-ascii?Q?5RewNa1901bjA5GfIdsrWqVE2ESbWv23+4BxN1x0W/W34rQvd6t4oAof2PN7?=
 =?us-ascii?Q?2ukfILZlTd9CpEui83KluKym1MTAad49OtrSmuMCbiR5O/aUsMMUHmAIXNpP?=
 =?us-ascii?Q?GXOPw8aYv3Ov5/c/KK/oE0qEPActPxIz518h4sqPPFocSUrfe1u5V8Bm8vnl?=
 =?us-ascii?Q?m59rRoGVcHXrKYczIGxaKHYZ/dSQzgCZGhfz0ZsRBecqqpLXSRpK8puGukuy?=
 =?us-ascii?Q?d9cHXWnaO6OInx9mEX+5XNUx2Ub92vikGxgnH1NYmOZI5vatnE4p6TnHsEZq?=
 =?us-ascii?Q?SH2KBRjtayQ9d546OIGl9MQTwgtbrcrUhscCAAlA86fxMUIvfB1fL4r7PUpF?=
 =?us-ascii?Q?R6Nt0pDK4AfKaJMBWTn/RTK8UBgoktifECIwMdzX41kDdAYmIvud84dZNLzu?=
 =?us-ascii?Q?65HlpRMvJQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ENwq1sBktT2xCYkwCtD4JILJBnlYn7FJAQZ8rVhwnKcrBgAVYm/F8rNi0eifmpre46WMZ+yjamCzUZVBZLZ/VHHYzNA9t/BKYHYbDEyGEkgdn64jXSw/oLPdCH3cm5fZjfb4H7XFFpXoVpp/IcGEqYn4Q6iW+W+/QnO5G+mxPUWKF+wQ0AUnTv7n22YNKgiC/+kglyU7K7MnK56QLli5+SyyBlwr1jbjxQVO3gYZxjKWKo9CFf5DgiaHOIJnTfOZ7Y6Mu9fwwVGRb5twuIAMElX2jeGHU9rDHN5hc+/GLTPxsAlLjOPRzr/l9rmfIxJrNqulwP1OrdMDmq63zp5tNA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8d80a4b-9e40-408c-d2f7-08df5c2d61d1
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 11:03:29.3721 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8BGgQIwHHAS+IT8xuD5xhnKJqm0IMIsRYN+gpPIf5CfdYBnKXgW1NylaoFBFPUxYxocpft6T1LcQrNBefjcx0m4Yf79VcGvUgnWKfK2fphQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4787
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Gote, Nitin R <nitin.r.gote@intel.com>
> Sent: 16 December 2026 17:25
> To: intel-xe@lists.freedesktop.org
> Cc: Gote, Nitin R <nitin.r.gote@intel.com>; Summers, Stuart
> <stuart.summers@intel.com>; Upadhyay, Tejas <tejas.upadhyay@intel.com>;
> Roper, Matthew D <matthew.d.roper@intel.com>
> Subject: [PATCH] drm/xe/xe3p_hpm: Add Wa_16032579288
>=20
> Deny PPGTT batch buffer access to MFX_ERROR_INJECT_PARAM by adding a
> FORCE_TO_NONPRIV denylist entry on each VDBOX engine.
>=20
> Cc: Stuart Summers <stuart.summers@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Cc: Matt Roper <matthew.d.roper@intel.com>
> Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> ---
>  drivers/gpu/drm/xe/regs/xe_engine_regs.h | 2 ++
>  drivers/gpu/drm/xe/xe_reg_whitelist.c    | 6 ++++++
>  2 files changed, 8 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/xe/regs/xe_engine_regs.h
> b/drivers/gpu/drm/xe/regs/xe_engine_regs.h
> index aaec9d02b986..fb9271b7a8a8 100644
> --- a/drivers/gpu/drm/xe/regs/xe_engine_regs.h
> +++ b/drivers/gpu/drm/xe/regs/xe_engine_regs.h
> @@ -245,6 +245,8 @@
>  #define CS_GPR_REG(base, n)			CS_GPR_DATA((base), (n) * 2)
>  #define CS_GPR_REG_UDW(base, n)			CS_GPR_DATA((base),
> (n) * 2 + 1)
>=20
> +#define MFX_ERROR_INJECT_PARAM(base)		XE_REG((base) +
> 0x854)
> +
>  #define VDBOX_CGCTL3F08(base)			XE_REG((base) +
> 0x3f08)
>  #define   CG3DDISHRS_CLKGATE_DIS		REG_BIT(5)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_reg_whitelist.c
> b/drivers/gpu/drm/xe/xe_reg_whitelist.c
> index cab1b578ca0e..1c13dbd0ed80 100644
> --- a/drivers/gpu/drm/xe/xe_reg_whitelist.c
> +++ b/drivers/gpu/drm/xe/xe_reg_whitelist.c
> @@ -105,6 +105,12 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr
> register_whitelist =3D XE_RTP_TABLE_
>  			 WHITELIST(VFLSKPD,
>  				   RING_FORCE_TO_NONPRIV_ACCESS_RW))
>  	},
> +	{ XE_RTP_NAME("16032579288"),
> +	  XE_RTP_RULES(MEDIA_VERSION(3503),
> ENGINE_CLASS(VIDEO_DECODE)),
> +	  XE_RTP_ACTIONS(WHITELIST(MFX_ERROR_INJECT_PARAM(0),
> +				   RING_FORCE_TO_NONPRIV_DENY,
> +				   XE_RTP_ACTION_FLAG(ENGINE_BASE)))
> +	},
LGTM,
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

Merging,

Thanks
>  );
>  EXPORT_SYMBOL_IF_KUNIT(register_whitelist);
>=20
> --
> 2.50.1

