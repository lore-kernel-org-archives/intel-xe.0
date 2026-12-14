Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19461606A32C
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 13:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k9crAwlA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB98010F5B9;
	Mon, 14 Dec 2026 13:15:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4594F10F5C2;
 Mon, 14 Dec 2026 13:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797254120; x=1828790120;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=LnuMU7F3z/SdIPIU10/USQDaI4f1d5guLF6u9lMkJOQ=;
 b=k9crAwlAXwS1VzLN+3FjCm689g7pIKJx45EAwtH6bZFd8PiRqQttXEZO
 ikuAwcKdhZRMWBAPsCHOy9i4urNYZtytzz4oKfWTLWRR5iSoHFA20EppH
 NKkMiDX00zyjqLhyJa6DiEZfJGklXtwr6I1OZch3x/usQeSa6wgSWhELr
 G5zqo9DJYfnNBGkDZ7H2XCRZLgFEVyp3bZH8djIGhTyazV5l/8GHrqOIP
 UdVaKWec10heChotOEYqmSaVLX9tyYOSGyo9QbLK0oblpzL1Gmw8qDfpN
 9PQMSA42YXy/7oepotopcP7PEGdWIV/u8Esnfvz8kOhTdTOrAnzCQys0C A==;
X-CSE-ConnectionGUID: DhwWKrzlSYO2yUcirNt8XQ==
X-CSE-MsgGUID: Xr0/ZqtWRBKJ98Z77h4rtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6348147"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6348147"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:15:16 -0800
X-CSE-ConnectionGUID: B/A3qOWATgafnlX/Vn6+kg==
X-CSE-MsgGUID: cOmAIkJkRiu+AlkvEu2h2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16661673"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:15:14 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:15:14 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 05:15:14 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.58)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:15:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vJRZY4L1FYbfEXtHqh1lGNedU1wohYWcp9GoaCTOTTUI/eAwPu02fNcH22HIyH/nvblLo2D978J9YLGGZjUeym/etcdcbptl3uz+GqZ8MQg3ls7MP8b5QHpq5qHLVMyNSWPGpUoGvCrPSQTd46o1cwGeOyy13GcluP1N6s0XE+JggkJs3eJqjFI48+dLhrUplKR9DeG9T9kAU+R4X7RpLx9DOdbTdKtGkirG0mGbGLGBy3IdjqBr3U/BZM5+IyXJ92In11D+eLzb64PKmgB8f1pOuVbwDr2EomjGPssoJCVORnLTrWU6O/EiCas+2vmfmuZaoXcUzlYL62YQVYJP6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LnuMU7F3z/SdIPIU10/USQDaI4f1d5guLF6u9lMkJOQ=;
 b=rw6BW64+tQru/6kQ8DwLdJfHkENUdE3MI5wVS7Fs37jT4rlPcfrrkC/aih1UP872iBnP/D7SwyXsD0N+lmAEPuNWwA9PTCqGJiBzrxMJ61Qk8uHXPEEIuFam6iOBE3AfEEWql0bub9zmKzQ/BODY8TLXWsvpaCcGl6Af4QtIwETKWWLnjQZkBPFM0+geRIFz3E7pg7km0nEyJ4FFtHVwhho5SsHWkTzHPVNSDGr3qAG1c3xmkEaxnI5N5vHLWjKbpqjnIuZOO37Rjp8M64tMJexTtAYQcw0+gKiM2iCd5+OJWoPFzlVZ7V5w1kQBEk4JsUo+EsVfJxkE5Y3/A0sVqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 PH7PR11MB8598.namprd11.prod.outlook.com (2603:10b6:510:2fd::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 13:15:10 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 13:15:10 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "qianywu@gmail.com" <qianywu@gmail.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "jani.nikula@linux.intel.com"
 <jani.nikula@linux.intel.com>, "Coelho, Luciano" <luciano.coelho@intel.com>
Subject: Re: [PATCH] drm/i915/wa: Fix logical operator for Wa_16025596647
Thread-Topic: [PATCH] drm/i915/wa: Fix logical operator for Wa_16025596647
Thread-Index: AQHdixVjg0pxZZfACk6U25Gw6qnlibdcfaWAgAAGeAA=
Date: Mon, 14 Dec 2026 13:15:10 +0000
Message-ID: <fcdd1a0300b7a305934976dae9f173f106ad8248.camel@intel.com>
References: <CAFJmquDxDvGjjvcFbq=pqECqqYcGD-GyPchmXETBVwL5MAoCLg@mail.gmail.com>
 <1055b8d5e0c6c497bf113f19eaff94ceb4dc567a.camel@intel.com>
In-Reply-To: <1055b8d5e0c6c497bf113f19eaff94ceb4dc567a.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|PH7PR11MB8598:EE_
x-ms-office365-filtering-correlation-id: 7ba94c6d-ba95-4072-8dad-08df59e447d5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|11063799006|5023799004|56012099006|4143699003;
x-microsoft-antispam-message-info: yiDC1TdkFdCPH1TXdFGThwEUQb9FJwHVkCIJoe748roOI7GyGxi7CdKSbsKFhBOH5xqYsdaai8O8PUuc0O9W5P1FXqNnL7uNfN14vXD0zURhOUNje8hq22RX+zUJT2hywPqRWKzRjs6n2VGnGVW3iQEyrU0zvMBhBYFPWmUq2BGLGrYyhM/rGHLoIRw50J6KGw51EFIqQav+ozNCJFRPwaVge8Z5qyg24F9D8Xo8NjQZnIc/sAvbTZpMR4tjCPwCrheujZjo43lnf/2t/afAr9DUg2ELI4bWsigzgEz5bmBxVaG5OOYzX5+z8/d4UoHCIweOlvCtihd/52xpfpuD2x6DL0byZm4wOgAesEALU2S/liiA6QO9nCM9qN2F3JcgEozi5fJi26yE0H2eW90d/TEsL7QNcVLeNb5vLSQ9/LHbIEZBGhDjzIGD/5MTLu+ViWphiEZ6txBsgzzljS0fDGrStF5UbWPXhbYPssr4U1a0tPJPGszY1eYy9DEVIbWi8qm/Rt08ueZwcC/duLlt2pqqiVa0WqNRyf5wBuNtEF13FgcHA+mO0RKbKGKF0zFOvy9wtYSTL9c9GLpx7jj3O2dcEOoUvcyrKd53Fw6TENfNZN9Y9IZKe06MuyVr91im6SH8R6GB6lIJE/iS8GXkO+ChPj+pJIEQLgZP7lPG6jQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(5023799004)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OFg4TlppU1g1L2tUcEhMTURNMElRVG43OVJVRXhtUWxJZG04a1c5WGhCM3dp?=
 =?utf-8?B?VzVxSXlQZUdHb3g5V0QvcXJ4b2ZOL3ByZmJCVUphOFJZVFdSeEppSXpESW1U?=
 =?utf-8?B?Tk8wNVluc0RMeGJpaC9HWW4vVFd5QUlEQ0h6bytHT3pyYi9kMFo3ZWRlSDYr?=
 =?utf-8?B?SFJHdlVmRGt3S3ZKTnVFekRPcUdTWDd4Tk12VWZMb1lSZWNEZ3k5VEw3VitQ?=
 =?utf-8?B?RDhtMERTbElMa3psU0ZIaG1OVlViVkVscFRDWDVwODhpTExkdFNrMjBGZWty?=
 =?utf-8?B?RlA1NmJpSmdMTHRhNXZkRk1tVHRyeXpjblNFaEFuZWxuRlZqWFNoeEVJZkFO?=
 =?utf-8?B?MmhJTHlHd1laTkxQOHRQbXZQMmcrQ3BVRlc4L01OcVJ4bGxWSFZIVFdiL1Jq?=
 =?utf-8?B?cEtVWkM0THBYNVJneHgra0VWbXlIM01Zd0xJL0tyYnVpTk9JV3RBRkVVUnJZ?=
 =?utf-8?B?M21hYXkwQXBNdkVyTTBST20zQW8rQ2RYTk1lUDFHaFZURmJPcHhia2NXZE5X?=
 =?utf-8?B?SkhkV0h6S3ZWMS9qcmZudFlKenYxUXZxc1MvY24vUDVwcTBrYktoVVVrNnh2?=
 =?utf-8?B?THpza1NQRC91Wk9IelBhUnJsem9yQXp0TDloamkybGN5TGt1ZkpOWXVaWm1K?=
 =?utf-8?B?VEkwMlV4elZnbTZDZ0lwdVB4Vi8zU0R4NnV5WlNaMzl3Z1dSNHRGWCtHUVZL?=
 =?utf-8?B?bGgwY3VKd1R0bjNqcjRsTlZZSEo5SVhJUmNpeXBNK2lpOUYwOUREOGxKY3Nz?=
 =?utf-8?B?MEpLZXIyNHNCZzFNOHBIcDRlc2hVYy9wZTlSbGNicWo4MkY0d2dEOUViU3pH?=
 =?utf-8?B?WVRGZEd3QkN4YmJaaDU1SUpxK2IxSWxSajZVeU00UGxhUUN3SG5IdkVuWGwy?=
 =?utf-8?B?TVhNNXo4Q3p2dmpORW9OQUpWd2NIRmcxRzRZSlp6RCtMSzRhZHltMFkzRTQr?=
 =?utf-8?B?WFB5WmlGOE5jaXpzVE9ydWRleGNBVnk5MVRINnEzSHJ6cnRtdEMvMmJYalNX?=
 =?utf-8?B?RmlUajZvMVVzYVRwY29aMHlUdGhmYy9KR1QxSnNQM201bmk0UngxQ1FxU3p3?=
 =?utf-8?B?YVhGcHhGRWFuYTJSOU9udzlMRDdoTS9DYlRpcWpuSDhsZDE5amJMdXFVMzY0?=
 =?utf-8?B?dXRrRU0xYlFQMWl2NkluUWZjR01jL2cvbTdHNmFMRGJrQ2NYU0JMOU1TTG5i?=
 =?utf-8?B?TnpOb3ArZUZqRUduVGNEY3dQTmkxajIzTyt1Wm1zeUMxWUdsbmxSQmkzZ1BG?=
 =?utf-8?B?VllUMVhVbGtteHRRU2RPYXh0MU5EMWhiWERudGZzVktjZ3pXbkRra2ZqcVJL?=
 =?utf-8?B?cUlVb044a1ZsM1Mvd1dmR1NMV3BCd3hqN296czZRN041RkJINWxtZ0dsb2hO?=
 =?utf-8?B?c2tVV1RaM2tOSEJPenBYQlF3WjN0V2p4L3BFMkRMOUxMaGtUNDdMNWFMQ1dF?=
 =?utf-8?B?WXNWWkpzd0FzZzhDL0R1cjlsN0ZCUjRXenFQV2Z4eHEzNEp0aitmN0dtb1FJ?=
 =?utf-8?B?SkVyYjNuWmFxakhVUjVOV2lEUHZicnJwUnhsSTc3VTFnUWt4b0VSSkN1cnBh?=
 =?utf-8?B?Ly9Qc2hKOUZ4WHpHU1lIUE5PWWxUUDNWU2g3Y3FCRXdPVlJOVThWcHJvUmlN?=
 =?utf-8?B?SWd2WHpGbHhjZ0xyeWFtNWtyWExPR3RCWUZHR3dQL1p0bmwrTlBzaXBnOEda?=
 =?utf-8?B?cEQrZzR6N2NGLzRlRU9QTjV5ZWJVTmtUNmRZRlBBZ2E0ZWtMWFdla2pUMFZS?=
 =?utf-8?B?SXNvWEJFYVhQNDBmN2V2UzVMSjhvUHVRMEFkYXYyZE8yeUxOYi9QNUdUYlla?=
 =?utf-8?B?SFczcTB5VzZELzZGaUdiSDZ4Nm50R3IwTXgyTzJpb1hXczFqMHpwaDdNN1ZQ?=
 =?utf-8?B?NmtOb2FYcm4rSlVlWjFVWTFjL3lzMnBlTnJuVGwwTXh4eEorcjByZWhtOWVk?=
 =?utf-8?B?eHlrMzhwb1NKMDBWN0VnSkp0alBhQm9CTzZvdTJsdkZ4ZXRBT0kwRmRCNTl3?=
 =?utf-8?B?TXA4aXplRTc5QU1vUDVnVHpqcjh1U1NORXgvdm9KQzVXY2VnT1hWc283bjlU?=
 =?utf-8?B?QlhjZG9lVmlnMGR6eTZsek5qRTFlZnJ3MUpIdlVGUFBCU0d5NTVKeFlTOE5a?=
 =?utf-8?B?dGJBZTlBdE84MFgrZGtKVjMydTVvZk14Sm1YUk5ycDljUnVKV0g1d0d5YlJS?=
 =?utf-8?B?QXdHbVdnZldjeVZvcDBBK210dGtXMkpHbmhKYzZiVnpyN0NHVm8yK2NsVGxI?=
 =?utf-8?B?SzBQVmVuZHlCOHJMY2k5V1BlU3JxM0dVblNpdDY3ejNFUEp0OEU1M0dlbWxY?=
 =?utf-8?B?cHVCQ2xNc0xjS0hoVmFRaGsvVnVJTzE5S2tTQTZpdVQwM01Xc2EyTTNxaFNW?=
 =?utf-8?Q?Y8hSbLcFw8DwSclE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1CFA3025DF1FB94082EB5119DDB563F9@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Jl6mykIrf06xljiK25EbLOy86cT6P3WqFVNWrOpypjhJjmRhNpKh42UFvR2SE2JQRsxHpUY8T8vVRisQ12UHfXa7oGfILPz3uFTbSCXvX+mOeHjEMeRwBm9FD+OFF1D4JXi+EP4IML46ZUSmgiXNKSSRtrqSAPL5XnstjrUqqt6zjjHSqVw5Sm5tMbV20wuR27gJFgJ+2JOREuypl90A/q3xNP8/wRbAcSSffD9hirAO6PR6SUaV3Jtva5AcDB4JfHPpcUWOS/3iGk0woI7l0n553uNj8Dw9SFxEi0fauHixNuR7dOd4sp6iarTL8EHpCbeO1n8hWltzVbLcItRauA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ba94c6d-ba95-4072-8dad-08df59e447d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 13:15:10.2450 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tzqlkQAP7DuJ+Xm3smNTAn089C/Rmogsqj2ojhEu2Fzk+C67UhchCM0jUto9+pP+bFKjP/SsNZJKoo6ondsg/dCRJ3YTQSkU7oQFi9SnxK0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8598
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDE0OjUxICswMjAwLCBIb2dhbmRlciwgSm91bmkgd3JvdGU6
DQo+IE9uIFN1biwgMjAyNi0xMi0xMyBhdCAwNzoxOSAtMDgwMCwgd3UgcWlhbnlvdSB3cm90ZToN
Cj4gPiBGcm9tOiBRaWFueW91IFd1IDxxaWFueXd1QGdtYWlsLmNvbT4NCj4gPiANCj4gPiBDb21t
aXQgYmJjZjdlZmJkMWI2ICgiZHJtL2k5MTUvZGlzcGxheTogY29udmVydCBXL0FzIGluIGludGVs
X3Bzci5jDQo+ID4gdG8NCj4gPiBuZXcgZnJhbWV3b3JrIikgaW52ZXJ0ZWQgdGhlIG5lZ2F0aXZl
IGd1YXJkOg0KPiA+IA0KPiA+IMKgIGlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSAhPSAyMCAmJg0K
PiA+IMKgwqDCoMKgwqAgIUlTX0RJU1BMQVlfVkVSeDEwMF9TVEVQKGRpc3BsYXksIDMwMDAsIFNU
RVBfQTAsIFNURVBfQjApKQ0KPiA+IMKgwqDCoMKgwqAgcmV0dXJuOw0KPiA+IA0KPiA+IGludG86
DQo+ID4gDQo+ID4gwqAgcmV0dXJuIERJU1BMQVlfVkVSKGRpc3BsYXkpID09IDIwICYmDQo+ID4g
wqDCoMKgwqDCoMKgwqDCoCBJU19ESVNQTEFZX1ZFUngxMDBfU1RFUChkaXNwbGF5LCAzMDAwLCBT
VEVQX0EwLCBTVEVQX0IwKTsNCj4gPiANCj4gPiBCZWNhdXNlIERJU1BMQVlfVkVSKGRpc3BsYXkp
IGNhbm5vdCBzaW11bHRhbmVvdXNseSBiZSAyMCBhbmQgMzAsDQo+ID4gSU5URUxfRElTUExBWV9X
QV8xNjAyNTU5NjY0NyBhbHdheXMgZXZhbHVhdGVzIHRvIGZhbHNlLCBsZWF2aW5nIHRoZQ0KPiA+
IHdvcmthcm91bmQgaGFsZi1hcHBsaWVkIG9uIEx1bmFyIExha2UgYW5kIFBhbnRoZXIgTGFrZSBB
MCAoZS5nLiwNCj4gPiBpbnRlbF9wc3JfZGM1X2RjNl93YV9pbml0KCkgc2tpcHMgSU5JVF9XT1JL
KCkgd2hpbGUgaW5saW5lIGNoZWNrcw0KPiA+IGluDQo+ID4gaW50ZWxfcHNyLmMgc3RpbGwgdXNl
IHx8KS4NCj4gPiANCj4gPiBGaXggdGhlIG9wZXJhdG9yIHRvIHx8Lg0KPiANCj4gVGhhbmsgeW91
IGZvciB0aGlzIHBhdGNoIGFzIHdlbGwuIENvbnRlbnQgbG9va3Mgb2ssIGJ1dCBwbGVhc2UgdHJ5
IHRvDQo+IGdldCBpdCBzZW50IGNvcnJlY3RseS4NCg0KSSBkb24ndCBrbm93IHdoYXQgd2VudCB3
cm9uZyBpbiB5b3VyIHBhdGNoIHNlbmRpbmcsIGJ1dCB0aGlzIG9uZSBpc24ndA0KYXBwbHlpbmcg
ZWl0aGVyLiBQYXRjaCB3b3JrIGlzIHNob3dpbmcNCihodHRwczovL3BhdGNod29yay5mcmVlZGVz
a3RvcC5vcmcvc2VyaWVzLzE4MTM4NS8pOg0KDQpDYW5ub3QgbWVyZ2UgdGhlIGluY29taW5nIGNo
YW5nZTogQ29tbWFuZCAnWydnaXQnLCAnYW0nLCAnLS0NCmVtcHR5PWRyb3AnLCAnL2hvbWUvdWJ1
bnR1L2plbmtpbnMvd29ya3NwYWNlL2tlcm5lbC1kcm0tdGlwLXB3LQ0KaTkxNS93b3Jrc3BhY2Uv
a2VybmVsLnBhdGNoJ10nIHJldHVybmVkIG5vbi16ZXJvIGV4aXQgc3RhdHVzIDEyOC4NCg0KQW5k
IEkgY2FuJ3QgYXBwbHkgdGhpcyBlaXRoZXIuIEknbSB1c3VhbGx5IHVzaW5nICJnaXQgc2VuZC1l
bWFpbCINCm15c2VsZiB0byBzZW5kIHBhdGNoZXMuIE1heWJlIHlvdSBjb3VsZCB0cnkgdGhhdCBv
bmUgYXMgd2VsbD8NCg0KQlIsDQpKb3VuaSBIw7ZnYW5kZXINCg0KPiANCj4gQlIsDQo+IEpvdW5p
IEjDtmdhbmRlcg0KPiANCj4gPiANCj4gPiBGaXhlczogYmJjZjdlZmJkMWI2ICgiZHJtL2k5MTUv
ZGlzcGxheTogY29udmVydCBXL0FzIGluIGludGVsX3Bzci5jDQo+ID4gdG8NCj4gPiBuZXcgZnJh
bWV3b3JrIikNCj4gPiBDYzogTHVjYSBDb2VsaG8gPGx1Y2lhbm8uY29lbGhvQGludGVsLmNvbT4N
Cj4gPiBDYzogSm91bmkgSMO2Z2FuZGVyIDxqb3VuaS5ob2dhbmRlckBpbnRlbC5jb20+DQo+ID4g
Q2M6IEphbmkgTmlrdWxhIDxqYW5pLm5pa3VsYUBsaW51eC5pbnRlbC5jb20+DQo+ID4gQ2M6IFJv
ZHJpZ28gVml2aSA8cm9kcmlnby52aXZpQGludGVsLmNvbT4NCj4gPiBDYzogPHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmc+ICMgdjcuMSsNCj4gPiBTaWduZWQtb2ZmLWJ5OiBRaWFueW91IFd1IDxxaWFu
eXd1QGdtYWlsLmNvbT4NCj4gPiAtLS0NCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3Bs
YXkvaW50ZWxfZGlzcGxheV93YS5jIHwgMiArLQ0KPiA+IMKgMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV93YS5jDQo+ID4gYi9kcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXlfd2EuYw0KPiA+IGluZGV4IGNjMGIyOGQu
LjJiODVkYzEgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9kaXNwbGF5X3dhLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2Rpc3BsYXlfd2EuYw0KPiA+IEBAIC0xMzcsNyArMTM3LDcgQEAgYm9vbCBfX2ludGVs
X2Rpc3BsYXlfd2Eoc3RydWN0IGludGVsX2Rpc3BsYXkNCj4gPiAqZGlzcGxheSwgZW51bSBpbnRl
bF9kaXNwbGF5X3dhIHdhLA0KPiA+IMKgCQkvKiBUaGlzIGlzIGEgR1Qgd29ya2Fyb3VuZC4gKi8N
Cj4gPiDCoAkJcmV0dXJuIGRpc3BsYXktPnBhcmVudC0+d2EgJiYNCj4gPiBkaXNwbGF5LT5wYXJl
bnQtPndhLT53YV8xNjAyMzU4ODM0MChkaXNwbGF5LT5kcm0pOw0KPiA+IMKgCWNhc2UgSU5URUxf
RElTUExBWV9XQV8xNjAyNTU5NjY0NzoNCj4gPiAtCQlyZXR1cm4gRElTUExBWV9WRVIoZGlzcGxh
eSkgPT0gMjAgJiYNCj4gPiArCQlyZXR1cm4gRElTUExBWV9WRVIoZGlzcGxheSkgPT0gMjAgfHwN
Cj4gPiDCoAkJCUlTX0RJU1BMQVlfVkVSeDEwMF9TVEVQKGRpc3BsYXksIDMwMDAsDQo+ID4gwqAJ
CQkJCQlTVEVQX0EwLCBTVEVQX0IwKTsNCj4gPiDCoAljYXNlIElOVEVMX0RJU1BMQVlfV0FfMTYw
MjkwMjQwODg6DQo=
