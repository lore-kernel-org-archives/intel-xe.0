Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2A4606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 17:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jkcoQV8j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B257410EE6C;
	Wed, 16 Dec 2026 17:52:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DC3C10EE6C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 17:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797443561; x=1828979561;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=tqWO+41BPcbGT5k2ONXJN+P/1axNUWr5W3BSXjbpclI=;
 b=jkcoQV8jxZGjuX9nMlAPUVdKV0Cc/9GMLPHhm1K8GNLU6siWTBseXcA1
 meAvUIJOchiDSH0+9/eagZ6rOcIhREqQ7h8kER5p7YMRRUmVIOTuTHAvo
 +fBLhefoNrWJI1jgZH1Z5k8hyoRVNnhp4iVqpYTTBimUrwk85u1n9jsJ9
 8Nr0jXLGRppmnTxwxiBORUlxowpC58pNOxjIDL0VEFTlXEGqoM8s+Gf6X
 9KIphC7OZdzHRL2Ydvpk+sRBPxNetuCYaMTeIpZ3M9DMwGIaWe2jtQRII
 dzaH70swkIMRGbJwmnvsvuVWqVhe8xWUzUrAqvG3hV/lpCIGdcMUUjHkh g==;
X-CSE-ConnectionGUID: Rfnms6EVRQarFFYGRGW8IA==
X-CSE-MsgGUID: irsP/g1PR4ahPudXduwVsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6566068"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6566068"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 09:52:41 -0800
X-CSE-ConnectionGUID: idzqlaTURFmg3YLeI/l2QQ==
X-CSE-MsgGUID: eaqQVi/BSmCOvUKAlmnj7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17278261"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 09:52:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:52:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 09:52:40 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:52:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FGkOy5wbcUsyPkTNO2M+7gcUr2/yN+DaGRA0BFYHKLkE+GOT966kE08xLbtaZ8v5fJ8PSylFAbEeGooRF6biMuLlEOyRSwgQFYZVBEuFRw/W0Vm5I0ATE6wMLEltAl4aaQtTCH8fZAkYpGQtNsAG4uj0p4tZGNRgq+nFhxBnkjrbm+15c2TSttbt1yU+aZ81MX05dq9hAgz4ZpT63W6eDubk5YyudoLmRRDR6YKrdtfO2086vy3+NucanWJlaNVQXY+iY3h4UwVl5hYNVHFOE2KC8EoGhFBBfkbrH810WmVL+u+EdGQyeNF6yOv9+fx3EMKVRqxcMyDuxehkf0oj1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tqWO+41BPcbGT5k2ONXJN+P/1axNUWr5W3BSXjbpclI=;
 b=aiUBab3fsK/ZebpDWlqTwKnPCPzfSc/qrbIk6qXVNFaLMSUe8JqhHBt+X1ZLsGVKOC5f6kvRvPwaX4rjsZ3Vyz7gz7G8UIu/1mAgQm7tKxhj1ZZIZ9BCd7et50TUuhksLBlM8QHh19q3KpM5lvmoqmVA/Y5f79Wsks4YhSvs5vwUQlnNE5IqRdz0Acf3C5k8lD95/qRCpOIhgylS8eScprxEgNzXGfXn+09hqOflPIARZ1WnmsYl55CASiBP1MT5JdXIvgOOuzwT0adm15MVdC5FQ8a9cIwkAz/wq1zmGJXGySQCgeeD82ydUwn9icMWROR5ZYFLvvjYCggxBvUgiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by PH7PR11MB7662.namprd11.prod.outlook.com (2603:10b6:510:27d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 17:52:35 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 17:52:35 +0000
Date: Wed, 16 Dec 2026 09:52:32 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <vinay.belgaumkar@intel.com>
Subject: Re: [PATCH v2 3/3] drm/xe/guc_pc: Clamp the minimum frequency to RP0
Message-ID: <20261216175232.GC6134@mdroper-desk1>
References: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
 <20261214083146.2454582-8-balasubramani.vivekanandan@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214083146.2454582-8-balasubramani.vivekanandan@intel.com>
X-ClientProxiedBy: BYAPR02CA0030.namprd02.prod.outlook.com
 (2603:10b6:a03:54::28) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|PH7PR11MB7662:EE_
X-MS-Office365-Filtering-Correlation-Id: e3c664fd-0434-41c9-1c74-08df5b9d5d8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|10067099003|261028144727099003|261022113327099003|261021123027099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: P/t0VRxKZrjYk0zZ+lXqgUG/WrTqejUVl3WUIQ9JlSvgDSPycn0bYkWGpxuLq2PdM9L8LWkNhpaTbAp91Cweh+0rzR/0TBoNIJdS9ioIj/yVICXK3d/nCfDAApCZTw9tBFaYK39J9j53uUEzTlLR2I8X8rXVkVe3iFcW1CdP9qbI0Vm9aQd7t5uGus++4D9LfDP60TYxhXCxdC4dBLvWH9ckUBdS8yxPOqYVXzjrr7uOXnXWXYw7c0EqGvkuHMjqp6uRbBp/2L0Oqsp13QOLSm7g9wqZlltEimZui/ChP+jf5svADVS0llpxCrOChjj69dLyK7PKLm8KwW1DlrUpC/7zwsLtPEYozE6ZrDuJLGUSvNpHC7ihkYmZBeGsgjPtAs71CHaCbkCYsBjFypNjFQoM9+8F1PY+jcVo2FLmvklrP0u2Pkdj8abz8DG733jVQeACXIkKTSGMbekaYdPlKnvpW4AyOhQzUegO5stoWYMjD48wf1eE9KnxCV486mSxT8CLizanZf7ZQkyWXrwgKXhwrrjHxkllDak/Hb/9mc9PfPCfXBFus9qPFixbT5S08HyfA/PK7I3RVfSiah1NmqIUyD+cxwfeybF7CLveOP2XDj2AffMAR231NzzMq8BH51AaPes4Z3Ao6WNvETYv0WkMBI8rS6tDN2/cAVfilTg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022113327099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(4143699003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DbQRZ9eK/FC8p/UVmXOvh6sn4iXMMEmrsM/TNQUWKsMZJKYleZhdGzTKPlg8?=
 =?us-ascii?Q?YKCXfCcdSOcycQ1gEsexoM0vidynmm4Bku+XoX2t+gG8TWHQNVW49FTqgCgM?=
 =?us-ascii?Q?z0ePTfmVmULSZak3DdO1Ek8Axt/YMTF6VOyzHSnBqmLItlNjmRa0vFyFIzUN?=
 =?us-ascii?Q?gOMNil3aKtszfSHGtIA9NTeUXNo+0BSWgIkcKw9hCm77CiHpeoLPSo79U+Kf?=
 =?us-ascii?Q?GwawLDuaMPn5Vgm6deZTWBjjKTEg/sMj+O+BaeIqV/9pi24Qh6E4enWYR+lo?=
 =?us-ascii?Q?jwWxWgk6NxVdAmIlTS7i5bfvJbeMmfK0EJgWh5c0j6lK5jszU1QAWpOcS7IL?=
 =?us-ascii?Q?ApZj2Fk4BZFyRVFTqbwfp30LeV7pPUO2PwvW6ezsMZ1KwewYKfjfKO5cieGj?=
 =?us-ascii?Q?Iz1S3ufteAp3w99X2N4AiY5vWSwp4ziUF/2P5FvN6YWKDJVWszEJt/oD+jVr?=
 =?us-ascii?Q?MZcnAd4Jo054E8QyL5qdy3DRq0QacFX9HLUyyv9R08tDIlGpv3RCY7witXn3?=
 =?us-ascii?Q?XC5vLHa+7i7n8BN54HrWPX5zIT6AWao0Y++ZurCRmASQMg/9eZ14jYvfATi6?=
 =?us-ascii?Q?toY74sK6YVwAa1zeh/xLCCJG6HzGdt4wjlxsWuntr/5ltazryFId4qM6Qk8I?=
 =?us-ascii?Q?w+b6NLx7kvU5w3uEog7glnBN+juCj8p8sY75OUiS4zMH+wpc8kjbRsUmMwqo?=
 =?us-ascii?Q?78VtpPzg+gUpHAzhgLjDJbr2l87UqP2ooox34gOWwKewe+kMOArcf9y2Q+BC?=
 =?us-ascii?Q?6ZviShl/SAMEZL5NUhA+P9e9NihWqsEhpI8FIIYZckd7cp3axqglaQZViext?=
 =?us-ascii?Q?UQ3TSGAr2Df6zZmCUz3pU5bj/axxCn9wuX5G0F5+gbuNcX6twMi27kxrhB7m?=
 =?us-ascii?Q?BsbYSNczNJ7vRp4XrzliJIGXJdWiv706NXm+a5K5mDvxkWgr1uqWm+HNkW5D?=
 =?us-ascii?Q?ibEcVGkHiohhYStaXLAXEBjSdrL3E1rn31ZBk4s3TkHzqqWHaMIIJQ4F8pdg?=
 =?us-ascii?Q?M3sTTBKc8Sn+StTvdIFfxvaG+MaYa3vxTcfAKO4aTjtjjpnh+W3VfsBhY/6w?=
 =?us-ascii?Q?u+jQlUP4WIEcbxe6Unu5Mw3wNGwQHn7jXUonJgC/WB6OYEgP99fk9nsilePV?=
 =?us-ascii?Q?aA2jQ4ogH+3vYIO1LleVr5S+NYqQ7l4UMwM4RP2wf1I7ggzXLHnYzq8FzDQ2?=
 =?us-ascii?Q?aCt+OEmDULILKqsiAmctbDq/ETTH9YHMkoMkrB7mBTFSD+eu3+Q5u6aRut7z?=
 =?us-ascii?Q?0XgPoPjAKKaLSBwObdcjdaDwfsR6rCgcdUsqzafZkTq+a/1fnnYVs/SSMOqq?=
 =?us-ascii?Q?p/uaGh0nxj2r6H4uz7dJ/QGpYUxa4vP2YVLEgqDC8dIwE/3TFCto3SRdf/dO?=
 =?us-ascii?Q?+GxmKF+qF0WdRLGjFEV9RUbnaj67yF4sWspyxiqLMpYdWoOSf7xea/BlV7rO?=
 =?us-ascii?Q?cbTxpua95ojFQyYhLUddP3Y608/rSJ+jk9mwEqqyEOVKzOZw+mXGLcKSm4QP?=
 =?us-ascii?Q?djfGfuvNM96DHJcWorjfwKFxvNX0oS4moRoDPY5h75LuhNze3rLjLSGQiCGj?=
 =?us-ascii?Q?ywKBKdaNARD3JK1uQtcOPRXP2mlKCaL8QJyT8QUkp4d3eC4zyIX58zpJGv5r?=
 =?us-ascii?Q?CirtPfq4SuhLCVEBbmSCgPS787+ZiRmapVX5R4H+0om06QHa19pUz4EIYmfC?=
 =?us-ascii?Q?V63Ypzkb+1KGDMchEmQrNm6kV+gPm0++cQrrFZUm2QmN2GKg9/riKzQe8gNK?=
 =?us-ascii?Q?Jp5e6iyRhE7DQS8AYrQ2ECG814NxxGo=3D?=
X-Exchange-RoutingPolicyChecked: Acx55dPsHhEqlJHZMH9ybzjw9qhwVqM7AEjNiqK+k53Y3NH33V8ppWj1DDrp87R+hml/sJtMnjyrAhY26YaJdqY2n2Qlq6F2htCdTZv+l+UTFwcd/C5Et7Hincaq7V0CnvuHhc9MqkXi5X9iA5gZK71o7E5tESNZC+Ztue4AO9Mbk4cHJ0iHXEqcSarpBm3WTYnjPojV9ew9NFQflOKq2UhHa6QQc1zbUkE52lxB4gCuaLub6jZ/jJySwxxWYeUyfjAoGQWE6g0azAwUDn9fj1OeoFWkgDefUhU0Tkenh8UOp6N7Xst3KCe+8zE3NKhetxz2N8UQsenn77VLsnoq1A==
X-MS-Exchange-CrossTenant-Network-Message-Id: e3c664fd-0434-41c9-1c74-08df5b9d5d8c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:52:35.1237 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +nAZanr9ABmxTPOdS/bBoREn2DJgcThUgEtLLRpUBSwabx6cWnuaA27+4hD+cZS2iPTc72QNP4bY2WMRbsv/0Pwm0bZUkvB8Sw3F+GivqIA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7662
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

On Mon, Dec 14, 2026 at 02:01:50PM +0530, Balasubramani Vivekanandan wrote:
> CRI and BMG platforms set the minimum frequency to BMG_MIN_FREQ. The
> fused RP0 can be lower than BMG_MIN_FREQ. In that case, pc_set_min_freq
> fails to set the frequency to BMG_MIN_FREQ leading to driver load
> failure.
> Clamp the minimum frequency to RP0.
> 
> Fixes: 0305271b007d3 ("drm/xe/cri: Drop force_probe requirement")

Since this fix applies to both BMG and CRI, we probably want a Fixes:
that targets the actual commit that introduced the problem, rather than
one targeting CRI's force_probe removal.  Otherwise this fix won't get
picked up by older kernels that supported BMG but not CRI.


Matt

> Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
> Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> ---
> 
> v2:
> Remove the check for max_freq (Vinay)
> Add a debug print if min frequency gets clamped by RP0.
> 
> ---
>  drivers/gpu/drm/xe/xe_guc_pc.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
> index 77defd820dde1..9637528a297ad 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -944,8 +944,14 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>  	 * we aren't expecting high power output across board
>  	 *
>  	 */
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> -		min_freq = BMG_MIN_FREQ;
> +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
> +		min_freq = min(BMG_MIN_FREQ, pc->rp0_freq);
> +
> +		if (pc->rp0_freq < BMG_MIN_FREQ)
> +			xe_gt_info(pc_to_gt(pc),
> +				   "Minimum frequency is clamped by RP0 to %u MHz\n",
> +				   pc->rp0_freq);
> +	}
>  
>  	if (max_freq != pc_get_max_freq(pc)) {
>  		ret = pc_set_max_freq(pc, max_freq);
> -- 
> 2.53.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
