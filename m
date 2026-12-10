Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BF7606A336
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 08:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BNV+7qBd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D1481128B1;
	Thu, 10 Dec 2026 08:29:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C6A91128AD;
 Thu, 10 Dec 2026 08:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796891362; x=1828427362;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=VMo+UXkSVJkBcGDbJ+LrtMjh/UuOvlZGBUhsHP6/fuU=;
 b=BNV+7qBdgXuqL/mm7+WTo8a/8eMDy4la6sods8nvS0kjhv55kN4urMit
 k7ljjQDyh1p7ayRqsKmYvZyITaAz9qchxRDrSJyFo5+nHCZ7h59q0G/6m
 ossTVBwDY5TZZa77LELq7jJ+yp2ra26uNIe7tAnV2JOvTSYL+piVkZRom
 m5uTRtzdPxUmPvtvAuBzONyVFz1qoRY4Y97/pu/xs/Ot4JIR3Q2G9WSFn
 xfnK4Nwy14mNXJiefPtGisoKQxwaUmWgBdhvO6jgPgqNoGRsagYfxHYZV
 TWQ9te005MD1hA28FReD17Kkir4DL9Zn76NytMcElvL1wATQpoHMQmO5b Q==;
X-CSE-ConnectionGUID: y6gMtaTfRT2g1DnK1B/Gdw==
X-CSE-MsgGUID: umvjwcG1TC2J7C6Ad++DHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5891618"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891618"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:29:20 -0800
X-CSE-ConnectionGUID: /zKnHTEeQAe/tnl7ZjzPnw==
X-CSE-MsgGUID: laDTwWwyTwyu7kkJmBW2Ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7012213"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:29:19 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:29:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:29:18 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:29:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bfeBFtjCupxQpRNmtkGuCwBBl5GuZPRhotplm2S7HxQlD9wzJUkJKGtNYIOR4xVPJU2i6YfkMg5kxOjstvbnW6K8nP2LWpIicn4B3+V3yARE4xYCToWx/itzBmIUPt8BMhc40sx/XJeUNUOJtCUkYW1yPAqMWl2Acm0H4hP4/n788OxZa7kIHDH5+W9AwHckLbKYilyGyvsAO+96PVmAm85ubwlfg0IIiqr/pi4STXQff9Y8AfLAEAU72rennqySj1e4yzjRoypv6jGToy53c31QX3YvY7Wq+GMpWAp4bupRfsv0oj0igUIwALG6x/+FnfRu3faNrZ4o0qYq4Gtixw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VMo+UXkSVJkBcGDbJ+LrtMjh/UuOvlZGBUhsHP6/fuU=;
 b=thhaWT4eWkt5fG43J9MVfBXnEH3Erh7EoqG/717/tNKaZ9bn3JQ1JJl0dmt1zUPQuRcVIjtkFIIzSiCW6pdX3okPU0VMoce/pKHa7fcEJKjKLijt675hdjYd33uwFjU1tMmp2dellDsKtvUW/++iYZd1P/zsc+ReIq//uEYSZQAMlJIU7pjlhfKI7AI8Xcykp+2RwiJFE7U08rWf4pXZCp1xGWLpag8rS7O4Yd8aLH3z9/YcAETpQ4AEoiA5pJvvbA21CwMKozDzWA+vk9VPDwsxBoQNT5uG/nnZjymkqR09OLLcghZesyg8PosK4Lw9cXLi8+2BiD3SaMFcxueE4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CH3PR11MB7274.namprd11.prod.outlook.com
 (2603:10b6:610:140::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 08:29:16 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:29:16 +0000
Message-ID: <165684e2-f4b1-4e97-a336-82e835aee94f@intel.com>
Date: Thu, 10 Dec 2026 13:59:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 15/17] drm/i915/dp: Apply link training fallback to the
 whole tile group
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-16-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261210064158.3725998-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0131.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d2::19) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CH3PR11MB7274:EE_
X-MS-Office365-Filtering-Correlation-Id: 19be2477-9902-466c-e0fa-08df5697ad97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|261102123227099003|10067099003|261022113327099003|261021121427099003|261028144727099003|261021123027099003|261009223027099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|56012099006|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 6y6c1SDA15Dd5IiTjq8omtPxMnfdCZ2AcPKh9Coeq4yF7IOCurDuKxFHlOXWKlBfBZQQtkCmXqfKTJ/OW/X8Lq6EBy0dkgZOMuKUqGoLdD0gKLnFSIyJmUMrgrbC8JbaDS/QyfKln5jXyEYS3YqlvT0ILAPNfW5XsuV6MXoC41xY66u5AxC7l8dl0oVlONTcW+Y4gN1lWwwYn4E0SLFgxyFyLN+gUxGXy4mhlE0rJQsGg49qJkIWew8Ijtra1nijDTz3I0IJ6x+GjW81+d5fhUO1gwZXTREVIq+louxdHwJAF4zUDktXdamPjs4pKaeL4Yn99/kgoYd7jBw7CryKdBziJnYvU5irLNZYdxr/9/hGeJ1LAsQIPEg5XS//7bGpabHkMzsGtBU9Bm9D1cR4zCGgk/xizDyaPe5NiJpTtqmhMEPhjcuQUl19TMjtN9yqNWIX+8yz8+wt+YZYtYysOYLYGjQDjuSn4Ytc8JnreT1PDJ9odqH8T9KR+leBt6BItL4yzv6dgPqAbh6NYTF1/j3yjYxhtgME2fnRtJDcsMT/JH1kLDHcxD3YizR+BwSnauYIo+n/gynwfk1DTUtkAIyEh9W7e7Lqf/pftOz2TipJ9QXKCS21xX0Og7P/lRwVGPX0MHgbX/d9w6yZdcYTUl2avJO8o5v+/Jk5tgRPuns=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(261102123227099003)(10067099003)(261022113327099003)(261021121427099003)(261028144727099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dEVBUkZPRlJ2T3RlaW1yVElYQ29QNE9aamJpY3Bkalp0MEc1UHhTd2hvcm15?=
 =?utf-8?B?QXY3S1k4SmR2cmp2VWVEcGJhUmtHblgySnY5d29pVnVwSklLTldKM3d1elpM?=
 =?utf-8?B?Y0dOa0o5TktWNVdIVmhjc1pXWDRCQ09DSzM2aXFldFplbXU2UndBWlRLaCt5?=
 =?utf-8?B?V29RRng2VVhacjZwKzVyU1QzVElSSnBVck85dDRaV0pGaWVWNksxTGFrOU5U?=
 =?utf-8?B?K2pBVC9VcUl4b0xURzRkbnczcThVUDduUWNGMWtIQ01yRmFtWVI2V0N1ZDdC?=
 =?utf-8?B?ZXgxc004ZFcvVkpnRGdpUFpHdnlxQ2lUUzQxMkp5SzQ5L0F5Nzl4S0owWVgy?=
 =?utf-8?B?YkdDNzVsSGpQU3B2V0k4anJkaGk0NlE0RGlGWi82eWNMNUM4WWd1eDlETzFJ?=
 =?utf-8?B?N1IrSEdDc2doejEwdmtRdzlqWDBPb29OSjJQWUZoWDJKalNXd0E4NnNWM0pQ?=
 =?utf-8?B?ZmJxY3dKbWp2YldqK3g2V2VRNmpKQk84WE8yK09GMkxFandpZUMyYXRnOXo3?=
 =?utf-8?B?aDZ1MnJIWVl6NHlDUGZIVkYyVllFVStVcmVPbTVhcUZHTEw3NlJ6VU9oV2dm?=
 =?utf-8?B?SFpZYXhrS1JreWtaVEVKT1ZPRlVpZHdRZlVHeC9TVmhIbk9qaFFxMFhBK0N4?=
 =?utf-8?B?dWxheURFajE5aWxmcXJwa3dlQ3dPQzZvZ25ERzZiSGFTZG93SXNYUnUrOXRz?=
 =?utf-8?B?cDJNY1p6N1lwaVc2d2IzeUZsaEZrSWNqbCtkNHVRZERrZzIvZ1hHeG50NWJv?=
 =?utf-8?B?U2JIVC84RUhNWkl4cmNOcUR5L0lMUitZd0d2WHI5aW00NFBxeURpcHJhcTdQ?=
 =?utf-8?B?MGlzV0toSDF0Tit1UnRlcTE1OWl4a25acXVUQk8rN1VpV2d4Y3lhbmV2bDJO?=
 =?utf-8?B?dW0wdTR3LzEwTGdTV1hJbUh1NWJ0eHdPVjcxQjdBQkE5MG1RYnZISFRpS0ph?=
 =?utf-8?B?NHlDYUJUNHBvSzZwa1NQbnNONzA3TkxqRFFOb1RoNnpwenR3dDAyMTBhUFlv?=
 =?utf-8?B?RmVsanJJbi9VMVlHRjdTTGJIQ2JuNVo2Zy9qczYwY3h4ZnBkeS9lV0lJeER4?=
 =?utf-8?B?ODV2czdCQUZoMWt1RWFRRTh0T1VKVHFhbnQ0dTBQYzBtQWFwM0VUdVJMNThs?=
 =?utf-8?B?SmsvUnZNSjJuZjFpU1RJc0g2YkhjRDI3WWVOZ0lYdkVqQUM5Y1BoeUVRMWdk?=
 =?utf-8?B?ZEwwVW9SVEdqbTh5SE9jcVhtNEhuWGd0RVBvRDdlOVZSS204OHF6RitUMzhh?=
 =?utf-8?B?aE1jbnE0Tzc2ZUZ2alVHd2twTW5oMGQ3aG5SMDMvTXRKaXh1MGNvUGxNLzNQ?=
 =?utf-8?B?QmN1bVBjc2RLMWlQd01pcEZiV2RzWXNvVjA5UHVISHVKWXY5ZTRjSk9WdDBS?=
 =?utf-8?B?ZlFwNEFLK1c0RmlOZTFBVUtwT2tHV2tvUHFQd0tLRm4wNi9WemVZWHloLzZr?=
 =?utf-8?B?eURPaUxwY2RJSTdoSm1kT3NMZWVSMktFMnNzZDczQnAycGh4RGtJaWVQYUJv?=
 =?utf-8?B?NkN3c3RSeU00NHY1T1g0ZGpNajZ3VTNCU0I0OGR4b1ZLZzNBYzluVEt4T1Vk?=
 =?utf-8?B?NkxjWXNBWlZXNkZWSitxS0phSmM5U0tsK3Z4QjhhS2JNckVxSDNESUh5YVBT?=
 =?utf-8?B?eWdkRDlocDJ4QXcrSnhUL29FWXlHS0xPQzEram5vR3NPTmthUkJWQ2E5N2p5?=
 =?utf-8?B?UXhMellLOW1iT0c0eFh3bGpBR3lOTDkvdzlJZTBDOG9DNVc1YVFyZ1JoUThs?=
 =?utf-8?B?eWUzeHg4b2toMlhBYUlPU3UxOGJXMTcwd2YzaVpCNmNiSElSMk9NYzRMZGlN?=
 =?utf-8?B?MTJ6UkxVWmt0eC9wRU5jWk01Ync3eHJoYklRZk1YRlpGbEkxNW80VHMzUmsv?=
 =?utf-8?B?Qk5QUUpHVTdKcldPaDhXMjNOZEh4UUJaanQvUjJiSmVVUGV3T1k1b2dRL2xa?=
 =?utf-8?B?b0Ivck43YmVLRW51a3lIUWNoZGhpV1lOVm1JZTQyYlc2NjRiaGhadnRJNWJH?=
 =?utf-8?B?V0UvNGVNcXdVT1J0c1RINWVKSHZVMjVJTm51K05ZS0labzZCU2J6RjBnZmtp?=
 =?utf-8?B?bkxneWszYnA5TW9tcXNRVzJubXpsR0w3TlNDTGtkek9TYjMyNURBY3BWOVlO?=
 =?utf-8?B?MjhNQmlDRFduK1dPY1FqNDhaeGRaWVpTNllxOXNEN1VzNkkrU24zTG9KU0Nq?=
 =?utf-8?B?Y1ZDcHpOVndGMWNVK2RFOFN0SUI0dzhYQ3l3YTlFdTZqcndhd3I3bjdpQ0or?=
 =?utf-8?B?WDdRQThSRVduSUxCU1dtUklLUmlmV2hoUVVQZGhOK3JnL0ZpWThmdFgzVWRv?=
 =?utf-8?B?UE5Ba21lcGIvTjZJdHBHeEc1NWhkT0FPN2J3VDlNVllmbzhnQm1oMXovSEpi?=
 =?utf-8?Q?nZBoqAJ8DSrGBugw=3D?=
X-Exchange-RoutingPolicyChecked: i0OTh1AWNPXWhGEDM6+xxcPo0aAOkbI2kWHYpDjQACINQDfmhwrSoFS9XuaVkskWvagb5XUfAr2xu8g9pcPB79YgOCviXhbm9V+FWFTGJF+TILleXI/+EqGHz2KmvwA+V2TAVkVw8pt6YkzBpkiLLg9fB54wFeju3YLNqPag+cJPdvk0OeHtxiTr7+cXDYjEizT81ClFBbYnJTUG/0HdY/DRoDdiJpRa987Xs0n/C1SNXoCnvLp/KerJAsDpJusONUW1ssIzPMBOEd4ozuYslPSDvtCa87wX3h/X8oYveid5bMmK3Ej7mSgJ06u5VH1yoMKJBsS6U8YuO8tjxKKVeQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 19be2477-9902-466c-e0fa-08df5697ad97
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:29:16.5171 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YrWoZ1PRaFJCkoBo4g/lOJghWSjBhZprOEzcag9FLWECH4OjuJ+iDSJZ3/g7fuVK5aqyvmMlHLY+TnJfX0e3LN7apBwQLhjWnqSkVqGwo9g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7274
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/10/2026 12:11 PM, Suraj Kandpal wrote:
> Link training fallback only limits the link of the connector that
> failed. The next modeset then trains that tile at a lower rate than
> the others, and the tiles can no longer be synced together, with port
> sync or with pipelock.
>
> When a tile in a sync group falls back, apply the same max link limits
> to the other tiles of its sync group. The tiles are matched through
> the sync state of their CRTCs in the commit, and only tiles that are
> part of the commit are updated, as their link caps are serialized
> against detect by waiting for this commit. A tile driven on its own
> keeps the fallback to itself.
>
> Once both enable passes are done, queue a modeset retry for each tile
> whose link config is now above its limits, the failing tile included,
> so that userspace gets the retries of all the tiles together and they
> all retrain with the same link config. Doing it from the fallback
> itself doesn't work, as the tiles are enabled in two passes and the
> retry flag of a tile that isn't enabled yet still belongs to an
> earlier commit.
>
> Only DP SST tiles are handled. Sync groups are only computed for them,
> but a sync state read out from the hardware isn't limited to DP.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v7 -> v8:
> - Queue the failing tile's modeset retry with the other tiles once both enable passes are done (Sashiko)
> - Only handle DP SST tiles in the sync group helpers (Sashiko)
>
> v5 -> v6:
> - Copy the failing tile's limits as they are again, as all tiles belong to one monitor and advertise the same link caps
> - Add a TODO for sync groups across links with different caps (Sashiko)
> - Queue the peers' modeset retry once both enable passes are done, so it neither hits a stale flag nor gets queued twice (Sashiko)
>
> v4 -> v5:
> - Apply the lowest max link limits of the group to all of its tiles (Sashiko)
> - Queue the modeset retry for peers directly, so a stale retry flag doesn't drop it (Sashiko)
>
> v3 -> v4:
> - Match the tiles via their sync group and queue a modeset retry for them (Sashiko)
>
> v2 -> v3:
> - Spread the fallback in any sync group, port sync or pipelock (Ankit)
>
> v1 -> v2:
> - Only update the tiles in the atomic state (Sashiko)
>
>   drivers/gpu/drm/i915/display/intel_display.c  |   2 +
>   .../drm/i915/display/intel_dp_link_training.c | 113 +++++++++++++++++-
>   .../drm/i915/display/intel_dp_link_training.h |   1 +
>   3 files changed, 114 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 30ead7ac459c..acab3d62508f 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7367,6 +7367,8 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
>   		intel_enable_crtc(state, crtc);
>   	}
>   
> +	intel_dp_queue_sync_group_retries(state);
> +
>   	/*
>   	 * Finally we do the plane updates/etc. for all pipes that got enabled.
>   	 */
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a6..79ab4c054672 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,109 @@ int intel_dp_get_link_train_fallback_values(struct intel_dp *intel_dp,
>   	return err;
>   }
>   
> +static enum transcoder sync_group_primary(const struct intel_crtc_state *crtc_state)
> +{
> +	if (crtc_state->sync_primary_transcoder != INVALID_TRANSCODER)
> +		return crtc_state->sync_primary_transcoder;
> +
> +	return crtc_state->cpu_transcoder;
> +}
> +
> +static bool sync_group_tile(const struct intel_crtc_state *crtc_state)
> +{
> +	return intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP) &&
> +		intel_crtc_in_sync_group(crtc_state);
> +}
> +
> +static void intel_dp_tile_group_fallback(struct intel_atomic_state *state,
> +					 struct intel_dp *intel_dp,
> +					 const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(intel_dp);
> +	struct intel_connector *connector = intel_dp->attached_connector;
> +	struct intel_digital_connector_state *conn_state;
> +	struct intel_dp_link_config max_link_limits;
> +	struct intel_connector *iter;
> +	enum transcoder primary;
> +	int i;
> +
> +	if (!sync_group_tile(crtc_state))
> +		return;
> +
> +	primary = sync_group_primary(crtc_state);
> +
> +	/*
> +	 * TODO: The failing tile's limits are copied as they are, since all
> +	 * the tiles of a monitor advertise the same link caps. Once sync groups
> +	 * span links with different caps, take each tile's own caps into
> +	 * account: pick the lowest limits in fallback order, cap the rate to
> +	 * what each tile supports, and handle more than one tile failing in
> +	 * the same commit.

Sashiko flagged copying the limits as they are when the tiles have 
different link caps.

Currently we are not handling the case of tiles on different PHYs, like 
C10/C20. But that is not handled even for port sync, so perhaps this can 
be taken as a separate series.

When sync groups span links with different caps, I think it would be 
better to limit the link configs to the ones supported by all the tiles 
at the time of modeset, so that the fallback is consistent
later.

For now, Perhaps we can update the TODO to say that copying the limits 
assumes the tiles have the same link caps, i.e. they are on ports with 
the same source capabilities, rather than saying that all the tiles of

a monitor advertise the same link caps.

With the TODO updated:

Reviewed-by: Ankit Nautiyal ankit.k.nautiyal@intel.com



> +	 */
> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
> +
> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
> +		struct intel_crtc *iter_crtc = to_intel_crtc(conn_state->base.crtc);
> +		const struct intel_crtc_state *iter_crtc_state;
> +		struct intel_dp *iter_dp;
> +
> +		if (iter == connector || !iter_crtc)
> +			continue;
> +
> +		iter_crtc_state = intel_atomic_get_new_crtc_state(state, iter_crtc);
> +		if (!iter_crtc_state || !sync_group_tile(iter_crtc_state) ||
> +		    sync_group_primary(iter_crtc_state) != primary)
> +			continue;
> +
> +		iter_dp = intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_limits))
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
> +				    iter->base.base.id, iter->base.name);
> +	}
> +}
> +
> +/**
> + * intel_dp_queue_sync_group_retries - queue a modeset retry for capped tiles
> + * @state: atomic state
> + *
> + * Queue a modeset retry for each tile of a sync group whose link config got
> + * above its max link limits, because another tile of the group fell back in
> + * this commit. This is called once all the pipes are enabled, so that the
> + * needs_modeset_retry flag of every tile belongs to this commit.
> + */
> +void intel_dp_queue_sync_group_retries(struct intel_atomic_state *state)
> +{
> +	struct intel_digital_connector_state *conn_state;
> +	struct intel_connector *connector;
> +	int i;
> +
> +	for_each_new_intel_connector_in_state(state, connector, conn_state, i) {
> +		struct intel_crtc *crtc = to_intel_crtc(conn_state->base.crtc);
> +		const struct intel_crtc_state *crtc_state;
> +		struct intel_dp_link_config max_link_limits;
> +		struct intel_dp *intel_dp;
> +
> +		if (!crtc)
> +			continue;
> +
> +		crtc_state = intel_atomic_get_new_crtc_state(state, crtc);
> +		if (!intel_crtc_needs_modeset(crtc_state) ||
> +		    !sync_group_tile(crtc_state))
> +			continue;
> +
> +		intel_dp = intel_attached_dp(connector);
> +		intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
> +
> +		if (crtc_state->port_clock > max_link_limits.rate ||
> +		    crtc_state->lane_count > max_link_limits.lane_count)
> +			intel_dp_queue_modeset_retry_for_link(state,
> +							      &dp_to_dig_port(intel_dp)->base,
> +							      crtc_state);
> +	}
> +}
> +
>   static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *state,
>   						     struct intel_dp *intel_dp,
>   						     const struct intel_crtc_state *crtc_state)
> @@ -2003,8 +2106,14 @@ static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *
>   		return false;
>   	}
>   
> -	/* Schedule a Hotplug Uevent to userspace to start modeset */
> -	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
> +	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
> +
> +	/*
> +	 * Schedule a Hotplug Uevent to userspace to start modeset. A tile in a
> +	 * sync group gets it with the other tiles, once all of them are enabled.
> +	 */
> +	if (!sync_group_tile(crtc_state))
> +		intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
>   
>   	return true;
>   }
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.h b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
> index 581f2361fdfd..559ff1533393 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
> @@ -44,6 +44,7 @@ void intel_dp_start_link_train(struct intel_atomic_state *state,
>   			       const struct intel_crtc_state *crtc_state);
>   void intel_dp_stop_link_train(struct intel_dp *intel_dp,
>   			      const struct intel_crtc_state *crtc_state);
> +void intel_dp_queue_sync_group_retries(struct intel_atomic_state *state);
>   
>   void
>   intel_dp_dump_link_status(struct intel_dp *intel_dp, enum drm_dp_phy dp_phy,
