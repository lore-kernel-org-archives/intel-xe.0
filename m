Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9B7606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 03:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eY9vfaMk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C737110E238;
	Fri, 11 Dec 2026 03:51:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7678110E388
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 03:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796961099; x=1828497099;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=pfEhm29Va6f1UUaRm33pmXLd6xriya8hViTKDVJL8lY=;
 b=eY9vfaMkXH86JafwjRnSSWwmrDj17echQilTYwgazHzukLCIK5oiXndq
 ZDQiZEd+vdbl7zURjhNpw3p8nCPHckxZxl5F+uh1ZclWD1CVw9ryaYOQd
 tNyEtqGamjjj+IOTjIAlnmpJ7J59FNZyk8g77DuPpSA8RjIegBTy375hp
 uULUO0rpGe67BJoeECybfffoFxoWd4NylRqKHY2jUoLJVpWF679hd8oHA
 qWwsZ0ydrX8krAAY1Lj00ZBtKAZt/jhiE3fFs5hsu74DscCHQ5ahhW1A4
 lSBQiioLWhXO6l9Qddfyyl2vA1MePXOhHxywHOrn27E3yhGpXTtT3ED8V Q==;
X-CSE-ConnectionGUID: e2oXwGhYTB2DZTYwi5/7Xw==
X-CSE-MsgGUID: rq3hilAVQqmIeUqzbX4Imw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5985589"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5985589"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:51:39 -0800
X-CSE-ConnectionGUID: zbHGeODWQh6vjjJ0E3a1nw==
X-CSE-MsgGUID: tsPLcKrTRM+9rzhOrWDM5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15865812"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:51:39 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:51:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:51:38 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:51:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mAj94QZuA1Lr8H58w7t8GoFUixxp1dKtEAY5FsqaOxet5zP/cpPfMyIGPHpUDOPvkBhj0elHSDkQhFFS/wnOxqxqUNfoF8tPnKMZKQKxxQ/gHU1tZoZrgzUXEAluxsVEEUlpuNY+GkjkbaJH9f+0mrwOoWUO+yjxY80kdxvcEL+YJgoEFGfx3aXgdoneNdZgiyyN132MQeDUbCta4HacQ+pTXTHMDUSkVUAo65zr8JZeLg13VpIrpKSnzGo2mSaseG7iundWuAr69X8Yk9QgaRcVF2r/Nj1bjI9URM7W0k0acwYxPuntnXw/97P6jkcLncAq9LTf8Rad4oRu8/3y8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pfEhm29Va6f1UUaRm33pmXLd6xriya8hViTKDVJL8lY=;
 b=k1RM1eg9OQVjxVWrrBWn8vf4L/xaEg6Vas+ZRJhQ96OFhfYg9ZZqt29jw9VbU81Zn6cPfvaaJF7fhOamH+vAyv3NHdHoI9ug/ilf9N7Ixckx7ZGajsEr/Z9UfeNuv2y8rWHqikdBghTJejo+UlQM9t8dTg6ddP5/ilWmlequWgXTC9kgHKKvmtmoedvtbOdvejA67RhPkx1qug/SeuH/fVxg1GXeu9AxFHnJL7kNxVxosjzQ7xz0NYj60Kul6kVKEFOknjOKxBxqasEZbSlDyhmRtKGm43hk3u0ObZlqHrR99Grl4fA5rAwh5gkC8W+njql8nb2EQXizlXqFpa5PLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6469.namprd11.prod.outlook.com (2603:10b6:8:c3::19) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.11; Fri, 11 Dec 2026 03:51:36 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:51:35 +0000
Date: Thu, 10 Dec 2026 22:51:31 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <soham.purkait@intel.com>, 
 <riana.tauro@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>, <sk.anirban@intel.com>
Subject: Re: [PATCH] drm/xe/xe_late_bind_fw: Correct fan count parsing
Message-ID: <axtzQ-awqFPLNtFe@intel.com>
References: <20261203163646.2672136-1-karthik.poosa@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203163646.2672136-1-karthik.poosa@intel.com>
X-ClientProxiedBy: SJ0PR03CA0211.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6469:EE_
X-MS-Office365-Filtering-Correlation-Id: e94abd80-da3a-45a7-70c6-08df573a0d43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: BOiUoHwlzWyxF+FRVqjpJOrWhX8BihQ6BPMoh51Tl4Gyjx4wlhftkJlZEujxobNm8TFUSPrMj55/oStqu0L4xU8ayLjxa2Qk7rJc/5GbxOSajfVjnQ2mus+SKZ4UqrQi5AcnnrHxtXxvLsy/WDhI+i7dI7YlKLsk+iTl7kiz4aSqFNZ32i/Ksh3cI1sr2pjw2spioAmPAx+Xwr4eQoiL8E/KjctS5IU5vbGypWpL4XlOUK+zYhzBlTlorkQKZEEKnaigcLyFqtoOp2kz8qNs5kRkiYKraOVk8xHzdcvT1WBfHQY6bkopmOyAXcQPESjr07eAcrWhj7THLJszMPO8AvDZUmgK3O/HxJeo5zp1rP66EosckHasZv7kaP9jSTl0q8309nscpykK1mTNQWVhedOleulKoYQmPZz+idH1yYK7cyqxYE2aRSkFevyoxrpGaFGmXbQmtOkCFHsDe7NDXyYMSLJpZ+k8tjvgjq6HYfvL9j3JqBmi0u9ZXzKwrQh1QAoDqBXdrScS3GVyHZ+qH24dBYASj+7DEJEMW0ysVxuRlEHJ9pbcqO6dV0AIcpuBWjCZu/tIN22uXbkKHrRaSiYluuP2pDfeuOTNJ/f2V7/C5Wz+pFZTD4rLDrMClWGlnKoULT6oHU4qqbbiUBxXGWG9Iv7OcQll+S9dou/0aSQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Z9FU5QNKlbhmNpYu54T0UnsdE/TQg4G1CyKkFMhDU/4p83/sTGwHxWYrP0VI?=
 =?us-ascii?Q?+NJWmbs5C+ZGRLunu5VZU36PQVXZ9u8zj+kJSDvcP6/FmzXqaGY+t4ussyGc?=
 =?us-ascii?Q?fA+O/EqZOXv9lkQVtvgsrPQvoN+RYzCoRT/wvq5WNFiXgg4zYbzkmNO3owKU?=
 =?us-ascii?Q?517Ib+UElIuKbaGPchDSebCkQQd4LBvu6u9vAxlxdePGuj4MVfjeGf2TjsyQ?=
 =?us-ascii?Q?Gu7V1uibepDEScV8FjMYBGjmBdzTDfIi0PgMTC6JH2H6/Oj/wIATnJ3ixWhZ?=
 =?us-ascii?Q?Xkbip2YgHwr8I50rirXmVDslJmsGJjiR67pj2f1oa8BXVeprihoB77yzNDEG?=
 =?us-ascii?Q?uoA7dcCiIBDdu7lhNjasyGsiO941hddZKBz8J94AeTfTH7PBBuutoVuPiaT1?=
 =?us-ascii?Q?bB6QolniJdN0pqttPRjijsoWbrYPaME7j008/zV9YQZyj00gOvQxp2GLqH1/?=
 =?us-ascii?Q?2eFKnvOskaUmJ3l9jyQtmhTHrQItp83ZdF3v9mOTls4q8gHTm41Vz1uj2niN?=
 =?us-ascii?Q?KwuDyD5wX0GWGQbgCbK4wqA4R5O0yCWKoriBZGfDvXz/hsECIIhUYqZxxot6?=
 =?us-ascii?Q?zNqS0lasn28Olk1pBqhHzwyo9R1+AFOfWhCU6EZssYHBiM+lf1smFClIB/TU?=
 =?us-ascii?Q?0oxeBu+c7X+sZw/xOyBWXYOxec3tdM/zyZ6RSTX6R5I52iG6LYqZgpecy+zX?=
 =?us-ascii?Q?s1mix/Xd0Y6rcftMLv0/hpBiOdGXozUKPMQQFF37mscb5DfLo79ggbO78JtO?=
 =?us-ascii?Q?QgfCz8Uorybg/oKkCkXBbiEKa9gDoA5ywdO3C1CywacnMSDSa202ZJGhgD+6?=
 =?us-ascii?Q?ljLcMPalxWNyfAl0F/xqxOQZyiMtZJuH5Dvd26H2XKwiVpFQ0MUvY/G4olxl?=
 =?us-ascii?Q?5lY6VH8i7MH9B53E+Fn7fywkFioSuv+cT3Zx1eKnjfwbcPW4SP6daaaytU4/?=
 =?us-ascii?Q?tfjLNoolD7TEQ7ZCTid3S4k8h/vv3ZmmmSQ2otE4C06P1PuiMkq1pIfeyyFG?=
 =?us-ascii?Q?3TBLROm+ZJNWVI7/Qhkj7WNFWUKq0dKstRxRGlla/hd4tB4mMK/mMPMjiyDX?=
 =?us-ascii?Q?dvFUGyLRzRymvA/IEhJoZN9GnMNZDRm1eow7mka+rOsrl+SgVrYQBlteYoHF?=
 =?us-ascii?Q?lXbYZHZb1UqFaFFCgmjKjMiPX084BzSddzmw5ScUJMPfehBoH+zjRtgks1yi?=
 =?us-ascii?Q?vt++o0NIy2V49+VQ+QhC5pjqxWQRN96mZnK5C9kYKE4MOmIMM3CKq9bXucXV?=
 =?us-ascii?Q?NQ9/+CLx1ePxw3oeRrDmr+Cnn2z4bLvLZW164VTdzNc/apykiOuF3EgSUN6P?=
 =?us-ascii?Q?o9ngpHMFoY8cQ0GeWj1BClDnqIdxHkdVyuUQ354dyYaMKib3HVTlt25vpTh/?=
 =?us-ascii?Q?+pqIujf/g4dC8Y1szVyWRmdOnmy9llxRqogRdBnZVzw3TEEM8Qp7dxGj+oWJ?=
 =?us-ascii?Q?edjP6wUshddeN094rE6L2CoNHfOH8J/X2Hz5lSr/PVdr3VwF0SL8q7acorL5?=
 =?us-ascii?Q?xmZr1GqkZzGQHwaSCWfGgR6yH7fC/TapqKYncy3ShgUu428ENuras2eRkGs3?=
 =?us-ascii?Q?GRkKAzTr8J6ZhNphzek5QJkGFKbc9jrL327QhK00DZjj++K9UoCMuNku7H5Q?=
 =?us-ascii?Q?m/cAMIUrhDJpEc81LQgZZCh2uLVQlNS7Xgo8xuGLZhmLjePzeFW7ubFxpRxg?=
 =?us-ascii?Q?sHp30Wjtzbj/vLjzQ8QPEcXT/WVyDQtRztPAkFLRNa1oCp2raAVaNsL1QAuH?=
 =?us-ascii?Q?8Bfmo4h/dg=3D=3D?=
X-Exchange-RoutingPolicyChecked: YtiZ9ywiCOcnwCL1JIXYCG4u2+TDCv9U0l9Nt3e7jwQmuCyDwGEjhAo9aMQpSvMlvDHcYJGN4WGezz2y65vrk/pT0xN7niWtlqapChpz93VxG04PBn+nAmtPd02F7XSrfD081ExzIGTbhhDbln7XsVwUTrPKvEYsFqyIONiCwEzcd/YQjpbgxgR48atuVy3AA1B0sgjaWek4zEIa4N6rBll+SgWCn7Kk/AmO8zRrxvvuQiQI1NJG/cHnmRMb2GtbY0MY8BqvxwC7eOMVB0gVkBUXhvWHOKkln1bqDp8Ubq7gZtfuTTYZYd1F/OZMy1ZejBOGeGJRHHeUrue1NLbDiA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e94abd80-da3a-45a7-70c6-08df573a0d43
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:51:35.6473 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w1IpXd16FJ6UTwU0lLWQl4I/orKya47dSwK35fv2pOg4uGv3644svfU6Z4eGcP9xh8grUVnfCIFC5x+zpwky6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6469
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

On Thu, Dec 03, 2026 at 10:06:46PM +0530, Karthik Poosa wrote:
> FSC_READ_NUM_FANS returns a bitmask of enabled fans rather than the fan
> count. Count the set bits in the mask to determine the number of fans.
> 
> Fixes: 45832bf9c10f ("drm/xe/xe_late_bind_fw: Initialize late binding firmware")
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

and pushed, Thanks

> ---
>  drivers/gpu/drm/xe/xe_late_bind_fw.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> index ad39383a7e41..13516b3a1be3 100644
> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> @@ -226,9 +226,17 @@ static int xe_late_bind_fw_num_fans(struct xe_late_bind *late_bind, u32 *num_fan
>  {
>  	struct xe_device *xe = late_bind_to_xe(late_bind);
>  	struct xe_tile *root_tile = xe_device_get_root_tile(xe);
> +	int ret = 0;
>  
> -	return xe_pcode_read(root_tile,
> -			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
> +	ret = xe_pcode_read(root_tile,
> +			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
> +	if (ret) {
> +		*num_fans = 0;
> +		return ret;
> +	}
> +	*num_fans = hweight32(*num_fans);
> +
> +	return 0;
>  }
>  
>  static void wait_for_worker_completion(struct xe_late_bind *late_bind)
> -- 
> 2.34.1
> 
