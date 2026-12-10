Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FAC606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kajc33w5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1299F10E411;
	Thu, 10 Dec 2026 12:22:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 065C710E77B
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796905342; x=1828441342;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=fNhsyW9RuSo4vsOrmMwf1+baFOWIuRePnQShwON657M=;
 b=Kajc33w5HmwrWbzlceENtu62eUCOZjRSF0J0Pax1343P/4xhj87Y0NHh
 /PAnZ3604L56yQJreo45XH55ij2LlegdPxeghVF8g0hw9wA/AxTWzZMmD
 uWGQR6TLQBBwZ5u3Px/Mf07cc0HkO9Cl7czDQVOWzLz3aX2Sq1KbV7dv0
 IxnYbPjAMKMirr/RYrmEcQo882dpUKyh78z2MfaMPfsVDZYJgCAj64dz2
 8YrJ9yl86b+ZrJc2IlqA0fX8GeiaLoqGbEotBLvgcyRgqntaUa3E82OE0
 bLKGfBhEup2JVxNhVDFyFKKGfevp4FdzCnCAp/MOJmX9cIJaveb8dk71V Q==;
X-CSE-ConnectionGUID: dHJ/vK7NRqqyNWF9vNJ+Pg==
X-CSE-MsgGUID: fecVDNX9RSCmnmjyMmLXtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5915504"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; d="scan'208,217";a="5915504"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:22:21 -0800
X-CSE-ConnectionGUID: l1qGm6CFQKOwKKWtD4OvPA==
X-CSE-MsgGUID: CcWYjijYTfGSC6lGD2Id4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; d="scan'208,217";a="15599214"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:22:20 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:22:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:22:20 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.32) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:22:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KEitLn/qfm6ejdXUeI0b5knHImLVhixfbQpdR60IOTEEsEIXYC68WNGQKqp4KjJwIVrUtGKe9qNcWXXRFmEW25s2ivaj8W465WgM/WY0qLwRzrLhF9F3Y5QbIsSq5tO+ymwwmnLTFmNKGKOByoU4oMF8iRvTWD25xIC3wuYWP37WvC0WGrvlV/5heyXtGfhSfLYttBSgvr3UTwiPlZyZld41cpPdelKr/JlB1WftbN4YLRlarbCcaVfui1MnFj/eDzCrxf5zuSA3wdrL2JkQdE2RZ3xgnLFB2GIBH66ILqOicU3YHC2XLLAUPiPLE7Ydl/A+pqpKmJALsINBvKO1Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fNhsyW9RuSo4vsOrmMwf1+baFOWIuRePnQShwON657M=;
 b=sCJ1/kHcET8vyPFeEuOfhSWKEtW8bz6xO/oFvGZPc0GW8287nwFJ+W560GxVapL4Mr4Wvn3Nn7iIjIlAKsSB1eg6ti706rkJk46tKAjQmRFqmDeobGPo+tC2RyE8qs7FBpMKxP5aalsuAL6d/Mh+iyLzV6fRFV52D8k78ScK2mkby8NjnafDPzWoqTMEudhBOB44FVOG5iO4lY+o+7nkP9sltKUvMycuwVqy3X83daD0bBVND5D3S5Vjco/wxMq8ZHCXNyGfUXox8mtSqBOJfATWkHYiQ+GhjDU/C4Whwsa59T47W0/0OyTvIIA8B1cdCO994SG3OTRKBPdJmiVPNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SA1PR11MB9874.namprd11.prod.outlook.com (2603:10b6:806:4d7::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:22:12 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:22:12 +0000
Content-Type: multipart/alternative;
 boundary="------------pL2XYDNc515OXnJvLgX7oFlP"
Message-ID: <36f0c296-e7d2-4572-96e7-894adee6e5b5@intel.com>
Date: Thu, 10 Dec 2026 17:52:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/2] drm/xe/ras: Fail probe if page offline list is full
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <riana.tauro@intel.com>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <badal.nilawar@intel.com>,
 <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261210104933.2728172-4-soham.purkait@intel.com>
 <20261210104933.2728172-6-soham.purkait@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <20261210104933.2728172-6-soham.purkait@intel.com>
X-ClientProxiedBy: MA0PR01CA0042.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::13) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SA1PR11MB9874:EE_
X-MS-Office365-Filtering-Correlation-Id: 91ed7197-4f61-4116-c1f7-08df56b837e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|11063799006|4143699003|8096899003;
X-Microsoft-Antispam-Message-Info: mQ1LitXTmLu4JXOQaP20uurFnPrPArsdIxSaOwU5D7bHy202JInb/IG4vr+CDa24jibgp5TSvXBioYAo0qqZiCYsJksosZGox1nyLqXwRTcH5U88Dm7vaf0ZHuCRMhkN7hZwW2WsM8g7InlGHEzUjE9f+77uyjCZVRo2p5p06WcCPeaoA1z+xgSJlQS7B/HMPFx0t8kb4IrWSKdz1DIkfc9qYEqwff9NrgJo7vI4nstRupuManIri/0qtAnr98J+1HtbRR6sT2dcJnqPpJk/JtkfKubWsVUz8eMgMJzpClTC4X4zCqsnrbSEt/85mbCbfnn2obODVI6vrARLLE1G6J4zPWgVKOG/vQwFu1Ba3wdrH1XkUDpc/12aUNaChorfqusBBMkmSKrln/gi9DEdBfoAeotLwsXU9eWMXpZzjkQgTLtXw0bMqyq8Dk1kUjdTgCT64Yc14kA1A3xZtvdVzWPtVYrwuQcvWBNu4CLxv5TzKNi36QAfWikrIp8BNbwpI0E/7CI63hzKZvvG5iGl5Ccp++x9ewbqn8VRLyCrEcNg+oI+AgPAqHDIRIWhyJFWJ+NNEDYCtsFI8SCjvXkh5J3b6c8v1bxL7YHtxRFLKlfLVx8rHg7WOqFUZtwwc7Lou/ihzvUON9cju1BNxQ5EgPUiO2BRE9FCF0AFgji20kk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RlFCcW1hcWtNMjMxeVpwdk41Q0JHWnNBMnRJVVpKQWJRQnBmV1V4SklmWVp5?=
 =?utf-8?B?UzB2dXFxbGFOSVJvK3NtN2Z3bmhQb3MrT2oxVm1QU1dLbjg0dDY2eFNxVnlq?=
 =?utf-8?B?bFN1NEVnWG5zR3Jzemc2NjJBcmpIdURMKzkyTWVrZDcvaGNDTjA2endUUTds?=
 =?utf-8?B?VStnUnVDOGNxMXMzU3NicXVwSDgyYTlHQWc4cHlTZmlrem5IL205dWpBdDVO?=
 =?utf-8?B?ZHJpWDRmcitPQ0JZeU5uZFU4dkUwbDZlc3ErWHhmV3lyaDJ6WFdGUnJNK2w5?=
 =?utf-8?B?L3NRd2ozTkV4WDhPVjdCY1lxcUJSelh6enU5MG56b0tldXhEV0dveWIrYnJO?=
 =?utf-8?B?Vyt6Z0RWQk9BelBIZndHUGs5NktVZmpKbklLcSszUjZGUmZKZHgyRzQwZUs2?=
 =?utf-8?B?OUxEcHo5YTN1TEJ1UkllbWRkbmpDT0RlS1V6bjhoclhJa09YaFM1cTFYRjJU?=
 =?utf-8?B?Y2o1L2ZpaHE3OE5STlZQVjRPSWlodUxld0N1UUdscGtPOFprRzF6VkxIeW94?=
 =?utf-8?B?TUpIYmRpNWNLbDBsanYzTTdGNGJPN1ZlL3BVVE53dFBhbVhuTjhZU09qYjVZ?=
 =?utf-8?B?NVhEWS9OaWl0RXJuR1hsb05oZHo3YXNzR2huNS81YkpPTzc0a2VZTVRGMTJT?=
 =?utf-8?B?OE1hdjQxYm1NR0FwZTZSUnJhek1oQU9qS0x0dnJFanFHeW1TcmZadEI2Qk9w?=
 =?utf-8?B?ZEZTWTlwRFlXNVh4Y0RtNkw4VkhsUlhLOWNjTi9yYUdodEliVjc2RDV3aFRP?=
 =?utf-8?B?eE9tU2V5R0FWSkhhYWlVYWg4c1kwU1pkWmdaOEtiQWR0RnVmZVIyeGRTcHZV?=
 =?utf-8?B?WVR3SkFjTW5JbHd0UkpuRXBoNGgwN25MK01NdjJCZXFmcDdGbUNkT3prTHl3?=
 =?utf-8?B?bWlXRWV6ZS9ZMElJYUhpQUt6QUI0Q1R6ek9CdXRrWmttTHhzWFpyMjJKOW9u?=
 =?utf-8?B?L05Ia2tYcGhsSUpxS1ZEWVQzaXhXM1Z1bTJxdkcxUmZqSnVlWk5pd242RklM?=
 =?utf-8?B?c1RaZHlvRWtGZHplNHF3TDEwMzdtU3QxamdzMzJVaGhvYXoydjhseTd0NENG?=
 =?utf-8?B?cUs4ZXRJWDdvY2JJdjJPNU5NcmRsaW9ZUE5lVTlmSnhscTZ1VTM0Um93RmR0?=
 =?utf-8?B?V29YcncrTUpnbzQxdEh2VW5XOWRsNUs0N1BkSU5ybitvaSthZjhxL0loOWNE?=
 =?utf-8?B?ci9ya1lWUnV3aUdyZjdQN1JvQnY5QTB4UHpnOC9uTkhVRjhycUR4SGtHSXFr?=
 =?utf-8?B?K1g3Ylh0V0U3Q0wySUZic0ZEcEFNamRkU0xnNDI0Q1JhNHFzZVNXcE5ibXBP?=
 =?utf-8?B?emJVZU9KUWFyaDQraVFLNmZZTDE2Qml3bkpzWVpLZThhTTE4WktiaUZ6SnRp?=
 =?utf-8?B?SG5RMGZ6anBrU3pwRnFUSTZFdHBDc2sweG4rWWhEcFRWbWpQSFpiYU1nTXI1?=
 =?utf-8?B?eGhGcGFDT3N2TmwrS1REMW5JS2dGYjFDMTh0ZEh1bTY3Q2pJVm5tSlVOSnY3?=
 =?utf-8?B?cVdiS1Iya09MV2RuTlN1MEQ3QnorcXNzcnlQV2UwSzZmWXU3cjZnMWQvL0Z6?=
 =?utf-8?B?MTIzeFJBWlJQUmpPZHAxYTlEU3pVNmhHUXVRWE43OExEaG96SjlsUmxLR3ly?=
 =?utf-8?B?K2ErU1BpQUpEVHlIWWxCMFBuVkNVOXlCTDVhTDVwV2NXUjJPOHJKRmtOOW5W?=
 =?utf-8?B?Vkp4L0dPQXdPNlkxbDg5dlppaEZOWG9Rd3lyQnRuR1g0WEJOblFxOVJkcU90?=
 =?utf-8?B?Vm0wSDhWVHNJV0hIT09VcHByUVNWTStUUFV1TlZpdVQ1aGdzTWtLUHh6VHlk?=
 =?utf-8?B?Q1dMbXJmMmp6RklrS1VrOGNEeEpSY2oxSnZOSWNENldGL2M5cFJLQnh6ZWxp?=
 =?utf-8?B?akN5d2pFQnhXOXJUQXU5K0NtcUl6Y2ZqSGlOdEFQN0VQRkRYUFUrWHIxQmRL?=
 =?utf-8?B?NHVIWTVJTktZeVBFS1NocGNxS1hNeDJxVXVZeDN5Zk85by9CZmVJdWxuMkVG?=
 =?utf-8?B?cjFQNkNSaW5xdDdpWms2SHgwMHVmdm0xNkgyQjBqZjRkeEFXdVBWbnBYUUVG?=
 =?utf-8?B?V0c2MFV0VlppMVpydEFDa2tEN05CSXozU2haN1dhZC91b3haTUMwVjNvMmo0?=
 =?utf-8?B?Ui81dGRnUXd0Vlg5NlBCTlBSVEhlU0xyMXJiTzNYUWR5SDc1S2VCMmd6a09C?=
 =?utf-8?B?Q2dtOXJvdTZ0d3ByR1FHWHNGaFAwaFovKzFpT05ZTlFiQmU3eStCeGpCbk82?=
 =?utf-8?B?aGI0czIxVjFab0t1WkNXclFxQXNGMGZPYitrdkpWVjBIdmQrSlNZV1NnaDdD?=
 =?utf-8?B?aEFrZWxtdUNQTExYNXRyczZrYVVrb1QraER0eXMwYkZqdDR6ajZCT2lXdmsx?=
 =?utf-8?Q?vhX46eegpdwS6O+8=3D?=
X-Exchange-RoutingPolicyChecked: SAhR2SJ6B/hGUX7QzVnx90IUI7xbLS/E2gNhaZxFR/f9bmOqsYnJGVunwMgU/Yj0GBxkNuDjXV4RYekm/6uOalWed8vRx1R897FabdlyKHoRwyHBk48Qr7MZGDCjErOwKV0gaBThGnjxR86Y9vMUL4+YAPxeTlA/VCSnTMG85FOjeyhTmzymhpxbGL1E1t9RT54BlmhezZASQOaFXryWB3u3RC3XgdfO9c0ODDzEDmzi3iQ2P7ZSOSrkVnt7dN0aSGzaV0VPCnzD+QtAdcstlz0bDp9TIjwzPLreQBspOY0ZkYxgXlqiv1b2WY9W3eMrt6yMkDg+0FfcaoPBYgCgkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 91ed7197-4f61-4116-c1f7-08df56b837e2
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:22:12.5920 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C0FHoZ4Pmf0VNThW6tqIHDXnNqHI+L2tSzOio7Q2hD3GDXU2rw9IMQtN5iz3gDszoETyIN2wCd/v7fzYGBQAaeOCGNM73+S0COgbLB1PQnE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9874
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------pL2XYDNc515OXnJvLgX7oFlP
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 10-12-2026 04:19 pm, Soham Purkait wrote:
> During probe, the driver reads the permanently offlined pages from the
> firmware's offline list. If the list has reached its maximum number of
> entries, the firmware cannot offline any more pages, so further memory
> errors cannot be contained by page offlining.
>
> Fail probe in this case, as manual intervention is required.
>
> Signed-off-by: Soham Purkait<soham.purkait@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Fail probe if page offline list is full. (Aravind)
>   - Add CPER log. (Riana)
> v3:
>   - Check list full only if VRAM page offline is enabled. (sashiko)
>   - Fail probe if page offline list is full while processing
>     offline queue. (sashiko)
>   - Use common exit path for page offline list full error at probe.
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 60 ++++++++++++++++++++++++++-----------
>   1 file changed, 42 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 6c93b757a3c2..acdd53297d6e 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -400,10 +400,12 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
>   /*
>    * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
>    * whether firmware is notified of the offline/remove action.
> + *
> + * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
>    */
> -static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
> -				  void *resp, size_t resp_size,
> -				  struct xe_ras_offline_common *common, bool notify_fw)
> +static int process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
> +				 void *resp, size_t resp_size,
> +				 struct xe_ras_offline_common *common, bool notify_fw)
>   {
>   	struct xe_sysctrl_mailbox_command command = {0};
>   	struct xe_ras_offline_list_request *list_req;
> @@ -428,14 +430,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   		if (ret) {
>   			xe_err(xe, "sysctrl: failed to get page offline data %d, cmd=%#x\n", ret,
>   			       cmd);
> -			return;
> +			return 0;
>   		}
>   
>   		if (rlen != resp_size) {
>   			xe_err(xe,
>   			       "sysctrl: unexpected page offline response length %zu (expected %zu), cmd=%#x\n",
>   			       rlen, resp_size, cmd);
> -			return;
> +			return 0;
>   		}
>   
>   		/* Populate the maximum number of pages from offline list */
> @@ -443,8 +445,18 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   			state->max_pages =
>   				((struct xe_ras_offline_list_response *)resp)->max_entries;
>   
> +		if (!total_pages)
> +			total_pages = common->total_pages;
> +
> +		if (list_req && xe_ras_get_enable_vram_page_offline(xe) && state->max_pages &&
> +		    total_pages >= state->max_pages)
> +			goto list_full;
> +
>   		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			ret = handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			if (ret == -ENOSPC)
> +				goto list_full;
> +
>   			/* The pages are already offlined by firmware */
>   			if (!notify_fw) {
>   				index = common->page_addresses[i] >> XE_PTE_SHIFT;
> @@ -460,40 +472,47 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   		if (!common->pages_returned)
>   			break;
>   
> -		if (!total_pages)
> -			total_pages = common->total_pages;
> -
>   		if (count > total_pages) {
>   			xe_err(xe, "sysctrl: pages returned %u exceed total pages %u, cmd=%#x\n",
>   			       count, total_pages, cmd);
> -			return;
> +			return 0;
>   		}
>   	} while (common->additional_data);
> +
> +	return 0;
> +
> +list_full:
> +	xe_log_err(xe, DEVICE_MEMORY, -ENOSPC, "page offline list is full\n");

IMO, xe_err() should be sufficient here. We're already returning 
-ENOSPC . We are not getting any additional

information about why the resource is full.

cc: Aravind, Any comments here?

> +	return -ENOSPC;
>   }
>   
>   /*
>    * Retrieve firmware queued pages from warm-retained SRAM during probe. Handle and soft-offline
>    * each page as required.
> + *
> + * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
>    */
> -static void get_offline_queue(struct xe_device *xe)
> +static int get_offline_queue(struct xe_device *xe)
>   {
>   	struct xe_ras_offline_common response = {0};
>   
> -	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &response,
> -			      sizeof(response), &response, true);
> +	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &response,
> +				     sizeof(response), &response, true);
>   }
>   
>   /*
>    * Retrieve permanently offlined pages from firmware's non-volatile storage during probe,
>    * allowing the driver to soft-offline them before kernel allocations begin.
> + *
> + * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
>    */
> -static void get_offline_list(struct xe_device *xe)
> +static int get_offline_list(struct xe_device *xe)
>   {
>   	struct xe_ras_offline_list_response response = {0};
>   	struct xe_ras_offline_list_request request = {0};
>   
> -	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
> -			      &response, sizeof(response), &response.common, false);
> +	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
> +				     &response, sizeof(response), &response.common, false);
>   }
>   
>   static void ras_usp_aer_init(struct xe_device *xe)
> @@ -1565,8 +1584,13 @@ int xe_ras_init(struct xe_device *xe)
>   		return ret;
>   
>   	/* Fetch the offline list before queue to avoid duplication */
> -	get_offline_list(xe);
> -	get_offline_queue(xe);
> +	ret = get_offline_list(xe);
> +	if (ret == -ENOSPC)
> +		return ret;
> +
> +	ret = get_offline_queue(xe);
> +	if (ret == -ENOSPC)
> +		return ret;
>   
>   	xe_drm_ras_register_retired_pages(xe);
>   
--------------pL2XYDNc515OXnJvLgX7oFlP
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 10-12-2026 04:19 pm, Soham Purkait
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261210104933.2728172-6-soham.purkait@intel.com">
      <pre wrap="" class="moz-quote-pre">During probe, the driver reads the permanently offlined pages from the
firmware's offline list. If the list has reached its maximum number of
entries, the firmware cannot offline any more pages, so further memory
errors cannot be contained by page offlining.

Fail probe in this case, as manual intervention is required.

Signed-off-by: Soham Purkait <a class="moz-txt-link-rfc2396E" href="mailto:soham.purkait@intel.com">&lt;soham.purkait@intel.com&gt;</a>
---
v1:
 - Add consistent dmesg. (Riana)
v2:
 - Fail probe if page offline list is full. (Aravind)
 - Add CPER log. (Riana)
v3:
 - Check list full only if VRAM page offline is enabled. (sashiko)
 - Fail probe if page offline list is full while processing
   offline queue. (sashiko)
 - Use common exit path for page offline list full error at probe.
---
 drivers/gpu/drm/xe/xe_ras.c | 60 ++++++++++++++++++++++++++-----------
 1 file changed, 42 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 6c93b757a3c2..acdd53297d6e 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -400,10 +400,12 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
 /*
  * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
  * whether firmware is notified of the offline/remove action.
+ *
+ * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
  */
-static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
-				  void *resp, size_t resp_size,
-				  struct xe_ras_offline_common *common, bool notify_fw)
+static int process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
+				 void *resp, size_t resp_size,
+				 struct xe_ras_offline_common *common, bool notify_fw)
 {
 	struct xe_sysctrl_mailbox_command command = {0};
 	struct xe_ras_offline_list_request *list_req;
@@ -428,14 +430,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 		if (ret) {
 			xe_err(xe, &quot;sysctrl: failed to get page offline data %d, cmd=%#x\n&quot;, ret,
 			       cmd);
-			return;
+			return 0;
 		}
 
 		if (rlen != resp_size) {
 			xe_err(xe,
 			       &quot;sysctrl: unexpected page offline response length %zu (expected %zu), cmd=%#x\n&quot;,
 			       rlen, resp_size, cmd);
-			return;
+			return 0;
 		}
 
 		/* Populate the maximum number of pages from offline list */
@@ -443,8 +445,18 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 			state-&gt;max_pages =
 				((struct xe_ras_offline_list_response *)resp)-&gt;max_entries;
 
+		if (!total_pages)
+			total_pages = common-&gt;total_pages;
+
+		if (list_req &amp;&amp; xe_ras_get_enable_vram_page_offline(xe) &amp;&amp; state-&gt;max_pages &amp;&amp;
+		    total_pages &gt;= state-&gt;max_pages)
+			goto list_full;
+
 		for (i = 0; i &lt; common-&gt;pages_returned &amp;&amp; i &lt; XE_RAS_NUM_PAGES; i++) {
-			handle_page_offline(xe, common-&gt;page_addresses[i], notify_fw);
+			ret = handle_page_offline(xe, common-&gt;page_addresses[i], notify_fw);
+			if (ret == -ENOSPC)
+				goto list_full;
+
 			/* The pages are already offlined by firmware */
 			if (!notify_fw) {
 				index = common-&gt;page_addresses[i] &gt;&gt; XE_PTE_SHIFT;
@@ -460,40 +472,47 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 		if (!common-&gt;pages_returned)
 			break;
 
-		if (!total_pages)
-			total_pages = common-&gt;total_pages;
-
 		if (count &gt; total_pages) {
 			xe_err(xe, &quot;sysctrl: pages returned %u exceed total pages %u, cmd=%#x\n&quot;,
 			       count, total_pages, cmd);
-			return;
+			return 0;
 		}
 	} while (common-&gt;additional_data);
+
+	return 0;
+
+list_full:
+	xe_log_err(xe, DEVICE_MEMORY, -ENOSPC, &quot;page offline list is full\n&quot;);</pre>
    </blockquote>
    <p>IMO, xe_err() should be sufficient here. We're already returning
      -<span style="white-space: pre-wrap;">ENOSPC</span>&nbsp;. We are not
      getting any additional&nbsp;</p>
    <p>information about why the resource is full.</p>
    <p>cc: Aravind, Any comments here?</p>
    <blockquote type="cite" cite="mid:20261210104933.2728172-6-soham.purkait@intel.com">
      <pre wrap="" class="moz-quote-pre">
+	return -ENOSPC;
 }
 
 /*
  * Retrieve firmware queued pages from warm-retained SRAM during probe. Handle and soft-offline
  * each page as required.
+ *
+ * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
  */
-static void get_offline_queue(struct xe_device *xe)
+static int get_offline_queue(struct xe_device *xe)
 {
 	struct xe_ras_offline_common response = {0};
 
-	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &amp;response,
-			      sizeof(response), &amp;response, true);
+	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &amp;response,
+				     sizeof(response), &amp;response, true);
 }
 
 /*
  * Retrieve permanently offlined pages from firmware's non-volatile storage during probe,
  * allowing the driver to soft-offline them before kernel allocations begin.
+ *
+ * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
  */
-static void get_offline_list(struct xe_device *xe)
+static int get_offline_list(struct xe_device *xe)
 {
 	struct xe_ras_offline_list_response response = {0};
 	struct xe_ras_offline_list_request request = {0};
 
-	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &amp;request, sizeof(request),
-			      &amp;response, sizeof(response), &amp;response.common, false);
+	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &amp;request, sizeof(request),
+				     &amp;response, sizeof(response), &amp;response.common, false);
 }
 
 static void ras_usp_aer_init(struct xe_device *xe)
@@ -1565,8 +1584,13 @@ int xe_ras_init(struct xe_device *xe)
 		return ret;
 
 	/* Fetch the offline list before queue to avoid duplication */
-	get_offline_list(xe);
-	get_offline_queue(xe);
+	ret = get_offline_list(xe);
+	if (ret == -ENOSPC)
+		return ret;
+
+	ret = get_offline_queue(xe);
+	if (ret == -ENOSPC)
+		return ret;
 
 	xe_drm_ras_register_retired_pages(xe);
 
</pre>
    </blockquote>
  </body>
</html>

--------------pL2XYDNc515OXnJvLgX7oFlP--
