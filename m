Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFDC606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IZo/lzZz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66EF810FBAD;
	Tue,  1 Dec 2026 18:16:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2214810FBAD
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 18:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796148998; x=1827684998;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=H7hkYshhQl5APIukLc4ILIKFt5WKuIFT/gkkl3lJgNE=;
 b=IZo/lzZzKoSuf2eymlHnP0VOXpHzeAtBxJOy7R83PKAGL2f/s/9sP+mg
 IaMbW2PIdsTVEzLh/Aql9Y5R+BPhBTV2TgIXWF5YkVoGnop+nHTkj7z70
 bTwRTX0etEXF6Jdu19M7vSiRA+7fjRHF9ndJ+lD5jrOlwaylJTwzlf4r4
 84aLVWJDSONBComI9VtWXGcQNowyvV5xgIwT8aQKc6Jsq/Ys9ajnwrXnv
 wNsczhpqMdWFRa1NSj8ruXz3E6+w9l7TdOKRcuIS2+kQF31ey+DaooanV
 wwHhyabDPvv/Z8/vNvCIa3c9cHgh9qMQ9So0WdSIIuHJYH88zLQfNv4nJ g==;
X-CSE-ConnectionGUID: 0iznaao0RESl9xfB8G1xRA==
X-CSE-MsgGUID: bOwFgHMHSVO7jss9qvvfsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5040017"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5040017"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:16:37 -0800
X-CSE-ConnectionGUID: j9MPlDb6Q76HUvhX9teg3g==
X-CSE-MsgGUID: JhMGmOmvQpSGaZ9/sbk5rQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13174275"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:16:37 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 10:16:36 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 10:16:36 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.38)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 10:16:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oKocIk5oidgS9XNjwLbzXgteQiU+GU1kcgpAFT5KUuEfz7XxSA0x1vgG1+m40VedigES6kd/QDlkm8FPrrexE8rYxolJ4m/9UETvNbePKurGK3yulQST1I0jSnB8KBmdYir6K2+I2/j81WUdbd3Mj90BEwN3Cy0aOxCuSjSt3OHylz3C0zbHed6fUjGHLqw+j8CLCv6exKxs603rR8DgfVMgtk0C7SaXSqRLSWNToXBDkuYL/pNNvBMklwtPQLrvIrmjtBk58Vqn0d5a14cPVEFX3Z4d5ZLjnotji8NiTCu6x7amk2lThZxrkwVUkzhpHmQMep+y+RwjL9QnDoRqOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H7hkYshhQl5APIukLc4ILIKFt5WKuIFT/gkkl3lJgNE=;
 b=J9IJpX/BWYvEL1KeogAB3Xzun+FR4SCfT6t+KEoo1fJ5NZjxRuIImStv0jNw5CVXvkNxUwrivAG16qaLxv3HHyKzfz97ubvO9w1pdOSesCi/sJfTtw3VudtOgiBbhLYHLov2VSKrOelYjC35V5PYb+Okx6xSrogv9d/HhPCsv+AzGwcz6ZViR/dXMkeKkoGlhIOlMSWPXWwrihGQH6+TCX0eCr3YmyiAviXqK3oqx8Hykp6b/xs35XY46FTOvM6s8qVSSrlLIw125PkWigjUqv6pLL7jDyVsSfwDDO6wA2+phbaShNMPKHXKslKQyafXW4+qRd7EPqiveK6nrMLQFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PHXPR11MB9686.namprd11.prod.outlook.com (2603:10b6:510:3ca::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 18:16:33 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:16:33 +0000
Date: Tue, 1 Dec 2026 10:16:31 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe/guc: Restore TDR timeout when resubmitting jobs
 after GT reset
Message-ID: <aw8O/3tYDd5Jl4WU@gsse-cloud1.jf.intel.com>
References: <20261201180419.3211018-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201180419.3211018-2-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: SJ2PR07CA0020.namprd07.prod.outlook.com
 (2603:10b6:a03:505::19) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PHXPR11MB9686:EE_
X-MS-Office365-Filtering-Correlation-Id: 49870f3f-3823-43e8-6e2f-08df4fd73aff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: 7b8IyYYh3C/A/QBGHIugeSasvfEEOwlhZhEsALysGGtNM/IfC/otS9Jpb42HPvpJy7qbEJ+/LN5fmis0Fyn81KXUtN833wfsWadciMGC7sl5mSvzdBjuLEqbz2gQQMB9vtV591ojaceT/HaNjZaBgVuAXAJ2A/Rb1ZPXfFIIDW5pJlyJq7SUyo/zx4ZeGTipboi8VGimx5zJ7p9qp9RgBWlUX9qlLquhNu/b3DAklz2haSxq6y01wj70tFUGsaJScP9/blz94/15SqqJH5XXwMcFDjwlSZx0i/tL32U5vVqWYI9Jgz8EBrz4ftNPJiLFIPoNoGKnaBNUHzNIn36Lz9+fo0rN6NFCn7EQz7AHxkPbA0RDk/a8/OFb1d98H3t2Frm0KThApvKCUzKDIHbm5if7YnadaiP4wRac4prYl/hB2i8tP7oHvk/VXk9ob5kLsxWoafteJeom0yYj76lyXhXWqvTgv4bsjQsg9vxchdj1rqZru0C8r+9SzvpEEy28n5JYQI1rUsvfoGHcjr3xekb/vmRYRIg9CYgUmuW8Ts53V2vR4FkFS8M+uM6t4M+uD92J8tab2zXpai6mS110MPxv0aajGr66Zf+9fzltsBk8jUpCxnrNjYM2/MnlHqULyo93DH7WVH9Zeo8Btfd3XWsJsUR2aRsRrth/l52BKA8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PgAZmJ07HtmAmWiUcc3TLBhPxkdf9whavkWEmjD67aEhE2JnmeKJ7spLC9rP?=
 =?us-ascii?Q?1l4ifeW3csCdx1GBJVnxLG+fkWns3TrQq2i4heamtQ+PJzG2+zmi9Yx1Ni+V?=
 =?us-ascii?Q?wdicGzmReVZlFtnerut9375Lavx1gjJ0vLZiM7/ppkZsVVwEvdvhiaJogb17?=
 =?us-ascii?Q?aGiB01aFz5386WqHXUHXk14a5bX3npnaQ3H9AHcENk8fy8/pxa8AC7uHHQXk?=
 =?us-ascii?Q?o8v9BT9FUHQa6a7RMQf/XKmedJSiWMrB6551pcT50uIuv/gA04/5N2RarFSk?=
 =?us-ascii?Q?ooVoJiTvqsw8cOVabBUOV+rkcNSXjxY7s5iQs8/VX5CW6Hf8qKLEDLIpoZZv?=
 =?us-ascii?Q?AOrD6JBFR7SVVSAFXEapn2mTPi1WQsXFAzBWjnzO93CpAgSqnhSkpiOmt9PS?=
 =?us-ascii?Q?cEtHDyz7MkPT2P5xrmyxp/gw6HEl2L0aL1Iv0f8PkhEbiPwespNaI4WXOESJ?=
 =?us-ascii?Q?0ektXmDs1kFlax0qgVfnQIQBfDO5FlNXuRwrIN8LJpvqqSR1OfEkdhmfJYon?=
 =?us-ascii?Q?A9GUTzGWszy2y40pqQzmCaLeYho+JSB6lznNw5QRQfyL8oP/HbzhaBiJGXLJ?=
 =?us-ascii?Q?a3qL7HHjia84AsUKMK4clNo+0ne9NVdHp5r6PU++/8X+jMVJ8vihixF1sqG0?=
 =?us-ascii?Q?8FcYq2hNvoVzpnWe8NFnZdubTkLGuXsNTYXpuhAclTp5tIncaoLOyQl6SSns?=
 =?us-ascii?Q?cDhf7EQDXDdQ7pXZ842pZm51kw761UoX7nNMsbQ6j7Azxb8TqOl7AZFvg/y9?=
 =?us-ascii?Q?e8aHhCcYq5S4scoSyuy6qmWggX1H4cyeBLrHanM4FTVP7iRNGktpYUWKjK1A?=
 =?us-ascii?Q?xfa+rj7SFozWrTnD5D2cQm5S+Az7fFJMLsLjI16c4/Ojb2BrITrrrEpQftkc?=
 =?us-ascii?Q?OHoF2++R+zjAwUssUenrztUXFOASHypCqfOQaBZcHdOHbUXawlkH7XLtA6wr?=
 =?us-ascii?Q?c1HIUrSoC8HvbA12OK7JWmiXCBHl8S6gwKLCsy3AfxSbWSfCecz/Xzz7YE2b?=
 =?us-ascii?Q?6UEStZghNnfvrO+mCK3vKSA0EZQY5tW606ZwNnSWBNyR63Q91YwzSnVtVibc?=
 =?us-ascii?Q?mR+lGCQgJJ1Yf6JPzqXRSVSyniAYHyxbF5V6qIFObuPW84PH6rMYjkFoh4PU?=
 =?us-ascii?Q?FHA9RWUMuSo8F4Y3nljFudpQUE8FTZxF4V9Rz5pRYAUpPU9xx+hlYLnt7+q4?=
 =?us-ascii?Q?hdnlsE76gmll3mSIXuKlkWuoTYwWAm4qWBcvURZ3LtWQ1VZ2HreOygEwdBkl?=
 =?us-ascii?Q?mBUj/HlBmNlkW/XQUjHD6aqB1cJn8yQHGT+lNsMrHDgcj6s4XrT4npTWWmqS?=
 =?us-ascii?Q?I8fPrbK2XSS+NKFX654pHOmnWp+ptkAMVZ0ZO7CLooz7hqTImygJy+3fcIvQ?=
 =?us-ascii?Q?QjwrIAJ22OPLwtO74j+b9PrsEn3Sy4DRPuDH9LXuB/xT7cn9CkNQ3gWqETZ0?=
 =?us-ascii?Q?YOBbfDZo/1198nGMDpVc4MYuB/lnVuylbRy73/FZXAP71iYFb77cD9XSYai+?=
 =?us-ascii?Q?EUkv1l+WUyWq1AMq7Lh6bButtATQmOhcAfQKj4bo6Ek5yjP3MCWAASdKilpk?=
 =?us-ascii?Q?oX4oo0HIkLZxxuLotPOVPnhnWea9s3jTALi0bF1E+xlpzosXvD60XyuAulI0?=
 =?us-ascii?Q?lhV3+QBV3/N+zANQN0UIlQtmkZiyyeiKTtOKj9bGRfASMWB2LqM7SESqMviA?=
 =?us-ascii?Q?pXL6UrVzwNIERxIyAWLpl0y2rapCGOzMYOG5p2ohPPnqABdxBNhekdREbL2A?=
 =?us-ascii?Q?dRpshP+MUg=3D=3D?=
X-Exchange-RoutingPolicyChecked: odBXyCk4fVoJOvtLXK7QMNMl0JYUqg5wY0cWwiY0kBhZOzCON0RJFtINF1zX/2EHq1KB9fye3rz8KG4ABJeUgwL2ZHJHjTv196iM+b8E5cRbLB2gMpsgD/KarWGmiTikERLS122J8qUaKzCulbkDyi4Y+ji5ujzdrxRmIaYqAzVoZFzNjXRtal0AkwceFMss8cpy4K7PFTk0K4VRWqIuD6eakwWG02OZ1GKsQFXlIL4khL3y4P+29agda/F2KKnKca538VNnsDSCuBID7RTtuOSQHkJhTlLH028+tsn4XPiQxeidSpYh6D5PVt8YwXdF08i8p+386PhuBzVAKE4gxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 49870f3f-3823-43e8-6e2f-08df4fd73aff
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:16:33.7074 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pkIqIjVVwxZYdKbta4CKpwlqN/IpBBS8SbtOnNiGGSPLi5lWG6ifJHbN/NYJWlf514pmzX1kqJ9gwzeXYB5rzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR11MB9686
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

On Tue, Dec 01, 2026 at 11:34:20PM +0530, Himal Prasad Ghimiray wrote:
> xe_sched_tdr_queue_imm() permanently zeroes the scheduler timeout.
> Kernel queues survive a GT reset and have their jobs replayed, but the
> timeout is never restored, so the TDR fires on the replayed job
> immediately and burns its retry budget, eventually wedging the device.
> 
> Restore the timeout via xe_sched_reinit() before resubmitting jobs.
> 
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_guc_submit.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index 3b8c0e84d632..0a209fd8a906 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3157,6 +3157,8 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
>  						     xe_lrc_ring_head(q->lrc[i]));
>  			}
>  		}
> +		/* Undo a prior xe_sched_tdr_queue_imm() zeroing the timeout */
> +		xe_sched_reinit(sched);
>  		xe_sched_resubmit_jobs(sched);
>  	}
>  
> -- 
> 2.43.0
> 
