Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB196606A684
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M5H4rlr6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9236910FA25;
	Tue,  8 Dec 2026 12:09:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2784210FA26
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731746; x=1828267746;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ifq0D/P+CkXMzCedOzl0rDn7xfPzphegnp/JS9bHnY8=;
 b=M5H4rlr6lBbKtcocUqb/ZGGEasl6hEseFxXjFUkgw0gwaJURf+6RpSRh
 dzblAXe/fYt8f2wNHtgm5vq96ZsH5zZ058GmlGRogBcr/YCSxFqsEP5Fp
 KhS2qBPLr4Bghet4JBiJY9hug35mPpNB2aoeM+jXf38xwWKWpbpgr0/7z
 6IGhc7jQQ3N6lkdQuUmnTPW12dtSjCPmUbYqHzKIpibLxqyUAboatE7Rq
 nkfcT7FG8XOYmfZ4xcrx1D7w8JcmX/5Ux1cMYIbFkvRtxIOBki+wTFsiv
 Yv7BEa/Cu3zCgFw38Yed64+Yryev+QLJOubzkKPLqEfLOrdiZ2dBzXh8d g==;
X-CSE-ConnectionGUID: k2Y62iWYRCOaRTXvLgLSiA==
X-CSE-MsgGUID: vIzQ6+dgQriQeaFwgn6APw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5596817"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5596817"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:06 -0800
X-CSE-ConnectionGUID: 6w6lwYfwTUaApA6bJ5va4A==
X-CSE-MsgGUID: PD8lSUbATBWxqEDynHXdQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14906190"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:05 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:04 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:09:04 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.48)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mTvDyWY961/y/fzq0dELcl/dz0LZZ3KfrKrkL+EayhlGCI/+P+Wvup1L3XTWTX42csoFWrNzPFMCQjZxqLwCGRrvqmKiJElxebnVqoUm0uvstUFMQyvzaTfK8d2EBdMrGTaI+MBP8ySTQreYhD+5bdiR+cyTwHJxK7MmmDx/9ZrfV3AyJa6sL62QQUWrusWFstvRGWu2dcbe1tNtYR7eFZKzGXmglCe6Z+cID0GQtCnGTaBKYzI0YhwauGtS8iwdw1CPwLX3p9fA4o6p0a/6mYb6ngfQU34oBt+/zEwbMZlGkK9DnqcLeQzRYSYGVl5oD0ZthXv0X09a17znZEoG1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ifq0D/P+CkXMzCedOzl0rDn7xfPzphegnp/JS9bHnY8=;
 b=zT4xJd6I8EDtlhgZd5vzGAj4vn1xc4tRpPI7QDomJ9Y/nz8ElethoDNQY42aYf/PQhpHg9HdtFro1rQVH8RPYNrPY+hzpgViHw3HBH5bwCEPXLInqwUpmZWHhb2w+SmgolwLI5ucjYSVajJBCIeCtMph6tahgea+tmFflCflxYQAeEQ8xrYw0e9GU95YpenckQ0YaBnEFXsaAGM/p+tws3VHRQs94iKuMVTd6u7w5andpLfnRYZC2RFK8PmPmAADowver4O0b3CX5+ZR7x6wRyFmeqnU/2vImvzYJjQd/HFrpVf0EPeMulHk7FznB1Qx9Qv/0Q7aXV0TN/iWaLsAMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:08:56 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:08:56 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Brost" <matthew.brost@intel.com>, Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH v6 2/8] drm/xe: Define zoned VRAM manager types
Date: Tue,  8 Dec 2026 13:08:32 +0100
Message-Id: <20261208120838.1094716-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR04CA0072.eurprd04.prod.outlook.com
 (2603:10a6:802:2::43) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: f5139ee7-10bf-4daf-82dc-08df552408df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261009223027099003|261021121427099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: VD/IRVjJM6Xj5o6V9lt4Vvf5/nvIUehQiyf+WLRkf7Pcxh8d/dOFvCjhIo1zcYz/lBbfKQyuQ2L88ebMZPHuqDGfDtzUJLnOYDaKISbvrwXhsIfaI8TJ+G+K39M4rmVXfoBLDG5kuFp3glVssubgh7AAWB/qrB3vTPK62g2SogzHlezuqJb6hoLO1OKrq8n6KTBzsQz4Dd4PTnwRsbbZH/zX5vM1bn2L2ngtMpjqCTgqsNfteCh+iVkOWyGN0dIcueZ1YSJsD9plSB7yf4vFyj0T19q3dNjbIgahSlyKJBG7HoxC3ZIObZ2G5C+eYot9wuGxpdiVdNCo7UOAzEurjVUqN59tSuQ1V2X4IymBlBoHa/C8YYwujnq+aDBkV1tXhDstBjycCmyrGI5lCZM5naV3Anmu74Mi6sQSTq8skVFEjbRRVVytaXLfCxHzd2gv+qFd6RAjk+d0QsCBsw4JzY9HSIw+INCn0iCV0XIoZawQ9GzNV1GWY14Rmm6/yOiL7rgr0ja/We6Obe9A52vwzezwJx9dM9gcRhM1pG44RcII5i/kFGdQCRwoFHt3eX1njyx/YSwYhdta7du94tf1bMjvTytQrvC8IV0sgzsG9Oc4tTLrZA/BlfWe2Q0xXKu2Hr4t++lmKROsmIQvoI4WQ6SXC4tYejQz3QHGx5d5gUQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261009223027099003)(261021121427099003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WEFmZ3VNZ1hqd1NtYXZyTXh0d2pUMVBzMkxZeTU0TUxzTjBWYkxhMTBKa1Fx?=
 =?utf-8?B?MStpMktLRnkyUUZZbXk4TU1zd2RpSVU2NU1SeGJBZEVpOHBZL21RdjBJUUtX?=
 =?utf-8?B?QnN0RG1YcStsV3M5YldwYmhRTGRYcUNVVlkxRmZkeVZOeVhManFmaGI3ZzVw?=
 =?utf-8?B?SzhRMVRBQml3ak9kRnZ1aGF2cGVtT3pVekREZnd2SHEzTml2Ykg2ZDBFbWw3?=
 =?utf-8?B?VnUwc1cxRVhLNHJpYWFGcmlMOVZTa2dJbkdpUWl5aHpkR0xzVDZMNnY2dXAv?=
 =?utf-8?B?MW9OMW82NWJ4cy8vUGsrSlV4eVo0WWwrcmdyN1pQcE0zTXVxRzY2Uml1ZDQ3?=
 =?utf-8?B?ZnlIcDAzbk1kSkpzVkRqVlQ2eElrK2VZUGp1YzR1RGFXb0NXUkJlWkFYem5p?=
 =?utf-8?B?WGt1WTQrUEw5WGIzRUtmR0Q3R1RFQzVqNmE1a3ZpdUFzVFhiT3p6bHZaYWd0?=
 =?utf-8?B?aGF6dUdaVnlkTm9LMk90eXFqOWNob3FKMmI4ZmFVQWNEd3B5N1BJcU9Hb1k2?=
 =?utf-8?B?ckJvcFc4WGpZcjZXZGU2OVdoSHlOMzJZenplNUdpNTFycXFqcFFINmdXNHBP?=
 =?utf-8?B?MGNrZzRSTXg5TGlYamFtUG9JNUZaMUVQSHpzaHZMUllHMjB2REMvNVlwYTcr?=
 =?utf-8?B?dWtTRjdDWFluUUJiZGlqZkJZNTFxMFZCa1FOSEJ4SUtoYzY5Y0kyTFJtd3VB?=
 =?utf-8?B?MGwwME5tYmk5dndHY0JRcll1Qm02K25IUnBBVmZjZkI2N2IrTGRiSnpiMWtk?=
 =?utf-8?B?VDFHMHRhajRKV0NNVm9XL1ZLMGhmbmVUVm1VQjJvMWx1NzBCZUdZQVVXQXRP?=
 =?utf-8?B?RVM5U2ZUZUVYNTZIZklnNEhVNmw4SnExQXBhbnhOUGxsSVJoNGdKa2tqNlFU?=
 =?utf-8?B?Tlp5TXdBbjc4Rzc1b2hoQStuNXdPK3ZrUUxUamRrOTVES2MwK2FaQXFZOU42?=
 =?utf-8?B?UWFkeWdzcHRvbmkyRUk4aTRnYWdwNWVXb2QrQkhGN0xRR0VjaFhZaU5TMjRo?=
 =?utf-8?B?VmpQcG1TTXZlU0pISGI2Mm92MG54MWVRQzc5Rkt2Qk1TY2t4OUd3R2dORkw0?=
 =?utf-8?B?WVpPbG9aNzVhZ2hwcE5PMFlOWDYyb003L0Rtb1NGVWhibnBIb0ZRTWZFdlAr?=
 =?utf-8?B?Q09PVk5EaFZTNmdUL0tNcTdiQ0EvVERqN3JHVUk0czYrRHVXeUxORmd0L1ND?=
 =?utf-8?B?UnNFS052Q1ZHb1NXNGJkUEU4ZkpJRTdUZHBRK0RiaDdRZFBVV2RvOHhibUY3?=
 =?utf-8?B?MWlMUitOQkFuTnFiaFowV21SVUt1NUV0REJnTkxBN1hIdEE0RHM3ZW9YblRH?=
 =?utf-8?B?dTRMNmtrWnRTR3FXVkkxalE1LzJFVmxWczlkMXRTeS90eFA4cHBBMDl5STZY?=
 =?utf-8?B?b0NCM0VPaFpWZXpqd0lUYmhGTEhObmFhTnVpMnIrNmY3K01rMTBtTGpiSkV4?=
 =?utf-8?B?Sm5FN3RTTUxYMzBiUkY2YlZxT2NHTUtQMU1xMVhHb2xWMWFsSGRWVExCbmZl?=
 =?utf-8?B?eElWMmgvdDU2bEZRZ1dwakhYV0NPclRhK2duNnlmUjBBeVo1MjQ3OHlXNncy?=
 =?utf-8?B?VHF2eCtLeWZCbUN1Tkg3YXcyNHJBSXBHZmg0RGhJdE5HNlBQYlk3L1ZZUU1Q?=
 =?utf-8?B?ak5XK3RIU3FvU0dNS0NsRzlxTWprUHVZaDdvSkl0R3B5R2xFOWxKL01OUVA1?=
 =?utf-8?B?RStrNU5VZURpV29UTmJCUHZ6RzkxTHV2UlhvcGU5ZFh5ZDNuSTkzemxnV3Jj?=
 =?utf-8?B?c25NWmhCWFJiaTViNjJ5WFk3eENGeTN0eE50WjhZQjR1Y01Xc1kyTkNxdjVy?=
 =?utf-8?B?aDBmcGowMnJuWWEwZFROdVkwTURQWHJQd1RHYU5IakQ0eEFSUDlFaVZ2dXIv?=
 =?utf-8?B?TnhnbUZiNlUvV01Yd0RtRDVkb0ZnZ3VhSVU2ZkxuVGFmSm04UWlMbURiL1ZD?=
 =?utf-8?B?UW44NFEyUmsraGF3UFVDeWxRYWxyYWN0T3JuNE5XVlgwNGZ4emRzSXNBQm1C?=
 =?utf-8?B?Q1AyakdjMEJySDc4c2prNk05MXkxK1FMOWc3aHdFOW9ZZFpESFg5WW1QbkVD?=
 =?utf-8?B?dE55aVhZZ0xCcEdWTHMvaTFQcWpGNGc0N3h0c3FXNjdYVDEva0NtTTJkdk5E?=
 =?utf-8?B?Tmg2TWx4anJ3bmFmdXhqdGd2Q3VSSmVwUzNoN0h3YysvK0NtZFRwZE9jR2Yr?=
 =?utf-8?B?VUM2TzRnMkllQ3dOZDM3Z09MbFpJWTlLYVJ2VEJrWnVyR2lEdHY4MUhEbkpo?=
 =?utf-8?B?NXBQZDJmQTBxbjhrSXVINHVnV1Z6SnBsSTRNSWI1cVNPYjRIcnZMUGhleXZ6?=
 =?utf-8?B?M2pkSjFSQW5ScmVuS29nTU5pTkxubm4yYlVRc0t6Wlo2QUJzK1oyK2hramNO?=
 =?utf-8?Q?CkmD/b8shvxKNo1M=3D?=
X-Exchange-RoutingPolicyChecked: YIr3qXfb20hNFh0+HuKY1B9ILEmrPCTOMToIIliDw7dyjVnpp1GQ6jOHn7kdlCuQku7g18vPm1vNCIznu9QeIoKcXk1Zyc+yPe8/FLcOtb0aCvSpME//6I2yFgZIQOfosjzO3so2WwCXRpMwqEwvzlKFDbf1bk0jNVgnTHyHzSI+FRq7URKNe+IQ1g+hFwpezMSKAqF+HD6TsjezZ4lZyxIRVDCPXm+wBDZHvDn7jCpLfdMZGknjO1QpC7n9XrqDMb2ZacVlAhm1R/PK5KARxu0AvZkjMbvGh7+LBXQRoHjyLCzotnpUSGAdo1Zlj6LZpQN3nl3D3K2Tjm2tpLhVDw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f5139ee7-10bf-4daf-82dc-08df552408df
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:08:56.7173 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9yPaI5vHwGp1/lxjs0ICJGjPY8tlLJt5wl2dvRE26/HmQAUMR34EzQUGdA4iBH6RUBr9h09RPaNnLpw5fKBv4DsLOjiqEyzzqqzz+B5xkbU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

We want to reserve a fixed part of a tile's VRAM for a dedicated use,
e.g. kernel-only BOs. Doing that with fpfn/lpfn on every allocation
would push all VRAM allocations through GPU_BUDDY_RANGE_ALLOCATION, even
though the split is static and known at probe time.

Add struct xe_ttm_vram_mgr_zone so that one xe_ttm_vram_mgr can divide
its region into up to XE_TTM_VRAM_MGR_MAX_ZONES non-overlapping zones,
each with its own buddy allocator and CPU visible usage counter. Buddy
offsets become zone relative, so xe_ttm_vram_mgr_resource and
xe_ttm_vram_offline_resource now record the zone their blocks belong to,
and zone offsets must be aligned to XE_TTM_VRAM_MGR_ZONE_ALIGN.

No functional change, nothing uses the new types yet.

v5:
 - Rename partitions to zones (Matthew Auld).
 - Keep the zone offset and size in the zone and drop the pool pointer.

v6:
 - Document that zones with an offset not aligned to 1G can't use 1G
   pages, which is why new zones are carved out of the top of the region
   unless on small BAR (Sashiko).

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
index 0a6d8f8c2aa83..ba2f87b805423 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
@@ -7,6 +7,7 @@
 #define _XE_TTM_VRAM_MGR_TYPES_H_
 
 #include <linux/gpu_buddy.h>
+#include <linux/sizes.h>
 #include <linux/workqueue.h>
 #include <drm/ttm/ttm_device.h>
 
@@ -17,6 +18,49 @@ enum xe_page_offline_mode {
 	XE_PAGE_OFFLINE_HARD,
 };
 
+/**
+ * struct xe_ttm_vram_mgr_zone - Non-overlapping part of a VRAM region
+ *
+ * Each zone is backed by a separate buddy allocator, so an allocation is
+ * always served by exactly one zone and never crosses a zone boundary.
+ * Allocating a whole zone does not need %GPU_BUDDY_RANGE_ALLOCATION, which
+ * has to walk the buddy tree looking for free blocks inside the range.
+ *
+ * The zone layout is set up before the manager is initialized and is fixed
+ * afterwards. The buddy allocators are created by xe_ttm_vram_mgr_init().
+ */
+struct xe_ttm_vram_mgr_zone {
+	/** @offset: offset of the zone from the start of the VRAM region */
+	u64 offset;
+	/** @size: size of the zone in bytes */
+	u64 size;
+	/** @mm: DRM buddy allocator which manages this zone */
+	struct gpu_buddy mm;
+	/** @used_visible: CPU visible bytes allocated from this zone */
+	u64 used_visible;
+};
+
+/**
+ * define XE_TTM_VRAM_MGR_MAX_ZONES - Maximum number of zones in a VRAM region
+ */
+#define XE_TTM_VRAM_MGR_MAX_ZONES	2
+
+/**
+ * define XE_TTM_VRAM_MGR_ZONE_ALIGN - Required alignment of a zone offset
+ *
+ * Buddy offsets are relative to the start of the zone, so a block aligned
+ * within the zone is only aligned in the region if the zone offset is. Align
+ * zone offsets to 2M, which keeps 64K and 2M pages usable in every zone, as
+ * a zone that has to fit in the CPU visible VRAM can't be 1G aligned.
+ *
+ * In a zone with an offset not aligned to 1G, blocks are not 1G aligned in
+ * the region, so they are mapped with 2M PTEs instead of 1G PTEs, and the
+ * allocations that need 1G alignment are rejected by xe_ttm_vram_mgr_new().
+ * Hence a new zone is carved out of the top of the region, unless it has to
+ * be CPU visible on small BAR, so that zones[0] keeps starting at 0.
+ */
+#define XE_TTM_VRAM_MGR_ZONE_ALIGN	SZ_2M
+
 /**
  * struct xe_ttm_vram_mgr - Xe TTM VRAM manager
  *
@@ -27,6 +71,10 @@ struct xe_ttm_vram_mgr {
 	struct ttm_resource_manager manager;
 	/** @mm: DRM buddy allocator which manages the VRAM */
 	struct gpu_buddy mm;
+	/** @zones: Zones the VRAM region is split into */
+	struct xe_ttm_vram_mgr_zone zones[XE_TTM_VRAM_MGR_MAX_ZONES];
+	/** @num_zones: Number of valid entries in @zones */
+	unsigned int num_zones;
 	/** @offlined_pages: List of offlined pages */
 	struct list_head offlined_pages;
 	/** @n_offlined_pages: Number of offlined pages */
@@ -59,6 +107,8 @@ struct xe_ttm_vram_mgr_resource {
 	struct ttm_resource base;
 	/** @blocks: list of DRM buddy blocks */
 	struct list_head blocks;
+	/** @zone: Zone @blocks were allocated from */
+	struct xe_ttm_vram_mgr_zone *zone;
 	/** @used_visible_size: How many CPU visible bytes this resource is using */
 	u64 used_visible_size;
 	/** @flags: flags associated with the resource */
@@ -85,6 +135,8 @@ struct xe_ttm_vram_offline_resource {
 	struct list_head queued_link;
 	/** @blocks: Buddy blocks reserved for this page */
 	struct list_head blocks;
+	/** @zone: Zone @blocks were reserved from */
+	struct xe_ttm_vram_mgr_zone *zone;
 	/** @used_visible_size: CPU-visible bytes consumed */
 	u64 used_visible_size;
 	/** @addr: Faulty DPA reported by HW */
-- 
2.34.1

