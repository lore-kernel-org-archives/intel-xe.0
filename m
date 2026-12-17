Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6617606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JU3yAu61
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63D83113435;
	Thu, 17 Dec 2026 22:19:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98B25113438
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797545949; x=1829081949;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TzRDK997eSIbzSMFdHxcYaUaKvapjQH0Q/lBBHRdnD8=;
 b=JU3yAu61u1EIOtA5a2Utn/84tPu80NKzLgbzb+Aiyj6ZKPuCkpJ8Aoyd
 Q0/hfM13USQpn4rCE8ETzxgSZdyVz2jmWKAaD+qFrF73KPySCoN+Y7leJ
 RF6kHsmbpmaa57K1Ta0cTqhGO7WIiuITS+IQ9wrtqEpjAWFWpJZG3eIQJ
 jDL4aucyOR82tPrB71MnJHszKSXRkR7Upx32/4YyojMCgKPY4dMQMvdo4
 wLeW+vGseagaAeiEXn23uf137iakZ6QHvoRZdnELwIHc4OGI/tR3AYcyt
 2GAXLt8gcpd+1yh1qrMpDsahrlydpmJoEx0t8mmYPjOaHFLy0nplHdWk2 g==;
X-CSE-ConnectionGUID: AeRezrK3SriRAaM2JZSBQA==
X-CSE-MsgGUID: ywcOsUJSQeq4tSGvbuGjzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6758245"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6758245"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:19:09 -0800
X-CSE-ConnectionGUID: SJESujw3T7GUlR5iPOxMnA==
X-CSE-MsgGUID: BPxCkUUFRN+sZ/54suVG+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19461984"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:19:08 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:19:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:19:07 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.18) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:19:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jbXy26bqDm30HY6yue1cW/w0NWdA4t/4TRjn/J5yqhkhc/7svIhKQ3IP5TV8BqsCoCxvxewRnTS65/4GLgvNl0yi0WuFSryDyMkGQcLYPyCcNwEbB6wORYVzxuaw7nBfDMVWN28aFJExV4XpcaFRM7yyaY2ACJZoxCkq6IUfcuCLXVacm76ZSumfULwI73PJumhZpdJW0Q2EVSI1zXsFxw/F6xJPRxOspSgYXgswbbtC4DULk0NpjsARLYokp9hFEvQTXMm+yVrLF6jxV2M/HIgXhBN3lklJq0gbGq9iIfcL6mzGWM+n07lscs0zfRtzeElZ5TEQFX+IHpBuTI/9qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TzRDK997eSIbzSMFdHxcYaUaKvapjQH0Q/lBBHRdnD8=;
 b=i07H/T9b+j0cTT2AYYIVv9pm0dCOswgOiYsohf6rcXH/GAPMeXMUlbBllmEYPmzyPEJ6wPMSfCbn7QowUuXK9ko/L7ySKlBG7BMw/uKfjB5etz7V2e2rAgfruoceWY1z0wykNQsSWbANdQpW+zlhBiNB+21bOMEhitRpxCDMvfCsmHnp+mEmY5EayJSrrxX7rEn3xIJEfhYwaAqHMu+Uc/+4yZwXn2wei55y4G/r7MKES57IYvm3Rn3xCFNeEQnTjJLFGBMl76PKlBLS0djHZzeU+RjB6XvgCtnzvw2sTkPHmuY/kDbuUHIozkuNNEZRZCAxxcGyJoi88veSPacSwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by IA1PR11MB8247.namprd11.prod.outlook.com (2603:10b6:208:449::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 22:18:55 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 22:18:55 +0000
Message-ID: <bf213171-792a-40ce-b5c7-ba2eec4b2ec4@intel.com>
Date: Thu, 17 Dec 2026 14:18:53 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 05/15] drm/xe/pf: Add sysfs controls for VF GuC log access
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-22-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-22-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR05CA0033.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::8) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|IA1PR11MB8247:EE_
X-MS-Office365-Filtering-Correlation-Id: 6257d7f7-7968-4e26-fd0e-08df5c8bbcce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|5023799004|4143699003|56012099006|6133799003|18002099003|22082099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +7z7lNVVI9KesoEv0J083gjFpp1bnuwYNwDJT2l3Vq53GcrnV7wIgWnqOfl7OiXOdSCjJvCgtjLvMbtwYPOj7PwaLF0uDT2vvbnOhxQnpqhG0g/P9HvSa9Bk6cHV0Kn+b4IV5Z5XcnGMxKaA2kihzc/v2nsgHRBtoxLlJmgELWlQ+zsfbU6+sesjVwjtZ7mHz2S9e+/RsPx0ISpQmSOk81dgkNmm7Sz/UDboBxmhMCEDanyvxCaYQuAYw8hk8ss3QUyuHr+K15dn/z3WYP8FyyyMT/qhHWRw5B2dJ0NbcIDaHZEMF71WqkMsRtXP5nC8BaWx0azvZrDMJN69i3e1mfveOvo3xDFG7tdOFyXIrwKpMhXTpECCPFYXrPGqgGSjmLgEyWcthfICfmfPiPjMY4Z2Lf/2VAQcQMRMQI1LBe35xjZF5BTOuDAXzfrNSrEr9yWipAUurwynnztYiRktAPl7V5NyZd16G0w2v1BBJQnYuP95dFVqLIB7edYIhRM0wwZ2Nc6k1bVgF+23MYaKY9g8lhLI9MoZrvVVdvsRHf8vl5jJwLiogxv9OqPdamD3F7AI+390KBxOaPpv3c7jLlrmXWVD3VGqrrF9oNqB3v5SKWwCwzZOs2tqxwxoAjw4I7fsQiVlptDX6y0Lx4PYF+SUJIVDCfAlv+fFK/6rHIk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WFNWcm5OcEhMTXhlRUdkUEd6S3E2enFvUjZack5BZ0tmVzFLV1BYZTRkdm1K?=
 =?utf-8?B?eXp2b0FRckt5Qm85bkZYanF0c1g5bmRLR1NpdFMybTF5cXZiRlJKNVhRdnlU?=
 =?utf-8?B?RUExWS9GRmp2bklTMER6aU90QUJjOU9ySFcxRFI1VlpuREVTcUpHUzNSdDBm?=
 =?utf-8?B?QzQ2SHdqK1pML2VLVlFIVWpiSkovbXRXQmpuSkxEdmZBdm5sRkFXZmd6R0Z4?=
 =?utf-8?B?b1MrUzJCU3YzRzNZSkJmWXRGeU00eUZRY0lNaWQxcWdwYzY5V0xXSnF4c01n?=
 =?utf-8?B?OVNnQlNXTkU4dGtPQ05pWm8zeFA1NUdwZ0pRSUxkRWRSZHpyd2JObzhoZFRv?=
 =?utf-8?B?d2t4VXlKVGxVSzRRUlovM3lSMUtiVnZPaWtCMFB1bWpyZWZQNjlHeHdQK1Ju?=
 =?utf-8?B?NWwvQ2JiZDJRaHNxYUUweWxGelh3NlpERE1va3Zhc1pISTdvZTRmY0RrTnRL?=
 =?utf-8?B?bDcwRzY5U3BTSnlJaUVVZzRNSXY2M0Z6L21TdGU3VFlyZUxTVmtIVDlUVFpY?=
 =?utf-8?B?Q2JHTXlZNXIranNPME1Kbmp0WUVUOWxHWXV6S3VkSUlQTktNMHNTbzVZZ083?=
 =?utf-8?B?Q2VhM05EalJoRmZOOUMyVE1yZkg4MkhIR2wrTXdoMGpqOVNsRjdQSjRUNXMy?=
 =?utf-8?B?OFBQbTh0U2FDc2s5aURQTWFvU3ZDNlpSdGFlQStySkFhdm92dDJPcEw2RnZH?=
 =?utf-8?B?SHRreWZSL1RGOFRqYkVFWjh0OUVxZzRBcmlMUmxCMVVjNHRDZVdia3JFQlpL?=
 =?utf-8?B?S09FaXRTS3NZdkJtUlIyVEoyVTBMY3FTVDFxbVdoempvZUdRbDFIUU8rYmJk?=
 =?utf-8?B?UGFwMnl4SUlLVnRTSnMrNlNaTlBCa3ZNRDdEL1RxQ05ZZGVrOHpIUFNhSFMv?=
 =?utf-8?B?dk9LSFE1WDBObzdEWWh3Z2h2SWgrN3BUaUYyS2h2YmFudU9HWGg2TnRCRWZi?=
 =?utf-8?B?UTNCenNETVU3LzNvWjdNSjRza05LaU12dy94a2x4WmxGeElJTTRyMFhxbTNG?=
 =?utf-8?B?MzlSSTdCVzMzZVRtWWRET1ZwN000cnNMSHVwdndLYXp0U3U1K0g4cWhRQ3Ft?=
 =?utf-8?B?Ri9sVEVQeWljWWwycm84d3ZTMEhLSVVUUWVrRU9YK2dqdHBmOFhHYU9wWU0v?=
 =?utf-8?B?cFF2MTl6UjRNeklmaGIra1BrdXRHcWdwOFNxNHRORU5rb0RIWmNrSncyQlNQ?=
 =?utf-8?B?TTdtUmRTZkEvRDhBU0RMN2ZPY3hIQnJKMmt6RFNOQWN0ZERGdzZzRHhQS0po?=
 =?utf-8?B?c0hQRzh0WmFJTTFMVHE1YXcraEdYOXowMnBwQ2ovZ2p0bjFMSitvN1VVREdW?=
 =?utf-8?B?WTkxWm5ab3MwYkhlRXlOK21lbDh3WWlDSlRBVUUwbFBGbEhyMUlhSjUyZ0xV?=
 =?utf-8?B?NTFmUXNoWjg1THlqS1R2Y0Q4a1laditTWlRuSHlSMWl5T1NoRnY1cTdiUk5Q?=
 =?utf-8?B?eU95eWl4MURyV0h2WDZTcGFBZUp5RDRRZUJkenJVWTBJQVM2NnhhY2l0azVJ?=
 =?utf-8?B?bjY0NGJQTnI4a3JrUmdrVllxbTU4aXo2ekRzVW1rU2NrbmdsZ1dEcnNuNkRq?=
 =?utf-8?B?LzN2TUpwUUFXRERYZHY4T3piU1laQ0VqMGxDcG83RDlTeDJYWlBxUS9RaGF2?=
 =?utf-8?B?cWVkTnNlRlpOaGNJNk1pME82UTZpaVJqOUpZSSt1VWcwWG1JMnpDeWlDZytn?=
 =?utf-8?B?cDF4cFhiMzRiZ1RzakNJV2lSTVhCQ1AyZUNvRHFoVFdaa29SWjZlNFFRMldY?=
 =?utf-8?B?ZitnT3NGTWhxMkhqSVUvU1lWVWF6S1NkdGhEVnJjQlV3UFVCNEtRb1JXY2pV?=
 =?utf-8?B?bnhyaVVWTkR0MThnQXBJZ2xhUkR0SEVpQXdHYlpsVWNPV2NNVXE3ME5hOFRE?=
 =?utf-8?B?WjNWaysyRXdOUmdyRVkyNk91dXB6eFR4Syt2SEZ5Wm9HdEhrVzMrU2ZwQk5N?=
 =?utf-8?B?L09ydmhEYVhab0RTclAxM25EdWVQL2UreWNScTdWdjVmczZTUWFTZHhGU2Nl?=
 =?utf-8?B?U3dxSnNxTTlxNGJaVWlNZm4rbTZCbGJRSVNVaElHMm5DN0tDemdMdzJRZUlU?=
 =?utf-8?B?czB4Mjg5Y0psdkQ5VUN3eDkrekUvNFkxQSszUm1Xcm9UTVhXMkhlN1hFMDVr?=
 =?utf-8?B?cnhCLzc1dmxObVdhTndDZWRGTkhaL252V2NoaDFMSmloMGpNUGZNTXMxTmMw?=
 =?utf-8?B?blp1UHBPL0F0ZmxkTFhoQmZ5SVVwR0RtNVovSzkzekhqenBuM2t3aWt6SlNn?=
 =?utf-8?B?MURIVEo4M0NpWnk4ZjRrK3RjTE9DVE00L3RNL08vYkJuaWxqbTNDMzdCdFdk?=
 =?utf-8?B?TzRwM2pzNzFpdGRMclhPWThHRk93R1U0dzFISXliRmZxNjRuS0J6WFcvekhz?=
 =?utf-8?Q?E/PjtJOJAS6D5Gw0=3D?=
X-Exchange-RoutingPolicyChecked: MFnqmCcjHP5MDIkAKw17VjcHPpccMFNPfw7EzLUBquo7hssf7ehbNxFL9+7O9jIe6UyHUmlvE54grnt8ITCLduPEG/8huZIZ0dKg8xyV80MZNXQeQ6ITsz6MhPOalf3SKoYYU7yjk/TsHLDiqSs3CEGThwYc3k75JzmvUsQ64VV/nJLxXB+fSCOq9x+btcpF6OPTAyA0Pst/j8NZnWz52mfjDHdIcBcVCCrAyjgArcPzLBjXyYapMLcr02uTOjN0SVTXr9+5xaHNV4lX1hlH0CD79DmZi2jIlJKbhj+Mx96i249bM6S6srTxJ/79i/0Bn2l9G9DtV4o1u4BqYInkjg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6257d7f7-7968-4e26-fd0e-08df5c8bbcce
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:18:54.8836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ef8+95/57cMuOn/3ov2f6zTn4b3051RMRnKTCce7uxp1ZYofL2vR0LbNbXJiSadpieN5C8NDemcDPWhbJlAQt0FVUpQYV/kRzLMvFOXbXug=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8247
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
> Allow PF administrators to enable or disable GuC log access for
> individual VFs or all VFs through sriov_admin sysfs.
>
> The VF GuC log access can be configured with
> echo <0/1> | sudo tee
> /sys/class/drm/<card>/device/sriov_admin/<vf>/profile/vf_debug_log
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
>   .../ABI/testing/sysfs-driver-intel-xe-sriov   | 28 ++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 54 +++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  4 +
>   .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  2 +
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 89 +++++++++++++++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  4 +
>   drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        |  6 ++
>   7 files changed, 187 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> index 1d6eaff6882f..db23f00d4949 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> @@ -160,6 +160,34 @@ Description:
>   			-EIO if FW refuses to change the provisioning.
>   
>   
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_log
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_log
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		These attributes control whether a VF can access its own GuC log.

This is incorrect, because the VF will be able to access the global GuC 
log, not a curated version containing only its own information. We 
should probably specify that this could give a VF access to information 
about other VFs and that it should therefore only be used in controlled 
environments.

> +		They are available only when all GTs support VF GuC logging
> +		(GuC 70.85.0 or later). Access is disabled by default. This setting
> +		does not enable debug state capture.
> +
> +		profile/vf_debug_log: (RW) bool
> +			Enable or disable GuC log access for this VF. Reads return
> +			0 or 1, or fail with -EUCLEAN if the GTs disagree.
> +			This attribute is not available for the PF.
> +
> +		.bulk_profile/vf_debug_log: (WO) bool
> +			Enable or disable GuC log access for all VFs.
> +
> +		Writes accept standard boolean values and may fail with:
> +			-EINVAL if the value is malformed,
> +			-EIO if FW refuses the change.
> +
> +		If a write fails, changes already applied to other GTs or VFs
> +		are not rolled back. Releasing the VF configuration disables
> +		log access.
> +
> +
>   What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
>   Date:		October 2025
>   KernelVersion:	6.19
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index 2a432e52ae5e..5058b22f3873 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -2879,6 +2879,59 @@ int xe_gt_sriov_pf_config_set_fair_sched_locked(struct xe_gt *gt, unsigned int n
>   	return result;
>   }
>   
> +/**
> + * xe_gt_sriov_pf_config_set_debug_log_locked() - Set GuC log access for a VF.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + * @enable: whether to allow access
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable)

Do we want to allow a user to set this even if there are VFs already 
active? If a PF turns this off after a VF has already checked if the 
feature is enabled it could cause issues for the VF driver. IMO it's be 
better to just block any user writing of VF_CFG_GUC_LOG_ENABLE if there 
are active VFs (we do something similar for the scheduler groups).

> +{
> +	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
> +	int err;
> +
> +	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return 0;

This should probably fail (-ENODEV ?) instead of silently dropping the 
enabling.

> +
> +	err = pf_push_vf_cfg_u32(gt, vfid, GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY, enable);
> +	if (!err) {
> +		config->debug_log = enable;
> +		xe_gt_notice(gt, "VF%d: debug guc log feature %s\n", vfid,
> +			     enable ? "enabled" : "disabled");

nit: you could use "str_enabled_disabled(enable)" here

> +	} else {
> +		xe_gt_err(gt, "VF%d:  Error in %s debug guc log feature\n", vfid,
> +			  enable ? "enabling" : "disabling");
> +	}
> +
> +	return err;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_config_get_debug_log_locked() - Get provisioned GuC log access for a VF.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + *
> + * Return: true if GuC log access is enabled.
> + */
> +bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid)
> +{
> +	return pf_pick_vf_config(gt, vfid)->debug_log;
> +}
> +
> +static int pf_release_debug_log(struct xe_gt *gt, unsigned int vfid)

Why call this "release"? you're not actually releasing anything here, 
just turning the feature off. I'd use "reset" like for other configs.

> +{
> +	int err;
> +
> +	err = xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, false);
> +	pf_pick_vf_config(gt, vfid)->debug_log = 0;
> +
> +	return err;
> +}
> +
>   static int pf_provision_threshold(struct xe_gt *gt, unsigned int vfid,
>   				  enum xe_guc_klv_threshold_index index, u32 value)
>   {
> @@ -2986,6 +3039,7 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
>   	pf_release_config_dbs(gt, config);
>   	pf_reset_config_sched(gt, config);
>   	pf_reset_config_thresholds(gt, config);
> +	pf_release_debug_log(gt, vfid);
>   }
>   
>   /**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index 1e9d8c65531b..c037aaf79531 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -87,6 +87,10 @@ u32 xe_gt_sriov_pf_config_get_sched_priority(struct xe_gt *gt, unsigned int vfid
>   int xe_gt_sriov_pf_config_set_sched_priority(struct xe_gt *gt, unsigned int vfid, u32 priority);
>   int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned int vfid,
>   						    u32 priority);
> +
> +int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable);
> +bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid);
> +
>   void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority);
>   
>   u32 xe_gt_sriov_pf_config_get_threshold(struct xe_gt *gt, unsigned int vfid,
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> index 75a48d0fa859..642a37d52084 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> @@ -38,6 +38,8 @@ struct xe_gt_sriov_config {
>   	u32 sched_priority;
>   	/** @thresholds: GuC thresholds for adverse events notifications. */
>   	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
> +	/** @debug_log: Whether GuC log access is enabled for this VF. */
> +	bool debug_log;
>   };
>   
>   /**
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 0ad1b51142f6..22e808d61abc 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -611,3 +611,92 @@ int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid,
>   	*size = total;
>   	return 0;
>   }
> +
> +static int pf_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, bool enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int result = 0;
> +	int err;
> +
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		err = xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, enable);
> +		result = result ?: err;
> +	}
> +
> +	return result;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_bulk_apply_debug_log() - Set GuC log access for all VFs.
> + * @xe: the PF device
> + * @enable: whether to allow access
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable)
> +{
> +	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
> +	unsigned int n;
> +	int err;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for (n = 1; n <= totalvfs; n++) {
> +		err = pf_apply_vf_debug_log(xe, VFID(n), enable);
> +		if (err)
> +			return err;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_apply_vf_debug_log() - Set GuC log access for one VF.
> + * @xe: the PF device
> + * @vfid: the VF identifier
> + * @enable: whether to allow access
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe,
> +					     unsigned int vfid, u32 enable)
> +{
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	return pf_apply_vf_debug_log(xe, vfid, enable);
> +}
> +
> +/**
> + * xe_sriov_pf_provision_query_vf_debug_log() - Query a VF's provisioned
> + * GuC log access.
> + * @xe: the PF device
> + * @vfid: the VF identifier
> + * @enable: returns whether access is allowed on all GTs
> + *
> + * Return: 0 on success, -EUCLEAN if GTs disagree, or -ENODATA if there
> + * are no GTs.
> + */
> +int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe,
> +					     unsigned int vfid, u32 *enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int count = 0;
> +	bool value;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		value = xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
> +		if (!count++)
> +			*enable = value;
> +		else if (value != *enable)
> +			return pf_report_unclean(gt, vfid, "GuC log access", value, *enable);
> +	}
> +
> +	return count ? 0 : -ENODATA;
> +}
> +

Do we also need handling for the debug log KLV in 
xe_gt_sriov_pf_policy_restart ?

Daniele

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> index b15e4d7ad940..76f50bc4e7cd 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> @@ -28,6 +28,10 @@ int xe_sriov_pf_provision_bulk_apply_vram(struct xe_device *xe, u64 size);
>   int xe_sriov_pf_provision_apply_vf_vram(struct xe_device *xe, unsigned int vfid, u64 size);
>   int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid, u64 *size);
>   
> +int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable);
> +int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
> +int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
> +
>   int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs);
>   int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
>   int xe_sriov_pf_reprovision_default(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> index ffc3447fc8d7..1a93a9b95779 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> @@ -46,6 +46,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>    *     │   ├── exec_quantum_ms
>    *     │   ├── preempt_timeout_us
>    *     │   ├── sched_priority
> + *     │   ├── vf_debug_log
>    *     │   └── vram_quota
>    *     ├── pf/
>    *     │   ├── ...
> @@ -62,6 +63,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>    *     │       ├── exec_quantum_ms
>    *     │       ├── preempt_timeout_us
>    *     │       ├── sched_priority
> + *     │       ├── vf_debug_log
>    *     │       └── vram_quota
>    *     ├── vf2/
>    *     :
> @@ -136,6 +138,7 @@ static XE_SRIOV_DEV_ATTR_WO(NAME)
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
> +DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
>   
>   static const char * const sched_priority_names[] = {
>   	[GUC_SCHED_PRIORITY_LOW] = "low",
> @@ -186,6 +189,7 @@ static struct attribute *bulk_profile_dev_attrs[] = {
>   	&xe_sriov_dev_attr_preempt_timeout_us.attr,
>   	&xe_sriov_dev_attr_sched_priority.attr,
>   	&xe_sriov_dev_attr_vram_quota.attr,
> +	&xe_sriov_dev_attr_vf_debug_log.attr,
>   	NULL
>   };
>   
> @@ -247,6 +251,7 @@ static XE_SRIOV_VF_ATTR(NAME)
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
> +DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
>   
>   static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
>   						    char *buf)
> @@ -294,6 +299,7 @@ static struct attribute *profile_vf_attrs[] = {
>   	&xe_sriov_vf_attr_preempt_timeout_us.attr,
>   	&xe_sriov_vf_attr_sched_priority.attr,
>   	&xe_sriov_vf_attr_vram_quota.attr,
> +	&xe_sriov_vf_attr_vf_debug_log.attr,
>   	NULL
>   };
>   

