Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FC6606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 17:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LMuuW3tR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A278110E0A1;
	Wed,  2 Dec 2026 17:51:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 810DF10E0A1
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 17:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796233884; x=1827769884;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=o3OLZ2fwFLGO2sLuWFZdss/3V1txotGgpzkCiNCHU/U=;
 b=LMuuW3tRB9889M4TurqWwqYx6wqioQc2BcixnhylW2eyuxPU3PMcg/us
 sbHLfBTuOOGvTIKmpFBGeQF4iFYWU4UboCnDsNmJixBxu2Tz+QeKgAgTa
 03Ah1UwVI5GVvWF1HG3+5M+HX+Q5wL9kT6qT0EfJjkBxNo9LoF/xXOVWw
 6kPZseaXVAnR/J8jBpaFVXB0BMiI+Pafaz0vyt/nAMiXGRWFzv3p8PTJ3
 3UsnAxKnF+St5sXn6LpVpwP6VF4Bc8RjpD6amvqJ0RreiC2jTje3gCv95
 I7GhLXxzXArZ/+I2IAhp/nT6E7yffJjgp/ReQZi9B+nczUWdazZBR8Xiu Q==;
X-CSE-ConnectionGUID: f9AEpMRgRJ+KNlHyipdFDw==
X-CSE-MsgGUID: 9xndapb6S8eaPuNB8F9Aww==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5174696"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5174696"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:51:24 -0800
X-CSE-ConnectionGUID: 8wCl0633RJW2xICgh+NVjA==
X-CSE-MsgGUID: 8c0aXDbCQ/mzE3GJnfHTJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14158862"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:51:24 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:51:23 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 09:51:23 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:51:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JbacGIItpqOU/C8Mrav0slWG1+gvrr2Jb+L4B7gqr1ac1tpaV1U3eDQQypPl5BvER82/vZlVu/y9D7/WVTj/jfnN7tL37Q6rEdx/mtTGBAE7nH9Stzg4T/4Mje4L6E30n8T8LPIdCTGmbDN8lvUgixq3iGu9Xn//kt549XkFu7k6FZuC8I/pf6SBGsEoFmOYwZqB1OrUUPyMwpAbumTXY3dPwQ720BHMhUxMUCPjTFrXDKAQthWM9wkBkNMaHutGdMymO2r3L4Pdi9OVtOev1npZ2KtVZj8QLhSotnjPIJCvLx0qDuSWxKiaJXdn5JY8b+6Tp19+r5QbGPpk4jBQ/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o3OLZ2fwFLGO2sLuWFZdss/3V1txotGgpzkCiNCHU/U=;
 b=hxVijYOQV+BuFHJWx7y+E8o/Shko1NQtu3EO6kseLLDfS+nhJPEtxN7Q67RKssly5jwpjvMO5Nvjgd7yPs96n5/TDATeW68ekGOLJZBxnMm37qQPZLYERf9wRPME0YUsJdBnPiZaN+rQnYESkTEEmS6qIizlGzWeWyMsFonmF1pkNdNzL3yZWsPecFm5bnwlIFxsKxb0W9kKo7Abr/sNHZi4tUs/JWNjSoNpYUFUpb1Ga8dHQlaPvE48oatqJoEXbvSdfGCAf0vnPWgJTGuR+0/zSgmsVRcoZuEosY36ZQPLVV57EML7vcHUVUmEXMOKlfFv0Sta88FWIHMx2dp+GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB4854.namprd11.prod.outlook.com (2603:10b6:510:35::18) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.11; Wed, 2 Dec 2026 17:51:21 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:51:20 +0000
Date: Wed, 2 Dec 2026 12:51:16 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <himal.prasad.ghimiray@intel.com>, <tejas.upadhyay@intel.com>,
 <aravind.iddamsetty@linux.intel.com>
Subject: Re: [PATCH v1 1/4] drm/xe/ras: Add helper to check hard-offlined pages
Message-ID: <axBalDmYoumfdonx@intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
X-ClientProxiedBy: BY3PR05CA0004.namprd05.prod.outlook.com
 (2603:10b6:a03:254::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB4854:EE_
X-MS-Office365-Filtering-Correlation-Id: 0bc22c8e-13f2-45b8-88b4-08df509cdf99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: RfDvjuFjmSRlJLj4k7HlIzsOjQJnJIoRdZDBNEN/WZtYas1NLurjuUJOnjk5exIe36eDL9nqjDIxL4CgvcwERrKd504xeLr8AZ/AgOrFmymIfEPa+felRGcOaauBwjyD2nF8jC0vevqcY1cYuEtuxKXYxjTaCEDwhIN/b1YYP4Jzxu3GLMEnClLOB6XoSu0iy7AjIsoSq0zuf1vUaVpLY6jyqmgYLs10CboEq+RNlrAOJzvh0WTGhVMyZcYkOedarEApWN231h0nBVNSOU/hNgAfyGgSHzLTzFzQxPsfGNPBxZ3RPRvwP4gwYtuIxwwg30iYacSfAs9wAvBTbpi2Lu3MQEhOeO7p+306OYMvgDdp/mCFE9NM5TBC4yw2rt9CWJCoyn3H3Aa/9PDT80l9y2PXGRXCszqwhs9/bYkmB9MkY2gzU+GaDryUNneB0dGOzHsMSjcsGbnh0j/6Iy714llWhwJMjG5ckFCQApA7KZgZ/JwiKU74OymM7tVQOF55l9d+2VPVn3lbI7MrBupJuaSP8TYKO2DHqKx2So2KVaPYCLAhp5rSRRrJ8vInQCnxqK5dKfsnQohTdaJow/fsEhQNFxaQSgViTcXy7ynAr5oKgkjEJR1Kusabg1AUVK4IiJEXoHDd23ZN02/WijfJ67Ja/vJ7ZiE4ye8OABmOG18=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ykZsQAtPbvIcKPL+bF6nq2yDotvuxFPZNxAOHL4Z+PUmhS+1FnYXmtDwuTnt?=
 =?us-ascii?Q?PLmnK3BPvhLqgJf4aRG1jhXTnX04kIM079OWVzDTjwQh8/Gzqda+YXFGxLs3?=
 =?us-ascii?Q?rN6nzlKyIGHmSapG434EY0PwIZfIU9zAo39wZeq/cdU269dQ8l2GO2wLUCrQ?=
 =?us-ascii?Q?f09EiS6bkFH0xnA1dWDh+bBiwcb6fFm+l2hAY1OEOL4S4dlO/6pB7QLaiKs8?=
 =?us-ascii?Q?ZdCcUslazoK3QNBYAdGSWZw4QX3Qdl6u9fo5zNiFSiWn8tM6AmYZ+/gTMny4?=
 =?us-ascii?Q?gAvPf0DCWxLOTuD+Z89p3A6CFDqGHTAr1sh239tShxON9Ndexcw/p8OO9FtW?=
 =?us-ascii?Q?CWGaDAlZ1E++ZXgU9amMiQruGuqZG6B1KabfoRtLhDWoptsx+SvDR9CkROBw?=
 =?us-ascii?Q?Wy+q8vucmWeF8J1yqQsrowJjYS5T5R6F2urx0m3cKa7ygwxliKHthf0zO5Lm?=
 =?us-ascii?Q?7tIIWK8fOId8JAHH6XffopVaQVDzoGCGiYTsBHGS19cE7ZiqTw81NxTeIQYV?=
 =?us-ascii?Q?l8qE64znUHKtGLaSjApITPunsaqCOvkHq2mMmScHOQgDUROCRAYpIHqsNpX1?=
 =?us-ascii?Q?prUpzN5jUlT2hr3nJ/gm05bzRjvJq7gYASACsh8qkUZpN62aa3xDqQcB3n0J?=
 =?us-ascii?Q?c8sD1OhOl/2Ywsrma553k+0NmHMVbVCWxbfWDDeMOuJqoycXwmSXtq6llYLS?=
 =?us-ascii?Q?zWGvrfa8DtaeAR6V8ylv1WKw2yYuCvs5Gye4Gzyp2skhoUFwJepJy5I2Ch0h?=
 =?us-ascii?Q?ukfdlbDG5tsG9X3lb+BoRezF1ah6HneW0jxgwKmrRkDjr0vMKrieiy8qM0VN?=
 =?us-ascii?Q?SyJke3d++dlp34bBV5GZTNQOx0ylvZtOJwkJ1qZhgAuVvtBl+u3Ly0OPEGAU?=
 =?us-ascii?Q?SWYFrMwg22iWAqq3uLhQRgDZ+MokFQLWGC7h58h2oXt2eoVstHTVyAnxbkyo?=
 =?us-ascii?Q?WCtABYZtFMJ+f9uEb9pDikbKAsxljtmvCWEODUbmhthtTdaSy6YFtgLBC6GC?=
 =?us-ascii?Q?DZWsToVjB/hMRtH0juDleYJPOkP1fWv655U41UqnWWhK4iY8q8fFUvLwIu/b?=
 =?us-ascii?Q?H1K+38Z/MOHN8LYgoiGhOaCgIhnqnQA2Z2TuuPzppJqPrr2wCPAtIn1s1mhK?=
 =?us-ascii?Q?tPbSNCrZCyaw6hzIaCS917mu0u8LFpwxEwh/yKAlyG+Iro0yjVnNa4Sj5L6m?=
 =?us-ascii?Q?zdBhzKnVSqT7WDou4laEd9JvtWwfLKUXX/fL6UYIf0BUDwI/HzOLY9BvE8uC?=
 =?us-ascii?Q?J4D1WJR+DyLXUPNmUcZNdbdvt77+K+tSySJLvgf76JRk7r3kNjEPvWsTljk6?=
 =?us-ascii?Q?TR89O9ORJ0jJaxqh24+gU8TpDP8pLv3X/464g6Wbk1rvG0NB6HYcrqCaRkOJ?=
 =?us-ascii?Q?hzeqRP/OgZ2RRtdwitN26dQ7CHBeAoUgN/bd8S7o0JhGMCjrdtFBcf/JRW/t?=
 =?us-ascii?Q?MnxqNxgRZ288kw6z+66r8jIKhp3HGw6L2XGEn5B4R3o3od/YWlfIE36ZXnLP?=
 =?us-ascii?Q?HyrRcOYtWXv3AOyxL7R2qurmUAz4NSvgVo9S7Hk+nja1h6zTwtlMl/2D2OlJ?=
 =?us-ascii?Q?O5m/G8HJo/pWajeiDdwAMRtwQuN3HZkLT6GPa4B2xLyD1ImK78XnMp2nRyOj?=
 =?us-ascii?Q?Nu1BBd/8Zx0OyzrBAf0rBDo2euzE6uFhZ3ZXQV0H2tqyegquapVG2+AzS20Q?=
 =?us-ascii?Q?uEKz3rb4g+dKLsxNlkrgZEsn/+MrJ6D6rhuxnLLIPbQudaEz/b84zHahO2KR?=
 =?us-ascii?Q?nuSGEoheag=3D=3D?=
X-Exchange-RoutingPolicyChecked: iwz6ga+cuN8yD5sYSoPm+PsiyuLkOaB6eYSqqq/FsBPOHhUb46CVceWuLql4Rv4ER+Gh60DR4JtUHyaD1mpUV5eUb0rpImtutpg05rFlgWgi8g8BrWp5VsNR8/HFHlBcBJPqFKV1pDtTBberxLXwrQBQHuSHEQrXn5ZDIwNIjNDUJmdH8sSv3Re3YaLXG1gjZJ6UoIhysWVW0grE9jSAdIDDXDUWvnB5B5ykB0AMFa4ps/3g0F6ms1ojRK9vjqrNcpT2kms+UcGcdv4GnX4fg/YvpUDbrmu5TeDh2k4d1ohSRQYucMpRlFkriovFvgaYo+t5HRhLiLnKg//3TYFzaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bc22c8e-13f2-45b8-88b4-08df509cdf99
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:51:20.8810 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VXxCTp4rGfR+C8WJB9Xpv8Rov0yCyvXTzTS10ZjHUmgXJRFeq4XOE8B4Ql9HmQfOuN3YFV5BiUwMN9AjLo+aVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4854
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

On Wed, Dec 02, 2026 at 05:27:16PM +0530, Mallesh Koujalagi wrote:
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> 
> Introduce page_is_hard_offlined() to encapsulate the lookup of
> hard-offlined pages in the offlined_pages xarray.
> 
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Co-developed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_ras.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 57d3f4b92fad..6bce682c32d0 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -254,6 +254,11 @@ static inline const char *comp_to_str(u8 component)
>  	return xe_ras_components[component];
>  }
>  
> +static bool page_is_hard_offlined(struct xe_device *xe, u64 page_address)
> +{
> +	return !!xa_load(&xe->ras.state.offlined_pages, page_address >> XE_PTE_SHIFT);

I hate this !!

but looks right

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> +}
> +
>  static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>  				 enum xe_ras_page_action action)
>  {
> @@ -311,7 +316,6 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>  
>  static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
>  {
> -	struct xe_ras_state *state = &xe->ras.state;
>  	enum xe_ras_page_action action;
>  	u64 addr;
>  	int ret;
> @@ -351,7 +355,7 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>  	case -EEXIST:
>  		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
>  		       page_address);
> -		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
> +		if (page_is_hard_offlined(xe, page_address))
>  			action = XE_RAS_PAGE_ACTION_REMOVE;
>  		else
>  			action = XE_RAS_PAGE_ACTION_OFFLINE;
> -- 
> 2.48.1
> 
