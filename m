Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42174606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dli7RQUe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BDBA112FB9;
	Fri,  4 Dec 2026 14:10:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA6EB112FA9
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796393424; x=1827929424;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=GLe+h2EIzaLpa2xhJIgvHh2g/J4QwAbtKDDgXOQiZ50=;
 b=dli7RQUel6dde9CDK6cwpS95wkY569tXkWLriPdC87d8T68GDbN2brIB
 RAM1sY8GNRyyzbzlPkBIGpSOSyBfM8UEnGOIwAOG6PPwQyXTArL7NS9Ua
 yk3+EVzhPJUph5cKlLLAv1Of1x/fxaygIj7LV5qkYgy6FYmclsK6B3c6M
 YaPzYZXyAZHKuVtaX4eDEcESiWw5i+ZUsBF7Xtv3G0WQU7zrggYWxZkAa
 cQeTKvmbAIrNQYeF9ilkFHl2YswXlNXzckwrShgKZah73YDSuFA8z61GE
 /QryAcH3KGHwrt30DG1U2zGOyTVBtTvLaP42l1IQnlOCtT/bAaiJCkrRx w==;
X-CSE-ConnectionGUID: bnAvpbZJRUmuJ8JhyLJg2g==
X-CSE-MsgGUID: RxkdOqPzTCGI62HMksc3hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5386059"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5386059"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:10:24 -0800
X-CSE-ConnectionGUID: Vt5KdI+QQdWfMbN+jyFLgA==
X-CSE-MsgGUID: dQIo1coUS8WhMlqFM6uJYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14563222"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:10:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:10:13 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:10:13 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.47) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:10:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vPTJDhaiKUefDNzF0gj5tky6xoKzGrGD/mfbMJMGoSGnSLiH2ZtcINPxLW+1np/3EbDxRIYkKar4OKQAbBKpAMxPmMIGLw35ChFhZawuyJpCakW6Z4YXD1yu5cTIwRv5IkjrBGlUKHI9wW3Dp3UWHGuGMvl5I6y55avr/MQOmdJG3zF7mzJkrLlMZKRzQDXnBHib8d9zC/PuY215EAtcaD8H5TjrL5hGIXcobc18kDL+AZR8DAUDXuD2oBSF2oqcLY8pQl+YG2sOkIyf6CdFLrKtAC6sQaPJGhu8PaX4Etth+5d88DcgoH7vvPpWfDPs2p70ZjSuskz0cO50bPHyNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GLe+h2EIzaLpa2xhJIgvHh2g/J4QwAbtKDDgXOQiZ50=;
 b=ARTcZ7yQMlSk1fHAKY+h16e/oirs5t6XFAWhu42cZl107rWN4OZzaW6lD65pbLddxoK9xojdoW3iVGpoMu+9XNYLNdH2/4WjjKGI2+CsWcj3/76FQzpsJvJSPvxKmLNXHokGzFe2tFt+1YlH/nNLSaJSBDfyhYTBXdXsFIYtDDTomqX+HhHnf2yIUcI5x2GMaIObrtOZhWdz8mR8N3YQNnhEykChDhjqW2P+KuKYA3n5zT6O2+jWzuHN3GQxPcWuv1t1A+rVYKZxbuhNrpcMjFqJWsbS2K9gOgLwY2sn7ZOSgmNXxzKfy83oQXDDCURPfK/hIqOmNRF9MYwA12yiKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV4PR11MB9516.namprd11.prod.outlook.com (2603:10b6:408:2dd::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:10:04 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:10:03 +0000
Date: Fri, 4 Dec 2026 09:10:00 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Riana Tauro <riana.tauro@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <raag.jadav@intel.com>,
 <badal.nilawar@intel.com>, <ravi.kishore.koppuravuri@intel.com>,
 <mallesh.koujalagi@intel.com>, <soham.purkait@intel.com>
Subject: Re: [PATCH v5] drm/xe/xe_ras: Add support for PCIe error component
 handling
Message-ID: <axLJuDF_bxM7PfLH@intel.com>
References: <20261203093922.3917965-2-riana.tauro@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203093922.3917965-2-riana.tauro@intel.com>
X-ClientProxiedBy: BY1P220CA0018.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV4PR11MB9516:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c09916d-cb3a-4cf6-c34c-08df52104aad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261022105027099003|261021121427099003|261022113327099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: qPyPSii3rMj03iBlgob+nQjgrNeW4SKYU5mNRBVKp+YXrhi255SIq8WhvUT/fQaNIjUvTBwnDR7UuK7kiyi2mhbhG2GLH4RsxmYqQKL5+Jd54r38aLc1V+A/L0DY2YiOLlfBmbVcOIkWbqaiC3ZzUSo+nV99hRKfUsKatWXdKjSg7f2CW+H5CdndG/9DsK2u3AXAHQRUEccPfqCQXhK6rrqOXaCMQHzj0ZnMtlrXGL0YJ392VjKAYkYURWwL5aPp5K1jj5fV7lZpAHKFomNI7gf7qiHTxwtpCGQ38/iQpixsIPQ3JG3J+DBXGb7K7nILcDW3acTkTMwRPC6oVAAZqm8YqXmGK2U5J35mv6FrAVbsgm0XgVdsrsZnSZprPqPdj5iKbvwh8u8Wxw+7eYhNpEFzU7Iicd5KzgX3uwiUCL6cNgTj+lkx03zQWUcscOJDbloNwT+LQf8DPMcmE5WyGYTlLOieXbH+Jhef/TMUsvYBkNlpL1nhYolOvsxBdyDL66AgJnNUx4vRc/12wevh/W7Kh9MPzfSb2c3qcVi2Ssp1d43/HoDFCFsgzGHe8BFe+tMDS2GJZvJpjg+AAd1rFMwwav5j5CfyItDZYH0rVqHL6W0CTrugN3N14FHv3+Qvf+rL3bWpl0Su1Enwc2Mk4BTgD7Wt73VJ3j1eC/serTE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261021121427099003)(261022113327099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DyQLEY/bkA+jOt2I0RU5rPL4Z12Bqlk4nxQM1Yv5wIL8u3+vD3nfhD9caZBT?=
 =?us-ascii?Q?emSDRAZ/jBCOgBjSnFphKyrXSc8Z/OyRhn2t73K1Sk4UKX8wygzJJ5MNG6WR?=
 =?us-ascii?Q?qrct94ZEdchxe11d8wxcauO3ZLmTigScGAVznidLrkyMG5nRetqXZFmMd0ti?=
 =?us-ascii?Q?a4lz/l6ogV/ZkMBu6ZcMMDrv1wrhcDYk2mrYzQ6LEeuXslf0+or6C8QXE1Jv?=
 =?us-ascii?Q?R5DdhaZETXyY+OWOpJTYqP4dst2Eob2BbaTTkNHBfAg68+A/JS5457oKCF2N?=
 =?us-ascii?Q?HjGLfSvMJkbZb7CWFjZrfERlIw3ps702rnNlH6jaBCukDwiREQS2LRtbcPbB?=
 =?us-ascii?Q?AV2EC5nqDZPBs7dG4K+EOfzjBBk0L3kOhyLqBoV4kOm3ewtwrnkkKDX1RQ53?=
 =?us-ascii?Q?Sq+Rey/LjtYjYsTGDCyOZYbGoZNs7NOhXfeZsH3zab9AO7YSS4OGL0h5GNAU?=
 =?us-ascii?Q?I9GS4YDff7LmbYTZJgGY01ffZWknQs+vaPMOv6uJgrEaGHIFqj7MqiwLYm17?=
 =?us-ascii?Q?1Vroq2Ql9CvdEDKBlwJpHsqEq4H125kA1c2a4eItT9o1en9HHecBomshrPqg?=
 =?us-ascii?Q?wd0wncEoBgO+Prqmpt86gWIQPujm8x7kpm5yqUIc+MHhbVizrni1bA3YniTD?=
 =?us-ascii?Q?3JfUOiaLTfyK2sJawG7Ng648s49ViDIpw20cuvUhADNlly3XpNu8K+1O+jWM?=
 =?us-ascii?Q?BV8IT4xSsl++9K9G1bpAAFODm6X9EZE8q4RHz0nUQQ/dr5FBmr1/MLF8Lp6+?=
 =?us-ascii?Q?2YllCVQrQmB+KuoxLgoCvcLbCRJOgBWb6MN3zesWb3Jn/aKbhDaFxws2KXXh?=
 =?us-ascii?Q?k64ARtX2qh5Q1rlFY2MEEa6gIALt3L2KncwCKjw3Ofy041L5q8orCN2YN2Ry?=
 =?us-ascii?Q?Pu8Wuyk3bIz1SB/bQE1mMo4pgZza9Cdm+z5Z+PnbYk/gbPBa+BE6KSyDbU/I?=
 =?us-ascii?Q?LRU/R3TznzkQrfHvrhcXI5vaW/YOgfqPq2UVmEVAeiq05eMsb3wmZKAS31cV?=
 =?us-ascii?Q?7R6abnOpEur4fvItUAdAjlofXaNE9qO6TJxMFzuw+INnIt4OMdtJ0SnsWOzb?=
 =?us-ascii?Q?G8ILR5qkL9kQKAiRiA8h7JmWpOjAY+8JRK5EqOHArEQ4LUMJTsu3RitYR44V?=
 =?us-ascii?Q?rpk89BNDgYvuSW3XUvU6vgc5tEb8s5GUv3f+QDTguxG36P8TqRQIZuOR/F7z?=
 =?us-ascii?Q?vzgPs0YXgYc3l1fNkSIl+lKzZ90iGhybglqxKnJceiVKiTlxhP/Yiz5jy0B0?=
 =?us-ascii?Q?jykNB0bGN4pEBiGNp0KKwNYdF7LuWMWMSi+wMs/pYFKTGkuUpfv5eoz4Dxem?=
 =?us-ascii?Q?HxFaqlHfaGO4JMH4iqdijEcHl/3vv4zPU3PB73RVPUY2tL9Z9lCKvNqXSeJH?=
 =?us-ascii?Q?+6dqtf2OZK2pHh3DF+V9MfjT9Jta0DmYW5Ad9wNsH/eiZhOazFkheL6yCqEG?=
 =?us-ascii?Q?pzL3aQ+ws54nr0heVrtFGyoZ8BFsxQ+bdNda37ia4lfWNFneG/GTDBHTCV0E?=
 =?us-ascii?Q?okmuaL/g7zF8rN/qvPzbj+Z9748bsBFvvpzZVordzRLaRS9niEn6ZncaDsz6?=
 =?us-ascii?Q?XLeBOYgLg9feB9ecMRm8Rql/esQcN5IEwKvivjUHjebAg31J8bVkSZVVGG7K?=
 =?us-ascii?Q?yX8iWYTpvcFJcbTdLLhGhmoUptZQoXsgHRLleJC8Xs8RIr/c5DGl/9GucXgP?=
 =?us-ascii?Q?J0dykholxRZ67xG9D3OMryw2uQ6/IdZqvBpqC0tkvDCqcOx3VIW9eIdYJCno?=
 =?us-ascii?Q?2WraIvIrBw=3D=3D?=
X-Exchange-RoutingPolicyChecked: D7mthBwHVUnbUkviZHTph6OYlfF1o5OOtLROYxvdy5xSTIBChfYcP+EAEzKuhXrkcav2Bl4NwtcF2ZCxOewL2Dc/YW15giy+lqIC1YyI+E4H/mH9FqRnZA3cUIetk/llQ9dYF183STsWnlCBJJUjvQzSWN9vwIp8cVDzHK53Z1T1lBy5jgy2nE1CKJHkjsFWwhhaPw/EThdcKzbID2JYl28PoOZeCtwH4o0hrpc6PqIOTAWTmicHOOrzifv/HsZLBGqeH/+HmOTX8ilMNcYFTZ/BQVh8D+XtAF0rBeGN25Wj6SA5QVy9p3E58O+ZA1rNgFTFcwgHOheeY2nEm6PTpg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c09916d-cb3a-4cf6-c34c-08df52104aad
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:10:03.8231 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U1Owxn6SCDwOk1GYL5wjjte7k/63fYuoAGA2KYzde7WsSTfgCwyOEiV9yBuhdFo0vLNs2wuZvn+5Iz8qEpcEfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PR11MB9516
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 03:09:23PM +0530, Riana Tauro wrote:
> Add support for handling PCIe subsystem errors. PCIe subsystem power
> management errors require a Seconday bus reset(SBR) for recovery. Treat all
> others as recovered and take no further action.
> 
> Signed-off-by: Riana Tauro <riana.tauro@intel.com>
> Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> Reviewed-by: Raag Jadav <raag.jadav@intel.com>
> ---
> v2: add mapping to cper severity (Badal, Rodrigo)
>     add abbreviations
>     fix punctuations (Raag)
> 
> v3: drop fabric patch
> 
> v4: add global_error_status in log (Raag, Mallesh)
> 
> v5: rebase

pushed to drm-xe-next. Thanks

> ---
>  drivers/gpu/drm/xe/xe_ras.c       | 16 ++++++++++++++++
>  drivers/gpu/drm/xe/xe_ras_types.h |  2 ++
>  2 files changed, 18 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 57d3f4b92fad..4001560b46b0 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -691,6 +691,19 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>  	return XE_RAS_RECOVERY_ACTION_RECOVERED;
>  }
>  
> +static u8 handle_pcie_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
> +{
> +	struct xe_ras_ieh_error *info = (void *)arr->details;
> +
> +	xe_log_comp(xe, ras_sev_to_cper_sev(arr->counter.common.severity), PCIE, &arr->counter,
> +		    sizeof(arr->counter), "error detected: 0x%08x\n", info->global_error_status);
> +
> +	if (info->global_error_status & XE_RAS_PCIE_IEH_GPMA)
> +		return XE_RAS_RECOVERY_ACTION_RESET;
> +
> +	return XE_RAS_RECOVERY_ACTION_RECOVERED;
> +}
> +
>  void xe_ras_counter_threshold_crossed(struct xe_device *xe,
>  				      struct xe_sysctrl_event_response *response)
>  {
> @@ -892,6 +905,9 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>  			case XE_RAS_COMP_DEVICE_MEMORY:
>  				action = handle_device_memory_errors(xe, arr);
>  				break;
> +			case XE_RAS_COMP_PCIE:
> +				action = handle_pcie_errors(xe, arr);
> +				break;
>  			case XE_RAS_COMP_FABRIC:
>  				xe_log_comp(xe, ras_sev_to_cper_sev(severity), FABRIC,
>  					    &arr->counter, sizeof(arr->counter),
> diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
> index 63c8ed3aaf17..64fd816e6abc 100644
> --- a/drivers/gpu/drm/xe/xe_ras_types.h
> +++ b/drivers/gpu/drm/xe/xe_ras_types.h
> @@ -16,6 +16,8 @@
>  
>  /* Error bits in IEH global error status register */
>  #define XE_RAS_SOC_IEH_PUNIT			BIT(1)
> +#define XE_RAS_PCIE_IEH_GPMA			BIT(5)
> +
>  /* Device memory error categories */
>  #define XE_RAS_MEMORY_DB_ECC			BIT(1)
>  #define XE_RAS_MEMORY_POISON			BIT(2)
> -- 
> 2.47.1
> 
