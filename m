Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03DB606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lCjavjpp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1788010EEB3;
	Mon, 28 Dec 2026 13:16:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67D0D10E574
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463694; x=1829999694;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=KMLqPLA5oWyL0lH8AJB+5oJPVBZ8Vhbux/B9DNC6dEg=;
 b=lCjavjpp5Q08+SQbuGgBHvTyHrMaOBvDVBIMW1rso07IGbdrN18XHghn
 QbgEf7y6K+hCJq0p6p80fi4t7PHRNxAhZNHULV4dJUR1W2Mp9ebMSB9i7
 DMmiBofjHPJB7v3mKa5+6BzgSpN6uad3499zOenGTpy+I4IIf6aE6fqu9
 tujYz2K76MgEOB3Mv47rl55k7cK0ZmtvkVNoL33Refy/ioLTd6TF50M/r
 buvyyiUdsU/B+gKtcp8S0gBRajMsJmEIDpjr1YrEwm70e0U+Fk4jRgoef
 sDHlU5URPIQfDH715QFsJfUOpbY85d2Eujee9P3CyZIm97AAnJZmCRv1w A==;
X-CSE-ConnectionGUID: vntvy/wQS/acqOR3KpSAfA==
X-CSE-MsgGUID: GZgaFurySGSuK42ihFko3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7337086"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7337086"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:53 -0800
X-CSE-ConnectionGUID: TQBIXEeoRGenAGAG9bg36g==
X-CSE-MsgGUID: NfCPL09ESFudsD9cc/W0VA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20005252"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:53 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:52 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:14:52 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.36)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VXP3Ej7xP+dcnj99KDo5Zkuwy6xHDPEJ8HnO35BGdlBXbnNkFogjNvbaRa/scL3rnbl9OTHSYoSjShW105lU90snD2CCQbLqSwtxECNyNOL2jG2SUzRvgpOGZIwtPjPK6IZcX/8DeFjKmi9UryZ+AXh8sGo4n5oZWxt9OuGzezTqpxDTSr+aXaPMSG9p3MFQh6XLYmjspHilS6qWfJojjjYXMOE0WdnEZRP42dJ3GhPodZQWfcPB6VHnxrgZIZe2w4qcPw7JLafC/fw/fD+DOnyiTRfHXmyMx3p5mmoCjPFnFgTXN6VEKfLSf008ikmnmVbiTbv9ivEr7xGg+q/RIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KMLqPLA5oWyL0lH8AJB+5oJPVBZ8Vhbux/B9DNC6dEg=;
 b=tCa7mo88AFgXannSppBAIBpqzsB+ahS8C5eRqTHt9xlTEo8rGIaDvwENRnFpB8Hk9nQlkg1VWiCZXtiLNM0gcV5LwShsWN8SUQ715hZAi6pDBKf8vutNVaII7/DME/LGsxOyr6IJYM3FVnZrv9ardrDc4Ou1ZMf0tN4pRxbsWsLg15nu8kjLF7a9fQmRO8+qgvLwaR9SMO6RIihmgrvU0+WXiQOTts8lfG56LErDU//8lhAE3wimVkY68ErUoUeCInzGG1bCl+IMq45FpTtqrz3TxVcGIa+p9tuTlZ5s9UUHccjCx8Oba1dz57pWExYLyF+KMjud7RuVA0S+0vfqvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:49 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:49 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v7 6/8] drm/xe/vram: Allow splitting a region into pools
Date: Mon, 28 Dec 2026 14:14:16 +0100
Message-Id: <20261228131418.1910719-7-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU6P191CA0037.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53f::16) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 797cb671-af4d-4988-1efc-08df64e48cd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|5023799004|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: VBWA0FVGkHwPEvY3CloyAHMTmo41SMQObmxwwY62dcbEzEHPj3IgaRhFOSbqE4DQkXIxK86m8MPDjSIAw/N2Z5oIDYYpHH2g/lk0TsD1vbXkcDY9Mb4O5jd7ueDhvf7EwTUll2ciJ0GeNH6AykefBHdYYiLs02DeErjRgCmk2nLyWBFkfpaVCZrDAqFu1wY4WSQcORUqhAF1mdRCQJN436CdXMb2a1BS9xpRB8gyrxpxDeBU/vF6lqpOruM5KAX/BCI2T2yWTvbDAEKGbtLu7j5PLTb0ILNF1E5bGA9aJz2C3NOPv7nDw+UvSXijpU/9tv+tUqavu6upoLB+CUFjB94KQcR497q2sRiDmAwGCK0Upr6n0t0RJl+XPwMFv7aXN41Ou16+L4qLrVEepSN8UbGG7mQy4sArVEfRV9unHgdE1ZWpsr7BUmGhV6XAPCOFp7hPF7xB4MikcvHOUf8/teQPqNpzZKBaFma5b88ekNk4EsRKdI+st7n3c8G+8PSeNuFvRUhbmVOtk0/yhKNP7RqfpsowAG0bHXcdMiFbJrje75h9GTHFRg4ap2BN1N8Ehu632ZlDhi5vA/4bBLM0q3dI46FbTCaZv0GHMnNWbCNst5AwK/Saa8yCoqs9o7nvDn5WBbUjXbtUC6Z63w9V2cSvbxD4tmxK4Z8Glf19Grw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RzdVdTkrWnVwYTllU2RlYi9paElNSzEyYzhLL0ZYeXVVYWd3QW9jWVNhaUZk?=
 =?utf-8?B?UU9nMkZ1QndBWTNma2ZPTnZYbTJPUGFyejNOellicm5rK04xOC90c0JRUEhU?=
 =?utf-8?B?enNJMWtmOW9aeStCS0xjSVBnVTNMY3Zzeko0MWN5MHNFU05TZHloTUlYakNM?=
 =?utf-8?B?amJWd3o1L21IWmNBMWY2LytPRVFneVdtNG5wNjA5Qk9vbHNzenAxM0dKSkZF?=
 =?utf-8?B?RDlCMGowMHdSVGsvV3hTZDBEb2s1aUh6eERuaWp3L2taT3NGTmtoMUM0MUFs?=
 =?utf-8?B?WVRRWGtHMVVDOXVtUWpCNG54ekEvOENhZUhGWTcxWTZNRU5oZHVMckI1dVYy?=
 =?utf-8?B?bFQyNGw1M1ZHWE9ZQUpqV08ydzZOdVg0clJsZGsxREk3cWpHVWhMSHdFbGta?=
 =?utf-8?B?RjE1YWVHYlpsMVRPTVg3aXdOd2xydE9lTDM3SzdwVDByMnRZVmFEZlZqK202?=
 =?utf-8?B?b2dvQ0ZyeTJ3WkcvN3hTcnVyOVJLVkozR3JJTnE2SmdnaHVib3gvdHNiUDNN?=
 =?utf-8?B?cG9pN01OMnIxSUhlTndjZ2xMSE02elNGcjlLOHc3YTRaTFM4RHRsTmt4aldq?=
 =?utf-8?B?a0ZhYUJmUWlNT0hpb2tRdnpDTVp4YmJYL3hHZEdhUFFaSlUwMEZqY0R1a0ha?=
 =?utf-8?B?UEtjcE8vMUQ5a2xGUjRoM2F2LzFCWk53VXBlQWV2cFJ0YklxVGNodXdjNkJ2?=
 =?utf-8?B?NDFVdjBWSEtIV1hJeXUrUjA0WmN3RHdRWVJuT0VhSWNRbUVhUzNiK2tSVXBL?=
 =?utf-8?B?MzJDZ1FFaEpjL2lGMjRiUStqSDgrbENXVEc1NzVjRDNJbWhHcHBPY0VKL3ZE?=
 =?utf-8?B?WE5QNlJMWGJiNGtuWUhOVktjUU16TlVnV3lDWThtbFc0a3p1TGN6YzFlOFNO?=
 =?utf-8?B?ZEE2dFd0VEwvcmxvaHlkZHdkOVJyK1I1TytwbXZUYVZyN3hpT0VYS3dqL08v?=
 =?utf-8?B?WFVHMzlwOHhtbWQzaHJ0Ny9rU3ZHMXAwOFpLMW1rS0g1bzUvTnJpUHhhVVZG?=
 =?utf-8?B?VTZSYjlhZ3Jsa01Pajh2bjkrWmthWGcrTCtLTWpBNU04aTNCRmhHYWpYcUww?=
 =?utf-8?B?UC85aFU4ZVdjdmQ3V1RmcXB0RWxTTUlYdVJ0aEN0ZnVpNHRxYklVL3U1U0NB?=
 =?utf-8?B?d2tseTRRYVEwRm5ac3phaDhKTmNIOFJVd21peXBHWFFjTzNSL1k3WTRTR2M0?=
 =?utf-8?B?M0RoeUJvU1BQdTd4dE1SWW56UGNnSkpaWmFTaWNYY0liQ1kzSCtDd1dlU2NH?=
 =?utf-8?B?bENVa3dtVDlSWFVmSS96ZGxFZWhaYkttclEzb000THArb1AwRTladHR0RlRp?=
 =?utf-8?B?THcvTEdwZzZnbktKd3NzRmluVmpkTnlocURKdUJja09IZ3ZQSVYxbGIzakJV?=
 =?utf-8?B?UmhuYzdMa2srSm56VElxYlZLZmxQZmc5aC96UHNIeFF6RXY1SFBlaEF5RUxv?=
 =?utf-8?B?UVo0TmdaSUpibEpLRzlyNXJDZFhhS0EvN0s4VThacEJxWUUxamozby9wYkli?=
 =?utf-8?B?Z2dpS3hQby9ZaEk1YUpwRTFJMXFiUU9GWEZiWXJzNzJOV2l5Q1B3NjVCd0JE?=
 =?utf-8?B?MFN4NXgxN2ZwRkxySzI5VlE1d1AvdUM5dVlUdzB6bDlQQzdwZmtQby9DbUJV?=
 =?utf-8?B?T2FKL2dJbUJHWStsVVh4RkptY2plMzFZVFZkd3I0YndRWm1YSkNOSEpySjlB?=
 =?utf-8?B?dEVvWXJKR3ZLbWdEcGFOaWlsZHg0SGRrdjFPQUZhODBESzhJV09NYWJQQ3pY?=
 =?utf-8?B?cWNQdjMyaUoxQXYzVURTSHBjY3R5dUZLb3BFQktFWDBPN2tCdnVpY2NLQUVl?=
 =?utf-8?B?TGt4MmNhU2xLTGFoZ2ZPbnFkeUZBQkVWWFJaWmVjQW92UnJQSm1yL2pRU2RX?=
 =?utf-8?B?c3V1NlAwU0hDOW4rTjREMlpIM3lham9uK2FFNHNPTWxncnhPdVZxUnVHS0JY?=
 =?utf-8?B?SjJGems0Z0hRZzAvOERnRWI3OC84NFJjdmVoYzJKSkN4aEtKWkMrczVld0Zj?=
 =?utf-8?B?QzU2UDZEYXRIT1kzQzRwVWZSYjh0OWM5WXZnelBhdEhLTlIvemZ3TXdzaDRF?=
 =?utf-8?B?eGdFdktxRVVGWnFYZVNteUx0dEVna05FSnYvUHZFMEY0K25kdTB6RGQ1Nzlt?=
 =?utf-8?B?YTkxT0R2aGJ6NGNINjVIR2p4Y0IvbVh2bno1Z1pJNXQyWG5kdUkxTWxTYW5Z?=
 =?utf-8?B?MThlTmlKbnlsaXlqOVBVVFY3ODJ3dFk5UHlvM0l1WTNMUFJFRStHWjFQZDdw?=
 =?utf-8?B?Q1djVFM0QnBSVUt5L3ljTGNCMVo3YTIrcFRBSmVTT2RiNEQwQ0piaGFyNXl6?=
 =?utf-8?B?NS8zdTdMK2lreGFNMjVXczdYM2t2UHFOVkUzcSthSVRvTWE0MzZsZU1tTFBt?=
 =?utf-8?Q?Q41yNs2ErtVj3axI=3D?=
X-Exchange-RoutingPolicyChecked: jzxSfbB8O0YIfgG3GWO9iodlnfVEBnJ0rNSfEGuUG69okjKKxYS2SU8OjsUIAnERO6jhzsplAkrZbzxrpa6Ylvzd9MVbfSWStupRqIIQZyAAIbvVQNm1Q/3WA6nhgvijI8xWb/IlPuhxmVhVbBQ5mbx5oJ/L8YWGUkGY+DNnnKc/xx/60oJsms7s2E9WeBAsCEylYbGYwjyWt30OV0/GdK0fkS2k4ZZjuapgpH9ABvhRrt0s5nY/HsBrimIx6FzCSsVoCd3gJj0p7Bzobuh2lo+SuZdwghJ3AkYfKiif0ZV+7xtuBYOCpeCeAaqPWMzRfuxtmCLd3bb19OtZzovLtA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 797cb671-af4d-4988-1efc-08df64e48cd8
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:48.9544 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bA2+jsThfisuoDAm+0khZxsiAD4KHxpBpjvGI/YfMOQNrtUNZ39mZp3f5ZgzM8Ahp6jOpOgL3Te/vehFh+2xOS31SgrR9yzfiHwganAFJ9o=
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

Add xe_ttm_vram_mgr_add_zone() and xe_vram_pool_create() to carve a
dedicated zone out of a tile VRAM region before its manager is
initialized. zones[0], and with it the general pool, is shrunk by the
same size, and the manager later creates a separate buddy allocator for
the new zone.

Buddy offsets are zone relative, so the general pool can only use 1G
pages if its zone starts at a 1G aligned offset. Carve the new zone out
of the top of the region, so the general pool keeps starting at 0.

The BAR maps a region from its bottom, so on small BAR only the bottom
is CPU visible. A zone is a single range, so only one zone can span both
the CPU visible and the non-visible part. Keep that zone the general
one: on small BAR, carve the new zone out of the bottom of the region,
it has to fit in the CPU visible range and leave some of it to the
general pool. Kernel allocations need CPU access, so this keeps a kernel
pool CPU visible, at the cost of 1G pages in the general pool.

The general pool always exists, so only a kernel pool can be created.

The new pool is not used until the caller publishes it in the tile,
e.g. in tile->mem.kernel_vram. Nothing calls xe_vram_pool_create() yet,
a follow-up change will use it to reserve kernel-only VRAM.

v5:
 - Do the split in the VRAM manager zones, the pool only points to the
   new zone (Matthew Auld).
 - Reword commit message (Matthew Auld).
 - Log the new pool with xe_log_info() like the rest of the VRAM setup.
 - Keep only the general pool across the end of the CPU visible range,
   a new zone has to fit below it.
 - Only allow creating a kernel pool.

v6:
 - Carve the new zone out of the top of the region, unless on small BAR,
   so the general pool keeps 1G pages (Sashiko).

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 59 +++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
 drivers/gpu/drm/xe/xe_vram.c         | 97 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vram.h         |  2 +
 4 files changed, 159 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 9287591dffb98..fafec74364915 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -625,6 +625,65 @@ void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size)
 	mgr->num_zones = 1;
 }
 
+/**
+ * xe_ttm_vram_mgr_add_zone - Carve a new zone out of a region
+ * @mgr: the VRAM manager, not initialized yet
+ * @size: size of the new zone
+ * @top: carve the new zone out of the top of zones[0], not the bottom
+ *
+ * Carve the new zone out of zones[0] and shrink zones[0] by the same size.
+ * With @top, the new zone is carved out of the top of zones[0], so zones[0]
+ * keeps its offset, see %XE_TTM_VRAM_MGR_ZONE_ALIGN. As the zone offset has to
+ * be aligned, a new zone at the top extends up to the end of zones[0] if that
+ * end is not aligned. Without @top, the new zone is carved out of the bottom
+ * of zones[0].
+ *
+ * Return: the new zone, or NULL if it cannot be added, e.g. because the
+ * manager is already initialized, all zones are in use, @size is not aligned
+ * to %XE_TTM_VRAM_MGR_ZONE_ALIGN or zone 0 is not larger than @size.
+ */
+struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size, bool top)
+{
+	struct xe_ttm_vram_mgr_zone *zone0 = &mgr->zones[0];
+	struct xe_ttm_vram_mgr_zone *zone;
+	u64 offset, end;
+
+	/* The zones can only change while nothing can be allocated from them */
+	if (ttm_resource_manager_used(&mgr->manager))
+		return NULL;
+
+	/* A manager without zones, e.g. of the device aggregate, cannot split */
+	if (!mgr->num_zones || mgr->num_zones >= XE_TTM_VRAM_MGR_MAX_ZONES)
+		return NULL;
+
+	if (!size || !IS_ALIGNED(size, XE_TTM_VRAM_MGR_ZONE_ALIGN) ||
+	    size >= zone0->size)
+		return NULL;
+
+	end = zone0->offset + zone0->size;
+	if (top) {
+		offset = ALIGN_DOWN(end - size, XE_TTM_VRAM_MGR_ZONE_ALIGN);
+		/* zones[0] can't be left empty */
+		if (offset <= zone0->offset)
+			return NULL;
+		size = end - offset;
+	} else {
+		offset = zone0->offset;
+	}
+
+	zone = &mgr->zones[mgr->num_zones++];
+	*zone = (struct xe_ttm_vram_mgr_zone) {
+		.offset = offset,
+		.size = size,
+	};
+	if (!top)
+		zone0->offset += size;
+	zone0->size -= size;
+
+	return zone;
+}
+
 /**
  * xe_ttm_vram_mgr_addr_to_zone - Find the zone containing an address
  * @mgr: the VRAM manager
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index 2b6b797f0c47d..21ecd39f76329 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -18,6 +18,8 @@ struct xe_vram_region;
 int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
 void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size);
 struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size, bool top);
+struct xe_ttm_vram_mgr_zone *
 xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr);
 void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root);
 int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 5f9560f7500b5..1cfdb9fcad1fe 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -42,6 +42,18 @@ static const char *stringify_vram_binding(enum xe_vram_binding binding)
 	return "Unknown";
 }
 
+static const char *stringify_vram_pool_type(enum xe_vram_pool_type type)
+{
+	switch (type) {
+	case XE_VRAM_POOL_GENERAL:
+		return "General";
+	case XE_VRAM_POOL_KERNEL:
+		return "Kernel";
+	}
+
+	return "Unknown";
+}
+
 static bool resource_is_valid(struct pci_dev *pdev, int bar)
 {
 	if (!pci_resource_flags(pdev, bar))
@@ -308,7 +320,8 @@ struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vr
  * xe_vram_tile_alloc_kernel - Initialize the kernel VRAM pool of a tile
  * @tile: the &xe_tile, with its general purpose VRAM pool already allocated
  *
- * Kernel allocations use the general-purpose pool by default.
+ * Kernel allocations use the general pool by default. A kernel only pool with
+ * a zone of its own can be created with xe_vram_pool_create().
  *
  * Return: 0 on success, negative error code on failure.
  */
@@ -382,6 +395,88 @@ static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
 	return 0;
 }
 
+/**
+ * xe_vram_pool_create - Create a VRAM pool backed by a dedicated zone
+ * @vram: the tile VRAM region
+ * @type: what allocations from the new pool are for
+ * @size: size of the new pool
+ *
+ * Carve a zone of @size out of @vram, see xe_ttm_vram_mgr_add_zone(), and
+ * create a pool backed by it. Only possible before the region manager is
+ * initialized.
+ *
+ * The new zone is carved out of the top of the region, so the general pool
+ * keeps starting at 0 and its blocks stay aligned for 1G pages, see
+ * %XE_TTM_VRAM_MGR_ZONE_ALIGN.
+ *
+ * On small BAR, the BAR maps the region from its bottom, so only the general
+ * pool, which spans the rest of the region, may cross the end of the CPU
+ * visible range. The new zone is carved out of the bottom of the region, has
+ * to fit in the CPU visible range and leave some of it to the general pool.
+ * This keeps a kernel pool CPU visible, as kernel allocations need CPU access,
+ * but the general pool no longer starts at 0 and can't use 1G pages.
+ *
+ * The general pool always exists, so only a kernel pool can be created.
+ *
+ * The caller has to publish the pool in the tile, e.g. in
+ * &xe_tile.mem.kernel_vram for a kernel-only pool, before any allocation
+ * uses it.
+ *
+ * Return: the new pool, or NULL if it cannot be created.
+ */
+struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
+					 enum xe_vram_pool_type type, u64 size)
+{
+	struct xe_ttm_vram_mgr_zone *zone0 = &vram->ttm.zones[0];
+	struct xe_device *xe = vram->xe;
+	struct xe_ttm_vram_mgr_zone *zone;
+	struct xe_vram_pool *pool;
+	bool small_bar;
+
+	switch (type) {
+	case XE_VRAM_POOL_KERNEL:
+		break;
+	default:
+		xe_log_err(xe, VRAM, -EINVAL, "%s[%u]: cannot create a %s VRAM pool\n",
+			   stringify_vram_binding(vram->binding), vram->id,
+			   stringify_vram_pool_type(type));
+		return NULL;
+	}
+
+	/* Rejected by xe_ttm_vram_mgr_add_zone() as well, checked first for the math below */
+	if (!vram->ttm.num_zones || !size || size >= zone0->size)
+		return NULL;
+
+	/* On small BAR, only the general pool may cross the end of the CPU visible range */
+	small_bar = vram->io_size < vram->usable_size;
+	if (small_bar && zone0->offset + size >= vram->io_size) {
+		xe_log_err(xe, VRAM, -ENOSPC,
+			   "%s[%u]: no room for a %s VRAM pool of 0x%llx bytes in the CPU visible range\n",
+			   stringify_vram_binding(vram->binding), vram->id,
+			   stringify_vram_pool_type(type), size);
+		return NULL;
+	}
+
+	pool = vram_pool_alloc(vram, type, NULL);
+	if (!pool)
+		return NULL;
+
+	zone = xe_ttm_vram_mgr_add_zone(&vram->ttm, size, !small_bar);
+	if (!zone) {
+		drmm_kfree(&xe->drm, pool);
+		return NULL;
+	}
+	pool->zone = zone;
+
+	xe_log_info(xe, VRAM,
+		    "%s[%u]: created %s VRAM pool in zone %u: offset=0x%llx size=0x%llx\n",
+		    stringify_vram_binding(vram->binding), vram->id,
+		    stringify_vram_pool_type(type),
+		    (unsigned int)(zone - vram->ttm.zones), zone->offset, zone->size);
+
+	return pool;
+}
+
 /**
  * xe_vram_pool_place - Fill in the TTM placement of a pool
  * @pool: the VRAM pool
diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
index 904a52c54d578..1fe41d43b6995 100644
--- a/drivers/gpu/drm/xe/xe_vram.h
+++ b/drivers/gpu/drm/xe/xe_vram.h
@@ -21,6 +21,8 @@ int xe_vram_probe(struct xe_device *xe);
 struct xe_vram_region *xe_vram_region_alloc_device(struct xe_device *xe);
 struct xe_vram_region *xe_vram_region_alloc_tile(struct xe_device *xe, u8 id);
 struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vram);
+struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
+					 enum xe_vram_pool_type type, u64 size);
 int xe_vram_tile_alloc_kernel(struct xe_tile *tile);
 
 void xe_vram_pool_place(const struct xe_vram_pool *pool, struct ttm_place *place);
-- 
2.34.1

