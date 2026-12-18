Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20400606A684
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y27lUBIL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEB5910EB60;
	Fri, 18 Dec 2026 08:29:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2316B112002
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 08:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582568; x=1829118568;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=DZjKaMyUQa1XzPrVPe6nASfKwrBdUCStW/P+RQOi8GA=;
 b=Y27lUBILnQyrH9RkKsbLfCcgDpFSxi/uNI+pUhG1WMHQ/WVIHrqzUpGK
 ILEaGtgyo9IEJ39IMGNSvvLPkKiAfyWkCSa4iVBrjP5q38fRImwMjbd7K
 WsGGQrdXR5UHBcth/jHdN7ljgBl0YFAkjj+4ee+hXn5BYrj6M9e4SiO3s
 CdGF44yjojxvuCLLIO94BQD/S9JU5m3JQL6uaMAn450aKK9TasdCya0AY
 9LnpuwBUVQG/MO17reu9nyDA8xbk5r4Uv97taG+ZWASHDphBJlGbNiESr
 qh9/x4WN11dr+uiwgZ6R5X6plccEBzZ6olZWtVM6m6kUVFd7AZdMIGn21 g==;
X-CSE-ConnectionGUID: BlG2K/8sQ1WdFXNEXyhS4A==
X-CSE-MsgGUID: oKa8hZP0QqSjjQgNUmNa0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6726638"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6726638"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:29:28 -0800
X-CSE-ConnectionGUID: 2OPLB0GwQyyJv3KV2ueICA==
X-CSE-MsgGUID: fdM0DvmUQeyfoGE4OY9R6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18202063"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:29:28 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:29:27 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:29:27 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.55) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:29:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L6Q5GrI9DBBUWSIfZxQvGOT2nBelFG3lKLg7dSUZxXW0fpeL8UHTLG4TrUX6pKpTc03YhG0bhuUJEC035dOtV7PEY4Y3yju+i9znREbbfNmcuoaPwC5oCNSo7IQYcd64LoZpFREksp2r7vcPhTx5EzaCcq4lunLttTvBKVU+K10Ti6yeKxF8Ui3FyxwDVFQlTz8yv+nFMr1lqVJGBPVTs514tFN5p0Nq/u4i89IVRc7ekz1lK9VuzqahS/6+tHzv08RpNGM8sQdsWMXi384yv05zxV6hw/1U4ODjo39+MlfBB7nUKVnJ77YYEofq3ZCjCLFis+tayOl6YLQHsHL4Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DZjKaMyUQa1XzPrVPe6nASfKwrBdUCStW/P+RQOi8GA=;
 b=qRO/yo2UUb73XizZBp1nE8TvNNNeBoOjTGunpDBOx0c9kTM/jID6oLHxGPMWEXrmARL2QkQ9dSOOdNt7qZoW3319A47/RdyqnPAWICydjAPUehi5Wvdsc2wI4VwY01zDRcM0lwHy+dacmh3KvBbCbwqP4g3pDf1nHDKYk/II0D5wpsMATpIkWyAsBVzwY80b83zvnHwZC63NL4NKy/SDM3lsc0Qr10eCzIi/5FY06EhrtvxNT7iAetBFesSr1ZZjasHYz4sHzYngkTclUj7XHCs2DPGAznGAjpK4x3S8iA3ubrBuuze51+SIbKnyUA8vTJhpbCQTrM9P4YlFfZBomw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by LV2PR11MB6047.namprd11.prod.outlook.com (2603:10b6:408:179::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:29:22 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 08:29:22 +0000
Message-ID: <f660c471-4766-4db8-b304-cf9768191625@intel.com>
Date: Fri, 18 Dec 2026 09:29:18 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/9] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Winiarski, Michal" <michal.winiarski@intel.com>, "Piorkowski, Piotr"
 <piotr.piorkowski@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-8-lukasz.laguna@intel.com>
 <DM3PPF4C59643285EF07F47E256C5EAF0C9815C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <DM3PPF4C59643285EF07F47E256C5EAF0C9815C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA0P291CA0003.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::6)
 To DM4PR11MB6214.namprd11.prod.outlook.com
 (2603:10b6:8:ac::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|LV2PR11MB6047:EE_
X-MS-Office365-Filtering-Correlation-Id: b334e4fa-9b29-4d72-1b84-08df5ce10471
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261022113327099003|261009221227099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: f5L9Ym6sW1b46Zq8lFA+eMmBrEJf0zc4mW5q8I7w1uB2Pa5BZm94nDntLyDUwRXSe5o9z9oKkS9k5cm+G4r7aN2Y8yOBUw71yR+8BoT5xGChliB5YLSlk6oAQ8dAmZKdJtMbe81K8lG/uWGGgunC1rdmkYfD2gpR8PNqNdWGTNpsrXn8P1y0hfGYiuz0DGuw1hmcXZswKkdAl9/Yz8ndqtnAAMmF3l5C2tf+kkSySEgWoWdxSOWj64u2qbB8171VMfsTEzrhywBf8CI3uQpAPNEB0oHcSKErC981CwMFLz0y4Y95n6J1unTN7vvShgtk0ehrk45IjhWuWL7TZOYEFFgyKubtfILV8H9iUk2uPpA5etQTqB4jc1kv8eR2o1Ygl2PG3nOIuRHdKp1k92ZnMRozbpHgHFnjAzBLpSK59E2Gvj8Vnna7xz28SVZb28xR+r6OluThUmbWO1Ho6VvVWqs6cUsBuDnllZxuITcRBKlZVDENoMJI5HM6p1LeSZNlBcMaVymq1VWxOHnXDpUrO3mZko/nAoh5gRJBsBePaNS4s7201jSShTFduzkJnfYC5dARjPqgwCNyWKhvk7UV1GKFFcDJdadwVGB+SaNRct6AUndgNFkIKVS5e/rBhRr8HBjxPYaF+1pVPJCBkikrJhny/a/ufU5po4Xb+Md9eyM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261009221227099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDdNRGhrVVpNMmdCdW1vN1pPRFI0bm5kM3M2ZnlVV0RxQmJXbFNWaFcyWWlX?=
 =?utf-8?B?azZ2MC90UjVvT2g2cFZZTCtCRzBNZEFvTVkyb1JJWXppVkxWa3A4b1dzVVFn?=
 =?utf-8?B?S2hjSGZTYU4vZGJwNHhDb2RGd3pncFhkU0JubnlCWnpiZ21FNXU4RGhGYlFw?=
 =?utf-8?B?NHFnT1FaK2trLzdXM3g3cEdkRThlSlVPamxYb3JlaEgrZFVsbjA3OUhmYU9G?=
 =?utf-8?B?VWovSHJlVm1icXVhOUFxeUFNZXMreEFwYmRocllDMG11TTlMTXBnd1NweU5t?=
 =?utf-8?B?d1hqVU9VMmFiSmE0eFZUWXNkemhMNTBaUi9ZWHd3a3ZzOVRKWGM5ci9lTTBD?=
 =?utf-8?B?WmY1b3lIUXdCL0I1bVpId1hMNnR0YWd6Ni9sL1dWVTh5U3hDWE1DbkxYV0o5?=
 =?utf-8?B?MlIvNENxQjBxNFNwbW4xKzI4UGc3QTRZeFNJbTJOK1FFeUQ3VTBnaHRtc1ZZ?=
 =?utf-8?B?VE5GdGRHejNKZFRUR0pya0ZuMjV3L0JWSXhQM3VnOTl6YUFncEV0ckF4RXdE?=
 =?utf-8?B?V1BMcXBaRGVzcUVVeXdFWEY5dXgrK1BqNUJIa1VRTmJRY0R0VXZMeFNOQWRj?=
 =?utf-8?B?RFcwN2w3OFFmZU5nOG5DMVdDNnByOERNQjRmb2hGbk5WTnQ3MnRSMjVkb3ZN?=
 =?utf-8?B?ak1vZGZia0p4RlozTm96VjV1NnJuZnB0LzQ5SlNvZW5jL1hpc1gxLzhGaWxW?=
 =?utf-8?B?VTA0ZFdUcnhVWVJQTUpyaTlrK1AwYklFTDJaaVYxbmx2akJONEhHekgwdzdt?=
 =?utf-8?B?UklsVnFQREtIRUJxYW1kcVQ4SlhhSXlFcEpZZU5Vc1hGNnhzbmNIVnF4V3Fo?=
 =?utf-8?B?dzRpdFRKOHRtNjJpbnB3Q2JxVDNvYmtMMXhxenhRdUJUVUY1QVN2WnI0R0s2?=
 =?utf-8?B?aE5zM29TV1ZZZzh1NHJSYUNWV0FWUkQ1aGNNRldRWkl0MFFqNDlSNVNoQ1g0?=
 =?utf-8?B?MWdGbjJTQVdCSnJPZVFDSnhTZHczMDFrTW10ZzhaL3ZWN05qaGhLMzlNaTNw?=
 =?utf-8?B?L0djMmd1aDhuOW9kS1AxbHNIVWQwZERCMUtnRzNEa3F2VFAxQUNpUFZsNkVG?=
 =?utf-8?B?WWprOU1IRHhVSllJWEpmd2ZaN2JHdERzK3YxcndlOFhNaExLY2ZPTSt1V2Z2?=
 =?utf-8?B?eWFlR2MyN1ovMVhyc3g4c1RUdVV6aGpJSjMyZjUwMXhtWGVYZ1pTOHkzQkNp?=
 =?utf-8?B?MEVndno2WkpQRlVUdUh3dU40N3FyeWNtOUVUTHZ2STJuUkdHRDFTV2VSRzV6?=
 =?utf-8?B?RVdObGpGTGpJY2pwbWkwS0dMKzV2ZWc2cnpMYlBTMW8vcFlENmkxaTlsWkQz?=
 =?utf-8?B?VmxFbE82elRSVlgxSXVUWk4wc0lqOXpUcFRRNlI0QkZWbHhpL1ZvRFdYSmhz?=
 =?utf-8?B?MVMzdHBTNHFhaFBnNHNreG9hWS8rVzFkeHBVc2RQbDc3amgvWUJ0RUVBZU1n?=
 =?utf-8?B?ZjJidXlxbDZQNHVsUGF1QXRmNXFPbm1ZOHg0UGxkdWR2d3pKSGFVOWNHMUpS?=
 =?utf-8?B?eHJJQWdWUTh1ZjMzeWRwNFh5eTdyVGY0c0JoZm1IS2tpUDZEc2RFN1ZBVThn?=
 =?utf-8?B?bmVEaFIxRUZ1MmVVWGNkb1oybzhxbDB1bVlIYUFycmJ6SlNQTjl4Z3ZyQ3dB?=
 =?utf-8?B?R2VmVUc1ZDQxYmdKaVpsbWlkWnJvTzBzWFBXSi9jc05USWFvdVdwYlJmdUhL?=
 =?utf-8?B?Q3JNckN3ZklYcTFnaWZpS2xEM0FabmRjbklIZ3A3RUhjbklLWUt4Rko0YVFO?=
 =?utf-8?B?WG9LdzlSK0d4dUhOand2ekZsYUE0MG9MSytWRXdzWVF6bGl2bkV5UkRkaml0?=
 =?utf-8?B?am5LZ1BPcFUxUng1aTFYUnQwUU5BdW9ENXo5SHBsNms3bHM1bzZoTEk5WG5r?=
 =?utf-8?B?ZTlwMDZ2TFBYM2s2SlNRL3NRa0pyTFJGWjlmY3ZMUmltdm5nYU02Q0s4WEdt?=
 =?utf-8?B?Z016U2JSWmlod3R1RngxSlJCaGNtQjk5dWhVbURRai9EU0J3QnMzZUdJOGs2?=
 =?utf-8?B?bkwwVDZLalA4L2ZzemJZWkJlQlNzR2dtWTlOTUZOd2M4dXJYR3BhN2N2MmdR?=
 =?utf-8?B?ZHRwbFQzcy9BRkw5MWxuWkdBY3M2aDJpNEZZWGV0TXJ2RlRPL3poRjhlZUM0?=
 =?utf-8?B?NnhpZEdRTzFZZXkwOTZPVmIrWEhEMU15OW05L0ZoQ0NCT0xaUTk3L20yVFE2?=
 =?utf-8?B?MFNjRWxGNjFSbnRBSzRQMXl3Tzl5amhzNWpoemxuRmZRaEtZZTdTRGxnRFdO?=
 =?utf-8?B?VHYvZFdGRVZtUk1HelZYSndwNHNPNTcwRG5PZ0lUQUpuTDhPZUdNU094bVZC?=
 =?utf-8?B?b09LUjMzTmg4YitWZDZwK1V3UCszeWpqQnN4R0hlT1hJMitvVTdKUT09?=
X-Exchange-RoutingPolicyChecked: m4IgNb9hrLPwNfOtIcyonnT0NSJb9lA7fFLhNe3aiRreoUWEzJTbRKVsLBwmA3edxuaJic2Vbol3DNw185ms4559jpLX8aG+vLCoIQYUOfvGFsxq3oCgZNXKCydT7pdP7Eq0NNSOl4QZ+xACYPPWIPA+ocWP8+oC4Kw0iMTEDO3yjfqIz475R0tRds99fJWaskYiJ+P0h7AwHLh/T/iN/jOkyPYU9RMSZeMxneQ6YW/3hrpojfRhWKoNgGRjeK1kwIC736W0nKKv5fUpunAuj9y5mou4aIB7WAOeGR4F1V7wAruw70O76D1DJjh6RzE8QmrHjnV3IBigz/oayWjZBg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b334e4fa-9b29-4d72-1b84-08df5ce10471
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6214.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:29:22.7259 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S+3O2G/Ma9RgD71Q+FaY97EaNoi5+jpD1pSM5+KWUIqTcTTDMBqIH8IIv+gO/acsB3k6FN31wumSl0i6xjzs1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB6047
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


On 12/18/2026 06:19, Upadhyay, Tejas wrote:
>
>> -----Original Message-----
>> From: Laguna, Lukasz <lukasz.laguna@intel.com>
>> Sent: 17 December 2026 22:14
>> To: intel-xe@lists.freedesktop.org
>> Cc: Winiarski, Michal <michal.winiarski@intel.com>; Piorkowski, Piotr
>> <piotr.piorkowski@intel.com>; Upadhyay, Tejas <tejas.upadhyay@intel.com>;
>> Laguna, Lukasz <lukasz.laguna@intel.com>
>> Subject: [PATCH v2 7/9] drm/xe/vf: Add relay service and handle
>> PF2VF_OFFLINE_PAGE
>>
>> So far the VF rejected all relay requests sent by the PF. Add a VF service that
>> processes them, and use it to handle PF2VF_OFFLINE_PAGE.
>>
>> On PF2VF_OFFLINE_PAGE, reserve the reported page and reply with the
>> retirement status: RETIRED if the page was reserved, FAILED otherwise.
>>
>> Reporting PENDING is not supported. The page reservation helper returns
>> success both when the page is reserved immediately and when its reservation
>> is deferred, so the caller has no way to identify the deferred case and the
>> existing flow treats both as retired. Follow the same approach on the VF.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> ---
>> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>>      Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
>> ---
>>   drivers/gpu/drm/xe/Makefile                   |  1 +
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 53
>> ++++++++++++++++++  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4
>> ++
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 +++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 ++++++
>>   drivers/gpu/drm/xe/xe_guc_relay.c             |  7 ++-
>>   6 files changed, 135 insertions(+), 2 deletions(-)  create mode 100644
>> drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>>
>> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile index
>> b669cdb4c976..a0533d1c4583 100644
>> --- a/drivers/gpu/drm/xe/Makefile
>> +++ b/drivers/gpu/drm/xe/Makefile
>> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \  xe-y += \
>>   	xe_gt_sriov_vf.o \
>>   	xe_gt_sriov_vf_bad_pages.o \
>> +	xe_gt_sriov_vf_service.o \
>>   	xe_guc_relay.o \
>>   	xe_memirq.o \
>>   	xe_sriov.o \
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> index 8af684caf2fa..cf8817e8ca2d 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> @@ -138,3 +138,56 @@ void
>> xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>>   		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe),
>> continuing without it\n",
>>   				ERR_PTR(err));
>>   }
>> +
>> +/**
>> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle
>> PF2VF_OFFLINE_PAGE.
>> + * @gt: the &xe_gt that received the request
>> + * @msg: the PF2VF_OFFLINE_PAGE request message
>> + * @msg_len: length of the request message (in dwords)
>> + * @response: placeholder for the response message
>> + * @resp_size: length of the response message buffer (in dwords)
>> + *
>> + * Reserve the bad page reported by the PF and reply with the page
>> +retirement
>> + * status.
>> + *
>> + * This function is for VF use only.
>> + *
>> + * Return: length of the response message or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
>> *msg, u32 msg_len,
>> +					     u32 *response, u32 resp_size) {
>> +	struct xe_device *xe = gt_to_xe(gt);
>> +	u32 status;
>> +	u32 pfn;
>> +	int err;
>> +
>> +	/* this action is available from ABI 1.1 */
>> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
>> +		return -EACCES;
>> +
>> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
>> +		return -EMSGSIZE;
>> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
>> +		return -EPROTO;
>> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
>> +		return -EINVAL;
>> +
>> +	if
>> (unlikely(FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
>> msg[0])))
>> +		return -EPFNOSUPPORT;
>> +
>> +	if (unlikely(!IS_DGFX(xe)))
>> +		return -EOPNOTSUPP;
>> +
>> +	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN,
>> msg[1]);
>> +
>> +	err = vf_reserve_bad_page(gt_to_tile(gt), pfn);
> Are you considering handling soft-offline and decay for VF owned pages. First time reported address I believe this API will offline, but when second time same address reported or not reported based on that VF owned addresses need to bring back or permanent offline. PF owned address decay worker should not handle it as PF is planning to forward all VF owned addresses without checking if its already addressed or not. Are we agreeing on this?

As discussed offline, VF won't use decay-based reinstatement. PF will 
inform VF that it can start using page again.

>
> Tejas
>> +	status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
>> +		       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
>> +
>> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN,
>> GUC_HXG_ORIGIN_HOST) |
>> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE,
>> GUC_HXG_TYPE_RESPONSE_SUCCESS) |
>> +
>> FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
>> +
>> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> index c62ab3e880ad..b854970a1e54 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> @@ -6,8 +6,12 @@
>>   #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>>   #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>>
>> +#include <linux/types.h>
>> +
>>   struct xe_gt;
>>
>>   void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
>> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
>> *msg, u32 msg_len,
>> +					     u32 *response, u32 resp_size);
>>
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> new file mode 100644
>> index 000000000000..3a10bf4e061f
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> @@ -0,0 +1,56 @@
>> +// SPDX-License-Identifier: MIT
>> +/*
>> + * Copyright Â© 2026 Intel Corporation
>> + */
>> +
>> +#include <linux/bitfield.h>
>> +
>> +#include "abi/guc_relay_actions_abi.h"
>> +
>> +#include "xe_assert.h"
>> +#include "xe_device.h"
>> +#include "xe_gt_sriov_printk.h"
>> +#include "xe_gt_sriov_vf_bad_pages.h"
>> +#include "xe_gt_sriov_vf_service.h"
>> +#include "xe_sriov.h"
>> +
>> +/**
>> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV
>> request message from the PF.
>> + * @gt: the &xe_gt that received the request
>> + * @msg: request message
>> + * @msg_len: length of the request message (in dwords)
>> + * @response: placeholder for the response message
>> + * @resp_size: length of the response message buffer (in dwords)
>> + *
>> + * This function processes `Relay Message`_ request from the PF.
>> + *
>> + * This function is for VF use only.
>> + *
>> + * Return: length of the response message or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg,
>> u32 msg_len,
>> +					   u32 *response, u32 resp_size)
>> +{
>> +	u32 action, data __maybe_unused;
>> +	int ret;
>> +
>> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
>> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) ==
>> +GUC_HXG_TYPE_REQUEST);
>> +
>> +	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
>> +	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
>> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n",
>> action,
>> +data);
>> +
>> +	switch (action) {
>> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
>> +		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg,
>> msg_len,
>> +							       response,
>> resp_size);
>> +		break;
>> +	default:
>> +		ret = -EOPNOTSUPP;
>> +		break;
>> +	}
>> +
>> +	return ret;
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> new file mode 100644
>> index 000000000000..d2a0864c234e
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> @@ -0,0 +1,16 @@
>> +/* SPDX-License-Identifier: MIT */
>> +/*
>> + * Copyright Â© 2026 Intel Corporation
>> + */
>> +
>> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
>> +#define _XE_GT_SRIOV_VF_SERVICE_H_
>> +
>> +#include <linux/types.h>
>> +
>> +struct xe_gt;
>> +
>> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg,
>> u32 msg_len,
>> +					   u32 *response, u32 resp_size);
>> +
>> +#endif
>> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c
>> b/drivers/gpu/drm/xe/xe_guc_relay.c
>> index b37f71cf4a57..a0d5e484a492 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
>> @@ -21,6 +21,7 @@
>>   #include "xe_device_types.h"
>>   #include "xe_gt_sriov_printk.h"
>>   #include "xe_gt_sriov_pf_service.h"
>> +#include "xe_gt_sriov_vf_service.h"
>>   #include "xe_guc.h"
>>   #include "xe_guc_ct.h"
>>   #include "xe_guc_hxg_helpers.h"
>> @@ -698,10 +699,12 @@ static int relay_action_handler(struct xe_guc_relay
>> *relay, u32 origin,
>>   	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>>   	relay_assert(relay, guc_hxg_type_is_action(type));
>>
>> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
>> -		if (type == GUC_HXG_TYPE_REQUEST)
>> +	if (type == GUC_HXG_TYPE_REQUEST) {
>> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>>   			ret = xe_gt_sriov_pf_service_process_request(gt,
>> origin, msg, len,
>>   								     response,
>> size);
>> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
>> +			ret = xe_gt_sriov_vf_service_process_request(gt, msg,
>> len, response,
>> +size);
>>   		else
>>   			ret = -EOPNOTSUPP;
>>   	} else {
>> --
>> 2.43.0
