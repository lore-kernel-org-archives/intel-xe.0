Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E6D606A335
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 19:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CBBrQrOX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C8FB11230D;
	Wed,  9 Dec 2026 19:00:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF28411230D
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 19:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796842836; x=1828378836;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=9Ispd1GEVq6/FnqNSjrhTstaWrJIOnPYCpAYBFX1L4g=;
 b=CBBrQrOXjKcYjjDE5pK8xY5mbx6nG58IS0zfhfuyewVMGAWD7ZuHut6h
 k9cnczMQyx//bMnNqSf58CjHIssSES0H70RPg2l28hu7STe1Njw7p15lK
 AfDXq5FPToTOlvhLjiHcb1L4ksGXShjjkUyLQIRbjd1yvzNshXsWwtMc/
 qPf4GcjWWnWMy4nR/yspRDrotfIjfoqo3r9laLOmMjS+i58ThaYyctT+u
 dwcUNgHhODIK6vvFXI48CkFYPKkVLMsrJ8SK5RKf0ZwecTeseI1k00/Dp
 a9vyr9aNRRiZuoNA+V0uQyAaw8crjV1pWxCuxCyOdtzJDLBGoutzomCSB A==;
X-CSE-ConnectionGUID: 1BYpR4VPQ8e+TWqgekAeLg==
X-CSE-MsgGUID: SOM3lTEnRrm1Gozp+Ptofg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5904373"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5904373"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 11:00:36 -0800
X-CSE-ConnectionGUID: zPCQdP5zR0KyCMYaMzokyQ==
X-CSE-MsgGUID: oPnQKy4MQJykullZ9Gg1yA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15385971"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 11:00:35 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:00:35 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 11:00:35 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.62) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:00:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b157XoTMW10ZO38R/CVKgtBwUkMLs7Rvv8ztd1y4Dl4/ktSGlCPBqFGuFGjSUz+C1UnHjiNv0T3MZHZCwkwMJ4fGW7OiaRmhNxy3yycRVrkdbqu+KNV5GicUbuDjMlJb+1+NYbiYFWQ9IvV74HQKnSz8d/l+u9dfAWrvoSxlth519QZDToEx4c2pfXXAncgV6efvhPexrTA5eYVSiWzbwxxg9KVtJ/h5MYjnrCWp/mGep5iNT/P7CkRQnGMR8cELoZq0TNhoFir1KIZDrqLU0LgAHoM7PMnabqWFcPOw28kgttApKaO7ue8q8GALztVQydDE8Vl7Ejyr8gp7Oku5bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Ispd1GEVq6/FnqNSjrhTstaWrJIOnPYCpAYBFX1L4g=;
 b=hDFs8RdLshTZkDbWzaidwesXHPCIWDyWKZUitvxruoWVIQgm/XVLd1Fth8O1q6askKcj57yEVq1uUWzrcNWOA/36gUaNXOgp/vGIutXQ3y6wvTK7NQA/eM0Z8C8VZMxpMpySgkOG0FzllUbLMtAEuRtYSTnsIi1EJ6wcvU9yYj+h3GRakzFdSY28gxd2kYXeLgf8Cso/C4UleaZKLcSm2ueymQ1vjOaIs8DM6//91bfx3YK63Pj4iTkcg6uSj/ZPlq2t4VeqgZUWNI/BXvtRliM6RAG7IJa+FyaB5qoPwf5UYlDFnx4ge/p37Jfkh4qZJ1qCJ3JNmqMZYY3PZd1Lug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by MN0PR11MB6256.namprd11.prod.outlook.com (2603:10b6:208:3c3::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:00:30 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 19:00:28 +0000
Date: Wed, 9 Dec 2026 11:00:26 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <balasubramani.vivekanandan@intel.com>, 
 <gustavo.sousa@intel.com>, <umesh.nerlige.ramappa@intel.com>
Subject: Re: [PATCH v3 1/3] drm/xe/mcr: Add a function for multicast
 Read-Modify-Write
Message-ID: <20261209190026.GU6134@mdroper-desk1>
References: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
X-ClientProxiedBy: BY1P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::7) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|MN0PR11MB6256:EE_
X-MS-Office365-Filtering-Correlation-Id: 61a5cea9-38e0-466f-f962-08df5626b09b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261026121527099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261102123227099003|10067099003|261028144727099003|261022113327099003|261026140227099003|261021135927099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: GdsqK1mi4aTyUP03rK8rGVm/U+XhiIDW+Hzrnm2L5Q8QFb649UgBiLOMiJOGWRWi/eieU+8lEPxAoE1dJRxI1aNLH7YDhCWh4faLHa90dXU3Brr7jNltrHjxOWnfRgZhPc736rtlZ3RgkALStwoHfD4V1v1t5u1Q/i2wLqC32p6mP7HNWLbRdo/ZaKmlIXhtDNSm8p3PU5h+Chjt5hTvqCr9qMOju+koXQ6xqn9BqPZ2oyxPsxb6TNCe6Wg50xbXEoqutYAC9TX4p0CsoC2n4aaH3UdgWb59AEK61VGMz1PTY5zBZ8tIJEEfco0FbI7+OeapuwPikZg5hkKC0r5XzdCorOfLIjrOp2+Na6RbOl+MmqXwfI71y0XUDnJlRJSDeJeOXol2uH45ymGTLUNglodlvQYjUkzP8N3DBYAYLfJ9FaFlJ9Xfmhdg2+V05D/UnGbz8ppPmBz4V6hA7ffbzs4WS/Kj+MrFYvw85ysLCiK0mZxeOK+6NAvTstQcIcMz08LOC22r8gGxwpLsqLqyWpHUV9BMLD/gMfE1/Csl60UI0YbS6bY9QiejvYjEFGX4Wfekum8jxpvsbw/6ywVpHyHqBHg4cBuipkcn8eHkxT8A+6bsaO3P4jbf797Bsz2yIZASf6YkCEmP5K78jAhaIywXyxjEgm5i3Me1azRDylo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261102123227099003)(10067099003)(261028144727099003)(261022113327099003)(261026140227099003)(261021135927099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PI8ed57g06OpDVUTnWW/ZTE9KX4ykf/U3hpzZEQbH7H/FdWmlZJ4SYf3i25O?=
 =?us-ascii?Q?N6Ph84SpK1dR4oH66MbB6W3WWd8uazcE+thLBKZRWeWyf46fLdEhlBTneR9g?=
 =?us-ascii?Q?7kwlF1euEeahHLUKIYZ1BMEQqxV+g2Z7cbTmM0QOMQrbTa8wlpU/b3wBv2/m?=
 =?us-ascii?Q?Q7QtU/tfvGZK/aMq+tSrnhhHixe3WHbepbbDopbPf8mbileSXvau1LChi/V+?=
 =?us-ascii?Q?vceEYYIcMvrIUECGsHneunsFM9+SYr53tcI4k/JJRFuu56AyfvxGsxjh20jj?=
 =?us-ascii?Q?upAi4bgeyRZ3vO+GOCV+CIxlAWTGT1qbovueaEI8edaQAQhf0Ebbn/ddX3Qd?=
 =?us-ascii?Q?PZX4ADWHPpApWbCy83+Nyuq72ArMaQSbp0ZymHrunxtyopJ2T89yMvtnuZqB?=
 =?us-ascii?Q?snTRjWUWEu1g+q/NJwdb8Gq23kMVkFbn1ZqVYhlQwtKbNPVPID8by0m3mTS0?=
 =?us-ascii?Q?mOvEdjecK/ncZX8Oo+XnLeYrWBXHcplj3dO3utYErJvBKKlR61+lTbdeo/1l?=
 =?us-ascii?Q?k47mPpS4JWy2NBB1VNsb41elneiB9axiBHAGLgPhrk1Jy/Ou7npX22mVKwjA?=
 =?us-ascii?Q?ZNrl8kfJz7McTGuQKz/BDIdRH3ylfNwRuHZWg6CVXwuwDOwVFF/PxboTcuR7?=
 =?us-ascii?Q?KOIj61oBBB75x7jqUhkCt97vvcIZ0BjPoqB2pHGYUVVGSGWaUn6zRrQjdDs7?=
 =?us-ascii?Q?bLWlezxqugKklmC1gRU52acTUqa3VFQHeTwk0Nd4gGTXQQGTirsBqKk/1v64?=
 =?us-ascii?Q?SubaB0fbjWm9wYTnRtzrMRy82ATEV7RWxOq9bMCutcvGqAQg3n6ZHQBDnYz0?=
 =?us-ascii?Q?MLLgM4t+VZ7IcToVtAirH/uhi0UKnrIBLF+k7LgyzNHrE71dI9MOGjqdscol?=
 =?us-ascii?Q?g5jelfJjBSx8QFU8X5bkenB2Jt3JOqolzVY3dKofTcZ80YlM8FL2kYJ4D4fW?=
 =?us-ascii?Q?ugQKw5VJmmZrsvLJr3qG04m4nRsgzIpcpu/inSJ3KAZCWrha8p5i6n05gzeC?=
 =?us-ascii?Q?xVNStznjUEMWahgNOlWDmIi1TN81kA8Pvi03Qmzv2a83tYktUGDqp3m1zNVc?=
 =?us-ascii?Q?iJIGf5vGwNMi7Hxv0hc51SK/UWVkNAspF3s84ECnAEs5g3f/nb0RWGfVCNIo?=
 =?us-ascii?Q?NrksrscT9NmAMKEXjM0P23zLM4nTas4AnTOI8dlLJPDDcTEUYP5E6WWWw+NA?=
 =?us-ascii?Q?x0tl7kQVgg+p7Xuuk7q2Os/RsB1XZ+e5/sYqyzfQcRfNz/SU+Qp/UzA8po4r?=
 =?us-ascii?Q?zPD1rT5llRUyIiYfD1djB6FFxoHeExVKGPlQH27ZuxbfJaxFTU0LF+cqo5Rp?=
 =?us-ascii?Q?Wq8HIxNRWNBP1ntC1k3k9foFuDw3SqbAy2w2Naj381am/t3NyWntQd7Bjcay?=
 =?us-ascii?Q?BcrevW3XHrfqWC1fZnlG1g/zaHNFBoUCi1WgssIWKb2exXl3CWaGBXcimjSq?=
 =?us-ascii?Q?qAfOLJ/q58kHYNSQHExkKFvISuOC1+4u+6/xNWI52G5e7c9g7DUzff8DSDoY?=
 =?us-ascii?Q?Kzpp4SYl6bIGYXXiVVlecOQp4xYw/ebg8pc+FIYsiGEj7fZlL82yxKm5d/qo?=
 =?us-ascii?Q?neBe544FHBFJWqHx5wt27p8FwBb2jBEWVtOHsdz+W8gcQ2nYPJpH6l8QKZN3?=
 =?us-ascii?Q?9y5tvAHW8yWe6vSRKFG6fREgPqgu3yZKHxGRudoNuQ7r3PnY6OrZHrhD9fgK?=
 =?us-ascii?Q?DNDuAwYvV/tYvPi0tCw25v7awxiEWCV7Wocsqm9vx5xv+X8crNmUggKNjNQC?=
 =?us-ascii?Q?uF9ul7rN0JsPgTQSQyaE0i++KNYftJE=3D?=
X-Exchange-RoutingPolicyChecked: mF6SXkRK2kt9WHsFR2R/U0ZKNOfnAkm8S/cUPgpfjpWmXTlVscN6a1u/XhoBiqTiAgNzYWt5PBBmLinjakwRtfjP2B0GOZqqanyiOTEZerC4eQoviV3oX0ciTHbw1CHjVNFjfXZV2foBAGs9dMcMnw4Zk508O+FqifwfHDYRsNraM2pKIITSXzPClcs5RcFUhgACCbX6OO4TR7LgDHjcu9wNnH0w+zkK3/z+nSSp9nIF4ljeApgXwYBTDQOgWXX0DMJrrPDTZJA7GX+ALnENSB9UE6T0Ae/8j5JTt0F9btK5WAZ7q376sNOfLXOVLHhcO7VdpE3iOg4m0Irceyfarg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61a5cea9-38e0-466f-f962-08df5626b09b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:00:28.3803 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YlApdLvbqq8s4PVGjkJGI9bhFsbnJrggQch5bwrnCdq2sePqkYubNB65poJbLuKBp7FPddPKNro/g+GoLtiQsa3MN5xVBkTQRkYUfMCSR8I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6256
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

On Tue, Dec 08, 2026 at 11:14:33PM -0800, Harish Chegondi wrote:
> Add a function xe_gt_mcr_multicast_rmw() to support reading
> from a non-terminated instance of an MCR register, update the
> value and write the updated value to all instances of the
> MCR register while MCR lock is held. This function should be
> used to prevent race conditions in the driver when RMW
> operations are performed on a register.
> 
> Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_mcr.c | 37 ++++++++++++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_mcr.h |  3 +++
>  2 files changed, 40 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mcr.c
> index 1949bf7d370a..ff2586922656 100644
> --- a/drivers/gpu/drm/xe/xe_gt_mcr.c
> +++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
> @@ -894,6 +894,43 @@ void xe_gt_mcr_multicast_write(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
>  	mcr_unlock(gt);
>  }
>  
> +/**
> + * xe_gt_mcr_multicast_rmw - read a non-terminated instance of an MCR register,
> + *			     update the value based on the @set and @clr masks,
> + *			     and write the updated value to all instances of
> + *			     the MCR register.

Nitpick:  this is too long/detailed (and also indented too far) for
kerneldoc's "brief" description.  It would be better to just have
something like "update MCR instances via read-modify-write" and leave
the details (that the read is from some non-terminated instance, and the
write is multicast to all instances) for the longer detailed description
that comes after the parameter documentation.

We should also really emphasize in the detailed description that we're
only doing a single read (or some non-terminated instance) so that
people don't confuse this with an individual rmw of each individual
instance.

Aside from a kerneldoc update, the rest of the patch is

        Reviewed-by: Matt Roper <matthew.d.roper@intel.com>


Matt

> + * @gt: GT structure
> + * @reg_mcr: register to modify
> + * @clr: mask of bits to clear
> + * @set: mask of bits to set
> + *
> + * This function should be used only for those registers for which all the
> + * instances have the same value. This function assumes the caller is already
> + * holding any necessary forcewake domains.
> + */
> +void xe_gt_mcr_multicast_rmw(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
> +			     u32 clr, u32 set)
> +{
> +	const struct xe_reg reg = to_xe_reg(reg_mcr);
> +	u8 group, instance;
> +	bool steer;
> +	u32 val;
> +
> +	xe_gt_assert(gt, !IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	steer = xe_gt_mcr_get_nonterminated_steering(gt, reg_mcr,
> +						     &group, &instance);
> +	mcr_lock(gt);
> +	if (steer)
> +		val = rw_with_mcr_steering(gt, reg_mcr, MCR_OP_READ,
> +					   group, instance, 0);
> +	else
> +		val = xe_mmio_read32(&gt->mmio, reg);
> +	val = (val & ~clr) | set;
> +	xe_mmio_write32(&gt->mmio, reg, val);
> +	mcr_unlock(gt);
> +}
> +
>  void xe_gt_mcr_steering_dump(struct xe_gt *gt, struct drm_printer *p)
>  {
>  	for (int i = 0; i < NUM_STEERING_TYPES; i++) {
> diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.h b/drivers/gpu/drm/xe/xe_gt_mcr.h
> index 75374662f10d..a8eaa8748b87 100644
> --- a/drivers/gpu/drm/xe/xe_gt_mcr.h
> +++ b/drivers/gpu/drm/xe/xe_gt_mcr.h
> @@ -26,6 +26,9 @@ void xe_gt_mcr_unicast_write(struct xe_gt *gt, struct xe_reg_mcr mcr_reg,
>  void xe_gt_mcr_multicast_write(struct xe_gt *gt, struct xe_reg_mcr mcr_reg,
>  			       u32 value);
>  
> +void xe_gt_mcr_multicast_rmw(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
> +			     u32 clr, u32 set);
> +
>  bool xe_gt_mcr_check_reg(struct xe_gt *gt, struct xe_reg reg);
>  bool xe_gt_mcr_get_nonterminated_steering(struct xe_gt *gt,
>  					  struct xe_reg_mcr reg_mcr,
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
