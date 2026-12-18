Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9832606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 00:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j64nbaqW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A4EC10E6D0;
	Fri, 18 Dec 2026 00:18:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2459210EAAD
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 00:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797553111; x=1829089111;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=4AQmGwwO2aEiMWAAxE/N/rJ/z0EQtGtR5otE7ySblnM=;
 b=j64nbaqWhzSVkqiTcVsrmeXiXVp1yBbtZCle0DrV+AaKwMhzVEZvGtiz
 VzKaSEdDYtfEOgbqeerJ2v/rI1sGQB1Tv1p8QJH/BVWTjC1fA4kqw+sRx
 t/6bMSmxd1+zhkK//wMFzM8i7bGcGHbmtSzJ19hiz0oW1PPcdeeTJ8rf+
 0zVhbzYz6E2LM0Jew5QaOAPQzHUUfmPVthh/dElahcSgZe39MDk4YVmEp
 pfwi4aX/3UBMAdpdOVRR+dlO981jFZr9VycVuPnVjtSXWEUVCtPzOQuoj
 1XxE/seU53zgF/sjwHRmihVCC4IvTbTrBj9KRXrxH1W4yYf+Ccg12iWVB g==;
X-CSE-ConnectionGUID: WWyxva+uTS6NQzQaSoFB9A==
X-CSE-MsgGUID: nyFGKjcZSjS4f4b+niwuGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6615898"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6615898"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:18:30 -0800
X-CSE-ConnectionGUID: GdIOWh25TZqp85zlpjp4uw==
X-CSE-MsgGUID: /HuvoIvTRkSvLM69GaWqVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17746043"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:18:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:18:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 16:18:26 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.3) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:18:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KK/UVodgIXYQZJorhhwueBclIOyGPx3yuEdUoh9ld1YwhC9rqeoUmzFrrJAIim2Kh0Ho6PwGCVt8g1eOm/JtSST8FltpKrdCc1yeiz5Sdkr0yQ02jNouC23zqsl2VaXi20nM7bXVvWzfhmDM1CAehtJBtzFzvbtKgjM14vJrzH0182ARc4EJjORQvFCp+zbrVOCtHNBhdACDmS6+8cqrw5DWNNFhZPf2TRyz77ug2Pr5uObZ/344BYUAm7Nv3XL9bo++qwxOP6BeO/1USEQ5oAF8rUNsQiRPf+7R8blsw8TwiCVhe2Hnhm+XlhhSLxSa8lY7UO8NuL424S71remGyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4AQmGwwO2aEiMWAAxE/N/rJ/z0EQtGtR5otE7ySblnM=;
 b=scBNykxXroELWUvW/PVu+wYdX32ZbzAMl0QFq+OSLkoAQdzAMU7bIhUnYFpgadcWfsVH6ou9lYHJE473R0I0lzWqXSyGTh5IPRTk12UDJbk/N1dPafF2HP2/dUUSWyjHzGSF4bg0exXeAPPCu7rFhOgn84wnZA26fGRYApQ0QNUu3m2/mdWZ9JzdyOPvEJzHQbkVyiOrvHqfSZYGEdWG/vzaD28fmmgllamCghsd3JekxDhgyIlNvRZOmWqZf+P7EKL46iPju/7Cs1Hms8fDVVpUrwK0VseBQjDxy602y8yUu6gtuswkUH7M84u+jimik/JOsuYzgbanWZgy1TAdgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by CY8PR11MB7057.namprd11.prod.outlook.com (2603:10b6:930:53::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 00:18:21 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 00:18:21 +0000
Message-ID: <d2b57f35-1761-4b46-bc32-50dd9f9b440c@intel.com>
Date: Thu, 17 Dec 2026 16:18:20 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 09/15] drm/xe/pf: Add sysfs controls for VF debug error
 capture
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-26-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-26-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR10CA0014.namprd10.prod.outlook.com
 (2603:10b6:a03:255::19) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|CY8PR11MB7057:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a2ecef8-5618-4a9b-3dd6-08df5c9c6c93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|56012099006|4143699003|11063799006|261009223027099003|6133799003|18002099003|22082099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: s5E+rfGkRSSZUC9ZcXrWbh4EtfoG958Jmsls288M+MDB1hWAr+L9j48Havy1GXobbnopjwRYAt0lZ7NeswMmENV8gNntcmMHCrG5v6htBtByHHA4lJNrIZSoB5m81lZ3ir/wwMRWT//70W9MdiNEw4sbzzWeYXOknAWfrEb7w3dqSUVErcx0WYL+TThEVQbMSwgkqhwy7rEzylIj6eSsGQRonErGAvT4nVC3S75LGRzBkhuI4+OKUfIckvEpl0b+ZfTUc1C4dWvBhIJQQSkDT3v10kfjyYwy6b1dUO6iStWQK0+Dsg9vycgiCsYsMmma80dbOSJZH3CRSOGqsQVKGH3qMFnL2uFdafq9Gc7HLG1fYsWQ1m5ofB7mGFmc3Omfq6RBCP0hOvcxFqJhlLLZnzD5Z6gsQ8pNIzW6xLGrkd08nPbtXf824eUjuFq9CrJTG4Dx6Xglt2yl6AMLHPDPXRGgWNxmSqZ9fcDY9L6eZvMRFMw7qmh36wBLFPxFfcLk6/gWNoERtH61o6Dacoohxc+gaaIEuM21xcVyGZIVzQN/KV22iOYa5apqu34Oxces5qqZUXcqnlyrs6gYGHRvszuEdgjYzADgsND3Qne2RL0C8SokaYFNDG4pymG5PeUuqAEKcZhgUAl6rvLuq+hfZ1ydhRf2fY1npKTNFvuJPdU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzNaNW1ocGJEU3hwT2ZXWCtNSHhzWHp2bUdFVjl3RG4yb056VEVjeUp1QllT?=
 =?utf-8?B?Z0ljVzIvcG1pMlJQcHRwVHhjeEdLSzRleEdQVnY5Q0ZjZWdQYWd0VnljWnFE?=
 =?utf-8?B?QVcvaURJb0wzYWVENzVkY0ZuaFlLVmFQT3YzaTQzem85NWpkZ25SbW9JaXhY?=
 =?utf-8?B?Y0JhR293NTc3N2VtT3B4ZkhqSDRyUUE4NG1hb3Vid0dQZXd2NHhLRTdlZjlX?=
 =?utf-8?B?WWNJMDgvend3QTY1emExaGx5TVpHQTNTRkFzUFp5bnVtWEFLc3haTG1wN0tH?=
 =?utf-8?B?dFlqOS9PbWhFaitwRzVMRk5RMnhwa0JCajRxOHRJbzQ5eGJvTmpkYkxmOTcw?=
 =?utf-8?B?V2VXZGR4UVJIekxGQXkyMnc2MVhBYUs4UzYxc3BtRXhWZTlmQyt1a0QyaDlv?=
 =?utf-8?B?UjZiZ09ZNVBpMEczbE9xK2FtcHpCRW8wdWN2K2RSWXZpMUhuU1FpZVd1UzdD?=
 =?utf-8?B?REdibjB3U3Z0NHBQbytjMm9mSzZJVFdLSlV1KytVUENURUZOMHlISXh1ekIz?=
 =?utf-8?B?RktDZEttKzNyd2ZqWkZjeXZXU3pyNGVDdjMvNmxLSEZldlZ6KzA4TWZTMlRZ?=
 =?utf-8?B?ZE1MR2JXM2hPQ2w1V1EzdlZwaXlITFZKYkQwV0VNQ000aDRFNkUvK0FYQUdp?=
 =?utf-8?B?RjRsTlFIVWZIYTg1dGlqS2lOaWhqbU0yb3FsSms0OWdvVWtsenNsS1FGb1Ax?=
 =?utf-8?B?TXJocldhOXBvZjAyc3BPZWdBcXN0cTdZc0NqRUoxaklSVHJXK0FqaU9DYURy?=
 =?utf-8?B?VVowZmdmako2QlJueHBxVUxHY0tMN2NOQ2J2a0tBbGlGdGNYM1o4TkRXckhx?=
 =?utf-8?B?MFpiMy9JWFZnSlU2c3dLbDJvQ2xwbHRMZjQvMzF4aXEreEJRTE1MOFd4Z0s2?=
 =?utf-8?B?M0dFSjRqMGl6V0ZFNVIrSnlUSmpZVEFKN1czZWs2QStrODMxNWFHV1hpa1BQ?=
 =?utf-8?B?Y0xRZ3ZWTzErTkRzUzJtS3p0RStjaEhOYThCcnppdjFjWTliMEFNc2FMS2s0?=
 =?utf-8?B?ZUpJam9hNUFiaGxCVFVBYndlUjMvUjRQa3VpbGROWVVnMlovbnhNemdZb0ln?=
 =?utf-8?B?dmg1L09lZnVaaGRzSmp3d2haamZiblpNTFhTWVdWbG5tclM1N0VwNVFTWE5G?=
 =?utf-8?B?YlMrWnhCRHRIRFVzN0ZFRkh5Wk9IdnNBZ1lKK0VNQ25NL1dDdUNKMW9tMkc0?=
 =?utf-8?B?VDVoTkV3WTZSUEZjN0xudVNuL3ZSVkhsb0FObmtFYWVUbDBNZ21UUndJSktH?=
 =?utf-8?B?TEE4UGF2VkpKM0lXZmtXaU5XOXdRMjlXTUNETHMvdWdWdlE4YnIxdGVSV3Zp?=
 =?utf-8?B?dEVMR3lQNm80RTJnMmdieG4vbkJEWERNc3BVM2RGWENRUHFEN1EwWlJOdjFm?=
 =?utf-8?B?WWVISStueUE0R2ltdmM1czFjcmNlMWZVVmkvaEdQRFJEalZxSmFjcXQwK25G?=
 =?utf-8?B?ZldpOE9tUDBnMGMyMW85dXgwdS9kRTVuWlJCTXdLZGV6Vm5aWmpML0NoMjhy?=
 =?utf-8?B?SFk1M1lyanplekVDY2owbXBJYVZsTmlUa2FnYzhXcDdGV0puOW8ycysyOHBt?=
 =?utf-8?B?R3ZGL2ZqekFUU2xhSjd4OE1LRENseG5KRzFsOFNkeW5MSDd0SjNzeTFvVFpN?=
 =?utf-8?B?cGN0Ui9aTVNKTVJjVEI5RisrbTRyQ2t2WVpHVnpTTHVHUVExZDkzZjJGbkhj?=
 =?utf-8?B?Qmt0QjRZYnVneTdSMGtzS1gyVFFPUWtUOFhLS2F4OE1YWFZvbVdESnNVY1ZM?=
 =?utf-8?B?c0NxTGU5U3JkT2ppaEgyZWhiQ2RoTENhRWtxZ3RuSi9aUVZuQ0RQQnZ1TURF?=
 =?utf-8?B?cjFJYmx2MlB3QTBCOFNQOXJxZ0xDTklsbnh3OXhESGhqOWw5TmpaVjBTVnF4?=
 =?utf-8?B?V2srMlJUTkU4aTZSMGVZbWtZWCs4cnVyUUo2WklyVXZkMEZPbzZRYU9HVkNG?=
 =?utf-8?B?Z1ZlcUI4YWgwenROOVRDaWYrR2pQWTJrM25CaXZ0cWRtTmwvMWxSOXBGSEJ6?=
 =?utf-8?B?STdjbEtIdmx4YlQzclhsRXUxUk10N3A2KzFlbmNzeDhjSmI2eFI1bjRhSWdm?=
 =?utf-8?B?bU55eGRKbDIrYmZieGx6NU9oUndYbFNsMWZtenYvVitIMG4yUldkT0FJd0h5?=
 =?utf-8?B?Y2pxNkNNTkhUdVRkNzlsVm1WVTN5NUZlSlI0YzN0MUI1T1NXSWczT2pWcFdZ?=
 =?utf-8?B?YmpheDJ5QjhmMERaZ2NQTUNPcTBGdVd2RldlekVUNTlrVGtwRW14dE0vVW5W?=
 =?utf-8?B?U0JVT2NiVnZ6dWRhNks2WE9IMzlvZTUzek5Kd2RBVVdCanRVaGNzblBja1VU?=
 =?utf-8?B?OVpBeUtvdUJnY0RRZ1VTdDlFZVpyTEpDUVBIRjlUREwrZitVTWdjWjk3R0RM?=
 =?utf-8?Q?e8faEvs6xIM2AeyM=3D?=
X-Exchange-RoutingPolicyChecked: Z3KZUwnM7KGO5Y3oQPv7CJaXcNrqVZ0TAc7qC/5j9O1VO42iFTvpOHnJYIFll3xbXOe/lypc8XsG1amdx4Z0kXxJCQBMXgBz9LipWivvcT8AetVmhtNTu6llidpLcGc0er0Hy02viJMrjcnZ4JnxujSQMZhSetCqYACwg9iN3d2p6V6Up0Ab/yxc1u9z2D1wMNMP1j1W7hh2l1WklsWuHj4qB3yzECleqFcTJ8jsZ7MSJXTx5qNUel9BL3YzrZ96W61rS6w4QS6W4yOSMokp53rdpoMwzl1S5uBb+zxxgrPu3sk3HoJw35NYA9stsmyVwvfi99dhZPnji5kdd5lq5g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a2ecef8-5618-4a9b-3dd6-08df5c9c6c93
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:18:21.7371 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fmz8uTb/YY7LxBQ4GGiji95cp30sWOiUVQlLdH4SWCSVtCnyUU/Rcz6ZWV52Z5UTcwxckzGvYXMqNvxQ2mk/96U3yK2brOxozqS3z0NIInI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7057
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:34 AM, Satyanarayana K V P wrote:
> Allow PF administrators to enable or disable debug error state capture
> for individual VFs or all VFs through sriov_admin sysfs.
>
> The VF debug error state capture can be configured with
> echo <0/1> | sudo tee
> /sys/class/drm/<card>/device/sriov_admin/<vf>/profile/error_capture
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> ---
> V1 -> V2:
> - New commit (Daniele).
> ---
>   .../ABI/testing/sysfs-driver-intel-xe-sriov   | 23 +++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 48 ++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  3 +
>   .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  5 +
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 92 +++++++++++++++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  6 ++
>   drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        |  6 ++
>   7 files changed, 183 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> index db23f00d4949..b81979e64852 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> @@ -187,6 +187,29 @@ Description:
>   		are not rolled back. Releasing the VF configuration disables
>   		log access.
>   
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_error_capture
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_error_capture
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		These attributes control whether a VF can access its own GuC debug
> +		state capture. They are available when all GTs run GuC 70.85.0 or

I think it might be worth mentioning somewhere that this is the engine 
error capture that is collected in case of hangs, because that's not 
particularly clear from the sysfs name. Or maybe just rename the sysfs 
to engine_error_capture?

> +		later. Capture is enabled by default. Changing capture does not change
> +		GuC log access.

The capture being enabled by default is not true until patch 15. I think 
it's better to re-order the code so that this is always true to avoid 
changing the behavior when bisecting.


> +
> +		profile/vf_debug_error_capture: (RW) bool
> +			Enable or disable capture for this VF. Reads return 0 or 1,
> +			or fail with -EUCLEAN if the GTs disagree. This attribute is
> +			not available for the PF.
> +
> +		.bulk_profile/vf_debug_error_capture: (WO) bool
> +			Enable or disable capture for all VFs.
> +
> +		If a write fails, changes already applied to other GTs or VFs
> +                are not rolled back. Releasing the VF configuration disables
> +                log access.
> +
>   
>   What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
>   Date:		October 2025
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index 7b32cd01430d..b4ac5b145465 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -2927,6 +2927,54 @@ bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int v
>   	return pf_pick_vf_config(gt, vfid)->debug_log;
>   }
>   
> +/**
> + * xe_gt_sriov_pf_config_set_error_capture_locked - Set GuC debug state
> + * capture for a VF.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + * @enable: whether to enable capture
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_config_set_error_capture_locked(struct xe_gt *gt,
> +						   unsigned int vfid, bool enable)
> +{
> +	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
> +	int err;
> +
> +	xe_gt_assert(gt, vfid != PFID);
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return -EOPNOTSUPP;

Should we block changing this if VFs are already enabled? Might need to 
do it higher up the stack.

> +
> +	err = pf_push_vf_cfg_u32(gt, vfid,
> +				 GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY,
> +				 enable);
> +	if (!err) {
> +		config->debug_error_capture = enable;
> +		xe_gt_notice(gt, "VF%d: error state capture %s\n", vfid,
> +			     enable ? "enabled" : "disabled");
> +	} else {
> +		xe_gt_err(gt, "VF%d:  Error in %s error state capture\n", vfid,
> +			  enable ? "enabling" : "disabling");
> +	}
> +
> +	return err;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_config_get_error_capture_locked - Get provisioned GuC
> + * debug state capture.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + *
> + * Return: true if capture is enabled for this VF on this GT.
> + */
> +bool xe_gt_sriov_pf_config_get_error_capture_locked(struct xe_gt *gt, unsigned int vfid)
> +{
> +	return pf_pick_vf_config(gt, vfid)->debug_error_capture;
> +}
> +

Do we need to handle this policy in xe_gt_sriov_pf_policy_restart and 
pf_release_vf_config ?

Daniele

>   static int pf_release_debug_log(struct xe_gt *gt, unsigned int vfid)
>   {
>   	int err;
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index c037aaf79531..4aec86bdfd5c 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -90,6 +90,9 @@ int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned i
>   
>   int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable);
>   bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid);
> +int xe_gt_sriov_pf_config_set_error_capture_locked(struct xe_gt *gt,
> +						   unsigned int vfid, bool enable);
> +bool xe_gt_sriov_pf_config_get_error_capture_locked(struct xe_gt *gt, unsigned int vfid);
>   
>   void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority);
>   
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> index 642a37d52084..ba86edb143e6 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> @@ -40,6 +40,11 @@ struct xe_gt_sriov_config {
>   	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
>   	/** @debug_log: Whether GuC log access is enabled for this VF. */
>   	bool debug_log;
> +	/**
> +	 * @debug_error_capture: Whether GuC debug state capture
> +	 * is enabled for this VF.
> +	 */
> +	bool debug_error_capture;
>   };
>   
>   /**
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 22e808d61abc..1dafa2988f0e 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -700,3 +700,95 @@ int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe,
>   	return count ? 0 : -ENODATA;
>   }
>   
> +static int pf_apply_vf_error_capture(struct xe_device *xe,
> +				     unsigned int vfid, bool enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int result = 0;
> +
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		int err = xe_gt_sriov_pf_config_set_error_capture_locked(gt, vfid, enable);
> +
> +		result = result ?: err;
> +	}
> +
> +	return result;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_bulk_apply_error_capture() - Set GuC debug state
> + * capture for all VFs.
> + * @xe: the PF device
> + * @enable: whether to enable capture
> + *
> + * Return: 0 on success or the first error, without rolling back earlier
> + * changes.
> + */
> +int xe_sriov_pf_provision_bulk_apply_error_capture(struct xe_device *xe,
> +						   u32 enable)
> +{
> +	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
> +	unsigned int n;
> +	int err;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for (n = 1; n <= totalvfs; n++) {
> +		err = pf_apply_vf_error_capture(xe, VFID(n), enable);
> +		if (err)
> +			return err;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_apply_vf_error_capture() - Set a VF's debug state
> + * capture on all GTs.
> + * @xe: the PF device
> + * @vfid: the VF identifier (not PFID)
> + * @enable: whether to enable capture
> + *
> + * Return: 0 on success or the first GT error.
> + */
> +int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe,
> +						 unsigned int vfid, u32 enable)
> +{
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	return pf_apply_vf_error_capture(xe, vfid, enable);
> +}
> +
> +/**
> + * xe_sriov_pf_provision_query_vf_error_capture() - Query a VF's provisioned
> + * debug state capture.
> + * @xe: the PF device
> + * @vfid: the VF identifier (not PFID)
> + * @enable: returns the setting shared by all GTs
> + *
> + * Return: 0 on success, -EUCLEAN if GTs disagree, or -ENODATA if there are
> + * no GTs.
> + */
> +int xe_sriov_pf_provision_query_vf_error_capture(struct xe_device *xe,
> +						 unsigned int vfid, u32 *enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int count = 0;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		bool value = xe_gt_sriov_pf_config_get_error_capture_locked(gt, vfid);
> +
> +		if (!count++)
> +			*enable = value;
> +		else if (value != *enable)
> +			return pf_report_unclean(gt, vfid, "debug error capture", value, *enable);
> +	}
> +
> +	return count ? 0 : -ENODATA;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> index 76f50bc4e7cd..be23d7c6f15d 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> @@ -32,6 +32,12 @@ int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable)
>   int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
>   int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
>   
> +int xe_sriov_pf_provision_bulk_apply_error_capture(struct xe_device *xe, u32 enable);
> +int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe, unsigned int vfid,
> +						 u32 enable);
> +int xe_sriov_pf_provision_query_vf_error_capture(struct xe_device *xe, unsigned int vfid,
> +						 u32 *enable);
> +
>   int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs);
>   int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
>   int xe_sriov_pf_reprovision_default(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> index 1a93a9b95779..ad4a67cdabc5 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> @@ -43,6 +43,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>    * ├── sriov_admin/
>    *     ├── ...
>    *     ├── .bulk_profile
> + *     │   ├── error_capture
>    *     │   ├── exec_quantum_ms
>    *     │   ├── preempt_timeout_us
>    *     │   ├── sched_priority
> @@ -60,6 +61,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>    *     │   ├── device -> ../../../BDF.1
>    *     │   ├── stop
>    *     │   └── profile
> + *     │       ├── error_capture
>    *     │       ├── exec_quantum_ms
>    *     │       ├── preempt_timeout_us
>    *     │       ├── sched_priority
> @@ -139,6 +141,7 @@ DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
> +DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(error_capture, error_capture, u32);
>   
>   static const char * const sched_priority_names[] = {
>   	[GUC_SCHED_PRIORITY_LOW] = "low",
> @@ -190,6 +193,7 @@ static struct attribute *bulk_profile_dev_attrs[] = {
>   	&xe_sriov_dev_attr_sched_priority.attr,
>   	&xe_sriov_dev_attr_vram_quota.attr,
>   	&xe_sriov_dev_attr_vf_debug_log.attr,
> +	&xe_sriov_dev_attr_error_capture.attr,
>   	NULL
>   };
>   
> @@ -252,6 +256,7 @@ DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
> +DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(error_capture, error_capture, u32, "%u\n");
>   
>   static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
>   						    char *buf)
> @@ -300,6 +305,7 @@ static struct attribute *profile_vf_attrs[] = {
>   	&xe_sriov_vf_attr_sched_priority.attr,
>   	&xe_sriov_vf_attr_vram_quota.attr,
>   	&xe_sriov_vf_attr_vf_debug_log.attr,
> +	&xe_sriov_vf_attr_error_capture.attr,
>   	NULL
>   };
>   

