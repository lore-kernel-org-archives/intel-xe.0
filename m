Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62243606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 13:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hUS/GIBs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C20C10F5F6;
	Mon, 21 Dec 2026 13:14:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 003E910E943;
 Mon, 21 Dec 2026 13:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797858892; x=1829394892;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=BxdwuoaYmqTmb4NAwOYdQnddY5pXWjALTmZrNYTNfUs=;
 b=hUS/GIBsM0jXvoBYGzDoXfKjQ6oqZkSpSQ56fZI49UUUs+COoRAAxh97
 YsXmJGm2HZ8DEwAvE/mSrhP9ZLXR8WwIhTBYm4WlgqXYZRF+sco7NNaIH
 u+t/+Naq8dhs9sNWhWkR2bRKWeL5+ns8ROXhvAIwUfwwiENLlB6ukXJjJ
 mYfZTDDYb3lo/50gO25j1agFVBBvxUiKKi8RcAs5jpk0gWFKJCHFrDhKo
 PDVQmSBXNOhAWCaiVH3uPo4AqZ/Z8bZHKzYyKf9unZMTNrrtF7sPdqyRh
 LUPMZ/wUDzfxPcu6BiBoCN1YJFHJCXff6sk6gBczdqj+7Ai8ME2q/6A6a g==;
X-CSE-ConnectionGUID: A4o7tcE/SkWM6/V0wh2fQQ==
X-CSE-MsgGUID: 4X8xDt9LSJmzDjRYmzwXmw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6961386"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6961386"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 05:14:51 -0800
X-CSE-ConnectionGUID: OisL3qpKSp2GUMxVw4xmrg==
X-CSE-MsgGUID: l4mR1chhQMKzstze+bpPoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18894816"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 05:14:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:14:51 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 05:14:51 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.50) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:14:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VV5krxbkUBnu3vtWECgY/wl4zCqrUSfFRNKgJ72LFh+eknS91CoUY8dKuROaElD6NGfsX5yG5PTXoK//OPje/B7guh62ZX3pdy+kNtkII18xFpx2fvlgWqVFvRYE2UOLkAZaXHnmVTfInK3c7g8QG6Y5sP7Q2896nd9jjPK8weYzXLf92kRh+pLiXwa8vlWq8+k5DIQPkUCgVrX12KZaTsV9aCRoFqwLMJQRx1Iw7B8nMRbXzbdCZ46+1FOO7wTEN6Wzr6aHRazLqRX+9wlKMQztOwlCAl+7q1Dse0u667Z98rYhBAIp3yUgeSFzg9j1l5s5DTV2MKyTCLtZLp69tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BxdwuoaYmqTmb4NAwOYdQnddY5pXWjALTmZrNYTNfUs=;
 b=Ac8S6n4t6zA/XqMODH06io7zD5xLc0M0APdNFTxQoLER0FDl/dfRlJSYAtLDA2UTxu3wJPho3diU/HXewp0BCm/BQ8c7LS6Tbs8Te/3TOEXSl4xdRyqmC45d3YCnWzN6fpm9p+bhJ8h6ao6/WJkdqUlUIjNAHuW1NhNF0fjvycG2YJMmccZlAzb5KeZG6NPD+T8alDD3SdpAzidGr7kJZPflp/+vKLEfmJsWJRH+NIirAqL3Y+cjyqLKBq0aaxhxm0kdiLODlp+m4CATJIdaIMr3uPfuh6hGS/9Xo29Pan0agXR3/n8yH7ba+cuZMBCUPMMY2NvKAEOxdnNLcJclgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 MW4PR11MB7008.namprd11.prod.outlook.com (2603:10b6:303:227::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 13:14:45 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:14:42 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Kahola, Mika" <mika.kahola@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH v6 2/5] drm/i915/wm: Keep joined pipes together when the
 ddb changes
Thread-Topic: [PATCH v6 2/5] drm/i915/wm: Keep joined pipes together when the
 ddb changes
Thread-Index: AQHdkTj6xGeA2jVLe0myBi3yHYpGRrdneAeA
Date: Mon, 21 Dec 2026 13:14:42 +0000
Message-ID: <e33837953ecc73df7e3510fe0ca5dc427ed575f9.camel@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-3-mika.kahola@intel.com>
In-Reply-To: <20261221104915.289330-3-mika.kahola@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|MW4PR11MB7008:EE_
x-ms-office365-filtering-correlation-id: bb7d2965-d8b7-4290-d5c4-08df5f646020
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|261102123227099003|10067099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: blCN/ITluQkjEG2rLL/XcHW8WLGOM72ekxsH5bPuqFKqfys2+Dg/GpC7gaVdb0IPNgCSOMqKgnCKIzePIDRuZQR4l5SwVyGnLrBj1BZljUGoQGlMCN3ENIG6LklL7ybKe0y6HGk8YDjFVzCHcfQrzmcD5Mzrq9l5eJSM/jyrpl/1LSKE/52a/9Ic7TFI6MgUO/7Sm07+ti1hrCCfhIElGpoSpHrt0HngVEcxu5EqHxxpAgZwR0w9AqDDbbSy1ZMyBVvbTwHz20YCT2+gQtU6WGSaAopeCwUVa7KlhocqvgFRbE9WhxuFvH4/y1HcpY2vUvXcfs9GCirVwl9jZIll9K+SCgiH/T0i72ssMTL0BLOwREfx0MGtUgf0XWFCodH5aA50P/SFTPZguu/gZnUeTVRZTFkRes4nB64tdNWwyr5GRvwfGcvtULL9THNOzWQ422bYLSMKGKDlT1UwfyPEdGGEM+CopuTIpnHdSrOyttbAhmdla+c80AV4Oes5NwMnaobN0wQ39goZpa3WpqIIZ2pp7YNa7SDYThQsFvPxD8Jd4ZIgrNtqxEMFrLG9WviriWoQgwTq1ibaHNTwk1jOgT+WqcbVosr/CCDd867aJECvnav9ugqe153jYIQAtH5AooWUWTCop2U1syWUZlUZkvWd8z5SoBUXVyy8dyv0TmmdqPFnF7SI8mfBzBTFd0iSxjVQakbeGXFd7gSS6M8mT93NSoeBNLVUvifX9gsEhX8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZFNJdnBoSEJRR0tZVytYOGtHZlg4MllNRGFNREdkTTU5Sk10R2VSMi9oczV1?=
 =?utf-8?B?YTFJVCtBcVo3eXlodTkxZGtCN050VE13L0NZOTFlWnIwa3RWVlQyVXJhQmFv?=
 =?utf-8?B?RXltMWY5NVY1NW1qZTA4eXZUQlhDeTNmNE9xZ0tMMFJQU1NUdUlRNHhET2NP?=
 =?utf-8?B?SW41VW5RTWhZbG41bUFlemxVdnFCS3piVlVJMjZ5N3orV0hCYmpwWUx0bVVD?=
 =?utf-8?B?N3UwZlhvNHZTcnNKbGV6SnJ0SVBINGhET0U1S05YdDF5N3dJR2wzVnc3NzlK?=
 =?utf-8?B?UitHTmk4M1ZPYnFyemtTLzlicysyUm9rS2hMc1I3c0JNbU1MU0dVcEtYaXQ5?=
 =?utf-8?B?ZDEyN21iek15Y1phaUhzZnZnSXpqdHNySVdWRFVaaVp5YndJd1VlK2FOTndY?=
 =?utf-8?B?VDAzdlU5T1pvTVBES2Rpa0FRdFFITzdtNytkaXN2aU92TkI3NDVwNlMwTkNk?=
 =?utf-8?B?Vit0U3NwL215MHFINFBteWdxZGFocEpNRE03RkFZbzlab2xYeWVBelRnY0RV?=
 =?utf-8?B?R242ZVh1T1phSlBiVDhHWURncjcvU1kzNUJHcGE4eEJBak9wOHVKUGNJSnFl?=
 =?utf-8?B?T3V1MzM2aE9oNDhkME5remJ6c21xUmpCcTQ5aFc1YWRVczlhVFpmUDhUd2t5?=
 =?utf-8?B?UlF5YkhpRFNaSnppd2hiQ0lDR3V4ZER2RWtheWY1YzE0OGpLQW53cXdMM2M0?=
 =?utf-8?B?eFNOL1RLVHRDWG8xUnJ6Tmo2NmprYWJpNnc0Rnc3enErRXp2Y1M1ZmJaTnBu?=
 =?utf-8?B?ZCtwMUtEcm9oS3NyQkNDM3NKMFp3VldoTzVVbFJMMzJMMk1nOXdMYnp2WFBi?=
 =?utf-8?B?R251N2s1d0ljYitORTFFakJxdGRFN2Jkc1g1eFZMd2g0NW9RWlpsTXA3eFRa?=
 =?utf-8?B?UG9CWVV1TEJJL3J3bHpBd25kRE9xMmJQZmdnekdzSEpUOUYzRlhPWURVdFRF?=
 =?utf-8?B?ZU04U2lYSnpWdE9FY1dHU2xIMkpBVnJCV2dndFRrSkRYN0pDWTJmMlFManRm?=
 =?utf-8?B?ZWN4Mmh2WXl3ZXlodU4vUUhsNXJqRG83dGFDbGJUeGRQNlh0dW1kekNJZG1H?=
 =?utf-8?B?NytxUHE0ZHNBRjlibmNnTEsvakNRZEo0eE9McEpLWUljNlArRnBmaFRuNHI2?=
 =?utf-8?B?YnpFSmxtNnc4NitsSE1Kb1JVcnVQRjl2ckNOOUxwSVJ6dkNSNWJNeHNHdFls?=
 =?utf-8?B?bmQ1Znd3VFJFRDZuam9QcmFScWdRNkdSK1psN1h2aVZMdksxaU85dVpmdWNr?=
 =?utf-8?B?ditHS3JTZURSN1VOTitmaUhWMDljMzQveXErcXBUcURoMkRyWHV2Z21IZmVi?=
 =?utf-8?B?VEJXNDB6cXVEd0plMGVKaWVYSmNRTS9SV0Z3OXB6eU9UVUM3c3ZRakd0ZDly?=
 =?utf-8?B?VEZCbVJySFl3RXExNzI2VEtLOUZwaGI2QmFqMHhwenFFYnI1MzNyR1Nwb1Ix?=
 =?utf-8?B?aXBMSXVPK1dqN3hCUTFjZ1pMR1ZKODRBTHhIMGRRcmNQME5ReGpOQ2NNVStv?=
 =?utf-8?B?Qk9nMlZTOGZiSnl4b3dTa0tmS2dSaWdWVGtuUVgvOUpqbUY4U1h6R0VNRWJE?=
 =?utf-8?B?Z1JabW1yalRNZkRHbkNuZldHYTUzTXRnRFlKUVZ2SGF6RG04MjVvTUlCVHRm?=
 =?utf-8?B?R2ZVcDl0RG1QNE5KZ1dvYVFEYVM2VXR0UHZXTWJjUGFSNUpiYjR4Mi9jWExx?=
 =?utf-8?B?SVl5bEM3NmFBRlZ5dmR1WFIwSGxrVi9QdUpjS200VGxEM0Z4U0hld2FYbHZC?=
 =?utf-8?B?ZXJYL2ZUV0hxaU1GMExiWTJMd0VxeThibHRLd1V4aFlhZjU4R0tKVHB4cVZp?=
 =?utf-8?B?MzRzdDZmNTU2cmxieDMrMjJkNWZiTlBPMHVtQktabC85ZGtJMlk0bkk2cWFO?=
 =?utf-8?B?aVRRYUx1dDByY3M2ZWZ1S1FOZU4rajBUZ0kzbWhhVTh2L2FuVXg2a3dkRno1?=
 =?utf-8?B?N3VHOHFaM3c5aUh3M29LOWg0RWxjeGRNbXhLTy93SW5kWnE3WThOUVRQc24r?=
 =?utf-8?B?YzVuZDhTZzhrR0tNaFJPTHZ3NnRRN3hwV3kwS2pOMzk0RkZHTW03RmNmekNK?=
 =?utf-8?B?ZUpCdmNYWVhiOGQvbEJJSU9jMkEramV6dC84bzNjKzVUMGk2VWU4ZVFzQzNJ?=
 =?utf-8?B?Q0Yyc0lISUIwSDdocDFMazhXNDh0VlpINWp3WnNSbVd1d0VQajV1MVRSQlZv?=
 =?utf-8?B?LzFrZVJjTTgvWmVYUFRlQkRqYzJ0WThtQ2phVmJxT2NSOXpobmMyTkQxVlRn?=
 =?utf-8?B?bGhsS1BCa2gzUGloeWU0TTZMVC9rVHlsY1lvQWl4cXUvejVPeTZlWU84N3VN?=
 =?utf-8?B?TGptTXU3eXhsRG1DT1FQYzZDZUlZZkU4U0duNDdSU1FjUytiMlZqRUJ5UWFB?=
 =?utf-8?Q?wlQx1Yvj4eI7QNa4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <452275E44466C548A450D6EA1B2777CB@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GNn4+n6mAFhvhwGoD3YR2/h7a0m1Bvkrwsv5ryTGZF9D1j2AMoX9o8qyPleAfVlOL2VJCwvfWzcYKOxnJdtaHlTqWocw3kQh5kZaeqEEhddBv9PyVvCRdAld4i9mUipvmWgz9Cq1MV0K1ts5x7fbcmpZybMIdinhLzL5goyafYoEz+qrQq1Rjo4DZzcAmFiONvRYJaJS4ORBI4JnuZFPvY/LHbpnAypfS1SbgWytH+y7ff5zTZatupQ/qSwRuGqnYQ26YuA4PAWTM9RDYfFT+yuTfbtybrkkQZhYQJ1MJtyXUeg9li0Ys4nzSWUGC4Ta9WfQJ7hNZ+wpo1elGQZADw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb7d2965-d8b7-4290-d5c4-08df5f646020
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:14:42.3167 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jetZjd4mqEdCLfIDk8WgndBg6aycX8B0iUpAH1SiyerUsVpPX6KJEJYXj4rgVElsJCD9YYRi+TSctBf4zcwil8XI9w17UPl9z5kMIaBg9iI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7008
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDEwOjQ5ICswMDAwLCBNaWthIEthaG9sYSB3cm90ZToNCj4g
QSBkZGIgcmVhbGxvY2F0aW9uIGFkZHMgb25seSB0aGUgcGlwZXMgd2hvc2UgYWxsb2NhdGlvbiBj
aGFuZ2VzIHRvDQo+IHRoZQ0KPiBhdG9taWMgc3RhdGUuIFRoYXQgY2FuIGFkZCBhIGpvaW5lciBz
ZWNvbmRhcnkgd2l0aG91dCBpdHMgcHJpbWFyeS4NCj4gT25seQ0KPiB0aGUgcHJpbWFyeSBoYXMg
YSB1YXBpIGV2ZW50LCBzbyB0aGUgY29tbWl0IGRvZXMgbm90IHdhaXQgZm9yIHRoZQ0KPiBzZWNv
bmRhcnkncyBEU0IgdG8gZmluaXNoOg0KPiANCj4gwqBbQ1JUQzo2OTA6cGlwZSBEXSBEU0IgMCB0
aW1lZCBvdXQgd2FpdGluZyBmb3IgaWRsZQ0KPiANCj4gQWRkIGFsbCB0aGUgam9pbmVkIHBpcGVz
IHdoZW4gdGhlIGRkYiBjb2RlIGFkZHMgb25lIG9mIHRoZW0uDQo+IA0KPiBGaXhlczogNDVjNTQ4
NjQyYjU2ICgiZHJtL2k5MTUvZHNiOiBVc2UgRFNCIGZvciBwbGFuZS9jb2xvcg0KPiBtYW5hZ2Vt
ZW50IHVwZGF0ZXMiKQ0KDQpDYzogPHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+ICMgdjYuMTMrDQoN
CkFueXdheXM6DQoNClJldmlld2VkLWJ5OiBKb3VuaSBIw7ZnYW5kZXIgPGpvdW5pLmhvZ2FuZGVy
QGludGVsLmNvbT4NCg0KDQo+IFNpZ25lZC1vZmYtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9s
YUBpbnRlbC5jb20+DQo+IC0tLQ0KPiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfZGlzcGxheS5jIHwgMjggKysrKysrKysrKysrKystLS0tDQo+IC0tDQo+IMKgZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmggfMKgIDEgKw0KPiDCoGRyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvc2tsX3dhdGVybWFyay5jIHzCoCA1ICsrKysNCj4gwqAzIGZp
bGVzIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMNCj4g
Yi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiBpbmRleCAx
OWNhYWU2MzNkMjkuLjVjYTA5MjljNjNmMSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMNCj4gQEAgLTY0MzcsNiArNjQzNywyMiBAQCBzdGF0
aWMgaW50IGludGVsX2FzeW5jX2ZsaXBfY2hlY2tfaHcoc3RydWN0DQo+IGludGVsX2F0b21pY19z
dGF0ZSAqc3RhdGUsIHN0cnVjdCBpbg0KPiDCoAlyZXR1cm4gMDsNCj4gwqB9DQo+IMKgDQo+ICtp
bnQgaW50ZWxfam9pbmVyX2FkZF9jcnRjcyhzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0
ZSwgdTgNCj4gam9pbmVyX3BpcGVzKQ0KPiArew0KPiArCXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpk
aXNwbGF5ID0gdG9faW50ZWxfZGlzcGxheShzdGF0ZSk7DQo+ICsJc3RydWN0IGludGVsX2NydGMg
KmNydGM7DQo+ICsNCj4gKwlmb3JfZWFjaF9pbnRlbF9jcnRjX2luX3BpcGVfbWFzayhkaXNwbGF5
LCBjcnRjLA0KPiBqb2luZXJfcGlwZXMpIHsNCj4gKwkJc3RydWN0IGludGVsX2NydGNfc3RhdGUg
KmNydGNfc3RhdGUgPQ0KPiArCQkJaW50ZWxfYXRvbWljX2dldF9jcnRjX3N0YXRlKCZzdGF0ZS0+
YmFzZSwNCj4gY3J0Yyk7DQo+ICsNCj4gKwkJaWYgKElTX0VSUihjcnRjX3N0YXRlKSkNCj4gKwkJ
CXJldHVybiBQVFJfRVJSKGNydGNfc3RhdGUpOw0KPiArCX0NCj4gKw0KPiArCXJldHVybiAwOw0K
PiArfQ0KPiArDQo+IMKgc3RhdGljIGludCBpbnRlbF9qb2luZXJfYWRkX2FmZmVjdGVkX2NydGNz
KHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUNCj4gKnN0YXRlKQ0KPiDCoHsNCj4gwqAJc3RydWN0
IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KHN0YXRlKTsNCj4gQEAg
LTY0NDYsNyArNjQ2Miw3IEBAIHN0YXRpYyBpbnQNCj4gaW50ZWxfam9pbmVyX2FkZF9hZmZlY3Rl
ZF9jcnRjcyhzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0ZSkNCj4gwqAJc3RydWN0IGlu
dGVsX2NydGMgKmNydGM7DQo+IMKgCXU4IGFmZmVjdGVkX3BpcGVzID0gMDsNCj4gwqAJdTggbW9k
ZXNldF9waXBlcyA9IDA7DQo+IC0JaW50IGk7DQo+ICsJaW50IGksIHJldDsNCj4gwqANCj4gwqAJ
LyoNCj4gwqAJICogQW55IHBsYW5lIHdoaWNoIGlzIGluIHVzZSBieSB0aGUgam9pbmVyIG5lZWRz
IGl0cyBjcnRjLg0KPiBAQCAtNjQ3MCwxNSArNjQ4NiwxMSBAQCBzdGF0aWMgaW50DQo+IGludGVs
X2pvaW5lcl9hZGRfYWZmZWN0ZWRfY3J0Y3Moc3RydWN0IGludGVsX2F0b21pY19zdGF0ZSAqc3Rh
dGUpDQo+IMKgCQkJbW9kZXNldF9waXBlcyB8PSBjcnRjX3N0YXRlLT5qb2luZXJfcGlwZXM7DQo+
IMKgCX0NCj4gwqANCj4gLQlmb3JfZWFjaF9pbnRlbF9jcnRjX2luX3BpcGVfbWFzayhkaXNwbGF5
LCBjcnRjLA0KPiBhZmZlY3RlZF9waXBlcykgew0KPiAtCQljcnRjX3N0YXRlID0gaW50ZWxfYXRv
bWljX2dldF9jcnRjX3N0YXRlKCZzdGF0ZS0NCj4gPmJhc2UsIGNydGMpOw0KPiAtCQlpZiAoSVNf
RVJSKGNydGNfc3RhdGUpKQ0KPiAtCQkJcmV0dXJuIFBUUl9FUlIoY3J0Y19zdGF0ZSk7DQo+IC0J
fQ0KPiArCXJldCA9IGludGVsX2pvaW5lcl9hZGRfY3J0Y3Moc3RhdGUsIGFmZmVjdGVkX3BpcGVz
KTsNCj4gKwlpZiAocmV0KQ0KPiArCQlyZXR1cm4gcmV0Ow0KPiDCoA0KPiDCoAlmb3JfZWFjaF9p
bnRlbF9jcnRjX2luX3BpcGVfbWFzayhkaXNwbGF5LCBjcnRjLA0KPiBtb2Rlc2V0X3BpcGVzKSB7
DQo+IC0JCWludCByZXQ7DQo+IC0NCj4gwqAJCWNydGNfc3RhdGUgPSBpbnRlbF9hdG9taWNfZ2V0
X25ld19jcnRjX3N0YXRlKHN0YXRlLA0KPiBjcnRjKTsNCj4gwqANCj4gwqAJCWNydGNfc3RhdGUt
PnVhcGkubW9kZV9jaGFuZ2VkID0gdHJ1ZTsNCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheS5oDQo+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUv
ZGlzcGxheS9pbnRlbF9kaXNwbGF5LmgNCj4gaW5kZXggOGJiMzdkZmU0N2ZjLi5jZjc4ZWJlZDJl
NGQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlz
cGxheS5oDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxh
eS5oDQo+IEBAIC0zNzksNiArMzc5LDcgQEAgdTggaW50ZWxfY3J0Y19qb2luZXJfc2Vjb25kYXJ5
X3BpcGVzKGNvbnN0IHN0cnVjdA0KPiBpbnRlbF9jcnRjX3N0YXRlICpjcnRjX3N0YXRlKTsNCj4g
wqB1OCBfaW50ZWxfbW9kZXNldF9wcmltYXJ5X3BpcGVzKGNvbnN0IHN0cnVjdCBpbnRlbF9jcnRj
X3N0YXRlDQo+ICpjcnRjX3N0YXRlKTsNCj4gwqB1OCBfaW50ZWxfbW9kZXNldF9zZWNvbmRhcnlf
cGlwZXMoY29uc3Qgc3RydWN0IGludGVsX2NydGNfc3RhdGUNCj4gKmNydGNfc3RhdGUpOw0KPiDC
oHN0cnVjdCBpbnRlbF9jcnRjICppbnRlbF9wcmltYXJ5X2NydGMoY29uc3Qgc3RydWN0IGludGVs
X2NydGNfc3RhdGUNCj4gKmNydGNfc3RhdGUpOw0KPiAraW50IGludGVsX2pvaW5lcl9hZGRfY3J0
Y3Moc3RydWN0IGludGVsX2F0b21pY19zdGF0ZSAqc3RhdGUsIHU4DQo+IGpvaW5lcl9waXBlcyk7
DQo+IMKgYm9vbCBpbnRlbF9jcnRjX2dldF9waXBlX2NvbmZpZyhzdHJ1Y3QgaW50ZWxfY3J0Y19z
dGF0ZQ0KPiAqY3J0Y19zdGF0ZSk7DQo+IMKgYm9vbCBpbnRlbF9waXBlX2NvbmZpZ19jb21wYXJl
KGNvbnN0IHN0cnVjdCBpbnRlbF9jcnRjX3N0YXRlDQo+ICpjdXJyZW50X2NvbmZpZywNCj4gwqAJ
CQnCoMKgwqDCoMKgwqAgY29uc3Qgc3RydWN0IGludGVsX2NydGNfc3RhdGUNCj4gKnBpcGVfY29u
ZmlnLA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9za2xfd2F0
ZXJtYXJrLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L3NrbF93YXRlcm1hcmsu
Yw0KPiBpbmRleCA0MzUxZjQ2MGNjODMuLjMxNjNkNTY1ZWI5YSAxMDA2NDQNCj4gLS0tIGEvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9za2xfd2F0ZXJtYXJrLmMNCj4gKysrIGIvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9za2xfd2F0ZXJtYXJrLmMNCj4gQEAgLTU3Nyw2ICs1Nzcs
MTEgQEAgc2tsX2NydGNfYWxsb2NhdGVfZGRiKHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUNCj4g
KnN0YXRlLCBzdHJ1Y3QgaW50ZWxfY3J0YyAqY3J0YykNCj4gwqAJaWYgKElTX0VSUihjcnRjX3N0
YXRlKSkNCj4gwqAJCXJldHVybiBQVFJfRVJSKGNydGNfc3RhdGUpOw0KPiDCoA0KPiArCS8qIEpv
aW5lZCBwaXBlcyBhcmUgY29tbWl0dGVkIGFzIG9uZSB1bml0ICovDQo+ICsJcmV0ID0gaW50ZWxf
am9pbmVyX2FkZF9jcnRjcyhzdGF0ZSwgY3J0Y19zdGF0ZS0NCj4gPmpvaW5lcl9waXBlcyk7DQo+
ICsJaWYgKHJldCkNCj4gKwkJcmV0dXJuIHJldDsNCj4gKw0KPiDCoAkvKg0KPiDCoAkgKiBVc2Vk
IGZvciBjaGVja2luZyBvdmVybGFwcywgc28gd2UgbmVlZCBhYnNvbHV0ZQ0KPiDCoAkgKiBvZmZz
ZXRzIGluc3RlYWQgb2YgTUJVUyByZWxhdGl2ZSBvZmZzZXRzLg0K
