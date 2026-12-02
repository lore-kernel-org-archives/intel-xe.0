Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B92606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 17:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e0kPlqHz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B6BB10E1E9;
	Wed,  2 Dec 2026 17:54:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B99FF10E0A1
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 17:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796234047; x=1827770047;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=1b4wGOhZyoIC+1h+tdWQHBtmZesIZEtsQ6z/x2odpYU=;
 b=e0kPlqHz2m6ejqUQIac9+hnQ/StumrTqn9GDEnuY+MA4RkmzerjiFDsf
 /oJTJuYts7z9DL+Z3F123s5oKXdH8sLG9EOetnRB1qL6uNW8NQu74AeH+
 7Wnde5QdUiGP3u+V72mDQQ7vDLDulipK+DP9N9K6CkdqNiDcR98dY8Zri
 XpGsBVqjLtIp8P4wbEpH9hE9bc6bWYiWATHfkhL0luQCaS97F5KJ/PGS9
 uaizfqQJzqV817NT+/zt9dO4USTbZUL8ZOSPDIKI4TZKF5JwJqV5rLCJ2
 b7t76cq2yIKSaAa5dorHaVPbWEMBGeqCNR1vEv44SOIMpwOm52uE55Z+Y g==;
X-CSE-ConnectionGUID: H7l/BGybTm+r0IcgrIS5UQ==
X-CSE-MsgGUID: UpRPbWJKQO2X/FEFIuwnlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5077692"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5077692"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:54:07 -0800
X-CSE-ConnectionGUID: UsDjBMfbS4anR/ymkLaosA==
X-CSE-MsgGUID: ngQ7WPJ4QSax3qRcuvNhKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15336513"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:54:06 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:54:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 09:54:06 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.55) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:54:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lf9VG44uwhOZ8kaP+eLKwnWiti5EG/UaJqd0NX+pqmpM/F08QMDgjyVJKsB7vQpdTzOKLe09aP79RXhHUX+9f3N9NY4YG1oUc2Z5HAlvvudIJPbv2LFnlgDeFx8ToGifTszVRLVEcx0wbuRE+oPvZDX+B6yGr4jgeXxdIHkePSgNt/GcDfgQD3Jt+etlRVeTo0AagDkFcHf0XplLTR3vJnWvROYmY28xHTOJta4NkCD6kWwjsmSTYWV90k3FWBf/RVBr8H7DU4dePH8PT1EhJsBxw86fqvBVb1Ez0wEylfYlO9ubVYzGFS4wao4bvDcns1n8B+c3hmCDCa9YG3p5KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1b4wGOhZyoIC+1h+tdWQHBtmZesIZEtsQ6z/x2odpYU=;
 b=b73RzizxUN4EEsr8F5Env9vjR78tfo7c2CbRtaiWwh4hyUPKyLEHSYJ+2q/d6lC6TfB/mbnEvEqwQWq3Wr8FPm8Ojn/aneMvEXg53GPc109FHlI9QvG0TE4/MoBo1ICKPAOiwibbHnwnYkvyUaatxw+PTDwsDnm1bkpdNGRRYuNbjbzI4NSvMsHczjl3lACXPpihMENGcH688GKuE48c7+xRZP+L5OrCKi8cXdQb90a1PxfmrRnDlGPPUmpBujGnzmAdrakM2lf3G4v7GYSxxHH7+LjjvqCvkQuDB4BEeYccw9C2WTOpcNUJgOnqBQ2NPpp7DEV+oekDJop50NMz1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB5805.namprd11.prod.outlook.com (2603:10b6:510:14a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:54:03 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:54:03 +0000
Date: Wed, 2 Dec 2026 12:53:59 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <himal.prasad.ghimiray@intel.com>, <tejas.upadhyay@intel.com>,
 <aravind.iddamsetty@linux.intel.com>
Subject: Re: [PATCH v1 4/4] drm/xe/ras: Avoid duplicate logging for recurrent
 DB-ECC errors
Message-ID: <axBbNx8u4NCZLlcj@intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-10-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202115714.2320298-10-mallesh.koujalagi@intel.com>
X-ClientProxiedBy: BY5PR03CA0025.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::35) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB5805:EE_
X-MS-Office365-Filtering-Correlation-Id: e5421b6b-6c7c-4fe6-f4d2-08df509d407d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: UF6qu7lfxfZ0/k0F2GxNSRdjiAdEtRyHjZ6eQe6AWhkBuBI9YplV9ucvmQyDRJzkgmytSvmUIRS0CS0uIhK7amARey602In0oGY3NfZ02Ys6ZfaWjahWk3fglXOqRGK+82v6vcEY1cUehk6kZssuh15jQ5z42dRUJV9VF67CouzJeMxeY+Jpp4gyEoISsZOV1WTVHfLTRQWQ10X2nQPKvECU0FHWeiZYuGcGbHbFJxbkqsjtmTuYAbnThV4GI6JVOQWBIeu3cu6vbSE9a3MvRJfk2lcCVISZW48GCUf12FVmnLbMNvz+CofyHGqbCcZ4qhB2rAJ/AViAvWfzHTrmXZo1dYF1I4Mmg2YDBrxVTSLsw8fRa/oJqSMWZP5gTR7mYEVGpsm7WQYalraS/LX7fdIDY0LagB5Yfi6Mj3VhLD+UECCHXIK+cNuLHwFJNkhULBoaggonO6VoYmeg1OzAfZvzBEGg3FsEnQGhdLvcUhLRsBzw5hWTwYTc5KmKOOkcr3xccg0DKsiZHOFyfNJx4YxHGqxgzUAhzgiPtsWPAvMPkGprH+E+gWi1/5WCAP4E89bcCRXCzje43yPNFKQ7G9kgSKLpPvq6h6ewTCSvxQcUrwqGrB9yGZlXQIq3aVyY6yt137K4dRJgXPlfJgOR7X0Yj+oCaMpvKHPsVxnNlyA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gYLGjPkKk3VdMp0W7DBlauSs/TCvhJPXZ9qAm5oVthVB0kM2bugCPvpI+DSe?=
 =?us-ascii?Q?p7CmlFiQ5U3o0stVznkn0CQUKxmk0Hw+GDdRTmCuSNfEGmdoY1dX6CRvGcRz?=
 =?us-ascii?Q?Ns5xArERJha0hwnw/h/F/cFzpZtTnOVU3y79k3siC5+pLECHcg/XxWOOQfVs?=
 =?us-ascii?Q?gwlqgde3pegok3/GYMGvzsczgqE+sBr6vDinp8ATuoVJriVi6ieERbNGIyMU?=
 =?us-ascii?Q?8Xhw6WtsASB9ctbv6F9pfMn2n/pgKWnny0duU/OLqcmeXg2jfZ+W7rHyao5L?=
 =?us-ascii?Q?GFak/zb9BcoJsXkCr9LpgROnQgB5rWk3Pw3kYvKb5/vwkWjpMkvMFvzGaJYO?=
 =?us-ascii?Q?C0i1EmVaVdGLUAe3uXrujZCu3ENNGUxEkBNQp/o6z1rABui9zAtEHi04jDnH?=
 =?us-ascii?Q?wYUPz6iXjWM8e3UsjRgKXq33w2N/tqhYqFUlvrqe92qsSZJsC42mvvnnSBKS?=
 =?us-ascii?Q?ouh1d1CnXqlHvSIGo6Omb0Zb6jzo8j/fuFNGaFcsT2nP4VWLbhUK9YsClpMX?=
 =?us-ascii?Q?m4VnLRbruXeHm30DrdZji6mMfzdWoFZYdx0vkQwoqykonfaACvSwEBAfIy2P?=
 =?us-ascii?Q?SpttdmAwEaiXkGqVI00hUYJIoJ0Roaq1MvMF7Vb4ukfhl8rvKXeRMmlx+MSM?=
 =?us-ascii?Q?tT1NEZpOCOEk6iL6TNnStKBKCwjHXcHWV9aYk4zrMZi+t+1C0/XQQt7NBdnn?=
 =?us-ascii?Q?O90O0Cggp2OrK49kFsek0goCnhtZw9IayhSUGAoSt/UdU1gC+6CScf8w5F53?=
 =?us-ascii?Q?VtedAlgD49tawGsDMSwMykza1pnrHJ/qOINeDwHk4rsSMFXtVaWX7w1Mt1bk?=
 =?us-ascii?Q?zOZorydOJOWc9NFuFpZv5Z2+hIeGpaNZnbF81mc8hidYVZ40FUfBOQDXHv/r?=
 =?us-ascii?Q?ZwKsv+K5aIjvOTaiKtG9QWKajRgHyl4+Cwya4Ns3907ULNFBXjcl9iiYihks?=
 =?us-ascii?Q?QHL4mrnJbd2cPncz6eAqI2DF01xJ7OKXkZT7k/aRDavMrkdrw+2hBSVjs2fT?=
 =?us-ascii?Q?fOHDUeGbTI3FHmAIhnn2p4IzAQyWMlyGUraiPbbhoUVqdrqKBoAUcCQAKg02?=
 =?us-ascii?Q?4CBlbPIPXpr1HkuH4hF93rtXoAp18AReF4F0odyUs39NnOdFJEN5eEyLLr4y?=
 =?us-ascii?Q?Nm/lztc2CPw/gOYgzlCdLjo649zcsHdUcTCMc87sBlkCUyxKxva6aqLdpk0a?=
 =?us-ascii?Q?a78qSsDkWybxxFCuUmjK8AmHev4ebAy/nzSebiqdpkU0MeyU83a/++2I1FJK?=
 =?us-ascii?Q?zAPN4rVkfZqJT33fevJO4TMpbnPnheNMqX+Ic6FSmaZQTBhrZ8bYveK9zX+n?=
 =?us-ascii?Q?jAIlcUzUwMeSTfngOsUUmleVHRPtOQFxf7AkhgoR45DS8449HnhokdGJMG1j?=
 =?us-ascii?Q?XD91BIPvC5hoaIkDGrvdEm7QeucbNC+LY88Kr02CJ+MetW4+44tk55RCBqmG?=
 =?us-ascii?Q?UM/o/vEqEbFiJrgzZb8ScG8JHj5DSDNzNppEvW/8O5Ev+NZ31T0akZfXQhRV?=
 =?us-ascii?Q?SEI8hwts9OC4pPlyX8xLmNY4pRyDAWpP16dzI5PkplnBv0tpSWfSrH+Vszzw?=
 =?us-ascii?Q?PQUhUBaYUK0Cx+RvHmMCgnGkh6C8yPtrY1fEXJENWFsEn5NU+F2jyc52pjqY?=
 =?us-ascii?Q?tOPddy1FIvFyzuSMFNcvfdw4Zmb4yK0sN2x5LEinZIfUl22EpTCxqMESXoVI?=
 =?us-ascii?Q?VW+dDgmkdLdsEWvgUghNpmhjOrW2nvD9jZLWOiwjsVcrwy6njei4HsCnEBzk?=
 =?us-ascii?Q?VLYQZXg2cA=3D=3D?=
X-Exchange-RoutingPolicyChecked: VJh/MQAGKa8TYlOQUMS7uuF28XrTPOCigym3QJHHhmmpG9+HP8/TuJUKUzbATWwqjtKMCvEnXdnJO5Y1q7Q4PvVrhpPwFOn/WZM9vopHDTM4op1gQsqEZdx3AHc5s/eRWsM5zrt0HzqqrpBWTgYHk8SWjtE+9EGtJck9iqwbve+X4Q+djVMsPagGTdURA5t72lahwvvD5bZvKyT9Qs0QbKR6rP2nvUzaD2JNeyUonOeSUWEbjcBjD9IBHoOrWe+QLCcRZNhIAzvwpKidDo5DP2kNaThvSTyX69pKCaFpwttdrZp1qaj38qax87nHKgq5W9YdpmWmLdwJdX2GM9z4YA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e5421b6b-6c7c-4fe6-f4d2-08df509d407d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:54:03.3825 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2FJHuwvL8o5x0DA9j1q4nUoWpFWB2yQN6+RDPns/dws5DAYe0M/0tLkxaa10Z+GdoDuOWtpES7Sf5I9UeuG57Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5805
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

On Wed, Dec 02, 2026 at 05:27:19PM +0530, Mallesh Koujalagi wrote:
> Repeated DB-ECC errors on already hard-offlined pages can generate the
> same log message and CPER record multiple times even though no new
> action is required.
> 
> Suppress log and CPER emission when the repeated error is handled
> successfully. Continue to report failures as before.
> 
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_ras.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index b92295539499..a36d3ca95fbd 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -655,6 +655,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>  {
>  	struct xe_ras_memory_error *info = (void *)arr->details;
>  	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> +	bool recurrent;
>  	int ret;
>  
>  	/*
> @@ -691,11 +692,13 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>  			break;
>  		}
>  
> +		recurrent = is_recurrent_db_ecc(xe, arr);
>  		ret = handle_page_offline(xe, info->sw_address, true);
> -		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> -			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> -			    "Double-bit ECC error detected at sw address 0x%llx\n",
> -			    info->sw_address);
> +		if (ret || !recurrent)
> +			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> +				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> +				    "Double-bit ECC error detected at sw address 0x%llx\n",
> +				    info->sw_address);

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

>  		/*
>  		 * Wedge the device with a bus reset for errors that require SBR to recover.
>  		 * TODO: Trigger SBR using pci_reset_bus
> -- 
> 2.48.1
> 
