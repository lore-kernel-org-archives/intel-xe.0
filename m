Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610F0606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 13:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dhujj8j9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27D7D10E274;
	Tue, 22 Dec 2026 13:58:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D424810E274
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 13:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797947904; x=1829483904;
 h=from:to:subject:in-reply-to:references:date:message-id:
 mime-version; bh=mmMwU8ljaEtvMD9DmFvXB58Y53OrMUM7sBdr8YSj8fE=;
 b=dhujj8j9I3Hd7iot1Mx81GS64j5OChkq1yfLJBfgK7wv3Pn3hbFysrRR
 +mKDrhX2/5NSrdAPk05QRUTcnzvROVO2YTDtsqjrLX2Gkw3QUGRCnbr95
 46/x1ISuTcGql/nn3jPgHe0KvOYQDLJxLpJne88N5cIVI/oYQD3PAYEa3
 5y6DUJL9IHLPB6Q3KVFS+k61wAmaRTLtoklg6+iPqsm8ORAt0tzOxllyo
 Lmk+6EWO53RgzurSWYownJgVSSN5dvaKyYF3bN/a0JUwA4+M0ABOQgcJn
 +Exv35dXBqD7FgSlChp5hcrvbJQxieb3HqDlMiGfp6K9FXtE9RjdkzHQy Q==;
X-CSE-ConnectionGUID: TxVNij3XQau6aeqnfhhcHg==
X-CSE-MsgGUID: rtrhYHkiT2mAPqWg4dp+kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6969428"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6969428"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:58:07 -0800
X-CSE-ConnectionGUID: vz1eoQeKQlyf/aOWY3Cecw==
X-CSE-MsgGUID: /ZbIGMmeTVSkJ0t/FhxBJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18955277"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:58:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:58:06 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 05:58:06 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:58:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FlIjGK3nLdRNw5Hm+KZYf+j5WmOSqq7itZBOZlo4ObcntC5I9rh6ZM9Mzzll+WPduSkL9t066TPE1HYcFHl0jz+hFHNZ3qjEYi4srVL6ISBiOizkhX8DBkj0UoLt+8aChwdKuSpEzl2TWhW736Sare70/bBDdlONflGBAKN/OaouZjQg1+uOMrBTYll4pece4TR6FO78O0+mXr24uSOd0f6ugKGHWF+ssY57PRrf4II121t/oNegNwY3kxZhEj/ufLWp+DsDy/J9fKslObZjRTrYxWCL2ddjyhd7Asj0v4EMsPn/XUlkDN6rTSqRXRfjJ7Tz1QBwxQUMvkW81zvveA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mmMwU8ljaEtvMD9DmFvXB58Y53OrMUM7sBdr8YSj8fE=;
 b=YHj/SwFlp89if/wkhRr3CsHdE2qODrgsBtOPpaNyby7xdPPCd6M+bPjkd48T31iCx8R/pIydcroCF+SnEVfS3a2v42kiW3iOh2va4o8OyhpnaYzA0G1K2aUfSNDbVYHnSjcLeuKZNVhKROKobEcnVbXYD9Rv5PDRcReAdN7Pnb0ajBO7a0f59I3kysqDieVLeqkkk0a7itYVoekpKUPG2h3K+N4lrwX6qOx5J4UUKsO1dPod1Dat5ISIHmu4fc9rpzYXzzPyKJLn8K/Dcz6OE6xWny4vqKfaNQLY+IA7xA/bMuCXVA+bABMNsttD/DNMKToSOe2AdbFJoccP/zJQFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB5095.namprd11.prod.outlook.com (2603:10b6:510:3b::14)
 by IA6PR11MB797045.namprd11.prod.outlook.com (2603:10b6:208:5eb::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 13:58:03 +0000
Received: from PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded]) by PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 13:58:03 +0000
From: Gustavo Sousa <gustavo.sousa@intel.com>
To: Pallavi Mishra <pallavi.mishra@intel.com>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v5 1/1] drm/xe: Read GMD_ID only once
In-Reply-To: <875wwtid7r.fsf@intel.com>
References: <20261208201619.168159-1-pallavi.mishra@intel.com>
 <20261208201619.168159-2-pallavi.mishra@intel.com>
 <875wwtid7r.fsf@intel.com>
Date: Tue, 22 Dec 2026 10:57:59 -0300
Message-ID: <87v74lpgd4.fsf@intel.com>
Content-Type: text/plain
X-ClientProxiedBy: BY3PR10CA0006.namprd10.prod.outlook.com
 (2603:10b6:a03:255::11) To PH0PR11MB5095.namprd11.prod.outlook.com
 (2603:10b6:510:3b::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB5095:EE_|IA6PR11MB797045:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e98c1ef-ee42-4250-3055-08df60339899
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3QNXQc42L9ejashDs1o43+dEL6ZP5uDj5jC7Ysy2XWKKUk8fynWS8U/DHfcTjrBddmM5AORDuRDQz9vwjt/GIxTHcB9kizFGs0XERMFraQIEjNrgy6hrfFyg6v38GrgLRc4zAbYu+wH36bHjoXfvsZbFnCHacK2rWclw469EGdrqa/35nyllXosmJ4KqecNol8QtcZPY2YJGYSp+QUjKKzsv6EBd/4Ai/SZ/bc4S9ejE1lwgvQys8ph8ZUEEyjaKZM3oFLpJMuVrf/WYjKRBGK/H1R8TfPCAzWWa3doXV5E8j1KKVXM7yjNbkcdksg3mybyLQJfiUof57ay5Zen7epu0c/gJT470oyGio8CMKlGg94M3douNmMYcvI67Gysg4bp3NWqyPPAkv1xK76FCobVTyZ7orS4HWCE4ETb3DSHMDEgCF2ZN+jCRtb6p7v5bt/THCEG32rcb/xA2k9C/nEoAM2s7mY2uWBi+iS803Ne7tK9iNq3UbHqETuQgBqB19+vc4yyhBO9J8oB1u1UBaxb1ofto4zaQH85YOYGE5Y9dJYDYMajJ22oWwSXztYhJ/e0mFuboO6XlsLiZoBbJMfHwOHYxEDO8jzUZj2CjLb1xr+VNqr+ndjTdzHZpf9okbGjCmaBtO6jWYgytPOuBX3XuQhpv37cAoiJMn6GQPiA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5095.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?p3gd+4LffQcIrOFuA0RINdVk224W8MYWwZH6vy0+XNssG5WW2aNu4D8dSnq2?=
 =?us-ascii?Q?D2Y4drXKKMe+r57/vteggjT1D2ZuC0L31ZyfFaeTwrtVkZFTbQUBU2lRpQVA?=
 =?us-ascii?Q?B06gHcvyipzWIwHQZ5nzuvC6tuaE6qGsxnTCBqwLYo5LXlyUOrWghovNOXy6?=
 =?us-ascii?Q?VrIg4CV8pqplDzeLcRsMfsm8rRCpUTcVq4LPZRLDRKwqfcUunQWnq36mm+KA?=
 =?us-ascii?Q?kioExd0AG5dIgTOu72IecqCVKsAIWH5i9TRlMH4qyZSchdo573FHWC/tjhs6?=
 =?us-ascii?Q?A8awL9p3ACW8jav1/yBvXAEbsE/J0pVLvoQkksi2VqOemmp0lDn8TVwALRKj?=
 =?us-ascii?Q?Ijo0XYlgiC0e6iu4CtaYE+ewdttgsRxFrG6VMcp45WcFH9sfSocdKofDzZwO?=
 =?us-ascii?Q?0ZULHdJo2e14+GH4vBAv4oOWPjWq/vw6rKe92krAG1wwBVEuQIvqTXuIUEuF?=
 =?us-ascii?Q?kz7iqjw1ZJ9z1FzUETgC5/T7O5JTc8Svl5mxxZyOE7LpPX75uz0J8wf6n50D?=
 =?us-ascii?Q?ui2JajmJBA1IU3HGibq1ILHBi4bTOsDLMgMVPZshVocVtdYbH1anzK/Wrktu?=
 =?us-ascii?Q?PmpXrpJExPttcNAmke2nwVqhpVczUORkWNVqCjdtwmAKmymN436QzN02sFft?=
 =?us-ascii?Q?phrVJMxzogCTsv+dp97iOEL3eUsXf56hi0jRXYR6lIh3UICmJZot8O0TCv/E?=
 =?us-ascii?Q?Nr3NZEaSyTVoS5CaEo1JAkVXc6nXyiUrEHLUX0ijiUCtYuc0b5l3cdliX97L?=
 =?us-ascii?Q?IHbWKBxtZwsXXXYP2+MM9hjUBbhQh0HJLIrj0Zug0dpUPKOGWxDZa+m4X5ga?=
 =?us-ascii?Q?2VzYKB88pfny3ZPOAj3RWRH93HG9AycnX4Gu5RhT88Pl+sxGVOeHBoQxqGf/?=
 =?us-ascii?Q?DWQmhB+4fi4uO3VdgNsbG9WM3tDjJQJUb3IZgfOAs3bEXBSLTSyQaMvOAOF4?=
 =?us-ascii?Q?xDtnh3GmA6mjnLeIPaRWSDrXOegz8qUWvH+SCSDHEoA+telnkKD51uuQbNfG?=
 =?us-ascii?Q?QA6c1qpsYns5rBPzRxnkfh3bA2p24s3kWjafJxMvogKmm6/m0ZeGhepUdazW?=
 =?us-ascii?Q?hoZpz/HYFkwfmuKigglAoVaBLD/deDzQn06ZfCG504qjOpeMtJ2fPW/Q/4A4?=
 =?us-ascii?Q?DCD4v0YuyHeswK+tEpy9+Goc4BxND5cSqZZ/CsrE8pX8t3fkKkit0ZBYim7a?=
 =?us-ascii?Q?IJBPaCwRYqlnjo7hQKdiz1/RGRBcpNvztERPqSNqe2RoRwKT81sxa2uSnZNG?=
 =?us-ascii?Q?KaNBvCx+AZKzR3ijUN/JQinmxWMYsSSbaxl7mF+j/Bs3MQH/MpxZO7eZYaX5?=
 =?us-ascii?Q?Q8OcGjSlN98iR1n2D2uB9syfDlcI+OB8FRXUl+qhe9tcH6Qw+F3KKJd9tE5e?=
 =?us-ascii?Q?VPXI1EWoTBMYKUsKScqJLRZHqeDh/qMqH4dHE7SSJkzvRkOb0n82KzYHKX8c?=
 =?us-ascii?Q?E6IquBr7YxfVih8dPyLOOiPYzsr5qiQp7NDZjeoZn74mXk+cOCOPucO7B++1?=
 =?us-ascii?Q?R/MAMQ1hwsz6N9W4R3ofyimEyJH6czUdlMsI8EZNaCPuPRwW1AzxUIcOST5S?=
 =?us-ascii?Q?DE4xQ4BrlIlypnRz1FQI2hIWIulEVaPVNkXaQJdgQDTH5NQzUfIsOUZaRkPX?=
 =?us-ascii?Q?pmVlEFIj49AAEwOgxAV9agjVu4fkmxpEi1DLz09KK2EbCzZMfY2j7uC6K8Zr?=
 =?us-ascii?Q?DoL/SNMSi7V1u+3U0QVC5Oq6Wxwr67BS8Oyf53nYGOfvDPcImbcdNLHnnPeU?=
 =?us-ascii?Q?0A1h94ydzg=3D=3D?=
X-Exchange-RoutingPolicyChecked: d0MTevr6mH9imlsNcHlhl2ZUkHRHK7mpNUqsLSmEi3ZRoqxOq5xv91v/kcU3LzWLvjDF4MOsxY/Qem+p73dGKGvbtHDTqrg/uPpLX55RXpBjWXpnEbFP0ronLVJfSv1jZkA5e3/vnem3FC+Px0nusEYHDcEbsC24iM7+5plclmeUPzJxSvKHQduKMwram+njl9iYf8vQSlrYHoUHr4glQA4s+EFtH7zmb90i2+ZIPB0llbdihnN09wXpltDQ2FwFROhkZXrR1zJkpZWaohiBc6sj68PilmnexnGqF0M56jTwGkO0tNlcwcgh5z8MQC4eZV/T3T8BBB+pHjt1xp1E2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e98c1ef-ee42-4250-3055-08df60339899
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5095.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:58:03.1723 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NlDDxbuzaLj1Hp1zfL7SIqGNy5ZFj53AKz8TxB+i9jDHVP0clWCRZR0D25xxsaF7sbLmyLly9EQ8xxUcCk612w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR11MB797045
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gustavo Sousa <gustavo.sousa@intel.com> writes:

> Pallavi Mishra <pallavi.mishra@intel.com> writes:
>
>> GMD_ID is already read while probing IP versions. Keep that value and
>> copy it into gt->info.gmdid when the GT is created, instead of reading
>> the register again during GT initialization and from
>> xe_guc_using_main_gamctrl_queues().
>>
>> Signed-off-by: Pallavi Mishra <pallavi.mishra@intel.com>
>
> Reviewed-by: Gustavo Sousa <gustavo.sousa@intel.com>

Pushed to drm-xe-next. Thanks for the patch!

--
Gustavo Sousa

>
>> ---
>>  drivers/gpu/drm/xe/xe_gt.c  |  6 ------
>>  drivers/gpu/drm/xe/xe_guc.c |  6 +++---
>>  drivers/gpu/drm/xe/xe_pci.c | 35 +++++++++++++++++++++++++----------
>>  3 files changed, 28 insertions(+), 19 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
>> index d52a4a330661..a4c2e7b6a7bd 100644
>> --- a/drivers/gpu/drm/xe/xe_gt.c
>> +++ b/drivers/gpu/drm/xe/xe_gt.c
>> @@ -595,12 +595,6 @@ static int gt_init_with_gt_forcewake(struct xe_gt *gt)
>>  	if (err)
>>  		return err;
>>  
>> -	/*
>> -	 * Stash hardware-reported version.  Since this register does not exist
>> -	 * on pre-MTL platforms, reading it there will (correctly) return 0.
>> -	 */
>> -	gt->info.gmdid = xe_mmio_read32(&gt->mmio, GMD_ID);
>> -
>>  	if (GRAPHICS_VER(gt_to_xe(gt)) >= 20 && xe_gt_is_main_type(gt))
>>  		gt->info.has_wmtp_disabled = !!(xe_mmio_read32(&gt->mmio, XEHP_FUSE4) &
>>  			CFEG_WMTP_DISABLE);
>> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
>> index 220103877413..885d83710c18 100644
>> --- a/drivers/gpu/drm/xe/xe_guc.c
>> +++ b/drivers/gpu/drm/xe/xe_guc.c
>> @@ -1946,11 +1946,11 @@ bool xe_guc_using_main_gamctrl_queues(struct xe_guc *guc)
>>  	/*
>>  	 * For Xe3p media gt (35), the GuC and the CS subunits may be still Xe3
>>  	 * that lacks the Main GAMCTRL support. Reserved bits from the GMD_ID
>> -	 * inform the IP version of the subunits.
>> +	 * inform the IP version of the subunits. Decode them from the value
>> +	 * stored at probe.
>>  	 */
>>  	if (xe_gt_is_media_type(gt) && MEDIA_VER(gt_to_xe(gt)) == 35) {
>> -		u32 val = xe_mmio_read32(&gt->mmio, GMD_ID);
>> -		u32 subip = REG_FIELD_GET(GMD_ID_SUBIP_FLAG_MASK, val);
>> +		u32 subip = REG_FIELD_GET(GMD_ID_SUBIP_FLAG_MASK, gt->info.gmdid);
>>  
>>  		if (!subip)
>>  			return true;
>> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
>> index 2af9258f74b1..8341b3233ff8 100644
>> --- a/drivers/gpu/drm/xe/xe_pci.c
>> +++ b/drivers/gpu/drm/xe/xe_pci.c
>> @@ -633,7 +633,8 @@ enum xe_gmdid_type {
>>  	GMDID_MEDIA
>>  };
>>  
>> -static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u32 *revid)
>> +static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type,
>> +		      u32 *ver, u32 *revid, u32 *raw)
>>  {
>>  	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
>>  	struct xe_reg gmdid_reg = GMD_ID;
>> @@ -655,7 +656,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>>  
>>  		/* Don't try to read media ver if media GT is not allowed */
>>  		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
>> -			*ver = *revid = 0;
>> +			*ver = *revid = *raw = 0;
>>  			return 0;
>>  		}
>>  
>> @@ -695,6 +696,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>>  		val = xe_mmio_read32(mmio, gmdid_reg);
>>  	}
>>  
>> +	*raw = val;
>>  	*ver = REG_FIELD_GET(GMD_ID_ARCH_MASK, val) * 100 + REG_FIELD_GET(GMD_ID_RELEASE_MASK, val);
>>  	*revid = REG_FIELD_GET(GMD_ID_REVID, val);
>>  
>> @@ -729,7 +731,9 @@ static int handle_gmdid(struct xe_device *xe,
>>  			const struct xe_ip **graphics_ip,
>>  			const struct xe_ip **media_ip,
>>  			u32 *graphics_revid,
>> -			u32 *media_revid)
>> +			u32 *media_revid,
>> +			u32 *graphics_gmdid,
>> +			u32 *media_gmdid)
>>  {
>>  	u32 ver;
>>  	int ret;
>> @@ -737,7 +741,7 @@ static int handle_gmdid(struct xe_device *xe,
>>  	*graphics_ip = NULL;
>>  	*media_ip = NULL;
>>  
>> -	ret = read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid);
>> +	ret = read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid, graphics_gmdid);
>>  	if (ret)
>>  		return ret;
>>  
>> @@ -748,7 +752,7 @@ static int handle_gmdid(struct xe_device *xe,
>>  			   ver / 100, ver % 100);
>>  	}
>>  
>> -	ret = read_gmdid(xe, GMDID_MEDIA, &ver, media_revid);
>> +	ret = read_gmdid(xe, GMDID_MEDIA, &ver, media_revid, media_gmdid);
>>  	if (ret)
>>  		return ret;
>>  
>> @@ -773,6 +777,8 @@ struct xe_probed_info {
>>  	struct xe_step_info step;
>>  	const struct xe_ip *graphics_ip;
>>  	const struct xe_ip *media_ip;
>> +	u32 graphics_gmdid;
>> +	u32 media_gmdid;
>>  };
>>  
>>  /*
>> @@ -910,7 +916,8 @@ static void xe_probe_tile_count(struct xe_device *xe,
>>  
>>  static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
>>  				      const struct xe_graphics_desc *graphics_desc,
>> -				      const struct xe_media_desc *media_desc)
>> +				      const struct xe_media_desc *media_desc,
>> +				      u32 gmdid)
>>  {
>>  	struct xe_device *xe = tile_to_xe(tile);
>>  	struct xe_gt *gt;
>> @@ -957,11 +964,14 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
>>  	if (MEDIA_VER(xe) < 13 && media_desc)
>>  		gt->info.engine_mask |= media_desc->hw_engine_mask;
>>  
>> +	gt->info.gmdid = gmdid;
>> +
>>  	return gt;
>>  }
>>  
>>  static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
>> -				    const struct xe_media_desc *media_desc)
>> +				    const struct xe_media_desc *media_desc,
>> +				    u32 gmdid)
>>  {
>>  	struct xe_device *xe = tile_to_xe(tile);
>>  	struct xe_gt *gt;
>> @@ -986,6 +996,7 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
>>  	gt->info.has_sem64 = media_desc->has_sem64 &&
>>  		!(MEDIA_VERx100(xe) == 3500 && xe->info.step.media < STEP_B0);
>>  	gt->info.engine_mask = media_desc->hw_engine_mask;
>> +	gt->info.gmdid = gmdid;
>>  
>>  	return gt;
>>  }
>> @@ -1013,7 +1024,9 @@ static int xe_probe_ips(struct xe_device *xe,
>>  		xe_assert(xe, !desc->pre_gmdid_media_ip);
>>  
>>  		err = handle_gmdid(xe, &probed_info->graphics_ip, &probed_info->media_ip,
>> -				   &graphics_revid, &media_revid);
>> +				   &graphics_revid, &media_revid,
>> +				   &probed_info->graphics_gmdid,
>> +				   &probed_info->media_gmdid);
>>  		if (err)
>>  			return err;
>>  
>> @@ -1120,7 +1133,8 @@ static int xe_info_init(struct xe_device *xe,
>>  		if (err)
>>  			return err;
>>  
>> -		tile->primary_gt = alloc_primary_gt(tile, graphics_desc, media_desc);
>> +		tile->primary_gt = alloc_primary_gt(tile, graphics_desc, media_desc,
>> +						    probed_info->graphics_gmdid);
>>  		if (IS_ERR(tile->primary_gt))
>>  			return PTR_ERR(tile->primary_gt);
>>  
>> @@ -1136,7 +1150,8 @@ static int xe_info_init(struct xe_device *xe,
>>  			return -ENODEV;
>>  		}
>>  
>> -		tile->media_gt = alloc_media_gt(tile, media_desc);
>> +		tile->media_gt = alloc_media_gt(tile, media_desc,
>> +						probed_info->media_gmdid);
>>  		if (IS_ERR(tile->media_gt))
>>  			return PTR_ERR(tile->media_gt);
>>  
>> -- 
>> 2.43.0
