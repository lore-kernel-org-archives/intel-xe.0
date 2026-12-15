Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E999E606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 14:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k7u6gT1U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADECE10FF44;
	Tue, 15 Dec 2026 14:00:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2919610FF4D;
 Tue, 15 Dec 2026 14:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797343212; x=1828879212;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=uEIrPErbI/Y0r2DdSor7fBXs4h9gqVYRzzgq0T4DxT8=;
 b=k7u6gT1Ua+CQqG+2n/rMaTvw7qn5gk+9IXyyhOZTjLBZlpBZy7oy4cC3
 twGaknkestcC2J3YapdLeWWFqpySI9l1gOulrlWFMIDIrNZOS1TqYuxgZ
 9hA1usnXmzB91PkN3OjZKN8tb5fgB0QruTJ6/BV8fUYhBqInNV7IcxAY1
 i0RB+Sr8TV28ip5lX08bBqE7Vcl8PDmEzsDD9fLn22Wbx7JPTYHXbZI0J
 sVtpMg1Tbh32Z2LzUj/beXJ4/i5GQswtPocR7wpgKBVNwHtKsmVFbhuQK
 oNWX79oOn7nqLgouw4vAAvG2rwojVmJqyA7323XDMFlz1AKRsIOP8Z/ML g==;
X-CSE-ConnectionGUID: 5nVaEkSyQw+dQz+krnglqg==
X-CSE-MsgGUID: WQGCXJj+QUyeeYR4SpCujQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6419505"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6419505"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:00:11 -0800
X-CSE-ConnectionGUID: eKFPqLQNRQiYIdpfxgK61w==
X-CSE-MsgGUID: mVMlgi5RRWWVY0cMiQhHog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8559399"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:00:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:00:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 06:00:10 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.0) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:00:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XCKljIJa6QOyRtkBQZRJruZiKoA0c2ts8UUbIbafrUm+uRMbKzjaL8pts7LLp7R+jvr0ljPWs8E9VUfPnhUS/zW43AXUQ7PfLkC+ZVe3877V3A3LH/Ag1nI+tTVDOu3VMrySJnyZE84Ueg2xaAHtXFmbo7TDgOz69NRTY600/edqdcMad9JkFz2WO2g/RFtpXUFZXqsCfa5UHsVrm4JiBxl19+4K4dmYncAzLc2lK+EM5h8xbGU5CKSc/wa84PgoLzEBBUhSZy2cCqdSYojE/J9SXP9Zxuk1mckLWu7fZfqvbMpl2QxySEEfF1R8e4bOILB+tt6yE/hn9k0iaAmljA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uEIrPErbI/Y0r2DdSor7fBXs4h9gqVYRzzgq0T4DxT8=;
 b=aFB4vEkdiLGCc+ux1YZ1OBoENXrt0mQe/4adoNJaugLlZtm1OY5DtmwdHouMTBAya+/Ygz8HrdHOT1mvDhA1alir9rmEsOt1TsRN8Xu0KvqX1L0xUTgOAgtiyCeQeYGtQMggwfBuiL7kDhSQt6mirViFgR0s2DK/MVVWfNfwKFZboYGXnhW4z92wXWODOC+woXeLuleja2hBazN6+j2JRR1gkbH7LSYUDGnPLUNutcfK44hEiZNREcSMhLG2Mb9WqJMrVJE0ttjql17EB3DRnOyiCbvffrROB7Q767nNRopR+Xf661QZIgtlf7RTYwtRKCaBxNV+TivQoSzC+jssfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DM3PPF58BF5162C.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 14:00:06 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 14:00:06 +0000
Message-ID: <eca55954-9de1-4736-a8c9-e38d0522a394@intel.com>
Date: Tue, 15 Dec 2026 19:29:59 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 10/18] drm/i915/display: Add HAS_PORT_SYNC()
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-11-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261215032321.1614255-11-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0216.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::12) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DM3PPF58BF5162C:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ab5a44e-a8c0-4c24-ca3c-08df5ab3b958
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6dJ7CRwG2e4kt7rN1ArO6q9bn9isEIaoYV7hI3qoooJgpekVtkQ4oPLcGEP934FRrQ8hdm6+N4zVbmkn4P3ZsbZWWIoqsua6xYf0H6aqUJcUiSTAG573dTt6B5FvexdRFrcIvR2aOOY6nCCJAOqBg5g/KMigS8FwWHt/8cYSJ4y18KgsMXKu9tpoRQ8ggDMW12tJg5LmnN9fE18Do/19tpFp5UMmuBctoABI8hCGqZIZenfdF74+cmNVkRBGdJtrIP5FG4MiCdrRuG34r0HuXjRRIIBfRR3gAIi5J5Bysp0/+J2lxYhezy43bzWBtsdwcfylEFOCzKK7CKburJ6+XnQkbuKMqDhQPLJILAKeE4CjGbwZLnReiqjoJHz9BzF8g1KU7ZLr/mZ3JYenRSvCMaRyQuHCtB5iQ4VYcCjMNOZpyLl63WRSUkHOGHZrmbxslZ3B6igJrT6WnRLv5XkBMh57+covTAy8HW43pZXr0ceS+HgKT/dx9OXzjNty5ftU1as1qPw8LBVx8aSFiBAOgOrklgOWFq0+/4rIaRy269od2jWsOFS75odMxARnLHcEvtBWuVc6MLUfVrOYbJo6v5mfHwrxN2odtCw0hNULEJzB+MJZW/ASr3tM4tWgj6iarKJJBmVyVLl4TW2JO2qfoTv/PEt6u/OhEcxopKTj8Rc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K3AzK0tNU0o2cFU3aVI5WjhqYVh4TEF3cldLMmVGQmZjSEZTeDZhOWtlTWhS?=
 =?utf-8?B?eXdzdEljRUtMRXpqMkxEa2dxd1Q2TEk3YUMwaDZKdVNPZnRaUUt3bVB6Q3Rq?=
 =?utf-8?B?NXlBeXpWQWNHTEk1cmNIS214aC9vV0FMbFlHMEhlblRRNEZtNG9vcUNvTEFO?=
 =?utf-8?B?S0p3Y25wVVFUY0NHRVAxTnBJOHB2eERWNVJzLzJaNVVPWVQyY2Yvb0FQSWNl?=
 =?utf-8?B?bElUU0hJSTRaaTQ0eDNpTnVxNk1EZk9rMVFRRFl6V3gwdEVOUUR1RVFCa3gv?=
 =?utf-8?B?MGlMUEYxV05LbWl6VXZoSUVEbUtFeVRTTEYvMWlEeEJ3ZDRkOVNVYWRZTG1z?=
 =?utf-8?B?OUYyRy9QY0dmcHhjTlVnaUZSMzJKcXI4RnVIT3ZJZVdQMEN0eUcrekR3a1Q1?=
 =?utf-8?B?c3hmajRqSDNzVEtaMWJjeVFPdDR1VDJxdG5VcTZMenVET0FyOEw1QjZCUXFt?=
 =?utf-8?B?M1dZYllhRjNIbW5SRCtpZmJkSDdXRTEwcUpRU25neVIrcUwwL3dVbm8vdGVR?=
 =?utf-8?B?OUpRd1lTaHUvRDczZE5NVTZKM1FWWGFkeFprRTlLK04vZFMyZmNOb3MxOWRT?=
 =?utf-8?B?a1M5ZVhrVy93b2JGdGZZUWRKSG9BdHNuQjRocXRIRytxcC9id0c5ZzFQTk1h?=
 =?utf-8?B?L0t6TjRWUjNoTU8vQTE1ZEY2Rlc1TU95ckRMQ3QzN0xCVmF0WUs3dEl5dmFE?=
 =?utf-8?B?REZCS2RlUVRDcDBYUGNkWWV4a1IxbEhoc3RQdTdtQk56UXl6b0UvdWhzUlNL?=
 =?utf-8?B?aFBRMUliN29rdHNiN0RtWW9nRlAvYW53L25tazBaTm1lOEZEaVB1cDlBR0hB?=
 =?utf-8?B?TmtUdmhEdW9OaXJhNTlja0s5MXM2VTBXMU1LbEp5OEhCRGxxL055bFk4QnlP?=
 =?utf-8?B?VExvK0NhUGo1QUJHOElDZkNUQmNDYjM2NDZSYi9POUx4bXNkNE8rZjlMQjNR?=
 =?utf-8?B?MkZPdVkybEJ1MExGWFdVOHN2OVRQZzJVWEJRcFhXaGRFbStOTERvNlFYd0Y2?=
 =?utf-8?B?QlJFbzhKVUxoT3psTkFtSmhtVmE2TGM3YkRER3VYSFlEeDUxeDdiVlF2T0hz?=
 =?utf-8?B?S1ZHZjhhcHowNXFRSmczd2p5R252UGppckNsOEhhSno5bytaQzFPK3BvUDRu?=
 =?utf-8?B?VzVtK3I4RW1ucGpFTHVvcmwycDludlVNQnRMQVF5Q01uK3krYVo5M1FKY2Zs?=
 =?utf-8?B?TmoxUE1EeHRTeVdIczZXMHdFY1l3ZmpWcERSdk5YMDBYd2xoelpBTDliYWJN?=
 =?utf-8?B?QjAxelhuTXR6N0RYQjFlR0VkOWl1N01Jdys1Mm15MlhoUXIxdHhwenIrN1Jr?=
 =?utf-8?B?YnM0RVo5WlZ6UU13bmF1V0Jtcys0WW12cEhnVVJqUWEyanFwclVjNmR0SmN4?=
 =?utf-8?B?dFliT28xVm9Ydlo1R1dpcVVXV2ZaZDJOVk5jMVROOWhuMmJpbEcwM0JvR20y?=
 =?utf-8?B?T0JDZzZyUU1TN0FWMm5QenROaHVVdzVpamhqVUlEVGk5cGZnRnM4VkVzWVQ0?=
 =?utf-8?B?cE9BQlRrc2NsVDdIVzJ5M3ZCWXBFSFZ4bHl3aTA3Qnpadkh4UEQ5cHh5M2tz?=
 =?utf-8?B?OVp6Z3Z5VlI0VkFFaFJqY3hNaUYyYktJbkVvM0V2c0NxVXloWmpwamVDbzNz?=
 =?utf-8?B?RVZaeUIwNyt4R1ViOXB4NTNabzNXZzN1NHRzc1ZoK3phSy8yNWRCNzgyWU4v?=
 =?utf-8?B?VEg0VUZkaG01OU1PbUdFYVhKdXYvMkdSRDUxRHd6akV6YWV2RXc1RG15MDlJ?=
 =?utf-8?B?V2dkV3htR0xLMmMxRTFtRTNyUy9wSFNreUJGOFBwS2YwNEV6RmtXOFIzbXhI?=
 =?utf-8?B?NDc1YktEbEU0VW8wRTN5SDJyVUhHbjIyWXUvTXF5VnR4TkFQYyt5eWFKRkE2?=
 =?utf-8?B?SVlPMzlxREpqVlU4SXRaanhSMjI2N3RpK1cvdjRON3hyVkMyUVlEQi9GODVZ?=
 =?utf-8?B?bDdJMUhyd1V0ZXV1OGtZWHZsYitaOEpLTmhTL05LVDlzU2ZuT01UNWhndmgw?=
 =?utf-8?B?aUxOMG5vdGxhMkhnRGhYS05KSmRjUE1iK29hTzBQejA3aWlDaThDc0kwbGd0?=
 =?utf-8?B?WUxWUXN0SmUwYktkbVpmVFVsZXJLVkhyQUdEU2s1b0tMR2VHL2tlbkRudFhG?=
 =?utf-8?B?eU4vdjFJSEN5WGVjdlp1MEFLSDBtdVJMSm1IMktkdldZZXZXV3V4b0hzbCtw?=
 =?utf-8?B?ZG9YOTRibkt3elEyVjhiM2JuS3U5S3ljb0I0WlhGYVZIazlZSTNvVjEyZGtE?=
 =?utf-8?B?bDk1c0FsS2dpN3hsS0hWaGtvd1FRTzJGYUptV2kvMm9VckdwN0xhTGtoRXNz?=
 =?utf-8?B?TVFlQmRGNFNlOFdMVmFub1VVeWdtMHpKMWZGOWRQRWZjcGlYNDFQWHVLM1hQ?=
 =?utf-8?Q?X1jAI8/VjiDT/e88=3D?=
X-Exchange-RoutingPolicyChecked: adE4zxsaNZmmMR5+UspOIVfAgi3QHDJNKS7+p8GOGpqOQZ7nHB6spVLUNoXFzJ+QWInlzoU7t4FPZrUp/uDVmP+bJ2q8e818umn/jUUlV1WZ/X/k/AWwA9v1cVU5UBuYzPzyKIbSyNkVzDY6QxGcierp+uLK8+Lr0tLFN0Qoug97wDgRAR0YkB2DS6TTLLaG5N/7xAfJCJgQY4iozAQkWvrO+E+F0OHq2/2yGFs20/3C0msQED7rUNEDV+zgw5DwKZrXYeY+IPqFdPi0yEE5FZF2bHKaLHhKf4y1GdG2O5j5u2l+zY4Pumo0BusdxXDUyKROKeGsxh46R6h9ttgx7w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ab5a44e-a8c0-4c24-ca3c-08df5ab3b958
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:00:06.8330 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IIuStvdL6BIG+Oe0Q5D6YWdMhLEYnknA2pK44LuK+Z0aa8pZ09AJJHhKof8lOWgWUDZg+e0XXd3asp9dB3TtaLz6BRjgUNX4b8NMuOV/ivM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF58BF5162C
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/15/2026 8:53 AM, Suraj Kandpal wrote:
> Add a macro for the platforms that use transcoder port sync, instead of
> open coding the display version range where the port sync group is
> computed. Pipelock is going to need its own check next to it.
>
> No functional change.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_ddi.c            | 2 +-
>   drivers/gpu/drm/i915/display/intel_display_device.h | 1 +
>   2 files changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index bdb8a568f9e4..c1d920b7c502 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4677,7 +4677,7 @@ intel_ddi_port_sync_transcoders(struct intel_atomic_state *state,
>   	 * From, xe3lpd onwards we have defeatured this with reference to
>   	 * Wa_16024710867


Just realized that this comment is stale now. Not due to this patch but 
due to the commit where port sync got re-enabled for PTL.

7b308d9d496d ("drm/i915/display: Allow port sync on PTL")

Perhaps we can fix it to say that this is defeatured from xe3p onwards?


Regards,

Ankit


>   	 */
> -	if (!IS_DISPLAY_VER(display, 9, 30))
> +	if (!HAS_PORT_SYNC(display))
>   		return 0;
>   
>   	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
> diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
> index c6a5409e2db0..769a634f5a7e 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_device.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_device.h
> @@ -196,6 +196,7 @@ struct intel_display_platforms {
>   #define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 35)
>   #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >= 35)
>   #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >= 14)
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
>   #define HAS_PSR(__display)		(DISPLAY_INFO(__display)->has_psr)
>   #define HAS_PSR_HW_TRACKING(__display)	(DISPLAY_INFO(__display)->has_psr_hw_tracking)
>   #define HAS_PSR2_SEL_FETCH(__display)	(DISPLAY_VER(__display) >= 12)
