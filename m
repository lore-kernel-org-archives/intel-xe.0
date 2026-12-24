Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1A6606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 19:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QkLLpIxb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7025010F382;
	Thu, 24 Dec 2026 19:25:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C172010F381
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 19:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798140340; x=1829676340;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=L5mbhGniFfo2tEnvqQhPD7vFcLCVh118GErCA0fzwC8=;
 b=QkLLpIxbU7BtbIozRNN00T19eW6DeTcErfGztRnP5/ngEzzbGLB3WcWy
 L/VqSRR3Y4PML5G+KvXgeUk/6ovnRSR0Dop1E+az4cG5C+a7ab4+PCBKd
 TCK/i2nNctjWGFHkAei4U4MfHbSrruomx5kiC081pMNtPEF7EGInoROLo
 Z83nXIMtWwjuDTAqQNjaJv7EVbjif/SxIwU/fnE6DhS9tAqbumCdR1m0Z
 aigYVl4JHrccXQjMAizSd26WTqhcwEniVj1b27pqA4oucI7TOoczRKMWA
 UjjZfEdJFAjMa08bFSmGVGzs+152Hg/A0IApa08BRfWlSpOrUn4bM8H7n A==;
X-CSE-ConnectionGUID: JMedmeIiTaG7cRLKUpRxMg==
X-CSE-MsgGUID: j5i6K++gSS6zgzyVg+417Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="256648"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="256648"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:25:40 -0800
X-CSE-ConnectionGUID: KPpc/UeIT5i+NKRiqmg1tg==
X-CSE-MsgGUID: mc7hbRQgQTKLUKoISV8hYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="16752963"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:25:40 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:25:40 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 11:25:40 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.8) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:25:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=djzkXjLdDJ3fpWcF4miLM/rSDpYsQ4n5xLIt2K8p02vo1gGN/afLfEirR6Y3Ai6p5Ad/Y4EN0gaZUZqAfYdFbQhCZ2LLimc3IQ645nEOSvbJ7RW7IPwcXXIlla58v4hq9ETsmv6j/PwVs4eD4L7Z+Hgltc1ooHnrTTWCAqCvjqcHI7YS8Hg4zyg+sJHbizlTDT+TEtXSQETYXmH9cg3nY/yDn0dN46bzAhoakb8hbc2hFuUdUfX4Ja98WttTHx7YrmnJZsltIEVwDPsXYVYscRN/QE6vcD+pRu3zsRbrKpr6zOwv46fxyNlHkCn/v6ElJfP77n1nFaHHO7EPZWgSIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L5mbhGniFfo2tEnvqQhPD7vFcLCVh118GErCA0fzwC8=;
 b=L5OIn+6Wqljb0pTdDjeEIQbMINp7QE0oNUVrHqC5OyIY1D1LgiFMHsBxyA/gjNIPcU8uytxJI+GrVkzXn3m+6Q/sKUZdGgSglVCrornCos6Y+SmtajMbuQPGElmrCGZLFQnAQsgAV8Slv+peDJmaUfZNjSF0IU5TcX7+UpgacVdMwIYdwMi3nEQLY22eqKZy0Vexo74o84us/PSUXnYNmRzX6hyj84t3LPFTb/+D31a8eIOPDurG+EkEzSySkdCjDpZ45OT7R1yVNmH8RjWaJcl3yG7QcLP3WWpszjbG1BrOvmtYpge7BMTk3uVzLhi2KTsENegRvU1KwP8rYu8Y2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by CH3PR11MB7914.namprd11.prod.outlook.com (2603:10b6:610:12c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:25:38 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:25:37 +0000
From: "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: "Filipchuk, Julia" <julia.filipchuk@intel.com>
Subject: Re: [PATCH v5 5/7] drm/xe/uc: Drop gsc uc name from definition table
Thread-Topic: [PATCH v5 5/7] drm/xe/uc: Drop gsc uc name from definition table
Thread-Index: AQHdkzHxntypDL+RuUqysyVq8jnxd7dskrYA
Date: Thu, 24 Dec 2026 19:25:37 +0000
Message-ID: <e24dbe4bf5349a29ccf152a9e3bbe00c02ba92a9.camel@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
 <20261223230344.241619-14-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261223230344.241619-14-daniele.ceraolospurio@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|CH3PR11MB7914:EE_
x-ms-office365-filtering-correlation-id: e673f9a2-7d49-4363-6abf-08df61f3b0aa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|261223233116899003|376014|366016|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261102123227099003|38070700021|56012099006|4143699003|11063799006|261021121427099003|10067099003|261009223027099003|18002099003|22082099003;
x-microsoft-antispam-message-info: evXdf5udh0qHfooIfYZ3gKUSwcjhGZvdtyRaFeFesxCUa5SgJtB/siYLjWXE+bBSPbWKJK+NmTu2ONV+klHyrK/TE8AxGKl2oVcnXQGoVEAy/KfxaEG+3ltAWrna+jEkV/f+ptncrH1HfQq0oLeAajpy4JayaKZlWNIoHQSjyMYrKHPfqOaga/Z6TrMckTfaBji9DSRBckXqAG28kUI9TiF68KShoW3+xfPYydVbiBh2AA1NxvbpGwda++/VD8LIKy5QjABGNcSoO9ubZ1aXKjaZnmmq1i7RK5mbctEgEeA2K9mHvGFUjhUgx/Hm6X36GsGSE1dWhMZJjnmWwrs2C0Mlh0CTJeXuH+2FyoZi1C91R19vIOV3ImgCqgVRnKfYQc05mXy7kT/hvRoExR28muXrpFrFOZ2C3+uIfDUrSPRaCpCoRfR/rpfgJD6KsnvkcU0GoAEThXgt1q3dVuAL2acTcE1g0Tv0UF4CGUGG694fbO0EIG/xtiUTFogzqQj97M7Va3xFq7UJs2NHTStIEW/K+g7HRWHEsVNxwIWpx9woyc8OMCiomz8SC2h5B5NGtgJSCrCZWSAOUbaa6EWC+YobYp8xvjzPpv51HH7kQVMkaYKQZiNomwQ8vTrEo4XDnd3rN52hV6HHWAuBxyRIX7TBsyhqK5dW51LSbHI5e8vp3CrSf+hwBoMLYOQYaMobTRAUf8WwZ1GHPekhD0ZPZAp773ljh9War/mx7uz+3RQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LVWPR11MB9883.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(261223233116899003)(376014)(366016)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102123227099003)(38070700021)(56012099006)(4143699003)(11063799006)(261021121427099003)(10067099003)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dmFSRXJzVWo1ak04NmlHaCs3enJ2OXRieVNaY3RIT2l5TEhmYy8zR0ZFeFpt?=
 =?utf-8?B?Y3N4ZUZnQis4MWwrNDlwTUJkVU1Ec2lBZXBLQWw2TlF4UDYrOUNmODZyMFNW?=
 =?utf-8?B?ZFRZS21WVk9LWTFBbjVmd09qSE82M1AvVDZwSnFUT25nSGxWbWRVd09IQmZh?=
 =?utf-8?B?cHd1VDNIMXI1Tk5FalNVeEVMNDcwTUhmb1I5Yzd6TGwzZG5TTlF0Z24xVXdS?=
 =?utf-8?B?YUk0djgrN2tkT0kwSHhhODFEZXRjcUNZZ1FEZWg1SDVoMjJCZElWT213WUl3?=
 =?utf-8?B?S3pOeDBIOVVLd05kNXFzZk9wSFR0d1p3MnNzcnl6OFhIUkZTamJ0YnNwaGhp?=
 =?utf-8?B?UUxxdzdMTHNIY3dIUlpFU0hmQTRRWS85cVRkS2V4TmwrZjJpZDZmTUJENWEy?=
 =?utf-8?B?S0Z1RlBROTBKVnJLeXVFQjhxZmxtN29NQnBuUGlTYWVlbjVjYnhTKzVyaGl1?=
 =?utf-8?B?di9iYmd4S01tWDRNdGxIMVZvM01Gc05oVWZoYWpPelNvbUZqTFR1WEhPQ2ZD?=
 =?utf-8?B?UmpNK1lTRWp3YTIydWJiaDVYdVR1NjZEbEdlbEdsQjlYbElmMWpiMCt2WWg5?=
 =?utf-8?B?VUhCRm5pVnJrSTYyUlg5R1k1SSsxdXdEWlYzWjJJODBxVlY3YXU2emJWZkpD?=
 =?utf-8?B?dG52b0d4Yy9taU0rYmlTTkthTzNHNlFjN2Fub1lFQVpHQTFVUEVtazJWb0hk?=
 =?utf-8?B?Qi9oVWdWbHViOUw0OW9id1MraFJEM01Mb1VnY1dKaFllUHFqc3doeGFyOUM3?=
 =?utf-8?B?NWl5YTc1YTVxaytTSGVnbFA0aUFrN216cmszWU52UnowWDI0WXFqYmtiN1VQ?=
 =?utf-8?B?eFhJVFdad2N4SGpORU44WkczRnJGcnEyNW1XUEhZS3FOUktMMFZLZ2xQQjZt?=
 =?utf-8?B?WmhpM1psMzUrU2VwLy9FeGwxd1ZyajVDOFZuamxZQmYzV1VmQjdnUGN1OThi?=
 =?utf-8?B?NUtPQmRDbFVoZGZMYU9vcnM1Q3dUYmkvRkRlMmdzbm1yYnlSdHREUmtJSEhu?=
 =?utf-8?B?RDZ5UzM1UWxwMXo4OWUrallGSlRybkRvMmxXWFM0MlR2YnRHSmdQaGlFZUdL?=
 =?utf-8?B?RjdmR0sxUVV4WE9PVlZUWE85Uk0zWDFjdXVia00rZXJyWVY2eFg4UWRqZEky?=
 =?utf-8?B?bFRMMHkyNXExTU9RNm5zRzJxa1Z6OVNFSmZETmNRRVNhaCtKQjVESWR1Y28x?=
 =?utf-8?B?VElPU0lQV2lkaWF6bkxPRmJGaXFJWW0vSy9wK2kwMmFRMzlqSWg1bHk1MlFI?=
 =?utf-8?B?b2k4c2hmZGRvNmM5Ly9JcGsvQkQ5T0ZMOTZXMU13Z3lDcDlrdU9rZTcyeW9X?=
 =?utf-8?B?QXlzTTh6MjlGRDRwaG5MWlVrTzExY3RTRGxYdDVLaFZHSnBvYnZLTHBkZFhq?=
 =?utf-8?B?bi9ReHVPYmt5N0hyWVJPWkpIRlBwN1JRYkVIcGhKN3dudks0ZFIzakRTOWZo?=
 =?utf-8?B?b1dNbUEvZXZ5a1NMa1QwTE1XcU9PZ2pZeVlpQmlpQWZURGNZOEZyb2t4cjZS?=
 =?utf-8?B?UVk0YmpEc2xweHVWRkZnRnQxcC9PUFpPMmRuSk1NdDNISk9ZbDRVdFpYa0Ew?=
 =?utf-8?B?d3BaZ2w5MjB3TmRJSVJycW1zY3B5VmE3dzBCS0JrbXVkZ254NzI3dWZDUUs1?=
 =?utf-8?B?OCtGUlFSQTJIUXkzczFyRkQ0bk4zeVp4M1RkT0Ntb1VIT1ZyYVZxeC9DWUJu?=
 =?utf-8?B?b2FoUlMxZFFDdm9PYkYxelg3aGNxWVdKbDAyYk5kcUtJZ1doSjV3YTVJdG12?=
 =?utf-8?B?am5QWWR3VERKOHJ0SlhWQUJJNWFVUEkycFBzNFRjNFRkc2tkdHQ1NXVsSytT?=
 =?utf-8?B?ZFpZWXhJaE9PSkdBclkvTldBTFBrQm9uOVMxYk80Rk9PMndKRDNRYlRDcCtW?=
 =?utf-8?B?bmxrWnV1dmZnVEN0VnUrbXJQNUxKZEJMOXZwS3k5Y3JoRnpPMFhRR0J6a1F2?=
 =?utf-8?B?RGFURWtVQWVZUitjMVN4Y1poQWNueVBxQkJHYlJtaDZOc3djdXI0OXR5SW9N?=
 =?utf-8?B?dWJ3N1FSMVFTSzBaZ2xZbWZ3K3BKTUxQQmt5VFFIcmZCUGI4OHVBYVlSOTV3?=
 =?utf-8?B?OXpwTjEzaGxMbDhmRjBhWC84enVHSGNKeEtPTERPQnI3UzY3dVVXUHh0dERj?=
 =?utf-8?B?ZUxqdGovZ294bFluNTZBVmQ1N3RaM2UzM2x6WUtmRDFMcmtkemV2NEtTTGZ6?=
 =?utf-8?B?ekFxRDdyZzBsSW93QU9uN1k2aGVPS3NoV1RrNmllY09XYzczUTBiWUNGRVc2?=
 =?utf-8?B?MHlYcVVzR3JLZDNZOGxzeTlsVWVIQnNlNVQxb0EwTDBTUDdQT3RXbUE0SG9s?=
 =?utf-8?B?RlZ6N2VDQlpHVkRUSU96dTBhOTY3WHZGVGRjTHZ0VEdyN1hGT0VUbmJNN1JG?=
 =?utf-8?Q?2HSPZ8xXqawPW3YRGCwjbRscNaE61Nq3qj9Q7?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <98E627331BE00240BDBB6AE393FF1F96@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Q6DrXIXVALVNIYUM295vaX0ST2av31Muw+gWeoc4mxt8sqacOhgRpM+UPfSIFc5Hz69JqiF5jraEMBJzz/Q/8w+R2z6fTszlpoQDt2pwxAruPmjMcZV5bQRD903/6DwUNlmTKUOatvXsjs5GIAvRazpUbUVARzbeTj45jCGSgRHhQHmZzBBV9adJztcRGhTzWcNQQG5kHjttEp4VbfidM2kw3qIfFyOM1ctigyuPTRw6hhLKYCkPwCf4y5Cr0SNy/pc+X1hAwQpTKcjeyqRUMI0AilLjQb9gT4txIIJ/2fEQAIb8/TJPPogdBhGiorhsuKlNTrc9zypqUpFKcr4bMw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e673f9a2-7d49-4363-6abf-08df61f3b0aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:25:37.8384 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vaGDm3hjsA9kYBDgUFA90jM6/rczvpszSLqmfYRgReC3q/YzA9oTLF4Jk/N+9El8heoK6WaXRiGWMGoeXBmWwWWtFe0VMhrAOdmkWufjDkLnQHNzAbyOW4S6CQvjAGM/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7914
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTIzIGF0IDIzOjAzICswMDAwLCBEYW5pZWxlIENlcmFvbG8gU3B1cmlv
IHdyb3RlOg0KPiBUaGUgR1NDIHVzZXMgY3VzdG9tIG1hY3JvcyB0byBnZW5lcmF0ZSB0aGUgRlcg
bmFtZSBhbmQgcGF0aCwgc28gd2UgY2FuDQo+IGp1c3QgZW1iZWQgdGhlICJnc2MiIG5hbWUgaW4g
dGhlcmUgaW5zdGVhZCBvZiBwYXNzaW5nIGl0IGFzIGEgcGFyYW1ldGVyLg0KPiBUaGUgYWltIGlz
IHRvIHNob3J0ZW4gdGhlIGxpbmUgYSBsaXR0bGUgYml0LCBzbyBpdCBzdGF5cyBiZWxvdyAxMDAN
Cj4gY2hhcmFjdGVyIHdoZW4gYSBmb2xsb3cgdXAgcGF0Y2ggaW5jcmVhc2VzIGl0cyBsZW5ndGgu
DQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWxlIENlcmFvbG8gU3B1cmlvIDxkYW5pZWxlLmNl
cmFvbG9zcHVyaW9AaW50ZWwuY29tPg0KPiBDYzogQWxhbiBQcmV2aW4gPGFsYW4ucHJldmluLnRl
cmVzLmFsZXhpc0BpbnRlbC5jb20+DQo+IENjOiBKdWxpYSBGaWxpcGNodWsgPGp1bGlhLmZpbGlw
Y2h1a0BpbnRlbC5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9ncHUvZHJtL3hlL3hlX3VjX2Z3LmMg
fCAxOCArKysrKysrKystLS0tLS0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMo
KyksIDkgZGVsZXRpb25zKC0pDQo+IA0KDQphbGFuOnNuaXANCmFsYW46c2ltcGxlIGVub3VnaC4N
Cg0KUmV2aWV3ZWQtYnk6IEFsYW4gUHJldmluIDxhbGFuLnByZXZpbi50ZXJlcy5hbGV4aXNAaW50
ZWwuY29tPg0K
