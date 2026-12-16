Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091F7606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EUeZs5Il
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C070A112898;
	Wed, 16 Dec 2026 13:10:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D76D10ED88
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797426596; x=1828962596;
 h=from:to:subject:in-reply-to:references:date:message-id:
 mime-version; bh=gqZ5yYp5xaXRjrFbbuewbpB+I9C8RpBsM4FUqj9RrJk=;
 b=EUeZs5Il2CLrnBDrDws2H6hXep8PdD7oNqpjCfDGoUZD/OEpuU48B0+2
 kmhNNlm/cCYVZTVY5RyyDCEe3d43utwZ9nVXpvLmr021aiRXvJxEFuYZy
 JhlMuyriXwWbOmVO2YPAco4qkTt7iOgxwS/mOYH7s/iz4KKUpgGVBry9w
 uCYVO7/zPUEdGvHxj/XsB2bOTggQgJ0f0EuRxck7sf7YwEnCaSG8CFEbu
 ERhNmRfB385BidT5rdcUKRDBMpKud2habnG3Qrg/oPyIzo1Jf8byBWhsf
 lSrNuuJc1qbqlZsk1hjlVdmgcpZIMhbXnCD5pdAHXnHiy7mUDfBpmfO70 g==;
X-CSE-ConnectionGUID: iPd6NmdfSimdom11zxE92g==
X-CSE-MsgGUID: CHc9m3vKT+qjxAbiIkkqlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6514050"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6514050"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:09:55 -0800
X-CSE-ConnectionGUID: Ro2hkr/eQDqNFNDoksT3hw==
X-CSE-MsgGUID: AQVSQ8xbT1eoK1hlWsLX5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17250599"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:09:55 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:09:54 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:09:54 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.31) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:09:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zjkd4O5SyA0sHqZCIrvxuHky3WXMoNMqCJPROXpAxsSkPwAEBvtLo6bpD52jKUCdJq0GnA1GoGAXryH9WLkvWZ7gGfFcyHOWbILhckb9lt1H/+CFrpvqLXT3NMqXEBx/tjZ8z4rD+OMvnzCQMWqkIjIdjoS6OfSEq3eeD5BjUH84/t6di5O/PaL9DJtdWdhvnteuYxBUTPMcOFhlsymGT9cLBWMw+S0cZ+lwm+JL3/PLaeO5VLjKwegzAKW1vajGRXk9RG2+sDHNwSfcEbdfPjyVPmGqt+3EIFBpWca4cFBVQ7D4uZR97InQMOmg+BTDHWQHAqMXxfkWzj1yxG1F3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gqZ5yYp5xaXRjrFbbuewbpB+I9C8RpBsM4FUqj9RrJk=;
 b=Tv9kasTHa5qfQn3W984PeRTZd/Q2GbB/UH9YECf2OLEI72rFeR9uWyHNchSW1p952WEyhnouZ7TzWeLlQ5Vk8KSDWSZecpXzLOnC/UdFQhHFCUmoBGSG1mFiq13++XhAV9stsjEOg5mtOdUkYXtU6CobB3XIhAXME8OvAnHVmsbH7ej/WgeIS6FShs7WsWZxHTeO/eFg3Ai6XSzIcfee5Www+5DoSGOq2nTe5vU8bmzNCmylCukyyuaiWcBKd3IcAOe9N1+cjYBekRKSH/DfaheuQYRjUET+Qf3bGjSljG2Nu15cmHEhHDLm6BV2jdy6zegP1OTziTnvIFNAqbk6GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB5095.namprd11.prod.outlook.com (2603:10b6:510:3b::14)
 by MW4PR11MB6861.namprd11.prod.outlook.com (2603:10b6:303:213::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:09:49 +0000
Received: from PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded]) by PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 13:09:48 +0000
From: Gustavo Sousa <gustavo.sousa@intel.com>
To: Pallavi Mishra <pallavi.mishra@intel.com>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v5 1/1] drm/xe: Read GMD_ID only once
In-Reply-To: <20261208201619.168159-2-pallavi.mishra@intel.com>
References: <20261208201619.168159-1-pallavi.mishra@intel.com>
 <20261208201619.168159-2-pallavi.mishra@intel.com>
Date: Wed, 16 Dec 2026 10:09:44 -0300
Message-ID: <875wwtid7r.fsf@intel.com>
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0008.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::13) To PH0PR11MB5095.namprd11.prod.outlook.com
 (2603:10b6:510:3b::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB5095:EE_|MW4PR11MB6861:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f784f16-a44a-431e-4319-08df5b75dce9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|6133799003|18002099003|22082099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: tBDKcpuSo+YM5ts0MzGN0R9rWZ/Z03WG7UHJr5kHUVOywsx/vEmarYONSfSprjSGu4BMvhTaIjwNiQ5yMPg9qm6ZhUMmamBHc/uf8r0sCk8jRl3jOOP3yGLgAQpkNKJF7wc63eEqyAWisPMea1mw5l++8ghe1u8hn2s3HymN/LHxf+T3e+S09kFhAJfQDOTDwoJbirj+0RSX1tNmZMPHlQkdzuSo+UpOv7sXaLvLf1t/AfNEhpeQGBebXcWZQCk3PAuXH6HqJpmMYYlf+e9rgmQslsvszt59VBO1L2PFAEj4hw5a+ZAKRXSuHVWb4QpuY87tHgPeNtN0BXJQS3OelF9imgrJ7uDaZJn7+nrf9gLRNOe+N8redl0owMLI55QY5urK1mS9ss0XQJVHxVoVmPLJvCea0YmSyAMbFWDyUla6vBnDM+kIrmMBXjY63SiubpAq51cljCbsZgbnl0Hr8Qvqtvyx5SFIu0pcqN4AgxqaBQsfidUADhEklUBnVxk4MRKAE7vKb+uY0q8gytdCh88DvJJMaX8ZlvYci6E0dAv5Z+C3BIFV4zxtaD4WBt9+6cfCMx27cwNxnStb73qJ29nNbUnWTnGLXjP+WoQj9og8VaLHRxKFpIPiDPgKOdBpX3eQyKA6sWfIL1gqKEL8UjU/DBh3kbQKgHUpb965tgM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5095.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZY2ZxeA5SW7BmM9E6adlBxu3sc+ky9Znk+Y5Ek8yrCOvI9scynO5y1qEXFhv?=
 =?us-ascii?Q?zOW1Y11YMnfSa2RQpc0R//MSx6Toj+1sEi+x1sP3FNqk3/9WtJY7HFjm0P7I?=
 =?us-ascii?Q?UoqG1skfGHv0iBO1pbGWn4RQFzoq05NQ1pu9yBHPafXnBc1vNipGisjyAEGN?=
 =?us-ascii?Q?CiVXRRX+DtOLl4S9D9TkG/TREfvL66DFMhrq1VtuThxznuiYzjSDK+EzROW3?=
 =?us-ascii?Q?9sQ3kK4kzrZi9qyCDf+YuDogh9C+GIayMlPrXfp2loIen+1RHXg++zbjmwA+?=
 =?us-ascii?Q?aMr4G/zIw1g1R4XDAzbSAnVVLwdg24iKU4Ta8ci8Uwt3jhwNn4f/OWXZQLak?=
 =?us-ascii?Q?R26itO+tIrzEGWbY2J2XL3CUaP6lc8Rsa36dZLbPRtbZ/tCYogtdRMTfAn2O?=
 =?us-ascii?Q?UVGI/Rqstqktv1eyOjoa5+8kuNIdxMztVoOlnbGdOPEG7uUXLkHR6VZsF4K6?=
 =?us-ascii?Q?jatxMnedeWjxdn1Ik1yr+OoSUIZO7J1zUchs/erRBELPz3GE/CaEJulPw9fq?=
 =?us-ascii?Q?RD0JBSZozCFHp5hA0ffUpffiKnIFmvMvOe1vM9EbkqeT/0PkDJI/iobL/Dzy?=
 =?us-ascii?Q?/Ov/RG23ZPQtM/N8k63EQHIfBj97O5lp7THTNcJ/qD7ZMsJPfBXDj5NAD/3j?=
 =?us-ascii?Q?8I+kaSeWoMhxh7sk3IJJLVyIenIMmuvHHaZkrLdYTkkHv3DReqGv7U86PgFB?=
 =?us-ascii?Q?7uRVPM0YgvWqvOjfuewg0TAUbLh7vhKOc7OnlDrqqXrAM/VlXfjY+TKgzxdP?=
 =?us-ascii?Q?4/n3ExXegw3/xLKSUPEdxToFI/TJEKSFS+Y9QlCzA2+d02tGKtImIxivsuQl?=
 =?us-ascii?Q?9XuzzcoeGOp3FFma2/5fshEXL72H3bQ42XWxAskJyXUALlAraM6lx4jWow56?=
 =?us-ascii?Q?9bJcY5zfryx76CK++4/3mqzs8faQJTl1PFVcSdmGAeX6FktOwfQ0x8OBfAt4?=
 =?us-ascii?Q?AJMz3m6ysgA1WgfCZkq8BFsHAmGqG3snhD7A/w0YDP3ewp9RjVYHNYTDh60k?=
 =?us-ascii?Q?wuw7g2hQ8Vg78LPNXb+6HkINzBZN+dxsuBmQgjpjpswR+QPy0hmqL/8RnNaZ?=
 =?us-ascii?Q?H4aWVm5T+yYqL/bpgWagnDWo+mvndgavVWBsdtM7v8YLHEGDnSdceV0XtHD4?=
 =?us-ascii?Q?PiIvaLCzRYjmYoLHcNxRaKdFn88vxgR0hgHXMFyn3HFhTAYqfug5kk6tFI6F?=
 =?us-ascii?Q?H+4pzKp6/9Q7DQ9+BZAd5r7pwvW6Lc+3DZ22L8F8Jpq0MKgZfF4l+62gapU6?=
 =?us-ascii?Q?xi3DLby5qeKG7Kc0W6CZhNlZKNttrP96oF0x+bkP3Hl2Mn4F7bJ//oteS9v6?=
 =?us-ascii?Q?7ZAfTohR3riUFlbx/gjIpAdGzS8xVYn+pfCMIChrZ4ta3pXURnDRfMErRW6H?=
 =?us-ascii?Q?sgFIbW3qW9vs8nONyQXOuBxY/Ws+YO6pw4SzoEWTjQLvsFnNq2hieosIeJp6?=
 =?us-ascii?Q?LcDI0e0bPkd2mmHVrKNbz7LJdBd4cpfnuILYFb/Bh42ZBVEtVzNMryPvSKjI?=
 =?us-ascii?Q?khcOhw5ESoK8KZVvRZqvOU55VpltCIjzxoOkQ2XpOedutM3OZ+2zNH0Pkxnw?=
 =?us-ascii?Q?p3XjsMZ1ct2tru3hlCZ+YX8MXUKhDhi2YIijSPPPv4ltR8Jsyv7a5+q43+aa?=
 =?us-ascii?Q?21fy+nivxmr4VOs4E7J/3aAPRrdqPfljWW8WWEM5Fby219f1WHKWt7LmHEtC?=
 =?us-ascii?Q?2k7CtRGVgQVHRWWZYKS5FeEk3TLeecpMxGtkiVQGqg7Lo2JIf3pYmj8saSWS?=
 =?us-ascii?Q?lhB/6fOpGg=3D=3D?=
X-Exchange-RoutingPolicyChecked: IgqU5+O4d3pdzBt2d4g+E3Sj8RQMSast2pRMLkaWYx5I/DJG31MK1fpTNWHMCzMN6eTDbig6fy7Aj/t1k8yybQu6LsGhBPSsZxFP3LIvXEZ09yktABbB4rEl0iRK1X5cewdDQ6fBwAGf2ngZer8SgJrKAm7FA7INDrD/oS8D12uwNDwU64370UHidv9o2PAN4kZijMPIN4a3uyAjMetKxGGLZsg45nmyOcsDpHnWTonDWqOIi9Esn/lmaWa972GySls9OonqLtRruM7MLewlKuQ4+oOWZGbffgrz2ebBHdU6GQBUumSxy6bLMN0dvxFL/PrCh4l6IK/AoB10OvbbCw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f784f16-a44a-431e-4319-08df5b75dce9
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5095.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:09:48.8397 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2EsKEUUS9o8gSNMCx9fhFsl7ihYsVsr+w7uDoeBy4AqMsFRIbih22FHnNoL3Lke7h3e9gvXzTFSJPG1V4r+seg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6861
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

Pallavi Mishra <pallavi.mishra@intel.com> writes:

> GMD_ID is already read while probing IP versions. Keep that value and
> copy it into gt->info.gmdid when the GT is created, instead of reading
> the register again during GT initialization and from
> xe_guc_using_main_gamctrl_queues().
>
> Signed-off-by: Pallavi Mishra <pallavi.mishra@intel.com>

Reviewed-by: Gustavo Sousa <gustavo.sousa@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_gt.c  |  6 ------
>  drivers/gpu/drm/xe/xe_guc.c |  6 +++---
>  drivers/gpu/drm/xe/xe_pci.c | 35 +++++++++++++++++++++++++----------
>  3 files changed, 28 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
> index d52a4a330661..a4c2e7b6a7bd 100644
> --- a/drivers/gpu/drm/xe/xe_gt.c
> +++ b/drivers/gpu/drm/xe/xe_gt.c
> @@ -595,12 +595,6 @@ static int gt_init_with_gt_forcewake(struct xe_gt *gt)
>  	if (err)
>  		return err;
>  
> -	/*
> -	 * Stash hardware-reported version.  Since this register does not exist
> -	 * on pre-MTL platforms, reading it there will (correctly) return 0.
> -	 */
> -	gt->info.gmdid = xe_mmio_read32(&gt->mmio, GMD_ID);
> -
>  	if (GRAPHICS_VER(gt_to_xe(gt)) >= 20 && xe_gt_is_main_type(gt))
>  		gt->info.has_wmtp_disabled = !!(xe_mmio_read32(&gt->mmio, XEHP_FUSE4) &
>  			CFEG_WMTP_DISABLE);
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 220103877413..885d83710c18 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -1946,11 +1946,11 @@ bool xe_guc_using_main_gamctrl_queues(struct xe_guc *guc)
>  	/*
>  	 * For Xe3p media gt (35), the GuC and the CS subunits may be still Xe3
>  	 * that lacks the Main GAMCTRL support. Reserved bits from the GMD_ID
> -	 * inform the IP version of the subunits.
> +	 * inform the IP version of the subunits. Decode them from the value
> +	 * stored at probe.
>  	 */
>  	if (xe_gt_is_media_type(gt) && MEDIA_VER(gt_to_xe(gt)) == 35) {
> -		u32 val = xe_mmio_read32(&gt->mmio, GMD_ID);
> -		u32 subip = REG_FIELD_GET(GMD_ID_SUBIP_FLAG_MASK, val);
> +		u32 subip = REG_FIELD_GET(GMD_ID_SUBIP_FLAG_MASK, gt->info.gmdid);
>  
>  		if (!subip)
>  			return true;
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 2af9258f74b1..8341b3233ff8 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -633,7 +633,8 @@ enum xe_gmdid_type {
>  	GMDID_MEDIA
>  };
>  
> -static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u32 *revid)
> +static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type,
> +		      u32 *ver, u32 *revid, u32 *raw)
>  {
>  	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
>  	struct xe_reg gmdid_reg = GMD_ID;
> @@ -655,7 +656,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  
>  		/* Don't try to read media ver if media GT is not allowed */
>  		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -			*ver = *revid = 0;
> +			*ver = *revid = *raw = 0;
>  			return 0;
>  		}
>  
> @@ -695,6 +696,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		val = xe_mmio_read32(mmio, gmdid_reg);
>  	}
>  
> +	*raw = val;
>  	*ver = REG_FIELD_GET(GMD_ID_ARCH_MASK, val) * 100 + REG_FIELD_GET(GMD_ID_RELEASE_MASK, val);
>  	*revid = REG_FIELD_GET(GMD_ID_REVID, val);
>  
> @@ -729,7 +731,9 @@ static int handle_gmdid(struct xe_device *xe,
>  			const struct xe_ip **graphics_ip,
>  			const struct xe_ip **media_ip,
>  			u32 *graphics_revid,
> -			u32 *media_revid)
> +			u32 *media_revid,
> +			u32 *graphics_gmdid,
> +			u32 *media_gmdid)
>  {
>  	u32 ver;
>  	int ret;
> @@ -737,7 +741,7 @@ static int handle_gmdid(struct xe_device *xe,
>  	*graphics_ip = NULL;
>  	*media_ip = NULL;
>  
> -	ret = read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid);
> +	ret = read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid, graphics_gmdid);
>  	if (ret)
>  		return ret;
>  
> @@ -748,7 +752,7 @@ static int handle_gmdid(struct xe_device *xe,
>  			   ver / 100, ver % 100);
>  	}
>  
> -	ret = read_gmdid(xe, GMDID_MEDIA, &ver, media_revid);
> +	ret = read_gmdid(xe, GMDID_MEDIA, &ver, media_revid, media_gmdid);
>  	if (ret)
>  		return ret;
>  
> @@ -773,6 +777,8 @@ struct xe_probed_info {
>  	struct xe_step_info step;
>  	const struct xe_ip *graphics_ip;
>  	const struct xe_ip *media_ip;
> +	u32 graphics_gmdid;
> +	u32 media_gmdid;
>  };
>  
>  /*
> @@ -910,7 +916,8 @@ static void xe_probe_tile_count(struct xe_device *xe,
>  
>  static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
>  				      const struct xe_graphics_desc *graphics_desc,
> -				      const struct xe_media_desc *media_desc)
> +				      const struct xe_media_desc *media_desc,
> +				      u32 gmdid)
>  {
>  	struct xe_device *xe = tile_to_xe(tile);
>  	struct xe_gt *gt;
> @@ -957,11 +964,14 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
>  	if (MEDIA_VER(xe) < 13 && media_desc)
>  		gt->info.engine_mask |= media_desc->hw_engine_mask;
>  
> +	gt->info.gmdid = gmdid;
> +
>  	return gt;
>  }
>  
>  static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
> -				    const struct xe_media_desc *media_desc)
> +				    const struct xe_media_desc *media_desc,
> +				    u32 gmdid)
>  {
>  	struct xe_device *xe = tile_to_xe(tile);
>  	struct xe_gt *gt;
> @@ -986,6 +996,7 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
>  	gt->info.has_sem64 = media_desc->has_sem64 &&
>  		!(MEDIA_VERx100(xe) == 3500 && xe->info.step.media < STEP_B0);
>  	gt->info.engine_mask = media_desc->hw_engine_mask;
> +	gt->info.gmdid = gmdid;
>  
>  	return gt;
>  }
> @@ -1013,7 +1024,9 @@ static int xe_probe_ips(struct xe_device *xe,
>  		xe_assert(xe, !desc->pre_gmdid_media_ip);
>  
>  		err = handle_gmdid(xe, &probed_info->graphics_ip, &probed_info->media_ip,
> -				   &graphics_revid, &media_revid);
> +				   &graphics_revid, &media_revid,
> +				   &probed_info->graphics_gmdid,
> +				   &probed_info->media_gmdid);
>  		if (err)
>  			return err;
>  
> @@ -1120,7 +1133,8 @@ static int xe_info_init(struct xe_device *xe,
>  		if (err)
>  			return err;
>  
> -		tile->primary_gt = alloc_primary_gt(tile, graphics_desc, media_desc);
> +		tile->primary_gt = alloc_primary_gt(tile, graphics_desc, media_desc,
> +						    probed_info->graphics_gmdid);
>  		if (IS_ERR(tile->primary_gt))
>  			return PTR_ERR(tile->primary_gt);
>  
> @@ -1136,7 +1150,8 @@ static int xe_info_init(struct xe_device *xe,
>  			return -ENODEV;
>  		}
>  
> -		tile->media_gt = alloc_media_gt(tile, media_desc);
> +		tile->media_gt = alloc_media_gt(tile, media_desc,
> +						probed_info->media_gmdid);
>  		if (IS_ERR(tile->media_gt))
>  			return PTR_ERR(tile->media_gt);
>  
> -- 
> 2.43.0
