Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB3E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 18:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TSmsGR9M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BB8710EBF6;
	Thu, 24 Dec 2026 18:49:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A89AF10EBF6
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 18:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798138176; x=1829674176;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=0gvpaCVsRSozUbx4VCVNCjvxi0FxqQK5Akm+hADe/X4=;
 b=TSmsGR9MvFbT2tQEXzi/tpchuk0H3x9qpBjSevijTiOfFHW9gHzwmWxB
 X4g4ooKLiKqX178k1twBXMU140KWbaRvZdUpPAAw3u/4cITf2CxgrUiQX
 4qFoAJugwlCJx6L7nDJHAWcNWHi04R5PPLAY5Zkwc6O+UUJyCL8rlS4yP
 jjX9qJbT3ayanzkwH8TmlTqLR239Dfz4E0Ds2hG9CJ9cBu5JXIyHCgVOG
 KIUAinZq1dpIhvNBQvmwTra6mN04RFCDtUWDNgZyihi1yDz6SfIU8BtYj
 m6n5r9tcUgnOBhueQw5sX4CC5HxTRun+VrYpHCcXilpGWgP26fYCMHHms g==;
X-CSE-ConnectionGUID: NwdEljJ5T665UNiHGPIQ0g==
X-CSE-MsgGUID: 2wAVVJWkRxOV5WuBFCIfJw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7113091"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7113091"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 10:49:35 -0800
X-CSE-ConnectionGUID: kk+RG2Q2T2S6oBfy513sXw==
X-CSE-MsgGUID: pQKuUvjAQEeB2c4jJJLDVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="19363398"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 10:49:35 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 10:49:35 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 10:49:35 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 10:49:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tr2V5ZjmrwFwALjenYPvjTqGu0WD517ven9FB1HCEbJuJ0ska8wGGtZCEDSJtuqdsoK0mhzkz+qbYgYI4RJyE0zqe49wjmQy13FhH7DylUvC6wrrm+ExvGOgt3vEKatQLSqMITrmrbXFj/vCqYKRVmMYqWPlFkZ8bwombQ/Oi3ZE6PB6nymZvf7r+CvymA/eeUPgGdxCPIaOTOHAf2pOacime4sw9MoXUGMATq+/1/Q2+b60gk9z05ughv9f+qvNpE+FgJFx6BR1YmwWK9ukqXmVGAgVz93LFM3weId61bzZs62SnRO2BXIPRkrmnp4K9AgOPnNJi3OyKHvm8rEIiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0gvpaCVsRSozUbx4VCVNCjvxi0FxqQK5Akm+hADe/X4=;
 b=kuxYzWKamywBXdJwChteu01kokigrjRAcyw3xMFmrjTa96cHnyoEp0W3UuSk9d2GBrkdKl40TGHUGyqK7i93nEkWG/243NCRUt82OAKPftrQ7FAvjSRwdZa5J52q2NP5zyeBQML6L6RLlcWC9DvirhesPFAAb+C6lulaGd8931Jx+1YC+YfmZn4pq58Z0zt5Cf6Zr8kOBjNb4KnzzyLWbQxXhUvTEkJryjfX+0hoYykK7EGJIOyMmYf39I0Iwi01iPpSY1mg2O7KTGtc2IB4pxoKFsVkXeR+ZoqDQsQeqErfakCHq4K4mzLkyc5LaFrS9aQwOAM9iNiqwhjaXI5YuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by SN7PR11MB8284.namprd11.prod.outlook.com (2603:10b6:806:268::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 24 Dec
 2026 18:49:24 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 18:49:24 +0000
From: "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Filipchuk, Julia"
 <julia.filipchuk@intel.com>
Subject: Re: [PATCH v5 1/7] drm/xe/pxp: Fix PTL GSC version check for PXP
 support
Thread-Topic: [PATCH v5 1/7] drm/xe/pxp: Fix PTL GSC version check for PXP
 support
Thread-Index: AQHdkzMGQb31zqFm4UOXUGEkTtfwkLdsiJQA
Date: Thu, 24 Dec 2026 18:49:24 +0000
Message-ID: <e64389d9eaffc6b9f5f6d9c2f2d34e92369b907a.camel@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
 <20261223230344.241619-10-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261223230344.241619-10-daniele.ceraolospurio@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|SN7PR11MB8284:EE_
x-ms-office365-filtering-correlation-id: 500ffe7e-1b92-4318-3257-08df61eea10f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|261223233116899003|376014|23010399003|6133799003|38070700021|18002099003|22082099003|10067099003|261021121427099003|56012099006|4143699003|11063799006|261102123227099003;
x-microsoft-antispam-message-info: UeAqemLG7+VGNY8IMR0VeNUMOLL0WgkK4yOggVqqLhsJ7Y03YFeIlqoWuIhZF/uoDPfrya2W1jispCE/LKo95UjJwTBoxy4MqzwB8j4ZVYe7ND/eeCuH0Vxc819wu9s2lr//C6R3ofmv1s7vNCmTW7AaQB5w/wt81ErSFomWIKN4QqO/mF4qkQQWmBMjVf1oUtcNHYAwxmSy9X20toWoQ9vkLN4uFzpL8FLCQOcXsMY+kGyda86P4/Nnq1qHZCUrxHQILcczNU23HPSxoRKGVpzj1yjS1voPeDwbTE//9rVXU3v2FMX+nyF7QgJfkz2Uz/ie1Kxxi5Ue1pefC2mcXyGgwhnxjZIqsaCS2be+oyqTzBNjEiThiH0MfymQVzaAwH2lQwimCk+l9fZrAcIYucdSXxxWzocl7bwJ1k9DLtPMFQNYEQrdW4EDfeSlb55njAR01fYooY+U+OPMKjr2La+lJJ5h75c7GgvDO0eWIcZH+tshytrOmzK9ehn2gsO+EErRIPU2f4BUPOMdIrD7fECae+vQW5bPitgR/YVFXviaTp34/zRlyKo/1qjUCEbqFmdOPGjGCCveTAZdMpeZxYg+vEM9yvRpDg4EP2xfLvys3LdfPfWXzdv1lL0M14Aqsx2XnqygwDMPr5z5rm+wErfHyzX3rI+sAXUsdWMqxAqfbTSWIqOXe8YL3nKfKNjXUXpj/FqgdjYKx5MLKVeORF/29bh/QYQBn6tnsfFtO+s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LVWPR11MB9883.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(261223233116899003)(376014)(23010399003)(6133799003)(38070700021)(18002099003)(22082099003)(10067099003)(261021121427099003)(56012099006)(4143699003)(11063799006)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bjFkMi9BT1g1d0UvOVdlZVMxdjhDcWM2Z0JJbHlJQ3o1eFlXU3dpVWdXWTVT?=
 =?utf-8?B?VituV2NoWWlDZnNkbkRIbUNZMHFHMTNUKzRUamhLcFBXRk1JeWFoUUY5Vk1i?=
 =?utf-8?B?ZHk2d2NIVThab2pOVDhUczF1ZXRzMXR4blVmUE1hK3Ivd1NPN1FpS3JpUmxT?=
 =?utf-8?B?RGpFdmlBVXZhRG5LNWU3ZUNFZlUzcnZhM040STVJZFdQa1p4NjVHdGxRTm52?=
 =?utf-8?B?TkRuanlkWVNMU0xZNVJQd3owWEI1RWl5VUNxU0tyN2pkckVRbG9EbndxUjl4?=
 =?utf-8?B?WGcrQ0JhRk40OXpWanZJbUUydWtrTWZDY093QzlkU1dkR0pGeWQ1VGg0d3NC?=
 =?utf-8?B?ZW9ESjNyMTVnMll6UWRMQTF5TGQ5RStNa0t2a3FLSi96Q2wzQStnMUFQMEtr?=
 =?utf-8?B?NFJmeGdpUmhlbzlyTWIwREJja3c1MlRFbU44QTI0TVVTTXhNOTQvVURuc1k1?=
 =?utf-8?B?VGgzb0o4YmJzaUtrZ0ZUVFNqN2FNdVB0bGtMTlVhWkdCcXhGRlBrTXM2VnlV?=
 =?utf-8?B?blZGemNkT2VBajR1VFB2ZmFST0lvYTV6QkVhNDluYm9WMFlMN2lVVm1xcDV3?=
 =?utf-8?B?OE1pU01sQk1Eb3o5WnhLcXAwcEJ3b296MlBRNTlEOW5BbndlOFFJNkIvZmVV?=
 =?utf-8?B?ekdxdEFQeXROQ2hOS1RjWDU3ZTR5UVFpLzdnMGhUc1BkY1E3Y0tYcUJKRk1v?=
 =?utf-8?B?Q0RWZWF0QVR6dERob0V1MFNOdmFzVGFIandNS1ZZclc5Qmp5R2xoYUR4Zldi?=
 =?utf-8?B?M3NBT0FNYmhJYUpDSjB2eEluUWlvbU5lZkt2ZkR4ajVaMmNxQ1NvY3A5L3M4?=
 =?utf-8?B?N1BXZ2V0VG03V2hyaGNFbGhNVEZmclFtSnN5ODUyMlFZMlprOWt2ZnZEcFBD?=
 =?utf-8?B?OXN2eFdUSVllZzl1a1hxNjZTcm5GY1RtWnJSQktJY3ZPWFFRZkdQM2NWeTcy?=
 =?utf-8?B?MmpseXE2VmUvbDRMbjFSdmVxRE9XYktNOUwrOVFMYlBhRXJqbXFjNGh0R3NY?=
 =?utf-8?B?VkNKOG1pUEFIYVpYZWN3OHBKSTh1QWw4YTdiRTdrMENNQnhmVnlRbStuUzEy?=
 =?utf-8?B?UWxBb1VJbm5qRHFvSnZ0Tno1NTZZNm9IZm9sVnErbExRWEMwMnNiVDNGZWhG?=
 =?utf-8?B?bzROdGxzbFU3MURFVDhremxYRjkrc1k1UnVEL014M1IxaVdMSXlFcG1URDlP?=
 =?utf-8?B?ZVRrSnppeDFjZHIyaVZQZG1xYW16NGxWd1NNSnczYnRqTkZRWWx6MEltSTAv?=
 =?utf-8?B?VGVNMmFieSsrNmN4Z0Y0VkpOQTB6T1Y2ciszQ0IrS3JvMUtVaXp3UStGeTYw?=
 =?utf-8?B?WFJPUmtxRll1UjZjOUhzYzczOVNvUTNjYlR0SWVCemVNUHR6NnllMURmMnZo?=
 =?utf-8?B?MDhoWkNzZG1GTEQvYllERjVQNWVDbGxpNGtSVTc1T0tacDhERE5rZ0hBR29m?=
 =?utf-8?B?V2hFRFRBUVZpd3VvOXUrWmhFRTVlS1dHNGxVT1FsTFgrdXZBNVVRZmR2OFRF?=
 =?utf-8?B?OUpPeGduazluMGwvcGhpcXFpc29xd0V3ZWpwM2tZcHhYNUpGQWRGZVdVR0xl?=
 =?utf-8?B?MEVFWUd3a2FnaGtiTk1PK1RJa1YxeTJZNHd4NjAva05sNnErL2M3bnNoZ2lk?=
 =?utf-8?B?TDljcThDTStHbXJpM1FWWlF1Wk5RcTFjazE5UmkzRGdiUjJ4aldRYXFHR2Z4?=
 =?utf-8?B?elg0ejByRHJnUVIxb2d6MG52Q2Fkc0xjdXdyV05oTVVzMXVtMmw5VUc0a0JD?=
 =?utf-8?B?V2w5WDJveFVHLzRzK3NhdVB3WGZxaDhJS3RUU0tkSU56aEwwdENjeEw1VDhr?=
 =?utf-8?B?VERhaFlJVXNkTllzUkFYNzZoZ1ZidGpHTmZ6N2NjVFBpWmxoWkZzK0Z4UER4?=
 =?utf-8?B?U1g5SU9QU05GaERrV240Vmh0dTVCTnhYNTJ5bmszK29ac0RZMUV1enBQQUoz?=
 =?utf-8?B?bWo1V3ZzZ3A4ZXlMRVdnS0kzbXlPaWxiaFFDWVE5anJ0Ty9xU3p3dklNMVpx?=
 =?utf-8?B?cThHRGd1QVI5VFovcS9SeVJ4MzIvd0lNcVdPeEJFaUJKamM4MmV4QUFQa1g2?=
 =?utf-8?B?MTNCWCtHQnFwUm0rV2o5UmJBSUU2OStNTkdlQ2dvb2duckVCSkVxLzBmdFhq?=
 =?utf-8?B?dlRyR3NSVlpKVEJOdHhld0o5alhjeXBYUjgybVZFRTlNY0p2YzIyVW1EMHln?=
 =?utf-8?B?NERLb2lJVEY5V3RicE1GcGVQTXkweTBZZ0NmZlphUkRSdy9MQmJXak83cXlz?=
 =?utf-8?B?cHh3MUhKZGFQYXJxWDVxL2JDSjlSZWtRVWxKYnlpVEgwbWVnQ3REb2I0L1J4?=
 =?utf-8?B?c2RnY04rL00wclFOb2VhVDNzZzJ1Sm5HUUwzSVQ2VCtlajFDOTJ2ZlAzWHN6?=
 =?utf-8?Q?/2OAX74NO0s1u9ZBd10rwA92XvtWaBBvx7X7x?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D721859C47AF8244BD7A2C990401C6E5@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JDkj7ov9c0ppSKRHxlt1EQ+MoG9+i8DQAmwGEzK8GvZ3zdssjTQorVNSSA+NwmDLSjJ/T4NxhTptdxFTyeJM+QDkrYBZtbjT4fkxxg+qCZ3+buyYR9Li/rOtEzz8TvvuJOo2Dc4Uh+PYLM2itu4Er7A2wZf5+c3gbpcym/TThK5IiEraaPOx5zpccCEo8fbqRd4q3ipw5bhLm1iN21Zn4U0bqrPbGE2XT6ZykJefrhIpTBqygWVBmjFon0mp8xV/pkwBNBwhW3NQBv8nTlyn7iyfb6pD958N7K/mJWnfqQEPDpnP0D6s2RnZ7PQ8UKuGoeAymf4HsRO1MBl2Ky3e5Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 500ffe7e-1b92-4318-3257-08df61eea10f
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 18:49:24.1670 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: T4wRSj3EGAe82TwlPkka/G+/0SRLkuGpsKBuVP7EZz47GiYvfq29Qx7dESettIyCLuTsXUOMrh8xJ4XUm/vipIskIhnAvo4uvdDAU13wtZP6fIc78jioeqRwPZM9Zf9Q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8284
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTIzIGF0IDIzOjAzICswMDAwLCBEYW5pZWxlIENlcmFvbG8gU3B1cmlv
IHdyb3RlOg0KPiBUaGUgR1NDIGJ1aWxkIGNvdW50IGhhcyBiZWVuIHJlc2V0IGZvciB0aGUgV0NM
IEdTQywgd2l0aCBhbiBpbmNyZWFzZSBpbg0KPiBtaW5vciBhbmQgcGF0Y2ggbnVtYmVycy4gV0NM
IGFsc28gc3VwcG9ydHMgdXNpbmcgdGhlIFBUTCBHU0MsIHNvIHdlIHdhbnQNCj4gdGhlIGNoZWNr
IHRvIGV4ZWN1dGUgb24gdGhlIHBsYXRmb3JtLCBidXQgd2Ugd2FudCBpdCB0byBwYXNzIG9uIHRo
ZSBXQ0wNCj4gR1NDLCBzbyByZXdvcmsgaXQgdG8gdmFsaWRhdGUgYWxsIHZlcnNpb24gbnVtYmVy
cyBhbmQgbm90IGp1c3QgdGhlIGJ1aWxkDQo+IG9uZS4NCj4gDQoNCmFsYW46W3NuaXBdDQpSZXZp
ZXdlZC1ieTogQWxhbiBQcmV2aW4gPGFsYW4ucHJldmluLnRlcmVzLmFsZXhpc0BpbnRlbC5jb20+
DQo=
