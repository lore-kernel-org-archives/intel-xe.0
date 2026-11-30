Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BFF606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 21:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JD0uZgCo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CB0710E4FA;
	Mon, 30 Nov 2026 21:50:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 319C910E4FA
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 21:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796075452; x=1827611452;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=R6RwkqJY1/5jiBDTT+r1unEGekSdB6902t+CPBEoPvI=;
 b=JD0uZgCoNgfc1sxxoyfm4fSmsWmf3ecRmtH/GMNXiSKzbH2odT8N5GFt
 Y38Na5BK/TM7MyLVbWWvAHYJeW+QDWzz5OYBoLzcw4f7UzbmFcD3On6T1
 MaUPhx5Ff16MMjTR/wwUm50dwtyPuwPIC8HhyRUjFfTO3GVWpWpXo0Ap7
 xiM6crFjIaiL3c4zQkkWcyBxu0OP5vR5x3bpoyXgk3R3E8NU52fc8Ny/f
 Z0YhZWI1sUCUWRGeZ47XA+il2bPuux8s8AcP1B6wiB0xjJeHq/Z0xY7QS
 HM3vw+a48oRy2UIxTkXnazlaewzrYGo1b6pgvyltTpkMSoYiOYTA1+4Fp Q==;
X-CSE-ConnectionGUID: 6H71WBcpRb6ksOt+yHiByg==
X-CSE-MsgGUID: Md/KHPBMRc2E9bJpItV9vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4945235"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4945235"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:50:52 -0800
X-CSE-ConnectionGUID: TAEz5bH0SYaAq2xNXOjvRQ==
X-CSE-MsgGUID: IgbtDcBXQBqV2y0Af8WOMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13347204"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:50:52 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:50:51 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 13:50:51 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.8) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:50:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GeS2mSK2NXWsNcWL+sV8FlogQaOt2X/kY3BIk7ZAEtESAnNSJ4X+gMl/0OQFIbTMJTLlK50d6rgSVOgpm21QTqXjxqTwVLnxLg2FnbD0nYohOLndV1aew6bMd/PTEDR2YX9/DkLl036UxOgwi3Q68FigZRFczkLR/keyCOYAGsNvOWbQxp3vq4GXOgWVmiZ3SmWmpWDAkxlyLZGMK2r7mTlCMAqQf/oy4I5QvCWjmI4VyZewWnVcNm3AfMXxy75/3y3plx7WQwP3q0oZcJxpedvxucu4ycLWlXjtNaxnm99Y3dpbo6NlCNlaSFrtkvGwB1Ll+nOs6Bodh3+RLCtTSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R6RwkqJY1/5jiBDTT+r1unEGekSdB6902t+CPBEoPvI=;
 b=DFTJlFVQXjuOo2Ui2fDlG5H6SzmP+cYol+G5RGOHdF252OqfQvnzx119aNadWd+NrTqFBpTx9f739mPjG8I6FRHOoUSsibOTVsr5adCfMgEOzfOF/sZlXcUvUD7eNMz/tsgjCXd5xbBmPpeUDa2N3teKaXgwU6xpBbLjTs1wvuZu80qnkeCJrme/H794w0aQaC7UOpXd2rvySdCKEPVukP66ZQMXEvIkwSsR8Vx1lMRQm7xqvHtmlxbRvxhSk9YYvwG40e0VIkhQk3gRLacwxqKGFwHJpAhSN2VeJ9bc9jsi6ftdBC0+px6C3hkxbOVGfWEjl9kuiUqXob6DgUD5mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV8PR11MB8533.namprd11.prod.outlook.com (2603:10b6:408:1e5::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:50:40 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 21:50:31 +0000
Date: Mon, 30 Nov 2026 16:50:28 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Zongyao Bai <zongyao.bai@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v3 2/3] drm/xe/forcewake: flush delayed release at power
 and teardown boundaries
Message-ID: <aw3vpMnsONPcn_pf@intel.com>
References: <20261017031856.2723986-1-zongyao.bai@intel.com>
 <20261117002819.535438-1-zongyao.bai@intel.com>
 <20261117002819.535438-3-zongyao.bai@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117002819.535438-3-zongyao.bai@intel.com>
X-ClientProxiedBy: SJ0PR13CA0222.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::17) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV8PR11MB8533:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ff689ba-fa56-420e-937a-08df4f2bf481
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|5023799004|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261009221727099003|261009220027099003|261009221227099003|22082099003|18002099003|4143699003|261009223327099003;
X-Microsoft-Antispam-Message-Info: HKB9/1Fx6Ckr2kRbZPPB8MHqAknEz6n27+84/10Tsl1zpNy6kpbnji4d46x7eKZgnq1eombk6tFVyPm3hdNcm1Y/8Gnh8XvdHhKgY6SsH8P3qB93FHqvlwCZ0ChOmlvVQ4vfUmydX+dNpiouYcR3jIj6qFr5q5PqZVbmD8ajbzHDRiCKypGwh4B2szMs95tedQzFwDcmVD4VIofpUoOJ6ETtPFUOtWybINlv+4LdlsxFLXqJZ9AM6Y1uY3ZXzcga4k1qREpQC/PSGuYfYerhygj0E+zpzFCYoXR0iPOYy0Ouo88+L18N/3wmhqAyiG2JDSvtiX0QPj43drYYocGZDThYUvrQF8D8/CIUDDPzde+kdKaWrDvT+FPFIT1eQrs3orsFR9ou9Uw/dZR9iOfJhU7u82kCFanJhthZbiIB2YbLPgRN6m8FNQxCCwFEO04PSQllq42c0xOiXoRVfpI+vQ5NimKa7w3duZmZ8H+Xi7CoedSEcc2zySwAMc1eUHzjtdz5XsPbzLxso6oeqp8qnXkjc5HXsPJc0XvOZ4fi/MQnmB9khX45ToP8cCH9FDnZW0Qx5wJ3lZmXsfrQmfuT3THw+xS2w/cP7Aj7c76h2CI2CAdjJeAMYMjC/gKwLABSkxnALGQd0OaE4SJ+rIgrh3QhsZqcdwuMr7CC56lWsjw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(5023799004)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009221227099003)(22082099003)(18002099003)(4143699003)(261009223327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4HjxDDEAr66UrMDpvjEcYw3sJS1/Y1uUiKAzhNBQW8S0QmZNV3cUhnWPrH9t?=
 =?us-ascii?Q?n6k5o9yD4F/x14fYVianE6awMFiM1afYPfSCWtARbdR9jUnUseIb1V5hZhAZ?=
 =?us-ascii?Q?3vZFpTxO2Zn0LQKPRVzrAABCXgk0MSNkr5u8hy78ND0kxemkIwsqKrz74qZn?=
 =?us-ascii?Q?81+IG9hAwiaRgfaCDpHslrdZVsiuiPvCLZBq/65klSYU01WNU+1MA3s5LQIE?=
 =?us-ascii?Q?tRscTM5vO800Ckyxp2QHAyxoFdr+s4hVntyHTkA1tX/GzB3f3kSUzwfPsLD6?=
 =?us-ascii?Q?s3FwC87x8erhTOL4ho2Nx+H0a0s8eRILrpTgfi7IhUYxTCqhiWlugSv/9mMk?=
 =?us-ascii?Q?on+YaO6flBt+6yYiP4r3JihxhJjLClVsQfLR06VQkTHy4V9dba3rw2LSGOx2?=
 =?us-ascii?Q?T8GfomP9metnAj70Ieawt7HSyj8RRhjZAboxoy5dLa1vjdlI7TGhkgF9MDyT?=
 =?us-ascii?Q?auoSLkA2Y24BUKhyhb0vsUKHDEmuVqCZHlPAlX6J6TqM/G9E1SYftCdUt3jq?=
 =?us-ascii?Q?Wh4QM7FBai45OJJ1Wfqp9o3qbhXVknap+k5Q8NDJo5PxbJH7achep+c3GL9v?=
 =?us-ascii?Q?S8JCb+56Uyc4YIjeL9sFxG88D8ZSYQ77JKHiOUsd1EZlLGJV3iPfZ0H2QkRm?=
 =?us-ascii?Q?a38JzpE523vK0+2dfCHyJL2vDi8gksGjp4YGJrkYa87kmW0bfXLVZ2/6Rc9B?=
 =?us-ascii?Q?yKm/dFz3p9GefClW7GgjTYnl+t/bxreW0VQm/7v5Lu2MnOc/xR0qHMb3wSlc?=
 =?us-ascii?Q?HiJENsTQ2HIKAxH2ufC9jj5WrMsWAurfiseAVMclcHydTFn3tMc0DAUoYp35?=
 =?us-ascii?Q?lzb0SE+tX4QPENpRNixHMxCW+F6jaYPuy41ioqk/M+g/C9ehtLvnfsj1T+OI?=
 =?us-ascii?Q?Au0O8SInD8trfnVZu5WMBGsl9U9ndt5tUFtyjMieQ9h7V/suW3RkIL97NI8G?=
 =?us-ascii?Q?vHe43mpgzp5qE78jSxW+GOQZUB9KwOrw2uRsBtv4Ct7LigJ9n8WIiDEKcpCZ?=
 =?us-ascii?Q?evmufuueECTWvtfLgrKhL4Dv4+Rmz1elxBOeKW48il4wGFm1jBVuYizCb3yH?=
 =?us-ascii?Q?FjBj56RPgO0K3T6YrbuUpnfghSSILKw8/6MDlZjP9I/sQuxSO7HJl2GL9TTv?=
 =?us-ascii?Q?EMLNIgKwAiPVj65Itk34+upo1+1mPf2ln0WA9WkSS2bvVhLpnhfjgt9jqRfX?=
 =?us-ascii?Q?sX9WlPdvyRdtIlNFOKdLI9qvh0N0bnJQWjFG+gXJaws5NJp79p6cJ9R4u5cz?=
 =?us-ascii?Q?Qi7Z6B6oPhe06JcQaoH5vwFHyOPnquRXGnw25goQ5x2biCzdycO5rTgA3FSw?=
 =?us-ascii?Q?sIidnqLmFlQ8zZT3hefuVtceULdV9tBochZ7xKrJf/0WY6nhqgCtn6UkSPXJ?=
 =?us-ascii?Q?QlI8FwtjNBl56517eMawqaoAzFZcM8m2mosZQAkJOuTb9tYGhg5WYDvAENft?=
 =?us-ascii?Q?jQN/Im8cubUaFf7ZgRcNQBQwGaRhjI3PoLdtTgLSkjXKrh0xeY7GLDBMK26E?=
 =?us-ascii?Q?rui4RwGd5vvXZNoWR6volUjBsSmPzkyPJdTUubAS9zOHlW5wEas3mruYSHNB?=
 =?us-ascii?Q?4QTeHsBYMBFAu+milxozZDq7VIkpO47bgPP8xCB45wW9dlF6HR1dhu/ZfXEr?=
 =?us-ascii?Q?AwKDBro4cBJGAy6VkilqikPbBfBwyoEPZuh77mkMu4odlOcy7icymXbjkxqx?=
 =?us-ascii?Q?1yc5cswE5VEuuPjuPL9aFaMrKvRximaWaBvEfWxe9XHzrP6d3kLoeBNd3DcF?=
 =?us-ascii?Q?2J62gK0IZQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: IG8fmlrEGqdHSS+/bqwrhXj8B2TmoqPr8gI1Hpl4NrjHIKBuOp3yPZD6iARbZkURSYbBp93NqAb2clZNA2oBGtn3KkwZcVhjK9Pkf+PH4jm6Y2TAY0RTYUwmAN0e4GgGIIg68FLlrZp9RlFTAFPqN/Pz7zMwMc74fIg94OInzgdyoCq42RR+vWnqqsZ0FUY78NmBn30vaBPqvGBAt7A90XVH90eS6hLvCaDjvjG4ur4ibd8hkHO1sOn1VdqIV5ZgTupR232RPv/kXPpLvkHG1Bfw9AfHmVpbEJG81FD0byC7OWioaO3za48KPKj2rigy5U0Rywuib3wqVDB4ERSF/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ff689ba-fa56-420e-937a-08df4f2bf481
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:50:31.6961 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dpatfwsmf+GGMCzk1115ejrXQz6v2odCz26yIG6JQg1tX27iIlF68g+pNxh9AsLelJJB8uhRQjyaCxeqq/Xfqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8533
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

On Tue, Nov 17, 2026 at 12:28:18AM +0000, Zongyao Bai wrote:
> Add xe_force_wake_flush(), which cancels the delayed release work and
> puts the domains it was holding to sleep. Use it, through a scoped class
> that flushes after the final put, in system suspend and runtime suspend,
> before the device is powered off. Delayed release stays enabled for use
> after resume.
> 
> Add xe_force_wake_stop(), which also disables the work for good. Use it
> in GT shutdown, after the reset, and on device removal and
> post-registration probe failure. A put_delay() after the stop puts the
> domain to sleep right away, so nothing is left awake after the stop.
> 

Please add what changed from v2 to v3 somewhere in the patch, then
resend as a new series, not a reply... CI didn't run on this final revision.

But everything looks good to me... I just want to double check on the
changes and ensure CI and sashiko both runs cleanly on that. Then I put
my rv-b and we get this merged.

Sorry for the delay.
Thanks,
Rodrigo.

> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_device.c           | 11 ++++++
>  drivers/gpu/drm/xe/xe_force_wake.c       | 44 ++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_force_wake.h       | 18 ++++++++++
>  drivers/gpu/drm/xe/xe_force_wake_types.h | 29 ++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt.c               | 10 +++---
>  5 files changed, 108 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index 273e2c45fea9..f6d769900e43 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -897,6 +897,15 @@ static void xe_uid_probe(struct xe_device *xe)
>  		xe->device_uid = xe_mmio_read64_2x32(xe_root_tile_mmio(xe), CRI_DEVICE_UID);
>  }
>  
> +static void xe_device_force_wake_stop(struct xe_device *xe)
> +{
> +	struct xe_gt *gt;
> +	u8 id;
> +
> +	for_each_gt(gt, xe, id)
> +		xe_force_wake_stop(gt_to_fw(gt));
> +}
> +
>  int xe_device_probe(struct xe_device *xe)
>  {
>  	struct xe_tile *tile;
> @@ -1112,6 +1121,7 @@ int xe_device_probe(struct xe_device *xe)
>  err_unregister_display:
>  	xe_display_unregister(xe);
>  	drm_dev_unregister(&xe->drm);
> +	xe_device_force_wake_stop(xe);
>  
>  	return err;
>  }
> @@ -1121,6 +1131,7 @@ void xe_device_remove(struct xe_device *xe)
>  	xe_display_unregister(xe);
>  
>  	drm_dev_unplug(&xe->drm);
> +	xe_device_force_wake_stop(xe);
>  
>  	xe_bo_pci_dev_remove_all(xe);
>  }
> diff --git a/drivers/gpu/drm/xe/xe_force_wake.c b/drivers/gpu/drm/xe/xe_force_wake.c
> index 1b69e8e1e8eb..e5dcfcdf6605 100644
> --- a/drivers/gpu/drm/xe/xe_force_wake.c
> +++ b/drivers/gpu/drm/xe/xe_force_wake.c
> @@ -414,6 +414,50 @@ static void xe_force_wake_delayed_release_work(struct work_struct *work)
>  		xe_pm_runtime_put(xe);
>  }
>  
> +static void xe_force_wake_settle_delayed(struct xe_force_wake *fw)
> +{
> +	unsigned int ack_fail;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&fw->lock, flags);
> +	ack_fail = xe_force_wake_sleep_locked(fw, fw->delayed_domains);
> +	fw->delayed_domains = 0;
> +	spin_unlock_irqrestore(&fw->lock, flags);
> +
> +	xe_force_wake_warn_sleep_fail(fw->gt, ack_fail);
> +}
> +
> +/**
> + * xe_force_wake_flush - Put all delayed domains to sleep now
> + * @fw: Pointer to the force wake structure
> + *
> + * Cancel the pending delayed release and put the domains it was holding awake
> + * to sleep right away. Delayed release stays enabled, so it can be used again
> + * after resume.
> + *
> + * Used before powering the device off, once no forcewake reference is held
> + * and no new delayed release can start.
> + */
> +void xe_force_wake_flush(struct xe_force_wake *fw)
> +{
> +	cancel_delayed_work_sync(&fw->delayed_release_work);
> +	xe_force_wake_settle_delayed(fw);
> +}
> +
> +/**
> + * xe_force_wake_stop - Stop delayed release for good
> + * @fw: Pointer to the force wake structure
> + *
> + * Like xe_force_wake_flush(), but also disable delayed release, so it cannot
> + * start again. Used on device removal and shutdown, once no forcewake
> + * user that may release with xe_force_wake_put_delay() is left.
> + */
> +void xe_force_wake_stop(struct xe_force_wake *fw)
> +{
> +	xe_force_wake_disable_delayed(fw);
> +	xe_force_wake_settle_delayed(fw);
> +}
> +
>  const char *xe_force_wake_domain_to_str(enum xe_force_wake_domain_id id)
>  {
>  	switch (id) {
> diff --git a/drivers/gpu/drm/xe/xe_force_wake.h b/drivers/gpu/drm/xe/xe_force_wake.h
> index fc504af9d219..481416bd6c60 100644
> --- a/drivers/gpu/drm/xe/xe_force_wake.h
> +++ b/drivers/gpu/drm/xe/xe_force_wake.h
> @@ -19,6 +19,8 @@ unsigned int __must_check xe_force_wake_get(struct xe_force_wake *fw,
>  					    enum xe_force_wake_domains domains);
>  void xe_force_wake_put(struct xe_force_wake *fw, unsigned int fw_ref);
>  void xe_force_wake_put_delay(struct xe_force_wake *fw, unsigned int fw_ref);
> +void xe_force_wake_flush(struct xe_force_wake *fw);
> +void xe_force_wake_stop(struct xe_force_wake *fw);
>  
>  const char *xe_force_wake_domain_to_str(enum xe_force_wake_domain_id id);
>  
> @@ -105,6 +107,22 @@ DEFINE_CLASS(xe_force_wake, struct xe_force_wake_ref,
>  #define xe_with_force_wake(ref, fw, domains) \
>  	__xe_with_force_wake(ref, fw, domains, __UNIQUE_ID(done))
>  
> +/*
> + * Same as the xe_force_wake class, but flush the delayed release after the
> + * domains are put. For paths that power the device off.
> + */
> +static inline void xe_force_wake_put_and_flush(struct xe_force_wake *fw,
> +					       unsigned int fw_ref)
> +{
> +	xe_force_wake_put(fw, fw_ref);
> +	xe_force_wake_flush(fw);
> +}
> +
> +DEFINE_CLASS(xe_force_wake_flush, struct xe_force_wake_ref,
> +	     xe_force_wake_put_and_flush(_T.fw, _T.domains),
> +	     xe_force_wake_constructor(fw, domains),
> +	     struct xe_force_wake *fw, unsigned int domains);
> +
>  /*
>   * Same as the xe_force_wake class, but the domains are released with
>   * xe_force_wake_put_delay().
> diff --git a/drivers/gpu/drm/xe/xe_force_wake_types.h b/drivers/gpu/drm/xe/xe_force_wake_types.h
> index 95bcc9ec2d74..5ad289670319 100644
> --- a/drivers/gpu/drm/xe/xe_force_wake_types.h
> +++ b/drivers/gpu/drm/xe/xe_force_wake_types.h
> @@ -99,6 +99,35 @@ struct xe_force_wake_domain {
>   * Currently only used for GT power domains (where the term "forcewake" is used
>   * in the hardware documentation), although the interface could be extended to
>   * power wells in other parts of the hardware in the future.
> + *
> + * Delayed-release state flow of a domain, protected by @lock:
> + *
> + *  +------------+                                  +--------------+
> + *  |   ASLEEP   | ------- get: wake -------------> |  REFERENCED  |
> + *  |  ref == 0  | <------ final put: sleep ------- |   ref > 0    |
> + *  +------------+                                  +--------------+
> + *        ^                                           |         ^
> + *        |                         final put_delay   |         |
> + *        |                                           |         | get: reuse
> + *        |                                           |         | no MMIO
> + *        |                                           v         |
> + *        |                                         +--------------+
> + *        |                                         | DELAYED HOLD |
> + *        +---- worker after @hold_until, --------- |   ref == 0   |
> + *              or flush/stop: sleep                +--------------+
> + *                                                    |          ^
> + *                                                    |          |
> + *                                                    +----------+
> + *                                         worker before @hold_until: requeue
> + *
> + * Once @delayed_enabled is cleared, a final put_delay behaves like a final
> + * put and DELAYED HOLD becomes unreachable.
> + *
> + * ASLEEP:       neither @awake_domains nor @delayed_domains has the domain.
> + * REFERENCED:   @awake_domains has the domain, @delayed_domains does not.
> + * DELAYED HOLD: both masks have the domain; @delayed_release_work is
> + *               pending or running. Each final put_delay moves
> + *               @hold_until forward.
>   */
>  struct xe_force_wake {
>  	/** @gt: back pointers to GT */
> diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
> index 98c4464d9cd0..2be58bb09180 100644
> --- a/drivers/gpu/drm/xe/xe_gt.c
> +++ b/drivers/gpu/drm/xe/xe_gt.c
> @@ -1008,7 +1008,7 @@ int xe_gt_suspend(struct xe_gt *gt)
>  	xe_gt_dbg(gt, "suspending\n");
>  	xe_gt_sanitize(gt);
>  
> -	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
> +	CLASS(xe_force_wake_flush, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>  	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FORCEWAKE_ALL)) {
>  		xe_gt_err(gt, "suspend failed (%pe)\n", ERR_PTR(-ETIMEDOUT));
>  		return -ETIMEDOUT;
> @@ -1031,8 +1031,10 @@ int xe_gt_suspend(struct xe_gt *gt)
>  
>  void xe_gt_shutdown(struct xe_gt *gt)
>  {
> -	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
> -	do_gt_reset(gt);
> +	xe_with_force_wake(fw_ref, gt_to_fw(gt), XE_FORCEWAKE_ALL)
> +		do_gt_reset(gt);
> +
> +	xe_force_wake_stop(gt_to_fw(gt));
>  }
>  
>  /**
> @@ -1100,7 +1102,7 @@ int xe_gt_runtime_suspend(struct xe_gt *gt)
>  {
>  	xe_gt_dbg(gt, "runtime suspending\n");
>  
> -	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
> +	CLASS(xe_force_wake_flush, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>  	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FORCEWAKE_ALL)) {
>  		xe_gt_err(gt, "runtime suspend failed (%pe)\n", ERR_PTR(-ETIMEDOUT));
>  		return -ETIMEDOUT;
> -- 
> 2.43.0
> 
