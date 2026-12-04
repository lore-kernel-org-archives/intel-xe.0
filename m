Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A51B606A33A
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 17:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eejJg4bI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED5D210E708;
	Fri,  4 Dec 2026 17:44:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CDF21130DB
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 17:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796406245; x=1827942245;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=h71YqBivx+Kh+5J07AKorMddiFEUj9qrrdnIEgjefno=;
 b=eejJg4bIACfnxdJcUsNprt03LiJxmPGwYaiv1TXdVqdod3Ub185a3QAJ
 EvjjWAyYIEjZccEPmemkvuk/YUDhySlmWoMKh0+F+HqAFy4SN0Hj4u43Z
 xVV7xoDjnwj7PCmhD1xdivco36ODOnMOxcggsldPs6BmYkB98M+D8Gy0y
 bXTVClL7MLMZnQT+4kZ5NdLj4+qWOUg7V7TiiHX2yutmtOompd1q+nO+4
 sXK2zXPldRZdLZBV+5M256ItzoCH+RYU0qi6gJPmN7Cbe27hl0ZLRK0L7
 oWI7HGcFH+mlHVIvcJ5wPrWrVJwKTkvxPD0rvprgQIQhm4GFgLlPX24iV Q==;
X-CSE-ConnectionGUID: JJdi+Mn6RuWpxBQVWWSSWA==
X-CSE-MsgGUID: bIoNfe1aQrOfF83azBVVOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5413503"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5413503"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:44:04 -0800
X-CSE-ConnectionGUID: 0H/sTmCXQK2WcMySA33oEw==
X-CSE-MsgGUID: QhnN6jLWRBCQvGgxlffYpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14540436"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:44:04 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:44:03 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 09:44:03 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.56) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:44:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k5AHOOJvOXKdt8GXket4nGUcpwzfndlwunZxtCCQyJab+BZBA8ozR0wC+xAx9DZLU2S4Q++tZCaDYUrDFs7JENdArxfML89A+hGWP4tBXee5dk3RZkCXMt2q8a0VMHRwoJQZoKl2C3kZf9ysuo8+HEZUlmD7BjT9TMtPZUETPOH+hHVXWayc5gb2FOkQFNW/RdLEFELM1fLobugPbwPd1BWkWu4UnDJWjtKjLaFdBXP7xbtUkrJkY8dQzdi2Y6G1cvynra2E/mTkTyauKqmoKJ0EuDEcm9XJj0Vx/GQH6ddv/gks206kTKO5nVs7lpYnLUCk/um/pGNZF3yRR97UYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h71YqBivx+Kh+5J07AKorMddiFEUj9qrrdnIEgjefno=;
 b=Mnp+epqWmjtveGM6eaTAQD8sNxHgWViEExVBytyy4sFiR+IdLJiQfFjY5z7me3H6o2VG2mAh6JS4l35OYaYiaGwtVhF+Zi+pyoUrmScIS7Es+88+zZGN480RvNQTOOybMJUncqxZs6WbV0C6Mb10D+ofdusEi7kKcmf78dKJ4io9QmcP0wFTIg7oJVyQEsas1/WJr/PSfP7j31J0X6HWZnP+wSt9jA7/19QvivYvHmokZphbIsBL+Krun3oWdLnP27k2wU8ElzQebDWeNBJ4xhGjexEFhzlUvY7vCRcCK5C5PuwpWtZSlBb3KDWMQp60X6xlcLFZKS6zwt5YHAtlvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SA3PR11MB754728.namprd11.prod.outlook.com
 (2603:10b6:806:595::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:44:02 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:44:01 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Vivi, 
 Rodrigo" <rodrigo.vivi@intel.com>, "Atwood, Matthew S"
 <matthew.s.atwood@intel.com>
Subject: Re: [PATCH] drm/xe/nvlp: add new PCI ID
Thread-Topic: [PATCH] drm/xe/nvlp: add new PCI ID
Thread-Index: AQHdhBU2fUTQdBYwWEmeSvsw23dBG7dNJewA
Date: Fri, 4 Dec 2026 17:44:01 +0000
Message-ID: <6385809f7d8b6068b15800d91d421f4f58f8bbfd.camel@intel.com>
References: <20261204172956.107200-1-matthew.s.atwood@intel.com>
In-Reply-To: <20261204172956.107200-1-matthew.s.atwood@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SA3PR11MB754728:EE_
x-ms-office365-filtering-correlation-id: d6a10b71-20bb-4a90-fc3c-08df522e2eee
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|56012099006|10067099003|261102123227099003|261021121427099003|261021135927099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: qOBNGeAZjpf/uYW96NKt1RXuizlBU2XyJ+c0ahMBu7y2XWqW4FDxmLjwdWxIJZ9p4t25H90zL0/at+qQdbiP1qMoOSAoQZERO6PyRw/vCFLMD17BrKgMRXU04xQ7hPDbYeFnD+grYuyzJJR9P8pxs3bgzeM4+qwUhnSFeZvKmZEAFXrdtN6G54nJagng1dZ0zIkq+siMELi7Puid/IylWIEbRFuvmLLfJikRZNjSdB+tXrbtWz++NbHmJZTDC67Mauyq3rHx9fIIZjNB5YFH+dWXAI4NANqoboKAYVijVOtNrHcsB3VS3itV6i/ONEwUk41xHYtHOU6CgV3HU/i7DjwGw1xLS/lj05NoE/hsqcRWUX4Wn92gOvwIeNg+oLv3u06fcSL8ohKRt1Iw/xPz9yw49p/DvmNa8p6qWfHygOvbvBsZ1l+gbA3T/iXOB1gSrKS/KEwGAfesS/rM6sHgpKHSApnq/bAaw1N0iHzTUIB8Xx7LfSqzqLP6Og/f5iYoNelmsIqvRYxUre1XhDc6HKVSvaEqGGkQBF4Tmo/tvpRhvw92zbgzKDCu+OXYtFJtC2w/6MjX+FFkAthv+TZP3EnN0IoQECWueot4SpDIsojWhzlbQMawigJDxfT2uQcpx6GgC+qL38ZAKptdFyuYuC03qWuuZFNqAqrpMDeOMrE+sVmnTKtWjMXXP8LTfxmdR4uOQhzzolZNVRCyjboR/Zmg6uRDeMVGQghP1dMW4A8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021135927099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aytSM1VRTkhQMEYzaUd6ZjJyeldOWng0L2tKYXlVdGM3MkJ2S2FxNGsrZnZX?=
 =?utf-8?B?Wm1iems0WGd0eEJTT3ZUSU15Q1hMUFRkb1FhaTlPbVhENTdNcXdIS29hZzlC?=
 =?utf-8?B?a2NVMXNJRkhSTFkyUHBUcjZ4ejQ5dksvSlpneW0xSzI5YjJmc0JxOXFvVEpU?=
 =?utf-8?B?Zm95a3Z0dHhlSXNCcDR0ZDYyOW1OZWZqYy80WGpWVnFJZ0NzTGF2Yk03T3BD?=
 =?utf-8?B?YlJ5NWdDVEZnYVpzZDRNdXBuRTJQQlhoS1NhTHpGZkc3ZGpCSXJpeHNMZk1l?=
 =?utf-8?B?OVBtMUhaZnY2K0l5OU16Lzk5alpLYzhWcjR0V053V25tVHZwOVZQSUdybU54?=
 =?utf-8?B?OU0wMFhLT3hlY0pHbVlnVmFuWExLdHB2UjgvMFNYSWNnYTA3eFZLOW1iZkpI?=
 =?utf-8?B?bFVydVFjUU1XbHBKVldORG1DdHlWVlYxUGZGSWdxbXVaUUFMM0w0bGs4L2ww?=
 =?utf-8?B?V2MyYlFUMjlWd2t0K0dIVDIzNlB5aWhLeTdLMzdmSFA1QmJTaG1UeFA2TGh2?=
 =?utf-8?B?SUpoZ2V1Y3lTVlo2d3czbmkwRyswNmkrUW1QanFvVUlGL0V6VUVReHpTb3Ar?=
 =?utf-8?B?Ykk4YXRheUE1VjJaNndZa1FiMk0rdTRTTFVhYW5DMllzejQ4RUNmOG5iVTcv?=
 =?utf-8?B?aXRkUE5reUd3ZlNFUHNqNkhZWUJJTXFSQU5DL1NyWUNUVFE2WWZuZW1CNktS?=
 =?utf-8?B?dno0U01UVHQxUkNxRnJWWHovam53a1IvdHBqVjVwbTQxdG5nUWhTeU1NZHBt?=
 =?utf-8?B?N3dIVmlmOFROZ2FLKy90L1NWOC9YbkVTdkltcjNGYXlSNGcxQmZQdDAvMkFh?=
 =?utf-8?B?dU1xOUdmSmwvTFp1bkM4dEtBdUhoTy9OTWZJVVFRa3BFL2s2dXNmckIrSTB4?=
 =?utf-8?B?eUc4Y2lXdTZhR0NSNktsV2UyM09aQVVFLzVJenFiSHZHbEtINmpHMmlBRWh6?=
 =?utf-8?B?WW5LRUhwbkhCSnNKRmRQM1A3N1l2elhaOUtOQkVXM3BSYUpNeHh6cERWQklp?=
 =?utf-8?B?WFVDMU9aeHNJMkg0S1JkaGpsdTBoblNRSkZnbjJuVmUraVp2alhic3lZT0xU?=
 =?utf-8?B?UExWOEZwSkIzeDQyYUV2UTlhUndHR1hpUFN6cFlBMEtOS2M2ZFk1R1dDUXJN?=
 =?utf-8?B?UUZXeGwvRFJ0dmtWckQzYzM0RTdLTUdoYXJQYjN3a0UvZEpwMTJFdGtYNmYw?=
 =?utf-8?B?MklMREdndDhST3RYdnVVT21BZU5XbW5qem44aU0zbENrMXVjbG52bDJRTUts?=
 =?utf-8?B?NDV6Sm4wdE00K2pvYkFDbG1kbEhLUjhTMiszaEJLZ1JNRlBQQzhLY3AxV2FE?=
 =?utf-8?B?R0tJMTVKd1BES2o1eE9HbDd5ZUpaZGgyZnZwSkYzWVB3ZGtBNWxoVzA1RDc3?=
 =?utf-8?B?WldVSXBzR1NONVc1WldUK1VxSWdzZ2Y2QjNSYjRtcDRKMlI2THBDell4dlI1?=
 =?utf-8?B?ZHB4RDJBUkRVZWhzY1dLVDlaY0MxbCtvd24wUXV6bzM0cDh6TThqQVYvNUJV?=
 =?utf-8?B?SnIxdzVYR1ArWGZlSEVDRWJMd1U0VzhtTGVRSHBDak5EM0FJSHBXSUhZTHRD?=
 =?utf-8?B?MG5SSXZUZlU5NG80cjJwWmZvZXFtU2FKd0ZVUWtUWUhPNDF3SkljWERsUmdZ?=
 =?utf-8?B?UU9ZUVBkSXYzam1uSWpKTDJUZkNsaGF5TkdaOHZxVnl3Z0YrMWJzcEhwVkJN?=
 =?utf-8?B?aWMrMGVwQzN3aW4zVUhvTFRJRTdnSHI5Y1lic2JONEMvS1FoamlnY0VqY0pP?=
 =?utf-8?B?Ym16ZXhpU2svb3hPZGFTMGZiQU5nTEVMUjNlNE90R3NuRGhtZVZwalNCR1Ba?=
 =?utf-8?B?K0lXZWVTRllrZzY3S2FPVmR4ZUVUdnFzUUs3Q2RCaThhRDF6VlhyZU14T2hG?=
 =?utf-8?B?K1BkeGRDczFNaElJYjRMYVZyaHU4NER1c1paaG5SQ1JqVHBkVXI1SjcyNHFy?=
 =?utf-8?B?M3Mya3Bnd0VpdDh5dzA2dXdDMEh0dTkwVFNOSFRNYWRZTEROSE93bVQ4VnZx?=
 =?utf-8?B?N3NWSGVwajJEMWNBQXZHeWVkM0FYd3dxZWx3RTlQMDBVOVZHck1BeDVsbVpD?=
 =?utf-8?B?YmtWRzdCbEpjWlBXSmVZd1R3Zklzd21ZOGhUOGpDbzZ4RVUxenU4Q01MMld0?=
 =?utf-8?B?ZmZ6V1Rua25VWVVOTU94TGxQMGlyaEVrR21UbzVVc2tQYXh0U0Vlc01BZjdP?=
 =?utf-8?B?c2ovdFR1dDVjT2xzMHNHTTNlN24vSWhtRDZzaXlLUDdTVE1Tem1hZkdDUXdn?=
 =?utf-8?B?dVVyWGo4bFFoaXBGWUVmaHUrRVVaRUZIaVJVSzJ4UVQ4K1duMk5pR2RBSnZP?=
 =?utf-8?B?b3dERXdrZDJ2VC8rZndhbll0YzlvWkhtWVNHUXpSOWZYV1JMN2JJMkdML2w0?=
 =?utf-8?Q?psCPx2wsC1iGkJyk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <21C3CA591BB36247BD77B121EAF41A53@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Sxd6WH/XIa9vsP8fsaFDnfLl+DDoSBpLrPz49KqRbPmG6NM7CDT4Bde6N6OKHegrgX0dz4V7gQsk0gLTF0pbSsjMcUNAhxbI0/ExaDZM3t6aih0hke2exS3LLOQ+MxJvCbJuQEjAaFdVVuQBoG4zVXFe1MvtFZK17UtML+1XEGOq9AnOBIAWGO7DuRMVU8m0kqMXJ17iy+fIRHQu7rw/mpqiI5nEgz73cxx0CS09dIas/oM7iX9ZP2Q/yHOBflmFSJWT2wJHFkRKPTULkrJq1SLjw977RFalvv7BiG2o3fLyVzn1jeu1vMngDYJ+ZdKv47zWLWWNnpjUOhchplDXyw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6a10b71-20bb-4a90-fc3c-08df522e2eee
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:44:01.9047 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KPgYIZIottsnlL1aBOUzGycCbMkSoP2txujGM9sKdtHWm8FtLcSHhfZjdsU/vJ/RFINFsx8Tek52JvV1YnReJXYFtV/WvKkLRnDtTzYx1h4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB754728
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDA5OjI5IC0wODAwLCBNYXR0IEF0d29vZCB3cm90ZToNCj4g
RW5hYmxlIG5ldyBOVkxQIFBDSSBJRC4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IE1hdHQgQXR3b29k
IDxtYXR0aGV3LnMuYXR3b29kQGludGVsLmNvbT4NCg0KTmljZSwgc2hvdWxkIHdlIGluY2x1ZGUg
dGhlIGJzcGVjIElEPw0KDQpSZXZpZXdlZC1ieTogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5zdW1t
ZXJzQGludGVsLmNvbT4NCg0KPiAtLS0NCj4gwqBpbmNsdWRlL2RybS9pbnRlbC9wY2lpZHMuaCB8
IDEgKw0KPiDCoDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQ0KPiANCj4gZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZHJtL2ludGVsL3BjaWlkcy5oIGIvaW5jbHVkZS9kcm0vaW50ZWwvcGNpaWRz
LmgNCj4gaW5kZXggYWIwMmJlZjI2MmYxLi43ZDZiY2JhMDVmOWMgMTAwNjQ0DQo+IC0tLSBhL2lu
Y2x1ZGUvZHJtL2ludGVsL3BjaWlkcy5oDQo+ICsrKyBiL2luY2x1ZGUvZHJtL2ludGVsL3BjaWlk
cy5oDQo+IEBAIC05MTQsNiArOTE0LDcgQEANCj4gwqANCj4gwqAvKiBOVkwtUCAqLw0KPiDCoCNk
ZWZpbmUgSU5URUxfTlZMUF9JRFMoTUFDUk9fXywgLi4uKSBcDQo+ICvCoMKgwqDCoMKgwqDCoE1B
Q1JPX18oMHhENzRGLCAjIyBfX1ZBX0FSR1NfXyksIFwNCj4gwqDCoMKgwqDCoMKgwqDCoE1BQ1JP
X18oMHhENzUwLCAjIyBfX1ZBX0FSR1NfXyksIFwNCj4gwqDCoMKgwqDCoMKgwqDCoE1BQ1JPX18o
MHhENzUxLCAjIyBfX1ZBX0FSR1NfXyksIFwNCj4gwqDCoMKgwqDCoMKgwqDCoE1BQ1JPX18oMHhE
NzUyLCAjIyBfX1ZBX0FSR1NfXyksIFwNCg0K
