Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1251E606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 07:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hi20zYFM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C877710E104;
	Fri, 18 Dec 2026 07:15:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F91310E104
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 07:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797578112; x=1829114112;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=gYG+hl5ptogIRHILpIQwSvSPpo1eL6oSSKnC7C/6P48=;
 b=Hi20zYFM7p6L4z6lyv0cpxqG1xJK9288ZWNTzjw0YL9Dw1E3PhW7XTvM
 +EH2liLCQ59KMKJkBYthLuw4Vh0QYGcomVzjmMJ+wNezgQKmpxhOJjBYw
 +cZ/bF1apcQRfAmmcM7F35YKtCaI7DFujG3GWFWLFtCcumTRIiFJ5fP9b
 FNdj9kCTY+x7dpFUwHAC+0HfCasatObNWO4phNevpgt3YGQByVNZ5grN+
 05HsiTQ9M2h4L5Rnuat4BXH2PZBe06nYd4WQ4v5nps2m06mu8PwD55/lx
 7PKvs6pejI1OfHBppMuTFdywsWsWuvT4+cGOKpyqQ31krWbr+zBURP3NQ w==;
X-CSE-ConnectionGUID: gFHUTvCnRSC9xlExJCEVog==
X-CSE-MsgGUID: FTWyby1RRP64sfXb5lNdbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6796818"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6796818"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 23:15:11 -0800
X-CSE-ConnectionGUID: a0HkHJnRTcudesmexGKZpg==
X-CSE-MsgGUID: kPxwBxwuRKeUaLvVIqAU1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19619596"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 23:15:10 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:15:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 23:15:07 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:15:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywXdDFk0DdoztRbAZCl9ML6DO92nv2GFF9IJ1onag4Q1X1qAXKh90SwlwtDMqARx91bk6V2toAjp4Rkw+cI/GcJpp3AyO+Bzp515AH11uO63TfXc6nMGjDTm2iS8frBvKwAQt7IR1KQOEmf9Bx8d1f3fkLEqGPovQwvs1FJqYBWb4TddaWu9/SDfSAzyasG/wyZPdkjY2nEeVDSqgPrHhB6V9VPu5m2p7uJBk9HFSsvKFFt7SxQDQI8C66By1RDoNAyC6B+VdG2NDeJHA9U8TUoa7WUwsZv9wDgbwRXMqf7op9ip+zFkCy5lI+0XolKzsXaS4eOevDyMdMRbPH2SCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gYG+hl5ptogIRHILpIQwSvSPpo1eL6oSSKnC7C/6P48=;
 b=XH0wRLV+RDp0ww4ZItS56AP5yTZb+9lQAKa+KPGsTXT7JpIlWVjf6aMI3Y4Vp2rzIYr7xCdQFB/1SXO1BqzPazxUVLZmzHYdYXTBBWKqcvseNRpp/LtC/S3ymIg42WtCzNTvg7SVuFh3Rrm8G7p/GEEW8ntwSyVeeqoAnfFzn79iHJN/ogxOiU21P16a0F0ZvBJKXxbtj3BDT87cxK7FckFzSxH8fhwMXnIbgJhLZg7AxmkoquT/pJnDYFORX8nxeajkSKOSR0qI7NHK1tJVKhlE+3cQAmydTJwIbg1FxLDpi6rhNTIXmLf2XLUaie/Q5bTlv97eoT8Dgtd/SH29tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by SJ0PR11MB4877.namprd11.prod.outlook.com
 (2603:10b6:a03:2d9::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 07:15:03 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:15:03 +0000
Message-ID: <671b3e73-d8ff-4f35-bac3-fabe656c73cc@intel.com>
Date: Fri, 18 Dec 2026 12:44:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>, <ravi.kishore.koppuravuri@intel.com>
References: <20261217154020.1292492-1-karthik.poosa@intel.com>
 <20261217154020.1292492-2-karthik.poosa@intel.com>
 <ayRGdrREaxlsVA_n@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <ayRGdrREaxlsVA_n@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0026.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::7) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|SJ0PR11MB4877:EE_
X-MS-Office365-Filtering-Correlation-Id: 2902a2b2-cb85-4708-0578-08df5cd6a25e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261009223027099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 7ce5DG5dv0BUG1UaTONk/6LFAYMixBvPSIB34zNlpTIotO6ZfjQ8RnzW1z/V1wUMH8WxNjmdKK7tmWdHh2hwMp+drkLjDtTtj4TXzkOWEzQuJS4TB3aWrabJtIZNg/2y5vqB+cztEK95ZwEtLspaAFGo6sHL+8sgV35D391MAc8BDWgqr22ha1xQZAmW0cM8dbIjWWqkk+nU0yrpq8WF9/q8c0nAAIAiJ/X1XgNOjZSUJo181Sexxr8+kqlJpT8z4DYV+8pPQ3PW0X5UT543lbITHD+gSP0PLXBwugsc403tXmmF73/VYSPjQ32VXTIIvIE4imiOIq021mMFZkplon2uM6Vj890rS7iCASrLVN6Mm1+qurfBVXD/XL2TFQ8XjVVAb/xpYgY9XPcLbTtV29c3D8ldHD30RX+eutsrM2Q8IuKaytDHngJ2v95MStHgLCW28zDp+GpyGE7Wa0xzl0MJzo6sNIUDJNOrxdKAbajN4VhXfIL+g7XXWkiKODzavjj8sytlfONvUyBm5/YxStUPNBaTtj0wjij137jsqHLTtbgziSn4koGxTxSthASmeZkKKRC2hY8AIoMqVEC0/RmLsMc1eR2SYTIn3Gbn8634eypphSLZ/YFu/L8NXaZ0o4cJwVD46BTF7schjwaeyMFfwy8uzVjiUnvCq08hbTw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YmNXWm9CNlNTaDAvNEd4STBYS3I3UnZBamVmTzU5RGh3c0tscm12QW5RM2lD?=
 =?utf-8?B?S0s5YnFZZHNyNzRNYTNVMFo0OUpvc1dybngzRUUwb3E2bFh1eDB4RWJYRzBE?=
 =?utf-8?B?WTdqYXZ4S242Wkt3OFlIVDBoYlVOU2Q4WTF6WHprZ2x1Z2Ric1lzbkNMcFlF?=
 =?utf-8?B?eTA0SGw1Um4vb1N4S2x5ZDZJeXZuSDN5VnQ5dHFndmVicHo2dDlHTk9ac1hK?=
 =?utf-8?B?a2Jibk1ERWxMbThuK21vWEJkOC9DaExIaUhvbG9lNzB0NWRwQWF5ZVlSYXhR?=
 =?utf-8?B?L1pCM2dSU3dNVXJGWlhHOFZVZWorWUk1MU5admZueFMxcDRSaTdKbkhrd3Fr?=
 =?utf-8?B?VWFWWk5HMHIyU00wL1N4eGlmcUp1MmhIdGEyMms0dkdBYlk1VXlHSVFBUDE0?=
 =?utf-8?B?Skd0TzB6TVA2dUk3M3Jlb04xMlRIOUVoODdZOTVFc2xiNzZNSXpmMjFhVFIv?=
 =?utf-8?B?NmJldFB6R0RHMklrUWJtelY5bmlaZnRhdkh1WVZsU3ZRa29IbXE4V2o0eGVW?=
 =?utf-8?B?TTdzekVpSkR4dUQ1ZGZVWlV1Q3FDNGpzV3RiL3hEZTdpeG13UDkwQlYydUZ6?=
 =?utf-8?B?M2ROMnd0K2NnemVOTTZVMmRkZDdHVzY3bnZZaXBKVXFDQ1VWNE9wVGE4OUl1?=
 =?utf-8?B?Uys1MG14cG1ETWhVOFJFbnliaWhYQkloTWc3eGpDZEZUNVhtZUdzelZ5MmVo?=
 =?utf-8?B?dzU5cXNIN041T2ZzWGtPTHVvR2IwVDZzcG5wWXlkT1NKUHBNbTU5eEtic0tG?=
 =?utf-8?B?ejIvL3NlZTdUZVl5Y0dybkczT09SaVBhV1ZlQjZlOGhpcHVLMHU5Z2dqbmNv?=
 =?utf-8?B?UDBxbG92QVg4bStEc1RqcUJyZXVxQkRKRWN2bk1qWmpNUzNVVzdyWnUzb1VD?=
 =?utf-8?B?TktMSXlQVTdERHl0THh6cFdIamsvMlYyOHFhOFl4VDdkNVFzWFdweTNCakNI?=
 =?utf-8?B?dVRrMzBtOFlKSFUwZnRsU1Q2MEpySEdza2NMdzJwS3NSQjdCSEx0KzZ2cGtH?=
 =?utf-8?B?dCtDZmJScU41SGRyVHlxbTJueXQ3b2hsdSsxdU52azZSb1dPS1hHL2ZJZHdD?=
 =?utf-8?B?Szk5b3ZReWp5N1laYWE0SmU0UXBONEJlN0Fxb0k3Q1VsTWI1andOT2xuQ29U?=
 =?utf-8?B?aEJieFo4dmZpYVVheTZJZW94K0V5bXQ5TVZyOVEzc3lxckh1ckFTem16ZG9M?=
 =?utf-8?B?eWswZmhTTEowZFBRM3E3MHJqSk5kamlxY2dSTHVpWHBscHMvMG5HOTd0c1lG?=
 =?utf-8?B?TUNtVURtSGZWRkp1QjViajc3K0ltMGhLUENiajFvQXJXSUVJMHV3b09JTGhU?=
 =?utf-8?B?US8wSm5pMEJXb1NMTWkxMG1xNEJET0g3QUFzZWgreGNQOVI4ajYzOGVxR2tC?=
 =?utf-8?B?ZnNLek5CbzIxbVVpbWsrbnFTY3hhSnIrNkVpTXUzRFJKOGFjUzExcnJmR0Vx?=
 =?utf-8?B?bW91a1V6dFZtUG9mMVBJejdXUmQveTA2RXFxakR1Zkhad0RpeHhmMUxocGxj?=
 =?utf-8?B?cUxKbnVaTkVTcWhGWk5JZGRvSm1UVHpMY2NBQTJzNGszZXl2VDBpaCtEbzBC?=
 =?utf-8?B?WGNsYk12djJ0Z1ZybDJQbnEwYUhDdEVqTUxEcHRTZlFkTTRnZ0lPTHh4YUhs?=
 =?utf-8?B?dTBiSXk0TG9rdEJVcnorWHlzejc5aHlQd3dSWS8vRkthOXcxUXluN1ltQTlS?=
 =?utf-8?B?RGlzRndoVjliZHBiTVFCTGZxMVZpdW5KZ28wLy9BampQeC9GYWVOSUhkWU1P?=
 =?utf-8?B?S3BNYVRYSDhvcWh1aEJFajA2cEJHMWdOYmEzUFJDUlgrQ0cxdUdjbTA5dEVS?=
 =?utf-8?B?emRrRlQyK0ovQjlVa1h3VmFyeXU1RDlRSHJqc0pBYW1OUkcwaGhNV0JNNU9l?=
 =?utf-8?B?bTV6Z1V2eGJobHNTSnFXMnY3WG93czRDaXcvcnJ5dFpoSG9ubTdVUEpVeXVP?=
 =?utf-8?B?ZHpodFlBcjN2TzZ3MURKTEVhSGl5ak4vbkhCVUZjMkE4WmtHOUdkVXFTT1Ba?=
 =?utf-8?B?NE5aVDVQdGxna2t2WnN3RVpERnZCRVZkVFVnZG16MlNoOFNLejdwYzdDdlBU?=
 =?utf-8?B?bWNENFJwaVVibkQrak84WXdXRzAxSFBkOXAwNHdsZm9TcjgvSDJmU3NlZmoz?=
 =?utf-8?B?RFhGQTEwR1g4blVyMHMvYXAzK2RhMUUrMklXOVhQVjR2K0FVWjNBaDhkejIz?=
 =?utf-8?B?ZUpQUUhReXkyRktyT3o1MVY4Y2ozSmt3NldhRTRtdTFGR0pFL1pPMnl4dWtN?=
 =?utf-8?B?T0FtRWllV1h0YlE1ZHVYSGpPWmZXajVRUUZMSDF4Umx2MzY5OTBYQXZDak9C?=
 =?utf-8?B?ZWx2S2RDMzJXVzcrR0N5SUQ0enJkUVZKV3pwOStRV2Y3UFpVZUFhZz09?=
X-Exchange-RoutingPolicyChecked: fLnJOfBeVxs4JVGp3R9PwhKT5Ak7eEtgXh8yQzy3wKSNNDthddvu4JcWrJU/GkS3/+DUmEQ5uiZRKzwbsOTggqqTwleDDlDJbNiDTOZ2inB1LWVK7o0oQJ5VpIKrxZWHGt4qk7aEHM10y8hKNcpb6qyiAAAIQA3JKFZcuLVgNnYAmrR3sR39oICgaOe0veune/lS4CHs0l6DpFKIWVkKYa1oF03UsmSabKFAllETtjzpxDsvOq7yJO/OhpyD5pMuFQ+Cu8bgbuaHrJm2qsNJmfdSgWJi9y1W2IaB3V3yKXcnulr22L1VlL+r/WAhzZrIjvjNDsPlcb4x8/bsCJpE7A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2902a2b2-cb85-4708-0578-08df5cd6a25e
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:15:03.0092 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UB0yB25GL4TKzucY3v8Rxf9lf1hp4W1uMc9edv5DQujjbjKZnNigUUOtFaobPIN+OUhKewnYIClrYRNiH32YgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4877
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 18-12-2026 02:00, Rodrigo Vivi wrote:
> On Thu, Dec 17, 2026 at 09:10:19PM +0530, Karthik Poosa wrote:
>> Expose temperatures of platform voltage regulators VR 0-3 and composite
>> temperature, read from PMT telemetry, as temp86_input to temp90_input
>> with labels vr_0 to vr_3 and composite.
>> Channels are placed after the VRAM channels to keep the existing
>> temperature channel numbering unchanged.
>>
>> Only input and label are exposed; critical and emergency limits are not.
>>
>> Supported only on CRI, not on VFs.
>>
>> v2:
>>   - Add missing PMT sample offset of composite temperature. (Rodrigo)
>>   - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)
>>   - Changed warning log to debug. (Rodrigo)
>>   - Add a debug log for unsupported PMT temperature channels.
>>
>> v3: Rebase.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> ---
>>   .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 19 +++++
>>   drivers/gpu/drm/xe/xe_hwmon.c                 | 76 +++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_vsec.c                  |  5 ++
>>   drivers/gpu/drm/xe/xe_vsec.h                  | 10 +++
>>   4 files changed, 110 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> index 81c0c8217d4a..091d7695f5a4 100644
>> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> @@ -235,6 +235,25 @@ Description:	RO. VRAM channel temperature in millidegree Celsius.
>>   
>>   		Only supported for particular Intel Xe graphics platforms.
>>   
>> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_input
>> +Date:		December 2026
>> +KernelVersion:	7.6
>> +Contact:	intel-xe@lists.freedesktop.org
>> +Description:	RO. Platform voltage regulator (VR 0-3) and composite
>> +		temperature respectively in millidegree Celsius.
>> +
>> +		Only supported for particular Intel Xe graphics platforms.
>> +
>> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_label
>> +Date:		December 2026
>> +KernelVersion:	7.6
>> +Contact:	intel-xe@lists.freedesktop.org
>> +Description:	RO. Label of the platform voltage regulator and composite
>> +		temperature channels: "vr_0", "vr_1", "vr_2", "vr_3"
>> +		"composite" for temp86 to temp90 respectively.
> Missing "or" before "composite".
ok
>
> The PMT definition names these VRs: GT (VR 0), SA (VR 1), DDRQ (VR 2)
> and DDRQX (VR 3). Should we use those in the labels, like "vr_gt",
> "vr_sa", "vr_ddrq", "vr_ddrqx"? Or are you trying to be future proof?
yes, that is why I kept it generic.
>> +
>> +		Only supported for particular Intel Xe graphics platforms.
>> +
>>   What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/fan1_input
>>   Date:		March 2025
>>   KernelVersion:	6.16
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 30b2cbe9ec7a..55d2d4f82d78 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -58,6 +58,11 @@ enum xe_hwmon_channel {
>>   	CHANNEL_VRAM_N,
>>   	/* Compile-time upper bound; actual channel count is hwmon->temp.vram_count */
>>   	CHANNEL_VRAM_N_MAX = CHANNEL_VRAM_N + MAX_VRAM_CHANNELS - 1,
>> +	CHANNEL_VR_0,
>> +	CHANNEL_VR_1,
>> +	CHANNEL_VR_2,
>> +	CHANNEL_VR_3,
>> +	CHANNEL_COMPOSITE,
>>   	CHANNEL_MAX,
>>   };
>>   
>> @@ -1055,6 +1060,7 @@ static const u32 hwmon_temp_config[CHANNEL_MAX + 1] = {
>>   					 HWMON_T_INPUT | HWMON_T_LABEL,
>>   	[CHANNEL_VRAM_N ... CHANNEL_VRAM_N_MAX] = HWMON_T_CRIT | HWMON_T_EMERGENCY |
>>   							 HWMON_T_INPUT | HWMON_T_LABEL,
>> +	[CHANNEL_VR_0 ... CHANNEL_COMPOSITE] = HWMON_T_INPUT | HWMON_T_LABEL,
>>   	[CHANNEL_MAX] = 0, /* hwmon config terminator */
>>   };
>>   
>> @@ -1080,6 +1086,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
>>   	NULL
>>   };
>>   
>> +static int xe_hwmon_temperature_decode(u32 reg_val, long *temperature);
>> +
>>   static int xe_hwmon_pcode_read_thermal_info(struct xe_hwmon *hwmon)
>>   {
>>   	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
>> @@ -1171,6 +1179,59 @@ static u8 xe_hwmon_pcie_temp_index(const struct xe_hwmon *hwmon)
>>   	return TEMP_INDEX_PCIE;
>>   }
>>   
>> +/* Platform VR temperature from PMT in IEEE 754 format. */
>> +static int get_pmt_temp(struct xe_hwmon *hwmon, int channel, long *val)
>> +{
>> +	enum xe_pmt_sample sample;
>> +	u64 pmt_val;
>> +	long temperature;
>> +	int ret;
>> +
>> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
>> +		return -EOPNOTSUPP;
>> +
>> +	switch (channel) {
>> +	case CHANNEL_VR_0:
>> +		sample = XE_PMT_VR_TEMP_0;
>> +		break;
>> +	case CHANNEL_VR_1:
>> +		sample = XE_PMT_VR_TEMP_1;
>> +		break;
>> +	case CHANNEL_VR_2:
>> +		sample = XE_PMT_VR_TEMP_2;
>> +		break;
>> +	case CHANNEL_VR_3:
>> +		sample = XE_PMT_VR_TEMP_3;
>> +		break;
>> +	case CHANNEL_COMPOSITE:
>> +		sample = XE_PMT_COMPOSITE_TEMP;
>> +		break;
>> +	default:
>> +		xe_dbg(hwmon->xe, "Unsupported temperature channel of PMT: %d\n", channel);
>> +		return -EOPNOTSUPP;
>> +	}
>> +
>> +	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
>> +	if (ret) {
>> +		xe_dbg(hwmon->xe, "PMT temp read failed: %d, channel %d\n", ret, channel);
>> +		return ret;
>> +	}
>> +
>> +	if (mmio_temp_valid(hwmon, (u32)pmt_val) &&
>> +	    !xe_hwmon_temperature_decode((u32)pmt_val, &temperature)) {
>> +		if (val)
>> +			*val = temperature;
>> +		xe_dbg(hwmon->xe, "VR temperature for channel %d: %ld\n", channel,
>> +		       temperature);
> do we really need this one? It prints on every read, and also for
> composite, which is not a VR.
kept it for debug,
but I think we can remove this, if we do continuous reads for monitoring 
this will flood dmesg.
>
> With those addressed:
> Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>
>
>> +	} else {
>> +		if (val)
>> +			*val = 0;
>> +		return -ENODATA;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>>   static int get_mc_temp(struct xe_hwmon *hwmon, long *val)
>>   {
>>   	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
>> @@ -2024,6 +2085,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
>>   		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
>>   	case CHANNEL_PCIE:
>>   		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
>> +	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
>> +		return !get_pmt_temp(hwmon, channel, NULL);
>>   	default:
>>   		return false;
>>   	}
>> @@ -2104,6 +2167,7 @@ xe_hwmon_temp_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>>   		case CHANNEL_MCTRL:
>>   		case CHANNEL_PCIE:
>>   		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
>> +		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
>>   			return hwmon->temp.available[channel] ? 0444 : 0;
>>   		default:
>>   			return 0;
>> @@ -2190,6 +2254,8 @@ xe_hwmon_temp_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>>   			return get_mc_temp(hwmon, val);
>>   		case CHANNEL_PCIE:
>>   			return get_pcie_temp(hwmon, val);
>> +		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
>> +			return get_pmt_temp(hwmon, channel, val);
>>   		case CHANNEL_PKG:
>>   		case CHANNEL_VRAM:
>>   		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
>> @@ -2888,6 +2954,16 @@ static int xe_hwmon_read_label(struct device *dev,
>>   			*str = "mctrl";
>>   		else if (channel == CHANNEL_PCIE)
>>   			*str = "pcie";
>> +		else if (channel == CHANNEL_VR_0)
>> +			*str = "vr_0";
>> +		else if (channel == CHANNEL_VR_1)
>> +			*str = "vr_1";
>> +		else if (channel == CHANNEL_VR_2)
>> +			*str = "vr_2";
>> +		else if (channel == CHANNEL_VR_3)
>> +			*str = "vr_3";
>> +		else if (channel == CHANNEL_COMPOSITE)
>> +			*str = "composite";
>>   		else if (in_range(channel, CHANNEL_VRAM_N, hwmon->temp.vram_count))
>>   			*str = hwmon->temp.vram_label[channel - CHANNEL_VRAM_N];
>>   		else
>> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>> index ae545d97fe06..c5c6e336de34 100644
>> --- a/drivers/gpu/drm/xe/xe_vsec.c
>> +++ b/drivers/gpu/drm/xe/xe_vsec.c
>> @@ -885,6 +885,11 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>>   	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
>>   	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
>>   	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),
>> +	[XE_PMT_VR_TEMP_0]			= XE_PMT_SAMPLE(28, 32, 0, 31),
>> +	[XE_PMT_VR_TEMP_1]			= XE_PMT_SAMPLE(28, 32, 32, 63),
>> +	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
>> +	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
>> +	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
>>   };
>>   
>>   static const struct {
>> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>> index bc37e5f0dbda..17b72441855e 100644
>> --- a/drivers/gpu/drm/xe/xe_vsec.h
>> +++ b/drivers/gpu/drm/xe/xe_vsec.h
>> @@ -27,6 +27,11 @@ struct xe_device;
>>    * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
>>    * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
>>    * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
>> + * @XE_PMT_VR_TEMP_0: VR temperature 0
>> + * @XE_PMT_VR_TEMP_1: VR temperature 1
>> + * @XE_PMT_VR_TEMP_2: VR temperature 2
>> + * @XE_PMT_VR_TEMP_3: VR temperature 3
>> + * @XE_PMT_COMPOSITE_TEMP: composite temperature
>>    * @XE_PMT_SAMPLE_COUNT: number of samples
>>    *
>>    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
>> @@ -49,6 +54,11 @@ enum xe_pmt_sample {
>>   	XE_PMT_PCIE_LINK_L0_RESIDENCY,
>>   	XE_PMT_PCIE_LINK_L1_RESIDENCY,
>>   	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
>> +	XE_PMT_VR_TEMP_0,
>> +	XE_PMT_VR_TEMP_1,
>> +	XE_PMT_VR_TEMP_2,
>> +	XE_PMT_VR_TEMP_3,
>> +	XE_PMT_COMPOSITE_TEMP,
>>   	XE_PMT_SAMPLE_COUNT,
>>   };
>>   
>> -- 
>> 2.34.1
>>
