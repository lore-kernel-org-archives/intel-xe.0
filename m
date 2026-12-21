Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DA5606A339
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SKwiO3du
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 107CF10F6FE;
	Mon, 21 Dec 2026 15:16:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 809EB10F6FE
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797866173; x=1829402173;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=diEYjhiqygwBcnM2e0fksxUUvWP2i3m8MxXqjOXOGWA=;
 b=SKwiO3dubSYMbvf2Iw3xXmQqvTk3bAL/az9kL7nDJeT+eSJl2nqBgJuY
 pEUDyZvf4OckC9BleFcyolN+zbHWqeEgfqLu/nT9BDrkqzsOaSDHFnh19
 NQc7n3XCimaM9cqHMa3GUsZ7BDG9xuk+5KayKvYqUZBIVJFxmjOsjojnm
 RbZOH+/iqSzYQhxoMg6rZFqt6CyojnVbQHnpdrOAwPMD+8D77RPEOPDxj
 pTFzDBG/W/ZPReE7ClS/05zFIIVR7F+ACFHit9pCChTMnohZfOinLbkzz
 c8PvTSj/cR8I2M76OVshzCu9J3WOcB1w3sr7VtjoAIiOopvUvzM8PjcVX Q==;
X-CSE-ConnectionGUID: NAwItPtWQhm8E3w9FRi/pA==
X-CSE-MsgGUID: y0NZMIHTTISeZ7BuTlTc9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6891391"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6891391"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:16:13 -0800
X-CSE-ConnectionGUID: LCBsV09RR8OgbWsnYDG1Lw==
X-CSE-MsgGUID: sfNyCpYzQWefoLJSQmUMvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20462935"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:16:13 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:16:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 07:16:12 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.6) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:16:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nPlyylntv8sGcSj6Y90oZnUcVj1r7u+8+boBgI5atOavpGsTjnQnSKecO8hgjqrDBPt+0bvKlsuplLMPbqbgV6lOOIYjU7svs4HWXbTr0a1wAQsNUryZzVTqewtJL/e5PyNSAnvj/GAlIsmDj3WTkJCF9Wq4T3pqAvKpPiL9MrUTD1I9Uj+EJ9/MzBtCIxAQwVCfX2eWvHry9IndC+Ex0WBwiqQEcAuanNrqK++oB31oxKA1G4IeAXsc5PydQ7WiKTzMoSGWjxtfaz16WWuMARUikP6HwFrt9x8DwFPrz6rp6H39XqHFt1LEHk75a8fmjbYXWefii2lmxeckD0K+2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=diEYjhiqygwBcnM2e0fksxUUvWP2i3m8MxXqjOXOGWA=;
 b=YJrNos2NlfmImwpQgfOrPKpY+iKoi3p/WTvD9mHHhlQOgN4jPiQMUwxt6U3xCaHet8T7DAWbh38Pqswizn2J4Z97Nf5pa5J5bh5iz8SgSHpqAfcYnMOwSsK/cmACUFn+bU1XrM3paCKvzV5f5Uqkz6gLSCrbOYJNa04QlcWBkh8syRZ0ZjOwkfbKe9sLm4TJInCcuiYYpZgGCYQvgKonKOrzGTSq9pUCTevxUDuMY5IukbYpL3DQyCiLf8ZjZYR+tYHdFqkbq0njbh14GiSHr6VLDstIK4jh4mc0xMqUHfE5T5uWtQEiPZMCErWM8tzaQGP8pU50/6jy+iuTfrdIxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by CH2PR11MB8778.namprd11.prod.outlook.com
 (2603:10b6:610:281::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 15:16:10 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:16:10 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v3 02/13] drm/xe/vf: Make VF/PF ABI version check public
Thread-Topic: [PATCH v3 02/13] drm/xe/vf: Make VF/PF ABI version check public
Thread-Index: AQHdj88iRL+oVqxHpE+tP/6+0YkdObdnnK5Q
Date: Mon, 21 Dec 2026 15:16:10 +0000
Message-ID: <DM3PPF4C596432842FA78A1DD9C725BBF0481592@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-3-lukasz.laguna@intel.com>
In-Reply-To: <20261219153903.359273-3-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|CH2PR11MB8778:EE_
x-ms-office365-filtering-correlation-id: 172a6265-7136-4cc6-1489-08df5f7557fb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: DkfRaX/RyijgBMJO5RsBFUvOlIVvJui2D6mmrWMK4NzHgDtHAY6vHae6T9P9IovXm4vwgrzs9OzxwSmwL+2iNLPC5bBu9mbvIjH7l3yX7enpySN1sqNMT6Lttt8L7AO4ktnQ1kI2v15GHvrqAvRz59LUTZ267z00oxhmdWJ+9OCSfLT57Rkxylniu2/Ph9pf5bvHK9ylaKu8qgKciMInAAH3JkWExlVmi0LhtzKzWV+lN5E+a+XWjKppoAE2wNTBjGmFubYZlFY50Z3lpqzUnF/PK+2sQzXPNrDmKZbD6cm9I/gaUjxHQQILSTmb4iy1KcpI8iw5hJggMTRy77E6NJBJu6SvXlH0msQCj5IGsVCZNkhrVxuYbpZGP1M9ZVY8jxn6IzFwkdzMrxSm6t+35XfYyYq5ZJlfCsOu3L17hy5mV8zDJjqqOe0QKByokVK+q8q96bNEQBuN5jlFsbIK/diTRdnA0A6uw23uH7Sp9iSIu1AhFhpGtWsR48eiNUPvleKVD18Xp0NUvPuUgRu+E+O1raBU0c7FL2oblL1hhXjssChU3ZCHq0xo9UULKYMDqSLRdV5jLxlss4ekO7sw8vuKC3G3WzXZcr4VoqcONDoRiE+fBlw8Cy+loL40ihAqAWFI+h2YkijiUPgF0pDIoXWEw8canDNq0E5bqZ65ANUFQmKYBwiyhBBoQ8n4c3cAEfCj9X79OC7gmRiTjfcw35A6PDnbVNfJODxr6yvBxEU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Yzh1R1E0RE1IcGpURjhIZnFvVXVTa1o5QnhLSTFjdjZTeC9xNWs5MWhRWk9L?=
 =?utf-8?B?NHo1MEtDMmtqM1B1c05PTjhCWWxJMENNSW1oQ3FhNWJGU0F6TVU3UnpKcWFB?=
 =?utf-8?B?MnJEcDJOUi8zM215K1ZIOGJ0QlU4NmRWRWhuS3V5N0tsTWJ1SlU5ZjJhQTV1?=
 =?utf-8?B?MnFwcnpuL2tsdUxma2FXUHA3N1c5Vm9IVXR2YWpxNHNJWVJKMlM4cDBzcnJI?=
 =?utf-8?B?V0tDb1g3TVQrc3pIcGlhQXduKzk1Y2VMZ1N1YVFQdDlQL3YwWkMva2NDUU55?=
 =?utf-8?B?bzhESUlORWE3b2t4RlhIMVo5VmNYdTBpQ3hwSE02MjZaZ0RqdzFXa3lNUmVk?=
 =?utf-8?B?R21jck14WENMSTBjMjNaNkJiaHY5L3FydU9rbFJTcUhnWkFVUmh5S01HMytq?=
 =?utf-8?B?dGZsODBJTGxVUkVKdkRUVm5YYkFMUnNudXVpMnFFbUZ3QUJTR1pXVm51dXdD?=
 =?utf-8?B?TDY5cDhzVTV4Ry9NU2RZcEx4WHYwVmJIWGlKSWFCenlqUG1TV21QTXgyUnY4?=
 =?utf-8?B?UUMwRWZkcG90bUpaakVHdUV0RjFRdTZqOFRteWkramdKODlDczRxWGRTcFZ2?=
 =?utf-8?B?M0VGaEdYcUM0aU52Z25rWUVCMzkwQms2VlJ1MTdJQkxweXdXa3dOTXRLTXQ5?=
 =?utf-8?B?dlV3a3BoRit5U0srbHJ4endlOEtwZTFmZUw4ZE9NZzM4T0tPNTl0dk0rZTdo?=
 =?utf-8?B?bWVIOEVFeTc1OTRMQ0RsUndmZEoxUGNDdHNYY2s0cGdTMFJrcm1jVE0rTzNP?=
 =?utf-8?B?cW5NdVMwbkI5MVhNWmxJTW52TnY0bWJjazZ2M0xnalB5Vk4wWW1ka2UyUmRE?=
 =?utf-8?B?UHc5VDdndnRlQndPaWx1K0VrckZxSEN6Z3h6OVdUSDE1VUVBQnh6NU84VHJX?=
 =?utf-8?B?bVVqdVNHSnNZTFUrV1pUV0dTcVkrZyswRDRVZjYyMldtT2FHa1c0dW54OEYy?=
 =?utf-8?B?SVo2NVBiN01jTEE1QW9UdWJwRmt5Mko1TE9QbGM0QWpKTEl6c3BhbjJvb3d1?=
 =?utf-8?B?cVhxejdscmoyVmNJc3BjRHlqc0p0dVRMcXBsZERqSW9hVnNDbDhkb0xGd3Z3?=
 =?utf-8?B?YTNhQ2ZlSTNqbzRla3NOamozcGVIR2JlVFFYQVRyOFJPNUxZdU9pc3MwVlhj?=
 =?utf-8?B?NEpsa0lMYnJWUTlNNXhJK2x2dzFIRkNNeHRCc3kwMDJRa3d3Y050QlRBMnFX?=
 =?utf-8?B?a2gzaFFJQ0NSeWNhT2tXRk5KRVlGT05KLzdkVGF2OWVzaFJBcDdrRFh0R01I?=
 =?utf-8?B?VzFTRWhDckRsYldVTzZZd2xsa2VDVGJPcmJXaDZ4VzA3VGNVYS9jS2J1ZFdS?=
 =?utf-8?B?U3N1SDQzRVhmZ0tNK0gwSEdxa2FkYTJFK0lxeFFRWWRSWlhiVGJXMVFSMk5H?=
 =?utf-8?B?T1h5cFRRNEMyWTZYY1BrVVFtenpEUVhya1ZGWk1CbFlSZTRVbmp5Q3pzNm9z?=
 =?utf-8?B?OVFLR1VuUVhWVU92TVNkdnREakJaWHA5d1dFQ1pMRHJkUmNjVXkzandpSEwr?=
 =?utf-8?B?MWRoOWpjUHNDNXRsb2NkblVGby80ZWQ4ZkJhT3VHM3RSS2hNOWpESWJ0ZXdl?=
 =?utf-8?B?TXJVRXZvZi9nYXFnNW0wREVEek9nckQ4MEtFSmdwT0dpQldrNXJubjQyRGlL?=
 =?utf-8?B?blNFeGtOcWRwZkl3a1dGaTgwTTV4NjNVSWFTZkl4Um1XZGZOVENsSGljbXJr?=
 =?utf-8?B?WjdPNXFHZndFbVAxVUw5SjY4ZE8rTDBHTjVvMVlobllqR2tUMFRvTkg5UkRj?=
 =?utf-8?B?dEw2ZU9HenRBWnNNY0U4Y0tJYSs5ZVREMFRoL2xWM0NUalpiSXRvTDE1Y054?=
 =?utf-8?B?N3dvU21TeE1qZ3h4MDlNUGhjYTdaWllUY2F4NTNMT2lIdmFrTnZQemFRaVV4?=
 =?utf-8?B?aUx5UnZxK01GYWN6SlN0TFkxUEVLU3IxOGx2eWJjVDAyWkJxaGZvc08wL2xP?=
 =?utf-8?B?eFhLQWxBZ2pIeHVaRGtUTUU1SVE1aTJtdmZlSU82MWk2UjQyN0dBY0J2dUZW?=
 =?utf-8?B?alBSbnFyNXo1dDlXMndJbDd5M0FSbCtEOStzQnh4eU00MXQxMHVEK09vVHRT?=
 =?utf-8?B?MnBqOXo0MnQ5Y0kxVVY3S0h5WmVNTkdySGtqdGsvaVVpSGpwN2Q0Qnp3U2ph?=
 =?utf-8?B?cEZlYkdFR1JsVDRBUlBCN0lGUEh2UnRTd2Q2Q1pTbFFKakQzcEV0V3g1SHlF?=
 =?utf-8?B?R2xWVUhwdnZkSWlRdXVQYzJNbUtsSU12REZJYVZ0c1BQUGRrM2duQ21CN3ZM?=
 =?utf-8?B?MmFSeHVXUkdubVNMUlFmWThCSkt1V2RJSjR4NlNiUWJhTVo3S0hXZUtLaTVh?=
 =?utf-8?B?NVJCWmlqalBzdC8rMyt3ZmRYY1FlVzhhemRVakREeDN6TWNKYmgrZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pBn0wwZWmK2JPfbGhS5IQ+jJMEFu3FvWexa2DzorDbYOQ0UHpr2G+pwtbVfX4XHVVOnnrfL1BF0lrIUx3FY/3wxSe/g996Q0uXgVO0DUUL7uI6R0LY47vEuxNK8kH5k7yVUvxjRZE5qXlQmT9O81KGcnJ7POQqrIAIqFAcjhmZkQfoPWL9LW2lA8B9jD0/gTTolkanp1qqlJE7q6HVrlefP5oAeT2OgfTIOOsIG2LYKWmS8Gvw/k/xa4KbxW1xftLlJr0MH+vVDx4ytYell+49xHaQZ/MgDwPe07qytehkxEkbBf1CCbNR37kHDU/JQsKZCoZyxkmGDoH6FUpDuJwA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 172a6265-7136-4cc6-1489-08df5f7557fb
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 15:16:10.1524 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lI6AbfNv3vpT0DaaP4IzRu/E7bN2HF/78Pev3qps6WZe49WiA/1z0biWXIRc/nGJt+XbIKuILyt56qJ4VJO5CikQAIQvcrmyZgPPT5e2cHc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR11MB8778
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

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTGFndW5hLCBMdWthc3og
PGx1a2Fzei5sYWd1bmFAaW50ZWwuY29tPg0KPiBTZW50OiAxOSBEZWNlbWJlciAyMDI2IDIxOjA5
DQo+IFRvOiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IFBpb3Jrb3dza2ks
IFBpb3RyIDxwaW90ci5waW9ya293c2tpQGludGVsLmNvbT47IFVwYWRoeWF5LCBUZWphcw0KPiA8
dGVqYXMudXBhZGh5YXlAaW50ZWwuY29tPjsgTGFndW5hLCBMdWthc3ogPGx1a2Fzei5sYWd1bmFA
aW50ZWwuY29tPg0KPiBTdWJqZWN0OiBbUEFUQ0ggdjMgMDIvMTNdIGRybS94ZS92ZjogTWFrZSBW
Ri9QRiBBQkkgdmVyc2lvbiBjaGVjayBwdWJsaWMNCj4gDQo+IFRoZSBWRi9QRiBBQkkgdmVyc2lv
biBjaGVjayB3aWxsIGFsc28gYmUgbmVlZGVkIG91dHNpZGUgb2YgeGVfZ3Rfc3Jpb3ZfdmYuYy4N
Cj4gU2luY2UgdGhlIG5lZ290aWF0ZWQgVkYvUEYgQUJJIHZlcnNpb24gaXMgc3RvcmVkIGF0IHRo
ZSBkZXZpY2UgbGV2ZWwsIGNvbnZlcnQNCj4gdGhlIGNoZWNrIHRvIHRha2UgeGVfZGV2aWNlLCBy
ZW5hbWUgaXQgdG8geGVfc3Jpb3ZfdmZfaXNfbmVnb3RpYXRlZCgpLCBtb3ZlIGl0DQo+IHRvIHhl
X3NyaW92X3ZmLmMgYW5kIG1ha2UgaXQgcHVibGljLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogTHVr
YXN6IExhZ3VuYSA8bHVrYXN6LmxhZ3VuYUBpbnRlbC5jb20+DQo+IFJldmlld2VkLWJ5OiBQaW90
ciBQacOzcmtvd3NraSA8cGlvdHIucGlvcmtvd3NraUBpbnRlbC5jb20+DQo+IC0tLQ0KPiB2Mjog
Q29udmVydCBmdW5jdGlvbiB0byBkZXZpY2UtbGV2ZWwgKFNhc2hpa28pDQo+IC0tLQ0KPiAgZHJp
dmVycy9ncHUvZHJtL3hlL3hlX2d0X3NyaW92X3ZmLmMgfCAxMiArLS0tLS0tLS0tLS0NCj4gIGRy
aXZlcnMvZ3B1L2RybS94ZS94ZV9zcmlvdl92Zi5jICAgIHwgMTggKysrKysrKysrKysrKysrKysr
DQo+ICBkcml2ZXJzL2dwdS9kcm0veGUveGVfc3Jpb3ZfdmYuaCAgICB8ICAxICsNCj4gIDMgZmls
ZXMgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0X3NyaW92X3ZmLmMNCj4gYi9kcml2ZXJz
L2dwdS9kcm0veGUveGVfZ3Rfc3Jpb3ZfdmYuYw0KPiBpbmRleCBmMjhhZjcxNGU3ODQuLjhiMGI0
ODI5ZjJjNyAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0X3NyaW92X3Zm
LmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0X3NyaW92X3ZmLmMNCj4gQEAgLTEw
MTMsMTYgKzEwMTMsNiBAQCB2b2lkDQo+IHhlX2d0X3NyaW92X3ZmX21pZ3JhdGVkX2V2ZW50X2hh
bmRsZXIoc3RydWN0IHhlX2d0ICpndCkNCj4gIAl2Zl9zdGFydF9taWdyYXRpb25fcmVjb3Zlcnko
Z3QpOw0KPiAgfQ0KPiANCj4gLXN0YXRpYyBib29sIHZmX2lzX25lZ290aWF0ZWQoc3RydWN0IHhl
X2d0ICpndCwgdTE2IG1ham9yLCB1MTYgbWlub3IpIC17DQo+IC0Jc3RydWN0IHhlX2RldmljZSAq
eGUgPSBndF90b194ZShndCk7DQo+IC0NCj4gLQl4ZV9ndF9hc3NlcnQoZ3QsIElTX1NSSU9WX1ZG
KHhlKSk7DQo+IC0NCj4gLQlyZXR1cm4gbWFqb3IgPT0geGUtPnNyaW92LnZmLnBmX3ZlcnNpb24u
bWFqb3IgJiYNCj4gLQkgICAgICAgbWlub3IgPD0geGUtPnNyaW92LnZmLnBmX3ZlcnNpb24ubWlu
b3I7DQo+IC19DQo+IC0NCg0KTEdUTSwNClJldmlld2VkLWJ5OiBUZWphcyBVcGFkaHlheSA8dGVq
YXMudXBhZGh5YXlAaW50ZWwuY29tPg0KDQpUZWphcw0KPiAgc3RhdGljIGludCB2Zl9wcmVwYXJl
X3J1bnRpbWVfaW5mbyhzdHJ1Y3QgeGVfZ3QgKmd0LCB1bnNpZ25lZCBpbnQgbnVtX3JlZ3MpICB7
DQo+ICAJc3RydWN0IHZmX3J1bnRpbWVfcmVnICpyZWdzID0gZ3QtPnNyaW92LnZmLnJ1bnRpbWUu
cmVnczsgQEAgLTEwNjcsNw0KPiArMTA1Nyw3IEBAIHN0YXRpYyBpbnQgdmZfcXVlcnlfcnVudGlt
ZV9pbmZvKHN0cnVjdCB4ZV9ndCAqZ3QpDQo+ICAJeGVfZ3RfYXNzZXJ0KGd0LCBsaW1pdCk7DQo+
IA0KPiAgCS8qIHRoaXMgaXMgcGFydCBvZiB0aGUgMS4wIFBGL1ZGIEFCSSAqLw0KPiAtCWlmICgh
dmZfaXNfbmVnb3RpYXRlZChndCwgMSwgMCkpDQo+ICsJaWYgKCF4ZV9zcmlvdl92Zl9pc19uZWdv
dGlhdGVkKGd0X3RvX3hlKGd0KSwgMSwgMCkpDQo+ICAJCXJldHVybiAtRU5PUEtHOw0KPiANCj4g
IAlyZXF1ZXN0WzBdID0gRklFTERfUFJFUChHVUNfSFhHX01TR18wX09SSUdJTiwNCj4gR1VDX0hY
R19PUklHSU5fSE9TVCkgfCBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3NyaW92
X3ZmLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfc3Jpb3ZfdmYuYw0KPiBpbmRleCAyOTg5
NGJkMDgxYzAuLjczMjM3OGMzNWZiOSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3hl
L3hlX3NyaW92X3ZmLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3NyaW92X3ZmLmMN
Cj4gQEAgLTE3NSw2ICsxNzUsMjQgQEANCj4gICAqICAgICAgfCAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgfA0KPiAgICovDQo+IA0KPiArLyoqDQo+ICsgKiB4
ZV9zcmlvdl92Zl9pc19uZWdvdGlhdGVkKCkgLSBDaGVjayBpZiB0aGUgVkYvUEYgQUJJIHZlcnNp
b24gaXMgc3VwcG9ydGVkLg0KPiArICogQHhlOiB0aGUgJnhlX2RldmljZQ0KPiArICogQG1ham9y
OiB0aGUgbWFqb3IgdmVyc2lvbiBvZiB0aGUgVkYvUEYgQUJJDQo+ICsgKiBAbWlub3I6IHRoZSBt
aW5vciB2ZXJzaW9uIG9mIHRoZSBWRi9QRiBBQkkNCj4gKyAqDQo+ICsgKiBUaGlzIGZ1bmN0aW9u
IGlzIGZvciBWRiB1c2Ugb25seS4NCj4gKyAqDQo+ICsgKiBSZXR1cm46IHRydWUgaWYgdGhlIG5l
Z290aWF0ZWQgVkYvUEYgQUJJIHZlcnNpb24gc3VwcG9ydHMgQG1ham9yLkBtaW5vci4NCj4gKyAq
Lw0KPiArYm9vbCB4ZV9zcmlvdl92Zl9pc19uZWdvdGlhdGVkKHN0cnVjdCB4ZV9kZXZpY2UgKnhl
LCB1MTYgbWFqb3IsIHUxNg0KPiArbWlub3IpIHsNCj4gKwl4ZV9hc3NlcnQoeGUsIElTX1NSSU9W
X1ZGKHhlKSk7DQo+ICsNCj4gKwlyZXR1cm4gbWFqb3IgPT0geGUtPnNyaW92LnZmLnBmX3ZlcnNp
b24ubWFqb3IgJiYNCj4gKwkgICAgICAgbWlub3IgPD0geGUtPnNyaW92LnZmLnBmX3ZlcnNpb24u
bWlub3I7IH0NCj4gKw0KPiAgLyoqDQo+ICAgKiB4ZV9zcmlvdl92Zl9taWdyYXRpb25fc3VwcG9y
dGVkIC0gUmVwb3J0IHdoZXRoZXIgU1ItSU9WIFZGIG1pZ3JhdGlvbiBpcw0KPiAgICogc3VwcG9y
dGVkIG9yIG5vdC4NCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9zcmlvdl92
Zi5oDQo+IGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3NyaW92X3ZmLmgNCj4gaW5kZXggZTk2N2Q0
MTY2YTQzLi45NGJkMGU4MGM2NTQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94
ZV9zcmlvdl92Zi5oDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9zcmlvdl92Zi5oDQo+
IEBAIC0xMyw2ICsxMyw3IEBAIHN0cnVjdCB4ZV9kZXZpY2U7DQo+IA0KPiAgdm9pZCB4ZV9zcmlv
dl92Zl9pbml0X2Vhcmx5KHN0cnVjdCB4ZV9kZXZpY2UgKnhlKTsgIGludA0KPiB4ZV9zcmlvdl92
Zl9pbml0X2xhdGUoc3RydWN0IHhlX2RldmljZSAqeGUpOw0KPiArYm9vbCB4ZV9zcmlvdl92Zl9p
c19uZWdvdGlhdGVkKHN0cnVjdCB4ZV9kZXZpY2UgKnhlLCB1MTYgbWFqb3IsIHUxNg0KPiArbWlu
b3IpOw0KPiAgYm9vbCB4ZV9zcmlvdl92Zl9taWdyYXRpb25fc3VwcG9ydGVkKHN0cnVjdCB4ZV9k
ZXZpY2UgKnhlKTsgIHZvaWQNCj4geGVfc3Jpb3ZfdmZfbWlncmF0aW9uX2Rpc2FibGUoc3RydWN0
IHhlX2RldmljZSAqeGUsIGNvbnN0IGNoYXIgKmZtdCwgLi4uKTsgIHZvaWQNCj4geGVfc3Jpb3Zf
dmZfZGVidWdmc19yZWdpc3RlcihzdHJ1Y3QgeGVfZGV2aWNlICp4ZSwgc3RydWN0IGRlbnRyeSAq
cm9vdCk7DQo+IC0tDQo+IDIuNDMuMA0KDQo=
