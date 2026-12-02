Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B19606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 17:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WDTOL7qi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CFD410E0A1;
	Wed,  2 Dec 2026 17:52:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3DF610E0A1
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 17:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796233934; x=1827769934;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=ijWXLAjxpOp9hLN2zg0AvEODEqxuyoEja+5oaRbjpdI=;
 b=WDTOL7qiWeextiN3x5nQDPTqWRloAGqY7JxMsj8c3iYTAcRGY+75Wm70
 zuxrPJ3VH7IrXqS1n1f1EnnylXO5uAl9DgRnADbfCFRDFuM8nkEKC0SAh
 8ABOo/v7j6fPbo6Y3V2Zj6owfpps341rX7uwkbLV8Gu041KeUKLToG+Ok
 w0lRqf1944WreMFnn2J13W6JhTYUeyNY11VUZXi0oJlLF+swaK4rnf7sq
 Gxzy3BFI47OVQiarj9P6VFhjglENNa1U2cUhTRYokXgajsBTNLZU0iM1i
 U9diD9DclJs/uLVwkY6GwHNYGOjRS0Ne5IppPS9aRptwg/SiFeSUhZe/F w==;
X-CSE-ConnectionGUID: /3SxchuhSgiJuP6Gd/eeWw==
X-CSE-MsgGUID: Cceh4YzoRtqfi83ZttIl3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5133952"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5133952"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:52:14 -0800
X-CSE-ConnectionGUID: TYoFoS5LQQuWDWwjXrjsyA==
X-CSE-MsgGUID: 7HEqCKSVQ5Gy65SOcK3HQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13451122"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:52:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:52:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 09:52:12 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.25) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:52:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fCn0++LOX+Bgh5O2gTA842D39iHw8eqsTZjTNA+8cHxbYTOpN6sqh52Lhjyq0b+QVT4t7HQc8jRi7NAcFLJqvFMlD8Vc7RcVTb4AS1QW/rZe7qybh8wXsFCMkcC8ch6GGCvB3opqjb3Oz2sVerLMA1Jdma2vVW2TN6/s2OZ3fHhWJdWxWXNPyTxlRgcvzTWE019TLIX9wA18Pl0syE478cCW5F8FsQP3ffzmqsms3IlHxouL9wIBj6WucV//sZu+tgR7wPXXqPTsfUVhEtqtIZ01lniQJfxkjqLUm4Ama4PtrV4hYSE42v3l7PG2gG/VQLAz3/Aw6B0LH3UIAcToKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ijWXLAjxpOp9hLN2zg0AvEODEqxuyoEja+5oaRbjpdI=;
 b=hkRGqnj8KB4K/q1COVdgSNGKXO+sVNLW8Aem7lcVj/vdytOa33Dw2VlGjo1oXfurI3nWECxgsXgzav60dMrI89kSzDo/fNXs8rKkS1Fk5EPWh+5XlXt7FHLYzKF/kHKlWo/wUgiEVI4Rn0kb/WNLKMhVYJ8idXOgcf2bJygqW3oDfqkC3/qtVfkM1ojFXs6VSbuhXLtgEblMb56/Og96BuAgBx1AahrJbCUhuhPX5qfwmWUtplx8D3XduTQPRXRuQ/PwRBsUM3aUrVMlvvGLNhnggeYYuLLb8KNW03MdZDbkY4cwFd2EFa2EYF3IyIVmm/9ktLVS2rJbWDUX+CFBsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB5805.namprd11.prod.outlook.com (2603:10b6:510:14a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:52:09 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:52:09 +0000
Date: Wed, 2 Dec 2026 12:52:05 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <himal.prasad.ghimiray@intel.com>, <tejas.upadhyay@intel.com>,
 <aravind.iddamsetty@linux.intel.com>
Subject: Re: [PATCH v1 2/4] drm/xe/ras: Downgrade repeated page removal
 message to debug
Message-ID: <axBaxbLLCccqnwKL@intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-8-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202115714.2320298-8-mallesh.koujalagi@intel.com>
X-ClientProxiedBy: SJ2PR07CA0014.namprd07.prod.outlook.com
 (2603:10b6:a03:505::7) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB5805:EE_
X-MS-Office365-Filtering-Correlation-Id: 1389e4ab-7bc1-44dd-56e6-08df509cfcaf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: WZ/XsOTkdwG0nO5KuYueH7mr1/KbgJ+SnKQ55CLPlIbDFyZOSKJbcL9RdejdmnBqsy+icb54tvxDH0oFZTdJDumLodM2V77s1HplIqCIB54hQIeVMWrSlCGaH/k880HvMr3E4ZY3KKcG/tfqaIZBC1A6fhln67VpBISF+dO345GCZ43ra/LeazWKqjzADMyKs2FA/zytL5uMIKagTZm6qvyibH+/rFv0oBbz3GhZsDV30vM7LsC3biMANPFJFsy6qZxOSqyizXBtxEyhg1oBi0V4Hnkt4kVf9OvK3DeaaUcYL+vJko4ZsKUgHhuuTIsGQiXO1neLVnRcc6hlurtVEaqvqvMhjQmCWDKE6ghCyrkKns2VcH63xdOQTw6fYqf+ZoatUhPS9STu4/W1rWmddJdfqT3o9ChejzY252d1s8X2Gr8Jm2FTXb/Xjp0uqFE/Sz1m3tHN0ta8URq1i5FP53uGon2yxo07D7keaLxGmHz5B/DgkqetI8wgri7bjp1dITIo2GkpMlmNANEXH/LJhvwWp1hHo4bLw5mAC7YRzjMMF/UAqjastrDhuOUSFtuw80+HV5cSaNgTPt4Hd3LWX1GN9TiTXJDBczIFE/Efbs0oLBsklxA0HRJLbYq+uSb7oqBq6XAtYtTf+iyxRwK58rWsIMu1mse8k29bWq8FMCs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HhDU+ngbMKw666X6VBeAVRFDrrof+B1j3468kWrbmcd7ceqNzBHh5IDdrbeO?=
 =?us-ascii?Q?1Jy52qNY8rSbh0sd0orU3+wf+rBVE3pYHv0JJQUQ1m1w+ccsTYrqHMADkHVH?=
 =?us-ascii?Q?odZV0lxgkfA4ZuJS7BkiM7LWqlLwsVKCsyZ28u8Qmj28OYHceXvGMZtm/lfR?=
 =?us-ascii?Q?J7oKBQQcW8QGfGmCl0nh+JeEcIc1/JEs8kxav2kN8qC8VWBkI3HiAHY6mBvN?=
 =?us-ascii?Q?SlnsA/7CUkdc65et/Vtw4tqQ+LARHhSI1oHOCRESWPXfhqmlJB6Dr5XGQsyp?=
 =?us-ascii?Q?iuZUWrzjIQgi7y135R7zYw+E//XtGyT+0rOGdK0+NrsMxewvPpQGp8M+HvsS?=
 =?us-ascii?Q?/nX7sfUFL3ZY7ty4bCna/u1sN1avC08s+qPz+AbOuDCOkAkXeIMiw8ixurXB?=
 =?us-ascii?Q?61kKrfsbOplLRU5oO6ReOU2XMetjm/WUFw+HpoA/gy+c+f3mv+PZy7YicEkU?=
 =?us-ascii?Q?EyOGuvAbLRt02Lo8FuowX8Tfem2OI7dAEQ4M3hhhhtT+ZM3BzBim6V4QVDjh?=
 =?us-ascii?Q?27hyfU7hHeqKWIQP6foiJp/qrwrrxAAciLND3OcGroP8pAjBjHBPLassdbRF?=
 =?us-ascii?Q?BFDlfVGaL4h8Dk2KZzFkQRewqWcXOh5nG8wmDk8MtTFlQ2ulH6kd5v7UurRF?=
 =?us-ascii?Q?GA0bTneGZEgwBwJWKjUTIFbCh/LDOTRRNJeVZW75JIIIyn0XcditsIiSk5s8?=
 =?us-ascii?Q?zIvXSx2FhFl7UP3g3/5eXszDOx6k1/rN6QIq+ym1cPjMVGPngJe+B4DViVRT?=
 =?us-ascii?Q?Z0tbJAPI3O+bAC9Or5JzOSK5P3QPa/P5QU/fBNm+mNTytfGW6Xn8IqqO2Ip9?=
 =?us-ascii?Q?Y6lUMnQvR/xOgQeml+gWr41nrMriW7TH3XQPYpLSxqFouHq3mysR4pTJPqmL?=
 =?us-ascii?Q?VwKUZ5FYvu0k+HkkYYwxp25d0XLr28IFZUduAXsAol6P2YenBd8aiFCxLx2p?=
 =?us-ascii?Q?kxIsOL9M55pI0gVyrA79NCEm7tzRCfzU+8uXzQ5vbaH7k5JKaiBGX4OsDVKB?=
 =?us-ascii?Q?QKzoLbyPvNTVMGQj1XsncOBLasqn3/5STii2qgezwRuSck53IgCQqKkZXLD+?=
 =?us-ascii?Q?VN31qPC/fEjb+dUEG1RGZnOWonxUaMa4Q7T9v2bNLkU5MKdfhxAKLda/dDzQ?=
 =?us-ascii?Q?BoSAiaMC6wQohsuyx3YDvk5ZKuCBohbMXUem+OBecjXEcQ3Qh65KrZjDLKnD?=
 =?us-ascii?Q?pJJuo9p8xQVFsBkVxyQYOjaFxNxspXNxroleBiWNcyaWeAMtH4J/vFgpWKZw?=
 =?us-ascii?Q?VhmoNKkfkhqfFqhOLZm4/ZFPGv4XeGROf+E1/p7hLLyMPMaWx9r8WaN1UfRY?=
 =?us-ascii?Q?bS7wGM2oXL/NpCUTdq6uLiYBbGlCOma7tHZX0vp6OFPd6le5IPD85M/+EEz/?=
 =?us-ascii?Q?BC6/380Jg06bxA+obTHiuaav4OJUvo6lLWNuOWiVBZajiZjJT4Wyk8tzeYZw?=
 =?us-ascii?Q?PIg+FOTzzK78EQFvulDBXA6EGbyJ39byGjBWzyWiLQwUP01eLlj35rAqTixF?=
 =?us-ascii?Q?87E6TA8mD/KkeW5S31sEx2VS12GBT2rDAVK0lvICpi96wp4g4/eAKYqUfz6w?=
 =?us-ascii?Q?o0kbEY450biT4TvjAgSmhBrQ5WATDOI7hhaLAU8OwueJxexUipu7S8daMsfs?=
 =?us-ascii?Q?K1YnjzIoxGz+pE+qkmNXSYUG25PWkpSV0QHsdFBziqYedc6gIjqQlRwad0tF?=
 =?us-ascii?Q?6y2POA3Ej2aw1K3abz70Dh0wAQukDYo3p1HGKenfxcejmWSnlg5KFoilNm2X?=
 =?us-ascii?Q?PZYvLsUYYw=3D=3D?=
X-Exchange-RoutingPolicyChecked: kfZmDuwZgcDbKcKUeZ77VJduYKklqyJ2nTSQnJjhOM6mTh3gPFYvqSwULBmncE7y2LYjgxHh/vOicGS/mhCEJNoCe3Zqg0VN6qt3OpFGfRJZxkYBLqAYTJIaUffK1jLSQjnAEoFnvJRCbCRqMCbzVwUZiHlD2j6I2hkrN57sEA4TO7JLN+IgcQKjwFUKB5NUjad3Bl33z/kqWmShXooGX0EkJM2fLUrwTKI7rjUNDV80vF7mIIMPWjQaVAhC1ZInuWWPZdoLwwYJ7/D1fnj4t+OiOOPT3jymiS82ThCRKzT+znUqVRrKiRkKy4M0HEOlkCXRC+3z4cqr7KhDdJsUAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1389e4ab-7bc1-44dd-56e6-08df509cfcaf
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:52:09.7698 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qdZBIQb4y+Vn0yW+noDDRVgEU+J7uqTnOndk7Uj3yyZdfoRsMCLgaCSjyYT9/vNtFBA1YN8nGiSnw7C25BfB1A==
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

On Wed, Dec 02, 2026 at 05:27:17PM +0530, Mallesh Koujalagi wrote:
> Repeated errors on pages already hard-offlined by firmware only trigger
> removal from the offline queue. Log these events at debug level to
> avoid unnecessary dmesg noise.
> 
> Keep info-level logging for other page removals.
> 
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_ras.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 6bce682c32d0..fa23325fb691 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -307,6 +307,9 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>  		if (ret)
>  			xe_err(xe, "[RAS]: Failed to store offlined page 0x%llx: %d\n",
>  			       page_address, ret);
> +	} else if (page_is_hard_offlined(xe, page_address)) {
> +		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
> +		       page_address);

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

>  	} else {
>  		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
>  	}
> -- 
> 2.48.1
> 
