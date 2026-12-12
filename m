Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF21606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X5MjjzjF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42DD010EFA4;
	Sat, 12 Dec 2026 00:41:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2733910EFA0
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797036090; x=1828572090;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=QrbwlcqyHqEVTLYCmeRfa33KNdMQLrxFKFtdjx4e56U=;
 b=X5MjjzjF04YlyCQYMIZnFvkxdhkzec0ELJ0bQMIGDJsUlP9IwDuwzEq2
 D1h+iYocE4QOaFXyGOT8K1++vAwYtu4vMORg4qMrjmLqvwtW5aVdrRXwS
 HMa9p1i51H7L6u6elNUAYQIhAPt8F+YhtVY/PVrkpGIofvE6MEiXGieiY
 6bK9N3mnqxYHLCAW7PwOXRo/8FCLbSl8BdYGHTgY4krUV68hd2LJXo7Kq
 ZcQneGMTtNTbDLojKaOmxCYS5H/8OUvi3zcslHVCPi82n1TwchN+xGSSJ
 YhHiSQZB+4zdCV6UQBtKeaKiX0LUvOJuvUkJp4/0suCdWTMOpuVCWUT/W g==;
X-CSE-ConnectionGUID: z82vh+FhTeWNI14o4mzuzA==
X-CSE-MsgGUID: rlpz5pwTTrq22m8EFBXmXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="467534"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="467534"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:41:29 -0800
X-CSE-ConnectionGUID: rh8LbQTzQ0mVOQgXSQK0kg==
X-CSE-MsgGUID: S4m6460DT1iT3pkAjJ52MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7518723"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:41:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:41:29 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 16:41:29 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.14) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:41:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yam+U904P8ojo3clqg6Dt8oCjOfEVZ0evzwEKcvJySqAaXPn1+XroSkIfQtH9Y0MTA7o5QvA11x/x2hL+TffHnSvoj+QzLvqm+PK0jX4PpXm568d4Zz2ScbzMrzr0tRArutrKnpmwEem4WZ6e09nOZk+Sq2UfDsgfqIUsm8fn5OgnvNqka0S4iWDWU9pC1OaZHcCnqGnk1luPPj7FwkTcIo8QuZWeh803Nz/dTUF4bf5AdiL71+8dsHdi+UtFenfAeD8TMpKcuo6ogmZB1pi2lgO0SwaPCPtcwJQBaWZejCQAPuHGATQDBvti/jBmFlOEuvo9iARJuV2cSSi6r6O6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=62xFlDHAZpDbWG2rQYlAo0cgMidsjxGr/f4IsYDlxsE=;
 b=PR6xJ6PH4wY7Ds3PfuKlvs1VU1X/UcpAii+/KJ5wO/U8USaaIkVGLZR/KHK1U3TDC0QwTQq4unVgDDsJOybZV+eifYKGI0XVgjCXqAT91rz8oAka6RMFK7OvcjhIuWy5+iC+BCY1RP7nnnq8eeoRN05eh0xLjLbZELws0+lYZfUXZf2BeEvhesVDUHmIluvefwq5B+uoBagJM92hNQC6RKBBOblrn1M0sVjhPblW1+U1c6iu1caEoYiONnRu9Is30FI3w7zzwkdIdsUGmZXBV88WbtRVe+Sip9xmIuaGrzpQNIuGSnblpSE+CCYFx8Q/dX/Flz/B0sNKkMrEMr0n3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by BL3PR11MB6388.namprd11.prod.outlook.com (2603:10b6:208:3b8::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 00:41:26 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 00:41:26 +0000
Date: Fri, 11 Dec 2026 16:41:25 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: "Nguyen, Brian" <brian3.nguyen@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 3/6] drm/xe: Add a device-wide TLB invalidation list
Message-ID: <axyYNZxcYaWPbHzB@gsse-cloud1.jf.intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-11-brian3.nguyen@intel.com>
 <axxb9/zhjYXykFZa@gsse-cloud1.jf.intel.com>
 <1ecf211c-8a0d-484a-9a2c-04f6fa612b5a@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1ecf211c-8a0d-484a-9a2c-04f6fa612b5a@intel.com>
X-ClientProxiedBy: MW4PR03CA0227.namprd03.prod.outlook.com
 (2603:10b6:303:b9::22) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|BL3PR11MB6388:EE_
X-MS-Office365-Filtering-Correlation-Id: cb5e7813-afae-410f-9a15-08df57e8a797
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ymLomI0b5rA1g0bUHzOndB6ty3MCZ0oHRQUkM5TBVK/C8N0MPwCisUQ9z2P9SOIBqwbnc3o95r33PajG3TXq8xOXv3UqDStMM7lyAIvIJKduJpukUB+HYqB3GXN9A8f/vMqty3mnoWGr6DAEtqGCKq53WO4xVIqjIG5mYVt62ZC0Ek7tMwP7caqKXSSFy6IsGVPoEqLxZkaHh0DjNcaRPtlbthQKG8t0HJAfzWojJZq1fA1jIMJAxTsQZXfjDvZ9Gx2aAg+Ge+hXrndFLWat2mEHgC+1m4ICk9bN8cUmsJzLgwfrBfuleDiwYTChGFOHivtYx/rIC2lJslRKcHN/FdZH632qIJNxvNPIR88XQMOeV1ivcwEkx+31nsHqXXGpDvZMFKm/MJSWeI/nqLLpeTQbD+Tj1n5ulVwI+Ioo1NKv1TG+sbar2x8bGfzxqB5OFLQPDs9A1sCkRkSWRoEFbaZ+KnEDiiysMLZoQiMcs6kD/nnHA5ksioGrXywBjiDZ8dVfLRD/nu9Lfr27wwa+NWaYwMw9XHm2z02ryE/1lknLJ2KrMiBf+/501R9cnjmHaIpF4y3rdjsBVQ9i+t2GZawaRLaPynZ45MZ9rtOCV+LKjqc9OuoqcYo8taludPE30mFSsbrInIx5ETu44+tkr4F9dS1FVdyMMdEzwcaHRsc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qMXqC6CzRTFMclwsgIRTZvNQVS7U+TUyzKSDuqGdX5qvrOh9d2Jq2WdcuiTw?=
 =?us-ascii?Q?q+o7gE+PwQ+zyybxkWmwFYh6w0IdYLkNiC/Ft70qgfkg2zMmc7y5hG2QuKcR?=
 =?us-ascii?Q?XTtjsagKeg0hPre7wR7RCL3yxTCr1gqdDXd+NZZSbMtHpEAQMuHVV8C5lwhJ?=
 =?us-ascii?Q?3jIvpzt0WfwssrXjWyo+ryeS9/XpXRu05bGanZvKSUqXaj94c5p2R1RJ8K+4?=
 =?us-ascii?Q?sjVziJn5RzEmJDvxdU8C7teOHVPlDzosi1FPEJtVe50EPGFIEpkXl+taDheS?=
 =?us-ascii?Q?hoO0XaFKQVdM/Ll5aPzQtmlDMZ1SEwFYwTwtPZZWU73rHytOHfijUKZVH+rg?=
 =?us-ascii?Q?7Zm1EHXRAA+Q+zdJBqh70T6dE2BIcfA59hQ1k57sGBiFXbjeK6JHw6gC80O7?=
 =?us-ascii?Q?thFnFhOil8acRD7EyAL+zHZd4uYefiT1IHJtP2QdT+cbjlnPKFLfqe5QYWgy?=
 =?us-ascii?Q?0ykcFcGUtWKH4V8F8VOVU8jHXETl2hGvGkXI71t70UJM23+411XHODfgg+/B?=
 =?us-ascii?Q?xVFmU/ncfc0Qf8XU/Sk3BgYugrsoqiRiWtitdJ/ePOJecEw/+Jr6WEyObj+q?=
 =?us-ascii?Q?zy6hEw7zIy2ieTUf6kYGaeeoUMHJnh+SjcI7cCA7rY5k6knjQT80onfxR1Dk?=
 =?us-ascii?Q?hvGsrUPaYrcFzbgzPPIZw2VmdVoO7DGbHrJg5RqV1gzIbVjRVkzaWC6aFo6c?=
 =?us-ascii?Q?r0PGmmlPadQN9DtjZ/dt8VqrD25+g3MwvZa2su36ugrbo3cZOWip7smV+TN4?=
 =?us-ascii?Q?lYy5pjHweCoD3U9cfLBXn6985OiPiHXdJxyVwqmMjhgphQsZsEUrlvdzvRIt?=
 =?us-ascii?Q?cnZ3PiDFTarfWz/xJuj2CsbPpptK5KWDG8mM2FH5wfISd/ghMbV8G8YwQ+rK?=
 =?us-ascii?Q?7+NHUYtw+il1VHsRvv/AnRyb5Fx010QFmNQ44VuqH3gjbDhGD1TWyR60cnSH?=
 =?us-ascii?Q?b9h+KPjT6FL3Ma6YJ2fheN+DfFjESGakySdFdASYXPD7tq2R2mSW6ewsmg2X?=
 =?us-ascii?Q?u28+bsRC8Q2EaZ8M3JXBgSLF2TkZkF8kdURdQBkf3/d3I7rYD+EUfGdgwb4D?=
 =?us-ascii?Q?k+G61pcV46jZgisLS37mKEXGUo5RUJhJklPu+1KMdkpDoOUh7XKrS9muuaGo?=
 =?us-ascii?Q?qgR1Cb74lOPCI5pDJTOmdAYQ+H+gSCtWMvDKaT3OMzLYPHNp/DlG30GQXZF8?=
 =?us-ascii?Q?j2VLSaMoG02np0xnrOnzYO2rnoeRrnazzWehhOZoAy8aMLBh6E2W9PCi6buV?=
 =?us-ascii?Q?YD4rLXmCtO8aajMs1yAeS3kHG6hIZLAX/tgTb7ia1l55ewQ6NDuzrLX1FQqQ?=
 =?us-ascii?Q?/vqunuVYgl21EjscOI4r0nI2qi5e8ELYQuay50+BpvovjkPXSD7txhljF6pm?=
 =?us-ascii?Q?1QGdnmDrKbzY86kq1KfXB6tXWoS340Ok8mc7csdn2aDx3bXm4RCF90wlzHXV?=
 =?us-ascii?Q?bo9Zh+W8bLH/5EHq5oZQ2LXIXDcLwszbXY/PVPQUKocjJNXUohmh/UBZhFCc?=
 =?us-ascii?Q?dbKNqhvvmjejmEP8qnQCr8176BvunHm0mN8/3jNlfqg8ZvZpICamHAjVFk7V?=
 =?us-ascii?Q?vNHwHTIgejTX7LELD9XI0rmlBRdU96T/JaOBBFf6hkhk6hz/wdAM8qZS4jw7?=
 =?us-ascii?Q?9i5bu7n+UoLl27UugysRUCyrba3KxbaFD0Dht5w99ESG5gWYi7eBHWvxE7zP?=
 =?us-ascii?Q?n4M68TlM0CUqo8JIQt0mR4vNrXB1QKRwDPNeRQfy/3SL2jjz4BcXGkUD4Vj2?=
 =?us-ascii?Q?Sq/o2sDMoEnvuVsltQNecuxJTOYfgK4=3D?=
X-Exchange-RoutingPolicyChecked: YxrWeEp2/qM2mwz/7cVq8SAsOssy/YrtKMUSgVOAt0nnTeAa+hZ7OcnzXohBhltdzBshnr+KD1s5qqoDTf081+Dj6hEeGh4zF7FwSougQcAOz4ltTppkc/jUpOIkms1uudl7Fa6OAatuRAzmu3CG7IN4BOe0xgGqnDy8KqTxDcvcb15RmmRehSZwtwCzUB37PiW5+zYrUfdvPxaJqa2btZ5U3PANn/uAlZxAw4lheWQLuMXFxjseG0Pkf5+Ozae1VdAffYtE9TvRkgLQ8TxbBofhJwAJMBEKvbwydj03opMKLMrLP8HOH3xh7cT5gweHxTwwlJJNi47iIP6n3m517A==
X-MS-Exchange-CrossTenant-Network-Message-Id: cb5e7813-afae-410f-9a15-08df57e8a797
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:41:26.7462 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /5YQ9ze78eanI75pp6B/Lzm3lrgbNWMkIlbg+TwSaLhdBIQC/XNsyclP2M8xwARzJOBZTToWlLGvrmJu3Ceevw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6388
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

On Fri, Dec 11, 2026 at 01:42:16PM -0800, Nguyen, Brian wrote:
> 
> 
> On 12/11/2026 12:24 PM, Matthew Brost wrote:
> > On Thu, Dec 10, 2026 at 04:10:45PM -0800, Brian Nguyen wrote:
> >> Keep every TLB invalidation of a device in an array as it is initialized,
> >> using its index as an id for the client to track. Exec queues index their
> >> TLB invalidation state by that id from an id mask, rather than the
> >> expected tile and GT type, and binds look up TLB invalidation by id in
> >> the array.
> >>
> >> Page reclamation needs special handling due to PPC requirements, so a
> >> tile's page reclaim list will only go to the job of its primary GT's id.
> >> As that lookup relies on a primary GT, disable page reclaim when the
> >> primary GT is disabled via configfs, the same way SR-IOV is.
> >>
> >> GTs are still added in the same for_each_gt order, so TLB invalidations
> >> will retain the same ordering.
> >>
> >> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
> >> ---
> >>  drivers/gpu/drm/xe/xe_cpu_bind.h         |  4 ++-
> >>  drivers/gpu/drm/xe/xe_device_types.h     | 12 +++++++
> >>  drivers/gpu/drm/xe/xe_exec_queue.c       | 44 +++++++++---------------
> >>  drivers/gpu/drm/xe/xe_exec_queue_types.h |  6 ++--
> >>  drivers/gpu/drm/xe/xe_pci.c              |  4 ++-
> >>  drivers/gpu/drm/xe/xe_pt.c               | 35 +++++++++++--------
> >>  drivers/gpu/drm/xe/xe_tlb_inval.c        | 23 +++++++++++++
> >>  drivers/gpu/drm/xe/xe_tlb_inval.h        |  1 +
> >>  drivers/gpu/drm/xe/xe_tlb_inval_types.h  |  2 ++
> >>  9 files changed, 83 insertions(+), 48 deletions(-)
> >>
> >> diff --git a/drivers/gpu/drm/xe/xe_cpu_bind.h b/drivers/gpu/drm/xe/xe_cpu_bind.h
> >> index 4652935d213d..826b1f17903c 100644
> >> --- a/drivers/gpu/drm/xe/xe_cpu_bind.h
> >> +++ b/drivers/gpu/drm/xe/xe_cpu_bind.h
> >> @@ -8,6 +8,8 @@
> >>  
> >>  #include <linux/types.h>
> >>  
> >> +#include "xe_device_types.h"
> >> +
> >>  struct dma_fence;
> >>  struct iosys_map;
> >>  struct xe_cpu_bind;
> >> @@ -76,7 +78,7 @@ struct xe_cpu_bind_pt_update {
> >>  	/**
> >>  	 * @ijobs: The TLB invalidation jobs, individual instances can be NULL
> >>  	 */
> >> -#define XE_CPU_BIND_INVAL_JOB_COUNT	4
> >> +#define XE_CPU_BIND_INVAL_JOB_COUNT	XE_MAX_TLB_INVAL
> >>  	struct xe_tlb_inval_job *ijobs[XE_CPU_BIND_INVAL_JOB_COUNT];
> >>  };
> >>  
> >> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> >> index b1674a9e6c8c..385ae873c4b2 100644
> >> --- a/drivers/gpu/drm/xe/xe_device_types.h
> >> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> >> @@ -48,6 +48,7 @@ struct xe_i2c;
> >>  struct xe_mmio_gem;
> >>  struct xe_pat_ops;
> >>  struct xe_pxp;
> >> +struct xe_tlb_inval;
> >>  struct xe_ttm_stolen_mgr;
> >>  struct xe_vram_region;
> >>  
> >> @@ -87,6 +88,9 @@ enum xe_page_size_alloc_ctrl_mode {
> >>   */
> >>  #define XE_MAX_GT_PER_TILE 2
> >>  
> >> +/* Most TLB invalidations of a device: one per GT */
> >> +#define XE_MAX_TLB_INVAL	(XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE)
> >> +
> >>  #define XE_MAX_ASID	(BIT(20))
> >>  
> >>  /**
> >> @@ -612,6 +616,14 @@ struct xe_device {
> >>  	/** @cpu_bind: CPU bind object */
> >>  	struct xe_cpu_bind *cpu_bind;
> >>  
> >> +	/** @tlb_inval: TLB invalidations of the device */
> >> +	struct {
> >> +		/** @tlb_inval.list: The TLB invalidations, indexed by their id */
> >> +		struct xe_tlb_inval *list[XE_MAX_TLB_INVAL];
> >> +		/** @tlb_inval.count: Number of TLB invalidations */
> >> +		u8 count;
> >> +	} tlb_inval;
> >> +
> >>  	/** @atomic_svm_timeslice_ms: Atomic SVM fault timeslice MS */
> >>  	u32 atomic_svm_timeslice_ms;
> >>  
> >> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> >> index b1a8ef66ea47..a3906d4ba8e2 100644
> >> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> >> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> >> @@ -28,6 +28,7 @@
> >>  #include "xe_macros.h"
> >>  #include "xe_migrate.h"
> >>  #include "xe_pm.h"
> >> +#include "xe_tlb_inval.h"
> >>  #include "xe_trace.h"
> >>  #include "xe_uc_fw.h"
> >>  #include "xe_vm.h"
> >> @@ -166,38 +167,27 @@ static void __xe_exec_queue_free(struct xe_exec_queue *q)
> >>  	kfree(q);
> >>  }
> >>  
> >> -static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q)
> >> +static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q,
> >> +				u32 tlb_inval_mask)
> >>  {
> >> -	struct xe_tile *tile;
> >> -	int i = 0, j;
> >> -	u8 id;
> >> +	unsigned int i;
> >>  
> >> -	for_each_tile(tile, xe, id) {
> >> -		for (j = 0; j < (XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1); ++j, ++i) {
> >> -			struct xe_dep_scheduler *dep_scheduler;
> >> -			struct xe_gt *gt;
> >> -			struct workqueue_struct *wq;
> >> +	for (i = 0; i < XE_EXEC_QUEUE_TLB_INVAL_COUNT; i++) {
> >> +		struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
> >> +		struct xe_dep_scheduler *dep_scheduler;
> >>  
> >> -			if (j == XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT)
> >> -				gt = tile->primary_gt;
> >> -			else
> >> -				gt = tile->media_gt;
> >> -
> >> -			if (!gt)
> >> -				continue;
> >> -
> >> -			wq = gt->tlb_inval.job_wq;
> >> +		if (!(tlb_inval_mask & BIT(i)))
> >> +			continue;
> >>  
> >>  #define MAX_TLB_INVAL_JOBS	16	/* Picking a reasonable value */
> >> -			dep_scheduler = xe_dep_scheduler_create(xe, wq, q->name,
> >> -								MAX_TLB_INVAL_JOBS);
> >> -			if (IS_ERR(dep_scheduler))
> >> -				return PTR_ERR(dep_scheduler);
> >> -
> >> -			q->tlb_inval[i].dep_scheduler = dep_scheduler;
> >> -		}
> >> -	}
> >> +		dep_scheduler = xe_dep_scheduler_create(xe, tlb_inval->job_wq,
> >> +							q->name, MAX_TLB_INVAL_JOBS);
> >>  #undef MAX_TLB_INVAL_JOBS
> >> +		if (IS_ERR(dep_scheduler))
> >> +			return PTR_ERR(dep_scheduler);
> >> +
> >> +		q->tlb_inval[i].dep_scheduler = dep_scheduler;
> >> +	}
> >>  
> >>  	return 0;
> >>  }
> >> @@ -247,7 +237,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
> >>  		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
> >>  
> >>  	if (q->flags & (EXEC_QUEUE_FLAG_MIGRATE | EXEC_QUEUE_FLAG_VM)) {
> >> -		err = alloc_dep_schedulers(xe, q);
> >> +		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
> >>  		if (err) {
> >>  			__xe_exec_queue_free(q);
> >>  			return ERR_PTR(err);
> >> diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> >> index 44a41ddc7a05..e99f34c03a12 100644
> >> --- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
> >> +++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> >> @@ -10,6 +10,7 @@
> >>  
> >>  #include <drm/gpu_scheduler.h>
> >>  
> >> +#include "xe_device_types.h"
> >>  #include "xe_gpu_scheduler_types.h"
> >>  #include "xe_hw_engine_types.h"
> >>  #include "xe_hw_fence_types.h"
> >> @@ -219,10 +220,7 @@ struct xe_exec_queue {
> >>  		bool suspended;
> >>  	} lr;
> >>  
> >> -#define XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT	0
> >> -#define XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT	1
> >> -#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	\
> >> -	((XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1) * 2)
> >> +#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	XE_MAX_TLB_INVAL
> >>  
> >>  	/** @tlb_inval: TLB invalidations exec queue state */
> >>  	struct {
> >> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> >> index 2af9258f74b1..bd14f883ccc1 100644
> >> --- a/drivers/gpu/drm/xe/xe_pci.c
> >> +++ b/drivers/gpu/drm/xe/xe_pci.c
> >> @@ -840,7 +840,9 @@ static int xe_info_init_early(struct xe_device *xe,
> >>  	xe->info.has_i2c = desc->has_i2c;
> >>  	xe->info.has_llc = desc->has_llc;
> >>  	xe->info.has_mert = desc->has_mert;
> >> -	xe->info.has_page_reclaim_hw_assist = desc->has_page_reclaim_hw_assist;
> >> +	xe->info.has_page_reclaim_hw_assist =
> >> +		xe_configfs_primary_gt_allowed(to_pci_dev(xe->drm.dev)) &&
> >> +		desc->has_page_reclaim_hw_assist;
> >>  	xe->info.has_pm_pme = desc->has_pm_pme;
> >>  	xe->info.has_pre_prod_wa = desc->has_pre_prod_wa;
> >>  	xe->info.has_pt_mirror = desc->has_pt_mirror;
> >> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> >> index 0e0bf428df0f..4fce2ae0b4a4 100644
> >> --- a/drivers/gpu/drm/xe/xe_pt.c
> >> +++ b/drivers/gpu/drm/xe/xe_pt.c
> >> @@ -2805,16 +2805,10 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
> >>  		for_each_tlb_inval(q, i) {
> >>  			struct xe_dep_scheduler *dep_scheduler =
> >>  				q->tlb_inval[i].dep_scheduler;
> >> -			struct xe_tile *tile =
> >> -				&xe->tiles[i / XE_MAX_GT_PER_TILE];
> >> -			struct xe_vm_pgtable_update_ops *pt_update_ops =
> >> -				&vops->pt_update_ops[tile->id];
> >> -			struct xe_page_reclaim_list *prl = &pt_update_ops->prl;
> >> +			struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
> >>  			struct xe_tlb_inval_job *ijob;
> >> -			struct xe_gt *gt = i % XE_MAX_GT_PER_TILE ?
> >> -				tile->media_gt : tile->primary_gt;
> >>  
> >> -			ijob = xe_tlb_inval_job_create(q, &gt->tlb_inval,
> >> +			ijob = xe_tlb_inval_job_create(q, tlb_inval,
> >>  						       dep_scheduler,
> >>  						       vm, vops->start,
> >>  						       vops->last, i);
> >> @@ -2824,14 +2818,25 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
> >>  			}
> >>  
> >>  			update.ijobs[i] = ijob;
> >> +		}
> >>  
> >> -			/*
> >> -			 * Only add page reclaim for the primary GT. Media GT
> >> -			 * does not have any PPC to flush, so enabling the PPC
> >> -			 * flush bit for media is effectively a NOP and provides
> >> -			 * no performance benefit nor interfere with primary GT.
> >> -			 */
> >> -			if (xe_page_reclaim_list_valid(prl)) {
> >> +		/*
> >> +		 * Only add page reclaim for the primary GT. Media GT
> >> +		 * does not have any PPC to flush, so enabling the PPC
> >> +		 * flush bit for media is effectively a NOP and provides
> >> +		 * no performance benefit nor interfere with primary GT.
> >> +		 */
> >> +		for_each_tile(tile, xe, j) {
> >> +			struct xe_page_reclaim_list *prl =
> >> +				&vops->pt_update_ops[j].prl;
> >> +			struct xe_tlb_inval_job *ijob;
> >> +
> >> +			if (!xe_page_reclaim_list_valid(prl))
> >> +				continue;
> >> +
> >> +			/* Skip if no job was created for the primary GT */
> >> +			ijob = update.ijobs[tile->primary_gt->tlb_inval.id];
> 
> [1] Find the tlb_inval of primary GT to corresponding tiles.
> 
> >> +			if (ijob) {
> >>  				xe_tlb_inval_job_add_page_reclaim(ijob, prl);
> >>  				/* Release ref from alloc, job will now handle it */
> >>  				xe_page_reclaim_list_invalidate(prl);
> >> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
> >> index 50380b1e15e1..6b6a368fd4c4 100644
> >> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
> >> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
> >> @@ -5,6 +5,7 @@
> >>  
> >>  #include <drm/drm_managed.h>
> >>  
> >> +#include "xe_device.h"
> >>  #include "xe_device_types.h"
> >>  #include "xe_force_wake.h"
> >>  #include "xe_gt_stats.h"
> >> @@ -195,6 +196,10 @@ int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *x
> >>  	if (IS_ERR(tlb_inval->timeout_wq))
> >>  		return PTR_ERR(tlb_inval->timeout_wq);
> >>  
> >> +	xe_assert(xe, xe->tlb_inval.count < ARRAY_SIZE(xe->tlb_inval.list));
> >> +	tlb_inval->id = xe->tlb_inval.count;
> > 
> > I'm seeing where 'tlb_inval->id' is used in this series...
> > 
> > Everything else LGTM.
> > 
> 
> tlb_inval.id
> 
> I use it to directly find the corresponding tlb_inval in the xe_device pointer list
> without having to loop over it.
> 
> So it was used in:
> [1] xe_pt_update_ops_run(), to find the primary GT's invalidation job
>     for page reclaim (update.ijobs[tile->primary_gt->tlb_inval.id]).
> [2] xe_tlb_inval_gt_mask() to get the corresponding BIT of tlb_inval in list.
> 

Ah, thanks. I was searching for "tlb_inval->id".

So this patch is:
Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> > Matt
> > 
> >> +	xe->tlb_inval.list[xe->tlb_inval.count++] = tlb_inval;
> >> +
> >>  	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
> >>  }
> >>  
> >> @@ -218,6 +223,24 @@ int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
> >>  					 "gt-tlb-inval-job-wq");
> >>  }
> >>  
> >> +/**
> >> + * xe_tlb_inval_gt_mask() - Mask of the GTs' TLB invalidations
> >> + * @xe: The xe device
> >> + *
> >> + * Return: Mask of the ids of every GT's TLB invalidation.
> >> + */
> >> +u32 xe_tlb_inval_gt_mask(struct xe_device *xe)
> >> +{
> >> +	u32 tlb_inval_mask = 0;
> >> +	struct xe_gt *gt;
> >> +	u8 id;
> >> +
> >> +	for_each_gt(gt, xe, id)
> >> +		tlb_inval_mask |= BIT(gt->tlb_inval.id);
> 
> [2] Here with the mask for all gt.
> 
> Brian
> 
> >> +
> >> +	return tlb_inval_mask;
> >> +}
> >> +
> >>  /**
> >>   * xe_tlb_inval_reset() - TLB invalidation reset
> >>   * @tlb_inval: TLB invalidation client
> >> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
> >> index a8bb8fdf0646..d8f2bf85bf83 100644
> >> --- a/drivers/gpu/drm/xe/xe_tlb_inval.h
> >> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
> >> @@ -16,6 +16,7 @@ struct xe_guc;
> >>  struct xe_vm;
> >>  
> >>  int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
> >> +u32 xe_tlb_inval_gt_mask(struct xe_device *xe);
> >>  
> >>  int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
> >>  			     struct workqueue_struct *timeout_wq,
> >> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> >> index be0f8e99172e..eec95f1a8f29 100644
> >> --- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> >> +++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> >> @@ -100,6 +100,8 @@ struct xe_tlb_inval {
> >>  	struct xe_device *xe;
> >>  	/** @ops: TLB invalidation ops */
> >>  	const struct xe_tlb_inval_ops *ops;
> >> +	/** @id: Index in the device's TLB invalidations */
> >> +	u8 id;
> >>  	/** @tlb_inval.seqno: TLB invalidation seqno, protected by CT lock */
> >>  #define TLB_INVALIDATION_SEQNO_MAX	0x100000
> >>  #define TLB_INVALIDATION_SEQNO_INVALID	TLB_INVALIDATION_SEQNO_MAX
> >> -- 
> >> 2.43.0
> >>
> 
