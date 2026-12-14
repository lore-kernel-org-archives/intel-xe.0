Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31602606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3MJTQZm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEACF10E0B8;
	Mon, 14 Dec 2026 05:27:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79B3D10E61D
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 05:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797226065; x=1828762065;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=2SR8NpPNkX+4gpHVDuQy+cdhu0wdmidd88DaNxy0B2k=;
 b=J3MJTQZmlgRuj/hOIqRF6lH5x05+2R/6/a1hEisnNL1hLITB65n1/2g9
 cgH5Uvho+9J8M6NLsGAN4Fb4hT4jLWb6SwSf7zZQSigCwV7akxDubyrUC
 +tErWK1MLnJ3KVSnawcWsvs2odVQifX1sbXVE9F11xxxa3aijnrOAUOT3
 RitCUo8nxIdyeLAy4OckKC0UE/TOuQl3/uEshaWPuqY7KjS+i2bDFQVjh
 gjwdyKTPpvcIMYVMEYErRoK/zDzsOZvwOlBqk2T+T6jYkemcRW7DojODe
 j991njMRd6roUC15qW1yFss2mOLJ/DeId34EREDWHiRWLcKgsLRwvJJXa A==;
X-CSE-ConnectionGUID: UcvSCb3PR2mq5CtT38Er7w==
X-CSE-MsgGUID: KYPCCLSxR/2H0vBa8ElY0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6184684"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6184684"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:27:44 -0800
X-CSE-ConnectionGUID: mOEJztQDTK6jEKcfH3pP6A==
X-CSE-MsgGUID: N5hnGSEeRESr/hw4RtazdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16474918"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:27:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 21:27:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 21:27:43 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.49)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 21:27:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OVva7RgETj327FX4ADVMqoNptvm40Ts1QrjmraF3KnDXrejEMKBW95DfnfJW5d6yyDyn4ROpWZWtuFzxOoQgvnwkSC9PSux7mJsSD8bmP10oa++R4STyX1wRza3NjIfj9VFD3hYqehiWrnDx6XzXezrZDotUWPdre8BwtjSmkYKqkyWdPXZ9AXh7uFA3jdsOFjY5Tp1bE7skJY5y0E3vleJlqq9j2ZJ5xj6Jb9R2hlwrHVESvdFSxZ23ue5ghit02O9Gb3Zth79O6Njflqpm4BUQhBVt94CZwJMu28FVwY8rxmunSf1IO6vVsxWGCWO3GN41OAaJ2nwqJ/3hNTB3Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2SR8NpPNkX+4gpHVDuQy+cdhu0wdmidd88DaNxy0B2k=;
 b=P7x1zQeMVqt86eVs38mv/z08XDMKqZCZddBAgIZomUN3qnMPvIFjRvnuwWHWppwEAt7I+f0xE+5DvhVHMH9/KPWmwXO7CN7VvkvcRFl5HGLCXi+dtnPDgpAYWQdTbBGPVdR0Atpvt9k9TuUWCtkbd3lpqbxFHHTAUoiSoVMHtKfTqMVsbChkKpsJ0FBi3nizgyFmJEunQ/p/5oleUbIgvPRXbymjlZXNBKvuT2AH56tJWG7dGDuRrI7gde+1q3JAMsPYrFsIKk/dTNwXlaN4fXsf5PHZQxrH470FAHESZLFLGSAR1ulUpb8sA1XnMOHPgutDmzuBu/0CsfUDj6cEdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH3PPF55C5E51F2.namprd11.prod.outlook.com (2603:10b6:518:1::d20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 05:27:40 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 05:27:40 +0000
Message-ID: <2b6a6d95-ee47-4d00-9a95-0828632188fd@intel.com>
Date: Mon, 14 Dec 2026 10:57:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 2/2] drm/xe/ras: Fail probe if page offline list is full
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261211085131.2869788-4-soham.purkait@intel.com>
 <20261211085131.2869788-6-soham.purkait@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261211085131.2869788-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0132.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d5::9) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH3PPF55C5E51F2:EE_
X-MS-Office365-Filtering-Correlation-Id: f1f5b8a5-0bd7-4132-4d6c-08df59a2f857
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1BoBeKQcYIw2JLYj45Vcrf/wH+/ied2riuo771kbh8xyv4BY5qoSKjvUA4GhDSMskT3v4IpxUb7NjV/R37m5CFPWu8/thxe0M0v6SNeqK80hazCgR/y8lyDd2jz2bwGIrDj/aXjwIGDX12y9lnq8TbUrGDlJpnvwhLMT6MecACqJ/PSE+Wbvn+8qTLAhUbLb6qj5/zuQBaESh24t2vZrugi9XWiZ9Z6Nvz9v2zWYPPQD1918tsm/GCuufVobnhuQVLTzg+rYk4OqYrSpUTI8ugcKFTnfcfQaCbEoW2swZzFwayPyToLhBFT5zDuQ8/Xd2MEJqfqUMz97j2BWDu86TpBdb6FAD0WSVjYgwt8rYZ/w/ASvZW2CZbOncZg0A2iDS6Tt1CWQXfXYFsXQTSrE7fPs4YilP93II8C4aokx7o6OzIf1lMpBpZJ/WbVJOwHwg6jguTRk54uE9WwZ9/QRmnYCW2KooxPOIS2UDPnqHBPj8Bf2o56AVo7p6gTyOp9HWIYnl/g/O4Rf4rZUg1MQs0g6I1U8L23by8+gLrgifs6CsNHmnwk2sMVaXa/Zh6+lHD7DAWCjz1sjBET30uXBHJDgE/0tMqtB1f5yacpRDSHoJTHwUaBtUnkNORDH8a/9rWh92rJPrI03ZDxPGM2BjXixWC5z+KS5wG65P9nWLyw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TDNxRDJlWTFYNnF1K0h2bmRTclFEL09xbTlFZkJBSVlMUnhoa2xEZURhcVZ3?=
 =?utf-8?B?ZDduYWNsTGZWVjc1TG5XYTNVd2ZNN2Ywd0c3RENZZ3k3eFBmSWk5MHVROUZo?=
 =?utf-8?B?SXJIZ2dVTitCN3FaQk9Oeit0ejZYT09HRkl5WHNwK3J6bzI5TkZndnhtaEFZ?=
 =?utf-8?B?VXFydi9vNnJpUjFWdkoveWJqcGxVNGNOcWcvTytPTnBBOHNMc1cyeGUzbmht?=
 =?utf-8?B?OHYzTklPejZLWENTR3d2VllQcmJRbGRZMlFoaGg4ZlYzU2NxTGJpbld1dHds?=
 =?utf-8?B?YzVxY3QzUWlmQlRUejR3aGgyVFAzd0NwTkxGbW4wK1N1NENnUFVYQWkzOERH?=
 =?utf-8?B?Z0lEWk9SL0t5Yi9zNmdSSWlodXRLOUVjcjV5cllIbHhvNVh1OExJQmRDdWF4?=
 =?utf-8?B?djhiNFlsRmQ0WDJHNnhZRkd1aU1KSFNMdE5kbjF2S1JjYzJTNE1YUUxZekJL?=
 =?utf-8?B?Q3VtN0VLR0lQMVZVb2lZUjRZNEc2bkdFdWVhejFvY2lkdW1JTHVBaEYxR1lY?=
 =?utf-8?B?bDQvUTRXTDd5UEJ2YWJhaDRkZzluSkFMUGZPRnQ3clFNZnFlaGZENVVmWlhD?=
 =?utf-8?B?V2NKd2hYMEE2dmMySk8wYkxRYVBVaWtqdjFQS1dCUG92bTRHS2R6Y3E2Sm4x?=
 =?utf-8?B?WGVYK1VZQitPK1VBckdDUzFjZEdydEZra3RQNTRwa3l5Zm1lbkIwSnBKMy9y?=
 =?utf-8?B?blh1MmI2VG9OWU05T21HR1M4K3pRTUlQZHZtUWhoR0prY3lrNU50UE1HNTd0?=
 =?utf-8?B?R0hYQjVaUEZJalVmL3N2NnNqT284OHFDUmRqbVVUR2kxMEU1MlBCdlUyTklE?=
 =?utf-8?B?TEVVUE1xN2JTWE8wNE5WWVhqcnI3WndXbXdxQkFYOHR5S3JIZlNZVTFwdUhl?=
 =?utf-8?B?bFFweUNnRnphL0t3dUo1d2dzU0F5OHZKRStaZExnSFRhQzd2NHBhOXpycFBV?=
 =?utf-8?B?T25mNFVWOFVjTllaM3dodTJaL2J3SWE2aSt2b0xLeE1vdXBwTGxHVmFxY2tS?=
 =?utf-8?B?RE9maXRDdnVYNGpwWENSa254dHhlWDFBZmxDNmJPS3VyOHJ2U0JTOTJBOEVW?=
 =?utf-8?B?cXU3OUt6dEtTdFBTMitJNEx4eGFoRkN1Wm1kWnNyeTJyYTV3Um4rdGpJZEI2?=
 =?utf-8?B?bWorRlFqS1h2bGRTcjlXZkxjOVJON2dmYUdqRVVEaGNwOFdVSllEWGpXWFp3?=
 =?utf-8?B?cXJzZzVTYm5BMG5xZm8rMFd4Y3dMc2JidTYwaVo3Qm54d2ZVbGd1bmNSWkND?=
 =?utf-8?B?eXQ4TW53Nk5EWjFGdDRrS3ZuUHJ6RVowYUpHNXZDWFp5TFFWNjI5SGhpbitB?=
 =?utf-8?B?b2U0RVQybUUvWDR1anBGN3JlTzlkNWovNHZZNDZ1YUE0ZEVzMjlKNTBIV2pn?=
 =?utf-8?B?NDJPRE8wQ2FNdFBQSnhXL1NmTS9RclkwZldmbWtqWmZ6ZUh6U3U4NnVvc0Fu?=
 =?utf-8?B?UTRlV254SjcwcEF2NXZPdFYvc2pVdEcvUzZFTEZvRk9DbldTTldxWEM0SVZo?=
 =?utf-8?B?WGJjbUIrQXhJdTIzZ21XdjhHbUVmSEJJUitnOTJmMWw3aHdndmpxQ25scTg2?=
 =?utf-8?B?SDlFWmdPano4TmJORG1IRUxybFVkaWRQUi9YZGxtTUt6dmNZaHdUeklZRUxn?=
 =?utf-8?B?dk81djhnVUdMUGIwcUxSeVZiR0RVQkVaUnVOWndTN1VVdWNZSFdtQmhhdDM2?=
 =?utf-8?B?NmpiSzhzazhMSzVaNFVxd2ErYjF4UUZ0ZnFnQWljYzZRRUY0R2J5S1pBS2xu?=
 =?utf-8?B?R3E0bUJSZzduL1pCMFN3MER6b0pnK1p4cjU1djZCdlBmakxPRmtqelN0S2lZ?=
 =?utf-8?B?ZkN2aS9zSmdpdGJBKysyUnVqZy90M1F1c3VwWnNlZmdtRldmMEt6TUl3MGxV?=
 =?utf-8?B?c1FsYTM4V2RWMmczRGQxSEhYZkRqM3JWY00wUzNhRnFiQTJXUUc4ejkzZ0F1?=
 =?utf-8?B?dUtpSVVYa2pJTkU4ZTlUaWo2aG9MTCtjYXREYXdPMjFxam5RdlEyYjVUUkRU?=
 =?utf-8?B?NXhJTmFkcGVFcjIvY0xIblhxaUxrdk9zblVkOTUxd3FOZ1VKeVJQWkhoeTli?=
 =?utf-8?B?ZTlWbk5yUlRibWRLK2VROFpvQUlZSHo5Z3BuUTlJb1JXeWpNYjZzY2hUL3l2?=
 =?utf-8?B?blB2SWo4THN2NEZYODJiRi9YdkpvbVg0N1ZqSE9pQlJ6a1dEZHdVZFFabGJr?=
 =?utf-8?B?NG96ODJRSFVxa3NPU3prcDI3ay82WVh6Y0p6Nm8ySTlvSEdOaWVQWXRrWEw5?=
 =?utf-8?B?N1c5d1lBU21KUDg2UVprVmxqZVRldElDUHVZRzBRVlpvYkxXYy9ONkhRb2o1?=
 =?utf-8?B?bEJHbjlFd3BhYW45bG9GUEFNaExiNGhzQ1dTalVFcXNNM0RwM1NWQT09?=
X-Exchange-RoutingPolicyChecked: bke/vv66tV/YJv+gM2BWuLXKin7o9rrKLrWsTyDdUH/9QJsYtT+aC81ELKu1gqOTEDqq9HbTqJeOMjswWEhZlFUXPaeG0NzjoYi0E15uXyD22Mb2yzlaaa5A/9pbPPL53+TnF03S+vOlFuVpza2O3cUjKz/DdA0dyQR8BONTwkQkOKdW/PxSHQWvptM6Oqjl2FtDPOY8yOhRZfIy3VB6jHvsmvHU39CoQ0KlsWQgmVsKCghcR6CSmioX5E8KwV53VogVQgn3Y7e1qmQqrWmyyJd3YWH1WoasuFkuTBWo9PwVz079aNM2LnTwSaHmZEafxvvb9u6aLBgMelbIsB3crg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f1f5b8a5-0bd7-4132-4d6c-08df59a2f857
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:27:40.0107 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vLeGiiTgH9xSiHNPgyBBkmRguusGtaXJF+vL3xDnzAQ4yZp/xcHpsBT55+fY+02cNTemHIsBpqUfFU3RsDXx/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF55C5E51F2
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


On 11-12-2026 14:21, Soham Purkait wrote:
> During probe, the driver reads the permanently offlined pages from the
> firmware's offline list. If the list has reached its maximum number of
> entries, the firmware cannot offline any more pages, so further memory
> errors cannot be contained by page offlining.
>
> Fail probe in this case, as manual intervention is required.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Fail probe if page offline list is full. (Aravind)
>   - Add CPER log. (Riana)
> v3:
>   - Check list full only if VRAM page offline is
>     enabled. (sashiko)
>   - Fail probe if page offline list is full while
>     processing offline queue. (sashiko)
>   - Use common exit path for list full error.
> v4:
>   - Use sw CPER SYSCTRL
> ---
>
> fail probe
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 60 ++++++++++++++++++++++++++-----------
>   1 file changed, 42 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 372bbc3ec08f..2ce4fc10b545 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -400,10 +400,12 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
>   /*
>    * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
>    * whether firmware is notified of the offline/remove action.
> + *
> + * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.

Nit: Remove : as this is not a kernel-doc.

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

Move the check xe_ras_get_enable_vram_page_offline to the callers or to 
the top.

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
> +	xe_log_err(xe, SYSCTRL, -ENOSPC, "page offline list is full\n");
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

Do we need to check return type?
Rest of the patch looks good.

Riana


> +
> +	ret = get_offline_queue(xe);
> +	if (ret == -ENOSPC)
> +		return ret;
>   
>   	xe_drm_ras_register_retired_pages(xe);
>   
