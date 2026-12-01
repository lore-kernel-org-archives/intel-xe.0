Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA53606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 21:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UO74JYkg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0877010FD28;
	Tue,  1 Dec 2026 21:10:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE74110FD28
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 21:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796159451; x=1827695451;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=SmXgWMMe7cTTpPHqrqOcOktlZHrS8VY3+ilHWsanF6I=;
 b=UO74JYkghnhEcGFHCXSN2m9Y6vQPZK81FXkjA1x4C3/eXO3FjsOcZHhm
 5w0Ved5btXD5zjJ9562IisGG19frpF5kwRj3SKvH2mF7ZeupKv3txdUWm
 syZHJ9gWDpKWrbr1H9YEtVe5QKYSo43CaYGBQ1Wb+F/leTZMxAK4ql6sm
 bWXL7HyIcaHnRjR6tQPXqkC/L2LWVqsj+olpahjOMuC8HG8xERi8X+Tph
 zGSxRFve0qfDmV7B0N1qDRwcIPV1cm3nstxaCZtEkapNb9otAJdHP5+9V
 H94Vh4X/5Y2W1r5OcVNWDrBl7XWWgQd11T1oLm1rPlV/X/qz/gw4NOZCI w==;
X-CSE-ConnectionGUID: Z5WfdLFeSnyBFbwMB5G4yg==
X-CSE-MsgGUID: tzPawCBCSuSiXSb2Y6bK0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5061875"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5061875"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:10:44 -0800
X-CSE-ConnectionGUID: sTVwK2uhR7KldrRshAvvfg==
X-CSE-MsgGUID: 1vwV1zbYSLelPz/pnSX++A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13587959"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:10:43 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:10:43 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 13:10:43 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.19) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:10:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lco+mEpWg4dimQh7oBwlupNBAExr6EgsFP6CfkfJwa/4dphG/U401MZKqxdGmw/9g5E0J45Vu/ks9crhoUlTrHmkTNMl4oHsHBTVcZd29Qiu1Ft6epMXVj2RS1bVNuDcU0rznM2c2qet15o0pNI2tuTxMQDQ1I4FWrKfIo18jhoDD3bVvWVPkY+qOG+v53h0MOv/NdiWPopkf3PeR5xAEY9xV70qm5stDFLaQUK+sqHQgwdmz9S58c0xfxQdF32kXg03PcmP2d2k3Srk3kdLnTS1VadQ0WTelxQaPojFUSUiO6Lw0B0maT+AahQY4smRX1JSluxscwmEfylYi8M6ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SmXgWMMe7cTTpPHqrqOcOktlZHrS8VY3+ilHWsanF6I=;
 b=pM8zxjT/Pf1uWk62geN3KnNEbOZ/9vuN/58Y75ky8/fi/7BY9yIAvh0e/wwHnTWtRjjQ97z2+MWOyXQkm1kNen56uh3ygtwbbsNzgccle6uB3DdLJnX6WUf3DkqBw4CI1ri76sO535nVInOwk8YoBUv25nZHkusEEhPA1RZ7XOU7k8AX7EmfPDQu6Q089sJsxY9nROcPxWx9XjyRMgY5NWll5/SdMW001rE4uuwClZwosWC1nfZYY5S6QF6GN0yulTwPsgYuT7F1XFJ/fjfP1D605kFQMzjCzbCp0rKhqyr8k+IjCeQcB7kP6jYKqRfwgBsNVwJkCKpiML8NaB8ukA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA0PR11MB7911.namprd11.prod.outlook.com (2603:10b6:208:40e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 21:10:40 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:10:40 +0000
Date: Tue, 1 Dec 2026 16:10:36 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Badal Nilawar <badal.nilawar@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <mallesh.koujalagi@intel.com>, <aravind.iddamsetty@intel.com>,
 <heikki.krogerus@linux.intel.com>, <himal.prasad.ghimiray@intel.com>
Subject: Re: [PATCH v2 5/5] drm/xe: Request vendor recovery for AMC firmware
 download alert
Message-ID: <aw83zENwJ3WdZzz2@intel.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-12-badal.nilawar@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201091109.1343470-12-badal.nilawar@intel.com>
X-ClientProxiedBy: SJ0PR03CA0179.namprd03.prod.outlook.com
 (2603:10b6:a03:338::34) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA0PR11MB7911:EE_
X-MS-Office365-Filtering-Correlation-Id: 74824c1a-6334-4a78-8e1e-08df4fef8da9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 9/0HrSWiwD89uexPCaOMCsZ1R6Goe6xzyITmme4OwVD3bSS5l8BQmQ9kNwHipj/v7M98BizH40hViW6+3Svg8PGW8B7UcTVkx58oS7ueHYzCxp7+eJPlzpblz6tkcrTnU4Jg3jmmwzH0zcis3GEuJspUvhqpV0f2ibJKf22uEUymdvMR7QFdeDGdaEfdo0p/Ei5jIN04XcCJ9QhEHNiAVbQRWd+0YNvW99Ej821pk7q8aAlpa0jWI4AsNdq7j0CRchrrTw2cmiwbyhZAvSeqpm4o4GGRzYc5CsXXNSZwPy+oKGI0/wY2YxZznjQqCvZ3MQ5acqhDHAau1Fnw3Wpu/OItbpi9qUjtQLZ5Oa4R8TGz7UyGe7H+ROOFM81ueyeyaHpMqBbE6mgLBPw6ujMv81vGm+K1wz9Rrih33lUF70m9HpGBpcwocrTHBwMnM+ZXgyXpyYi0eRBUxOTN4wVYWdu4KRr4SCXPCUt2c9YpMRzm8qJh6D9s6/sEVp6Q6zbcsNnQ/EYxGF9jGYMhtLfUBrtoojl6xTIys5EyOleVq4er6vS+I0jlrbylSJ02No4C6fxdbBR4U/lWxdeLiGaBk3z4fmuNdKGBnRpT8JmDCykAtMAWI1lGZv8Pk97+spLwP5umQbvjwB14w3ehxJBm3nDmpIqeA0zFqlwh0z8ZJ/o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261022113327099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?esfvzqJSbtcnpQgilYa9iMgMtust6Ju/t6Kt2RROWq4D3vKGiQpjnFQKX4TB?=
 =?us-ascii?Q?/q49Zsfyz8VMiAlSfc8GxaMYwwCMpJzjwPdpmuujCdIShSllC9OfGWe5hS4w?=
 =?us-ascii?Q?5F3Pm23EU+cQDdgGoo0bHt2QizKS5XgCu47VSxLBVxfOfd+OMUGj4IAeTDJN?=
 =?us-ascii?Q?zhJz6lXlLrtwJPCXCuYUXiywyEW+s1i+N80vqlMUNZUuSmeG+p1IlRvC+USY?=
 =?us-ascii?Q?OVqcKqy+bCAmPFLGfdMdIv7H8NX1XonJ+D702sdEkzAkH1HZfGaAWTgQyf+4?=
 =?us-ascii?Q?JQXajP/uIMDV6Q4nX/+sjbEfspqMi969kIWRZ3iCnEfTMzw1G6J4VM0cBawS?=
 =?us-ascii?Q?Wo3yFF040gz4o0S5xyniugrJ+UfbNtm7n1Hg7pSZpydL02wGlawc1mAW2bWh?=
 =?us-ascii?Q?845VadEHLSeW/fAiYjjeqXw4GDsiZTC6EygyU5hXMvE17HZV7mZX52+8aGQF?=
 =?us-ascii?Q?XGND+DYqk7f4p8rKSRXIdx/k73luc2mk4ENQ19wfxKl5ryQiKnqk5fz/yo0H?=
 =?us-ascii?Q?U2QlaZ9ILFNXQ16DRaXRyBJd4EG8WeYbV/RamiHM4M2PTct1BVRRiSmiC/AG?=
 =?us-ascii?Q?59E/ZcjA5d2+akgmm7ukx0Vd0Lp9oJ4DfgIlESHFcupX1DFSOe28a+diqUVF?=
 =?us-ascii?Q?8E5t6Vdp6nHUBCs1Vn3N+LzviuN5kDU9lqjUhv1MXm9+IpuftlfRqxgkpLaC?=
 =?us-ascii?Q?KPc+Qve+NiPehHXymScXFZtwZLEt5On8SYUU4OTcMWfbvdO276GSUdr9Tkdh?=
 =?us-ascii?Q?3nA7SFI4oagB+byu5bvKqVnGvL6o3ncr4jdRnt2Y0aKwBbl1UQMDNdBcsKoZ?=
 =?us-ascii?Q?Zcnvm7+euKjGg4aqUBTb6b9+Py5qCE3i4iKJj/9wKtBFx/dJ8x0W4f/SSs/I?=
 =?us-ascii?Q?VhZZCsAk4L+uCLdAP9A0dgkDoKXP+erX5fhvqkHwjXbuvaWZYorGOCSadBER?=
 =?us-ascii?Q?jbGZxt2FKhB60qSn6J/yVZ9tkQ7/nncmnXCT2AdQOaGRgc/IMqvngpd6hl3o?=
 =?us-ascii?Q?+e2lPBDnQORfIMM63VgYObUHidHNoMUn2s6y0HGOOEPSN9tXvJQWLW28SMNy?=
 =?us-ascii?Q?VRp6GjoQDDzIPxRNIF7lUAyh/OlnitP35D9KM+7Q6NPQyb8eUYYqBHGK6XGk?=
 =?us-ascii?Q?TF6qeKdVGmG766TOXknVxXNtE3dkQcps0q3p5G4gYmU8dgJBpboqX5VCnz2w?=
 =?us-ascii?Q?YsGHVx89Y8QaSJr6N9tRmEi1ClOfbwE9NM9h4wWUWitY2g6vH0GiDKttQrbI?=
 =?us-ascii?Q?IpWlBo9Gc4bRU8XHl9OzqvBDjTkJmrtmFH5M1hjMaU7NrmSa6Bh+We+FSPdn?=
 =?us-ascii?Q?K78uKQMMyhcBofjLA6MaSUp+HoWxLPn/Tsw2tpuR+jKUu+YMAfx80g+2XXFK?=
 =?us-ascii?Q?JhxoAhCD2n8ClwEcwD3lVtaHsj9jV6xSTD9hItEGC7OQ0jh3p3CVnGnGTG1v?=
 =?us-ascii?Q?t5oJjeReaEwa7bEqDX8z6cbrTC7Rl4pfKyHCCvocyqMfRX4jRYFeFbbQr6VL?=
 =?us-ascii?Q?8qjpf678mzPUe/XLOL0REG46ALikToyv6NyzSVyOBvnTgqm91Uoe1oKqdPvk?=
 =?us-ascii?Q?WhB8ArhmvSonugtWQBoF3KCIFnPxzxmGUEuvAH6gFZw9sQHooHmRbq92lT02?=
 =?us-ascii?Q?zM1pvmSlKGygR0bDfZHFm5j//+HbJhwNrTw3dr8idTwSPQPmOeilpuycOAlg?=
 =?us-ascii?Q?oupjVswuv69n+tsHkDqeZ8anBCi8nc/2jxBtkowbIxy3tT+smSbBselZvAGq?=
 =?us-ascii?Q?q3LKOXRZrQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: WAe/TMwvXLWsd8lfTGO25nwKOitjLikN7XPoTDrZ3pSdsGUE0QEbxxtlTwXtqU6WU5lUeRg57leEddeM3u5LV54HuOCeB6bkUY68c9k206GraylwXkOeCz3yA1nlUm5Rnrg5TBI8COb/mOG6JoGAKZ9ZOP+k4DPr9Rz+AbrNL39gKej29xu7FPrDxCJyuNr/arSXTa39oouo5MkEUjHU52njahO5mYKefdKhgF4LEtJGBvkESv51jLVI45vFmjn3JO55JcsOytxe8u2Nx7IwceDj53dD/pQsZj4WICHUQ9PMoldC4nsdT2JxiOWl/6MzJ8pC5G1Cxdk+h2W4jf2IpA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 74824c1a-6334-4a78-8e1e-08df4fef8da9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:10:40.4677 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zJxUhhqp0pfi3tgqLZ/nzxR+58seSFLhp3PaQOalvJVEkaZRKgYwdYByMZvOuWQEIeQM/jiUCN0NVk6zoUFuig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7911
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:41:15PM +0530, Badal Nilawar wrote:
> AMC reports a firmware download alert when a device firmware update is
> in progress. Request vendor-specific recovery so userspace can identify
> the alert reason and perform the documented recovery.
> 
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
> v2:
>   - Rephrase recovery procedure (Rodrigo)
> ---
>  drivers/gpu/drm/xe/xe_amc.c   |  3 +++
>  drivers/gpu/drm/xe/xe_wedge.c | 19 +++++++++++++++++++
>  2 files changed, 22 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index f23abee5eb5c..e0ff01b1d0a5 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -217,6 +217,9 @@ static void xe_amc_work(struct work_struct *work)
>  
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
> +		alert_str = amc_alert[alert_reason];
> +		recovery = DRM_WEDGE_RECOVERY_VENDOR;
> +		break;
>  	case AMC_ALERT_OOB_RESET:
>  		alert_str = amc_alert[alert_reason];
>  		recovery = DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET;
> diff --git a/drivers/gpu/drm/xe/xe_wedge.c b/drivers/gpu/drm/xe/xe_wedge.c
> index e48cca34d660..7d58ca3b2f4b 100644
> --- a/drivers/gpu/drm/xe/xe_wedge.c
> +++ b/drivers/gpu/drm/xe/xe_wedge.c
> @@ -54,6 +54,25 @@
>   *
>   * - Admin/userspace consumer can use firmware flashing tools like fwupd to flash
>   *   firmware and restore device to normal operation.
> + *
> + * Case: Firmware Download (AMC alert)
> + * -----------------------------------
> + *
> + * Identification Hint
> + * +++++++++++++++++++
> + *
> + * ``WEDGED=vendor-specific`` drm device wedged uevent with
> + * ``/sys/bus/pci/devices/<device>/amc_alert_reason`` reporting
> + * ``Firmware Download`` indicates that a firmware download is in progress.
> + *
> + * Recovery Procedure
> + * ++++++++++++++++++
> + *
> + * Once ``WEDGED=vendor-specific`` drm device wedged uevent is received, follow
> + * the below steps
> + *
> + * - Check the AMC alert reason sysfs. If it reports ``Firmware Download``,
> + *   ensure device reset completes and re-enumerate the device.

Thank you

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

>   */
>  
>  /**
> -- 
> 2.56.0
> 
