Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AAC606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iFum48cT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A2E910E188;
	Wed, 16 Dec 2026 06:24:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9596310E188
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797402240; x=1828938240;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8vy64l1bpF9F0b+W5D6dbT0aQQ6ch21Fu6KGUzCTCbM=;
 b=iFum48cTkP/dYEp813SZ1WmNNCG0H1muqSjEupR0Usd5kUlnjAFCyTM8
 w8D8c6g94Sc0Ru5ZrtbUz/AOHWJNYqe0rPnCjlf4FKu5RIcnpIn2MCtTR
 ZMQqToHq599nxSPXItjcXYx2lxocUfH5pyQq5xvk1NBDY69nDkhc1i929
 tO4OwW3IbazwbIdFeCIM+Di8DSdrMLKZGSBkmx/qqdCBM/ajUJ7TiMjEA
 f2fDBEqPBY6GBlWnGO2PBIAJeuKbfW4t2l4oAUlNYy8LXRfSoQO614ilJ
 ZkIyaNqF3qLV7MQ0D1Qneyi8/jaCFnVwVzO5EKOABMHa4SebbKQn694mi Q==;
X-CSE-ConnectionGUID: mR8v3J16RASJJIWIb3b3hw==
X-CSE-MsgGUID: fQsfrbWdTOmzf8O1hSehTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6357452"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6357452"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:23:59 -0800
X-CSE-ConnectionGUID: V9g0xv0FSt6u0B6BCVPLyQ==
X-CSE-MsgGUID: osJsCdOuRZ6q1p+yO2bGkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="18885798"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:23:59 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 22:23:58 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 22:23:58 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.24) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 22:23:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wura2IyNN4psIKpVbM7B29cEsn7VBDlPfGySq0XSbz8IJqfB7eKNwnFd32ijunplQk3mjIGQ5vyJsNAeppM4sQK8lXFQIfVF+EVY4tyH2Vb+b2Z4pr6W80nwPeLPEzVyLR9Gw7MTsL8jVRRObO59iex0CGg1IMRF/P8Z0GeVwqK2ZKmZRGsFZGmGies/wU1gVks0aU9U8cp1Xmf4spq1uGgEgB5lKwV9gWb2aze45SFF5+raopnO9jU54cWC+/LO+7I48uH/Vazasd9TOpNPLXoQDizxkGDSrGFRHzlTGn3nfMd1VBbgpitbKC/12NHfriuuPI8Ymvz6NXhIYgJL9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8vy64l1bpF9F0b+W5D6dbT0aQQ6ch21Fu6KGUzCTCbM=;
 b=dpodJhITqHVMHI94Mt/dCiyimnyE6qEvXFMIzWmZ0ImfxtUYAuhvrwHuU5O/mzrhcnfHlmMQxaEq29g9Hma3gpVhpo0LsGtBnhaoIewsrj4nKeDX/GkTLtD+D4BPVRJ+6so7joMcAn61D54KuOOjn3BtqJh4RRvcVGem8fOeDwvI3FyEftIVYJYljgCJ/5va9vF1LXJkGYTb3KKYJTgcadH957zIFke6F/gHW4qC2BrrWF8wY2Ut3cB0DjwhNM5c+ufBGWpMD3WFIgUnS74qhE0v2Lglyc7qhZrn3GxJvcfmhbVwGSXlaMVF+iZ6062B2fRrDnJSw1F7vx+UKzLRSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DS4PR11MB9602.namprd11.prod.outlook.com (2603:10b6:8:34a::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 06:23:51 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 06:23:51 +0000
Message-ID: <b71f51a4-15c2-45b1-bf73-2fd1a74bb921@intel.com>
Date: Wed, 16 Dec 2026 11:53:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/ras: Improve error log messages
To: "Nilawar, Badal" <badal.nilawar@intel.com>, Mallesh Koujalagi
 <mallesh.koujalagi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>
References: <20261215122230.2580833-2-mallesh.koujalagi@intel.com>
 <2fa7cdfe-02c8-4157-85b1-1b1341de26a6@intel.com>
 <6946e09a-5a3a-45eb-97d8-3b4bbd5210cb@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <6946e09a-5a3a-45eb-97d8-3b4bbd5210cb@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0062.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::15) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DS4PR11MB9602:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b3acf25-b04a-44c0-8cb2-08df5b3d26d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261028144727099003|261026121527099003|261021133027099003|261026130827099003|261026135527099003|261102123227099003|261021123027099003|261022075727099003|261026140227099003|261022113327099003|261021121427099003|261022115727099003|261021130227099003|261022105027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: AE9jmPGmSZtnXfBzrPcUzm933GLffifjU1cFPCaimt670Sa7IGf2nzAROq+63jyDoliDxn2rWoMdlZ5XwlgLNbqfroet1OeFFh66DDpaHcYN0F+cCZWfSMtaXwuiQrdmiWE2h75IoofwLH7XRWqIeK8KPi0ZlJkA6EF+XWyTWvBySoS7zTAv1z3TAVQKsqH6DlA8uYux4bhQ1to70eccTZtfPjdeA7Bcp0eg5U4ummxbLmL64N2MkgVXwr6WFayXWM1bsiQLclHvFfh0zI6x4mB3qGRYi5jkpzS79Wen4TsGDGC5Vjrm9lxZyQAMXQXBxb9sinJMDg6T3vLc3SGBS9zoRdcmqHvVXy+ZudXc7vVOCck8uFl/XPsqh6iRtog0igNYZp7Du/qLagrq1MIE37nXNasZdyHrqp/fT3v0BH8H5I4xdGG/a24dQgqmBjxmEZlhde/huIpXTKYxed7ytMyEO6bEuGkJcwMabCp8s/fAZz78hyib8oF3KSH8lci+uRBcUFXXWx0mO1i7uIPpBjRaHI+wbiXF7XSSc6NW2WGDO1OplVhwX+RQi4y9Etq6gTSpfRveZrFbJ03TzxF+8ekJSgnEF85jkds6VJWnRIkVl7C5mOQMErsBEfNizG4npVdVrpDpxnmSsbp05KPETYYLfL+fHGO73P76KbTBpqM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261021133027099003)(261026130827099003)(261026135527099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022115727099003)(261021130227099003)(261022105027099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2lKVG4xZjhVUXV5TWUyUDJXNGhRY0hrVnN0MXJMc2prVU15YkptN2FGL0dC?=
 =?utf-8?B?WWg0b0JQTXBndWZydk11VXAyVkxiV2EvZTdTd0wrTlo5RVZLRFZ6SlNmVlRS?=
 =?utf-8?B?TTZBY1l0ZW95alBta3ZSV2xQcVBuZEJ4Y3JaNkFBZEgrOVFIZTBMN3Jsa0JS?=
 =?utf-8?B?VmNkRFQ4T0JGQ08vTGxwa052RUEyZ1FVeGhTOE5leVB6S29MMlhPNEI0cEEx?=
 =?utf-8?B?bGZmczJqRGw0NVVNaWM2aGYzNkRoSzN3cWF3T2doMk45QjlGMzFUajJ1d3Nk?=
 =?utf-8?B?eUNBemRkZnljR1ZiYW11NEtUcTVXK2hUaUltSVlMRFBhZHd5L21pbjg5WkNr?=
 =?utf-8?B?OHJ1cUhaZGwydFRVNU9uUDIyYzNZQzFUNllJZDJZQ29LTDQyNUY2cnBqSDZJ?=
 =?utf-8?B?MC9SRksyblRyb3VZL1BJbWtvb1MrVGc4clBETG9Cc3VBRFBRdG9uSVhObXM4?=
 =?utf-8?B?cERqNWx0QlFWUXpodTNsMm5EMVZxMm4rZG5sb3Z0OVhpWEV2VFB6V1NldEZa?=
 =?utf-8?B?bTYvdmttdUNpdDgxWGhvUlE2REM2SXBoWHJtY2doSG41WDVIWUl6enlyMFJ1?=
 =?utf-8?B?TDYrQUhmRW1zdVpDYi9jYWVNeG5sS3lsYVJPOUFoNWQ3UUt2UzE0MmVyVlVI?=
 =?utf-8?B?d0Z1WkFXWndvM0xZSzN3WFVtOUVSOU4reDlMU2swVTdKOHYxdXVielA5NFBB?=
 =?utf-8?B?U1c3N0puZTRRYkRmQUpBWUh1QWZuWVd0S0lJbE5SV0ExcTNqam14YkIwNG5N?=
 =?utf-8?B?Mkk0czUwM2lQbDdyRlk0TkRuRXMxSXp3ZXlPenNOZDFsaEJFSDU1WVFDOEhO?=
 =?utf-8?B?MkxIRzNWQ2prUzB3eHJxZWlQdlJqblczUHdLdk91Z0M5Z3hkYnZiT0VoVVhZ?=
 =?utf-8?B?aTNmdnV6Y2x2NnVQRDBRQURLTDV5UXR5WFNSTitxeFdVZUV5bFV0N2N6SmlB?=
 =?utf-8?B?NHMydjhhTDZ0L210cHZPWGJxVUdXZUE4NU9TclFPSWN6T1l6OERuQnVQd3k0?=
 =?utf-8?B?aXB4U05yT09mM3IzdTk4aG5hYnhIU1Jic1pkM0JheUxsM0RxVmJRUldqNXFl?=
 =?utf-8?B?czQyekxmdHhLOHNBM0l0SGk5cHp5eWFyQk1adXNTci9QS1JYQVZrRnUwUklC?=
 =?utf-8?B?ZUVTNHhIL3VnRm41Nnp5MDdiSmlreE9mYUVEbGErLzlGNDZQSTI4VHNYY0RL?=
 =?utf-8?B?YncwbG5iVTFHcTlLVVJSdWVmckN4cm50MFg2a0xHV1NRaHVsdktNako0Rksr?=
 =?utf-8?B?OWtCRkRZdkR4UFJhVHo5cU5xWmdqOS9tMUZxUVYwbXJPclAxOElhemZoRDdp?=
 =?utf-8?B?Y085ZkNKaWFna1Vhd2F0clRvZnZYUi9zc0ovWEdYdm82ZXQvRE5JbHNlR0dh?=
 =?utf-8?B?eml4YVZ3aVJYc0RYWGVlMEhTU2piSVp1VTFMQUdEMnJqWkQ2UlpsNFJqMnQ0?=
 =?utf-8?B?QmRNTVZvUVROek5JYlJrSFNGNE9nU1Y0NW9mVHFYeElOMUFGbjYxNUZjZ2hx?=
 =?utf-8?B?aDRhZ0FFMVREMHlFQ2hsS0Nsa09FU0dCN1BQRWRGNFNscnluVmlVM01mbkFi?=
 =?utf-8?B?V3NNbWZaWEwxK2U4SzFOb0dwRFBOVjNPTWZ1Q0llc21kVkRDUHBSSDQ3Tmlz?=
 =?utf-8?B?VHZQeEZ2ZExYVTF1dmNabDk3QVhuTTltR3lVMkl0SXBjYXlvejcvSnIzZnpQ?=
 =?utf-8?B?a1VwNWNuZUMrMVBGVHVzVHdrVUpXM2h0TEZUaVJvSFowZFFVQmtUdmZEdGhQ?=
 =?utf-8?B?d1BMaE13UGk5bm1PenliWXVEV2o3TGJPSGUyWXF4Y01RTUdId01hK2hPSXRi?=
 =?utf-8?B?OExSWWY4MW9FZVNOUnVSb3NmVlNiZXprdy90dXpoeTFmR3RxNnVSd0VVeU5L?=
 =?utf-8?B?T2w2ZHhWQXFPNnAxTjNiNzFYMWsxVjZPNmVEeWpNQ05vWDBBVGlyMjc1Tkk1?=
 =?utf-8?B?Vm5YN1FQMXNYdStjVEsxSnJSSE1WdW5XNUVwV2JzblgvdCtXZFh0TWJrTDhP?=
 =?utf-8?B?a0lpaEFKeHRTK1B0UnFPcHdYMVhTWkxhVGFxZnM3YUlFdjVnaE9kOGFJaUFY?=
 =?utf-8?B?NnFxdWxuQkorMDhKdXd2MWROSFFiS2VqQjM0MWFRTG9DdG9oczhLRXg3QXpw?=
 =?utf-8?B?SkRueWFWSFFRVWFZclNXdnNoSlYxSk5HMWJMV2tlSHJjbURpVzJhNzRIckFz?=
 =?utf-8?B?YW81dWdoMlVNdkdtOGN2ejBja0pFcm9QTE40TEJ6OVFhQnhDL2RXK2NkZTRt?=
 =?utf-8?B?S25FUEc1bkxLb3YxN0JJQ29BbUg5OU1PWWpaR083QUR4UjE0cE54c3V5b2lz?=
 =?utf-8?B?NjJQUzJQRDBDWVJxa2QwdVM0RFcyQ2xmdlJEdFNEQktCU1FwQ1NQdz09?=
X-Exchange-RoutingPolicyChecked: oQdmGla5i0SmaoqdGbgIMbk+lOHniOQHoVhp4qcd5xUONmBKA1KFFARbI/FwAGVWD1RVdo7jbRKmdYtA5+9yB2maIpHKmm0olrVGKNV5AeWcdaCLlY+oMsnguiceoQKlZNlNV0h+TH0vQbg9lPjRkLKx93KJxoAl1BI4sYYlaw1LabZEKcWMFYC4AyJ3JDhMXLg+NECAmWMfDgO7Dvh0ySk2poxTn0INhhte5zHU14IE9Ly/pbh1vSTpW0Qvb8FezDhWSsx5TCrT97AiddSqaY9Y4C8hURZbWCU/ZTr4g+Sf88u0SlBJzudJA6eYFqBzGhCLQUQOCdIG/b29nRyzFg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b3acf25-b04a-44c0-8cb2-08df5b3d26d2
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:23:51.3928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C9xR8k1LA55e+Cb5QQBiz1cBbz1kRvZ3APmbh8qKRqRsFrZb4JA/lu/rC/j0JL8gcLxZmPq71v6aS5weuSgBUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB9602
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-12-2026 11:34, Nilawar, Badal wrote:
>
> On 16-12-2026 10:55, Tauro, Riana wrote:
>>
>> On 15-12-2026 17:52, Mallesh Koujalagi wrote:
>>> Currently, "Unknown" is logged for generic SoC internal and
>>> device memory errors that do not require special handling, which is
>>> misleading.
>>>
>>> Remove "Unknown" from these messages and include the error category
>>> for device memory errors to help with debugging.
>>>
>>> Fixes: 2dd54f5f3745 ("drm/xe/xe_ras: Report device memory errors 
>>> using SIGID")
>>> Fixes: 896311319968 ("drm/xe/xe_ras: Report soc internal errors 
>>> using SIGID")
>
> Why fixes: tags here? Change is not fixing any issue, it is just 
> logging improvement.

These are generic errors with a common handling in xe kmd. It shouldn't 
be printed as
unknown. Should have a generic print as firmware reports them as 
belonging to soc
internal or device memory error class

>
> Thanks,
> Badal
>
>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>
>> LGTM
>>
>> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>>
>>> ---
>>> v2:
>>> - Update commit message. (Sashiko, Riana)
>>> ---
>>>   drivers/gpu/drm/xe/xe_ras.c | 4 ++--
>>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>>> index 4c0ac21a114a..f5249b4cd976 100644
>>> --- a/drivers/gpu/drm/xe/xe_ras.c
>>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>>> @@ -664,7 +664,7 @@ static u8 handle_soc_internal_errors(struct 
>>> xe_device *xe, struct xe_ras_error_a
>>>       memcpy(&raw_source, source, sizeof(raw_source));
>>>       xe_log_comp(xe, 
>>> ras_sev_to_cper_sev(arr->counter.common.severity), SOC_INTERNAL,
>>>               &arr->counter, sizeof(arr->counter),
>>> -            "Unknown error detected: 0x%08x\n", raw_source);
>>> +            "error detected: 0x%08x\n", raw_source);
>>>       return XE_RAS_RECOVERY_ACTION_RESET;
>>>   }
>>>   @@ -720,7 +720,7 @@ static u8 handle_device_memory_errors(struct 
>>> xe_device *xe, struct xe_ras_error_
>>>           break;
>>>       default:
>>>           xe_log_comp(xe, cper_sev, DEVICE_MEMORY, &arr->counter, 
>>> sizeof(arr->counter),
>>> -                "Unknown error detected\n");
>>> +                "error detected: 0x%08x\n", info->category);
>>>           return XE_RAS_RECOVERY_ACTION_RESET;
>>>       }
