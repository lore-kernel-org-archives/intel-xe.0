Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41875606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 09:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kulwG6XO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF8C110E950;
	Tue, 22 Dec 2026 09:19:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C9A910EAF7
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 09:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797931182; x=1829467182;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=YCIFucyYsy/ilC3VctzFhjHq+xBQj5pxbHpYVUWEMHM=;
 b=kulwG6XO3poG3lVUqh1MI0b7xIdPWqOhNWPM65D3FC5f9MG3f7GKvXFk
 vDS+rst5Q0CUmyd07H1SW+DQxORyvJX1iqxC/KmozENObcefAYOAb5rp6
 FpG8GZw0ESg8ALmVJi3t8nt8OQ/ZIFCogEF3G1fKFvkZg1CNHBlzbjBIR
 YeK/6MUrjsvrcEozspP9AOZy/fQmBi9L0GJ05JT0O9wKdUBEUyt82D+0N
 8J5wwcmC4LFQN6IB1YnpLTM9eu+7PYXofVnLLfO0l8QV2Ac0CNWWT6070
 +Z6bBHoGKUpjROFGj8h+mUmGTtPqJ8yw6ZAeZr4JzTBRK8XpoXVOkKfhJ g==;
X-CSE-ConnectionGUID: Qah5Jg5JSnKIxJZoTnD4pQ==
X-CSE-MsgGUID: Z9wDeaq2SJiqFALIOHCf+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6919476"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6919476"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:19:39 -0800
X-CSE-ConnectionGUID: /f4TmeBgQwCpDAM64pkwhg==
X-CSE-MsgGUID: kgdgiVNzTrOxaHvxh/4AAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18929703"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:19:37 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:19:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:19:36 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.4) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:19:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uBZsHyZweopFxoTkpRzIe8HNHSBq9oFvugf+puWdAqwyemA0Qjcc9ZEhhPYtL6c0ueMroh6tT44qd+WHC5yA41YL8TcdiwZm+Lj7xEqxFrvnhbEmXs0mujpwfdug6kApAfmOIUPiWKSm09xVxP0UYX4WFkxuKOhQNdGt6u9o6/HURQ+kv6mHLoDUjF1/ue4ZLIVzBqSWYAtQCJqww54KZNDvssdzWLg08RNbXJj7g/BRznCRrOz9yR4grEgUBA11hzFPy/hhnCCPWkPKN+euZU5eLzcZt8PJOIF6L2/FZdUoNYkMraETztDw6PEmTrCh4BxPBMI359bTGVRXEVcCwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YCIFucyYsy/ilC3VctzFhjHq+xBQj5pxbHpYVUWEMHM=;
 b=eMuteQYU2jOcHCbocIP1H+CtgmDrNa+rMAkj691c0q2QF4+USAukYBRXam4Ta8o+DnWSpo+N+Q4t5csY3j2XIgtRSvTJtiNcpcDJp6xKd3Rd0e/Emxu4lLpVmBW45PQNV/Pdte4mnmrqY0gvxipLc6Gp78LR5p0kk3HKQs5N6bapL4R+BPZHATqOq46dcZWmWcsJ4WyNmCDkDoMuRRXJ1SqIDZ/eCMUKNJqzUZd5E2F6twY2cLZwMgHPQD7FvSfmO4/LN5xzzro+5YnFX6xTWSxktyHcpNxAA02mi5HdLsv7lDHCmZfvFOp731X5yGf5c0hAXK8QmKpemdZmkAgXIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:19:26 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:19:26 +0000
Message-ID: <db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com>
Date: Tue, 22 Dec 2026 14:49:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/vram: Use drm_info for VRAM information
To: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <aravind.iddamsetty@linux.intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
References: <20261222005110.2630921-2-mallesh.koujalagi@intel.com>
 <7880156c-ed5d-4077-bd36-57359a6bf5b3@intel.com>
 <ea1a13be-52ee-4942-963d-7f804c532dae@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <ea1a13be-52ee-4942-963d-7f804c532dae@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0096.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::8) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|IA0PR11MB8380:EE_
X-MS-Office365-Filtering-Correlation-Id: 859848d2-c4c4-4c17-4334-08df600cac80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261026121527099003|261021123027099003|261022075727099003|261022113327099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: l0Cfq9U5rLYuR7BcVO4HYSRGyNQDM8PwvQzf4YRjA1TIaF0Vwjn+dZD8WZcM3dJyOuqMHvSDX3XB9gAYi9z8O41ZpPJ1XFcdJKjw6d/ZEAj1YNP5YKipqEILksfDSfdbpd0O3faynUMvkGt2djwXXgEq8VM7IMnJHnVpWMwsCfoB2/sSYU2KF2nDQCoAbXGd2BxRGTSMRfULrD1KJ357kG9HD5mR9wKwqmoB/psE7JlVOKlMHvOPIeX4XxoMKbC7DRDplp9j9q3MVAZZJMaqrqKA5Ki7BQZxIM7Ti934Xa5VMPnHByFzZD96r+aKX820M4CAf9KjhcE9uq/FUbJTI4ilTWK3IIfAW3KvZWwaEMNWKnjZCLi/qsI34HiNjb5EUJ2PysaynCoRJoQXcdpWUiEC0L8vGQGW1Ej1mnpxZI5i6FVqoUOcM4e/DkcrW0avT5sNxrGg3EyN9AFCDIN2GOo00xzxpfmJ7vOgDIgCDcO/pET7w8yoMP1b0wq6TJ+pLdJ/NVCPUYA6RS5iShSAz60vQBehlSqyUPSvRYYVYVRGA465lTLSzxJRZVcFSCSnQEnAy1hCdZjENumyO/CBSuVxf+v5P2PnMbjPJsdDW4ty+aOddUMgjFHBgZOzFV9TaWFLQJok1hTMzBlUBGG+RzpqU2Hin98FjdM9D3XJTFI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022113327099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a3E2Ykx6K1FSU0tQWGhCSXFSZmQ3dDEwMThhR0ZkR3pKV1cxMDh2MzFLcHZ1?=
 =?utf-8?B?VGJwNnZnSW13c2ZicTN1YTZWOFRkZHl0SmtKaHRtRVZzNXBFUjc2TFhHREox?=
 =?utf-8?B?bWcySEdiK3NsUUF0bmNRcXU0SXBWUVd1N2d0UW5sSjBveGxQKzRCVDhoRzdv?=
 =?utf-8?B?RWc2TTdiNEg5OUNTZ3dyU1E1c3J2ekxxdll4WVFJT3YzQ3Z2NTA3OXRJcEtE?=
 =?utf-8?B?aWZTcUdrN3IycHFjSjFUdy9hL1ViQ0dYWmd6Y2RnN0M1aTl2eldaY2J4d2xt?=
 =?utf-8?B?Ris5VHQ3Ymx5RUxPaFpjdzBDRmxKREZhbWpTSmtzT25HdkhPdGZWTitPUUdr?=
 =?utf-8?B?VlM5KzMxdDJlc0xXUGh5MFEwS2JXNXQ1NVZzNm5YbGpzSWNMUEQ1R1JyYjBT?=
 =?utf-8?B?MVR0RysrS3ZBQ2U3QkJsMENUdGwwSzF4U2t5SEQ5UWt5OFRDMDM0OTVpdGIx?=
 =?utf-8?B?cXhUQllURkk5VmNVaGt2Um1RbGV5L3RSMVRtTE01Qm1JNWhvMmNORmE2dEhz?=
 =?utf-8?B?bWpxUlZXRFg2QlE1SGlFNDFGejlrdUlGeGdOaURROEJSMDB1UW5wdko0Wkxs?=
 =?utf-8?B?OTFTREV0Y0RkK2t6Q3FIdjRWTVg4QXY4TTBDV0dEQmtnTEhkVTJZb1k3Mmtq?=
 =?utf-8?B?K0tFeGhvenFyT2d6dzZxL0NHeFlzTFd2Y1RudEp1UEQrOCtKY3BoVFFZc21B?=
 =?utf-8?B?L1pyT0Z1RzJwWjJrOEo3Y2Y0MTdoNWRoeWdoemRWSmhnOVZkTGE5WVZrM1pM?=
 =?utf-8?B?Sm5BaUQ0Y0ZDK2wra1ZCZDd2S1krN3ZRV0dVZXlEY3FZV0lXd2hUUmVpNzJy?=
 =?utf-8?B?Mk8xRStuMmcxWEIzc254c1RiN09YYU5TekI1WWhHaFh2b3drSG5DWmdYaWVG?=
 =?utf-8?B?MGtheHhhRk5GL0w2ekdsOWMyNytvckhTM3NDSDZZQzFMMWtUVVBKcDI0Z3Jt?=
 =?utf-8?B?WS9tTVdJaWRIWmxid0JqUWVEdTYrbGFFMFVudDZhUzdjaVY2bHU0d2t6dys1?=
 =?utf-8?B?Qm5YaG53ZTVxTzJHd2oxenkxL0Y4NGFhMmNnL1NsSlJROUdkRGY4TUZ5djh0?=
 =?utf-8?B?RzVjc21HM3J0cmtTby9BNmtieHhqWXcySFhrbXhXNndHeVlrWktpcU95eGhI?=
 =?utf-8?B?SE5TRlB0Z2NEeW8vRElDTnBKV2VBR2tYNWZHcnplRjIxMytFdUd5TTR0TXho?=
 =?utf-8?B?ZTNrUkNTd2xuWnJzZWVqcWpDcWpTckFVZkhaSmNMMytpZG1zRHZwTGc3b05W?=
 =?utf-8?B?T1FVV0phai84cU5YeU5JMktuTEdqYmd5cHRodHFiMldJb3JnMllDOGhRWCtr?=
 =?utf-8?B?VWlDYmMydllqUmN1K3FZZkszWDczVzRhWFM4OW5ZODZpbWlST0poLzduYUtV?=
 =?utf-8?B?Z2dsL1RydmptL1FTRGZzR2pjUGdFazB0NkZpSkphWGJjM0V4SGwwRUlhQWxP?=
 =?utf-8?B?NEp3Z3l4ZUQrK2hNWWZ5aHp2aEtMK0UyTDBkZXE4MGpySkJKR2pDRWRXVUJM?=
 =?utf-8?B?YW93NDd4eGFvNGtCbGREQmV5aFhZSlp2SlNoNFIvRXM0VFNoVWZzTE1UM0xm?=
 =?utf-8?B?MUhxQk5GTG5pcUpYWldGMHQ0emlscksycUNrZ05iVk9HY3lhdW5Idzg0QTVG?=
 =?utf-8?B?bEt4N2UrSGxqdzl5TzBxWHlScW14Z3lOVzY0Y2Y2ZFZZVUVjWTEwbWg1ZDh6?=
 =?utf-8?B?a0czbzRsK3dpU2FaZEQ5VUhkUXBnTHBKczNycytZR0ZMdGRDc0tFbW0rOUtY?=
 =?utf-8?B?ZmpmUm9ISDh5Zy9kTk8yZ2daWUZCVXZZZXlYNHQybXdxcysydndkUFpIMEgy?=
 =?utf-8?B?bC9BSTNyMkR2eURXNysxNkMwUmFYVitRL2pXM2w3cWdEZlJ3dWVhV3J1Q0JB?=
 =?utf-8?B?TDhmOGk5dlp2RStVYXY3WkxWTGVMYmkvd0c5MlFxQUdscDlJYUNHeVkzTXFQ?=
 =?utf-8?B?U29rN0pEbGd0cCs0bEFMZ1FYRDhlOXZheUNaamhuMVlldHV6cnI5eWZpRFNK?=
 =?utf-8?B?SXpER1A5VmxRNW9sNE5FNjQrdGp5RVhXQ2hTZDFWd3RUVENidmV6ZERBRnI1?=
 =?utf-8?B?THI3YUdXVkhMNjJVNEFKdFR3VlhDNzhzOGw3TC9vOUFSVFJ1K0RST0dsQ1dI?=
 =?utf-8?B?VUVtei94Y2I0eUswT0FMQ1BXNjMxdS9TV2lkdnF3cnVnOFYvb3pGMkprYUJU?=
 =?utf-8?B?MG4velUreE5DT2pSTjFkakxzTHZGTm04WWhFclRRT0hnREt1bTd2R1JpSVhq?=
 =?utf-8?B?NU9yb1M2K0xzOUlRUVVIZTdZTFZQSHVOVnR4Y0FTY1FCWkpzZ2NrS0V2cFE5?=
 =?utf-8?B?NGlDV3k1UTB2SHdkSHBqdmVEcUNvVW9OS3VpdVFGbXI3NTl1akpZdz09?=
X-Exchange-RoutingPolicyChecked: njV/PINeTolPmRE+DXly+ZrrqZekV4SuRFERle+jpm+ZZnzu+q91M0XG8x/3Uhg/AyKP4DfjTedPVak7GgE9jWvn209iYmOkcLIqeZTWu/hkGPFxx62VHc21DvmJkt5yUU7Wmsl7WxZkfthyb7GnK14UD4i4zCm8A8NMMXEzHcWMJ1aNqThGfjfXfv68AAGvBaZ1pACO6f+jyCDatER3OW6Mw3Zrh7uknQJVFx2zH4a3iWf9Dit2sVlSoQ/bRGm9o/6J/zac2B2meRyhuDIgq/nbTwndZoPnub5K6Pd4VLXqO2Q+334ByneJS5c7cDim+CSTrNz2E2S0r5nArbZXkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 859848d2-c4c4-4c17-4334-08df600cac80
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:19:26.3273 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ON4M5DO2Nw4jvuq5XlJcyt7diIRHucN9D2tV4F2EwOBqh28JtVoLMpqBA/V+CtyFghcs37z3eWkwZAXtC2rUig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8380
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 22-12-2026 14:34, Mallesh, Koujalagi wrote:
>
> On 22-12-2026 12:05 pm, Tauro, Riana wrote:
>>
>> On 22-12-2026 06:21, Mallesh Koujalagi wrote:
>>> VRAM size and range messages describe the device configuration,
>>> not errors. Use drm_info() to avoid reporting them with a SIGID.
>>>
>>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>>> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>>> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using 
>>> structured xe_log API")
>>> Reviewed-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>>> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>> ---
>>> v2:
>>> - Add fix tag. (Riana)
>>>
>>> v3:
>>> - Use "VRAM:" prefix in format string. (Sashiko)
>>> ---
>>>   drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
>>>   1 file changed, 14 insertions(+), 13 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_vram.c 
>>> b/drivers/gpu/drm/xe/xe_vram.c
>>> index 946970236208..986bad58c5ae 100644
>>> --- a/drivers/gpu/drm/xe/xe_vram.c
>>> +++ b/drivers/gpu/drm/xe/xe_vram.c
>>> @@ -229,15 +229,17 @@ struct xe_vram_region 
>>> *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>>>     static void print_vram_region_info(struct xe_device *xe, struct 
>>> xe_vram_region *vram)
>>>   {
>>> +    struct drm_device *drm = &xe->drm;
>>> +
>>>       if (vram->io_size < vram->usable_size)
>>> -        xe_log_info(xe, VRAM, "Small BAR device\n");
>>> -
>>> -    xe_log_info(xe, VRAM,
>>> -            "[%u]: Actual physical size %pa, usable size exclude 
>>> stolen %pa, CPU accessible size %pa\n",
>>> -            vram->id, &vram->actual_physical_size, 
>>> &vram->usable_size, &vram->io_size);
>>> -    xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: 
>>> [%pa-%llx]\n",
>>> -            vram->id, &vram->dpa_base, vram->dpa_base + 
>>> (u64)vram->actual_physical_size,
>>> -            &vram->io_start, vram->io_start + (u64)vram->io_size);
>>> +        drm_info(drm, "VRAM: Small BAR device\n");
>>
>> Not all Sashiko comments need to be fixed if they are not revelant
> Agreed! however some of comments provided by Sashiko's are more 
> relevant, based on how you look into right?

Agreed, the exact prefix is up to the author, but please use one format 
consistently.
This patch currently uses VRAM:, VRAM:[id]: and VISIBLE VRAM:
Reviewing the patch, I realized the Sashiko comment was only about 
adding a prefix to the index, as
it was before commit 95ef64e67a23 (“drm/xe/vram: Report VRAM errors 
using structured xe_log API”).
If you intend to change the prefix format throughout the file, please 
send that as a separate patch and keep the format consistent.


>> Is the prefix necessary? Do all the info/debug logs follow the same 
>> pattern in xe
>
> I'll remove VRAM: prefix tag, however I can see prefix tag in drm_info 
> in xe driver as well, case by case:
>
> for example:
>
> 503:            drm_info(&xe->drm, "Tile %d: Running VRAM 
> memtest...\n", id);
> 647:            drm_info(&xe->drm, "Tile %d: VRAM memtest 
> completed.\n", id);
>
> :
>
> 905:            drm_info(&xe->drm, "tile_count: %d, reduced_tile_count 
> %d\n",
>
>>
>>> +
>>> +    drm_info(drm,
>>> +         "VRAM: [%u]: Actual physical size %pa, usable size exclude 
>>> stolen %pa, CPU accessible size %pa\n",
>>> +         vram->id, &vram->actual_physical_size, &vram->usable_size, 
>>> &vram->io_size);
>>> +    drm_info(drm, "VRAM: [%u]: DPA range: [%pa-%llx], io range: 
>>> [%pa-%llx]\n",
>>> +         vram->id, &vram->dpa_base, vram->dpa_base + 
>>> (u64)vram->actual_physical_size,
>>> +         &vram->io_start, vram->io_start + (u64)vram->io_size);
>>>   }
>>
>> Can you please restore it to the changes before this commit
>>
>> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using 
>> structured xe_log API")
>
> Hmm, Ok, however that fixes changes is having VRAM: prefix tag in 
> drm_info, like
>
> 1. drm_info(&xe->drm, "VRAM: %pa is larger...
>
> 2. drm_info(&xe->drm, "VISIBLE VRAM: %pa ...
>
>>
>>
>> -       drm_info(drm,
>> -                "VRAM[%u]: Actual physical size %pa, usable size 
>> exclude stolen %pa, CPU accessible size %pa\n",
>> -                vram->id, &vram->actual_physical_size, 
>> &vram->usable_size, &vram->io_size);
>> -       drm_info(drm, "VRAM[%u]: DPA range: [%pa-%llx], io range: 
>> [%pa-%llx]\n",
>> -                vram->id, &vram->dpa_base, vram->dpa_base + 
>> (u64)vram->actual_physical_size,
>>
>> The previous logs had VRAM[id]: which was more accurate than VRAM: [1]:
>
> IMO, it's varies person to person, anyhow I will change to VRAM[id].
>
> +       drm_info(drm, "VRAM[%u]: DPA range: blabla..

vram:[id] reads a bit awkward to me. But upto you.
As mentioned above, sashiko comment was regarding this
Any broader log-format changes would be better handled in a separate patch.

>
>>
>>>     static int vram_region_init(struct xe_device *xe, struct 
>>> xe_vram_region *vram,
>>> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>>>       err = determine_lmem_bar_size(xe, &lmem_bar);
>>>       if (err)
>>>           return err;
>>> -    xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
>>> -            &lmem_bar.io_start, (u64)lmem_bar.io_size);
>>> +    drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
>>> +         &lmem_bar.io_start, (u64)lmem_bar.io_size);
>>
>> not consistent with
>> drm_info(drm, "VRAM: Small BAR device\n");
>
> hmm, will change it as:
>
> +               drm_info(drm, "Small BAR device\n");
>
>>
>>>         remain_io_size = lmem_bar.io_size;
>>>   @@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device *xe)
>>>               return err;
>>>             if (total_size > lmem_bar.io_size) {
>>> -            xe_log_info(xe, VRAM,
>>> -                    "Total size %#llx is larger than resource 
>>> %#llx\n",
>>> -                    total_size, (u64)lmem_bar.io_size);
>>> +            drm_info(&xe->drm, "VRAM: Total size %#llx is larger 
>>> than resource %#llx\n",
>>> +                 total_size, (u64)lmem_bar.io_size);
>>>           }
>>>             remain_io_size -= min_t(u64, 
>>> tile->mem.vram->actual_physical_size, remain_io_size);
