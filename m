Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EDB606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 03:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U0GHe28k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCCC510E416;
	Thu, 24 Dec 2026 03:15:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C67C10E416;
 Thu, 24 Dec 2026 03:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798082150; x=1829618150;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=+Of1aHCISwDOOMhGCvLpvzHjG/XeiGb7BYMThvWwbWM=;
 b=U0GHe28k0pdiBdvfxNkD5jAAV7KWuW2JJ3iALdGqdmwpVQLq87zoYnB/
 kcftv1JHUPWWpdlFXytBOlor9QLUzud9JTBs4kezAf1pkhwXJrS3lfZQX
 jHMne7kOaB1XIraKYhUsAA53OHmCd3w5qStk+IIquq1S4Dx/T6j/B4xHy
 AnGk36mwuavHbOpduED/ZBxiLFObF29xyIJIqr0siwi5DKGGJ8xfVZcsb
 cp9PQyugzIAHf/GKClOjyen4ewtp9Y0jfrRScnJZeQvWfNQ5Md6rmJE1r
 zFPj01McWxnMVmEnsELzjbPui9U3KBjDYM0IL+Kv/zcV22wOwdYBmJlJs A==;
X-CSE-ConnectionGUID: 1fcaK2pFRzelWPBhdrhuSQ==
X-CSE-MsgGUID: cq/VH0UKQLOwOfChxwRWTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7197912"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7197912"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:15:50 -0800
X-CSE-ConnectionGUID: XzgmrKbIT1mn/K9/uCBaDQ==
X-CSE-MsgGUID: tgS1tXuWRhuIb/8Z2tVbBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19445488"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:15:49 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:15:48 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 19:15:48 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.54) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:15:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=foXkNcqOtRNb/pMJ3VW6SsZDfXd4QkuD7FYrak40/iWSh/omHrvveTOaXiCuSCiBNEeGluOQo1nD8H7dnfVuwkgibv7rRR7FShBIoF+4D+ia/j3dm/coUiMwkHTEoShiOmh9eJYI1RVT/nnGr7imEeFru+q8s4zn+D3TFRabQ612YYYbcped+gYousnNt+ff7twwAsJGY+3CyszkZ2f0IOVvtkQe5My1g8Vf2dHRH6lgn+uYNtGffMOKRu6w3CZWqRsBf6R3w2ev6pnNey5Pq+dNhn+dssX5Kp+/DcdmD6B34t2N8ZSJDSB0AvzgT6bim7k4ne2bNg+JIajLHUAlPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Of1aHCISwDOOMhGCvLpvzHjG/XeiGb7BYMThvWwbWM=;
 b=m/d2WeXbFu1ZQscGogkW1nOWiHJNjmcM/VDY7Pn1f5hc0ayIYqjnZDHHpvN7uEZLDUBIxAUJFO2ZhtqCq4/bdNJ/wOFWnwgeznJI5JwNFXSkefpTKKZpWaquq1UPLrihBKwU0gHAH6CNP4fepJhUoaBH0YIVjvrseB1uBsLplweY4rDGXGyZH8R8IJTlfCvfMDa8uHYjx9AAUcMZyZfJ+gTM4t7Q+UninMsVo6CPAu9yKy7aHSLcZiAtdVnZ+kA/4tqHmWxbk/wLqUehOpYF0T/5ojwajo/vVIfHtv+nC9C84KEX9iNedM30Sq2nKEyYMLancCvzDaUPI8JpWo0+9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SJ2PR11MB8299.namprd11.prod.outlook.com
 (2603:10b6:a03:53f::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 03:15:40 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 03:15:40 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH 4/4] drm/xe/display: Bind the initial FB at the firmware's
 GGTT address
Thread-Topic: [PATCH 4/4] drm/xe/display: Bind the initial FB at the
 firmware's GGTT address
Thread-Index: AQHdksGkTOlRU2BvEk2ECMMg4V9p/7dqYikAgAEhqCA=
Date: Thu, 24 Dec 2026 03:15:40 +0000
Message-ID: <DS4PPFE901A304FF7F73EBE01CDB11763E0E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
 <20261223093947.2381297-5-suraj.kandpal@intel.com>
 <sashiko-outbox-285884@kernel.org>
In-Reply-To: <sashiko-outbox-285884@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SJ2PR11MB8299:EE_
x-ms-office365-filtering-correlation-id: 2972e156-c618-413a-f500-08df616c3048
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261022075727099003|261022113327099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|38070700021|10067099003;
x-microsoft-antispam-message-info: 2WnTzBm00lEMCWWvLj/O48BWPgw5rKwmH9djTGd5t+H/7UbROK/EQBOQ7ilC/u0P5ZjzBjfX/DrAkKPMOmI+C3434zBowjZytrlakjTRbSCjGTVdzP+x6HJdyByol6xjJqN/cq6ePtHZrRsdFxhWHhj6XNe9sJEx+OLR+fqhKSIOgTuPrwRkg+PSbqbe4HiYEYaAkSa9fzG83X1H3KNf/apyk3IKHTl0JLaTAIqodElki+TGOLNHvlH4pxP7/qDiI1L5pIKoi/M4p5BoAew0yQFDS4CKbtdUaPEMMcuCJqqaSCgAR0MUfjO726N7Ca3sVR7gE1hPeTCJWUszcax4KQca0wIicNF4BoGuCCzRtgxw//bSLgR2GInliBqYPYU36MnAXRUVI0Ej5UixG/0wNVazJn9XE94J6v2hY0ZKAXwp8tDBirViV5c2r2qKIzCRtV/2Cu3FbgiCtYdyqF3SdEAEXUpMmE24rB4x+WzZw0eIb12AKGvgzPMz1aHN89bkc8XJipqRPB35FYUyRgRsEnfGlvjsUnEf3rwHdB5jzQdtibgZkJbtDniLqR9RQlMp3d7qLhoXZmQuts27gzoCvmWvc5Ogn1Yo1RfQdYB4Obn5Cxy6UUk/obpRjxH1AKHdzRVpMK9dvRl7jghR+qiz1rfXidO4UCzU0YWbc4dzODo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022075727099003)(261022113327099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ckMvNkp3b2VXL1JPQmhRUmNmMlNPYmVtanZ2dFp3eGlDYWhBQmZMbnNDS21C?=
 =?utf-8?B?VVM4QlMwVlRRV1lnQnF4UDlUMXNNdlFNcWxRWjcwSTNoanhNQWQ1bkVQU0Nq?=
 =?utf-8?B?dE9tMjM4eHlXaStqazFpWnd3MWt2SENrbFpsL1NRdHlVZFUxT0FOMmo1RzJY?=
 =?utf-8?B?Ti95NCtkbWVVa0RXTWFMSWdhM3pmSUlHaUR5amJDTHRJMStENUNqb0tjWFdw?=
 =?utf-8?B?bmZHVkJnRVg2akg1L3ZrYmoyUkdpQ0t1QzdYbXY4cnFLM1RNTVBncWJ0eFdI?=
 =?utf-8?B?eG03UUNEcitjWTV1Wm5EcUVJd25zSHZqaVhwbVozOVAzaGlZdEVHOWdqSkRB?=
 =?utf-8?B?eHM3V1lZWWRZQndSQzNMaWhKSFE5Uzh6UU1zQ2lWQ2dab1dWRUtVQjIxRXJR?=
 =?utf-8?B?VmJuNVRGRmw3SkZGc01iZFhvUXQ3ekFmTHBQd2NZQ0RNSnIxVDlKckF6OEZC?=
 =?utf-8?B?cTdOR2FWa3hnTUFLdlVBdWgzL1A2TmJsVHNqVW9OcmhtRFVyNlp6VUpldjVh?=
 =?utf-8?B?bXowOElDeVJoR0ZxU2Q5dEFZU0NjV0t3SUExREtHK1pwelo1a0hRZnE0UXBi?=
 =?utf-8?B?YStPUmVCOHZlRVJtUThQYks5UXErUlZjQ3REK0pMNXlQMFNReDBqeWpmNlRn?=
 =?utf-8?B?dG4vRTFZTlJweE5VS3c3ak8yMlVXWEVFNERwUnB4bThlMU5nTG5wZVFwc0hI?=
 =?utf-8?B?eXM4elhOVTR6cTBCV3NUQUw2OTNSeTd1Q0NHdlJwdURuRlFlUSszWGZGOGdE?=
 =?utf-8?B?RTYweEJ0VThLVStFOUJyeVQ0KzBXbS9YeVh5dkNtNHFRVlpPZmI4dHduWkNz?=
 =?utf-8?B?eDJzK1c1RWV6UjQyS09waThoMFAxcFBYaUdGSTJ0aWIwWmZNcVVVbkNaNzhD?=
 =?utf-8?B?NHNkUCtFeXBkMWwybXZOVS92WWtadURQajkwSUFVamU0eVhrQ0RsSlhwMXlD?=
 =?utf-8?B?UWVvY2QzOE1rckJmWUw5REZvVFZuOGdiejN6SFNZdUt6Ukx3Yys0d1d6UEND?=
 =?utf-8?B?M0tDRjJ2cTREcmpWaVVpcmZmYVRnMTF1QVhiWVBKOHh3bkJXZWZWNHpxWnlz?=
 =?utf-8?B?L0YxWVdDT01rd0wwRWdJV1FNKzZyVGJEU25zK0NBL3NQYjErQnNmUTI5dWV2?=
 =?utf-8?B?ZEtvemZhdmhURUg1d2N4aFJXRkJ6UlJSWkx3ZkRFdUp3bjdMaFhSY3NzdjBI?=
 =?utf-8?B?V0tMNmVWNDdUb1kyaGZ1aGtvc1d5K2NvbUd1Tm1jek1WbDUrMU1HUXdGTkNy?=
 =?utf-8?B?b3lFQjdNK3M0RGZIUmFtY1JRTlZKVHd5ZHJ0cWNlM00wMC9KbENlNzRsZkpE?=
 =?utf-8?B?M1lIanZrcnJBNHpUNDJWUklJWVhGWGY0SG45WklCc3JKRkNnTkVGYmkxalV2?=
 =?utf-8?B?ai9rb1hOc3Q3SjBYNHhjSC9WYzhyQjVQeU13R3Y4SVg2b1dTMjM1K1RKLy9x?=
 =?utf-8?B?S3ZvZDh4YzRYZW1iejZCSVNXWWI4NUlCZTg2QTNMV0VwTXlxUisxb2J5WnUv?=
 =?utf-8?B?MkFQbEZkV2ZTSEgrVHpLWloxYVJIeWtUbG5HSjczcGJwSDNLM1JGVzhWS1VG?=
 =?utf-8?B?akZYMjZ2V3ZudlJ1RGt5RzRxVTVaeC9WL0ZBUFdla293TlRHbTEwUTh3OFY1?=
 =?utf-8?B?OFBBUkFtT1ZRb2FheHRZWU84dHRkSHR1czJmclh3a3hWSTJxWDBBYTNWQnpp?=
 =?utf-8?B?ZGRva0pxNyszaitKRWFIUWxIR0hFU2dRczBnQTZEYXNZMkFoWHc4R0lMWEg4?=
 =?utf-8?B?ZThhZFZxUnZRV1E5akJQMkhHczJRY3M4NGdhTlM2Ui9JS3JJNXVVbkppZmE4?=
 =?utf-8?B?OWxQZ21DaERvSEZjYVE1ZlJOQzVvSE9sTVFEcksydjl3dEU3ZFpiRGZIQ0Ey?=
 =?utf-8?B?NGVrbm8xMG81VitlTU1kOVIwQ1BydGUySGNqZ21tZFRDcEdGVEhNWmdDS1B6?=
 =?utf-8?B?TFN5VlF3Ty8wUkxteWlhZGVBb3Z2V0k4OTh5c3RjdWNLSjcycEFpbEYwY1pJ?=
 =?utf-8?B?UnhwQWsxZ3JEOUxGVVBreHNXelEycytxNEJxaHc4RWliejk0cUdnbDF5bWhj?=
 =?utf-8?B?aHZONWt0TC8yaFptdVIrMDJpdEhEYXBwNElaZVFtVVpreS9uMFdwamtua1Qz?=
 =?utf-8?B?WlozTTQ5OUdPYjhtcHJnN2JCaUVqV0tWQVk4dlpCLzBkdTJMekRTRHBOV09J?=
 =?utf-8?B?djRyUFEzaHFmazl4NU16dU1rN0ZCK25jMTJZeVNNcFc4aHh0RDNEUkMrcVJj?=
 =?utf-8?B?Zmw3Z3pLU1FLZ05VRXQ4Q0lWa3JLbmtHak1wbHJTNWVDOFJzb1liT1VFWXZH?=
 =?utf-8?B?YVRVRjg1dlg0N0xvZU1yN1VFY3ppWTM4MzFWYTFNZTdZdkI1eHZEQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: oMPiwJnZVK64PL1ibmpMeTWiFYYsWVkk8Yapt0OhYOMuCckW9ldEsUIyBklLaIEoSaNhQjncDYephtzMrcU+h9RgrW1bWKLOxN/3KOfF8ts/UqauE8hsgpZoQKwwBVwtQC1SvEtag6iJcSkigquVu1/pAKA7075KwfszW3+TmpfWfMZb19QcxAa+hpqprqXl+aaAOfaBugFK4djT98PgSYMQoQt9dEM2QY8yaEEMp/gImWab6+QbhtgoDHI1IrOW7TxXIX5OIKJeHCNzYidbNghVnTQhDJWRQjOGd4SVULpWKjDjkaOp4Szd8eEKNCFM5+luTDP81azVUML773T7uA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2972e156-c618-413a-f500-08df616c3048
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:15:40.4316 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IwQue986LjZr2H3H/q0uisOagPtzMHiWmpdbd+Fz6AoDfskwrAcHT0sxRX9xJLtavt9VKrpStMotHik46C1AWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8299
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMjMgRGVjZW1iZXIgMjAy
NiAxNToyNg0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggNC80XSBkcm0veGUvZGlzcGxheTogQmlu
ZCB0aGUgaW5pdGlhbCBGQiBhdCB0aGUgZmlybXdhcmUncw0KPiBHR1RUIGFkZHJlc3MNCj4gDQo+
IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5k
IDQgcG90ZW50aWFsIGlzc3VlcyB0bw0KPiBjb25zaWRlcjoNCj4gLSBbSGlnaF0gZHJtL3hlOiBp
bml0aWFsX3BsYW5lX2JvKCkgbWF5IGJpbmQgc3RvbGVuIEJPIG91dHNpZGUgQkFSIDINCj4gICBh
cGVydHVyZQ0KPiAtIFtNZWRpdW1dIGRybS94ZTogaW5pdGlhbF9wbGFuZV9ibygpIGhpZ2ggR0dU
VCBiaW5kaW5nIGZyYWdtZW50cyBTUi1JT1YNCj4gICBQRiBwb29sDQo+IC0gW01lZGl1bV0gZHJt
L3hlOiBlcnJvciB0ZWFyZG93biBjbGVhcnMgbGl2ZSBzY2Fub3V0IEdHVFQgUFRFcyBiZWZvcmUN
Cj4gICBwbGFuZSBkaXNhYmxlDQo+IC0gW0xvd10gZHJtL3hlOiBjb21taXQgbWVzc2FnZSBtaXNz
dGF0ZXMgaTkxNSBpbml0aWFsX3BsYW5lX3ZtYSgpIEdHVFQNCj4gICBwbGFjZW1lbnQNCj4gLS0N
Cj4gDQo+IGNvbW1pdCA1NTQwMjA5YzI4YTA2Nzk5ODkwNzM3Y2Q0ODU2OTAwNjFjMDgzYTAxDQo+
IEF1dGhvcjogU3VyYWogS2FuZHBhbCA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+DQo+IA0KPiBk
cm0veGUvZGlzcGxheTogQmluZCB0aGUgaW5pdGlhbCBGQiBhdCB0aGUgZmlybXdhcmUncyBHR1RU
IGFkZHJlc3MNCj4gDQo+IFRoaXMgY29tbWl0IHN3aXRjaGVzIGluaXRpYWxfcGxhbmVfYm8oKSB0
bw0KPiB4ZV9ib19jcmVhdGVfcGluX21hcF9hdF9nZ3R0X25vdm0oKQ0KPiBzbyB0aGUgaW5pdGlh
bCBmcmFtZWJ1ZmZlciBpcyBib3VuZCBhdCB0aGUgZmlybXdhcmUncyBHR1RUIGFkZHJlc3MgaW5z
dGVhZCBvZiBhbg0KPiBhcmJpdHJhcnkgR0dUVCBvZmZzZXQsIGFuZCBsb2dzIHRoZSByZXN1bHRp
bmcgYmluZGluZy4NCj4gDQo+ID4gQmluZCBpdCBhdCB0aGUgR0dUVCBhZGRyZXNzIHRoZSBmaXJt
d2FyZSB1c2VkIGluc3RlYWQsIGxpa2UgaTkxNSBkb2VzLg0KPiANCj4gW1NldmVyaXR5OiBMb3dd
DQo+IElzIHRoaXMgZGVzY3JpcHRpb24gb2YgaTkxNSBhY2N1cmF0ZT8gIEluDQo+IGRyaXZlcnMv
Z3B1L2RybS9pOTE1L2k5MTVfaW5pdGlhbF9wbGFuZS5jOmluaXRpYWxfcGxhbmVfdm1hKCksIGk5
MTUgc2V0cyBiYXNlID0NCj4gMCBmaXJzdCAod2hpbGUgcmVzZXJ2aW5nIHBsYW5lX2NvbmZpZy0+
YmFzZSB0byBhdm9pZCBvdmVybGFwcGluZyBsaXZlIHNjYW5vdXQNCj4gUFRFcykgYW5kIG9ubHkg
ZmFsbHMgYmFjayB0byBwbGFuZV9jb25maWctPmJhc2UgaWYgcGlubmluZyBhdCAwIGZhaWxzLg0K
PiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfaW5pdGlh
bF9wbGFuZS5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUvZGlzcGxheS94ZV9pbml0aWFsX3Bs
YW5lLmMNCj4gPiBpbmRleCA5NWMwN2IwMzAzOTYwLi45MDk0M2E0MTQ5OWRjIDEwMDY0NA0KPiA+
IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hlX2luaXRpYWxfcGxhbmUuYw0KPiA+
ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hlX2luaXRpYWxfcGxhbmUuYw0KPiA+
IEBAIC0xMjAsOCArMTIwLDggQEAgaW5pdGlhbF9wbGFuZV9ibyhzdHJ1Y3QgeGVfZGV2aWNlICp4
ZSwNCj4gPiAgCQkJICAgIGRtYV9hZGRyLCAmcGh5c19iYXNlKTsNCj4gPiAgCX0NCj4gPg0KPiA+
IC0JYm8gPSB4ZV9ib19jcmVhdGVfcGluX21hcF9hdF9ub3ZtKHhlLCB0aWxlMCwgc2l6ZSwgcGh5
c19iYXNlLA0KPiA+IC0JCQkJCSAgdHRtX2JvX3R5cGVfa2VybmVsLCBmbGFncywgMCwgZmFsc2Up
Ow0KPiA+ICsJYm8gPSB4ZV9ib19jcmVhdGVfcGluX21hcF9hdF9nZ3R0X25vdm0oeGUsIHRpbGUw
LCBzaXplLCBwaHlzX2Jhc2UsDQo+IGJhc2UsDQo+ID4gKwkJCQkJICAgICAgIHR0bV9ib190eXBl
X2tlcm5lbCwgZmxhZ3MsIDAsDQo+IGZhbHNlKTsNCj4gDQo+IFtTZXZlcml0eTogSGlnaF0NCj4g
Q2FuIHRoaXMgYmluZCBhIHN0b2xlbiBCTyBvdXRzaWRlIHRoZSBQQ0kgQkFSIDIgYXBlcnR1cmUg
b24gcHJlLTEyNzAgaW50ZWdyYXRlZA0KPiBHUFVzPw0KDQpSaWdodCwgaTkxNSBwaW5zIGl0IGF0
IDAgd2l0aCB0aGUgb3JpZ2luYWwgcmFuZ2UgcmVzZXJ2ZWQsIGFuZCBvbmx5IGZhbGxzIGJhY2sg
dG8gdGhlIG9yaWdpbmFsIGxvY2F0aW9uLiBUaGUgbmV4dCByZXZpc2lvbiBiaW5kcyBpdCBsb3cg
d2l0aG91dCBvdmVybGFwcGluZyB0aGUgZmlybXdhcmUncyByYW5nZSwgYW5kIHRoZSBjb21taXQg
bWVzc2FnZSBzYXlzIHRoYXQgaW5zdGVhZA0KDQoNCj4gDQo+IFdoZW4geGVfdHRtX3N0b2xlbl9j
cHVfYWNjZXNzX25lZWRzX2dndHQoeGUpIGlzIHRydWUsIHN0b2xlbiBtZW1vcnkgQ1BVDQo+IGFj
Y2VzcyBnb2VzIHRocm91Z2ggUENJIEJBUiAyIChtZ3ItPmlvX2Jhc2UsIHR5cGljYWxseSAyNTYg
TWlCKSwgYnV0IG5laXRoZXINCj4gaW5pdGlhbF9wbGFuZV9ibygpIG5vciB4ZV9ib19nZ3R0X2lu
c2VydF9hdCgpIGNhcHMgcGxhY2VtZW50IHRvDQo+IHBjaV9yZXNvdXJjZV9sZW4ocGRldiwgMikg
KHVubGlrZSBpOTE1J3MgUElOX01BUFBBQkxFKS4NCj4gDQo+IHhlX2JvX2NyZWF0ZV9waW5fbWFw
X2F0X2FsaWduZWQoKSB0aGVuIGNhbGxzIHhlX2JvX3ZtYXAoYm8pIC0+DQo+IF9feGVfdHRtX3N0
b2xlbl9pb19tZW1fcmVzZXJ2ZV9zdG9sZW4oKSwgYWRkaW5nIHhlX2JvX2dndHRfYWRkcihibykg
dG8NCj4gbWdyLT5pb19iYXNlIHdpdGhvdXQgY2hlY2tpbmcgQkFSIDIgbGVuZ3RoLiAgSWYgZmly
bXdhcmUgcGxhY2VkIHRoZSBGQg0KPiBhYm92ZSBCQVIgMiwgaW9yZW1hcF93YygpIG1hcHMgcGFz
dCB0aGUgQkFSIGFuZCBjYW4gY29ycnVwdCBNTUlPIG9yIFJBTS4NCg0KV2lsbCBiZSBGaXhlZCBp
biB0aGUgbmV4dCByZXZpc2lvbiBvZiAiZHJtL3hlOiBMZXQgY2FsbGVycyBwaWNrIHRoZSBHR1RU
IGFkZHJlc3Mgb2YgYSBmaXhlZCBCTyI6IGZvciBhIHN0b2xlbiBCTyB0aGF0IHRoZSBDUFUgYWNj
ZXNzZXMgdGhyb3VnaCB0aGUgR0dUVCBhcGVydHVyZSwgdGhlIGJpbmRpbmcgaXMgbGltaXRlZCB0
byB0aGUgQkFSIDIgbGVuZ3RoLg0KDQoNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBEb2Vz
IGJpbmRpbmcgYXQgdGhlIGZpcm13YXJlIEdHVFQgYWRkcmVzcyBmcmFnbWVudCB0aGUgU1ItSU9W
IFBGIHNoYXJlYWJsZQ0KPiBHR1RUIHBvb2w/DQo+IA0KPiBPbiBTUi1JT1YgUEYgZGV2aWNlcywg
VkYgcmFuZ2VzIGNvbWUgdG9wLWRvd24gZnJvbSB0aGUgc2hhcmVhYmxlIHBvb2wsIHNvDQo+IGdn
dHRfdXNhYmxlX2luc2VydF9mbGFncygpIGZvcmNlcyBEUk1fTU1fSU5TRVJUX0xPVyBmb3IgUEYg
YWxsb2NhdGlvbnMuDQo+IEJlY2F1c2UgeGVfYm9fZ2d0dF9pbnNlcnRfYXQoKSB0cmllcyBbYmFz
ZSwgYmFzZSArIHNpemUpIGJlZm9yZSBbMCwgYmFzZSksIGEgaGlnaA0KPiBmaXJtd2FyZSBGQiBh
ZGRyZXNzIGJ5cGFzc2VzIERSTV9NTV9JTlNFUlRfTE9XLg0KPiANCj4gV2hlbiB4ZV9kaXNwbGF5
X2JvX2ZiZGV2X2Jpb3NfZmJfdGFrZW92ZXIoKSBrZWVwcyB0aGUgb3JpZ2luYWwgQk8gZm9yIGZi
ZGV2DQo+IChvbiBER0ZYIG9yIHN0b2xlbi1wcmVmZXJyZWQgcGxhdGZvcm1zKSwgdGhhdCBoaWdo
IEdHVFQgbm9kZSBzdGF5cyBwaW5uZWQNCj4gaW5kZWZpbml0ZWx5IGFuZCBjYW4gY2F1c2UgVkYg
R0dUVCBwcm92aXNpb25pbmcgdG8gZmFpbC4NCg0KUmlnaHQuIFRoZSBuZXh0IHJldmlzaW9uIGRv
ZXNuJ3QgYmluZCBhdCB0aGUgZmlybXdhcmUncyBhZGRyZXNzIGFueW1vcmUuIFRoZSBCTyBnb2Vz
IGJlbG93IHRoZSBmaXJtd2FyZSdzIHJhbmdlIGlmIGl0IGZpdHMgdGhlcmUsIHNvIGEgaGlnaCBm
aXJtd2FyZSBGQiBlbmRzIHVwIGxvdyBsaWtlIGFueSBvdGhlciBQRiBhbGxvY2F0aW9uLCBhbmQg
b25seSBnb2VzIGFib3ZlIHRoYXQgcmFuZ2Ugb3RoZXJ3aXNlLg0KDQo+IA0KPiBbU2V2ZXJpdHk6
IE1lZGl1bV0NCj4gQ2FuIGVycm9yIHRlYXJkb3duIGNsZWFyIGxpdmUgc2Nhbm91dCBHR1RUIFBU
RXMgd2hpbGUgdGhlIHByaW1hcnkgcGxhbmUgaXMgc3RpbGwNCj4gYWN0aXZlPw0KPiANCj4gV2l0
aCBibyBib3VuZCBpbi1wbGFjZSBhdCBbYmFzZSwgYmFzZSArIHNpemUpLCBpZiB4ZV9ib19waW4o
KSBvcg0KPiB4ZV9ib192bWFwKCkgZmFpbHMgaW4geGVfYm9fY3JlYXRlX3Bpbl9tYXBfYXRfYWxp
Z25lZCgpLCBkcm9wcGluZyB0aGUgQk8NCj4gcmVmZXJlbmNlIHJ1bnMgeGVfZ2d0dF9yZW1vdmVf
Ym8oKSAtPiBnZ3R0X25vZGVfcmVtb3ZlKCkgLT4geGVfZ2d0dF9jbGVhcigpLg0KPiANCj4gRHVy
aW5nIHhlX2Rpc3BsYXlfaW5pdF9lYXJseSgpLCBYRV9HR1RUX0ZMQUdTX09OTElORSBpcyBhbHJl
YWR5IHNldCB3aGlsZQ0KPiBnZ3R0LT5zY3JhdGNoIGlzIHN0aWxsIE5VTEwsIHNvIHhlX2dndHRf
Y2xlYXIoKSB3cml0ZXMgemVyb2VkDQo+IGdndHQtPm5vbi1wcmVzZW50DQo+IFBURXMgYWNyb3Nz
IHRoZSBsaXZlIHNjYW5vdXQgcmFuZ2UuICBpbnRlbF9maW5kX2luaXRpYWxfcGxhbmVfb2JqKCkg
b25seSBkaXNhYmxlcw0KPiB0aGUgcGxhbmUgYWZ0ZXIgcmV0dXJuaW5nIE5VTEwsIGNhdXNpbmcg
ZGlzcGxheSBHR1RUL0RNQVIgZmF1bHRzLg0KPiANCg0KUmlnaHQsIHdpdGggdGhlIEJPIGJvdW5k
IG92ZXIgdGhlIHJhbmdlIHRoZSBwbGFuZSBzY2FucyBvdXQgZnJvbSwgZnJlZWluZyBpdCBjbGVh
cnMgdGhlIGxpdmUgUFRFcy4gVGhlIG5leHQgcmV2aXNpb24gbmV2ZXIgYmluZHMgaXQgb3ZlciB0
aGUgZmlybXdhcmUncyByYW5nZSwNCm9ubHkgYmVsb3cgb3IgYWJvdmUgaXQsIHNvIG5laXRoZXIg
YmluZGluZyBub3IgZnJlZWluZyBpdCB0b3VjaGVzIHRoZSBQVEVzIHRoZSBwbGFuZSB1c2VzLiBU
aGUgcGxhbmUgZ2V0cyBtb3ZlZCB0byB0aGUgbmV3IGJpbmRpbmcgYXMgYmVmb3JlLg0KDQpSZWdh
cmRzLA0KU3VyYWogS2FuZHBhbA0KDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMzA5Mzk0Ny4yMzgxMjk3LQ0KPiAxLXN1
cmFqLmthbmRwYWxAaW50ZWwuY29tP3BhcnQ9NA0K
