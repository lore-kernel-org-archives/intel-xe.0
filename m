Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C53F606A68E
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 10:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d20/FJgp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5EB31120C1;
	Wed,  2 Dec 2026 10:44:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0CD01120C4
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 10:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796208287; x=1827744287;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=B9jdnjUDNHiWdame5zRfFI3mxoVZLkWpipQYXci8EFk=;
 b=d20/FJgpuyGIGumgAhg6JUvmTuclPH69GYox5/meT8ZZOBAD8U48ftXA
 hCDWvWC3MoReFYYWm9fC2ve/o0/Nq8F+fZdE1cAzl+MyoSH9tzBMHpnp2
 p7ZEli3Ct3m2O4sH0C1YyDOQtLqWMjy2jtyBNtMYNzo0VHZ0F7gzXicAg
 pypMjujBH5wrK2SGAOi0sJ7xgmjqgspj3w7yXcxnwz0QCDAueeTIbW4sP
 s1lByR7SzgqFxGGyFPb2EP9MFV52HKccwFfn6GNMjmk17uZS6lkihc/VQ
 prH11aHAI4XdBWawLPBu6f+EB7MbYVYpqNbdFTkuhH1YXAhXjO2sU3ePw A==;
X-CSE-ConnectionGUID: qPjK0q7WTGONdMxzTVitmA==
X-CSE-MsgGUID: 5WNvMiXtQHWvFQPOn/Qljg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5141569"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5141569"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:44:45 -0800
X-CSE-ConnectionGUID: rAylXDKdQn2VBq2bu+3qmg==
X-CSE-MsgGUID: tXpg1hwgRZeCEB6Xx2dlag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4949027"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:44:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:44:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:44:40 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.3) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:44:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oqBQC/au17LGEBhpdltcPwZjb/MRCJkkdr3IFr+hBcM3ATFZXK4gedhZYlAmnT7chjo+sor9XuwXrHJhUiTJABlyk+uMygA0aZk/0RO694FWX37XFbVoseNQ41QzXe/ASwzSCDKYcYgoyyWX3x3vAa6An/y4BAmKTWJvv0Issi/74QB05xNj0hGoHccYFTLrlmMKYoEp0S3ycjCdf4Hht87E1M05zBxcxIDoyFNCR9NyN7NIQGOXwz7iHhPKfpMVmI9+otAMahSNGr8wCXn5cNmM5bLpiIhndgsUWuBkGnWIn6HkVrqAA1zlvlM7tD64SjkvG41Z9FP5z8AyTV0bUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B9jdnjUDNHiWdame5zRfFI3mxoVZLkWpipQYXci8EFk=;
 b=C4QIvL9Xt0uA2dl1B5X24Xni80JU8rEdJPbTkQOk21dsrQJX85h8U/zSW3pD6peiJjlUnY+4KA5agq5jF/joylUL7nU276yRVT+o7AgxAeQ0TK5Oc3KqXOVDE9mc9uYNrjwwMw+3A/sYnmGhGXq42Zz2YKlYRdt+2v5Ex+jHfccCnvlizs4a7FKQ/apoponY7lgwdE6+tY7Iz8cPMMpuf1fwofDNPOsaGVQi0Jbbtv4kWSA7Cn72Lhd1JylCOKCuMT8LYjYlBoZfvBdUObGUnTLxM7V1AWtzrg8RF2WKDjgndxDdJ0ZGN26OUFzXCJDpufgbATDwvVBXApU4MmR+BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH0PR11MB5282.namprd11.prod.outlook.com (2603:10b6:610:bd::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:44:37 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:44:37 +0000
Date: Wed, 2 Dec 2026 11:44:33 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <satyanarayana.k.v.p@intel.com>,
 <tomasz.lis@intel.com>, <raag.jadav@intel.com>
Subject: Re: [PATCH 5/5] drm/xe/pf: Support PCIe FLR when VFs are enabled
Message-ID: <20261202104433.j6mbsajeg7ct5cro@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
 <20261130150315.1954064-6-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130150315.1954064-6-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA2P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::12) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH0PR11MB5282:EE_
X-MS-Office365-Filtering-Correlation-Id: 351bff57-e140-4483-2cca-08df50614306
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: wf/SD2jsZahFFf3+4ZpRv93UjBHSh26ZzT52P/c6zq8HZgJWRFzf/lWP2atZpspWcIErYDv/R7CdpNIpXeOmZi1Zkud/utHRIJaSZ6eO8DoF6TMPGCBueY9vtI2Iv7WEdTHMsci7Wcb2NIIZ+sa/Yx6Fa9Fcz/OKUMoKFVRZVLt8uTTBDQ4MzBoFc5/kiVI3hZeAN2DLdhUm0XkXnfSmomEObHZB4CUNFJpQVEtLyu8BU6T4FgWhYvSVqBu/LtaBEBDt0JXUzTlF/HcJfJF+oJfij6oLTBWNYPcv0TXZXS8azck2JMc0+EuDRaDMBhmKMKUJ71CLq5+htwmLZa0Dukn4JiXY6lPePIbQl16NDTTszBEP/5s4LDgML0o0/biiG4kvJ8ZrfT5iowyae6U25okkQxHfDmRAnZF9ijT1zLVGGshCAAzI2MgEnghrt7Ig5YeFOTaP1r/8j7xeXDwpEKHTwxyML0H32hquE+MUxyRiF7t3NA9v12tvIRugLejnaViKKd+v2wRACTHy02z5kDUIZBvU3AApWUbWL8N5TkSEZZmP8S78A4+3r57wsigCklh0RiJ6FdH/xlITVlLvIfZPlge70YunBBZbCWrCQdql9Y1KLKKy6f76VLkkBVD9RY2QkxM+db18U3wc2x+gZMW+hgC50PW4m/u1OQDqz1I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ekdmbmVrRk1jbk1jTUcyUGN4NG83d0lYTFJ1aUtXdWUzUmtjcmtpYmNFRmxz?=
 =?utf-8?B?WklBZHllSkRycFZ0VnZtUFNwWjhEQ25uQ1hva0doTGpJcEhaRTZYZlNUTjFQ?=
 =?utf-8?B?d1psVVlFOGhOT1k4dlB5b2I5ZCtkNW16T3gzYVFwREZIUnRKRTE0SkxxUW5F?=
 =?utf-8?B?dmtNc05GQldPVHpYbUJOZlZNaUJqbURwekxqRGFhV3RsUGh2WExUTnp1eDJL?=
 =?utf-8?B?TitvM1piK0crd09yeUI3NDVpMk1oMzg0QVVZc29nZVlwblZGNEtEZzI1YWNv?=
 =?utf-8?B?M1NMUlNQODQrVyt3NlJML1dSNkNFWjZJWXNqdFBROXo2bURGdEp3K2dpNXll?=
 =?utf-8?B?dWRCNnZmMHNIUWlLT2pCUDFERlZCdjFOVkxEaktnKytJc1Jzdk1DVGlCWEtT?=
 =?utf-8?B?dHEySmpQbURPWWxkZmVjY1hPMk9uWWpObENWcGdWY0lzSTN5QjljWnB1b04v?=
 =?utf-8?B?dkJyT21zR2ZTRXBxZlFPYnNnR2QrbGxsKzRsMjY0Z0xUQzJnYU9mVkpScWtO?=
 =?utf-8?B?dDRNLzFkUTlnVXpvTE1SbWhURkZ4TEs3Z0h2U0gyWmxRQ011Q2dMc3d2VDlY?=
 =?utf-8?B?WHNEUkpOdzE2WkhpRm9xblk1TEQvUldxQXE0cjZGUVRuSU9aYVBndmlSekJH?=
 =?utf-8?B?VFRFK0JaL2tLZzgzMFlRVW5jeU50SUZpY3hJSE9KUDhQMTJYTGwyS2pnWWpX?=
 =?utf-8?B?akhRMTdUU0RyRHI1MnFBM0ZheXhLZFl6YVlZYm1DZitLeEppOU84L3YvOEN5?=
 =?utf-8?B?N3JCSnRuRUFWQmJ4YW52L1VnV05DcWtCdndvS0M4Mjd3T3ArMUUwb0FtM2hN?=
 =?utf-8?B?a3M5QXJ4YSsvc1k3cjZqWTZlVFcvY1RNSjE1M0NkRmhKQ0hhOVlxRnFlZmlX?=
 =?utf-8?B?YVVIa015bWk3eSt6Q1BrTU9kU1VYbTd0eS9jazZ2TkJHS0tKelVXN0prdU9x?=
 =?utf-8?B?cHEzRklPZVlYNmtWTlc5QlE2SVRRRmo5ZFRoNE9HdnVOeEc3Q083elpEemlk?=
 =?utf-8?B?bUJkYlJWMVBJWUVGZ21QWldRdE9pWEVHMDZodmtOYjVLaEdYVUJvRUI1emZm?=
 =?utf-8?B?VkcyOE03MDdGKzJDN05ZTTNjcmlpK3kvSnhRWXR2dVN1WUcybklQbjNranJV?=
 =?utf-8?B?NjVpdWhEek44UTZXaHlFZlppM3ZRUEg3V3FjY0hQZ21LZTM5NVpJMHZsTDVy?=
 =?utf-8?B?aUxVSzJqS3VpU0h0SkxkM2Jrb2hRa0Fya0VENXdWck04QWFCczc4eG02OGFp?=
 =?utf-8?B?MXJONHU2blArRUJrZGZ3Undmc3ZYYm5kd0ExajFsbUVQYmhLU1lMaUlGaTZO?=
 =?utf-8?B?clNjb1dGRnVIR2tPQjg1cXFCRFdCVU1YTE9kUnQrOVdqWlZiSzdJSWFtWnVR?=
 =?utf-8?B?Mi9DWkRlMG9DQkJOSUJkcGtmZ0pVbW91VEZESExReG9FN2NGUVMvSnYxNUI4?=
 =?utf-8?B?bWQ2YWk2TGRhd1FHWlBMZ1k3WWFLUHovSzROS2NpNUthdGFvbW56RWd6cE1Q?=
 =?utf-8?B?MjJKaklBSnNKNUU1ZGptd3c5QkpGcDdadEw2SlY5dFNLTE1ZTjNBaXdVOGxm?=
 =?utf-8?B?cWFhU09KNHFjQXFiYktUeXFBeUZKR1hwL1ZnbW42Y0d0OFQ0a1lVSkhXRW1h?=
 =?utf-8?B?U1hCV3FmN2lzTk85aHJnNy93Z0tWT2Frem1DOFBYTjU0WGsxMXZUTk0wTFd4?=
 =?utf-8?B?L2UxdzdETzlHWkEzSEZyRmJVaWszS2FSL1duNUdmZDd2TURaMkZLak5NOWZW?=
 =?utf-8?B?WVl2ZDQvSmlOekhxTFE3aDBNMkxoNXp3d2RiQU0rWE5mYjNqTnBHNVI2MlVo?=
 =?utf-8?B?VGJDRGN0ZHJLWG9GRlV0UXBTR3E5SEhhVEZiZk82eWREWGYwM2V1SEN4WGg2?=
 =?utf-8?B?SEJodkNPUGR5WFpKVmNDQ2t3Y2kyVTdQOGljZ3I0Smcvc090Mkx1TjA3SHZ2?=
 =?utf-8?B?VE4yeWRwYzJSbDNyQ1p1VWo1aHc1d1g1cG0ycGc0TGw3WWFZbWlRYVFnaGxV?=
 =?utf-8?B?QjdzUUJjUU5qNjJHeFdFWmRBQ3VoTzBTbExEZDZsL0hOOU1CdTV2S1NlM3Rz?=
 =?utf-8?B?V3N4dGpJUjBYK2pPdE9IYUhYNzZzODg2YXM4akhTYjRRRndERjV1Q3pUeXN5?=
 =?utf-8?B?azRqSnRRdEVPQWlrYitMZVFuVFdleFRScnlERWdTR1RSMnNOYnRQODQ1WDE1?=
 =?utf-8?B?b1Z1UlczS2EyM3BhcDJQR09vTExmRHl6Y3VJTndKWjlPOE5NNjA2UVY4UmpD?=
 =?utf-8?B?SU9GNXE1Z2JoR3RjbWplYmVJbHR5bVpCS2ZMYmRldXZ2U0trOHphaFpXS3Bh?=
 =?utf-8?B?ZElGSWY0bWdxdllHQWlXVmk1RlNyeDVGYmxZRHdUUk9XKzZpQ1hOaHlIZUJr?=
 =?utf-8?Q?lLJZlH+8TP16NkOw=3D?=
X-Exchange-RoutingPolicyChecked: IDFxeBTd+zHLJxSlsy9+ERED5+ZQUSTpWF4CFS3iE+OHLkkZpdEV+xP0GPmzs8u/VazR74YY6bN8dtSjePtMoGx87+EyqUYqDJOvAMhJXACGZT4iPmpx9RQyL5lWV3N27JDVC+muyjWjTCVnQP0Y3jOhVe3RjIr0/vLZvlerIXuZ/DiaB+ZPRnErvqemEaZG3JSnMo4aim5UpGrHRNYnwvbunHbkm30+NoWatuQuHjIIO7E2cQLjuNiTCi5GLgN8zI4V4yoMpHrw1XcOe7+OmKVA2TJolznoN7QpjsW5p3GciGL3o1wUhq24Jl1mcaKUzYNn/1pO8DTfxbBDY+Og8g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 351bff57-e140-4483-2cca-08df50614306
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:44:37.7588 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WjV7WpWbq2fYpmSKj/ftXjBhqi0jzHPrwWYD4hYuJ9dxhyEYwtXAo76vyLyZWhADsZ3IAmKAuLZx17cHZ+LAj7kDCkIemqlMpA40Qye9nWM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5282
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pon [2026-lis-30 16:03:15 +0100]:
> Allow PCIe FLR handling on PF when VFs are enabled.
> 
> The VF configurations are pushed to GuC by the PF restart workers.
> Wait for these workers before unwedging the PF, so that the VFs can be
> used once the reset completes.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_device.c    |  3 +++
>  drivers/gpu/drm/xe/xe_pci_error.c |  2 +-
>  drivers/gpu/drm/xe/xe_sriov_pf.c  | 27 +++++++++++++++++++--------
>  drivers/gpu/drm/xe/xe_sriov_pf.h  |  2 ++
>  4 files changed, 25 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index a9e1b8782551..1cf4e1471ce2 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1543,6 +1543,9 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>  	if (flr) {
>  		if (err)
>  			return err;
> +
> +		if (IS_SRIOV_PF(xe))
> +			xe_sriov_pf_wait_restart(xe);
>  	} else {
>  		/*
>  		 * Try to bring up display before bailing from GT resume failure,
> diff --git a/drivers/gpu/drm/xe/xe_pci_error.c b/drivers/gpu/drm/xe/xe_pci_error.c
> index ed3060071708..57e6685281ae 100644
> --- a/drivers/gpu/drm/xe/xe_pci_error.c
> +++ b/drivers/gpu/drm/xe/xe_pci_error.c
> @@ -235,7 +235,7 @@ static void xe_pci_error_resume(struct pci_dev *pdev)
>  
>  static inline bool xe_pci_reset_skip(struct xe_device *xe)
>  {
> -	return !IS_DGFX(xe) || xe_sriov_pf_num_vfs(xe) || xe->info.probe_display;
> +	return !IS_DGFX(xe) || xe->info.probe_display;
>  }
>  
>  static void xe_pci_reset_prepare(struct pci_dev *pdev)
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.c b/drivers/gpu/drm/xe/xe_sriov_pf.c
> index a6c70fe4ae03..8bbca88beee0 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf.c
> @@ -146,22 +146,17 @@ int xe_sriov_pf_init_late(struct xe_device *xe)
>  }
>  
>  /**
> - * xe_sriov_pf_wait_ready() - Wait until PF is ready to operate.
> - * @xe: the &xe_device to test
> - *
> - * This function can only be called on PF.
> + * xe_sriov_pf_wait_restart() - Wait for PF restart workers.
> + * @xe: the PF &xe_device
>   *
>   * Return: 0 on success or a negative error code on failure.
>   */
> -int xe_sriov_pf_wait_ready(struct xe_device *xe)
> +int xe_sriov_pf_wait_restart(struct xe_device *xe)
>  {
>  	struct xe_gt *gt;
>  	unsigned int id;
>  	int err;
>  
> -	if (xe_wedged(xe))
> -		return -ECANCELED;
> -
>  	for_each_gt(gt, xe, id) {
>  		err = xe_gt_sriov_pf_wait_ready(gt);
>  		if (err)
> @@ -171,6 +166,22 @@ int xe_sriov_pf_wait_ready(struct xe_device *xe)
>  	return 0;
>  }
>  
> +/**
> + * xe_sriov_pf_wait_ready() - Wait until PF is ready to operate.
> + * @xe: the &xe_device to test
> + *
> + * This function can only be called on PF.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_sriov_pf_wait_ready(struct xe_device *xe)
> +{
> +	if (xe_wedged(xe))
> +		return -ECANCELED;
> +
> +	return xe_sriov_pf_wait_restart(xe);
> +}
> +
>  /**
>   * xe_sriov_pf_recover_vfs() - Recover provisioned VFs after PF FLR.
>   * @xe: the PF &xe_device
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.h b/drivers/gpu/drm/xe/xe_sriov_pf.h
> index 0c6a404878c2..93a4a73d2bf1 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf.h
> @@ -16,6 +16,7 @@ struct xe_device;
>  bool xe_sriov_pf_readiness(struct xe_device *xe);
>  int xe_sriov_pf_init_early(struct xe_device *xe);
>  int xe_sriov_pf_init_late(struct xe_device *xe);
> +int xe_sriov_pf_wait_restart(struct xe_device *xe);
>  int xe_sriov_pf_wait_ready(struct xe_device *xe);
>  int xe_sriov_pf_recover_vfs(struct xe_device *xe);
>  int xe_sriov_pf_lockdown(struct xe_device *xe);
> @@ -25,6 +26,7 @@ void xe_sriov_pf_print_vfs_summary(struct xe_device *xe, struct drm_printer *p);
>  static inline bool xe_sriov_pf_readiness(struct xe_device *xe) { return false; }
>  static inline int xe_sriov_pf_init_early(struct xe_device *xe) { return 0; }
>  static inline int xe_sriov_pf_init_late(struct xe_device *xe) { return 0; }
> +static inline int xe_sriov_pf_wait_restart(struct xe_device *xe) { return 0; }
>  static inline int xe_sriov_pf_recover_vfs(struct xe_device *xe) { return 0; }
>  static inline int xe_sriov_pf_lockdown(struct xe_device *xe) { return 0; }
>  static inline void xe_sriov_pf_end_lockdown(struct xe_device *xe) { }
> -- 
> 2.43.0
> 

I think the SR-IOV PF workers may need to be stopped before FLR. In gt_reset_worker() we call
xe_gt_sriov_pf_stop_prepare() to cancel the restart worker. xe_gt_flr_prepare() doesn't do this,
so with VFs enabled a restart worker could still run while the device goes through FLR.

Maybe something like this in xe_gt_flr_prepare()?


	if (IS_SRIOV_PF(gt_to_xe(gt)))
		xe_gt_sriov_pf_stop_prepare(gt);

I'm also not sure about the control worker. If a VF FLR is being handled at the same time, 
it may use tile->migrate (LMEM sanitize) while xe_migrate_flr_prepare() tears it down.
Did you check this case?

Thanks
Piotr


-- 
