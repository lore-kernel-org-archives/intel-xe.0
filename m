Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B7C606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 09:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GMb3S2Q2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D16010FCE9;
	Tue, 15 Dec 2026 09:33:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2192910FCEE
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 09:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797327191; x=1828863191;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wAyCk5Pt58f0trb4QYtERbry2/JLQrHaLKBOAwDXWPs=;
 b=GMb3S2Q2/GVr3uLBEa6MIEYPAp5HHpSv3elbvy2Fq9JnJcmnsHdnZD8I
 vlaHtnYmGIZ5LM76o8T+tgOPSNiQ8WNbN0L6SFqOTSxyoIUGIXF7pLBTi
 Fx37F5UI830B0UmnZWyDfTs7Vl5X0MoW5vtEuNEVCUpb/4hAQxQZ3zeKv
 jRBd+FHyptLTg2NgJQXu5kD4etRMwT0CQV7gjcnInbUGA5okK6udbxT/k
 ut5YKpviE1vBK7G1cgkYyJQxz0wHR4jrUu7upSCTXM3seaQgv3gL2l2PR
 zTWLw2F86VJIxUA3StJvJhuIMyQYPDpcfwFwauH0tI4k4eJmbSUaKRI4h A==;
X-CSE-ConnectionGUID: CKqsrMEHQKeEDVr5AJJ6mw==
X-CSE-MsgGUID: c4w6KrQyQqynwPnBH1D2Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6270486"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6270486"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:33:11 -0800
X-CSE-ConnectionGUID: tgEalffRTpyOz9XYiDFVhQ==
X-CSE-MsgGUID: fZ3chKmoRtefqUFGevo6tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17155095"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:33:11 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:33:10 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 01:33:10 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.63)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:33:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qB1yJiMZeBWaouwb5RJ59LKRFZdXSP518pH4Ccbee0ecM/adOqtqr159XRWTGAKp2B2xW7+laODFnpTAcA6/eX6+dlpQrqa8cmOgLF3Jckwrau+N9KO4u0vL/FDajwJpGt7HxPsFqE6l7uyuqF/aBlNOpYDXlhtsUa/qbIfS69kwRjGtQuPdbEgOxpRwfB+pLZgNyhFAeGMzh7zdIrddmDXRSgoHWXDQl7SRMWlm10K48JsUXaOPPVRo2jxtar14FlyKlAftiAxkbk+gJW3WvkxKbd5H15nxLAUwV5VO7Yv1lrOKEYzRLca7Llc2Dy6/j4ZSIxF8qxH4pbojoiMGLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wAyCk5Pt58f0trb4QYtERbry2/JLQrHaLKBOAwDXWPs=;
 b=ca1/gG0AXHSEUZCyO27n6wxGRo5kE/YOY1U1vcZn1W+X4uqBdEvQyueRsiC6bAe9Ewgj+CgXkTdgao/6JM5jWCgw75V9ml5ltwb8Pz8glpESbgXTopvMHIwgqFhqn41NVuMVBf8m58bGxqC1tNLLMDTDkdlTmjf5RAc9VJknLyMfnh+GCNi6AUCVXC9u5ShN+enqfuflsXm/S1t2e9RO7+W5GZabiaTzvqeGP3J6I/qOwI6lImYP7bW2Xxp2dC7A2EImMEIAcW/Sdh91PFfLuahpJT40NJfRaR/qrgBp7EF9SylTsi2Bp7MmpH8WHcf4JQ/YmMwEc+8ObZCi7B9rHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by IA1PR11MB7890.namprd11.prod.outlook.com (2603:10b6:208:3ff::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:33:02 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 09:33:01 +0000
Message-ID: <20a97ea2-3cc6-42c8-8834-70531c0dbca0@intel.com>
Date: Tue, 15 Dec 2026 15:02:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/sysctrl: Add debugfs to read OCODE status
To: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <badal.nilawar@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <raag.jadav@intel.com>,
 <soham.purkait@intel.com>, <mallesh.koujalagi@intel.com>,
 <rodrigo.vivi@intel.com>
References: <20261214085309.953789-1-hiresh.kumar.yadav@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261214085309.953789-1-hiresh.kumar.yadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5P287CA0039.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:25f::8) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|IA1PR11MB7890:EE_
X-MS-Office365-Filtering-Correlation-Id: 8019b5a7-e3f4-4138-ae60-08df5a8e6997
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261009223027099003|261021130227099003|261102123227099003|261009221227099003|261028144727099003|261022113327099003|261021123027099003|261021121427099003|261022115727099003|261026121527099003|261022105027099003|261026140227099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: Z+A2BixG+k9Y61N+oVvAgZ66YbjFX9EOlax9dCrhf4nPC5BDOze7GepY0iu7fGDEuPtGyEGa4cerFDi0Q4REkNzf4YMY6d8d3Etyly8i7nGDwsoPEE3AsDrW1Qrrv+XqyhyZwKBIF5Gqakl1hTUi0pGTAlcwTp2PIXs2A+JjnmvvtNGE2wa7xILLKzU7QKwSAu3Jle9K424QsND0ouNx5jVfsk44Sl8WTD0jP1HNsbcLRYR1s00GziDkTDfEhlkJ6vp5PnAGQ6Axe2jruDquLj/IQlCxsKQ/hCBb7OGlgWhQkbk3IXe51BqGUBd3Sra49B//lgOGmS9+5g702OQ/2ltrXz+rH/qa+Mo6+ZmKcf8G64FwKKKsCPlRDRAPoKFybNosrXnl48ZrQ+VolcGK2I9+3OEteHUELW+tj6lEyOWh8dQyUIWZcYIlt9Qvalf9aStIFr93a0rVXg/F7HZXMUKjIy3tZWQdURFg0J/nw8yLHOP9M0NnSod4a3oSkMSb2VWqWR8fIV4zMGyFOKL5JA/OJsG3a0h3+lnONX3zahNzJ7DJdB2YYrJRhx0grEBlZWzETDi4qMNFMZwtQCAUsU1C7EG8ZtZhhHotypYdoq5w2ik7ihvt9KbElHgqGEBzbFE3T0ehInWstoo2Dm8Ief2wjaBcv7fbQQw5NdUVv4k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021130227099003)(261102123227099003)(261009221227099003)(261028144727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261022115727099003)(261026121527099003)(261022105027099003)(261026140227099003)(6133799003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bGtDcVRhOE5KWGlFUG1KUkxyT3hBbHhHYkhxK2RrNXZXaE9CazhsOWRiVFNF?=
 =?utf-8?B?ZXJ5MTlMKzZXdVJhSlFZc1M2SG9wRXVOZ1QxNG8zQlRrV3pETElvTWtrV2Jr?=
 =?utf-8?B?Tmc0bWF2dmFPNUdpY0ZUS2wwRXRtOWlmR1lMNHdwL0RzdU9QQzdiN0pQTFpr?=
 =?utf-8?B?a1BSOWo0czJCbW14Q3N6NVp3ZTVPS1YyVHZTb3d1eVJ1NUZ5Y01zN0QyeXhp?=
 =?utf-8?B?S2E3bmZrYk1mdHFGK0ovc2c0WHROZGpMU2IyWDdHL0pVR2ZHRmF5eCtmV1lm?=
 =?utf-8?B?RnBORERJUysxcFFlS1ZSOWkwTzJ3Nis3UHd3Nm5TSWR6MXVlZElwM1pFL0lH?=
 =?utf-8?B?QzlHOUxJS0dwdUU0MTd5OEdacUEyY3FCblh2NmxOdHV5SW9EcGRSWk9TQW5G?=
 =?utf-8?B?bXVhV0NJRkhhSkViRm9hOTVRNWJBTGo1WEVjU1lUMWxrK2RLNS9aK2NnYW5X?=
 =?utf-8?B?eklPVE95UTRMTm9xaVlKL2FyZGc3bENxQnk1U2dWWnplRzFWSTJFalppQ0RX?=
 =?utf-8?B?SjlUdU8wT1RuR3U0ZDRtY0NNclRMWDllMlhXMlVXWExLOGlLaHN2T0pIZUdX?=
 =?utf-8?B?RWJGZzVDYzcwc1hZS3YxNlBVZkhVOWRHaVphUmtER1ZTRVhGN3lLMmVESlhs?=
 =?utf-8?B?VjZGbWc0N2pSUTYxUDZzU0tkYVEyZ1M1SWwwUm9OUHZaR1NnTEgrS0tIUHgr?=
 =?utf-8?B?eXpDSGpNaFAvZEF0ZUQ1Q3NGM3hoRkQvQmtkazZ3MWtoU01YMEUySFBGckp6?=
 =?utf-8?B?VXR5UGRHSktaMjl3M2hpZnE1VE42VVcrVjBobVdmUURyeHd0VkVmWHpiaUI4?=
 =?utf-8?B?VUo1VVk4QjQ5dTMzN090WHB3bUhMWUVnVEJWbEpLRFg0VmNDZWduVEppanNm?=
 =?utf-8?B?bG1STWE5UWlSRmlwdFAzMitZUGRLMFlnei9pcSt0ekZ3OGUxMWNkeXVRNW5N?=
 =?utf-8?B?ZndaSHA5MjVuZGR1MFdmdkw4cWJadmcvUW1VSWJkU1pNMW1OV242alJVMU9q?=
 =?utf-8?B?WERnZHhkNk9HTzVIUWhlRGRxbSs5MmZ3RjVubjF6WTVNUkRVcHA2VmVyQVNv?=
 =?utf-8?B?VlhySExRY2NZSG15USt1amdia0RwODNOZ2syRVZUQnVLVXBLTElBd0t0SVpt?=
 =?utf-8?B?ZXh0OUl0RWtrMCtpRGppSVZjVHdNdXkrV3VmamIwbkpsKzJSREJkQkFDbmhU?=
 =?utf-8?B?MGV4WCtSRllRWDRWbSt6YnBmZ0wvUVA4UG9CQ1llT1ovNllpUG83blk3SjZ6?=
 =?utf-8?B?ZkNjSEdaRzR4UDFtSTdnR3BJL0hGSjBUVFRCQXh2eWhxZUZCRTZyMko0cTI0?=
 =?utf-8?B?MUt4Tll4MkZxMFVuME9xZVdRZ2xDZjBEYXZqQzQvd1lBODN3WTBmWC9vaWs5?=
 =?utf-8?B?S0JUVTBIVkhnMk8ycEJaNG9pUDFUT3JYWlVPUnBhNUdidkR3QUZtUEZIYnIv?=
 =?utf-8?B?M1BpVUNib2Q3Y2R2akx3OVFKUTBLU1N6alduUTF2ZTBGbVFQZE9sVUNGcjBE?=
 =?utf-8?B?ejc4Zi9acTRNZzlPWHpMRFpwNWxvNDZqME9zZzYyNFphaktDcmFlckhCbm9Z?=
 =?utf-8?B?UlNoT0FmcmFLYno5REJ3SGg0NGNRZFl5cC9sZWp3bFNxcnJtRFZKSUp1anFp?=
 =?utf-8?B?Y2tTUXU4MHBlaVA3YmUzSHI2V1ZXQTE3WUk3N29JL1BBUVJzTjRHMFVXOG5x?=
 =?utf-8?B?Z1BucS9IWWw2YWhnMXdPT1huZWxwWHBsRGtmNzVlSGdaUHVpdFV2UnJhYkNh?=
 =?utf-8?B?S25OQUM2ODJncWNwbUUycEJxTjd1OWVNbFQzcExqMEJKMmJSa0xYaUNyNlo3?=
 =?utf-8?B?MEVRK0lLdGQzNzhXenJqZ2FieWQ0OWJDdGV0MjRlMnFrTkNSQm1lSlYzcE4y?=
 =?utf-8?B?Rk4xY0E5Y2lJK3diUS9NVEF0bHJpb1ZBaTY0bFgySFp3TWJQazVqMk5ObXY0?=
 =?utf-8?B?clpqcUpmWitlditMZWllRU9HQUZyVjFpVVpBQTdDZjVOK0N1dnJzcWtudEYz?=
 =?utf-8?B?LzViVTBEWE80dXlqclZTZS9Ta281S0szSkJUamZjVDBuTTZEY3lNS1FsZTN6?=
 =?utf-8?B?TGFWZVlpelBVOU5ZaE1VVmg1aFBPL1ROWHFpYTJPaGxmS2ROU2xJWVdoOFo2?=
 =?utf-8?B?NEQ0cGp3QmgwSXY3azBZSnlyUkxTaUk2c1A1RFRFV0UzSGIvaVpPblU5RCtW?=
 =?utf-8?B?Nm82dUJlY2o5a1VMU0hMVzBEYnVHRDlSTE1YZkxFUFhtK1NJekxzK3lQSDBi?=
 =?utf-8?B?ZGJaY1FJM1dsVVlYalczK2twenBHaHpzckUwRURzSnhPZzVXRDlUODZUd3FN?=
 =?utf-8?B?UVdsZ0dvMW5BayszMEJwVnJoM2I2TkxDVW4rZExNWXdTVFFrNVJ6UT09?=
X-Exchange-RoutingPolicyChecked: oslzBw7QEU5nr6g+gNWiAc9sEVThXjM+Xog/xMHJVrxx/5UwfJEIVrIta6t5VwoMaMgVyscbuEFz4g+XQc15dXVJdWAjrEW0GwjUa+n+UJEkUoIRdpBWGs4EKkeohbARxKlgF5qHEvEmp5ZvweM4oD3Xqx23u4lBSxc9uUpx5/IsNq3fEYtPxT7dix6no58lCrOG09doLVQlFbQz1rPTHVaztimlgER4iTeLh7FrRANzKrpbfTjEwxK+Hy4CgPmYyV6D/CIkUpb9DVs0oIvecr6MOUh/9+LLZdvzaN9FOdXpFgC788MHdsKToCB2AeAup1ijKvHujBwH6iDyL3O6lg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8019b5a7-e3f4-4138-ae60-08df5a8e6997
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:33:01.7248 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: igZ4tYxZnvxZVC2LKWOYpOH/fym+OFOEZlHQk1v2jci3McW6I+0ktr0FchPtfbhaBFEdKLdDKtfB4URSMBYjgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7890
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

Hi Hiresh,

On 14-12-2026 14:23, Hiresh Kumar Yadav wrote:
> Add a read-only debugfs file, sc/ocode_status, that reports whether the
> OCODE firmware is running on the System Controller.
>
> The file queries the application status through
> xe_sysctrl_oobmsm_fw_status() under a runtime PM reference and prints
> the state from enum xe_sysctrl_fw_status: Invalid, Not Loaded, Booted,
> Initialized or Comm Failure. A mailbox failure can then be told apart
> from OCODE not being loaded or booted yet. The file lives next to the
> other sysctrl debugfs entries, so it is only created on platforms with
> a System Controller, and it is readable by the owner only.
>
> This lets tests check the OCODE state after probe, resume, or a forced
> load, without parsing the kernel log.
>
> v2:
> - Print the state from existing enum. (Rodrigo)
> - Limit the file permission to owner. (Anirban)
>
> Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sysctrl.c         | 15 +++++++++++
>   drivers/gpu/drm/xe/xe_sysctrl.h         |  1 +
>   drivers/gpu/drm/xe/xe_sysctrl_debugfs.c | 35 +++++++++++++++++++++++++
>   3 files changed, 51 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysctrl.c
> index d362e8156fca..7b10f4f2767f 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
> @@ -200,6 +200,21 @@ bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe)
>   	       XE_SYSCTRL_FIRMWARE_APP_INITIALIZED;
>   }
>   
> +/**
> + * xe_sysctrl_oobmsm_fw_status() - Get oCode firmware lifecycle state
> + * @xe: xe device instance
> + *
> + * Callers must only invoke this on platforms where System Controller is
> + * present (xe->info.has_sysctrl).
> + *
> + * Return: oCode firmware state, %XE_SYSCTRL_FIRMWARE_COMM_FAILURE if the
> + * System Controller could not be queried
Comm_failure can be occur for two reasons, if the system Controller 
really could not be queried
or unexpected response length, better to mention both.
> + */
> +enum xe_sysctrl_fw_status xe_sysctrl_oobmsm_fw_status(struct xe_device *xe)
> +{
> +	return xe_sysctrl_check_app_status(xe, XE_SYSCTRL_APP_OCODE);
> +}
> +
>   /**
>    * xe_sysctrl_is_diag_fw_ready() - Check if diag firmware is fully initialized
>    * @xe: xe device instance
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h b/drivers/gpu/drm/xe/xe_sysctrl.h
> index c0b6d4330c88..b1c75ae279d8 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.h
> @@ -21,6 +21,7 @@ int xe_sysctrl_init(struct xe_device *xe);
>   void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
>   void xe_sysctrl_pm_resume(struct xe_device *xe);
>   bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
> +enum xe_sysctrl_fw_status xe_sysctrl_oobmsm_fw_status(struct xe_device *xe);
>   bool xe_sysctrl_is_diag_fw_ready(struct xe_device *xe);
>   int xe_sysctrl_sdk_api_version(struct xe_device *xe, u16 *version);
>   
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> index e0db099ef0ad..c73af77d3c3a 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> @@ -472,6 +472,38 @@ static const struct file_operations xe_sysctrl_mailbox_fops = {
>   	.release = single_release,
>   };
>   
> +static const char *xe_sysctrl_fw_status_str(enum xe_sysctrl_fw_status status)
> +{
> +	switch (status) {
> +	case XE_SYSCTRL_FIRMWARE_APP_INVALID:
> +		return "Invalid";
> +	case XE_SYSCTRL_FIRMWARE_APP_NOT_LOADED:
> +		return "Not Loaded";
> +	case XE_SYSCTRL_FIRMWARE_APP_BOOTED:
> +		return "Booted";
> +	case XE_SYSCTRL_FIRMWARE_APP_INITIALIZED:
> +		return "Initialized";
> +	case XE_SYSCTRL_FIRMWARE_COMM_FAILURE:
> +		return "Comm Failure";
> +	default:
> +		return "Unknown Error";

use lower case tokens here & this is not a error path so better to 
rename it as "unknown status", also all enum value is already being 
handled here, so you can ignore the "default:".

Thanks
Anirban

> +	}
> +}
> +
> +static int xe_sysctrl_ocode_status_show(struct seq_file *m, void *data)
> +{
> +	struct xe_device *xe = m->private;
> +	enum xe_sysctrl_fw_status status;
> +
> +	scoped_guard(xe_pm_runtime, xe)
> +		status = xe_sysctrl_oobmsm_fw_status(xe);
> +
> +	seq_printf(m, "status: %s\n", xe_sysctrl_fw_status_str(status));
> +
> +	return 0;
> +}
> +DEFINE_SHOW_ATTRIBUTE(xe_sysctrl_ocode_status);
> +
>   /**
>    * xe_sysctrl_debugfs_register - Register debugfs entries for System Controller
>    * @sc: xe_sysctrl instance
> @@ -497,4 +529,7 @@ void xe_sysctrl_debugfs_register(struct xe_sysctrl *sc, struct dentry *parent)
>   
>   	xe_sysctrl_register_entry(root, &sc->debugfs.mailbox, sc, "mailbox", 0, 0,
>   				  &xe_sysctrl_mailbox_fops);
> +
> +	debugfs_create_file("ocode_status", 0400, root, sc_to_xe(sc),
> +			    &xe_sysctrl_ocode_status_fops);
>   }
