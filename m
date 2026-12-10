Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DC6606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RSdTHcVU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E71F10EDBE;
	Thu, 10 Dec 2026 20:36:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD213112EA9
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796934957; x=1828470957;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=fc6fICbdNwI2bM2DY9cmIUcV7l9CduAjAQJ1xTuDmPY=;
 b=RSdTHcVUnNaL4zUv7ldOO2JRKCpKvoLvxvdN0408tzFG5QrYEuGB1qZm
 ZN//bwlSrcB1Stfpp/hz3NyLtR7Qd5sBq+5aZghCSnQaUgIkFJzZ+Q278
 bXUQzlWR+OMIgdJ04Ju5micKeWBckHGUgvmkmMVk9aYSBklvpKmtvHTru
 M9VrGJFhJK3+Itce+gAYSybZGuFK+C2x+a6YCCTWkJRXNnbnVI9Nsr/hD
 r7qpNZnADNC/04OQ1GgnkCxHy13COGm3Qt9zyrN+FptIjJ3c0TTecAFY1
 rLc5/T1MI1Al4+3hvdjfS8U2uEI2ynTOa5Jp9r9eKJae0K8LILINFEymQ g==;
X-CSE-ConnectionGUID: XsNCyMcfRCasM4O4OcOB5w==
X-CSE-MsgGUID: oWiijagUT8eQ6h9k0Ywx6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5874167"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5874167"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:35:57 -0800
X-CSE-ConnectionGUID: qh6U5Al9RRiwFm0SYxLqOQ==
X-CSE-MsgGUID: IZ8ZxiekTsCnGc68QEnP8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15843903"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:35:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:35:54 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 12:35:54 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.36) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:35:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mVHIaVRpqF94LQWB5b8E4AuawmCyota8rr3Nf2yL44NEXauDQxi4I9VmMkE2WDhi11fq6Vg2x1S9uI/ZxA0ZmFk0QKP3XaG1HQzXZjf4wS/iidwJ5ewvdI9B45RXHyJnHLpojTrsIEMQu0000E0484+Z8z4qPpSi5xobYU/PaP24Hk+BIsD9hcN5sHxAJfC8aj267B+Zkzd/HEuO3JrV3GXirz6P3ZdpTEI+LOsR9JR+IjGfC/ZMRSGCejH5FAKJWD8WMW9vYX3OeugG3y+Ha/uqjQ0goWTwUKBAXMozeyxRbqx4mkzblOOuNfU9QgnK5pLdb28D0sc0pO584cq3mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fc6fICbdNwI2bM2DY9cmIUcV7l9CduAjAQJ1xTuDmPY=;
 b=OEsV0LqnX+9pzWyrOBi00Jm+t4J5zjU0vV/cvOA4vfauV/ZxB+YQ1H9/EPQ2O6AhfNKm1deHBlUUAeVeRlnpKOk2WKLnAIcZ7kod7DOCx3BnHXgqA97oHc++Y8trUkLtiEMkLvpiOR+Xtlgf014O14TWP5ecwQQle1ox+2EeU2D5oL0zZhcnxsBxKNmGyY5lvpqKKb9+ecfA6WEVavJIF+dY7I5CyV7aEshFp/5b/+QHEF42Ebk2xRab0l8tTezm9DHjb8Utxo2G8rBBOieTZ7DY3pKy7xrMeFddpuyho/1mZVxCCjc2jdZH/hsweess4bcSq/EVxoyIzA/xN5BNBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by IA0PR11MB7332.namprd11.prod.outlook.com (2603:10b6:208:434::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:35:51 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:35:51 +0000
Date: Thu, 10 Dec 2026 12:35:49 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <balasubramani.vivekanandan@intel.com>, 
 <gustavo.sousa@intel.com>, <umesh.nerlige.ramappa@intel.com>
Subject: Re: [PATCH v4 3/3] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
Message-ID: <20261210203549.GW6134@mdroper-desk1>
References: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
 <6eefd8a3a264203fd6e1da4d3557bb3e01adbc63.1796858140.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6eefd8a3a264203fd6e1da4d3557bb3e01adbc63.1796858140.git.harish.chegondi@intel.com>
X-ClientProxiedBy: SJ0PR05CA0056.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::31) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|IA0PR11MB7332:EE_
X-MS-Office365-Filtering-Correlation-Id: f9fa65dc-7de3-404d-26fe-08df56fd2e72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|261009221727099003|261009220027099003|261021121427099003|261021123027099003|261009221227099003|261009223327099003|261009223027099003|22082099003|18002099003|261022113327099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: u57ZEqQMVmh24lDsWzg2l+xxypQe3fxB6FiluN7s+ZtmeXWeg0uurXM6L7HMY2eSNSglDwOQJiDIT7Ce4fZqRgtgwb+wJ6K2bTr5ZJAqrcbJ71KL2Fvdtw7wBj/Cdh+oNsaoT+XRB+K0OVrTCCXuYZ9kvzHdM11B5egARuxsCX2+NXw6obsqpTiq32SY5kCtZ46rZqtRuN0swWmxuZBel9xJkNEseBj1a4yzrjtZqHVf6yA4zO4wsjO0BpV5x8mxXyauI1oe4ozGJg0Zl9Ihut8tY6hXM4RZ4GELpv53aWVlhgqDm2oUUfpMDEQIUyvVpqv8N1daFi58gGbVJZ+mweg0Oz/v/gtEP6PR2ChoGtBO6QmjV7+Dg0Y2RA2uePS1tU/WqLpDndg1zrVvpj9V30BOb7co+fvcBN1OokL3/LP6luuG0L/Rqs3ZRrD7+7gI0ar7F9/cn+2z2BsRXlnQYeeUMCzgnHwlSy1naYN/raInnRvx1X3BfEv9OPraqpOVO32xv0cdfKoGIKnQ+qsJJTMgsWO3ezpL2rRk26UySSyz6nas9aOoyTVQQJXTwxHRwJzeBjGtunHwbrBzr1YTjj3ilJL9+7Lq3SHT+E4PT3UZjmJKWjy5OvYdR+aHXWL2KKbw90ecnHmqA0OeZc5n8tDXgdIP0RTOIxh+LgDTkDM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261009221727099003)(261009220027099003)(261021121427099003)(261021123027099003)(261009221227099003)(261009223327099003)(261009223027099003)(22082099003)(18002099003)(261022113327099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AMSYHuMaRbRG50QtFF6bEH2O3+jtGBNcoZEBRJ2oWUhiJWI4GLyk0o7vh8+l?=
 =?us-ascii?Q?zYUL7yV9S2z8eCaLSCUFE0cemoIrKsdqHQ/cvfrjdcdBe7F4yiyx+2OK2Tpk?=
 =?us-ascii?Q?d+2YYauaXKBwCPx+NJn5kjzHnHVvrJE2LsAtiFM3v1GwvwNeex3PFS0oYnf/?=
 =?us-ascii?Q?73ICHBcxMEsbNp4YO0xh7r6FBsTouDKJfLx3YRIC1VT+dx5aXd+7d4iCTm59?=
 =?us-ascii?Q?ZrFdWiqBihzzyM8lRRPr2sCDDOfTDZHS368Om1eM4qFdqfm6wqiKI/DlcVf1?=
 =?us-ascii?Q?iRJl2pO/mpzftAXcGM/SfSmLxFZ4DTUDIujrL1izmHF08sh9b4xPrHkF0lbn?=
 =?us-ascii?Q?+KBp7JkJLwjApMVY7qbUt/nIJuXuSyRc7rycSTWBn7Vg1e/arr+wZ3ICz0G2?=
 =?us-ascii?Q?9gOSRTBDfOf8BV658RtRcPzVU892K/FddTju0AfzJNCJTTpHKab3eam0Oskp?=
 =?us-ascii?Q?hb06Hp4qPub09xGMagvykaGO9/QrHFhxlHDHnpZx5TPR+tvGix6qWXtee7E3?=
 =?us-ascii?Q?DHR5VQjIMMlagDHZmBNqDZnEeKb6uEaQvmeiFDTjSFfG+iF45eRetsxpxCcM?=
 =?us-ascii?Q?G27ClaZorO34kf3BMuwP6qiH6/DLriHqOt3yXW5xHo//RG6DrdewGwwQoYwF?=
 =?us-ascii?Q?vcLJyrn5yjjTzzXF6Jz/m+R0kOqYnmdq6qmA0b0bv97+7Q0T8P52yFkTyXyn?=
 =?us-ascii?Q?XhDiDqX+KOamRwaybMJq5J+MgMy3PzGujF8TtRi2ct855D2XNgslGkMqoVJz?=
 =?us-ascii?Q?8bh0WtJ/h+iDC4UxP7ErUHXnN/S0I+IrqICX0ucnucoH2MGFB/N2uhEQYWgX?=
 =?us-ascii?Q?2GupGKvFKr6FmfG3RwHlp18vegtJaMIhKJaoz+v5uoa/Ve6YoETgiz0WZW9E?=
 =?us-ascii?Q?r6pMZhzaW++USUce5mg957qiwkI1raBN/RhHsC3UyNW+rLpX0HZ/wvNZ1T+6?=
 =?us-ascii?Q?3J2ZW7k8nhk/gjLz615FNM7WSSWvTkjpgZpAIMf5dlAEfcmFxWnWtJYAMq4U?=
 =?us-ascii?Q?rZoN/XFkuNDmbw2bfaiSrYSiMnT4HQNDn8dN+fC+NphMB+DevVu/0zyNR4a2?=
 =?us-ascii?Q?WMcEeKFECeIsITZLeCpLScKxRGmCMno9TtAhQ0ox9R2FMF5hVNeNwqI0AOOP?=
 =?us-ascii?Q?0E50jqLzi+YwhTbJ5Jg1nZ6X77ebCXtFAuhjl350m9BN4M/GlAVOjcva24su?=
 =?us-ascii?Q?KgDHFW8HWxmnE/E03z/DYfv52zZwSH39CJY3tSKS5kEN4tLaBRuwZm4j0y6G?=
 =?us-ascii?Q?YclB+xCGpaVXyC55ZLE7AdC73gF5ec4oCs+38XcSei3iCSmwbmr7fwOvRJOp?=
 =?us-ascii?Q?G6SgnGRN3cEgyJ8A99PkujTC1CYmjfCeeRSR3c9n6izJYkz2RXVhwFwVvMJk?=
 =?us-ascii?Q?X182gZxVCniGpsrfBwmvuwljcSraJCunGqNdGmraTalfMyCbO9sCFbTPRMya?=
 =?us-ascii?Q?YmVoa6NejDrwPUEjV3R+KICzVjQLyFm+ZC8VyFZO20TLATmQrmGsL1cPRri6?=
 =?us-ascii?Q?phKxpv7glE9WYG5DjPcdWrGyCc8QjCZ8wjsk1ZiSS7G5EL0zf/lhWFWgd7ar?=
 =?us-ascii?Q?BEBEF9Z4GXb2jyUS42SnysXlmQjTQjU9SpVB4PLv8vwGGVRkCOV9UfkyGVyG?=
 =?us-ascii?Q?pEtfVPoySl7xD5tnKossi2VdcTP/qjKrIW1SNP0x7Er7YEjPm/myJ/3gg5aW?=
 =?us-ascii?Q?9ukiAeyaS/7nOFGFjHc+Vqv4izmas7XMViBLiR3tk6yPOf/X72G2BY6GA9eS?=
 =?us-ascii?Q?wyNxy5UVUDRK5BsKZ/tg0rzq3iDi4Qs=3D?=
X-Exchange-RoutingPolicyChecked: FMv4/bwLJ+s1+erwttgcno7ONWTTURXfnNmq8pzVgP1IsT+yjDvXI3tyYw5wSAGDCZPMqfVAhXOvA8uK51Yq95D49mU5JuOM2ImOjXk4WXKsu262Z23RV3EbMjJNXGVL4b6Mr7dZIu2DNXO1hDs/Gu4rbCQnsaDkDPGSIZAxRixrxITO0AfQLNLC2HcN58FWqhe/cBjHZjRkrZoOa+uVKixC8QkWOqGWznEsSalRF5QvZ2eWkK5TiNu0memJXmp6Hfsdmoi2YgDsAf2CYuvLMPIapJk7U0DrotcSam9mbbE9x4RfBKBgc1Zl7Vo7qPnpEUA3Ce9dqvPMKt1tEnbYpA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9fa65dc-7de3-404d-26fe-08df56fd2e72
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:35:51.7115 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yLgtITxYFFZfX9RmkNTRA/bx+X/Tp6DceXCasIROhjemEy3hJX+DajsMEnFUh84oGnMwdvoiCFO7SJy7RIcxLlYW6KkF7QxKfhssWtrsrbo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7332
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:25:31PM -0800, Harish Chegondi wrote:
> Do not clear the EU stall data buffer base address when disabling
> EU stall sampling. There can be memory writes to the EU stall buffer
> in progress when EU stall is disabled. Clearing the buffer address in
> the register can cause any in progress memory writes to error.
> Use xe_gt_mcr_multicast_rmw() to clear just the enable bit.

Rather than leaving the buffer address programmed and hoping that the
memory sticks around until after the hardware has finished its writes,
is there a way to flush those writes (e.g., with PIPE_CONTROL) so that
we know the hardware has truly quiesced before moving on?


Matt

> 
> Bspec: 60997
> Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
> Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and disable EU stall sampling")
> ---
>  drivers/gpu/drm/xe/xe_eu_stall.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
> index c728f8f4f25e..0628f98df394 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -889,7 +889,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>  
>  	stream->enabled = false;
>  
> -	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
> +	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
>  
>  	cancel_delayed_work_sync(&stream->buf_poll_work);
>  
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
