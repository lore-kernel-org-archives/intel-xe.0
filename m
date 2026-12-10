Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EC8606A6A1
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJrmANVg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAD4C10E411;
	Thu, 10 Dec 2026 12:35:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C45310E411
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796906105; x=1828442105;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=bW8OUojRVkwcGuoBjYysGqlUYCfuj4feJvDP1oYGn24=;
 b=ZJrmANVgWMwq4689ofiI33wFRZrrQr5quKEsNXkzrwXbt/2flBDv9yrW
 CSIhFZViubC5FFal77Wjy9bxO0u8B0XIQZHyqBDe0zTFXkRjd9nVc2JYg
 ovmJSXWxt9ZZWIvTi5FmpMNBmpuKuQX+5c8+CtJjtun/1QODUUcdpWCVG
 rJ2jzCJY/9uV/Jkf6ouBG57RbY3/EtqAL2pNNlEOFr75QziVGcZvP5b6Q
 pq113VOnvS30viyiSBpHrL08kkDq0f/3tlmeGmSnUkNpSdT++jF4qMnQd
 c6wLtKxvHbYhNdS6BGNVwUPhbFIl8QBU9a59Hx75axf2kAu5mCvGsvleO A==;
X-CSE-ConnectionGUID: M8gqpouAQKOve+3rghajxQ==
X-CSE-MsgGUID: qHxLFkwpQ5CrgnKJbmxeYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6010691"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6010691"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:35:04 -0800
X-CSE-ConnectionGUID: YvUwP5l9Rhy2lJ9j+PDrSg==
X-CSE-MsgGUID: ManQ/C1CSlSppDfyISTiiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15370792"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:35:05 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:35:04 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:35:04 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.1) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:35:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UBM7rxPLmzh0feiEF0yGunGNgngE9PPAHsDsp7kIqvxOpl5o/s1/HlSixEec4OmeMSO4lVX1lzrYp3zx7qCJmtm9lP7rd2floja42X1p/dHa19s4i1bPWoyywAk+EyJ7I03QXaq9v5xfJ0wPVj3pr2QrUvYe29efAnQpwdqpIRZzhXLTHIVai8zSXx91SCV7+LC+Bf2xMjW744ArWTxTZKt4SG0OF4pbZVu5dUStI6z63SIriBUVSSpa7Xvgjps0Ebxvz6YKn9nKgs5A7iNN8r6QQ6q0Wh9A2TArxiAPxbPqK6KkFoXUoxsaTiPztbzu1K7er+TQBhPRi+v1hI721g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bW8OUojRVkwcGuoBjYysGqlUYCfuj4feJvDP1oYGn24=;
 b=fKiFVzZaTqoh5lyqbPghpQRUi/8FvFMcQZNuDA7shP2SDot1x+t6mF0sbLb69vUizpWl7FxVdVhXhO6DGI+Adgsn83VGtM9Rix4ms7AAYfgBp/XMBMuXV4FaD4Nckzb9eZxv2KPupJopdZRhha1CJKfKkSHZPUoljF/1posiV1JW8Z04bI/HUuq4IHnozna8TfXLXZJHjc/OA30fLpBxbGPDI5nnXakRPZ1OxPPBODi9A15JD2apYVGZPemignkILNLNJSTHQxHYK/2kos1MWtWh91uJsn4Lkh7v23WJqEr4JHLuZ+Tg7rdGQmdtbYFm63zxDQWFkFLIyA9Ek3eEiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by IA1PR11MB7854.namprd11.prod.outlook.com (2603:10b6:208:3f6::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:35:02 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:35:01 +0000
Message-ID: <f933cd52-8546-4ca4-9f87-4fb75579d975@intel.com>
Date: Thu, 10 Dec 2026 18:04:52 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <riana.tauro@intel.com>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <badal.nilawar@intel.com>,
 <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261210104933.2728172-4-soham.purkait@intel.com>
 <20261210104933.2728172-5-soham.purkait@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <20261210104933.2728172-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0001.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::10) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|IA1PR11MB7854:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cc1a788-8c5c-4b9a-dec0-08df56ba025a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: LlJw+ZH1Yxf8U/aJLgQkghBcKIfCkRDwa3KYpYcaQfuGnFGyQwG1CiDO5Y+CfjJaYJs2LyFj1W1vM7TFC/Mt4LbpW8zm55UxkZBmAKm+YHNbhaM4B7uswHgjl6zX5Z7MGqJRzObMjzqmvoUjEOQekHKXsJ7gUHFA6NnPWn1eTFDMNM7mPrO8PkIfDXbT2KUSniJVlrEJ9bYz4tz1VPdYfz7sdpwCCORYEnj97g8FlrViNlr8WGQG89VUPwJwgo0zNfjnjmQJJB/dm3Mwa+z9dFxPOBtEcFX0ioKhyTgJqGj8KCxKaj1ZNpZdUto8avMrSXfGUin/CwUuRVO4qCaENkEcZsB9SQWL8nzaeR3APwPwaFWWwBRBOe1AeiBOOUQfFKlJYdFllELdZsZoLNI8Jw1cVq/5xvIx/yqIHTXysFQatEs4JFjn/rrAOhCIr9aCRP06GeF9n57DQXhHheDfzoqdWc9Zi20yU1ZUZFIeZs/ISstxSK17UHyFzT1VPVYU387SVpCVW/TttPv+gdk3BIEkwNSCs9AYX1KW3O7cJ/g7LU+4CvJdzRbz/JXpLO6KCdW2dw9Zp9qGrU1eufcbbsh29aZ+xW2SqLfjkm5PD1Kp74Twide1eng5Ts/NNk2wQCtIGZV5eDzoGfZrNTpl1RpgTqEefPMAI9P7yZOG8nw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SytianpHeUZTVDBGeW9IN1RwMVh3ejlzb2pQWmt1UkJibW5lOEhEUXh3aDZZ?=
 =?utf-8?B?K3ZSdXUrZFBsWHM0OTZjTmdDYndRZ2FGaDVrMjN0V1FpUmVpZ2R4cTBTSGlF?=
 =?utf-8?B?OTFSejdnRzZCdEFWdWtRU0trMDZRQU0zZlpmT0VRNnROcmF4OWUwK1FJWFEr?=
 =?utf-8?B?dnFyb3cwT2FwUXJRTW5rOHlnVWN5Z1FhZnBGM2UrcUlnMkV2b2ZORnNzTEtv?=
 =?utf-8?B?UGtqbTdTVWNVR3J1U05VcnAvZXJUbjhFTzF2RzJKZlFveEpFWjRBQk5Cd01i?=
 =?utf-8?B?ckJmSlRhOThRWmlmNTkvNmk1MWZUbmRGZDFCeVFnd3YraTFJK0U5OWJNTEpj?=
 =?utf-8?B?dys3Z3ltR3ZJUURMVEJxYTB3a0RGT0hFUG5UblBObWpnU2Rrbk1zYXdpMG0y?=
 =?utf-8?B?N3luT1NZR3dGNSt6aFdpMDREVjQrUjM0Ymxld0VmQ3lGa3lQRkswaXBjclFQ?=
 =?utf-8?B?UzdiQU1JcWJzaTZjWXoxQXJZTmdUcUxHTVp3UGVpbmk1ekhjNWR1MVJocG5S?=
 =?utf-8?B?UFpsUWErR0g1RTM4eGFNWXZocnAwcGdadkJvcUhBNk5DUG11aWwxcGdTYzlU?=
 =?utf-8?B?TllhVHpwYzVlekd5K0lGSzRuSTJWTmRLRFhWRzBIQlBEMUZNYVZjaW9mSVV5?=
 =?utf-8?B?TllmU3J4NmdDNHQ4UTd3dmZpT1UwT3VYZXVwU3dLVkoxNnA4ZkdTc2I5QXJt?=
 =?utf-8?B?QXBYQTBRV0dVSXJjM3RSdWdwWXdIT084R3V5SU1FdDc3TWNTc2NzM05nS2E0?=
 =?utf-8?B?azNEWVdzbWk3bXhMYXZWWGFEY2QzV2svVzk0WmtXc0U5MjVuTjNJRURxZlhD?=
 =?utf-8?B?bEY5L3Q5OFpqbm05YTEyTU41U29OTnFBTWg0RTJUOGFHK0tKZU82bDl5bVJ1?=
 =?utf-8?B?Zy9HSGF3UjY4OStaamR2V0s3SlI1WHgvSHNwSGhjTmlGazJjQkNvdldxUlBX?=
 =?utf-8?B?NGFzQi9lYmhkbkdUcllPQTh1Z05VaWJub1FpL3Bwbk1jQkdIOTV2T3FFd3B1?=
 =?utf-8?B?K3lBVlkzRE1zaWlDcnZEVE5CdHFWdi8wRmk0cUJPSDhwdVFMQXFGL2tLNks1?=
 =?utf-8?B?YnBjM0lOZWVLako5RGZ3Y3ExRFNYUUxUakM0K0JjcmlGK1d1bWszalV1bGE3?=
 =?utf-8?B?QXdGakJVRXhPRk9pZjMzVFNnQytUMUNjejZFbnplRHlpTlJlcDQxdWI3QjZQ?=
 =?utf-8?B?VHdwSm5HOEx1REZnUmQyYU1rWUluN21JK1lMdnlEbkI2bmV0Y2pHWDE3WGJM?=
 =?utf-8?B?VitlSlZYbXZXV0ZUK0k0dVFVZWtaRGlYT0NWSmZUUmZGV3dKU3FVcGwxM2gv?=
 =?utf-8?B?MXBjbEU2Tkd0MkFXZy9ndm5WY0FwZVhLME5BRlViWm9aTnNDSWhRMDAvbjA4?=
 =?utf-8?B?OWdabmgraWZkMWN6czRhamh5N0RyN0dFWFovai9SWWtKQ2pQWms4OWRlTkVY?=
 =?utf-8?B?YzBYN2xHUkhtNzh3K01rTnUvZDNySUFNaStUYnk4U0wrcWlXd0FUU0xQR3pJ?=
 =?utf-8?B?VjdDb2IrSk83TWl2NmlEQUFTNGhRU080L0hGMG9tM21CQnZEN0dITHpVbUt4?=
 =?utf-8?B?MVVhSTBKdC9yWXZBZzB4Yjl1dEsvWUczZGZtcE5IWGZiRkJySVFoVDVEYlhJ?=
 =?utf-8?B?OTZtUC9sM3ByR3FZUDVyUnE5ck5TdzVHcnJNcU5OMDFBa1JreHpzc01YVUth?=
 =?utf-8?B?NVJnek1KYVhPZmhCT3lXSzY1TFV4QTREVC9GU1p6ZDJTRWhCZ3h3dlR6MVh4?=
 =?utf-8?B?ZTZEbnBlNXQza0czVmZmUkFuamJjZFR3ZUlNVWhtSFRSZzVjSnFXUU1Zd0g2?=
 =?utf-8?B?QWFHVGpVMkVwSDRNdTBXSUp5d1IwL2hvb21neWt3WW5hRFZoNnRjb3BJcWRN?=
 =?utf-8?B?YzNCOWJFYWlKZHBuWkVpRHpUSG1URThTcFRuSGlzUkFtNGwzRUZsMzhCQS9M?=
 =?utf-8?B?SE83QlVNY3RYUjREM1p4bnMxRGZRTGk1bTZKeTVIM3lFdzJpY3o4dzJkNmNV?=
 =?utf-8?B?SVdUMlR1V3RhMFp6QWdGVTdPMzh3OWZOV0thQ1k3L1BEY2lqTmNEQThJdmJa?=
 =?utf-8?B?QUpoTTUrVjZFU2JoSEtRZ0NMTVFiYVBlYmpXZXp1Q2lZd0VoM0JubkJmaTRF?=
 =?utf-8?B?K0hVYXU0STdtZ3F5aERLSFpBdDFlMkc4VWNVTDkzT3AyK2szTlZyRFpSRmNm?=
 =?utf-8?B?OXlHU2k1OXNTL3lIUlpVZDF4ZVF5T3RSR3lpL3NxeFlDZ1ZrT1Jzb2FlUVJv?=
 =?utf-8?B?cC9HWVRPRnB1TUxYN0FKU01jVEhuQ0syUGVYZ1ZiK1pxbkJSVHFqMTdMUTdZ?=
 =?utf-8?B?cGwxOWV2REw4OEt1dExjWmdNRnZ4VWRJSi9ESDBwSnVVL1ZIYVZhTm1uUXRv?=
 =?utf-8?Q?4CTNomLvri7whkso=3D?=
X-Exchange-RoutingPolicyChecked: RMNuxxRkMJ+9evZ3NEm2y6fWZG6EdvRqqvLj5yiHtkIrWFDYHerSh1Wn2Axtu2fMJJy7I7ahCOaYztXCBEXPLzEo4j+hbiyXguWAup6Ul73muz4vT84w1DysjcUZnZ/LkUtCwwzWPYwKuckfRCqcjB1ygk0lLV97RqIsg58h+bnZhXE1vAHXoCePO60hXXlFTVWWZNiH/6QDNgiMGhTuQgmbuJKliYMhw3WiQzQTvr6WfwGHKB2EPMgLEfJycs5IgBfuafSzT3pnmedjUs05uQyhj1TyQe301y/8aESsukAJfmISwEhS+ScVUWTJ1/Yg6xwEjL6/rKSORS4+J2hQ0Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cc1a788-8c5c-4b9a-dec0-08df56ba025a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:35:01.7202 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P+t9MWU3VXGhD8nw3BxJw52IXKuvFn1/brP1x5m0sqnNTmA4hrEf4nqCxaD9zEYm6M+Q7Flpz9UejDNKk2zLbfJ8nYt/GXUSlg3eXJnMHmE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7854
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 10-12-2026 04:19 pm, Soham Purkait wrote:
> When a page offline request is sent to the firmware, it response with
> INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
> any more pages.
>
> Wedge the device with an unknown recovery method in this case, as
> manual intervention is required.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Rebased.
>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
> v3:
>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 1f41481274f8..6c93b757a3c2 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>   			    "Double-bit ECC error detected at sw address 0x%llx\n",
>   			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list full.
> +		 */
> +		if (ret == -ENOSPC) {
> +			xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");

hmm, already we are Emitting CPER above right, no need to emit here,  
need to handle it properly right?

Thanks,

-/Mallesh

> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
