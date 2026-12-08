Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55846606A335
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 04:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LLh1sNI3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D38510E259;
	Tue,  8 Dec 2026 04:30:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C60A510E259
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 04:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796704199; x=1828240199;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=zGYjM4s9c0ZCyCAvirLSEVs+t/uxlCQFATXlMjIW/0E=;
 b=LLh1sNI3M5wtxXp6SWxINgHy5t0+27OipSbWhDBYBVt3mcmglCXrGXST
 p5K6DQBKFOfGJ0CV1Bz9RcwluFaA4ot566e4hlP94Q/xFiNx4tH9ItLlf
 QJy/PklvxfOYMp2/sUI9SOdH79OSxF12oBt5/3VoJuhftVYt/awTmGxPU
 BECk+GrPz/IavB2ggwFvk5BR6JIF2zUlQiqJG4J9KNxX3J7hR7KI8yVAh
 y0fRl3Y4/z/NBXpnLw3JFAb7SUp7EpQ++c088V2esaCxqxN0lnuMlGxu7
 vXv2b8O66xOCTfgaLci9owIIb9yGk3QiaDXAQA2BzPHBbQBm0D6zX5z4H w==;
X-CSE-ConnectionGUID: 4f2++OJnSCKBtwToFNzbtw==
X-CSE-MsgGUID: x9kIHi5NS+2sFM1LGXErZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5620066"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5620066"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 20:29:58 -0800
X-CSE-ConnectionGUID: d9A+2j5KSze6W3zyh4BS+Q==
X-CSE-MsgGUID: X9dvT5AvRDeOpQFUh+0ZFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15126804"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 20:29:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 20:29:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 20:29:57 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.60) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 20:29:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j33R3Ta7CSiY3rQUtUS67vcNiv4FLj5LPlO9j9NknZvHSYAcPlrPe5Q1e+pqhVKmTaKVP39v5Gq5teXyONZuvKAsqwO1nWsDsMR4BkpPsYtmufXh8MMo+OfXIEOL698oR2iiOGa5BfNyewhUP9QY6CFZZnhqvshOhzqnVPAmBuoVRnngjHe/1NY6AofmJZvdyr4E9SgdQjhskbW339nbxqE01w3XxxxFiy/BtTiYQWGQ9hGsz4dfq0hfKuYInNYL9gNlREUaY3F/lyM+YRnGetgihF6Y3qxoUJyuKfCor+Np9MMgwJB7dr/B5+hFf66oE9njgKLigHmJjZ/F2FmAOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zGYjM4s9c0ZCyCAvirLSEVs+t/uxlCQFATXlMjIW/0E=;
 b=LLRRtF8WPNNytukyQNjclKOEH1oj8d5YqyNwwgqL3JwPMCAo8DANAGPZtXemKqtOqpp4e2OC0fvBGSgPDahO50XhcLoFXPIN+51Y4KpXm5O7nu9DxEIZlAVGBlMcU9+tRqUlpw0sxygm92IJfDaS0MCuhcAoCoxqgIQe8fE9pcLnp5QMmaRuwdXYfZBEskkk5GGUoDtTGUFitss0WYtUtR28/NThUeG+EulBF+3n/2+UHTITSSjejpbQG8AAluB/xODQYI7n8ce2Hj4/u4lGZdHFawYWh501iAhJdtQR80jSAughO5TiCWtpnI39tUZLl3z9ZP4vgqKJAqrk+AB3GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SA1PR11MB8811.namprd11.prod.outlook.com (2603:10b6:806:467::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:29:55 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:29:54 +0000
Message-ID: <f2c6bfcc-d97f-491a-bd79-6871189ab8cf@intel.com>
Date: Tue, 8 Dec 2026 09:59:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261207121550.2274185-4-soham.purkait@intel.com>
 <20261207121550.2274185-5-soham.purkait@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261207121550.2274185-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0201.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b2::9) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SA1PR11MB8811:EE_
X-MS-Office365-Filtering-Correlation-Id: ad9748cb-6c23-466f-dbc7-08df54e3e818
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6+B/Ycm4sTmKkyB9M6GdO8WaW0C/I+YIUOYzJ7tbKaaLZLJvKFYC88wCxrTHtqEs6OvuQhFBSfYjJlhoOSULbT/wG5X2XFaHiF6nloBR7yUnmxjwIZAeRWK5vgBbfbb6AASnZcmHcuNBG+O+LHFiqLCc4paRC82p0K4hMiM8iXo3JJOBJCXpcUBMjXCzi7TBfDbsXgoWEMeBCQ3wb4eK3I9rk0dxkRHhXq6z9Wns0Y0rbmSDgXXDxIYzkdARlgst35M7LynC1VVZoNcNy5IbLoEIqRsKTqcPW11SWYSxqO6KJM3/U/RTFDLymFpdVbDSK6pz5api8yazr1njAeqfZ3t4s8ObruzugIw/lFYLCUImJziWwAggnbN+ADZ+g01ACtGO25Lf6PGFKhdj5hZrL+GElyfrlmQgPMv0FQ+e3dFrbfKzDJGVI2EM+0Iuvap3Ykj0G1GFwHBP5uiKXJmdvThWc4R7KM3+BiTffF+rvKFjkoj+bp4kB8rhJD9+oAze8H1GJSaIQP0kkLK7tcG5W7nSDRR3Aj3U5Za5KPqZdOO7gBV9AHjTIUR4gxrbEk0DLXzUoURrR+9Jotu/FhqqxE7EGVKsUHgB+jjGgKLfxUbCCKeIUKeGKrp/4ACiUjqrbQ9DCkQzQB0Ya5gWZFQDXmYZR1OvtD4lU/0Ix/5wsrE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWFIU1FlU01TOFpobmZkc2NycGVxUFlrditWQTQrTDRHd3ovWXp3NWF2M1Rk?=
 =?utf-8?B?WkE4QU9qNVpiWndwbDhtdTVRSENveXZxbjFWVnlWVmJPZ3Zzc3lPcXJJRmp5?=
 =?utf-8?B?Q2kyVXhrdW9FUUVHRGJsVTVqeFFoRzVlcFIxcjZYV0tITzN0aVhCa1l4UE1O?=
 =?utf-8?B?RmwrRzVSamNKVGQ4ZytWUUxXdE45R3hnZ1lHOUJhRXZZd2RDQTBlU2xzSVZK?=
 =?utf-8?B?aXE3c2hOK3FSMkhUVEVWajVpY0p5UDVpVWprWGJHTFYrY1ltWkw3bktwQ3BD?=
 =?utf-8?B?NEhhZzMxdHVYSmY2UWRYTlpRNE5LUWhnTDRVb1JzYTRFazFLVTl0YTBzTVps?=
 =?utf-8?B?UklQTmU2cjZDU3hjVFRyU2FJMGlOZ0dncGt5dDdsbEMwR2xmMlkyR3c5c2dt?=
 =?utf-8?B?OVZ1cWJ0WVVpSmZjRzJNL0xKakN1RC93cDZkWG1aS1BVa25maGRHWlk3bUVs?=
 =?utf-8?B?YWVPbzFLcm1kYXNQK25WOXdhRm8wTkFvdlRQWU1XYmtOczR1OGNJcjQ1cVQz?=
 =?utf-8?B?dGVVYktRazVuRS92Z1lzZktvVWNBdWU4K1pEazN2TjU1MUk0ZHJQNWw5VEhX?=
 =?utf-8?B?K1RQRXJJWWFUQVZ3em9hOS9MVGEybXZJUjFETWliTEVZU3BDLzRFUEhBeTJt?=
 =?utf-8?B?aDVKWDk4aDZXU01xclc1UDZGMTU2Y1RJMFduVmZrZFFaRkozcEhhbFIvejBp?=
 =?utf-8?B?MHJUMk5USkMyRUt6anZuODQrK3Y3N0x6Z1FpbHlBYzFpVGtRMzdDQlNiU2pv?=
 =?utf-8?B?WjJSOFlnV3d2TEpTMGlVdXpsY0IvMzVKaC9nRGpmWVVFUzNmTmJvWFkzRThq?=
 =?utf-8?B?bEdpOUs4eklnWXk5NSt0eUQ1SkdXRFdySjFUWG8vTzVFU1NMSHdLMFlnYTNu?=
 =?utf-8?B?SHloS281K3FIMm1LaHJFNFBTTVZCejJBSjR5MnhwaGx2U3NNMkxCN1J2T1Z2?=
 =?utf-8?B?NTh6UDlkVDF2Y3FTUkxCbHpoVlplRG1CU0QzajFKUWl1OW9KN0w5ckZGZW9n?=
 =?utf-8?B?OW40WGorcjRhekF3c214aGF5MmtOUnUwQlYvTGVoalZrSTFHU0NNR2Rza2hM?=
 =?utf-8?B?RWJWMGlPZFR2UEVjY0Yvb2xUNmdFSG03QWJNRE5kdnJZRExkUm14TTZNRTFB?=
 =?utf-8?B?Z1RUOTQ5TEllUkY5eklYUTZzU0h3Q3FndkE1MGp0K0ljUkxsdXZhVEw2OHhp?=
 =?utf-8?B?UDUzZVNhVzE2emJpa05KTFFrbE9RUlk2TWRIWnFBY1ZaMHBJdEt3QmpUMzhN?=
 =?utf-8?B?SXZxbUJIZkFqTElzV0g2MXZuek12aHNKM3dQWlg5UGN5U1hFT3Z5dS8vOTFJ?=
 =?utf-8?B?QVExZS8xTnlJa3NTQVJlWXBoMlRDSWdvSG03UVF2bGZhN0YzMi9MKy9RZUlk?=
 =?utf-8?B?N3NmbnQzK2ZPczMxcjRyd2RCRlEzWGdscVh0MkpyTkFBSUJwZlZwVFFuNnA1?=
 =?utf-8?B?VWI0ZnI4SytNTG1haC9COTAwVThHOFd6RjRtbWhZSGhYWGJla1VoRFRpYjRJ?=
 =?utf-8?B?QWRSTHVyTDB5OFllN25HZTE1NFdNS3UwMUh5YWZZbGN1RVdKT3hMUHVYQVFD?=
 =?utf-8?B?VXNDSDIrbDRmZkF1ZWU3R0Z4cEYybDEramJYOC80YnB2TnlEQVhhOVAzdC8y?=
 =?utf-8?B?c3ZhK04zNWRqRTJRamVtS0lITHNaYW1NN1piMUw4bThwZ2dWTkNudXRsTFA0?=
 =?utf-8?B?S2pCVkNBQ0UyVkpHdXZMMkZ1STV6MWZIUW9NenE5UmFSekx3WmY4U1Q4Z3l5?=
 =?utf-8?B?SmNvK0dCbDlka2xKcURlV2Q0TXFXQ2lkUngxRGZzR3U0R29RMzhKS1hHSXVi?=
 =?utf-8?B?RXZ6NU5hNy9USHd0ZTNucjRFQk1tTGtYSi9ibGtZdHExN3ZXQTJJQkkvbVo5?=
 =?utf-8?B?cU05ZHVtd2FSVnYrNzV2aTNLaW1zblZkVXcwN0oxbDhQQ0ZMWDZXTGtTYi8r?=
 =?utf-8?B?b0RvcStCNHlzby9tdEk5N3ZHQmlHNTlJa0J6K3llYkZoVFhEUDdKc3E3VWo5?=
 =?utf-8?B?R3dHZlFtZzVpTmlxRGN6dGQzL2tsZDBUbWhvRmQwcnBPNndCTUlKRVlVYndG?=
 =?utf-8?B?NzdQU2hsZ09HSGJ1WnZoRFdZODFUUEN5WFIzbGhaeldZMm1OTVk3amVKYTFG?=
 =?utf-8?B?WnJsNkZMVVgxN0RTUzNjUjVOSldsTmUxTHRONGFyby81czJWWmt1S1pvaXB5?=
 =?utf-8?B?c3E5MGR4MU5lYmF5dDJ3UGlOVnIwUDNhQldlU1l4aUo4RUFINWNxVmJGWlY4?=
 =?utf-8?B?MFUwWW5lSGNob20vTlBIS1grUEVBelNQbnpCVmU4cHVzRTBubm1nY0IyQjYw?=
 =?utf-8?B?WDR2NGRlMTZKb2hoVXhQUi9ZQURPK1JraTMweW1aQkdWRnNKbm1CUT09?=
X-Exchange-RoutingPolicyChecked: m+kFDLUNZe8ocBbquHion3D46OL1or4btZ2lEKwNchp5KiH8Nfc4TFQXTCTNiaoIyJihgGaubZz/zRxPROe4TTmfalbGQWruQ0uuQbERH6bJRm3HhulTtU9X/01qjfnNmd26qCXxJr1jUXtb/Sk2CgMM6o7YXlK5cdbOFLjxnoVGQ115tu1WRA9MNQ+elONFErtnv29pJW7rv5gm4H5HvhjI6K7hiMuelUgeSiEWvnLTxzY8HB0Hj3RjZaaof+Qh+DNwjFp0+9EGhSVrUf/CdSsK9CcFarhrnK1eIaL47jENHgs+gTSICuruxTC4sWrcoh8jQf3V4BGzST3BMNoRCg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ad9748cb-6c23-466f-dbc7-08df54e3e818
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:29:54.2885 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SsxIcXag6NoXa/PWbzJso32iIK9b91GhY/CJl2v1tzcbL3GCRHT0jWe9YCouZV7VumUQ1Q8zMwRsZqWMKfLfSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8811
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 07-12-2026 17:45, Soham Purkait wrote:
> When a page offline request is sent to the firmware, it response with
> INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
> any more pages.
>
> Wedge the device with an unknown recovery method in this case, as
> manual intervention is required.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Rebased.
>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
> v3:
>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index dfe6ff34126c..67a59604b845 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -292,6 +292,10 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   	if (ret) {
>   		xe_err(xe, "sysctrl: page offline command failed with status %#x\n",
>   		       response.status);
> +		if (response.status == XE_RAS_STATUS_INSUFFICIENT_RESOURCES) {
> +			xe_err(xe, "[RAS]: page offline list is full\n");
> +			return -ENOSPC;
> +		}

Isn't this already -ENOSPC?  you can move the log below.

     case XE_RAS_STATUS_INSUFFICIENT_RESOURCES:
         return -ENOSPC;

Also please make sure the same ret code is not used by handle_page_offline

Riana

>   		return ret;
>   	}
>   
> @@ -692,6 +696,13 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>   			    "Double-bit ECC error detected at sw address 0x%llx\n",
>   			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list full.
> +		 */
> +		if (ret == -ENOSPC) {
> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
