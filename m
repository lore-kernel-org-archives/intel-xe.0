Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EFC606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 00:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gHtVqh1G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5052A1123CA;
	Wed, 16 Dec 2026 00:01:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEF211123DD
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 00:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797379290; x=1828915290;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=gc4oVWAr+AQ/8mYaXQU+dQ02kV1xTKJZh2Z2a2/Tgas=;
 b=gHtVqh1Gqu/a2mR/os2HoFRZ0sl3wEFzjwT3Dmqia1efR8QUGhQMKTCM
 m1LubojhomvxVYNsev3voJVvHVp8svNWb7+6F++mz+3C51b5DGX31OMu+
 G5YUH1OMPg/wxAgQTSzchtPM5Gp7W0OiU+HpojBIudo+/hHUzlAILpPHE
 s4fCQlv/ChjlnbBtDjMNAJEeG5lNv0YiKBhIGZUi1oChLS/EbPsi9WqA7
 L7HlLhA19CROrrVffr2QfKB3YPtzAHafy1RYsPEuPCsgg0JLkesQ3mnOW
 wGEYsBVxpqbDzEQ5ZIAAhlU+AeHen3Af82s4f6XLn2ckBVcFWukCxQ10X A==;
X-CSE-ConnectionGUID: 6G8rBsDURXCZ27uLACnwmA==
X-CSE-MsgGUID: SlI+PaoqTHSH0dKnS7e67g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6343956"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6343956"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 16:01:28 -0800
X-CSE-ConnectionGUID: 4o5d8zyYRKaXL5DiPKyWGA==
X-CSE-MsgGUID: 2JPHVaCcQUCA2SZwr+939g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17092750"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 16:01:27 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 16:01:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 16:01:27 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.37) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 16:01:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VnLQc1KHeGNCGNDHNbH30XqiCaMTcaVc+G0wo0Ws3eQIWdRQrlK8D/nqwxD/26UDqGy4Gj9wuv8uBBr7guaKdl/ISPfFZ9y1CQJzRfPh+vNKXcYfFL2o/6ltTYTt4bI5Dxf+Two4cx89C//ZHI1o+B6ncABwUPYnzJa07KRSHP/cv0TsEIBqDQYi74C4p9TXoEFSYdaCSLE74bRwwU70yVZJ8iY4YlMaZ3ACH7W2FKPkPfnmyZXjfJDCnabDgE+rQYowo00L/Dqa75+RQHhclvGsl3fjq7PXOqddR5jQOKUhUaRWX/OGAJwxM4d4mqsfumNpzP9RO33D5BJfr8wjSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/do0TPqBaL6usX/17gVfgGR9CRAJciCU7JVICgjRGGk=;
 b=Rce5iuj5cVKfitHCcxIPhmlyke+LVZTZ9YvXSXNiPvZ9ezLA9R2mlshSok0eM2fZC5Slwb7Zo2ihjsyXjhb7QT28ZRUWSF79WV6kV6zpjzTUas0OWlRmZtJNaundiU8JUbrBhp8jJYD2OBnPsvCcZMoF5s//8kmosReuXMbFq+ThjvHyNds7dt3vKmAvukPr3DnR++AfKXzMe0Tb9sAwSCGiNGfoBVSSdcZI3gEJNgLcUCyk1B8v3F0q1DtjuuFaOeaFUva28Ybb10O0mY+ifMJHJGl/Fk6erb8T9s3vKVgJwvXLj3Hk0j9Bv+2n0tIbxwxilh6x3VvaNMy5BxZRYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 00:01:20 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 00:01:20 +0000
Date: Tue, 15 Dec 2026 16:01:18 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <stable@vger.kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v5 1/2] drm/xe/vm: Do the final GPUVM put from the VM
 destroy worker
Message-ID: <ayHUzmXHtX/DxtaD@gsse-cloud1.jf.intel.com>
References: <cover.1797222296.git.sanjay.kumar.yadav@intel.com>
 <0ad2a56d4c04b50332b94334cae91b6275f66cda.1797222296.git.sanjay.kumar.yadav@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0ad2a56d4c04b50332b94334cae91b6275f66cda.1797222296.git.sanjay.kumar.yadav@intel.com>
X-ClientProxiedBy: MW4PR03CA0178.namprd03.prod.outlook.com
 (2603:10b6:303:8d::33) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CO1PR11MB4867:EE_
X-MS-Office365-Filtering-Correlation-Id: 38957473-5b0b-4394-b655-08df5b07b723
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: RWwRCjVvbDD+iAWw8tYYWcpuYdU5j51OsZFfvyHPfGx5fFA+DjuMPioDK2GUds7Dj8sNG8qaM83thspzSOTCmf/+/kPf1ZtDrnutlqVuRgM6y7kLX6qXdn1FiaTdUJAhxjpv3Ysnrz9VoCRqcMNWYyt3TLnGOGOuVBsJXga8yllT/nWRWjCI1wGrVFzeO7ln53pKktxeTZp44Vs7C9UmNv1n7hVmpbhwqk6pEC/g42/3YK/tF833og/WNvUUHpivQge0A0fMaVdqz0ymAQ7+p6B/vrkIa/MLohXmpbpdWrzvaIY9MqGE/0/YUC8P5Ebq9vPCD6/dviDgygZooCohfaVtKb6O8MxBWCJEpivTd9E+sl9zM+pVMkz+FrkNxfY3z/ApDc29qexNbLBIO2mAXFd21rRhXHEaLes8pFZzIdVbW1MiTwrpjcnoSTxQWc84yi6sOfu4wW8L/5eAL6Xp0CRFSH7lDYzGxUeae2cR0DXH4NxHkubY6cYAsdtp9mAUPMj9gvuSwuTEgMInmGRq1ejHXpaA27f/zlGm0UwCy4hnmhQCwp33zXee5vVB/QItNtp0P9eACEJn/YJ0Xq3gH/7pz0eJJ0+9hwDKPJb5QP/4UFYpFD5fXBlr8PYad9+zoz64Yt4oMV87ZUaPyQS7czplAtH3QyArgbjgohtqLdg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?oo2Xi4fNo32l2gRzn/soUz/6TDMqqesCJ/C5QoWN4w4J5hejFpWc1I1AqG?=
 =?iso-8859-1?Q?vUr4G/Yszdd3uSJFpnIO6C/v08LPNF33gba+a5iiwW2qid7I76KWa2hKF1?=
 =?iso-8859-1?Q?i7/xdKJGq+dRVfYto6ngUS5pNaB+/jqvwsV0LWY+hVaGaZXQoO0NrjCfNr?=
 =?iso-8859-1?Q?eWYI/jS/mzrTIC0uw1gXPk2KfHdi7tW+Vj3rlrhxdTxK9QIwReRJ+9dpHF?=
 =?iso-8859-1?Q?qsyYBDawKaBBCdBBGzSeYbkNUOl57E1+qJzVxbTKcoQK1g99bdYbjZEe3D?=
 =?iso-8859-1?Q?YL7xEnYtb7/0RbrMcyBDOlp/zDeOkH3hn7CkbwSGYVVAtYGGA4r8mnYh2t?=
 =?iso-8859-1?Q?iNbIt/10xSXCGEeW6839ic/QVR3vy7xsvjF2g1cgiOv7UZ6QXkv8DO14mP?=
 =?iso-8859-1?Q?nEPEU7JbD2UkVfnYPpZBzCmG/F3NGCirXZ3tczRnoGOQ9SCQZjSrUqqgKQ?=
 =?iso-8859-1?Q?cESrWK1217Fm0Pl66x9EucjL4bJyRnXChTw1iupjP2Pc0lqRHWPri6vn8s?=
 =?iso-8859-1?Q?xizgJLZv2+OeqkOGrWbRAhT9dahHdjzCE8B2Ss1uvCrqftQ5ynW756NKkv?=
 =?iso-8859-1?Q?QfjU+X8Iv3bRU+U9mCUObAXth+CW/HA8Ii0cPK97lqlgVvUdoLF/kCJhsj?=
 =?iso-8859-1?Q?xuF4XsS26Fs2s0C3/gE97QsBHSKv7EhYysDVIpk94sDBsTt8kShK+5O6B4?=
 =?iso-8859-1?Q?bmoezwD5rkUH98x7dtOCElG5BldMq2FS6Zt/hacwhygtwTHcmcE/b6RVTT?=
 =?iso-8859-1?Q?h0YhvmCGv3b0gzGufx4CPHVmkeB4iZCBu2whq4m//moU1cSReeT77lrpdO?=
 =?iso-8859-1?Q?Hrzsz0VpQc3bTYODUPSwYgTyvOypCUa0PSn47upa0Q2xsZ2obKzj12hgQI?=
 =?iso-8859-1?Q?WqikF6RuetVes/USBo5DrK6RORBLunRL/oob793DFA0E9/HeQ/cKRRNFxN?=
 =?iso-8859-1?Q?urvt6VED4f0c/qv7EE5HTEVbrVilS7zpwNmJL8hUDSON7ZgQOq7uTrPE0s?=
 =?iso-8859-1?Q?vUKZRYONF+zamssIauG44Q7hJBUHA+gd1OCE0Ng5ohnyU84wwy3f+/E1Sd?=
 =?iso-8859-1?Q?5JYL9OuDB8nGRVCb/4UvYQ4EvKpaMdAfbeDG+FNQ0a2xoOQPLvM+kymdJR?=
 =?iso-8859-1?Q?DAPjcH8G/Mug+t29iVImexV8Ubzsi84SEhbDSkefZcXBAZEZ/7u5vdb7rF?=
 =?iso-8859-1?Q?BIyXTAD7c0vi3q9MCy374V1rVmXNIsjRaDODw0olJ1Nn5Jd0oVcuLBleMG?=
 =?iso-8859-1?Q?ATr2fdvukUXagTJ+zoRoS4XU0tg4qVcMhrM0TESxQA1EMX/RW7SuViCqEJ?=
 =?iso-8859-1?Q?7dryJFDnljwa1cVGSnTcLtEk8FSWCUlpVZ/dJHGnNxWDDHnL8qnM60lGPh?=
 =?iso-8859-1?Q?NNpyGSQ4JY+jg+jho/+w3YAQjs7utxmiOtz+WGB/xabg3o7CG7CKO8Eq++?=
 =?iso-8859-1?Q?WLkAtGVdCk1ucVDU0HYFL7slp32JdJ9Uwzw40GSWZgFZgB7iSPIjrYqwZK?=
 =?iso-8859-1?Q?RTY5WueWCNXoliAjvyUxVJUYdKxIOe5zQ627NIHAN5XmrMidPRgPb2ollX?=
 =?iso-8859-1?Q?1QJ4GU2994XnbifwB/EfFUsEkyYwhyIWYe5kZephUZhPUHJL7Xn5eVLLQo?=
 =?iso-8859-1?Q?jga9YiZ432kaU5aDhFALaqUt+HaMOi+tJe1mgcYxunWcWQgZeleTxAt9KU?=
 =?iso-8859-1?Q?PTHoTBsffWXr4U90XgyaCJElkIU60pCg7090Yd6oWPrc9oAgAbQDl+l/SY?=
 =?iso-8859-1?Q?Oyb72dseWGyshvUPcA4+okXwyn6M5Df0QuMG4kthb8wSc85hdfl+18PJnX?=
 =?iso-8859-1?Q?zOnE1s9nUA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Xq2O+xBcq6vC4gUxKeNv88/46zwjo473CFvzHtpfGIYECiXUVfOrZzbxM0oZ+xa+1SENALFysIH+Q1ugKXKZx1SmJ5H0Hu1v/J1Zd2rd2pMvXNc/yMGe1ynZ45s+coufbSsxsjK4Fi1fgE/J+pVaI9f/CFVcSe0Fd1XAChOf8VZcAWFmsuoMvyAXU3TsX8EKuMAVhhpJee5nSo0Ahd4ukPhoSulPvm7PrjAocvmsqyu3os9MmrLccWOloRkHPi3gcHUTn/bWiUlqrMaSms4jl2owuZuV4SXszyw6BJq8zp5v/Y+kzvUxRjQhoie4sfif8mfmFY27SdowTdWu0mDPZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 38957473-5b0b-4394-b655-08df5b07b723
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:01:20.7250 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vID8ngLW62z/1pcJwoCl0PNnn99UEiKkmvTkUGkV5TipOHaN96NLlgvzMt5CLEAd6J415Hn3CevmWGtGe9/DpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:07:47PM +0530, Sanjay Yadav wrote:
> Since drm_gpuvm holds a device reference, the last VM put can run
> device teardown in a worker that teardown itself waits for, like the
> async BO free worker:
> 
>   WARNING: possible recursive locking detected
>   kworker/7:0/50249 is trying to acquire lock:
>   ((work_completion)(&bo_dev->async_free)), at: __flush_work+0x25d/0x640
>   but task is already holding lock:
>   ((work_completion)(&bo_dev->async_free)), at: process_one_work+0x26d/0x890
>   ...
>   Workqueue: events xe_bo_dev_work_func [xe]
>   Call Trace:
>    flush_work+0x2d/0x40
>    xe_bo_dev_fini+0xe/0x20 [xe]
>    xe_device_destroy+0x19/0xa0 [xe]
>    drm_managed_release+0x8b/0x170
>    drm_dev_put+0x69/0x90
>    drm_gpuvm_free+0xc2/0x2e0 [drm_gpuvm]
>    drm_gpuvm_put+0x48/0x80 [drm_gpuvm]
>    xe_ttm_bo_destroy+0xfa/0x320 [xe]
>    ttm_bo_release+0x70/0x310 [ttm]
>    ttm_bo_fini+0x3c/0x70 [ttm]
>    xe_gem_object_free+0x1a/0x30 [xe]
>    drm_gem_object_free+0x1d/0x40
>    xe_bo_dev_work_func+0x3a/0x60 [xe]
> 
> The TTM delayed delete worker can hit the same via ttm_device_fini().
> 
> Add a VM reference count, so that the VM holds its initial GPUVM
> reference until destroy_work drops it, and queue destroy_work from the
> last VM put. The final GPUVM put, and with it vm_free() and the device
> put, then runs in destroy_work on the module-lifetime xe_destroy_wq,
> which device teardown doesn't wait for and xe_pci_remove() flushes.
> xe->destroy_wq can't be used, as device teardown destroys it.
> 
> v5:
> - Hold the GPUVM reference in an xe_vm reference count instead of
>   deferring the free in drm_gpuvm (Danilo).
> 
> v4:
> - Defer the final free in drm_gpuvm (Matt).
> - Split out the xe_ttm_bo_destroy() put reordering.
> 
> v3:
> - Defer the final VM put from BO destroy, also covering TTM delayed
>   delete (Sashiko).
> - Drop the inline free in xe_bo_dev_fini() (Sashiko).
> - Add Fixes: c2d72717e0a9.
> 
> Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")
> Fixes: 0e33330f1238 ("drm/xe: Add struct xe_pt_job_ops")
> Cc: stable@vger.kernel.org
> Cc: Danilo Krummrich <dakr@kernel.org>
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_vm.c       | 38 ++++++++++++++++++++++----------
>  drivers/gpu/drm/xe/xe_vm.h       |  6 +++--
>  drivers/gpu/drm/xe/xe_vm_types.h | 13 ++++++++---
>  3 files changed, 40 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca556..028c2997fdfc 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1788,6 +1788,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>  
>  	ttm_lru_bulk_move_init(&vm->lru_bulk_move);
>  
> +	kref_init(&vm->refcount);
>  	INIT_WORK(&vm->destroy_work, vm_destroy_work_func);
>  
>  	INIT_LIST_HEAD(&vm->preempt.exec_queues);
> @@ -2106,6 +2107,31 @@ static void vm_destroy_work_func(struct work_struct *w)
>  {
>  	struct xe_vm *vm =
>  		container_of(w, struct xe_vm, destroy_work);
> +
> +	/* VMAs and vm_bos hold @gpuvm references too, all dropped on close */
> +	xe_assert(vm->xe, kref_read(&vm->gpuvm.kref) == 1);
> +
> +	drm_gpuvm_put(&vm->gpuvm);
> +}
> +
> +/**
> + * xe_vm_release() - Release function for the VM reference count
> + * @ref: The VM reference count.
> + *
> + * Queues the final @gpuvm put on xe_destroy_wq, which device teardown
> + * doesn't wait for. xe->destroy_wq can't be used, as device teardown
> + * destroys it.
> + */
> +void xe_vm_release(struct kref *ref)
> +{
> +	struct xe_vm *vm = container_of(ref, struct xe_vm, refcount);
> +
> +	xe_destroy_wq_queue(&vm->destroy_work);
> +}
> +
> +static void xe_vm_free(struct drm_gpuvm *gpuvm)
> +{
> +	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
>  	struct xe_device *xe = vm->xe;
>  	struct xe_tile *tile;
>  	u8 id;
> @@ -2134,18 +2160,6 @@ static void vm_destroy_work_func(struct work_struct *w)
>  	kfree(vm);
>  }
>  
> -static void xe_vm_free(struct drm_gpuvm *gpuvm)
> -{
> -	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
> -
> -	/*
> -	 * To destroy the VM we need to be able to sleep.
> -	 * drm_gpuvm keeps at least one device reference at this
> -	 * point so xe->destroy_wq must still be alive.
> -	 */
> -	queue_work(vm->xe->destroy_wq, &vm->destroy_work);
> -}
> -
>  struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id)
>  {
>  	struct xe_vm *vm;
> diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> index ed590bad892c..45b5eb2db2ba 100644
> --- a/drivers/gpu/drm/xe/xe_vm.h
> +++ b/drivers/gpu/drm/xe/xe_vm.h
> @@ -41,15 +41,17 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>  struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id);
>  int xe_vma_cmp_vma_cb(const void *key, const struct rb_node *node);
>  
> +void xe_vm_release(struct kref *ref);
> +
>  static inline struct xe_vm *xe_vm_get(struct xe_vm *vm)
>  {
> -	drm_gpuvm_get(&vm->gpuvm);
> +	kref_get(&vm->refcount);
>  	return vm;
>  }
>  
>  static inline void xe_vm_put(struct xe_vm *vm)
>  {
> -	drm_gpuvm_put(&vm->gpuvm);
> +	kref_put(&vm->refcount, xe_vm_release);
>  }
>  
>  int xe_vm_lock(struct xe_vm *vm, bool intr);
> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
> index 9e11c1142c3c..b1865494c993 100644
> --- a/drivers/gpu/drm/xe/xe_vm_types.h
> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
> @@ -218,6 +218,12 @@ struct xe_vm {
>  	/** @gpuvm: base GPUVM used to track VMAs */
>  	struct drm_gpuvm gpuvm;
>  
> +	/**
> +	 * @refcount: VM reference count. The VM holds its initial @gpuvm
> +	 * reference until @destroy_work drops it.
> +	 */
> +	struct kref refcount;
> +
>  	/** @svm: Shared virtual memory state */
>  	struct {
>  		/** @svm.gpusvm: base GPUSVM used to track fault allocations */
> @@ -315,9 +321,10 @@ struct xe_vm {
>  	struct list_head rebind_list;
>  
>  	/**
> -	 * @destroy_work: worker to destroy VM, needed as a dma_fence signaling
> -	 * from an irq context can be last put and the destroy needs to be able
> -	 * to sleep.
> +	 * @destroy_work: worker for the final @gpuvm put, as the last VM put
> +	 * may come from atomic context or from a worker that device teardown
> +	 * waits for, and the final @gpuvm put may drop the last device
> +	 * reference.
>  	 */
>  	struct work_struct destroy_work;
>  
> -- 
> 2.43.0
> 
