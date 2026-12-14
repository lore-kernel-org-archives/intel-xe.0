Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCE0606A689
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 21:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=er9YHMg4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4021910EC90;
	Mon, 14 Dec 2026 21:40:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17C8510EC3A
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 21:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797284411; x=1828820411;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=q+ChGftB2bTQAO4fFdG7f9LwZxtY/itxIv5G+qpUL5I=;
 b=er9YHMg4rF4ri5V1ioiwqizGND1pEIZxJ3gD3PGtnrE7bhwb3BIdlkhC
 YGGMFCZVAUWKhF82C2bQRcpvbl0wzU7SxDkoRT2kAka3O/X3AU7fDIXMr
 X2D5uUQpKRqx7eG/XFlpJRUN5Qg1uiLCT8TR+nC2Edti+0OgCEfW3Cg78
 swQpwzt4ZawonmZv2Z53zfY19t8IslkOjeOF5TzIW8XRLM7Dpl7ExvMt4
 JARjzvHAnKwV5eHFSk04VXr5atFTl011oWnydH2DidmjkZgkIhEdKu2t1
 zh2nHcL7O+odOehwJyVwvm5AO4J6Q1m7zHkNtbwxwbQPsNtOkYmScBpb/ A==;
X-CSE-ConnectionGUID: 3BuJcNz5SGCw76w4QIuN3g==
X-CSE-MsgGUID: kThKRaaiSLih80k9Pl25Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6252301"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6252301"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 13:40:11 -0800
X-CSE-ConnectionGUID: kGHdyID/SQ22L+SsFlgM4A==
X-CSE-MsgGUID: wfYvl18wS8KpX7vUG9Bivw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16968322"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 13:40:09 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:40:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 13:40:07 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:40:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VyUCVC3Y7tWzitL9Qf055L6Pe5JD3Ul2L4FfwdpKh71cYxg7M4FmYvOfhnUNHWw4FUrO60M5Zg4eJNBKxbFuIGZJraRKS5zHJ20yk+1tMPkOHhNmodfECyBDn/4L4tlymcc2MmmFXOQChBJsEkGwWAbG6mgEZIrqw1QWbV0+yDNZ30QGAI0XSqVcsRpMvVYFjXa2xdMjXhaidibEjFnPkyhhVpRMBk0DfFcQaeur0Nqo8Ra4H3wqx+y4nooyrrWOKER22kRim+V5C0d97raDBQZNv5idfy3BOKqKXihQ4Iz03PIDmSkp+mk8s/9WJrhat2jgaKab4L4CsLkhw2x3cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q+ChGftB2bTQAO4fFdG7f9LwZxtY/itxIv5G+qpUL5I=;
 b=rToNLT0FK2uqo3ZrDt9rEXrOx20Kh6z1nipcHkqNgEOrzZtBxxLMDsDGemOwBJ9dOphIII3uDLH0xJVs+K2K2lq/MmbKFp/r7iVQ3MA5YB1tki88STcppkuWS8gs46N8AvwSQ/S33V0iMVIM4s8ZYEujI7JOmv8V+zZwzsc9MMgrtthzMucmKpNyHJ6tU3vI0Q+jlt6Kue6iuH3yy1IwFAmfoOf/ZMHqjr5PIattHeqz8g+aPq6BkMBw3e+gKyHnZg/ky58jzwcOJkj0evnsJFKXMvFR3W5zzdwFJz867GugTmW0Y4C3zSMJy6MbFgg4Vq2dwHtaGFhF6yUmeVTX/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH3PPFDC3198517.namprd11.prod.outlook.com (2603:10b6:518:1::d55) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 21:40:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 21:39:59 +0000
Date: Mon, 14 Dec 2026 16:39:55 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <ayaz.siddiqui@intel.com>
Subject: Re: [PATCH v1] drm/xe: Allow overriding Ocode firmware file
Message-ID: <ayBiKwnLdhQ6nGSM@intel.com>
References: <20261208064452.2433083-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208064452.2433083-2-mallesh.koujalagi@intel.com>
X-ClientProxiedBy: SJ0PR03CA0268.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH3PPFDC3198517:EE_
X-MS-Office365-Filtering-Correlation-Id: 452642c9-d87e-4fb1-b091-08df5a2acd67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261022113327099003|261022075727099003|261022115727099003|261026140227099003|11063799006|261021121427099003|261022105027099003|3023799007;
X-Microsoft-Antispam-Message-Info: hRT/kWDjtEgJmHH7Fmb/D/W2+kGqmsRqm2VOIOeU1CNEYwuT3HIBeCO79/Nml8T723J3Xn95AefzW/EOyvQwr7oIv3ujdOKIFR7KDHQnsGJTjTAxcaWj6mkuYm73N1nTUG8M3maIJG+1uNWBKBUcmaeQwWxCbG+SJeOosnjIES7sb0DuYENHto7LenQ1m8waLOAw4nKGX9cDPjB/5DXO1heTDxTeUBa+OLTYxD4zYAIbD5/3EOm9j0/rs9xbx/qwVnIV/7u7O1kHrSfGBw445v40KMBsK9LYsN2MQkEYLjrfGnjhK6/3DzpA5hD9K7dKcJavQHodlB4Jl23KwBJkb1CGzk7tS2Ycerno3N85gr7SKNiiQvVIJee/mqmGxD913jLgf/QGH6raQudBfDd0P5BvaoUTmXDTcLSCMRNfHJXIZ3Xrye6tbmMO3+EY04/6vbGoUkPHin1oQXckjhyO5Aq6PnW3bBex8kswpnSeqOQySxDtYA72ETlsyHY0ecwWFwVgjIbkLYZmeaO1RcdSmJl5ouabdHT+WdKp/hSLbzLoJfsJzUPRbMByphVZcCU7Kcg+jEKjisOyyi6EHQbig7TGs+y0TBbdpFq9IeXKjDn91qAwoVGeW7mtfEguA4FWHmZhoyq+1pzHmgNKK3yesE+QXpHhqvu8yxqDu6ScyNY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022113327099003)(261022075727099003)(261022115727099003)(261026140227099003)(11063799006)(261021121427099003)(261022105027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JOa+249hQlBfX6DumMbJkOxcr3NIkqy3azO1O44LFpGCMB5QVUsoKPcHmgsG?=
 =?us-ascii?Q?Z7swUHUxBftUyRbisXX5IfmIstc4BdUbPNtIIs8wvs2qE0er9FuKzxDz57qc?=
 =?us-ascii?Q?zZwu7N0Koh92v0mkv4NqG3MZZ2J7dVGCJhn+bJs4L1g8Au5CqeNDyelJlzHy?=
 =?us-ascii?Q?3nBFgBoJXpUyJPwubZWjwnVCa+7NU8mASriO9I99s7St/yFB2tSC2/bMv5DZ?=
 =?us-ascii?Q?ESXP6XYwflqr4HN2+IHhxBMyd7vB2u62tLC6O8l2dDxUo12RkR9aI5uK5YU8?=
 =?us-ascii?Q?Ds3/KAdrueP1fk7q5m9GqhqjkjlR+QGb8jKU/iMANgyulGqZ35KKLg276j8X?=
 =?us-ascii?Q?j79oVNLAHucNvjgUM/44BfVZ/3j+8V08ND0QQaFGMiFeWyAylmW9zwI1Y3uh?=
 =?us-ascii?Q?vI0eDzQfjj7/ktHwysFhnVgcet3SvL6mAyx/S1oGdI2KzZMZ7t+s5TH0KyTw?=
 =?us-ascii?Q?dJyNEAiFxsr6SSIhgx819Z3bXsF8LYt2wA/+/KJ7kGQMU6qZk1ifNgheEMEX?=
 =?us-ascii?Q?g7gFU2MH9/kHoVaCtj2wk4q+HYWly1c8nq3BRco9b7VkqUb5R+t7CH3GSokv?=
 =?us-ascii?Q?GDz+MzTrqOywaFVcYokoEDg8xjPCJtPsPAzcm7fGHmgwxjQVYWlKyss3cbrW?=
 =?us-ascii?Q?qd0JGufaPplHI50+J4tPcGy1jdlR67S2rdxc0YTwXRay/fD4oLjUSk3zkM9b?=
 =?us-ascii?Q?cOgJu2PPl5c2pLwIhWZF0bNzO74FR2yWzbsWnXybM2QzR5ZBfJUsSbF3zMSW?=
 =?us-ascii?Q?lcVV3+7AXC4p52HjgeYXuM+mFKLiJl2QFJ2G2EEDN68vFp8QNVXBCWcgor7I?=
 =?us-ascii?Q?47V0RKvZBswRedIGXX6INBbV4tXL9SXOUpDkYLRDrNm2WdHxhkTlqBK0y9VR?=
 =?us-ascii?Q?GRpy87DJwdbqyEcPA0TMeOtm+yJ6hyHodyiLTG6RHsY/y68U6Huh4NY54PDs?=
 =?us-ascii?Q?il/kgEBPMUtxnlA0s5IpvzW/yOE2kHMVxbErSMBdGG5OLi2iTSgVr3mn0C0v?=
 =?us-ascii?Q?UrLg1lhJCHa2cOpx3b6TyMPshu7hegUz47lve173IvqA9rTi2Fs3SehRVcIu?=
 =?us-ascii?Q?USRHKVmB61642Nm3bcJ1n/lThRipQ6r1yZ9DlIPJYBxT5CzXsvpQ7bNkrUVu?=
 =?us-ascii?Q?VBJSsDXbOS469GtVqAxEf3iacyV3Lync9ldczl9K+Qyg8n1aq5DwihwYBzEB?=
 =?us-ascii?Q?k7QJ0/DPCoxemY3Bez+/u9+GUrwCIGwak0N2dDmeB1gvpoBeDM6SKb8Recoq?=
 =?us-ascii?Q?BUxr/je8Mq8ahjLV+PCPtEz5TSgvwCXlLtvKucqRU/7TGhZOazvSSWAKzqOZ?=
 =?us-ascii?Q?GuTb6qUDm9wvYGjI9kqkli0iHSnakLT95si7JWFOG0GRemksGq4UeqTdWGSH?=
 =?us-ascii?Q?MnSCuJaIplVUJwbGf5cba5Ju6e8lgpuTMd4F/6eI8V7VhdML+2Aa19gdwbZe?=
 =?us-ascii?Q?2YKToryhl+ch6AHT8TgYru2aHc70ifXihfx/uaWSLG2T2JWU0lZQ9uc5ESS9?=
 =?us-ascii?Q?Tipzng5KjO+Gq002VmVrJrCz/CcdCsjijEG+6A9wSuvp35R2n5UXZYDGX188?=
 =?us-ascii?Q?d8mDfoDOdvOmZ5KAkJqtrsrX6USJTPzSl8pSQgI9mvhE9sYw5Ge15f/zKT7P?=
 =?us-ascii?Q?/djHHSCSe+GbXkb0Bsoz2dE2vu971U5851s0xC/vShwrpmmmPQPF2i/Eykwm?=
 =?us-ascii?Q?em2uQXyWL6PcwFm6iFfNq6XhtBp+TcXMhPg1vfwx/rxBSywhN5L3qg1fsdL1?=
 =?us-ascii?Q?9One/HAt7A=3D=3D?=
X-Exchange-RoutingPolicyChecked: XR/bzDqMzy4esAAEbDQzabJeYt88m34QiS30n2IevxTiicXOWW8l68xHtSUG8z1IE5JsIFV3qF7RNhewy+LidamP+s4gkQGm/xpaMNAQ0eynJWy1ajkGGGr/hu6KdmmCnWHytwCnbBRHxVXcb8KmFoTmrAHuMQOZfVuTp0oVBQUq/vQ7xEizGnnA5LEmxi+Af+QndshObBHFyk2TIJiUmMG1FOi5c/Uy9c9OWxGVMTuQ7m1BGMoRTK53VwXY0y/m/gPFKXkqNFB7MK4BXUi3TkGf2RXLcO+joM7qQEf7Z+I5mmB/M3ncJ/lmoD94ij+nwN5Z0JVaJCMchRa2JamI/w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 452642c9-d87e-4fb1-b091-08df5a2acd67
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 21:39:59.3711 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cny2ySQvUVhGYfiXVX2hH1DgxitTurnis9XFavFPi5CTa8MDVz7jf7oN/QLoi4KjdgLvn9hg20W4ENMqUm+QxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFDC3198517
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 12:14:53PM +0530, Mallesh Koujalagi wrote:
> From: Badal Nilawar <badal.nilawar@intel.com>
> 
> Add an ocode_firmware_path module parameter to select an alternate
> Ocode firmware file.
> 
> Keep the existing default firmware path when no override is provided
> and report failures when the requested override cannot be loaded.
> 
> This allows testing custom Ocode firmware without replacing the
> default image.
> 
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_late_bind_fw.c | 21 +++++++++++++++++----
>  drivers/gpu/drm/xe/xe_module.c       |  5 +++++
>  drivers/gpu/drm/xe/xe_module.h       |  1 +
>  3 files changed, 23 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> index ad39383a7e41..bad26b703210 100644
> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> @@ -15,6 +15,7 @@
>  #include "xe_configfs.h"
>  #include "xe_device.h"
>  #include "xe_late_bind_fw.h"
> +#include "xe_module.h"
>  #include "xe_pcode.h"
>  #include "xe_pcode_api.h"
>  #include "xe_pm.h"
> @@ -336,6 +337,7 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>  	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>  	struct xe_late_bind_fw *lb_fw;
>  	const struct firmware *fw;
> +	const char *ocode_path = xe_modparam.ocode_firmware_path;
>  	u32 num_fans;
>  	u16 sdk_ver = 0;
>  	int ret;
> @@ -369,8 +371,15 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>  			return 0;
>  		}
>  
> -		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
> -			 "xe/cri_ocode_%u.bin", sdk_ver);
> +		if (ocode_path && *ocode_path) {
> +			ret = strscpy(lb_fw->blob_path, ocode_path,
> +				      sizeof(lb_fw->blob_path));

If Ocode is already running, like after a module reload, the load is
skipped and this override is silently ignored, unless force_ocode_load is
also set in configfs, and that one is debug only. Should the override
imply force_ocode_load? Or at least print that it was skipped.

> +			if (ret < 0)
> +				return -ENAMETOOLONG;
> +		} else {
> +			snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
> +				 "xe/cri_ocode_%u.bin", sdk_ver);
> +		}
>  	} else {
>  		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
>  			 "xe/%s_8086_%04x_%04x_%04x.bin",
> @@ -381,8 +390,12 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>  	drm_dbg(&xe->drm, "Request late binding firmware %s\n", lb_fw->blob_path);
>  	ret = firmware_request_nowarn(&fw, lb_fw->blob_path, xe->drm.dev);
>  	if (ret) {
> -		drm_dbg(&xe->drm, "%s late binding fw not available for current device",
> -			fw_id_to_name[lb_fw->id]);
> +		if (lb_fw->type == INTEL_LB_TYPE_OCODE && ocode_path && *ocode_path)
> +			drm_err(&xe->drm, "Failed to load Ocode firmware override %s: %pe\n",
> +				lb_fw->blob_path, ERR_PTR(ret));
> +		else
> +			drm_dbg(&xe->drm, "%s late binding fw not available for current device",
> +				fw_id_to_name[lb_fw->id]);
>  		return 0;
>  	}
>  
> diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
> index 897724cb5cfb..3ee5c9b52275 100644
> --- a/drivers/gpu/drm/xe/xe_module.c
> +++ b/drivers/gpu/drm/xe/xe_module.c
> @@ -64,6 +64,11 @@ module_param_named_unsafe(gsc_firmware_path, xe_modparam.gsc_firmware_path, char
>  MODULE_PARM_DESC(gsc_firmware_path,
>  		 "GSC firmware path to use instead of the default one - empty string disables");
>  
> +module_param_named_unsafe(ocode_firmware_path,
> +			  xe_modparam.ocode_firmware_path, charp, 0400);
> +MODULE_PARM_DESC(ocode_firmware_path,
> +		 "Ocode firmware file relative to the firmware search path to use instead of the default one");
> +
>  module_param_named_unsafe(force_probe, xe_modparam.force_probe, charp, 0400);
>  MODULE_PARM_DESC(force_probe,
>  		 "Force probe options for specified devices. See CONFIG_DRM_XE_FORCE_PROBE for details "
> diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
> index 6272d9e41207..51762472440f 100644
> --- a/drivers/gpu/drm/xe/xe_module.h
> +++ b/drivers/gpu/drm/xe/xe_module.h
> @@ -18,6 +18,7 @@ struct xe_modparam {
>  	char *guc_firmware_path;
>  	char *huc_firmware_path;
>  	char *gsc_firmware_path;
> +	char *ocode_firmware_path;

Since this aligns with all our legacy fw handling I'd like to
also add this as module parameter.

Cc: Matt Roper <matthew.d.roper@intel.com>

ack? or even for this one you prefer configfs?

>  	char *force_probe;
>  #ifdef CONFIG_PCI_IOV
>  	unsigned int max_vfs;
> -- 
> 2.48.1
> 
