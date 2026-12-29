Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A9A606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 10:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qxr9B07n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE7AF10E11F;
	Tue, 29 Dec 2026 10:12:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 466FB10E11F
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 10:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798539121; x=1830075121;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=17M+NmYqTI9Ub/hjZbxWM31AFWb2xmWWFWnzgwcuUPY=;
 b=Qxr9B07nUpd2VhklbV7nGKQavkcj6bnIo7xWjDp5mzSYew/IA5dl8wb9
 wP3q0p8+lYjqWTbrwCLVg5qGAZHQkJs2+wqaXcCsD9UBw5hJdWsrM9XN6
 SgdzAn2ctG1wIFNGiKVAdPzBpOkaPj/0QOQky/T7ajoVHQQhqW5esg3Uv
 XU0AgyIY2nKrIQj7FbqtaSJl0YDrzPo8NEAK5e8LmpFxHVGivXxzpLcbH
 mIvBjvBgjE9hR9Rm/FIigC5AFlJTVEvd5ZFNHTzKu5oDLkD+lA9oY2S07
 kJU9H1nOR4P19yHznQZrEIWa80KD+4rZ/rcg1VKNAyQCCMFkcV04bqzMw g==;
X-CSE-ConnectionGUID: l1vWBwx3QsS0x0n1wc2Alg==
X-CSE-MsgGUID: EDz0X8MST+CWdLuF8bT6IA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7407984"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7407984"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:12:00 -0800
X-CSE-ConnectionGUID: aCj17bIxSZ2qIYkr+PH5RA==
X-CSE-MsgGUID: PA9XY7eYQnylsag1d5vADA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20109720"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:12:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 02:11:59 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 02:11:59 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.2) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 02:11:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XV+0sBynBZV5KcLfgZF73NMoEEJakbuw5fmfIT8mQBKPityBsklR1TLULOtqINA4Xn7Z8scFFvlIZQU4wbGoDmb1cGMMnzagUUGznGIGmr/E+rAbOwajjHnn7JMMTr+5hSw/y2pOwwbvgUGtG2c53xs+cohuFZaXxwoMnE3+sjheXBqJ/v1ReE3Tx0KVk0d+sdtyKq+9Nn0VEK9bNqprZjq5FNeKjaLVdwVl5WWTQXqTcwqFSprzb9RHoprYsBgG60gXlOFv/IoPDAnYEl+vtd2QxHjW1rc5uvmAsAoJLmjKxxPW/kS19bsuiP0l9C5DDrQRoWB+Utsv0MlY1mos2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=17M+NmYqTI9Ub/hjZbxWM31AFWb2xmWWFWnzgwcuUPY=;
 b=bRnl21C/EEAn/WE9qHbZJfpEll7iKp0UJ2CIZiJBSJmrGlcwqfdhESQn48pNG13AF/Jogh59RNX2JMPQSjrN0SKGv/of4hqOJQfCmUdYFe/H8fmTKQN4nAqhwOVcx4a4iGSgD7ZBBoGnmW/CyBQ42U287a/R+y59IpeZMz7gJiyfAQEYpKNwUdFszb0SWLg7ncFe7MYNQMq7MdKSooJwUvunX1IC2Tgx9BL1O8SqQSvdQtXEJNW9nPXiXfLNsQ+8mCgN0b25Wb81XToVu49H5suC4D634orZAbeBmZqxabDViVuLlEIe+PfEzPCFVTzsT5rtVa2RRtb6GS2Kc73cVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by CY8PR11MB7172.namprd11.prod.outlook.com
 (2603:10b6:930:93::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 10:11:38 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 10:11:38 +0000
Message-ID: <bc5a1911-817c-4ff6-b051-a2101dc564ec@intel.com>
Date: Tue, 29 Dec 2026 15:41:32 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe: Don't escalate stalled jobs of low priority exec
 queues
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261228100123.34103-2-himal.prasad.ghimiray@intel.com>
 <azK+ToORZnZJ8HiS@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <azK+ToORZnZJ8HiS@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0181.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b6::8) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|CY8PR11MB7172:EE_
X-MS-Office365-Filtering-Correlation-Id: 10b87f1b-19d3-4fe9-2fac-08df6594203a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|11063799006|56012099006|4143699003|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0LnH/+RrPDAXPGjEEu8ro91KkvrPdWCWSZuy5BqWzurZcmlzbk44F/IfO4dX6iAfo3B+Wb894ZWjoU7A0p546kEawKcEfOvuTUGaBFyxuKHtR6Z801t84CXmrsp1j2Hs9HTuzR14zqJ3G2WGehrF7JgDfagHeKqPJsUthNYHiicNgqyrTTYplVEpLiSdIhGX1dSm+1MD7caxDVoQ8H90js58xQd+pW/f0YtgImIrPQM2nBfrViZBMKgrIgg8oUQ3hzX2Bc4p+UxwhZz8k/UVtu5S/5k4/XiBFfe51FSqTyPjeB/YcPqLRO5xsycCW766DQg/2/itQZMYXEgTvDHQ/ImOIKQc3oQpOCWqSU1dxivUnXxEnot7DqRKdUMCnqWNtDf+hgoaIzAFQ3ZsyZCVG2wRKLKORUetdxzLulLpWIoXr4bMLu06TH3fax32RdYoNhxC+zWJ82AZHrVwlmK/MGxCzNV9Fxt6R+vpYVRXHGUQS2RWRaAxJWftXaO7gAlfgb6bCLLWtyJ8y9aBbHvxDBAsL1wSskIyX1ry8ExlL4bhRnB7nWVkrQJbLUenzOSQLYI0fUjAvPAa18vHUbkA136xCT0AKmwiFsUdhthRVDK0rRLocv4KVyFHxikKyzDf5oH3UdLRR1RTsNgxKLng9C6K7hhnw1Qh2lDQor9iOa4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cm1KVEcvMkJ5R1laM1dha3p3azZOeTZqZk1sZWtuRXU1Ni82Mlp4MURwYlNH?=
 =?utf-8?B?c3VhdWlhemZWOXQ2ZUhzL0VnU2dNUnJvS1lheERxTDJ1YTBZTkkyeUZZd0tm?=
 =?utf-8?B?SDlLSmMvT3NjbS9mSG43N2UyN1E4dmNWa1BBUjk1Q2JVQk56OHVQUXF2K1B1?=
 =?utf-8?B?a3dmVEo1dGhFTlV4K3hZQk9oNDVDamMvWlA0bFBKcFg5dHVBbGFyUFBvZG1y?=
 =?utf-8?B?dmliSnh2MitvUk9pL1BQSEJ2Qk1vSDZZSEZDMnVhVGJBVDB6T2w0M1BHNHdX?=
 =?utf-8?B?QUthZk5MWm5sVDAwZ0lkOTZwUTV2RTNvSHZmS1VJcXBmYi9FTCs1UFh5VGNC?=
 =?utf-8?B?R0R3R1Job09WTHVxUEZrMk82UWhhQmgwbTZ3VTdCTnE3SGt1dE1aQ0lsM3ln?=
 =?utf-8?B?cDV4SXAxcHA5YVZPa3E0eW8vT1k5U3IvS05OZExnMDBYbkRpU0JTalphUmt1?=
 =?utf-8?B?SkU1cEZZbTN1Zy9NRXVDYmNZclpVRnhTbWtrSVREbS8vWFRrRHRRVk9uNjMw?=
 =?utf-8?B?bUZlbzlxdy8xaFIzRng0V3JEdjUyMVYrVVdlcDhqUThlWXBuaENObmNKcFFB?=
 =?utf-8?B?UFlCNmE2NHo5TjJ3T1lxZVpHM0JINS9OQ2hsYXkvbncvbXRwallSQURzUWl5?=
 =?utf-8?B?b0dWalhmdmxOdVpXZjBLcVRONWt6a3llMmQxdVd3bWNXMlBvUTg2QUZCUkpK?=
 =?utf-8?B?Qnh4bVU0c3crc1dGKzAvNFdRc1B1d3o5SlY0VktIT3BBRzJGSHN5aFFsV1dP?=
 =?utf-8?B?MklNa2hqek42RjFwR09JcG85a3JJdC9KV1VCdmZsTDQwSkdKeEI1dCtid1VL?=
 =?utf-8?B?b3FCOXdRUW5vQXU3cFY5NVozTG1uVjQva3N6a09tL1FobldMRklia0Y3SWZI?=
 =?utf-8?B?ZlVoQ1JKYm55V0VBRUs2RWZvUG5hOXllSUlPR1E4Z255RlFjdTdZaWttdzFs?=
 =?utf-8?B?Y3dVWDVFT0RDaGV6U3ZUeGdmRVZxaGQvYnVJYTAzdEtUK3habDlGelVMMndn?=
 =?utf-8?B?Ty80dDJJWFZVdDk1Vjk2UkRHeHpVODRIQVJrbEdLd1hFQ08xTitzemxnTllL?=
 =?utf-8?B?MTM1MmMxNzZRVUJWWEdpRFJ2OG5pUkxsaWJOM2ZoSURkYzhvT2JDSkNKN2lN?=
 =?utf-8?B?Z1ZOL1FiaS9JS1hhSnhQZlpwa1JIc3psYmlSSWg3bFI5SHJaSElLRGFDRUNC?=
 =?utf-8?B?OFEyaTVZZStpaE1TVjBxdit1enZlSDZScTNYOGptUmdJRmVwOS9zSS9TOVRF?=
 =?utf-8?B?VzdEOGFLYjlCSlk0b2ZFUjJGNHZwYVpqMUhBckliTThqZ3JvMm16akJXYkxn?=
 =?utf-8?B?WThCdktiU2V6MTZhSUxlVEV6VHFMUGJCcnI3K2hKRURsNFgyVXZIRDFoaFFl?=
 =?utf-8?B?NUNSRzZCRksvM3p2cWRMdGNJaGczb3BsbVZMaUYwNlg1RndMbzJidGJZVDg1?=
 =?utf-8?B?eXV4T2xBWFREbElUWUFVSXVUWjd6ZEwwWWtLWUZEcysrM0VFeVV5VzJ1TGU2?=
 =?utf-8?B?YnRCdVl3S2lQVEFHZHZhMDhaYnJIZVBESnFQU1BxWEJ0MlIwOTdicmRtNWNC?=
 =?utf-8?B?Y3BQSThKRFE0dTRsd2tGa0Vqc3dZblY4Sm9QOXgxaDJSbDRYMGwwM01reExG?=
 =?utf-8?B?VkZxQSt2NGR2ZjE4UFl4WWVhN3piM3RTS1ZYODJSRXJCbUJJMFdZOWUxaytm?=
 =?utf-8?B?RU53ODdWQ29yeWF1M0xQVTNsMWRlOXY1OW1kSEJCRENETkRRRGd4V3lYQy9X?=
 =?utf-8?B?cmROdkxpR3QvaG1TbUF3Rkx4Sm1iR0RBbGIveWtzZUlPWU1VTW5rSTQ3cUVw?=
 =?utf-8?B?MHhFR1Vjb1J6UE40QThTaDVOUC83RE9SdzZDWWxGc1JxZ3hKU2JhWFc4L1FE?=
 =?utf-8?B?OUZFVFgvelFZdUNMSFNvU3UxVDAybGhHTGtoemQrL05CbTF4K1N1ZngvY3hj?=
 =?utf-8?B?QjhnZFZtK2xRbDBVck5NRTlGbndyY0hrTk5jK0VWQ3NWWHh0L0pXUWZjUWNi?=
 =?utf-8?B?dVR1VC82cm9JZ2xINzY5R1hiVHRYQVMvV3FiWm1YT3p3N3pmZkZXNldUb1ZW?=
 =?utf-8?B?bUtFbjRZU0VhQ0owMHdCd1JkLzRqSVBTSkJ1Z2hWd0c3WmxkdzBnQkl2S290?=
 =?utf-8?B?UUJRTjJhZFRhaXNtekgxOWxzU2Zpc1NrU05uNVh3bm83akNOWXdiRk5rSDZK?=
 =?utf-8?B?R2ppSEJDb1RyZGlGWWVHaXZNTk5ZcnNUQTdsTFduVEUwVjUxUUwyN20rQm43?=
 =?utf-8?B?Q3ordFRuU2NlUUo1VVgySVp1c0N1VEdmWmppS29HZlZHbSt4ajBEVjFmUjlS?=
 =?utf-8?B?K0JPeUFrVzlRYWR6bDMrMWw0ZkhzNDJ4M2tadkU0bCs3Y3JWTEUyVHUrc3Fj?=
 =?utf-8?Q?wEvad02D9eJSNsH4=3D?=
X-Exchange-RoutingPolicyChecked: dyDjSffsHD3W6O+ZJ06E4jVH7XGG8Zu151jKmSCKSfCZw5DpeHL2bDGbQvw5E66yyWC4QoCyTZkWj8pZHtx9A1GvtDBtU2fQftqjXOu4bAohV264GGwmR/N3xig5ZG0pxAEiuByd8/UqQxU6aKskA8Ip0qrzAeL0KaT8FxkgyKAiCewjWqRWaVlXtE1sZAZXXv93YVtK5wVmmofUAZww8w5BOv/n9dr8LgFRA2d2mbs6VamWIhWxpgEQ9hKhJ30rR7MroeMC+T5E66y3408YyMpQCeaKDI4r3c+kWuNP71gPmJ/LvhrL2FMvg90VheLDTTCpd5HIcvAvtkHMnxvQpA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 10b87f1b-19d3-4fe9-2fac-08df6594203a
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 10:11:38.1232 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qIFi+lBY2cNpmhCcw7DB283errqIpw9xS8fSmeB3Ug/9ChY935sAWkxnv/RYqBchSGQnbGeiT0olvq8MIDlWmZv4AIZw2HKnTPG/LT4lLPw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7172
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29-12-2026 01:23, Matthew Brost wrote:
> On Mon, Dec 28, 2026 at 03:31:24PM +0530, Himal Prasad Ghimiray wrote:
>> XE_EXEC_QUEUE_PRIORITY_LOW maps to GUC_CLIENT_PRIORITY_NORMAL, below the
>> KMD_NORMAL priority of default exec queues. GuC schedules by strict
>> priority, so normal or high priority queues, e.g. compositors, fully
>> using the engines may legitimately keep a low priority job off the
>> engine for an unbounded time, well past the preempt timeout based
>> hold-off bound. Its TDR then sees the job as not started or its
>> timestamp stuck and escalates to a GT reset, killing healthy queues.
>>
>> As an interim workaround, keep rearming the TDR of a low priority queue
>> while its job makes no progress. A job that runs is still bounded by the
>> job timeout, and a dead GuC is still caught by the TDR of other queues
>> and the H2G/G2H response timeouts.
>>
>> A robust replacement requires GuC to report whether a waiting context is
>> legitimately blocked, tracked separately.
>>
> I thought of a another interim W/A that makes all of this work better.
>
> It can built on top your other series and we can drop this one.
>
> - Anytime job hasn't start or timestamp is wedged at a value, toggle the
>   scheduling on the context via a H2G.
>
> I think it responds (i.e., we a G2H), we can infer that GuC scheduling
> is healthy and we allow the job to keep on running without escalating to
> a GT reset.
>
> What do you think?
>
> Matt

Sounds good, I'll drop this patch. I'll keep the preemption hold-off first,
then on
each TDR toggle scheduling and rearm if GuC acks. A missing ack already ends
in a GT reset.

Not sure about multi-queue though. Toggling a secondary never reaches GuC,
and toggling the primary kicks the whole group off the engine. A job can
also just be waiting on other queues inside a running group. Maybe rearm
while the group timestamp moves and only toggle when the group is off the
engine? Or use a no-op CGP_SYNC as the probe? Any preference here ?

Also, does the toggle push the context to the back of GuC's runlist?

Himal

>
>> Suggested-by: Matthew Brost <matthew.brost@intel.com>
>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> ---
>>  drivers/gpu/drm/xe/xe_guc_submit.c | 5 +++++
>>  1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>> index 2d4134a2c4e0..13edad9ff28d 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
>> @@ -1489,12 +1489,17 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
>>  static bool job_held_off_by_preemption(struct xe_exec_queue *q,
>>  				       struct xe_sched_job *job, u32 timeout_ms)
>>  {
>> +	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
>>  	ktime_t now = ktime_get();
>>  
>>  	/* A zero job timeout would rearm the TDR back to back */
>>  	if (!timeout_ms)
>>  		return false;
>>  
>> +	/* FIXME: Higher priority queues may starve a low priority one indefinitely */
>> +	if (READ_ONCE(primary->sched_props.priority) == XE_EXEC_QUEUE_PRIORITY_LOW)
>> +		return true;
>> +
>>  	/* The job had already waited timeout_ms when its TDR first fired */
>>  	if (!job->held_off_since)
>>  		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
>> -- 
>> 2.43.0
>>

