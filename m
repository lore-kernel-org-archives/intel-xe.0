Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11FB606A684
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 15:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H3ucGtjz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B8AC10E6A5;
	Wed, 30 Dec 2026 15:58:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E7CD10EC6E
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 15:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798646284; x=1830182284;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=stht8b/UB2R7pft0VdluRGdjYvxJ58I+vagtEHHxisM=;
 b=H3ucGtjziQ3ADaKqKGhEZOnaQy/quVbIrQQ4dJIrgGsyopNtQ//JDMsF
 E+S+ou34vpLreCUTwrFB/jJolPVamjKQvNfLE5lcsFYCBeV9rBaQYq2A4
 48x4unVcZY1GOefPs5JQFmZP7q47p/y73Kbe+CwUnkKdh3TluIA7djryY
 2GXKYoFD3pzFWI+eA40vioucwd31gmp4cZJUW63EnsbS1I11zN0PMKau/
 mdxvGCzBNWU16hdlbSNr/KEuvtslWWABeZVW5K2g5KuowUuuM/k/jB0vw
 cUQjMI2Aht+TY2UPcEMgGItzb0olZ1FmHknzOgNq4oGPqBzvlmXkpN+YV g==;
X-CSE-ConnectionGUID: FQjO58vYRSiFJxkaiUG9cw==
X-CSE-MsgGUID: QSSU897nT6WA1Ae1tL8b2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7592972"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7592972"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 07:58:03 -0800
X-CSE-ConnectionGUID: YVL+nfJ/TUySJQ5UjExYPA==
X-CSE-MsgGUID: un/AthZoTtaZ+868cA5cWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21041158"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 07:58:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 07:58:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 07:58:02 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.58) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 07:58:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c5T1Up5CLCPUYtQJyOatHXHAukr/Ck0rC+l+Auw7lM0+jlFSdukIsguIkxDd8HuOg83QA0t6Y0LoadLKdHs+p0BIm4vJGh6mGqEw8k+Wz5Y4+UL+sTVsHfSwk2EXp3sqPfW0vgsPnBBTeyaB4pF8VBDk4r7hWxId4OwLEkHWWEyGz+DSsr4BseOCP2S7qIFq9HMSoKj3JlkzhLH/dEn5MwNyUlbe4FvCgaCjchoOg9Ta4B9yYloTzZi5wkrYJ45qdSi+S5RfHlPkD8ZAmrM5Unu6jI7rwn4CoevUqwNP55hqNa8teYzDQ92V25lge1mDqgykJ6yjjyXvAVKWsRvraQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=stht8b/UB2R7pft0VdluRGdjYvxJ58I+vagtEHHxisM=;
 b=KO4qJ+XT+tunIpro/oqY/WfH9Lvqyr/nIg4zJ1ak1IFKRsr6VC4sHCFsZngkSiEFiPEo/2VvT+E6XayrSxY4P0HL0FUao3dW8wdnq+uRebU240a7sTWAAgjjXV8bQ82TXui62U2vqU1uuZ42bz0TwIs1jp9xY5SlWoelhsPKXSoAMyL8x18jtAcqeJ1j8c9SCfJttrUvFzyX54O1VfkjCLumrBQiAeBZ/HUlSCpEL0jqMMiuWe/pQU+VLKfi2EsDZvCxQdb/aLA1A/t/FIMbF+5QctXoG1Q53ui5gc3KMepwSE9Jd1xb+F5laUAnTD3eCXPFm0mZ75aHv7eiW7U4aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by PH0PR11MB5143.namprd11.prod.outlook.com
 (2603:10b6:510:3f::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 15:57:57 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 15:57:57 +0000
Message-ID: <a5827d9d-7a0b-4fe6-93fc-190633e29454@intel.com>
Date: Wed, 30 Dec 2026 21:27:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe: Don't escalate stalled jobs of low priority exec
 queues
To: Matthew Brost <matthew.brost@intel.com>,
 <niranjana.vishwanathapura@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261228100123.34103-2-himal.prasad.ghimiray@intel.com>
 <azK+ToORZnZJ8HiS@gsse-cloud1.jf.intel.com>
 <bc5a1911-817c-4ff6-b051-a2101dc564ec@intel.com>
 <azQdrUyxaZyAb8hN@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <azQdrUyxaZyAb8hN@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0090.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d4::14) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|PH0PR11MB5143:EE_
X-MS-Office365-Filtering-Correlation-Id: b79b759d-7e5d-4e7b-8d40-08df668dabea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: YrCYgEMiZVcQn4xlSomjcdtFwK7NUPa2Q0Vq/dy+wMX0DbUJtssHqFE4dh/kBbz/6CfSwTI2d7+03gp1psEDXjMoIN/ap4EkeZzAXq62uY9QYX5xHC8q3DBmMTJZGptEACr2ZOqJetNVll5CxFZ1qWqmrR+d+s5cPurh6Uq14ySOhBcZ80nD11qayNG9oIkgHQbz3Cnff3SuXqu8ujSjX+1m2ZXhwpyB6k7ejeO78p8FV7D/BBmykckDKn4s1SiLfwYS2noP59Qiv3p5Vu8ZJJWDaCb6NyT2psbMQh9ZChBhxca3xccxolOKnL3JcFy4mX4IzcsmU77Nzm+aB6whoHK9dCqSOpvGj81KCrm+T2sh6+3QUHsz8KBnw04IqGpilr2SGZ0R5sEJGpcIFVoIpUAvoSy+bBZh1NHhtrvpJhQ1vRaySK4CUIYRHwcYoFt12MGXw8h37Zzd9ncsMCAqoFIU1/Umpmupo60fS8HAW8ogiaz56MVOWf8TbcGY4G0cm3o4H+47akZPEiV1yFSfpj3s4TBIJ+deQKYTI11klwL5W84OWP8g6dDiqtTdrhGOah1uZx7cfNf+JQkmWcOwP/AacLnAGfGrB1BLQnsvuxs2eD7sDCRIAtVBbdMAaDaQwn+lJClTihlPKLT3A9KV2GQtsy/YBngvdBYPZIpqr2Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGdrWWROQXNiQzNBUWZvSlBRTndvbzQzWU56SFZoTGNta1hFdk1IOU5uV2ln?=
 =?utf-8?B?b0lkTzZqdmZHYmFrODV5NlpaR2YrbTh4eGpCdjd2UGE2Q085d0kvUEpvcEd2?=
 =?utf-8?B?TVBENHFvalMwN1EreW5HTHhqV3dmcWg3YjBIQnBYSDI5VG1sUUZqZHdDakJi?=
 =?utf-8?B?SkVxUGl1Vy84RzFEU2d4Z0tGSnc5dkxEaTJ3MlZubXlvMThJdWFyZHZxSm42?=
 =?utf-8?B?T3RpNDZzWEJyd3haVnZMRUFQRGRzVnF0WVIvRktBNThRL25sckxONkl5bG5I?=
 =?utf-8?B?bEU1bmcvUEM4c3oycG96VlhjV0g2YkFUN3FjZzZBNXpFOTdRaGkyLzFtbDIx?=
 =?utf-8?B?eitsQmNmbysrWUJSbC9vdU9udjZKeDJjOHZRWlY2aUM1a3lDMGhrM01oTGpJ?=
 =?utf-8?B?cmh5Y0x4L0JaYTVqdUVSSXhaUzlleEx0V2pqeFREWmxHQmZCWkZjbXJoVUJT?=
 =?utf-8?B?OEwvSHkxY1hQWUJxMUpVTDdNM3VzVkh1QlRvTGhVaVNuSEl1VytJUlZlOGo3?=
 =?utf-8?B?M0VXVGVUV2ZrNDFKdTduaEpxVktMU1BnTDNFVm9zL1RMME9yUHZGbUR5bFNJ?=
 =?utf-8?B?NG5rdXR4V24vY1YzL1RhU0JKOWhkRWx2K2QrRXNwQVpKaVo3V1BtM3lEV0M5?=
 =?utf-8?B?YVU5cURRSU1JNG8vRngzeWxsNlRYcE1XUWFwTkJVbUJiSUpVa0JidXdnQTV0?=
 =?utf-8?B?T3ZsRHpGMDEveDZQVmxKb3hLMlc0RHYrYkxoUDJGUmVPbExodTltT0pBSXc5?=
 =?utf-8?B?R2FTUlJEUVhyN1JhVkx6cjNiNXNpT3Y3RGV0bkxlRWF2R2hkNERUMXU4SmJu?=
 =?utf-8?B?WWpxZ2d4eDdoU25xQm1OK1ZaWnVqUlpnMWVwRUcvY2NSMDlXeG5ScGJibHBs?=
 =?utf-8?B?cXpvdVN0TEQ1aTBvcVUzWEtoTEVzbUQxZVRZYzBPQ3V2WU5QeCtaNWI0M05l?=
 =?utf-8?B?NVNrY1c1dkhJdGx0ODdBWEhEY1ROL1FNTmRqQUFiYmE5THMrOW16WVJuQkJN?=
 =?utf-8?B?VkdOc29ObjVqRmU1RFVVME41cy9RblFRYnlKL3cxOFp2cXM2enF3MFVYTW13?=
 =?utf-8?B?ZWoyNzFNcll3S2dCTitWUXRCKzdLWm8zZ050N21QelBLT3QvTFhVZnExeUlo?=
 =?utf-8?B?OEZYVm1yLys4RW5CMGYrSGsrTHA4NnRTa0pLMG9FOVh5YTZXaFpXcm5kbktP?=
 =?utf-8?B?cm5lSUNWalJDalNvb3c4ckgvN3VRM1FvNG1TZDlocmNmejhnME1kSDlsSUM0?=
 =?utf-8?B?Z3pJazVKNUc3OXFZYXNSeHNsYXB0SUVReExsNUxzSFo2Wk5jRzYxWW5DMVlI?=
 =?utf-8?B?K3VXdTJreEVPVTZYWnZhZyt3MVlxdCtUVGZ1WjhvV3R1S0tQeXAxNUdQU1pN?=
 =?utf-8?B?V3UzMjNaZmdERE5TNUFxVUpZaXZCNWhGaHl4MXVwWmpHWFZVVitETXhHRzQz?=
 =?utf-8?B?dWx4YnJiNVR1SlR3QW84UHNZTDZFclF2M1NFVWVzaGdSbi9LVGNlUXNrU1Iw?=
 =?utf-8?B?MXZJOVZHVVZZQ3kwQjZoZDFHK29SV0lMMVYvbk03NDM1cHJqeXUxSEN3ZmRQ?=
 =?utf-8?B?MkoxR1BrS0ZtNXNrd0pTczF6OTR5WTY0OSsvUzBGWG9zZEd4cDh6VUVyVGZ1?=
 =?utf-8?B?QTNNVitINGd5MXJ0N3N4NVhLdW91dDVqMWd4SUFEbnNIV0R0bFEwUUxPR2Rn?=
 =?utf-8?B?L3BkanVaREx0VlV3K01rSVp3QWdudnRWck5xUVMxc1BUQjBGVkgzQ0lUK2xs?=
 =?utf-8?B?a0NBeDJrQ2tYVG9Wei9WQ3JDeVJzRnpNcnoxalVuRTZIdDhhUWxYazMvRjF6?=
 =?utf-8?B?UHNmVXJkZnA2K2FacWpaNldtelJxVTJHNWc3S0NVQmFhS1RGSDJkZDVDMndJ?=
 =?utf-8?B?R1loNzg4akt0MFRIN3BkRzJUMGkwVFBaV1ZRR2NEWlRqZWpPaUU0a3BoRzBo?=
 =?utf-8?B?c1FtNDdYWnp6Z1NQN3NqQlhOVDhBQ3NEQTYwdnNOZFpOVEZWemRuQ096SmdR?=
 =?utf-8?B?c1VDQXhnVDY3OTBNR0VmTHFCQS81VnN1YXIvVk5NTzJ1T2VBemxnWG0yOXMw?=
 =?utf-8?B?djVydTFBdFFKMGRRaSt2cjZWaGllakpCMVJ0U2Faem9UOFNNc0IwYWppOUR3?=
 =?utf-8?B?dERhajRQdnZXM1VHTzdUWG1EUG0ySVh4Z0kxS1YrR056UVpBb2xyL1QrTEJM?=
 =?utf-8?B?SDkrMEpVK3JtcFFyQlI2NGNRWjFVbWlmcTFrbmpIY1RDY2haRll5Z0xBK3VC?=
 =?utf-8?B?LzFlcEdvL0VWYm5GMXNoaTRqcmlDUjhPNkhlM05UQk1CM3pWWGJ6WkorazlH?=
 =?utf-8?B?cWtQcGJzQkszMWpDMmJxdDE4emFmd1JDaTNMUGE5Z2c3RUw3bUxpa3hoa3pX?=
 =?utf-8?Q?5ssTz8l064fjSkdA=3D?=
X-Exchange-RoutingPolicyChecked: ncZLrKTqvlP1zvsP/LBlmosNlql7EPnuEhxMPGWksEHLU0lnIU2MGpguvrqNXstU1Tnng60tHBOEkmNtGwFJPydwjBcgsuK5wx/C+U9010L2nC+f/HMhZt2VrJ/FibRTHhapzuZeoy3fASasmD3kR/vgAcpcy4NqgMwFktPKmwvcjaM4VIsxR2x3pjjAf5wwIlnUwIuNZ7DYqENxnV6wAJiJ18J4cQ+BajnjXKkWCGSoAK83mMHYi8xl73Hq/3QKUZ1WPBUkiuGrK6zDPdl2vEBNzyTsnwBUF5cGw/DfIrygSzxqGBqO17KGTqDcHg0XHUgO2tNpzuNFFgCEnWEFdw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b79b759d-7e5d-4e7b-8d40-08df668dabea
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 15:57:57.2020 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qUx0nPOSuNDZ4YR3Fz2dwbvXf806xxHOuO/XBWaJuluYnZZedh1q/5p+2P9pE8g9WjjNf2nC1zI2JtLcICHHoHORrZO1TD4c6PjxIBejJDw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5143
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



On 30-12-2026 02:23, Matthew Brost wrote:
> On Tue, Dec 29, 2026 at 03:41:32PM +0530, Himal prasad Ghimiray wrote:
>>
>> On 29-12-2026 01:23, Matthew Brost wrote:
>>> On Mon, Dec 28, 2026 at 03:31:24PM +0530, Himal Prasad Ghimiray wrote:
>>>> XE_EXEC_QUEUE_PRIORITY_LOW maps to GUC_CLIENT_PRIORITY_NORMAL, below the
>>>> KMD_NORMAL priority of default exec queues. GuC schedules by strict
>>>> priority, so normal or high priority queues, e.g. compositors, fully
>>>> using the engines may legitimately keep a low priority job off the
>>>> engine for an unbounded time, well past the preempt timeout based
>>>> hold-off bound. Its TDR then sees the job as not started or its
>>>> timestamp stuck and escalates to a GT reset, killing healthy queues.
>>>>
>>>> As an interim workaround, keep rearming the TDR of a low priority queue
>>>> while its job makes no progress. A job that runs is still bounded by the
>>>> job timeout, and a dead GuC is still caught by the TDR of other queues
>>>> and the H2G/G2H response timeouts.
>>>>
>>>> A robust replacement requires GuC to report whether a waiting context is
>>>> legitimately blocked, tracked separately.
>>>>
>>> I thought of a another interim W/A that makes all of this work better.
>>>
>>> It can built on top your other series and we can drop this one.
>>>
>>> - Anytime job hasn't start or timestamp is wedged at a value, toggle the
>>>   scheduling on the context via a H2G.
>>>
>>> I think it responds (i.e., we a G2H), we can infer that GuC scheduling
>>> is healthy and we allow the job to keep on running without escalating to
>>> a GT reset.
>>>
>>> What do you think?
>>>
>>> Matt
>> Sounds good, I'll drop this patch. I'll keep the preemption hold-off first,
>> then on
>> each TDR toggle scheduling and rearm if GuC acks. A missing ack already ends
>> in a GT reset.
>>
> Yes, exactly if schedule toggle doesn't respond we'd then do a GT reset
> as likely means the GuC / HW is toast. 
>
>> Not sure about multi-queue though. Toggling a secondary never reaches GuC,
>> and toggling the primary kicks the whole group off the engine. A job can
>> also just be waiting on other queues inside a running group. Maybe rearm
>> while the group timestamp moves and only toggle when the group is off the
>> engine? Or use a no-op CGP_SYNC as the probe? Any preference here ?
>>
> I'm not sure about multi-queue either. Niranjana would be the expert
> here, but yes, I think the entire group will be removed from the
> hardware, which isn't ideal, though I do think it's functional. If we
> had some global timestamp (unsure if we do), we could sample it and
> elide the toggle if it's making forward progress.
>
>> Also, does the toggle push the context to the back of GuC's runlist?
>>
> Yes, by default, with a value of 0x1 in DW2 of H2G (see
> MAKE_SCHED_CONTEXT_ACTION), but a value of 0x2 will put it at the front
> of the runlist (see GUC_CTX_RUNNABLE_STATE_RUNNABLE_TRY_RUN_NEXT in the
> GuC spec). So maybe we should use a value of 0x2 on re-enable?
>
> Matt

Thanks, it makes sense. I'll use 0x2 on the re-enable, and handle a 0x2
echoed back in
SCHED_DONE just in case.

For multi-queue, the group context timestamp in the primary LRC ticks
whenever any queue of the group is on the engine. I sample that and skip the
toggle while it's moving, so the primary only gets toggled when the group is
off the engine. Will CC Niranjana for the multi-queue patch.


>
>> Himal
>>
>>>> Suggested-by: Matthew Brost <matthew.brost@intel.com>
>>>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>>>> ---
>>>>  drivers/gpu/drm/xe/xe_guc_submit.c | 5 +++++
>>>>  1 file changed, 5 insertions(+)
>>>>
>>>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>>>> index 2d4134a2c4e0..13edad9ff28d 100644
>>>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>>>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
>>>> @@ -1489,12 +1489,17 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
>>>>  static bool job_held_off_by_preemption(struct xe_exec_queue *q,
>>>>  				       struct xe_sched_job *job, u32 timeout_ms)
>>>>  {
>>>> +	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
>>>>  	ktime_t now = ktime_get();
>>>>  
>>>>  	/* A zero job timeout would rearm the TDR back to back */
>>>>  	if (!timeout_ms)
>>>>  		return false;
>>>>  
>>>> +	/* FIXME: Higher priority queues may starve a low priority one indefinitely */
>>>> +	if (READ_ONCE(primary->sched_props.priority) == XE_EXEC_QUEUE_PRIORITY_LOW)
>>>> +		return true;
>>>> +
>>>>  	/* The job had already waited timeout_ms when its TDR first fired */
>>>>  	if (!job->held_off_since)
>>>>  		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
>>>> -- 
>>>> 2.43.0
>>>>

