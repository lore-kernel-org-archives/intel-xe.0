Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B456606A325
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 17:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sq7cq0Kb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BD4F112D72;
	Thu, 10 Dec 2026 17:50:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC6EE112D72
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 17:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796925036; x=1828461036;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=f5MHWs4IAtizrLWgmcSb9OdFHUBInAWPVcQFCY8ay58=;
 b=Sq7cq0Kb020+TP5sn9wpSuLfD2NCEeFvgQ3xvHqgMp7odIV3hOcfd9g9
 igiAd/uqe8bdVvngapCk6W1TEagDBXD2mE7GTV673cTER+4rbDJbKmdXB
 lTopgecbICdvH1ZYuyGjRNcEsDqbuk0PxGzQojtHR0zW3ikQy1hk7IaAi
 42BxozS6z7yZXx5xFCdGogFogMokvT/Z0lFQhDRD2l5LYJP8N7NjeZoOk
 mGZBZyKp8AOD56nCD9+2FisACkGDrMwn6lfxbBfleQ4Dzf8BiFSUBreWj
 xMOS0/3KHBRF1Vd8ISa2wi/0baHWsTjRq20ayIb3je1Q6oFTdjAdSg/QB g==;
X-CSE-ConnectionGUID: 5vxu3elhSm6CpXsN75hzLQ==
X-CSE-MsgGUID: aQRUbejCSry8tDEQoibpow==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="388262"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="388262"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:50:35 -0800
X-CSE-ConnectionGUID: KqKXPNKwS3igGE/XGD/SbA==
X-CSE-MsgGUID: CDir8/AATYOcKWqAE6qs3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15753775"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:50:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:50:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 09:50:35 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.28) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:50:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhxOPjRQ5oCld5mwwEQxQF0jTM7vz41XeyY2ZstXEBdgSgRfcRAQeM52yllF809auGdm0HsEoC7lc0CyC1xEyLMqQrt+M0ld3OekZ5eQ4sjw8zCdPMmpPZpLmwzfcSoNKwIEhYXbEu2rKeSvlL4OOznrsgUXXjIHBQ6aGIkJF3jfuKvaVm2DYHPoerFTG/owZ0uqJYwR/0XYAE8t0NNpLGFx/HUherOH5RWlYbfPvqLqXdHjUbAkVSmnEXRJepadN6x0cXZVZVxpLADA2iSG6RNSywVRTIRS7ZpGUaecGCSP05ue0ulQLbJyV5cSJofse/yjNL17ZpeBzksBZZbmqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jeeBQQebtm+TwcWUurawo6x2vfNr2VSp7aKtHF3/3SE=;
 b=n3AEqbbrZe5rLDs/9Ckzg/7LrF3O6dr9hPM+YyT/Ajbb+vOSQKVNyCLs2Zr4t48SaTKZtpBSTjZz+dpbYOCf3hv71Q2bfza2WxBZMT/0B/QbnDoKsFd2dJDfBbjZfkerpQ+DRzJzytTYSFfrVaifY6KLsqX7B/Z+B00due+zk3hrdt+01VvTqNFHSp208lH9uqD5U0iF6MEIrINXv0yS0FpBlJ9bNYWLOY55w+7lBDVGGwzvsViX0QzlIm8JbVQEn9ta5xZRelUuiGI0v1BZGbOSOAsnWzN+QOVsyipHTtqPhhDM3AZ6hLbFoCuxlLTKSQb++sBz++obAa5qKcHCXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by PHXPR11MB9638.namprd11.prod.outlook.com
 (2603:10b6:510:3cd::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:50:27 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 17:50:27 +0000
Message-ID: <fead533c-4aaf-4258-a5c6-454c2a504d75@intel.com>
Date: Thu, 10 Dec 2026 23:20:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/14] drm/xe/debugfs: Only show the BMG G7 residency
 where the PMT telemetry has it
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>,
 Soham Purkait <soham.purkait@intel.com>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-29-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261209224247.164784-29-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0249.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::10) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|PHXPR11MB9638:EE_
X-MS-Office365-Filtering-Correlation-Id: 497a782e-9893-4c25-549a-08df56e612e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|261028144727099003|10067099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: gBiSO4n8IFFXKD15q6/8LaOEdhsznkUuqMA4CnwPNwAqc8AK1xLrdKg07YIXAIoLlWzhyrYaXnsJR4xFMF501dABF2uothvmx4J7zPaIuYzXqOc2BrDhI32r7zmAZCGQmPdCnQqzMFKrArsTjEHHNpQsQi9qaE5/Tl0HD30+vYBVxHSzmHNgzD9JJP3um/Rs1LjxLnH7C/aibtrXNSRS+BioEK61htXCb6qXQyCbkeZvCNOmL0/8kilmBx+kgls4zNPToBzaJheGPXz5x3FBz0+PF2nvubRJp7MYWBEbO7sv5tbsHU+7+RaQNwICo+kf1qM2Dy8mvW8dIwEkKrWBW7BMEIyyxCY/Y4cGJN2e8+mGd4RoWtSKNoWKR1ILQR6+X5dtPtmskdxSceUw+sDzVxG7o7xeqZs3CgI2DGPN8fAHhszr2rPY6kDz/LLsF08k1442ktul1WrrYmFA+p8kDXlxaGd085OgivJySArZY+RfAAoRc6Rp0zxQr4M5SOuZkEXCfeoLWHLRcjJ4KW8o/+6JdSltoqw8rrOkU1FJtpcyNzMo3JKpp+ue3F4DdefL8LYGFXGdWrgFOhvZnjYnkrdQWuEozPTJ9UxRqurlvLJJVzHv2Pk+PpA9xhWPmLowUwX09pARidhw3zeLEi6lQ2PiMITsDomLJF5GGTrkyYc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cEwvTDRZWW1MSm5HQUpMdG5QckpleGJFQnZKVXdKRG5TRzlpMTJMR2xPaUlP?=
 =?utf-8?B?Y0RYZ0VLZm43Z1o2WWVXS28wZmloVHdXMnpoYVFxUHdwVjhyNWJYMkthKzlx?=
 =?utf-8?B?aVVwWDE2U2RSUVliT2FNenRpdkRDSkVta0Q1NThCSG9EV1haU3ZrVDQwdWhV?=
 =?utf-8?B?aTR2QzNIZ1hYMjdkcnNnV0dTdGNwYmxGNVc2di94Vk9vNmRtK3lITEFKaThi?=
 =?utf-8?B?UTE3RW5aaHdsY0hiTlJxazhRZkpiTitydUg2ZUxkODd0MTd0SXhmWGQzd1Fm?=
 =?utf-8?B?SzVNNEU4ajFVOGdaQi90ZDlLR1pseVBMdS82Wm8yNXNtZjk3TTJ5YkU3b2M0?=
 =?utf-8?B?aFpHMllUOWtIbWo2RU1COHYxa0FVVWFCRGVUajhLTHJyOHhsZ0Z5LzgxeE1Z?=
 =?utf-8?B?S1FlTytFNGhwOUJVUHFUbzA2eWRyUllGUytEVUR4cVhtanR3ZmxBT1c4bkpt?=
 =?utf-8?B?Z2VRRjNmMStFQmNRM3dNM2krUUFVTWpqaTJlYU1mWnJsTHlFOTM2ZS8rc1dz?=
 =?utf-8?B?bkI3by9EMVlBOHd2MURrZm11bll0RFFqWnU3YVhaUkEvVFlvc0pndkI4YW9q?=
 =?utf-8?B?MVFSRXdBVy8vQnJCT1FrazJPZk80TE8vRWI1ZWF4cW9YcDcxY3lvQnA1T3lW?=
 =?utf-8?B?VFFGMTZJVGhKU0Y0dDlqYWk0cVlsNVV2SWV0OFFKenZNYTYzcitiYXlYOGpE?=
 =?utf-8?B?WWxnd1VOTVV2S0ZNT2kza2l6MUhkdk4rWWdINEUwbDQvdUVnY2t3SHV0K2c4?=
 =?utf-8?B?MXc4Y2ZSdGk1dTNVL2t4VnRjcm5DbHV0UmsrWGhrSFZjSVBMbGw4NnZEQVhX?=
 =?utf-8?B?VHl3NHo1ZitEOFgwWlY1aGp6RW85d0ZLTzR5TjdsbWhpYTZhVnBUUWIzYklQ?=
 =?utf-8?B?YUFiSFNGZm1Rd1lvNjVYem9zTlpPVjdSNVdLK1BZZzJuNWtJTlJhRUZ2T3py?=
 =?utf-8?B?Q05oQlJzVTQ5dmI4R25zMXB4NkNOaVFqZFVPNzFOVGd2ZGZ0a252NThwOXc3?=
 =?utf-8?B?RHkxZmpCNVhYTDFHT01IbkE1NXNzOGN4NUFqNHpWYjVYNGlmdlVqaVZYQkJ5?=
 =?utf-8?B?ZnRSRWxYY3NDOFFLUEIya2xnZ0JGeVZMZXVSRkhjMllNcHZoTzNYUk16Qko5?=
 =?utf-8?B?OFllZllid1NmTXRIaUNMOWFhVHhjTDVpMEhqbFZ4TWp4OSszNTNNN0I0M2l6?=
 =?utf-8?B?S1o4WUoveWxteEVobEFJeEpKYXJ1L1pmdmVRR0wxVk8wK1gzU0xzMm9NMG1X?=
 =?utf-8?B?NHlUSEJGOGZDeWhUUkJ6SkhTaHIvREw1cmxCOGJWbURrWEo0VDlBN3d3Q0hT?=
 =?utf-8?B?YlAzd29RSzFueTN5cE1zOWZVV3J2OWgyVmVqZTFJcWdVMDZzRkhsUDRBYkU5?=
 =?utf-8?B?MytqaXNFZ1grWDFrU2o3U0dZblFsNkFFZ3BVOTNjRldFMk1OYUNmUEZGZkh1?=
 =?utf-8?B?OWE5L0FLV1Q4SERURlBaMVJIMkJhdmJJdDNiRnovRmsrR3VyVVZLVGZ3bnVE?=
 =?utf-8?B?cUhscER4VTFlbzRmbE5OYit4YlNNbW9zdEJvOG5LZGh4TmxGRlh0bVJDdnV4?=
 =?utf-8?B?dTRiZWUwSWFtcWtNajRYenBLTm4zbFV2Q3lQNUhrMHh1cFFqeWV5RXVEODMw?=
 =?utf-8?B?K295NXBSMmlQeUpQVGRJcDB2SitDd3pFYnY3dHdRUHpLUlVtU2Vhcy9RNldJ?=
 =?utf-8?B?bDRJbkJxblZ5TWpMdGNtcmVsL3hzUHpxVyt5V2NrUHhyRGhRb0hxOXEveVVS?=
 =?utf-8?B?ZlRzU0VpM2dNQ2NDTHc4YUV5MEhqRER0ekM5dEZLbTV3L2sxUjJpWC9XRmxF?=
 =?utf-8?B?dVZpUU1DU2h5UkVzWHNuSkU5MFVwaVNrQ1VnSGVrSksyVG1MOXh1bkRyc0dQ?=
 =?utf-8?B?ZStXdU92T29NOWtoM2htZHNlMVdBcWxrV1d3NUlTZjRmOWVDMmlrTUFta0Qw?=
 =?utf-8?B?VGorREV1VzBjMWJoK1FiRGwyZGwrbXh3VVpMRDJqTndMTUVWdXkzZWZ0bEVs?=
 =?utf-8?B?eHZlUEc2NkpMcHVObU1lU2x3Rm05SmdrQTAwcU1NZWNiWGk0ZE1wZUN2a2xJ?=
 =?utf-8?B?SEtVSE1QUWRzZGVLS2pqRlZYOFNqVmw2VTBvTXFudVFIL3pqYzUyOFJjcEJ5?=
 =?utf-8?B?WlQ4Rk1tc2lTQ1RQaDNMczdQM2YzNHVLWDMrREYzRjFJR2pzcnlGNngvQTc2?=
 =?utf-8?B?WHdFbEVFZ3BUTEt4Njg3dFZyWkRqQWVZbGllMWJSWjVuYUgxT21sTG9GNGdS?=
 =?utf-8?B?aXVzOG5Rbmk4UVZyMFVKQVI3dXBGaENYV3NxbjB5OXNkYkxZTi8zeTk2djFo?=
 =?utf-8?B?YzduWWFuSytvSERvMFhTRXlPVHNaaU9BVFR2Mkx5ZXpFWlZ1blpQUT09?=
X-Exchange-RoutingPolicyChecked: kEJAyj8HbBZoD0I2axnplbQVENss3hDm2hjjwpnN9i1SI8c4lfyPfzHNxsXMHtYGVeLxgPtAeWp5LhcFk9wumcc8+ozh6nAnRI72B8ty2QPedaZvqindRaT4BrnVG1XQvZ9BYpKl919g38P/HH3mmUPIxrbgiyDmt4Sf9Ne4ZJWDhUg7TmHdYjzQTf2mVPCzT0QeY+VTsqEc+Ufx8DuE99OXWGUV+EbzSuQZtotXEnbS5DpwgsGw53gXR5tQ68b9R226l4Dja2vw2h2T33o1QQwg+yHcBxs3LefhVZp2MOA9+CC7NSkmyo32UywjsBf+kLjfQ2XpSCI3lOUUVM9FsA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 497a782e-9893-4c25-549a-08df56e612e3
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:50:27.2392 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZSCSfiiuBQxYCKXoG0Hp/Sp9VkSNm4/rVdnZELQPhWkhL9by4hhtI3pQkqVv49tTaYYUPK51bZbKmGUmTQvQEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR11MB9638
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 10-12-2026 04:13, Rodrigo Vivi wrote:
> The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
> 0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
> read, the PMT telemetry has ADM_C6_RESIDENCY instead.
>
> Leave the G7 residency out of the definition of the first two, and leave
> out of the residencies in debugfs the ones the telemetry of the device
> does not have.
>
> Behavior change: on BMG with the first or second PUNIT telemetry,
> dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
> ADM C6 residency. Nothing changes with the third one.
>
> v2 (Rodrigo+LLM):
>   - Log at debug level the residencies the telemetry does not have
>     (Karthik).
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
>   drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
>   2 files changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> index 174e2893b038..b8901f686473 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -156,6 +156,10 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
>   	int ret;
>   
>   	ret = xe_pmt_read_sample(xe, sample, &residency);
> +	if (ret == -ENOENT) {
> +		drm_dbg(&xe->drm, "%s residency is not in the PMT telemetry of the device\n", name);
> +		return;
> +	}
>   	if (ret) {
>   		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
>   		return;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 613fa03fd617..d96707b98a5b 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -819,8 +819,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> -	/* ADM_C6_RESIDENCY in this revision */
> -	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
>   	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
>   	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
>   	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> @@ -840,8 +838,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> -	/* ADM_C6_RESIDENCY in this revision */
> -	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
>   	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
>   	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
>   	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
Please a the fixes tag mentioned by sashiko.

Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state 
residency counter through debugfs")

With it : Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>

