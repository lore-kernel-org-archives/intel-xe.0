Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08215606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rb8aiPtQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDEFC10E1A5;
	Mon, 21 Dec 2026 08:33:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E8EB10E1A5
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797842022; x=1829378022;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PdMarTtJm7upqa5NWfaB49nk3UyflBucnIY4xJcCFKU=;
 b=Rb8aiPtQeOdlpjV0z9AII9K/GGK7J203v5R6tCQwqDRAL8JLEUnUWSB7
 lEVph0yHl8aT867mIFSQYhOHdapntuaQ8uX5Qq+rSAtBE1CHX6AFdQ89a
 dMq7VyJW/MHJ/64A69VsHcf3rs8CddGd3DBv0O8+7a4GwkIbd9U5CvWw5
 2evJ0wZpvJ1CCbNpPdu7XIaF2JABcGRYUrAoB5jHquczRm1ZjyaYpZPkS
 1MhIBHC6Wq1jyOCFbZm5UXzVCXHWXw/I6qKCzHvwCXvmnIr79UcO1k+KA
 nJEs+RYtTmADNZBYrfN6PxiVPBuILTd0kdv7/WtS9o0MrJCC4WdfhkdWX w==;
X-CSE-ConnectionGUID: TC1slkIBSKaQQnolgxvaqw==
X-CSE-MsgGUID: VqrGROgAQ+euyl9DX+T+AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6943717"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6943717"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:33:29 -0800
X-CSE-ConnectionGUID: vR9HJAd2TbyYqF7NfF2N5w==
X-CSE-MsgGUID: njgCMZYITvSJUmAwmV2pOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18736568"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:33:28 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:33:27 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 00:33:27 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.54) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:33:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZxaidGchBPdy6yQGVcD8/yIOJ56jUx3aTSE24250Ov7PpQTaD6CpUjt2S06KpJGyE/v8L+2GgC5aLPv2jliexdtbw7Q60Mtyg4l0SJJHcWVRhm9/CZfJibLcd4Y6cDmA/BIOzpW60fXe5EmTpKGbaWmPB8X2nTYD3zaVN7G8Pay9Z01ixJX95XYuRKb/RfocitciXBf1JsF4UGvkHfzYJfpizwNgHdUzhski1/58w46xQzCmUpEM/O2OeumCd0l4/xofQANxWbvQ3Foc3k0l+cxqJmcw+CIoW1RmkWhGQpTQ1gPKthfuZA9+nWlHno1ABk3ZESjNDZ8yxX41sxNsfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PdMarTtJm7upqa5NWfaB49nk3UyflBucnIY4xJcCFKU=;
 b=sJbDpzHmI+oEyermqI7m23ndZvCWsilnzYmayjv4SwbS6id2Pkb3Xuge/vh0KvYcbJfEZv2SngI6k2VRxtmWWtSYyh07SIO3e5RbhMmCAQ+SU7jVghUEtonlZw4ffyJftrVwRaQ0Hdr+xo2TgHvGVlpmqGE3XrwnBspd0GZD4BRx/un0gh9pzxre3llF2Ks5AOrTFRa0LwQr1JtLsUBVmXqM/nxwc5uGztuXtQTyuAgkTuqn3j1wKy1PI8MAWPqdM509BOWq4JOAsQu3VWDtH5I37h2mSoSLpiNG/BL1DRq609FTPLEJKE5UAZE0LXPaoLaVlp0V3gXSonL28kV2Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by PH5PR11MB880693.namprd11.prod.outlook.com (2603:10b6:510:501::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:33:25 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:33:24 +0000
Message-ID: <33324008-cb46-427e-8bb8-4d8467ada757@intel.com>
Date: Mon, 21 Dec 2026 09:33:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 12/13] drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE relay
 action definitions
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-13-lukasz.laguna@intel.com>
 <DM3PPF4C5964328E39E200E5405D59A4CD281592@DM3PPF4C5964328.namprd11.prod.outlook.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <DM3PPF4C5964328E39E200E5405D59A4CD281592@DM3PPF4C5964328.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS9PR06CA0511.eurprd06.prod.outlook.com
 (2603:10a6:20b:49d::6) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|PH5PR11MB880693:EE_
X-MS-Office365-Filtering-Correlation-Id: dcc33694-42c0-4799-19a7-08df5f3d1437
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: DQlkLl+H7j3IXegh5ZTPtZ60hmRucem0oE/F/NMN7OHGvXlR/+fMLGqpGQHaGIDBv5GP1g4bkgz3vZUlkW5aftOP+G1yTEqSbLFxsTahQjmwjLkHnVjI40tTdf1R1hY836IRPvtKq4rsXygQ009JECSM3FT8SGIX3ENGNmo7ER8qWMVEUWi7zGO0+6o/P4c+YpaKAMa3COymes0AhQ8yQWV0lG7Hke8PMWzEaNtwCzrSf9uoXQlV7l8J+syMARoimw39wfEoq1i+t00yOIz7E41lvBq9qsTiWyuEZu9JiK2MtawjijJN+VdQftO0MX41WJ8yneXuOJHnDQVwRebUXslt4Ym6ZzVlOCTsVGJtKaujbchDfy8cI3dt69NqFn37axQo1jss6ye0eKDU1kqpN14z03mKnSHkljDY3QlOcnsUVoRqex3+IGUZSPUOaaVInMgnClMQ9r6nv0PJt9Jc1z/UUoyQn1YYJ2JZW3I8AvsUDVs68BZOtt8NpuOzkP5DwYrymO8TQGzVC/SMJNWw1CECEzeRMXgulY2k3OUgPM7t8rUm3s6AxvCH7HLyGz4CQAGhjzqpemRwZ+6yk8PwYA29Hxgeja+tWVL8sh3d9FJmlC4RWeuAV7779mf8F6GM8O0WLxzQDc4n1jfw+4jUZw/bydRum1Ny3mUtcsQYVEs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ui8xeUJORXBwU3RMSG5mUmt3OGZ0elU5b3ZUQ01zMkNMMmxWbmYySGRObjV5?=
 =?utf-8?B?cm04WmtBUzhLQytlYmRVWUZVMVljSGl0UTdYSHFRMTFERFd2UXN4dlpCZkRv?=
 =?utf-8?B?bm5jZG91SlhCbUhRbmJvYmxGVFFpWGRFb0NxNndBUHZhN1BLL2NxVVpQVVhP?=
 =?utf-8?B?c0N1UnVvaW5pNXR2M2NRTzZpeGp3YlB1L3RWajRkY3NSKzV5YzQrK2kvMGE5?=
 =?utf-8?B?WEFkZUg4NVUzWUFBTllDZ1lhZytDNys4RUd6OHpraFdLNUwwYjhPZnJjZUZo?=
 =?utf-8?B?Q0dFL0NkUkszeVhsV0JhU2ZESksyZjlQQkFoa0hsSVBCOE9PTjdjQzJBRm1J?=
 =?utf-8?B?THRWdWZRN3NUanpBOStuSEY3YUlUdjN6R2FGdGFnaFc3ei80ekV1OUxhR25T?=
 =?utf-8?B?UTBEd1Q5Mkwzb1grM1NkL09rQVRqbGgyZ3o4clY2MDFEVFFIc05QMjQyY2Rx?=
 =?utf-8?B?eklzelBhSWFPODM5RnU4Mk5ReVJxN010RFQ1TDZJajBRRHB6TTVqczlBOWkw?=
 =?utf-8?B?QVFZaEhaWEdFTUs2emZtS3NrVWdyeGJmd3JLTWs2MFA5cjNYWXArU3lmOFRH?=
 =?utf-8?B?TkVTQk9mUEtMekxxQjVPSVk4c3d2SmVNOXhZSnBWdW1uQjYrWFBYbWJqMWNn?=
 =?utf-8?B?TStqcjRrc2ZPQkZ4YTdqaU5Ncms3ejN6ZnhyQlpaLzVDMXBoa3VUM2ZkTnF3?=
 =?utf-8?B?NUM5NEtGME50aWtIZU9kanJxSkFCYi9ubTNRQm1aNlZ2bjU1WTVkaGRhRHdr?=
 =?utf-8?B?ZGpqRHlCKzVaU1VYNUlFZUF4NG96VTU5OEtQUmtHL1RyZHZ6THRPL1o3YkRm?=
 =?utf-8?B?RTdDMHZDSnV6REFkaGlnSWg5QjBMQTRyUDduV01JUFNrU1dmUldEVU9aMXRO?=
 =?utf-8?B?U1VhZzlDTjZ3NFV0cWVZZG5NaEwvQ040d01SdG1OcUd5bFY2cEJSWWRnYTIz?=
 =?utf-8?B?aHU2cERQb29tYmw2TFZ5aVRzSzRRd2ZkalJLdUh3bmkzNThsamtWUnpaK0Nq?=
 =?utf-8?B?azlxeG5ONGlhUnArMzNmQXlrblhYZGp0L3c0R1Q3VWExNit4dklQYnloUEV5?=
 =?utf-8?B?TFZBeEwzSUtkTTJ2ZVNZOTJaQmViSjVmalpmaklDcHlwQ1BoZll2N0NFS2dr?=
 =?utf-8?B?RmhUODlkQlpaNU9IVm1SVFZMQ29oRGptWVhSZEhxWEloSDFMb21ZU1NvS2JL?=
 =?utf-8?B?MjI5U3R2eGVOczNSWnVzTW5ocHpUNTVtb1VTaXpXcTEzNHMwK3FSc1FCWmYy?=
 =?utf-8?B?LytCTnFjSDVxUVkvdXZHWEZ2Rlorc1MyNnZaV1hRWEozMmhiTG5JTDRoK3BV?=
 =?utf-8?B?czFWa2x0dFM2SWRKU3dva0VlZ2kyT1lrdHFQQnlRL00yZC8vbUs2UlJlN3pE?=
 =?utf-8?B?eksxSURCWjl4cUdUMnhEcTJySzhGM1lyMkRveTJ6N0plb2xTMWRCWmNBTHFK?=
 =?utf-8?B?bktieVBuYWhORHgzK3R5cWhpaS94SFJVSVVxZ1kzZENiZE42a3NFVHpoVUJK?=
 =?utf-8?B?ZU10Zllhd2tzbWhpRFdKK3ZoWDBDa1prRDJtK3ZDcUdRWjRONlJMVm00TTRO?=
 =?utf-8?B?dFBTMnRVOXZQTnFVdkpSVHV3a2VaWWU4andRNWtyWER6UWZJU0taT0cwVTlZ?=
 =?utf-8?B?Y3FHKzVhTXZSVENtRnRrWDR6OXJmOHpKUkZNRGI2RGlsQ3h4MUhsZXNHbW1M?=
 =?utf-8?B?bjQrVDNMdjM0QktGOHROUFUrTTNObjlLS1kwc08rdnRJUllYdWJBeHlQaVNy?=
 =?utf-8?B?NDhMVTcxUHdLTG5qS1pndmZPTzJlajY3TkVnWEw5V0g4cW1nZkFjaVFXQmZ5?=
 =?utf-8?B?MXRwdG5JMWZ5V1lNSDhpNlMwUHgxakl5bUVMb2FieUJJbyt3TSt5T0swdFJu?=
 =?utf-8?B?U05BdmlxNTJpeTBzYVRuOUpCeHM1Z2dQRzRBMmNqQmZnbmQrSGN3M1lna3J4?=
 =?utf-8?B?amtmOW1aMGNMbU9XUlFLakJiYUxCOFFNVTEzOTFKNHNCS2RGb3RHWnhNQStI?=
 =?utf-8?B?UHBiSitBU2x2bGdON3hIbFRuMllYTnVON2JKZEJMT3FxTDBHSTVUcDYxcEdF?=
 =?utf-8?B?M3JlYWRhUkxjK3kyb0hKOWZCQ3JFVW1JUWdkSlFvQmpxTzlWNWNxbm9HdmhX?=
 =?utf-8?B?ayswNlhhYTE5RHdpT2dnNlVDdEFSUDUzYVA4eWxtcDRqSjNxWHgyTm5nUURE?=
 =?utf-8?B?bVdrM3EvZEVvNjRRbFR6S1dPeVVCSm15U3VXRmZFczN6NHl4emhVdDV6NEtu?=
 =?utf-8?B?NzE1M0ZNMXpaNjdFclgvSWEzaHFFVnArMGhSeHk5b1MrQ0xBWW1GNCtwQXM2?=
 =?utf-8?B?dno4WmRlOW9OaXR6SStPTW9qcTBqWDF6UDhqR21idGFYSjNqZng2UT09?=
X-Exchange-RoutingPolicyChecked: H8iL3haUN6C0mkN+f6vcEIL9gvCsDwOQfuPGxKZUH7Dfk1IiIQG9ifdaqi5hTHaXZeijQeU6uiJt/bIKomMYmUr9KfCZM301RJayKg6MuMNaVIBykuVT7tl/dqwMaa3RDZ97ob2PXxwQWUyjZqu1NcgtLXdoUul9v5GnjkeclJhoFsLPMmUy/81mSn51VDtl/7op3uTZagbOhI5vZX1GKEiiBMzjFapiJ6n4UrlD03S1aXbdbrinbAeAs+LfZbAxbdewmzOASV/F2uV38xUVG9NyHLp/DzN/5mLShGXDZ8nPm6P6WDeIaoVwVC+ncVOxd/P3VxQw8p4zQ1pBKHjCUA==
X-MS-Exchange-CrossTenant-Network-Message-Id: dcc33694-42c0-4799-19a7-08df5f3d1437
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:33:24.8076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZGlrkcaaHn5YkIMUgZTMOThkHk5e7/eBZyLYQ4bgnEbm9Rj+EpJR43l6bved2PMEkQGP56H9Z7Pkl0Ch4QK87w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH5PR11MB880693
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/2026 08:25, Upadhyay, Tejas wrote:
>
>> -----Original Message-----
>> From: Laguna, Lukasz <lukasz.laguna@intel.com>
>> Sent: 19 December 2026 21:09
>> To: intel-xe@lists.freedesktop.org
>> Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
>> <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
>> Subject: [PATCH v3 12/13] drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE
>> relay action definitions
>>
>> Add the VF2PF_PAGE_OFFLINE_DONE relay event, available from VF/PF ABI
>> version 1.1, which allows the VF to notify the PF about the final status of the
>> page retirement, either when a pending retirement completes or when
>> retirement of a page obtained at initialization fails.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Are you not considering adding below ?
> -#define GUC_RELAY_VERSION_LATEST_MINOR			0
> +#define GUC_RELAY_VERSION_LATEST_MINOR			1

As mentioned in cover letter:

     The new relay actions are part of VF/PF ABI 1.1. The ABI version is
     shared with the PF, so it is not bumped in this series and the VF side
     stays inactive until the PF support lands and bumps it.

Lukasz

> Tejas
>> ---
>> v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
>> ---
>>   .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 48 ++++++++++++++++++-
>>   1 file changed, 47 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> index 055745978a1c..29216ce34fcb 100644
>> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> @@ -39,6 +39,7 @@
>>    *
>>    *  * `VF2PF_QUERY_BAD_PAGES`_
>>    *  * `PF2VF_OFFLINE_PAGE`_
>> + *  * `VF2PF_PAGE_OFFLINE_DONE`_
>>    */
>>
>>   /**
>> @@ -333,10 +334,55 @@
>>   #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN
>> 	GUC_HXG_MSG_MIN_LEN
>>   #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS
>> 	GUC_HXG_RESPONSE_MSG_0_DATA0
>>
>> +/**
>> + * DOC: VF2PF_PAGE_OFFLINE_DONE
>> + *
>> + * This `Relay Message`_ is used by the VF to notify the PF about the
>> +final
>> + * @STATUS of the page retirement, see
>> `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
>> + *
>> + * The VF driver shall send this message:
>> + *
>> + *   - when retirement of a pending page is retried later and finalizes to
>> + *     either `GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED`_ or
>> + *     `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_,
>> + *   - during VF driver initialization, only when retirement of the page
>> + *     obtained with `VF2PF_QUERY_BAD_PAGES`_ fails.
>> + *
>> + * The VF driver shall use @VF_PFN field to identify the page, using
>> +the same
>> + * value as was used in the `PF2VF_OFFLINE_PAGE`_ or returned by the
>> + * `VF2PF_QUERY_BAD_PAGES`_, and shall send this message using the same
>> +GuC
>> + * that relayed the original message. The @VF_PFN is always in 4K page units.
>> + * The PF driver shall drop the message if the page is not known to it.
>> + *
>> + * This message definition is supported from ABI version 1.1.
>> + *
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  |   | Bits  | Description                                                  |
>> + *
>> +===+=======+======================================================
>> ========+
>> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   | 27:16 | DATA0 = **STATUS** - final page retirement status            |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   |  15:0 | ACTION =
>> _`GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE`         |
>> + *  |   |       | = 0x0202                                                     |
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the bad page (0-based offset
>> |
>> + *  |   |       | within the LMEM range assigned to the VF)                    |
>> + *
>> ++---+-------+----------------------------------------------------------
>> +----+
>> + */
>> +#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0202u
>> +
>> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN		2u
>> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS
>> 	GUC_HXG_EVENT_MSG_0_DATA0
>> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN
>> 	GUC_HXG_EVENT_MSG_n_DATAn
>> +
>>   /**
>>    * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
>>    *
>> - * The page status, as reported by the VF driver in `PF2VF_OFFLINE_PAGE`_:
>> + * The page status, as reported by the VF driver in
>> + `PF2VF_OFFLINE_PAGE`_ and
>> + * `VF2PF_PAGE_OFFLINE_DONE`_:
>>    *
>>    *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
>>    *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be
>> retired now,
>> --
>> 2.43.0
