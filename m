Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3712B606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ImYKI79P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F270210F6A5;
	Mon, 21 Dec 2026 14:15:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 885A610F69D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797862553; x=1829398553;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=k+wzTV7OB2Xxl7pVsD3mEE/Mdc3IzBxOlBzU+ZmxonM=;
 b=ImYKI79PrlsYfcz4tY5GoE6n3LZQTUgLIti17its3xfKEqdAVlMDCU1w
 loKEsFR5bZSZWCZXCEYR4tcGN9/X8u3umfkjvmdNKm0EnimiS7SmldEwH
 GR890gvkMGPDNX2d4sHLVLZyiMruKkm1iBOhNKPoPu1h+s2PZwr3naKjd
 e7Fb69Rny9M/VJpqQ+gHNdVr4/Q/p4TxNEwH5R9VZ5zEKls4HWEHYVJaD
 G+DyLdrMlIRWxEUdW0nsrBG2boJZX2ID+pPbp0b2FPd1oFU2UrguPBtfg
 qo8aYHF71O18Kk1G8WlU0xBqi1hZ2Rd84VMaBGVZ3iH3KYJgXEMXER1Ik Q==;
X-CSE-ConnectionGUID: lE6iY22YQU+0S42Jd06wPQ==
X-CSE-MsgGUID: gX2AxsmlTcuNr0e4JHg2Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6994574"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6994574"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:15:53 -0800
X-CSE-ConnectionGUID: igy+dbj1ReGdErFs3ejQrw==
X-CSE-MsgGUID: j/DxbNshTdm17qa15Wdu2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10307082"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:15:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:15:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:15:52 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.39) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:15:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eX2Ht59r2yWtBax/j9BlyuLOBCqBabNuzej91oqMRwS95jMQq5fqhDBNbu5/ZxbV9Tly0rvM4nBk/AKUtgDyaKyjKkNJ1NBcnfwBpEuECEHEY0AdGMPTKqxW3gipbh+vkKDWajhaLIaXD3eg+5W3otRzCs3TCpYzhI1J+Aqy+3odh1OTyj+/Vh0sZ1xXuuyALFuPPvLoGWJcJSFWActFii6lBZttduDg60osZ+ZJeqQh0uku+rB8IjBotXolaQdbE1GQmkbZ8mAQAcw+rgM50gTdTo5zMen10jQDrx5bRgZsdXatxjLfLT7sCwyB8p23gPGOaEbdaLy5cyTc1IN6fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k+wzTV7OB2Xxl7pVsD3mEE/Mdc3IzBxOlBzU+ZmxonM=;
 b=kBkUeHho+qOrIP8U7jwch8DkWUQy3TfCX62F02OUUHtLZjm8AlxAioLyVkUpJEvasOzDpeOowxiqffRxwdWXpfQuyIqDQDYIoN8mtSfiLPVUmJ1FnnLcBRmXNArUZmwUE10RMrHzTzyZcWPva2yj8VX6K8uOusnYpPha/hOmOWsqI0oUhAss1A8nLNBN6428gSf01IXLsnsIB0mmRo5boVwmfKu3MBptq5uoi0+8NGuCe2lwtPzsAQu1yDocOas8s3zFyOIdi9j851F+fEoxRlOJb8VYmXyEahE2NKA2xBDXY1e5uSiy7vNQBqFfObsSewuUun7udSMeJ2oN8QKaHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH0PR11MB5029.namprd11.prod.outlook.com (2603:10b6:510:30::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 14:15:49 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:15:48 +0000
Message-ID: <e70b4636-cd86-4f9f-87b4-8961efd5111b@intel.com>
Date: Mon, 21 Dec 2026 19:45:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/ras: Restore USP AER settings on driver unbind
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <aravind.iddamsetty@linux.intel.com>, <lukas@wunner.de>
References: <20261221140408.2628349-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261221140408.2628349-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0046.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::16) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH0PR11MB5029:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a191120-79fd-4d70-8f97-08df5f6ce90f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|261021121427099003|261009223027099003|10067099003|13003099007|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|11063799006|5023799004|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: sB+UvSH11Ba56D5hCEjC8EgI3rH7TaFgwPb5IU0xeXTeyMCsohG8N/HO+oUnE7U0SI/WjvzrRR4T28xzQUJ0dyDYt2NzP9XpB0VKZqxmaPRHlijwp37mw6z2OMCwWPQ24GLhtU2KUMP4XpfOs9BHYmNseURYA3xJ9sj9xz183moUfGLLYbzkHhMpSUyD8jNUXUXvb7Gt0capMH4J49Kill4QUHYj2dmD5DzeZM8G0xOxnyg5OfSsWwLz9sM/NNbVsufPSbF4f7ECxQKrzmgFn+A+NzOacQ7nMdf2k39JiHZDf8NF14HOM3EL+9dV0tnOpCydD9lykTv9AW1bQloS5itOM1oDyyysxgagcsAuLFDSzAlWI0E6FvPgob4q7SCOcELbFwzub8nwH8zYvsHWRGh1D23CK1aPNnEMcAUZAVJd6LYdKQQulKDgE2KGiw3VLxUFraXbIqlBNW/etuQJWlUK7rc3O0MvgYNg7ViyrRmpeSX5b2i0t8EU55LR/BQDdijNj5Z7MK5/1hqWK75vD49E7DGfzk/8iJ04A0MYNyoscxiYk6MYLE5Bw9xT1Cs5rfoAsdFFvLnd2B20/wqLPkrZfIUmDa16UkARpejw2RgeCeprKymROshnVKc6PW8Y
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261021121427099003)(261009223027099003)(10067099003)(13003099007)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cHAxWG0rdzF2SkwzMzhSS1dFUVBtZi9vWmwyVzk0c01rdWNTSnNjL2FhR1F5?=
 =?utf-8?B?N1lROG0vMVVNMHhwVy8wSDVWL2Z4bG02eGxHanZaL2RncFplaEJ6YU5RNFQz?=
 =?utf-8?B?UlJDMEVYV3RvdGZkS01ld21JVVRZRG45ZTQwdW51VXJSbHVUaFN4cEU2V1gr?=
 =?utf-8?B?cHZLSno5dGVRcVl4OW1pQjE0bHhkREhiYnVDdzFqS2RCUUxiSXFZUjkyejNR?=
 =?utf-8?B?ZE5ZYkduY0hpWFQ0ckhaL1pMTHFyazNISEhBM0EySmV1STNjdlB1T0s0TmxY?=
 =?utf-8?B?dEl2anFZMmRLUTNuemlsakZTbEQvSmVxbFZmNFB3LytHK1c5Mzl4LzZkR09X?=
 =?utf-8?B?VktrRjV3Q0poVU5jYmhJQU1nUGhiQVlOWTJReGhKcUI2WnpMTklKa3dPNm1w?=
 =?utf-8?B?YnQyMjY0cjV4d1YwZEFFR1YzYVk3SytpNGphZmNoc2d0ZGlKUmY3MGFpN1U0?=
 =?utf-8?B?a0dUVDIwZFh4WW9rNkcxWmMyemh2RzJUZUQwQWNtdHUyY3J0alRkSGpOQzBh?=
 =?utf-8?B?dEUvSE50QVdDcXFpZTlZMHpydXZaczNCQlphZ1FBOWU2WEtOS3RhRGE2NmtS?=
 =?utf-8?B?SnAzdG5xbUZEYUlqVWpBNmp0VVo4aXB6NVpMTDdXYmxsek5wSmxjL1luZUh5?=
 =?utf-8?B?dDRqK2tVUmFzMVozVjNEM2tXQlpBQkxqNW5pR2oyLzZCZkoxdG5lOU95dmhz?=
 =?utf-8?B?bGs2VmxNZG5CL0RuK0JSeGJMOHc2VUllZm9VOHlydjZJS2lqRURiZ2o5RDha?=
 =?utf-8?B?UWhsVDlxaXN5VU5xNTRSa2VmanY0RmNkZW8weHVIYkRUZWNPSzB6R3dmUzVP?=
 =?utf-8?B?OTAwd0tuY2ZuamFCRWpGUytJdUZyU3JtWDFSMlNPZlZlUTJub3AvdlgzQ0VM?=
 =?utf-8?B?SStKMWVLTit2V1hPM0JTVkEyemFxd2FPTHVlWStDdHVUaE43RTJMb1FQRXBF?=
 =?utf-8?B?WDJwNnQ1eWEweW43WmZkaFdjc1BrNU5hY2g0TW9ZdE9BNVpnd0VlLzVkVm1C?=
 =?utf-8?B?alpSbkJkbklrWk4wSU1vTFdPVzNyaStNTFBGYlFJQS9wZkRXdCtMN0FyOXdw?=
 =?utf-8?B?UXNYNEprY2JidkdGZ2pqRER3akFSR0JFMUdKWXkyckk0blR4Smp5V2RyblRn?=
 =?utf-8?B?b21vNzdaUUxzRUVZdWhEblNVR2xodWk2RlVPZkkvZDdqVTBwUVZIY0loNkgr?=
 =?utf-8?B?OUVJcFJYdnhDNTczVThWY1RFd0xJTkpuMk9kSnlMVjlOaEpCL3BoVXZjRGZQ?=
 =?utf-8?B?SGx0dzNhVEh0N0hqVzNmams5NUw2V1E5Nlk5d2toNHhHaUM5cEpseVhabGMz?=
 =?utf-8?B?SVNoUWh2ZTN4RW5CNHJTV3MrZlNhQWZzSU8yWEo4RGlqSmNDcUVUVHdxYmFU?=
 =?utf-8?B?TGp0bWNYeFJseU1kaFFxUUhGUHJoTUYrVGRUSFplT09rV0hqRTFoZGJ6UWZ1?=
 =?utf-8?B?Yk1NNDRwbTNadEdxM1g4VjFzTmZ5K2dKTE5WY0p2ZGZzYmpEdEFzSFlHVW5T?=
 =?utf-8?B?a21LblprTkJtSm12OFE2dXN2LzZFcXhQTmYxR0crcWpha2QzN3k0QTZidkk5?=
 =?utf-8?B?UEFHaThnMG5vVCtkdk9Va0haMUp3RkRsR0Fybk9lWWtmalF0MThNNnljS3ZT?=
 =?utf-8?B?ZXVhbldsRHJ2Y2s3THptM2UrY0x2RlN3b2dLdU9TdVBCRWIwcWRkZ0wxNCs1?=
 =?utf-8?B?YzhleFdDd0xCUnRibGxHbmR4bi8xSkpGaDB3RzR6SVJKZHdFelN1Y2FQSUw5?=
 =?utf-8?B?UzZicGJ6ODJyT3RxcXljZ0Y4VDJQdGpJUlNsUHJSUjVXYVJWQ09FRmNML1R3?=
 =?utf-8?B?bTArMm00ZUk3NHZEZkpvVjVvTGxXbUp6ekZnNUN6RVJBSGQ2bDIzQk8yRi8v?=
 =?utf-8?B?akhvN2twOGFWdHF3WVRHeURhemcxaG1jeFFEYmJJcmpXQ1lwWVVYam9QS09K?=
 =?utf-8?B?YVhFL2lNa2xkSEhwUldLN0w0a3RRWDIvMkZVckdEVHpFaTVyOWN0bWlRQUFT?=
 =?utf-8?B?T0Nic3MzT2Q4c1lKUVI0UmxTd3FLbjJUSnV2eVhZdm1hSXI3WHhITC9hakZD?=
 =?utf-8?B?VUhPS0xHZFI5WjFmMk1wMlFlV2FUUWpoMzBYWVBtblk1TzRKT09XTFlTc245?=
 =?utf-8?B?aDM4Yk1zYlYxTkJNOXVTM2tieFdGRmVaZGR1QTYyQnVUeXkxUW1BaWhMRXhJ?=
 =?utf-8?B?MWtpQ2tYRFJmcmExcmFYZWh1UGpKU1JDUk1USGZ1RXJGR3FZK1ppSHoxMklT?=
 =?utf-8?B?RmQ5R1hOai9TbldFakF4aWJBWGxzaHN3L0dKcjRMMUpTT25MbjZhRG56cnRa?=
 =?utf-8?B?WlpjYzR1WXczaStTQ3pENFBWOE5nZ3VScW9iL3Bjb1dOSm13aTR4UT09?=
X-Exchange-RoutingPolicyChecked: ND07ziGm5jqTcc/pJfo/7cnWareCsaE4xi0acdKK7h5d+3SCw2MK0Nc/s8KxcHuoCRW7CuKslapsk1j5XCfCF9oQyaxZATmGjf3+GnQn8xjaVPJ2ywbmegpQJwhvTSw4IR+ps4zzJf7ghcfnJHZqC2tborK9t3NCU3ta2gRmm90iQNlFIOHpv9AeZW5nSZw6FxG084dSsqAFE5Mn96SPcV5ycEKD62L9V1j1h656wrhGdW3owQbuqM2epL7R+2vkujDi+3IH+G7qiMmjUuCJ8fZVVWffVlCyR+R6QaDOTHl68ZkeOKGfKHylogyiWMKq3VadN3UO9YZ8fLDcE1CqFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a191120-79fd-4d70-8f97-08df5f6ce90f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:15:48.5809 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 41dKnJ7FSLkvvpeB0BXqXYO7O2iLugnaAeOiDzW9ZC3nYnOQ79sMWyL23XPIg4KaVdBuMa0PRemgHpmEjrxyMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5029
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 19:34, Mallesh Koujalagi wrote:
> ras_usp_aer_init() unmasks Uncorrectable Internal Errors and changes
> their severity to non-fatal on the upstream switch port (USP), but
> nothing restores them when the driver is unbound.

Patch Conflicts the suggestion from Bjorn to use gpu firmware for 
downgrading
https://patchwork.freedesktop.org/series/181751/
<https://patchwork.freedesktop.org/series/181751/>
>
> If an error occurs after unbind, the PCI core cannot recover the GPU
> without a bound driver.

Isn't this expected?

>   This can leave the PCIe slot in a failed state
> and cause the next driver bind to hang.

not really hang, it processes the errors on probe() which is expected.

>
> Add ras_usp_aer_fini() to mask the error and restore its severity to
> fatal, and call it from ras_fini()
>
> Fixes: 7d8c45885481 ("drm/xe/xe_ras: Initialize Uncorrectable AER Registers")
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index b759fb11de6d..84567b9a3b29 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -4,6 +4,7 @@
>    */
>   
>   #include <linux/bitfield.h>
> +#include <linux/pm_runtime.h>
>   
>   #include <generated/xe_device_wa_oob.h>
>   
> @@ -567,6 +568,37 @@ static void ras_usp_aer_init(struct xe_device *xe)
>   	dev_dbg(&usp->dev, "Uncorrectable Internal Errors downgraded and unmasked\n");
>   }
>   
> +static void ras_usp_aer_fini(struct xe_device *xe)
> +{
> +	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
> +	struct pci_dev *usp;
> +	u16 aer_cap;
> +
> +	usp = xe_pci_get_usp_dev(pdev);
> +	if (!usp)
> +		return;
> +
> +	/* Resume the USP if it was runtime suspended during cleanup */
> +	if (pm_runtime_resume_and_get(&usp->dev) < 0) {
> +		dev_warn(&usp->dev, "Failed to resume, AER settings not restored\n");
> +		return;
> +	}
> +
> +	aer_cap = pci_find_ext_capability(usp, PCI_EXT_CAP_ID_ERR);
> +	if (!aer_cap)
> +		goto out_put;
> +
> +	/* Mask first to avoid a fatal, unmasked error while restoring severity */
> +	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_MASK, 0, PCI_ERR_UNC_INTN);
> +	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_SEVER, 0, PCI_ERR_UNC_INTN);
> +
> +	pci_save_state(usp);
> +	dev_dbg(&usp->dev, "Uncorrectable Internal Errors restored to fatal and masked\n");
> +
> +out_put:
> +	pm_runtime_put(&usp->dev);
> +}
> +
>   static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component)
>   {
>   	struct xe_ras_error_class counter = {0};
> @@ -1512,6 +1544,9 @@ static void ras_fini(void *arg)
>   {
>   	struct xe_device *xe = arg;
>   
> +	if (IS_ENABLED(CONFIG_PCIEAER))
> +		ras_usp_aer_fini(xe);
> +
>   	xa_destroy(&xe->ras.state.offlined_pages);
>   }
>   
