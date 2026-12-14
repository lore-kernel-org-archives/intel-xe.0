Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BD0606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 12:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WHMBA1p1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7175010E797;
	Mon, 14 Dec 2026 12:55:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0127C10E1DB;
 Mon, 14 Dec 2026 12:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797252914; x=1828788914;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=lizwK4SBc8b7A4SXsqEFj63YNNcnSL4aqPBz4d6rkc8=;
 b=WHMBA1p1s6HPW4qOu83zTZKuz7JKAtlPj94eCcUiUSkmfwwXwzBvA4SN
 4DTkuoss2YsZbHAgbzClT5NnJA55bBubPtJuY+oBOalpL0BRxcXppvz5T
 i5w6uGLIYt/gZx2uKuDRochS/mB25z9FiaqefGdwV/nYzac+0Fvwx9P0s
 nEOpYQw92X5k2SIuk9G4dWipa0treJpXZbYz8OCLLXsbAHKPqpGucEITc
 a9qXrnscFd6ush6wNwlyvX1X4J4h140F53qW8BhMNQlACenYAFH55Q2/K
 6xP/fK+uxQH/wTJJ1i6MEhAbcv491N9crWFaOUXhht3fur/+Q0FqTEPod g==;
X-CSE-ConnectionGUID: FVLjIFJZRdG4r3D8ix1IOQ==
X-CSE-MsgGUID: L68mthFkTVe8sZXaaDctMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6223454"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6223454"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:55:13 -0800
X-CSE-ConnectionGUID: gOu1PdGXQKu3lVrpz/d1Lw==
X-CSE-MsgGUID: Cgf2xGWOQamNnI5fIjOSVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16565900"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:55:13 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:55:11 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 04:55:11 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.29) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:55:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzjLDH+iarvXDv10coFyA1iUsZotur2JGRXTaq/WM69v/jX0bl+hokylwv4RLCWc0euCBlNCtu6LbNEkq29J8P5Pi4CMMzd69/FoWrr+1uPRWjXGHq0Z+BVO2ltw25KA+ymTRdulwbYQCfNig2O3bAcz9xK8VzPPdljs4ILFmk2VvOX+KxMpmNUA0PeUugaB7ITfGak4urPkG7u1/sLDajVP7rFLLq6av8cZUM7BZrW0kfh1TQ+VsTsR6U6Zm1yZXhXMdJovq+iYq4ARjSlKI5k88CVNAC73Ps8Ri5vREqyBJ2e855wo+ZZWh13myr3RvY+J360Y3os70qCmLFe3sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lizwK4SBc8b7A4SXsqEFj63YNNcnSL4aqPBz4d6rkc8=;
 b=o+P9gcC5HfSk7/GlEVRBqJ/BlaeAuEQtHqf6a87esUH/DXlX8FeQaIP5JgkXrSPsMpluQbKYfMxNaDoV9WQKoEDoiyOrBU//GDJDatZ106QuAsKcaIL0ZXF4CAN/A096TSgyQx/Nr4KJfZJ5kKGd6USOTAbdKpW5HcVm86XB55sbpiSs8DN+Xi+Y0si94npNeFCpHbulmQ0S6b/51ZjZRo763EzX6Fcg4/gSIyO6LxRQK+hT1awjq1477NKVFAwswlgbwsV1/9QI+zhSYaDIzvPnHHgVMdfNEU5eh00tcEbewrVGpDjSogC1pAOLXyS1OimsCBqybWXVBmgChjFWFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH3PPF5F1DBD8A7.namprd11.prod.outlook.com
 (2603:10b6:518:1::d26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:55:09 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 12:55:09 +0000
Message-ID: <f7482d34-376a-44ac-b706-ba2ef0f69e13@intel.com>
Date: Mon, 14 Dec 2026 18:25:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 14/18] drm/i915/pipelock: Allow pipelock on Type-C ports
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-15-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214050503.1231136-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PNYP287CA0093.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b8::9) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH3PPF5F1DBD8A7:EE_
X-MS-Office365-Filtering-Correlation-Id: 93541cae-ae4b-459e-35f4-08df59e17bb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: aYu0/BZIGG/2BgZcm4sMHBhFdLw/Zi3/kr6/EhqCE9J6RboO7N0DPXKBhDwu2In9nXCGaZgq1flX7Uh9OvdqGLBRG9s7kVJz0gSzVVdi8d0kUcu/w10UuB9X0sVf950S6WUOhUCXlho2WiGO0cGunug5AbLrIlJ1rSgak5SYjXHkZs/9ehNVwhx0paBrUC8YHnF890A+pW7FFEtB/lD4zJPmFi+nxea+7Z55Sbh798ao9jJTo6L2Abl4S5Sm44c9YzTICo3UR90fWCXQrvIwatsUzf8ZaB5nIBlaG1L/dx4U2CSWc4KiHFrzRRJ3k5AqZCk5LD7Gi5KDfWuCxvkmOEv/Tb6KSr1ZxspzPZ1a6P2SbbSD266KvZgzKsJD3yNt29hBJ7uTiTOSQbyV5oKGn0PWcRpSfVPUPnoDFizL5JhVEF2TLgKysPyGO1WB3XAjwMrEFq/YbRA7gEkPPq1QgQ0miHwPYTVaRvK8lgl1jBFua6Trn6V2FViJdluz7UNpRQwTMXKXdAGlsEZkrhJgsbqkygga0VXlh4mJjtkNxXHTKsDDiaNmkcWtXi1KBizFKRTyn4a57ORW3buV8xgxLjuPQKghW5DJ7Dkeo5W4ft+MwKRow3uNermg4uwIMYtXsu59aZMYyNO6LHbjc1ZwaigQtS9521iUAFqoievWlTk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b1FMNDcxOUZxTjlhY0lxc1NONkFhSGM3bDMzL3gvY3FDbERqdTlIa3FFRmVn?=
 =?utf-8?B?akozOWFTVWdKNHNUSVpPUFZQSW1zOUpVcGRmUUhYaTVrUGdkcG1Eb3hTY1dR?=
 =?utf-8?B?VWRta0thank2UVRrVE5lR3NGaHppWXFXRGhVaXJyZEhrTGdqVkxlZlRZU2Vp?=
 =?utf-8?B?WmIvamxabjR6NkhNcXdTaEs5UlF6WTdpNnN6eGFTc0VYM244cjVHb0dtRnUz?=
 =?utf-8?B?UXljY1RpVmxwYzdyM0RrNi9Qdk9POFA2N1F2eUVsUzE3ajQ3T2FKYmdlSmdr?=
 =?utf-8?B?R3dnZURPOFAwalpaYktBNmdVU2dYSHFFczhiMDhYMmo5aFVwbXNWMm93dGl3?=
 =?utf-8?B?aDArWDgycjI2SEJlNmhmcEJYWjRLOFp0RFFRcDlvdFBkeEYzNDQ2eHE1Y0c3?=
 =?utf-8?B?eGw5WkgwNTFqKzc0dWlGVHNDcytmdjBVT2ttVUs2SlFRZjJxUVNWYVNWdzJT?=
 =?utf-8?B?RDg2ajNMSkttWU40bEVnMWxNWmZNNENKd21oejVpRUd0WDVHaXNlY2JuOGxn?=
 =?utf-8?B?YkJLaVVmU2JHTkx2NTB4ajVrbjRORWhXT3U1TExvSXUzTUUxc096dy9zZGtt?=
 =?utf-8?B?NnY1UEVSUFk3dGJNVWFWRTI0K21zVlZMQy9YSENwdE5GbHBYRGQrUDBLaHhx?=
 =?utf-8?B?UGpPd0JjS1dYc3g0UzlVdjZmaDZZbTR5Nk9OL2o1M1owUDdremkwNWZzZ1pV?=
 =?utf-8?B?emJqZmZOcEU4by9YWVFoYklWNTlEeE1pOXU3eDZpeUkzeWZIR3lXVkhpc0hj?=
 =?utf-8?B?OGd5VzRLRnlhWmlaclV6OU9NeHViWE1aNU1OM3Bhb1FVY1Jsa1lWOHp1RWcy?=
 =?utf-8?B?aDlOS2dVcFBJM1Fsc2FUMFNvaTVVOXU4REdhMU16dzhCZE91MGVFWmJMb1Vm?=
 =?utf-8?B?QWJuWVFVdkNZb0JXdlVpUkV4RkYzTEF1YkVuTC9uWjdKRmxnb0FaMHdNM1o4?=
 =?utf-8?B?eVlaNFdQTkZDZVBmbHlvUzhTSGZvcjNvZVFFbWhiZS9peUFSTTYrUDJsd1NY?=
 =?utf-8?B?YWZSQkVtcjFHWnpLYUxwVTJYb3BpdTBFM2NJaUlLb09Mbms0NmEwMnRVT2x3?=
 =?utf-8?B?aVE3L1pIMVRNY2ZXY3E0eTZnS0s5RkdJbnZXS0cvNlI1S1lCMC9sL2RpajJi?=
 =?utf-8?B?ckp4WHE3NitFSlBranQrcEdZZEFnZ01UYjdqeS9nK0FVa2FYNjVDNDRpdEFy?=
 =?utf-8?B?OEFONE5JckJ4QVYyWnVER3ZFS05oTFRLUzkrRDJSV3o3OW1ZQVU3TEl3VzVL?=
 =?utf-8?B?VnpXMFo4b1J0NGJzUUcrdjR4Tk9pb011OUowcmdYb0hETFV1WXNCdytETldU?=
 =?utf-8?B?V2Z6RUlNQW5NUHliRGZhNytHQS85Q0kzQUs5QnNxcHcwbGRXM2l1RDJ1U2dW?=
 =?utf-8?B?QmEwZFVsb2RCWDNkYkdHY3ppZzhEV3ZsblA3TGYyYWMvSmpHTG5OSUxuaVU1?=
 =?utf-8?B?blBTaEQ0YlhvUlBrcGZDR0VuRGVxY00vZFcvdExFc3JhcEM0NTl6WXliM29I?=
 =?utf-8?B?MkxiUE15V2xMSjZsWDVnczRBbkQxVytucTBUbGZldnlibjJZUEVURjhmMDFV?=
 =?utf-8?B?d200TEdHcDhrQXV2TGlWekVOTFlqdWJZMTFkTVdpUFQ3RSswb0VvWnkrdU9C?=
 =?utf-8?B?KzlkdUZONnhQcXBLN1Fwb1lQNCtiNHNHRytkU1lxOHE1R09RSUNoV3R5MnFl?=
 =?utf-8?B?RGZCRUZEa2djT25tT29rZVl2QlVqL05sVFg5eXJuK3ZOODlsODlKQUJZcUVW?=
 =?utf-8?B?MTZFSWxNMGIwNzhycWIvRndWTUZFVmZESVBWZ2Yzb1lyd2hXOEoyOEFWeERP?=
 =?utf-8?B?ZGs5NkxUcVBGNW1SWTF2eXVHcForN2RMZHppMnRSU1pKeG1NWmVUYkZZRjNN?=
 =?utf-8?B?MXliY09MVWxudU5kYzVlVG84ejBaSjNNdHVUQTN3RzZuMG5kWU5DUnFtSWpR?=
 =?utf-8?B?TW1lREZ0b1dldXQvUjk0SDlUS0V5TmhEaVdQQzZCeFJJS1FLVUVJTHhDQW02?=
 =?utf-8?B?NTNJMGM4enhwSHErcjRWRzFTbVFqTGF6alZWSStMMEhWQzhNdW9hWWREYU5Y?=
 =?utf-8?B?eTIwNFViV0p0a3F3Z042ZkFlTlR4YVZLRUREWnFnT0FQQXVnVFNVZVZNS25t?=
 =?utf-8?B?Z2dwM1hiWk5EMERENFlncDVPQmxid2FvSmc1NmVhZDErOTlqNVAyNE1OMnN2?=
 =?utf-8?B?YnZLMHROeXdDMktOcVozU01lTUJwSVl4SFRYeGhUTFhWWEowT0VFMkFtWnpO?=
 =?utf-8?B?d3h2YWc0UlcvS3Erd0laSlNWNVhIWlhibFBJNm52U2FFZi90YTNpREc1MndZ?=
 =?utf-8?B?T0xsWUp3K2UzYWo1dnplYkNjWHNrUVU3TjBNbThDTmhVYk10YTA5SFJUaWZ2?=
 =?utf-8?Q?4DHkuZbdLy/haSco=3D?=
X-Exchange-RoutingPolicyChecked: CrousppS+XHV/0R48UoL4Z01A9m5UhuAtEZpBIJEqtbbVPv7a77Htqw58/EPioYTzpbAf65ZCjKmaQx7C46OLLUCOsgz012++pbWRZd9Ho1CWYigvoDHB0djD0+6eidB7Jrc03sJDgAqZ7fiuSoOKMsgnproE7FiKjeP21oZg3Ne3DjGWRMy+O3zSRswSv25jR/yIy0KVojlbKjMOSeQKM9oovvJNdqK68AEwHMDd0glqS/9lzbJOnTiz5DEDV2Jpb5FcxflJPT/Wu9evqimt4lxDbvKdwd5ST6FkC1z40hhqlEnwAlN2rIfKo7BbdZRSsixDWMEP+q7l8Yl6CDp1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 93541cae-ae4b-459e-35f4-08df59e17bb9
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:55:09.1152 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c9gYujusgkuHCT8RCdZnGZirhYAYJmBpo0NMGyuqxMFRy3hHD5+pMrJUWnkAgGc5KOZt/oNSzHd9MJEkC6ICWjFoqlivGwJPfINKMePt0Vk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF5F1DBD8A7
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 10:35 AM, Suraj Kandpal wrote:
> A tile on a Type-C port in TBT alt mode runs off the TBT PLL, while a
> tile in DP alt or legacy mode runs off its own port PLL, so the tiles
> of a pipelock group have to be in the same TBT alt mode.
> The mode used is the target mode from the HPD live status, read with
> the Type-C port lock held, without touching the PHY, so atomic check
> doesn't connect an idle PHY. The mode is stored for each tile, so the
> group check doesn't depend on when it runs.
> The PLL state is compared using the port PLL the tile will run off.
> The active one is only provisional at this point, and a Type-C port
> that used the TBT PLL before still has the TBT PLL state there, which
> would match any other PLL state.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v8 -> v9:
> - New patch, split out of "Compute pipelock groups for DP tiled displays" (Ankit)
> - Read the Type-C target mode with only the TC lock held, without touching the PHY (Ankit)
> - Add a TODO that the Type-C mode is only checked at atomic check time (Ankit)
>
>   drivers/gpu/drm/i915/display/intel_ddi.c      |  9 +++++++
>   .../drm/i915/display/intel_display_types.h    |  5 +++-
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 27 ++++++++++++-------
>   drivers/gpu/drm/i915/display/intel_tc.c       | 23 ++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_tc.h       |  1 +
>   5 files changed, 54 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index 8fdfea85f5ce..df983df7f420 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4608,6 +4608,15 @@ static int intel_ddi_compute_config(struct intel_atomic_state *state,
>   	if (ret)
>   		return ret;
>   
> +	/*
> +	 * TODO: The Type-C mode is only checked at atomic check time, so if it
> +	 * changes before the link is enabled, the tiles could briefly end up
> +	 * on different PLLs.
> +	 */
> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->connector)))
> +		pipe_config->pipelock.tbt_alt_mode =
> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder));

Sashiko has some comments here, but IMO this is more of a theoretical case.

The TC mode changing before pre_pll_enable() would need something like a 
replug, and in case of a hotplug event the next modeset recomputes the 
group and recovers.

So I think the TODO is enough here.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> +
>   	if (display->platform.haswell && crtc->pipe == PIPE_A &&
>   	    pipe_config->cpu_transcoder == TRANSCODER_EDP)
>   		pipe_config->pfit.force_thru =
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
> index 5ecd5f1154f4..1700c0d604c3 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1395,8 +1395,11 @@ struct intel_crtc_state {
>   	/* Bitmask of secondary transcoders synced to this one */
>   	u16 sync_secondaries_mask;
>   
> -	/* Only valid on a pipelock secondary */
>   	struct {
> +		/* Valid on every tile that can be pipelocked */
> +		bool tbt_alt_mode;
> +
> +		/* Only valid on a pipelock secondary */
>   		bool enable;
>   		u16 tg_start_delay;
>   		bool per_frame_sync;
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index a2d5394e2250..249817f33ac7 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -116,13 +116,6 @@ bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
>   	if (!intel_pipelock_connector_possible(connector))
>   		return false;
>   
> -	if (intel_encoder_is_tc(&dp_to_dig_port(intel_dp)->base)) {
> -		drm_dbg_kms(display->drm,
> -			    "[CONNECTOR:%d:%s] No pipelock on a Type-C port\n",
> -			    connector->base.base.id, connector->base.name);
> -		return false;
> -	}
> -
>   	if (drm_dp_is_branch(intel_dp->dpcd) && intel_dp_has_hdmi_sink(intel_dp)) {
>   		drm_dbg_kms(display->drm,
>   			    "[CONNECTOR:%d:%s] No pipelock behind an HDMI converter\n",
> @@ -140,6 +133,19 @@ bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
>   	return true;
>   }
>   
> +static const struct intel_dpll_hw_state *
> +pipelock_dpll_hw_state(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_atomic_state *state = to_intel_atomic_state(crtc_state->uapi.state);
> +	struct intel_encoder *encoder = intel_get_crtc_new_encoder(state, crtc_state);
> +	enum icl_port_dpll_id port_dpll_id = ICL_PORT_DPLL_DEFAULT;
> +
> +	if (intel_encoder_is_tc(encoder) && !crtc_state->pipelock.tbt_alt_mode)
> +		port_dpll_id = ICL_PORT_DPLL_MG_PHY;
> +
> +	return &crtc_state->icl_port_dplls[port_dpll_id].hw_state;
> +}
> +
>   bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
>   			       const struct intel_crtc_state *crtc_state2)
>   {
> @@ -152,7 +158,8 @@ bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
>   	 * link. Enable it on all the tiles if one of them needs it, instead
>   	 * of not locking tiles that differ.
>   	 */
> -	return crtc_state1->dsc.compression_enable == crtc_state2->dsc.compression_enable &&
> +	return crtc_state1->pipelock.tbt_alt_mode == crtc_state2->pipelock.tbt_alt_mode &&
> +		crtc_state1->dsc.compression_enable == crtc_state2->dsc.compression_enable &&
>   		crtc_state1->pipe_bpp == crtc_state2->pipe_bpp &&
>   		crtc_state1->set_context_latency == crtc_state2->set_context_latency &&
>   		crtc_state1->vrr.enable == crtc_state2->vrr.enable &&
> @@ -162,8 +169,8 @@ bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
>   		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
>   		(crtc_state1->infoframes.enable & infoframes_mask) ==
>   		(crtc_state2->infoframes.enable & infoframes_mask) &&
> -		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
> -					    &crtc_state2->dpll_hw_state);
> +		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state1),
> +					    pipelock_dpll_hw_state(crtc_state2));
>   }
>   
>   bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
> index f878494bcb38..4cdfe180b3ad 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> @@ -1936,6 +1936,29 @@ void intel_tc_port_unlock(struct intel_digital_port *dig_port)
>   	mutex_unlock(&tc->lock);
>   }
>   
> +/**
> + * intel_tc_port_link_in_tbt_alt_mode - check if a link on the port would use TBT-alt mode
> + * @dig_port: digital port
> + *
> + * Unlike intel_tc_port_in_tbt_alt_mode() this returns the mode a link enabled
> + * now would use: the target mode from the HPD live status. The PHY isn't
> + * touched, so this can be used from atomic check.
> + */
> +bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port)
> +{
> +	struct intel_tc_port *tc = to_tc_port(dig_port);
> +	enum tc_port_mode mode;
> +
> +	if (!intel_encoder_is_tc(&dig_port->base))
> +		return false;
> +
> +	mutex_lock(&tc->lock);
> +	mode = tc_phy_get_target_mode(tc);
> +	mutex_unlock(&tc->lock);
> +
> +	return mode == TC_PORT_TBT_ALT;
> +}
> +
>   bool intel_tc_port_ref_held(struct intel_digital_port *dig_port)
>   {
>   	struct intel_tc_port *tc = to_tc_port(dig_port);
> diff --git a/drivers/gpu/drm/i915/display/intel_tc.h b/drivers/gpu/drm/i915/display/intel_tc.h
> index 6719aea5bd58..66293b8b2f4c 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.h
> +++ b/drivers/gpu/drm/i915/display/intel_tc.h
> @@ -83,6 +83,7 @@ enum intel_tc_pin_assignment {            /* Lanes (a)   Signal/   Cable   Notes
>   };
>   
>   bool intel_tc_port_in_tbt_alt_mode(struct intel_digital_port *dig_port);
> +bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port);
>   bool intel_tc_port_in_dp_alt_mode(struct intel_digital_port *dig_port);
>   bool intel_tc_port_in_legacy_mode(struct intel_digital_port *dig_port);
>   bool intel_tc_port_handles_hpd_glitches(struct intel_digital_port *dig_port);
