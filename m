Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE2F606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bHM8pz5Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51B0C1129D9;
	Wed, 16 Dec 2026 14:53:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFB4F1129E7;
 Wed, 16 Dec 2026 14:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797432791; x=1828968791;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=xpzvQVnBtw3NDmES+09yRdG77FlCDFRAP3HuAAwGKyo=;
 b=bHM8pz5YVp+7sfgNhp4rkvGL87clUOhpRsAYrocUeNZFLyDZM2pn7YRj
 iriRfNjdXR0B3axTdIR8te8bBVNgvhzik+knTxVndqhZ3VxATF9QWpVti
 HhJmo4dUGfCtWTJyMoATFy3APLVOzfdiLs48MhK2tHHfuwG2aI++Fmx2J
 ZzcCX5AXF5syEGTVbOTQzng260mUAwXZ7TjrTcNVQXucPDW0+nW45AYJB
 ITTcObXWiiigs40tdRib+IfSIA2PqyEb7uMABJYKsPvsRUpOJcKsySNVe
 /OcDmJEJy6b+UMKbTwdxYI7qvrH2YDgd9enUiIcaw99rc7iwVUSbgmXVq Q==;
X-CSE-ConnectionGUID: S3/48sCHT0KwDyr9rpL8uQ==
X-CSE-MsgGUID: 94Xd1HyVRlGi5DxwLTqHlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6478265"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6478265"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:53:11 -0800
X-CSE-ConnectionGUID: +tPbLsEsS1Cc3oY2dMQJtQ==
X-CSE-MsgGUID: b4T7UDaqSnmgChYxYkaDUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19085359"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:53:10 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:53:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:53:09 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.23) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:53:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=erbv+z8equiK4ZTEaCimh/PpeICB23gVxddBWbQCaNRlLz8QD+2q83LbFaZeQgcBiv8Zs9pOR7IbbVCElZ76hmQ+fT2u6XVqzMRNVm/TfYm2iqRqkc4XgbRXmFwS98T0hHXaFTz6ubjV/l3SUEXrq6NhpWgBUYru46ik0bhtuwNiK6Uo05RNfxs0mpm9Hpm52q1DSL8zB2dgQ0ovTQSGl7lfCQqO3TLj5K2AZ53tDstiPAEQOwmMXephm8Lp7QAs6qm2j/jGj38IgAKJdcEqGsYAzxk5SSwv0qzXqe9Mf6ZdAZn1yHAfntSAli4idh4bQeh+1ol8fYmYICIpG0bAxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xpzvQVnBtw3NDmES+09yRdG77FlCDFRAP3HuAAwGKyo=;
 b=lRFwDRs/RiZO0/gXUIRDPrIcPbPYsZ25Hn6tqmVwJYUCgXVpHTgC5jexwCrhqA0tgcjo7UFVoH8Wu1ELu1tZvk0Er0XHGynuxuimljRHgKywwWAsGnjV7tNzWckcL5a0Iv6o9wZ7qf7Ij2hNTeVft+8Bn/cASTcL8dG0ofB60fiG2xRcUzNd+OJMQbNGTyxs0uilT03AUB3luOo6tEM6fO2XaVMzi6BWWrhe08qhQmU0buGOelUzorVEgGtaqrAW8pcYesP5mWmFk+8xeHRiW83YDI5voRwdO+Urla6OGdM75U+ltNdKwZScVqjiHXZ8nuIaPSruk34ipxRV1RNUBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by DS0PR11MB6471.namprd11.prod.outlook.com
 (2603:10b6:8:c1::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 14:52:47 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 14:52:47 +0000
Message-ID: <1ea93d6c-51d8-4f0a-8e5f-944ef4b9ad35@intel.com>
Date: Wed, 16 Dec 2026 20:22:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/16] drm/i915/kunit: Export the MSA placement WA Data
 M/N helper for testing
To: Jani Nikula <jani.nikula@linux.intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
 <d46b0d4d3815c127afc93c03326ebc7cf23fb830@intel.com>
 <605b3bdd-21d5-488c-8258-083fecbc010c@intel.com>
 <fc3bb158a635df03178d516324e5fd5e4ae01f9d@intel.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <fc3bb158a635df03178d516324e5fd5e4ae01f9d@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0345.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21f::14) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|DS0PR11MB6471:EE_
X-MS-Office365-Filtering-Correlation-Id: 3773d5f2-7021-4137-870b-08df5b843fec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|4143699003|56012099006|11063799006|6133799003|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|261022075727099003|261009223027099003|261022105027099003|261026121527099003|261021121427099003|261102130727099003|261026140227099003|261102123227099003|261009221227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: GV3ruuQKK4vIT/jsiIFkYTXsdV1VKvXCy8doMMQ816FcCgnaGdkxaLy0+W65NCdMI54etBu7u96eoDa1PDFduAprmHW4IGr/txyJpObCzqdsGGn9kaylP6yUdujGHH19Nvjz+mSiOn0FS1ndk4DNCJE++76MWs3/TWYjvoqJ6kR2G8MmHaqa+DgChVIqQbysTtc4YcT9QZVF9X7WgJzqQppkI0p6rTbRXVYRYYKTWcgaUsIQg0bK04G2QLMf6vheFCOrgx23nV04d1yCzVXoUayhenMBNHZ+H9SmsZSS1lJSGer4FUM3xy2WMPAX7cJlJt49f2w92g7C0OPmV00d8EyExBvRftN8QBGMpFIq9S7ZTHM5L44+xF4f5fpqdvhxef8cUD5FsNdP7GvEGxFx5nmrSD5lrROXwFzm21RoBsbCArrlofWt3rPKTHNG0wT34axe2QIpPEoUo3XOhwK2MQhs3v2ffRf6oGplFJZiPxJiN5Mq1lkBmgc/PJ8CRv3xa9jg7fFKVI3bj39K98ubnk/sExOUbOm6bskcyYqoPceJLc0mobtbSvY2mngGrXUDvT4p8TfenuiNrjnzKuh+eEsVGFCGzYVmjfSI8msGBRzt7mZcuzatkKJQjCW5btE5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022075727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261102130727099003)(261026140227099003)(261102123227099003)(261009221227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Rk9XQVdFSjdUUFlqWG1JU2NVQnFiYS9PakJ2a3dWYk5aTHN4c2dDNzkwblJW?=
 =?utf-8?B?MjY5Z043MmxTNWUxazVUNzF0R3d4SUxZckZYRk1lbktmNHFCTXJGODJ3SlFS?=
 =?utf-8?B?SXBEckppckgwbkhKdzlIeTlwbWZvNmVyRVlJYjNNQTdQK3JraThtcThMeDc1?=
 =?utf-8?B?ZGh0N0dvNG52ZTE4SHJCV3FVSHJDWU56eXdFZkVCOGtzMXQ5QkZHaE9oOVJ2?=
 =?utf-8?B?cHFHQjJjakcxd3hEUjlkeTdqTE1PZENJVTNFK0pCaHZRZlpZTnpKYkVHUno0?=
 =?utf-8?B?NmFRbWFOV0VyS28wN29CZ2NXV0w3bjRhUkxFWS9UcVNya0ZiQWdNZTBJOFFy?=
 =?utf-8?B?MFM0bittWmpPbzk2RVhwVXRkeldGdDVJKzU1SlJubXdodFRrUEt5L0czYnlN?=
 =?utf-8?B?YXp2U3BiVVRtYitJck82MUVyTDEvUEtlc3NWOWE1Vmw5SXYxZjlSR3htOEg5?=
 =?utf-8?B?L0IwVjR1a2ZGZDdIbWlpckNUcE9OenBiOGZmT21WbTlVRTViOSt0cVNuL1Aw?=
 =?utf-8?B?aTNGeFFlM0lEMHg5Y2tjazBDcFFxcU9rUlRvZlVmYjNoL3B5bVM1ek1jK0ho?=
 =?utf-8?B?dnBVNU9SdzFvYXBxbTJZOWJoZnR3RUdBR0dWcmFwVU5tek5QT1FZVWlJaUsv?=
 =?utf-8?B?YnBEYTNCN0YzSytBK1ZtcVBydDZQcUNvNFhidUtjdEpISDZxTWVIcGdrQmVX?=
 =?utf-8?B?a1o4eEhEekJkeERyWTZ3VndIVG9kR3NCUVdnaFNCUjZBRm5WUjlUOFBtdDhr?=
 =?utf-8?B?b3dCU2p2dU4rcFlVYUNUR0tGTkQrUFZlUTZUOFlEVFI0WFZRZjA0SkJsNGgv?=
 =?utf-8?B?RGVpa2I4ZUNUclRRQVBnVHBZZHhiWENQVU9HWDB0QkRqVXF1eTUyaHkzeGl1?=
 =?utf-8?B?cERvSVlJSGoxK2NRLzFZbktQemluY3kzR2xqWGljVjVDYkI2ZFJTTmxxVE5I?=
 =?utf-8?B?VjJNRnNHZmRWd2hzbW1vTVQ2NkJUdi9TaU8wQURjRWZ3bzhxamRlQ2VWdHZr?=
 =?utf-8?B?RnkxZnd0VXdlQlRtcDdwU2JXTTMySTNka1J6MkEzNThUTTVaVUdHZFdkMFU0?=
 =?utf-8?B?a2tmVisydHQrOHdLSi9OTXhsU2kzQnB3dzlTdDlBMmZGWjdGK3FTQkFseVFy?=
 =?utf-8?B?TFRrdUdQZm9sZ00wcW1yTzdmQnpvQ3JGUU1XZUhwYjJKZGNwTkRkQURudEdY?=
 =?utf-8?B?bHByR2hUT3F5eHB0Yy9naWY1bGs0WUwvamlVT2RVeTNocjgzTlEwNW9oS0hG?=
 =?utf-8?B?RXF1RysvcG5xUGovODQ1bXltR2kvdHFidkZjK0FpdkVkSGpyL1FuQld4YnVi?=
 =?utf-8?B?R2ZJWC9YbUdRN3JCQ0ZXZEJESzAyZE1kVVBPZ2l0MGc3MHJPT1gyb2F3SEFk?=
 =?utf-8?B?c0xXenVXOWJRK2dyV0JQNjJpZnYxeEdCekFqTkpFOFBsRnNSejZRdGZHWkU2?=
 =?utf-8?B?MWxwWVRDaExrS3VQZ0p0eExSR3FYZ0Z2OHJoVllEclN3cU5DWko5QURKWXpU?=
 =?utf-8?B?U21RY0UwTTk4WEQyc0tjdE1sWjFEOHduSzBPOU5kbGdMc0lCL1ZXN05jMVdD?=
 =?utf-8?B?bWpVbitJZ0ROYzgwcGF0aU8wN2xXallUem00NDBocjR5SXF5QzdLQUd1Qkww?=
 =?utf-8?B?UGRIcENNUkRLTnBqcmIxbHRsTzAxSHJ2d3ZUZzZ6VEt5RHZ2a3VrcDJzM2Ju?=
 =?utf-8?B?TlFoc3V0UzYvcm0rbVJwL1pqSDVNQ1gzeE9qUDdZdnJFWDVkb0tTY3pUbmFn?=
 =?utf-8?B?WXFBQmNlYm05LzNqdExDcDhWNjBSdTM3R1pqZUNyU1dBK1BRc0NjUVNJNFVQ?=
 =?utf-8?B?V3h4dFV6ZnpWdURNa2JkbFpGSThEeU5OWjJGS25PM1drVFZBVTlLM3RhUUdq?=
 =?utf-8?B?WHppMzRHZ1RJUml1ayt1cWUyOTNKc250eFhqV2hySW1BU1NCYmM4WWh5QllX?=
 =?utf-8?B?R3hONTVIMUY2ODJuaUlhVDhCUllmU01KWGlkSXNPaU01N3hpd3ZLS1F2TjNy?=
 =?utf-8?B?Nm5ac3k2UnNoRWlRWEdZb3NjM1FFZ3QrcTFUbDZuNHRZSnI1MnRVRUJERGxV?=
 =?utf-8?B?amtpVEpvbXZTUVhZbm5YMVFsOVlyelJweldFcXdRTVY3M25RQUhkbVJraVNQ?=
 =?utf-8?B?UWQ4MmpCVkNUeTRmUy84T3hsb1pMdHp6b0w1L3RuaU5BeGxBWHkvY3l2YWRX?=
 =?utf-8?B?OThHdFRPdUsxUjBjYURqcmpub0pNcEVKSlZiRS8wUVgwVUE3c2o2bWpndC9l?=
 =?utf-8?B?WU8reXVCamtJVjAzOHVBcDFZWVduemswVXlEcjVYRGd0TFdlSjd5dk0rQlY4?=
 =?utf-8?B?QTEzV0dNa3ArMVpFSHd3MTJnRnVndU4rYm4xb3JUNGY3eFNoVk55VmlJRzNz?=
 =?utf-8?Q?hsyToyjl4lb/1Vkg=3D?=
X-Exchange-RoutingPolicyChecked: D1bdjcgRW4HTDlku2FLrJy6tNuYlcWnTQWyJ2+WmP5i5DGKuNGV5Td6WL9Sb8OdBCeaPE6vSZ9XZ8W4k8+79X1+GU4CVxJ21fdNaZYRiAyEfEUeka/pLFKzG9Ief6IuIfI0IzYc1NvL5pF0GDWBeEYd3xKMMjSxNMPSsGpeLMdwLQ998bG9DSiqsVPGxusBzhhtWSihVgcBxXGSKkSrjHuag/cehadPZvjDBBCOT1wad9jkORexhJnYDL1IKjl1PRQZy1VYR5YxmfjGu2OYTqIc9lAMWdMZhGmOOC2ors9wTk7cpXp2uFMl7hQbOSq6kp8JbCjjk0MQ7Dtai8Kjfvw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3773d5f2-7021-4137-870b-08df5b843fec
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:52:47.7385 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zoaSqkIHAOYO/m2A2kven5Bbr5zJ+LhoybF1hupoKZlHFeLZcCm7DGF428VG5n84xqRQ+P/7+29kmkNny6J0JFthNpoRj9mcuqDFHVzdsRc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6471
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



On 12/16/2026 7:46 PM, Jani Nikula wrote:
> On Wed, 16 Dec 2026, "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com> wrote:
>> On 12/14/2026 10:50 PM, Jani Nikula wrote:
>>> On Mon, 14 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
>>>> The KUnit tests added by a follow-up change need to call
>>>> intel_dp_msa_wa_compute_m_n(), which is otherwise used only within
>>>> intel_dp.c.
>>>>
>>>> Export it through a test ops table instead of exporting the helper
>>>> directly, as done for the link caps and link training helpers. The
>>>> shared display code is built into both i915 and xe, so a single exported
>>>> symbol name would collide.
>>>>
>>>> Name the table intel_dp_msa_wa_test_ops, not intel_dp_test_ops, as the
>>>> latter could be mistaken for part of the DP compliance test code in
>>>> intel_dp_test.c. The members are generated from a single list, so
>>>> exporting more intel_dp.c functions later is a matter of adding to it,
>>>> generalizing the name if they are unrelated to the MSA WA.
>>>
>>> At this point, I'd straight up reject any and all new code that a) uses
>>> #ifdef I915, or b) adds different or duplicate behaviour for i915 and
>>> xe.
>>>
>>> The goal is to get to the new display module ASAP. Anything like this
>>> ends up directly in a TODO list and patch series of stuff to clean
>>> up. This is counterproductive.
>>>
>>
>> I had a bad feeling about it when I was taking "inspiration" from
>> 2eb9982ff179 ("drm/i915/kunit: Export link training and caps funcs for
>> testing").
>>
>> I will check on my side what we can do to keep it future proof. If you
>> have already thought about how xe and i915 will share kunit tests, do
>> let me know.
> 
> xe and i915 will *not* share kunit tests in the way that the commit
> referenced above does. Or indeed in *any* way.
> 
> xe, i915, and display-module will all have their *own* kunit tests.
> 

Well, that makes sense. Sorry for the brain fade :(

> See [1] for a draft of what's being done.
> 

If only I'd gone through the list. Thanks for pointing it out.

Regards
Chaitanya

> 
> BR,
> Jani.
> 
> 
> [1] https://lore.kernel.org/r/cover.1796814624.git.jani.nikula@intel.com
> 
> 
>>
>> Regards
>>
>> Chaitanya
>>
>>> BR,
>>> Jani.
>>>
>>>>
>>>> No functional changes.
>>>>
>>>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>>>> ---
>>>>    drivers/gpu/drm/i915/display/intel_dp.c | 31 +++++++++++++++++++++++++
>>>>    drivers/gpu/drm/i915/display/intel_dp.h | 26 +++++++++++++++++++++
>>>>    2 files changed, 57 insertions(+)
>>>>
>>>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
>>>> index e9ce38152455..9fb284c7d5d4 100644
>>>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>>>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>>>> @@ -39,6 +39,8 @@
>>>>    #include <linux/types.h>
>>>>    #include <asm/byteorder.h>
>>>>    
>>>> +#include <kunit/visibility.h>
>>>> +
>>>>    #include <drm/display/drm_dp_helper.h>
>>>>    #include <drm/display/drm_dp_tunnel.h>
>>>>    #include <drm/display/drm_dsc_helper.h>
>>>> @@ -8262,3 +8264,32 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp)
>>>>    	intel_dp_link_caps_cleanup(intel_dp->link.caps);
>>>>    	intel_dp_link_training_cleanup(intel_dp->link.training);
>>>>    }
>>>> +
>>>> +#if IS_ENABLED(CONFIG_KUNIT)
>>>> +
>>>> +#define __INIT_MEMBER(__name, __fn) \
>>>> +	.__name = __fn,
>>>> +
>>>> +#define INTEL_DP_MSA_WA_TEST_OPS_INIT \
>>>> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__INIT_MEMBER)
>>>> +
>>>> +#ifdef I915
>>>> +
>>>> +const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops = {
>>>> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
>>>> +};
>>>> +EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_msa_wa_test_ops);
>>>> +
>>>> +#else
>>>> +
>>>> +const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops = {
>>>> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
>>>> +};
>>>> +EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_msa_wa_test_ops);
>>>> +
>>>> +#endif	/* I915 */
>>>> +
>>>> +#undef INTEL_DP_MSA_WA_TEST_OPS_INIT
>>>> +#undef __INIT_MEMBER
>>>> +
>>>> +#endif	/* CONFIG_KUNIT */
>>>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
>>>> index 3265d8424b30..873f717e8eb6 100644
>>>> --- a/drivers/gpu/drm/i915/display/intel_dp.h
>>>> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
>>>> @@ -256,4 +256,30 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>>>>    				int link_rate, int lane_count, int link_bpp_x16,
>>>>    				bool dsc, struct intel_link_m_n *m_n);
>>>>    
>>>> +#if IS_ENABLED(CONFIG_KUNIT)
>>>> +
>>>> +#define INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__X) \
>>>> +	__X(msa_wa_compute_m_n,	intel_dp_msa_wa_compute_m_n)
>>>> +
>>>> +#define __DECLARE_MEMBER(__name, __fn) \
>>>> +	typeof(__fn) *__name;
>>>> +
>>>> +#define INTEL_DP_MSA_WA_TEST_OPS_DECLARE \
>>>> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__DECLARE_MEMBER)
>>>> +
>>>> +struct intel_dp_msa_wa_test_ops {
>>>> +	INTEL_DP_MSA_WA_TEST_OPS_DECLARE
>>>> +};
>>>> +
>>>> +#undef INTEL_DP_MSA_WA_TEST_OPS_DECLARE
>>>> +#undef __DECLARE_MEMBER
>>>> +
>>>> +#ifdef I915
>>>> +extern const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops;
>>>> +#else
>>>> +extern const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops;
>>>> +#endif	/* I915 */
>>>> +
>>>> +#endif	/* CONFIG_KUNIT */
>>>> +
>>>>    #endif /* __INTEL_DP_H__ */
>>>
>>
> 

