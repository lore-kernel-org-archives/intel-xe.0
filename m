Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9C4606A683
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NgranIut
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AC5910EEA9;
	Mon, 28 Dec 2026 13:15:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A26010EEAA
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463702; x=1829999702;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=NHLlQJXAYbQm8sTUxemA/GlO3jUxjjzCO8RLUQpmUyU=;
 b=NgranIutSAV+1Et3P/DRNeoGEOopR0YHFeCbJYQA0oJPCCh/BKEzAdI0
 3akBlQctTjIFvUM0GYW2fwq4e6ieuoiwo4AbrsbaYSsVxsYFC8JkbyUG3
 XoPij7p+i7mBj2b4cf7xb6AW1Q7Zfc86+elF61ImWNgmXKu0DsCVuQhEI
 96nFNJcU/Fw7PkRx6u8WtmkDH4BoZyRQD138N3nVr4Q0uzO8C906E8Hud
 IAE3BFty+Uw3vjnX1GiRiXP3PCY36lvfkwMEpaNBLsfH3+PqzYYFaT8Sz
 XZOLMmo3pBVftMmcNbC2hXRRPD6PwXqBAR/1XbgKXHoa1l3G1FJfdLWQC g==;
X-CSE-ConnectionGUID: Q5pgQjqATjK8N11WN487oQ==
X-CSE-MsgGUID: +2Yel+aPT429rBKpRYQpXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7337099"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7337099"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:15:02 -0800
X-CSE-ConnectionGUID: KSV+WK0tTCKg1S1/1BsYzQ==
X-CSE-MsgGUID: L7dazgqXSLGYRtuS4bcTnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20005292"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:15:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:15:01 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:15:01 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.4) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ma7TK0Eee/b0P1X01ZscmWuDFvGRIdxNli0dXaJdmywNX4kBeG8iqvdcxnqxnqZN4gubsovR7Nm7Rn0f81ieZVbJN4lbfoCQDDqcQII2yG+sK1xPylsUVRCwb9NY/0xiM+i8ksJOev69HdVvVqPCqseIKVpttcwFuU2qe5dsSG956nz1+pijr88/fITrbmqh2IjHFRmiz4nzXtwqWvwRezo7fW9YmBBnbnM9XAwQ/nHdtrs9ORCAUQkfyoeKYuHsr/k0Os+JKJ+Ray0hnxzKBBIRf5IvUvg+FWsbOIBFfyC8fVpBIJ7WsuRtfvZuxxJdr1lNDVu9VjFDJwnXOUhXJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NHLlQJXAYbQm8sTUxemA/GlO3jUxjjzCO8RLUQpmUyU=;
 b=FdsMpCCaS84z5HMPwC6tUwNet/umNND0TJ06yZqeJPhian3oHSPAbOhLOF5Ljo+RyLXajBNQgGPQdVuIqoDdJAY9vcPGQhgCWa+0c15Cek+1E3JUP8vDnTRX8kxwbcC4od3p2/aJhdCW091w7SixePWSAOYe4YhonmRKVuhIYfAcPTvrh40UCv/4h+IWxZ41eiBYiuVX5xZHQ9pw96WuYFKF2etMUVd9CnA6ghwXaUKqaCNTjyn9LxpUpGhJXN8xftXoYUGF5j9lrQ7Q5gqqLY3gOSQXqpZUpI4vq3Rs307s4kdjQHM7XNb45TlaSoPsq1VJDibTkDa4XySZU4G1Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:58 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:58 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v7 8/8] drm/xe/kunit: Test VRAM pool allocation
Date: Mon, 28 Dec 2026 14:14:18 +0100
Message-Id: <20261228131418.1910719-9-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO6P265CA0002.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:339::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 173a6837-8a75-4165-b439-08df64e49267
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022115727099003|261102130727099003|261102123227099003|261026121527099003|261022113327099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2rrkiXsxrFSRvu8/OGP7g1o3uufNdKLCWeOmmFyQREUuomRNl3JSIPAajtNVLrv3hHCU+jCgyOJEBo00Na5p+9ZTOjduoHwr570BtupnAVjasPqLsWXlSz+SCPj1YAhAJ4BsDsK6rUKN+ffmdBxRG5BOsKwO37bbrR2+nV0b3pfbgMhIrTqVRwKOxmkexKwOuCNuYF3gnJvsdZKZU+XeyJ6PVgEcREfytfIVOi9qaxSxZMbDWVkesNc4GsEwQjWx532cHdP2WFDAPgEndlM2vS0pdrlxNgY/52AhHGTOKclgaCuzGq5D3T61EZPpqT4+G53XLcRmY81NOsgcDdcr2Z2ZSlOrUDUDIsQfSgS3sgtijT9j5uksdPsZ01rgS8s0pPknC13K43/D17Zrqz3VQlULeg6JNAEXD3XY9uKXw+Et62fxRDWSk9D7DJh4QBsA8ZYyWqnCtFhpK5bgSntlX6Toai9e1JUgh09J3i9kr/lm6oXgFGgRdeFQeGwraV4n4jjoY9GEqWicgccat9nVgRGZLYjhK73m0GzzbpFVPYJK5JcNCIaq71ok3cqW9Ob9nY4UVDx3oTw+nqqJydL2TGvlJzbWvJ+qqzQM3sZzc+DeA2290W6edtxSvfKuHyyIum1i32bISw3ICdNRwXXsCVRRyxnyZ5CW6Xa7MfgQROs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261102130727099003)(261102123227099003)(261026121527099003)(261022113327099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZXQxN09ZNFh2RzMwNURVMmlWaDlONHVpOWU4YkNwNFU5QklJYW1qRVFQaVMw?=
 =?utf-8?B?ZXlaazRzYysvNThHK1dYT2MxYjZvTHFNd1lGM2xRbXVhWDExUEdzTHMwclRi?=
 =?utf-8?B?dFVDWEQxQjR3ZWRiZnh3QzhYVlFnbDE4anBnSWJWTVBDM3lrVmxTalp5b3I4?=
 =?utf-8?B?bmZRQTRaRDVia1VNVWpZaG1WdkxodHQyTlVhajJQY2trUHl3RysyeUd2UWlY?=
 =?utf-8?B?bnZzWldxL1o2MVRMZGd6WVVaTHVtZCtRcVBNMDlRS3ZlMEt1UkltNlNLaG5K?=
 =?utf-8?B?OGJWamU3TmNsYjQrdWcwa0huV2JSTUpFcVVkdXZLclNYNjBhcTJVbDhrZW54?=
 =?utf-8?B?Q1lpRzQ3Z2hoSERpOS9ObGhOM2J6ekk2NHo5UGt0YWtlRm11bWs3d1dYNVFa?=
 =?utf-8?B?NndMcXlic2pxTzVWbVhyWmdUSHFYNDZBb1Q2MmNNME4vTXcwUHdJVExZN25j?=
 =?utf-8?B?VEhSSHd5b1U5RDQreWxMMGZFd0szWEhSQnBYWkY1c1lKekhKa3RDM1BQbEdM?=
 =?utf-8?B?a3I3UDJkdUVqZjlqRHdwNzRhZHExVmZsa1hlTXpQWGlCM0tYR3d2ZUd6OThX?=
 =?utf-8?B?Z1hIQ28yRDM5cDRnUlFyV1JMNzVvL2ZPTXkxQ0RmRTRWUUYrVUFhYXBRaW9V?=
 =?utf-8?B?WlRYSy8zL0dZK2s0MGhwWklXdndjRVpyUUpzZUhiR2x1b3U4TEI3eE51S205?=
 =?utf-8?B?clNtZFZJUFRmY1pCakJFQ05tQkM4MmFBaWp5NlJ2Zmd0cGhwN3lDaHdDL3F2?=
 =?utf-8?B?U1A3MThSak5PYXhuMUFlL0ZWRkhURnBubVJIUTVWVWJUZHRDWElPeXN1TW16?=
 =?utf-8?B?ZG1vbDRNSGZML0EvdkgxUXBaajdsMnNWaWRob3ZsaytEWHl3dzdqbFVPSTF2?=
 =?utf-8?B?QVlqZzhzamd0N1JjbzZTTXEvdlZLRlhXZHRMY282Z2xUcGh6elJlU0dGODlr?=
 =?utf-8?B?bjc5TFFRcjFEVk50eTgvV0hRTTRIbTVkSGltcThTWEwwTEtmU3FlbjVmNWlO?=
 =?utf-8?B?NzB2MWQwcUdTRUNrS0tjRUZaNk9zc0N6aTdrMm0xMGhHdDU3enFTL0ova3VG?=
 =?utf-8?B?U1JHU3Q4M1dYc0FLREhaZ2dlenZiM1VjYUdYdlJ5U0FtNWVrbXRYSnJCUVNa?=
 =?utf-8?B?UXNseEZ4bU5Xb0tLdExGV1BRdWxOS3N2bFdmR3FURUpNeXlEOU1jbjJPMDl0?=
 =?utf-8?B?ZVpGdlRpK3JWOFpuLys3N2c0azFNVlVHNWpXRmZTQUNKTjBQLzEzREJ5d3M4?=
 =?utf-8?B?Z0dOVTBJL21RTDVyK3YzU3Erdmd6VHVWU2daMmJteFl6R3RMdTRpUGFnMXNH?=
 =?utf-8?B?WXBodXlwai96dHh2cDczdlZNMDE1U3JmL2wwZDJZajV2MnZCYzNJUDZyT1Vp?=
 =?utf-8?B?azF0UXlwSEprWVorVlpqR1VqSEJoYW1SMEx6RVBiNlJ4bmczc3dNdXhPbUN2?=
 =?utf-8?B?R2E3d0EvWC9oMTlvVG5QOUo2YURreER5ZFNLS1d0MXk4QWovT1NNQk92OWgw?=
 =?utf-8?B?Um85T1pQYW54bjlTSTVCbGduY2RHMzUzLzZTQkJsYkwwUjVsTG1EOUx6Tkow?=
 =?utf-8?B?TU9BVEVucnR0M3JvSUFxanBUZDk3NzkxWFhUQmk2NDVoTk5vRlEzOEdFOThz?=
 =?utf-8?B?b2pNeEsvcWVNQzFFZmNIcEViNXptU2ltM2l5SnhYNHVkZmhwRFFleTNZQ2o1?=
 =?utf-8?B?SHloOFVmZ2JYV2h3OGRwcjhWaFpBMUFlQ0ZITDFVdkh0RDcxb24vZG12ZHNt?=
 =?utf-8?B?b3FVclVBbUtmYlBFL0VKMUdGcjlWbm5ZcFJiN0xNc3NibDFnZE5rRjVEOTRa?=
 =?utf-8?B?b3lTUjZKdzNOT3YvVEQ4OGRkYTZZTVZlcEkyZnEvb01zSGhsRS90VFEyZHdt?=
 =?utf-8?B?ZjJoTWF5MGtUcHB4SWpSY2Z6cWRhQTVXbGd0cVNUNDUydlFrbGdjdzBNRVVy?=
 =?utf-8?B?RElNY0o2T0xDeG1nRmJPTUY4SzFlUnFuZzhDcGlUS0Jvc1BDOE1KS0YrZ1Ey?=
 =?utf-8?B?QUdTZUdjMHA0MDBBVERHTHFHZGVvNjY0WjZDbDUvMmRBM1hnYThuWEh5ZHp2?=
 =?utf-8?B?Ym1TVnNYMU03cmVzSHlzYUpCV1pIL29GL1N0RWlINE1waGFnUUFQYi9uWVZi?=
 =?utf-8?B?QXlSTVBPNEdWOENOT1Y3cW10dkVOT3dPMW84ajNJZ2M3VktVVWhmN0lTWkxY?=
 =?utf-8?B?TE04U1hCVG80WDkzQTdpWjM0bm5LL0p6RFVYWGlZSGVhWVhVNXJTNmZNaGhB?=
 =?utf-8?B?YnFLeUg2MkNpdDR5b282ZzgydDNwekxXaDcwTXlEb29BSmVqSGcrbkJkM0lH?=
 =?utf-8?B?ZkFtMnFiM0E1RTEyemY2L05MVE1oMFJlQzYzYkV1eXgwNkRIcWRLYVpkME9P?=
 =?utf-8?Q?GgsnKMYxXSdjsHlg=3D?=
X-Exchange-RoutingPolicyChecked: nCwMqdytcf/uMjIKr7ZsX+/IY20Ii4z76v4At5uFEoj8K/lUtpUh4aEYUSZyL6qzBqK2YPn5g1813Fpn2W06Vxe1EjnF7iAiOkaLNXgOpu4+I+Nl8nfdOPuSGeTDH5oThRGchOpGlIwSQ4DkKA5TtwMQv8EL7ZKjJ2hvOnddVHTchcWPlG2bMci5SNWO97OA4LWAiOEOQGiOmyg7hHb8v0A7g/b9KmoXIUeW+FDV44YTEEABMoFIuZSmDKr6Fx2MurSxNyGr0IYOmaeKmL+9mNRrJ/T92k0wXrTGBlsyQyfPWmwuigFZ5Lbkb4YnuItLEae+ZXxDE0DE1wHYMkICKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 173a6837-8a75-4165-b439-08df64e49267
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:58.2545 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k/bz7U+5BtBp37Luau2NMyIBLQAfZyqq5mu0yQKGG5mpmUmSX4DLfNH2gn7F3Zl0c0KgwfnEYfJi9XSWTPLIUascP4MkGc7JYzNfYixXCDg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add KUnit coverage for the VRAM pools of a tile: the default general
pool and the kernel pool aliasing it, carving out dedicated pools up to
XE_TTM_VRAM_MGR_MAX_ZONES, also on small BAR, rejecting invalid pools,
and fpfn/lpfn clamping in xe_vram_pool_place().

v2:
 - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
   that the suite is not built into xe.ko when the KUnit tests are
   modular (Sashiko).
v5:
 - Follow the move of the zone layout to the VRAM manager, finding the
   zone of an address is now tested with the manager (Matthew Auld).
 - Rename the test file to tests/xe_vram_kunit.c.
 - Test carving pools on a small BAR and the rejection of invalid pool
   purposes.
 - Keep the fake device data static and include the test headers with
   the tests/ prefix.
v6:
 - Expect the new pool at the top of the region, unless on small BAR
   (Sashiko).

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_vram_kunit.c | 204 +++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vram.c             |   4 +
 2 files changed, 208 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_vram_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_vram_kunit.c b/drivers/gpu/drm/xe/tests/xe_vram_kunit.c
new file mode 100644
index 0000000000000..8834e7aa294d6
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_vram_kunit.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "tests/xe_kunit_helpers.h"
+#include "tests/xe_pci_test.h"
+
+static int xe_vram_test_init(struct kunit *test)
+{
+	/* test->priv is restored to this pointer when the test ends */
+	static struct xe_pci_fake_data fake = {
+		.platform = XE_BATTLEMAGE,
+		.graphics_verx100 = 2001,
+	};
+
+	test->priv = &fake;
+	xe_kunit_helper_xe_device_test_init(test);
+
+	return 0;
+}
+
+static struct xe_vram_pool *tile_pool(struct kunit *test, struct xe_device *xe)
+{
+	struct xe_vram_region *vram = xe_vram_region_alloc_tile(xe, 0);
+	struct xe_vram_pool *pool;
+
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	vram->usable_size = SZ_64M;
+	vram->io_size = SZ_64M;
+	xe_ttm_vram_mgr_setup_zones(&vram->ttm, SZ_64M);
+	pool = xe_vram_region_alloc_general_pool(vram);
+	KUNIT_ASSERT_NOT_NULL(test, pool);
+
+	return pool;
+}
+
+static void general_pool(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+
+	KUNIT_EXPECT_EQ(test, general->type, XE_VRAM_POOL_GENERAL);
+	KUNIT_EXPECT_PTR_EQ(test, general->zone, &general->region->ttm.zones[0]);
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(general), (resource_size_t)SZ_64M);
+}
+
+static void kernel_pool_defaults_to_general(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_tile *tile = &xe->tiles[0];
+
+	tile->mem.vram = general;
+	tile->mem.kernel_vram = NULL;
+
+	KUNIT_ASSERT_EQ(test, xe_vram_tile_alloc_kernel(tile), 0);
+	KUNIT_EXPECT_PTR_EQ(test, tile->mem.kernel_vram, tile->mem.vram);
+}
+
+static void pool_create(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *kernel;
+
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, 0));
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_1M));
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_64M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+
+	kernel = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, kernel);
+	KUNIT_EXPECT_EQ(test, kernel->type, XE_VRAM_POOL_KERNEL);
+	KUNIT_EXPECT_PTR_EQ(test, kernel->zone, &vram->ttm.zones[1]);
+	KUNIT_EXPECT_EQ(test, kernel->zone->offset, (u64)(SZ_64M - SZ_8M));
+	KUNIT_EXPECT_EQ(test, kernel->zone->size, (u64)SZ_8M);
+
+	/* Without small BAR, the general pool keeps zone 0 starting at 0 */
+	KUNIT_EXPECT_PTR_EQ(test, general->zone, &vram->ttm.zones[0]);
+	KUNIT_EXPECT_EQ(test, general->zone->offset, 0ull);
+	KUNIT_EXPECT_EQ(test, general->zone->size, (u64)(SZ_64M - SZ_8M));
+
+	/* Both pools use the same region, manager and placement */
+	KUNIT_EXPECT_PTR_EQ(test, kernel->region, vram);
+	KUNIT_EXPECT_PTR_EQ(test, general->region, vram);
+	KUNIT_EXPECT_EQ(test, vram->placement, (u32)XE_PL_VRAM0);
+
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(kernel), (resource_size_t)SZ_8M);
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(general),
+			(resource_size_t)(SZ_64M - SZ_8M));
+}
+
+static void pool_create_invalid(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+
+	/* The general pool always exists */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_GENERAL, SZ_8M));
+	/* Unknown type */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, (enum xe_vram_pool_type)2,
+						    SZ_8M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+}
+
+static void pool_create_small_bar(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *pool;
+
+	vram->io_size = SZ_16M;
+
+	/* A new pool has to leave CPU visible VRAM to the general pool */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_16M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+
+	/* On small BAR, the new pool is carved out of the CPU visible bottom */
+	pool = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, pool);
+	KUNIT_EXPECT_EQ(test, pool->zone->offset, 0ull);
+	KUNIT_EXPECT_EQ(test, general->zone->offset, (u64)SZ_8M);
+}
+
+static void pool_limit(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	unsigned int i;
+
+	for (i = 1; i < XE_TTM_VRAM_MGR_MAX_ZONES; i++)
+		KUNIT_ASSERT_NOT_NULL(test,
+				      xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_2M));
+
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, XE_TTM_VRAM_MGR_MAX_ZONES);
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_2M));
+}
+
+static void pool_place(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *kernel;
+	struct ttm_place place = {};
+
+	/* A pool spanning the whole region only sets the memory type */
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.mem_type, (u32)XE_PL_VRAM0);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, 0u);
+
+	/* On small BAR, so the new pool is at the bottom, below the general one */
+	vram->io_size = SZ_16M;
+	kernel = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, kernel);
+
+	place = (struct ttm_place) {};
+	xe_vram_pool_place(kernel, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_8M >> PAGE_SHIFT);
+
+	place = (struct ttm_place) {};
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, SZ_8M >> PAGE_SHIFT);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_64M >> PAGE_SHIFT);
+
+	/* A range set by the caller, e.g. the CPU visible one, is clamped, never widened */
+	place = (struct ttm_place) { .lpfn = SZ_4M >> PAGE_SHIFT };
+	xe_vram_pool_place(kernel, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_4M >> PAGE_SHIFT);
+
+	place = (struct ttm_place) { .lpfn = SZ_32M >> PAGE_SHIFT };
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, SZ_8M >> PAGE_SHIFT);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_32M >> PAGE_SHIFT);
+}
+
+static struct kunit_case xe_vram_tests[] = {
+	KUNIT_CASE(general_pool),
+	KUNIT_CASE(kernel_pool_defaults_to_general),
+	KUNIT_CASE(pool_create),
+	KUNIT_CASE(pool_create_invalid),
+	KUNIT_CASE(pool_create_small_bar),
+	KUNIT_CASE(pool_limit),
+	KUNIT_CASE(pool_place),
+	{}
+};
+
+static struct kunit_suite xe_vram_test_suite = {
+	.name = "xe_vram",
+	.test_cases = xe_vram_tests,
+	.init = xe_vram_test_init,
+};
+
+kunit_test_suite(xe_vram_test_suite);
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 1cfdb9fcad1fe..5ba61e8bd0042 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -664,6 +664,10 @@ resource_size_t xe_vram_region_actual_physical_size(const struct xe_vram_region
 }
 EXPORT_SYMBOL_IF_KUNIT(xe_vram_region_actual_physical_size);
 
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_vram_kunit.c"
+#endif
+
 #if IS_ENABLED(CONFIG_DRM_XE_DEBUG_MEM)
 static void memtest_bo_cleanup(void *arg)
 {
-- 
2.34.1

