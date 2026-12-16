Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053F3606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fu7+YbuX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B93E910EE7F;
	Wed, 16 Dec 2026 18:58:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B425C10EE7F
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447498; x=1828983498;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=POQCAlypdNt4DNKHQ1EOdQzCaoKsZS6FRRylENCh2Lo=;
 b=fu7+YbuXnVc2T4ZZFG/kSWI7HQRUp2AQKASvKu5V9htt59BKtcBqAhLZ
 +FTwmJLFsIezMa4SeC1AyzZnoOozrEjIFe5YFpl+UtDEjCv7Tx26JhL67
 vJXfAnWVYQphcDj4fuo8fniifPpj2IB/wgRIYKqXpi2Ilrq8Ytz4AuFxj
 Dvg6XTnKBG1wMfCzmPJfTUjNy3Jqc8PaorcpOsjJRD5+SOMzOmrjIUFvU
 SOM5sQ5y2jZp2QGiRywyNdBCdXQtw5fer3qtJFdNVXiCqt7Kc/FGLB0Wn
 FhXF7AccY1Dp6G7DRDMuL0gRcYbOFpgyeuYGL+AZQzfq6EzP1WCQhlEiX A==;
X-CSE-ConnectionGUID: 98wNeHG8RzSiIPDnxFHEiw==
X-CSE-MsgGUID: ysGH0e/HSA2bISjYxORiTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6593929"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6593929"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:58:17 -0800
X-CSE-ConnectionGUID: 5vBzLV6FQ0uj8jyMrrk8NQ==
X-CSE-MsgGUID: 2z73uawOQvywqxhF6adU8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17541669"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:58:18 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:58:16 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:58:16 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:58:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lhJwO8YL/Ct4lQECxPU50mxs5+dQb5g4J6qHHjF/A04q+7tKelahADSFmMnoTX+FVoDwIGjl7Ybk4HOihMd8+P/rU8Km7HQxBmADzA3mQIE33Hz0Otwjqa0pnifnyc3USss4u7PWtRyLemcSrli92+kSEiHcZ8FwSzVoTFofct1iNYvHv151pz3Xefvld1FqorosK+yIcV4dkZQRqJ9+PS3mhZKDdakC5uIfzauhi7XrRMxD2LVgdhxaWDCNd6gpHkDj/uE20w6RG5cieDqfjfOPoF86pFOOF+oJtHBgtRZkeqVJ5ytu08G4kjffO1LCd4oLyMkbDs3KWVZHBAtqzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=POQCAlypdNt4DNKHQ1EOdQzCaoKsZS6FRRylENCh2Lo=;
 b=r2BZ+C/3StMSb/1uQ1ZtBXHxjIbqcPksii+60Ou1t6ahlXz+HOvzU5DzxKenuabK2PsrXJx2ZfXV+3ccCteiWWnGtg/yZ/PQril67Iq9AjaxGCeOKjojU2jHGKJ69jMdzdvXqoIxNnXdKBYIaKlUmY14fhGGq77fgptBmOvjcTh2qI9PGtRd7z9xoUoqmh4/eceo4uhcGi6PKmD43iWFGQG7HA0nWYZ2vwC5qrXogiPqAPWxsaozz3+74PBJ6DXMxhdqXDhRF1fKrWz2UvMTRz65OqDn5wUKc56hsi6bX+fVAYX2IYwmpMsZGs29s3Z5rms1gbxKR3wm8wW0yx5qgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by IA1PR11MB6146.namprd11.prod.outlook.com (2603:10b6:208:3ee::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 18:58:12 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:58:12 +0000
Date: Wed, 16 Dec 2026 10:58:09 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Nitin Gote <nitin.r.gote@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Stuart Summers
 <stuart.summers@intel.com>, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: Re: [PATCH] drm/xe/xe3p_hpm: Add Wa_16032579288
Message-ID: <20261216185809.GH7214@mdroper-desk1>
References: <20261216115451.37933-2-nitin.r.gote@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216115451.37933-2-nitin.r.gote@intel.com>
X-ClientProxiedBy: SJ0PR13CA0065.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::10) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|IA1PR11MB6146:EE_
X-MS-Office365-Filtering-Correlation-Id: ac41dadf-1d0b-4aee-e3e9-08df5ba6883b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261102130727099003|261026121527099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: rDJBi6R+Su72Eks+4TZf/JmONH68Wtqedf+7soHe+X04rem+hAUsUSIQOXefQA0xQ+RF9NWW65DJIiRl1VJP4aHpHjMKvTuerfHxYrapMeNqSPaFM2gwZMQYVpTp9kO21noTthdY/82MmKcqJ+14HP6P29G63H5hER4opA7xmb4MPehsDyV+9gCYMwMiDOU9B9Fghmu0lqxqCa41fczoxevokAwsd4L96qCMo7oz39eBxMH6MUtzaKIrwF4vS5Vy/fJdjX8o00U2jatfGprHkpbu7dPRlGpiT7r6i8In/x2cNVaCbDPtN8OJhS82iuVFx0c2HKjLvjXQpqbVjRCLXQTi3IniuqbxPDnejhzxpl9iEMQXkgZ21sgRXH+OPVsv2wAdgC/4kS2NcZmoom2Grf7gTMOwzkT+6knhJOhnUu4JSMrgjlDGJb2IpxREBkGAdOewBP88rTnAPbm5ZIlt2Ci/49ggdd2O6ttujwomXicGKX3rSALLNlUjmwPPDMZpN7jox569YVYzCxvKdGxPmOeKesMR9N1cGF0CnOnOtNiTnk2XBVlrmBQJYmG3aA4Cuu6W97wbn5NdLmSPPXIs1txnqNfVyxvwrO08o7lReVtjh3nIw3OmrbVbIX5ckslEB4iIcot/KA7/9VGA0cNPOvn1L8tNsIQWlZie9+fx4xw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261102130727099003)(261026121527099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2rMje/v4ppzDuyqS0kvdfivWWjSHJQDhzv/qTJcAxA9bryCANKSC7XI9uEx9?=
 =?us-ascii?Q?jvFsTDpEUYtQJtq10bHFz2ftG4QhyAdkfNof5u5RvtX4jMIv/R0uBZ+UAiGW?=
 =?us-ascii?Q?Oggl0BHBUP6vQnGVcut3jzxXMevXHPX8TglwQ8/VvpqFCu0VMeNSWh5BfQ+5?=
 =?us-ascii?Q?V0CmUh2UhJWcf0lMX2NToVrpEssB8nk+oKURp1+8t3kyE99QDt8IBb9CXz8x?=
 =?us-ascii?Q?GFpA4JMjCS4D6uttgyuzKk659TPNhyj9ImQgIjvjblBC9726V0cjytyL13iS?=
 =?us-ascii?Q?F2H9D79L/m04Kv64uHuYTyN1DnV7Er8895aqui6IMFkA4esjblrNpu8AJ/uz?=
 =?us-ascii?Q?voTh/L6vxhEZTZmj+ZNN07V/Zoh7WpVOvqtiiC44wJEiWzDPAEGmnz0aEALb?=
 =?us-ascii?Q?ad9BHuvS43VlkTy+f9rsTCrlhxzH7ckhVMvxdoLHx8wKRAdvTFPbSbzNQPXy?=
 =?us-ascii?Q?6hZ6IPNZBx6+eITLNFtgwLqxH6DtB0ikcDGcwHh2x68/2Pj2SR8aY639t9Ya?=
 =?us-ascii?Q?sGegAr0j80jtFzy4XaJk/HaTENP6QFUSw2EDap3nuWqqTV1E3r7amMZ5xR9p?=
 =?us-ascii?Q?GYgWhpSZgc6wWdcCvyiRudA5OyRTTpNY/olfqzsrEqZferYI9SYnLVawau7r?=
 =?us-ascii?Q?9LUBYqt8Wqe/413P8BGDAAHJ031sHvtwe1/kXK6lR1Skafo1JnSR121lbTOe?=
 =?us-ascii?Q?3DZb1gkxZn/EZnigXBcItgyL+oLHgar0be5jzTgvbOOb2ol5DMd6OB6Gfy81?=
 =?us-ascii?Q?GrAF0zV4j8J0F9m8X1ktA9cTD6CNPFyM9btK+oHTScCE0KCp7yp5e55DHj3O?=
 =?us-ascii?Q?7m7q1N/wV0JcxSmx/iecPuiH3J3bzg7dp/qpY8R+2wgVh5dVk++5egGTWyFL?=
 =?us-ascii?Q?R0aVNuz79wOR0bb/+PyRQqyiP6NlZmP78XmcEHm5zCk7R8daIB7hUjw6o4QQ?=
 =?us-ascii?Q?eCY5ny9G7HbvmR0+zdcGLClbaEkSXUfHtzCmgUtbPnaaxkW35qmW089nhkWN?=
 =?us-ascii?Q?UvtNlE0u38spaKxEsP7pmiNaANJwOV9vTIYeTqVtc3p3j6AZnoguBRoTcpHO?=
 =?us-ascii?Q?eB3+PTjdzGBzAOOi7BE9nB0eIECIZpMBNqqUoiO3EKscxP8h8R3KuHvjNd//?=
 =?us-ascii?Q?bbhcyWJ2oWCnTkqT6QKMgwPlL8RXr6/lFRFrA6U5QzVvnGCYHgPk3B185d1K?=
 =?us-ascii?Q?uyzs1F6usMjMDtgv8PiRj2bHvwkFdveN95SB/WQridvbs/Tv39NW9ljjNfs2?=
 =?us-ascii?Q?23qF79uZEtg1PzeDB4/HTdvlRFNM4AZTwYpIukH9j0uSszc4fkMCEL0FmlHf?=
 =?us-ascii?Q?COaKcTxcs/SK2fhpAfGE4WVeKjnwDcdzJX5LqDInLaDn59nbrECBonoiJPb0?=
 =?us-ascii?Q?CeLTcguj8GxHpeWE8PEGz3IbBzrfUCtLro9TeH0p8g+/4EIWeQH/0C26RYe3?=
 =?us-ascii?Q?n7h7xDrTGLsN3zMEJ6NDFL7Y9KOoPbjz/UJkui/xvLmRhL3xDOZU4S0QDmgT?=
 =?us-ascii?Q?uA/DhCMNQ1bitfma/CzJ8u5hkJb6Ym+8en1WY5ZbLZe6iG+DliFku4nnV7P2?=
 =?us-ascii?Q?MeDFS/JMgklFSbBZGnvL+EgHVWzipwbw9k7tgovL+G7Rn6drtVVLSeLoWVOq?=
 =?us-ascii?Q?RW8NM4TmhxPNljGXWwV3HqaJ8GeHQMdm6IX3jQFYKVQy2V3x9LXaS/pdvVw2?=
 =?us-ascii?Q?Lv+ig58RQDor5l7QWetzbLgNprQLKzMKpgss2ch1xzNITKPAUK5DyoKRhV/x?=
 =?us-ascii?Q?T5puDPsC/B6Pf8UwpGgCyD0hTgM94Uo=3D?=
X-Exchange-RoutingPolicyChecked: YBn6qZEkvlpheJTgVmze0V7XwoH5uP8HRB2umWceFJD6CnLZdfLnILQyUOl+zCXM/B0a/rSB8PtiOJZTQigy2w5+LRZ4igb6GyrsLXtyAEQxU4aBXsr1yMIjSahgyzwul1Za/P1huylqLjqwmreFegE54ADe3oTRPUeVYm0wx+gkAZeiTyJt6To6DKEdvXxc4z7dG8Sdr3xo5zSXaZSDqYLfu4cJeJH4Qz4FB7UjNtEoBYkzVE/vwZTJZX4g3AyoqKk0QtwDoUlO/KzWqfImYWJDEM5nlr8UZmy9S/JC0KZrI5bkIKJ9nwncZ3JHDenRsOHaon1A3151svHG6mnoBw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ac41dadf-1d0b-4aee-e3e9-08df5ba6883b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:58:12.0514 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zlwn9jJELgcAWs6Y6u5X0W2utbFOnVB2vrQbsOKu/jTr7Ob3Ef2YJBuDlwNB83ZF0ywtZsrWmKgD2rWLrz+DEwJZvSHDVXVQj2TWswETwao=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6146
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:24:52PM +0530, Nitin Gote wrote:
> Deny PPGTT batch buffer access to MFX_ERROR_INJECT_PARAM
> by adding a FORCE_TO_NONPRIV denylist entry on each VDBOX engine.
> 
> Cc: Stuart Summers <stuart.summers@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Cc: Matt Roper <matthew.d.roper@intel.com>
> Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>

Reviewed-by: Matt Roper <matthew.d.roper@intel.com>

> ---
>  drivers/gpu/drm/xe/regs/xe_engine_regs.h | 2 ++
>  drivers/gpu/drm/xe/xe_reg_whitelist.c    | 6 ++++++
>  2 files changed, 8 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/regs/xe_engine_regs.h b/drivers/gpu/drm/xe/regs/xe_engine_regs.h
> index aaec9d02b986..fb9271b7a8a8 100644
> --- a/drivers/gpu/drm/xe/regs/xe_engine_regs.h
> +++ b/drivers/gpu/drm/xe/regs/xe_engine_regs.h
> @@ -245,6 +245,8 @@
>  #define CS_GPR_REG(base, n)			CS_GPR_DATA((base), (n) * 2)
>  #define CS_GPR_REG_UDW(base, n)			CS_GPR_DATA((base), (n) * 2 + 1)
>  
> +#define MFX_ERROR_INJECT_PARAM(base)		XE_REG((base) + 0x854)
> +
>  #define VDBOX_CGCTL3F08(base)			XE_REG((base) + 0x3f08)
>  #define   CG3DDISHRS_CLKGATE_DIS		REG_BIT(5)
>  
> diff --git a/drivers/gpu/drm/xe/xe_reg_whitelist.c b/drivers/gpu/drm/xe/xe_reg_whitelist.c
> index cab1b578ca0e..1c13dbd0ed80 100644
> --- a/drivers/gpu/drm/xe/xe_reg_whitelist.c
> +++ b/drivers/gpu/drm/xe/xe_reg_whitelist.c
> @@ -105,6 +105,12 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr register_whitelist = XE_RTP_TABLE_
>  			 WHITELIST(VFLSKPD,
>  				   RING_FORCE_TO_NONPRIV_ACCESS_RW))
>  	},
> +	{ XE_RTP_NAME("16032579288"),
> +	  XE_RTP_RULES(MEDIA_VERSION(3503), ENGINE_CLASS(VIDEO_DECODE)),
> +	  XE_RTP_ACTIONS(WHITELIST(MFX_ERROR_INJECT_PARAM(0),
> +				   RING_FORCE_TO_NONPRIV_DENY,
> +				   XE_RTP_ACTION_FLAG(ENGINE_BASE)))
> +	},
>  );
>  EXPORT_SYMBOL_IF_KUNIT(register_whitelist);
>  
> -- 
> 2.50.1
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
