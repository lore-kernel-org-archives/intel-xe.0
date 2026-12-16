Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48868606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUyJx2oC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 110591128AA;
	Wed, 16 Dec 2026 13:14:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2C281128AA;
 Wed, 16 Dec 2026 13:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797426850; x=1828962850;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=CrkEjFB50GAByodsiYrXPEocpdXCBtjQvnv++5YsKWI=;
 b=kUyJx2oColJua30rC+KgnWEyD8HVz2MsTjuz06UNnetglA+x7nvAfDoR
 S/kC86c81yqg2s/+qfKnVqxpafh1B/nk/vQsR0pPemYrE/nMEistUcfjZ
 YSqiFqxbXY4tZ7LADdxnG6qwQbNtudWEhTiP+ix8sKH4Rd7ll46T/727K
 BA92/VK3AyIqu3HzAhJ4P44kqhfVS0gq2Tc+0iVWpie+XA4FaQFIMxvFt
 hew3FfgeY3kcW9U33o70tMEA8UIr2wwkVuwYRfk4WtzaDjdDmnDJHchFO
 xzLLN6hpVvcwWW5IBPZPk4EnFED72SO2DimKElVwmLcUlvoBgH1PrC17N w==;
X-CSE-ConnectionGUID: +VPsoSNATiKH2htFSjNEfQ==
X-CSE-MsgGUID: ZJYqtP8xRiikCRyAUStgLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6387711"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6387711"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:14:09 -0800
X-CSE-ConnectionGUID: G3XuwZnwQ7qiU8EO6bogBw==
X-CSE-MsgGUID: KkyRyggUT1S3XjSO7GoQAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17584891"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:14:08 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:14:07 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:14:07 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.65) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:14:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ksSVcey7a6VM7sG7gp4ulgSHTxR5iGSSOWDQW2SVjEspXOTOanHKjTQQ9KYo/OZGO8uZbISz9bbPYR4iTiNjbdCEZQQZ3O+b7+YToGYf30JRBR6HWPgI4C3+owNYPsiEMmn2utHdCrZ+79Wn+wQbjX1MMg+16/k2u2/kpXDbWECb46K2EV5jIqP2WFk0DaNbIaVyamqe93hZZuNwtr0ZWFpG9rSRtOh8Rblyq5OJCj36/fTUdoy9q2kI1a4QxXKwCqq4NZuHK6myYLjoAai/67h1JOZVQ+h+hNpIt2hvmqY3mVfh8EdmCu9f0Lgw95enx/pBi6w/n6g2dYOkFgQr1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CrkEjFB50GAByodsiYrXPEocpdXCBtjQvnv++5YsKWI=;
 b=u2VHowUfM6gdigAo4XimsXPAe7kyHNsq7s/uqB+dBToxOQYHJGMlFTzqawrcKo1eugi2IIsmZhyODwtEhXdEzZkCy57+YNJWCQ+C4qtNfpJYZCIdRYh56UxDsbhtoK8c3pk8akmWVZBPOqjy+Rnj1qEONdzHUh0u3PQWUHu2PjE+J6d6ajG421ttJZPcZgp9gFzyYtgWKXtd+HmJpvHPbkChWwdyVpA99s5teKYCj+lOG2B1uD6ldXvwnZf8vBq9pGXU0BI7S1qFgYcgB2jn0Lgw75a+Izgif1YZqh1YNbHowjrA5L4XPR8PLmTAJCsL7BNuF8kX/9wCPd4UHBzi4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by MW3PR11MB4588.namprd11.prod.outlook.com (2603:10b6:303:54::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:14:04 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 13:14:04 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v2 13/13] drm/i915/ddi_mgr: Enable dynamic DDI allocation
 at load
Thread-Topic: [PATCH v2 13/13] drm/i915/ddi_mgr: Enable dynamic DDI allocation
 at load
Thread-Index: AQHdhoGpbx0TxawgUEqMta4ZDUPze7dfsY/w
Date: Wed, 16 Dec 2026 13:14:04 +0000
Message-ID: <MW4PR11MB6570BFECD63F7DE08D79BC78EF5E2@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-14-imre.deak@intel.com>
In-Reply-To: <20261207192418.1584765-14-imre.deak@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|MW3PR11MB4588:EE_
x-ms-office365-filtering-correlation-id: 7012896b-049f-4f96-39dc-08df5b76757c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|3023799007|38070700021|18002099003|22082099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: NL0tbQTNe6+pAHGwhcrcUeh9Ve0CKpEFgV0O+ppttfz0tEEag/5r/9ere0PeoIrz8TVYV8Ava2y7V+P1uW+naT0+VLrc/5oUHw1lq8QXU3YCuGhUgMw1Pn4t0EITGLUkMHpAVrkmhmhj8ZTS4cmn7sCgXGr3Fl9f8dSfsGxGR/2ADUOeMIZZCxqLK/3L3vEfMDwDTR0Bf5Tw9k4zCDD34rnfDktvX+K0iAVMTh/eyiVTPz80vKev2EiqH/ntMlk3LwEBv32Z0UyErboQwjmLmCple0tnSwUEUWmEZTfWTw2DbJ/mdcpcAYofvxFRU4fh2dc4vSsEVwzQSuBXsgrF2ucQZahSDW4d7gVzFr5kjDvQXjV3G8OVAyyeWP5o7aUge4KuE5enH07asFDQett/lFB0N2Ared+Q0+dj2K5LKkbR1bwul4ZjA7vsb3CwMJJvgsKEU5t/Aotec2KHE4pUbZR29eAJiFe76XCakNAP5Vhs/kOPgR74Cp7t2g67I00cp4sKW2Ns2WyDZ0E5TezsTHs0GzlUDKoCQ7P+9TXQFifJh+AwZH3xWDUeMnGHrCPg5lARxHwnV3T1lq5FII/XfERv1PhNeNTgudU3fPHhxgrH3KREnsXsNzP9PTfI0YhergwGRgWIXGn7D3nHnT8bUPTkT1JOmeaErhEOkL6jULqhoFNOq7E6beZD+sOM2nAmH4DWsuHh6p0Hfm3oaUnFpqPhGkVbSicWaJT2LHlFxBE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(3023799007)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YVo2Q0NWRVU4cEtTTnVockhKRHM5UTI5WUdGT1ViWUJZcXd0am91T20vanlY?=
 =?utf-8?B?YjlKKy9DUnFpRlBrUmtTRkR6TVZlaG1vOE1zRjhSeXh1dm96UCtxVzR6Z1kz?=
 =?utf-8?B?cEtQdXptb1pFdndsZXBTU1FIT2xlZ3lXeURnSGt3UGt4TjVHSFc0bmlFeFFC?=
 =?utf-8?B?S09TenZDV3p5K2NEMmx0dXZSMUh4QkMvK28xSWxmMnpXckJrOFRDbHpBYkFw?=
 =?utf-8?B?RTBSTFNJek02bkFzM29vcW5HZUkzWUR2bEwrMGtMUjBEM20xOC9uNEVjbmZG?=
 =?utf-8?B?dWNIa0FPQzhTMXc3R2REVDFjM0I4akFQdTFnM1UrdCs2QURQMHNwakZuS3Rm?=
 =?utf-8?B?VmJQSFVGT3psMU1xU3RmU1pFTHlKOEdXajBRTm5NQ2ZEdjY0V0VaVklLM3VL?=
 =?utf-8?B?R2Fpa3Z6OGdLUkprRFJRbW1uSXhnTE02YUVMdmh5NmxVaEpySVZPSWRySkZT?=
 =?utf-8?B?SDlNYk9UTU94RDB2cDljYVBDRlBPSXI0dE9MRGwzdGxDdlliZDhXcDc5KzhW?=
 =?utf-8?B?ZzZSQTMwUUJHQjRwVzBjNFhpZ3dDVzRCOHBDVWpuWitIbzJnZWlUL3BvdlFa?=
 =?utf-8?B?Y1NDQ0g5bjA0ZkJEdk0wL2ZJQVFnMndMVXEzVVVNTkhVVUJOR3l5LzJxamho?=
 =?utf-8?B?WmUrRVUwOWUySWdYMlJ2OFN4OU5XU3VhaUlQYnBTeHdmcmpzSHhTT1FXMlRW?=
 =?utf-8?B?bWFSR09Bcm5ORlY5Y0QrYW9Xb1dYdjVoQkZ4dW5LVUpid3JFU2lSMWt5bll6?=
 =?utf-8?B?YlJ5MTRXc2gwYm4zYWtXVmo3eWJUV053NVJhcVM0SmlVeDc5WXp3RFNBZTEw?=
 =?utf-8?B?dFZ4M0pnTVJTa2w2ZFVrNG5OKzRhRFBrU00ydGVNS2tYY0dOU1RFNkprUzN2?=
 =?utf-8?B?WkVPU2dUU09TdGEwYm16UDNjdjl0T2kyQmlGUTI4SFIvMmRlWmZNS3ZrNlc1?=
 =?utf-8?B?MFJCeFl2K1N4SjYvMmI4K3A0dU9EZ3l4MGJVdmx1QlZwVllWU1NtVEZ5K3hO?=
 =?utf-8?B?SnNQQkZEMlhYSFRBZWhObnR6ZzN5UzlGejhhS2ZoaElNRTFQbi9qWUllcDAw?=
 =?utf-8?B?T3k2c09ia0t6VUJKY2FFejZJYmhnNDNnb2dmaDhxbU8zVE5KMVlwNS9rcDhk?=
 =?utf-8?B?K3lhd0hRMFZWOFdNMzlMOXFKZ1QyWlEzekJHdEEzaUdkSXgxSVpTdFZJNFRO?=
 =?utf-8?B?VlpEZUZPbmxKSjBYK0piaDZTbE41alluNTdVZDlPeVZEMnZBWkcwSWNxRjNU?=
 =?utf-8?B?VDQ5STR3azcwSGRLa1NVcjJEZ0Vkd3Q2ZjFTY1FId3JBck0xSW5ibjVuN2dU?=
 =?utf-8?B?RzZ3VHNpbHV5Yk1WQUNlYUdYZzJZMkpxRWdZc25lRmNNMVg5dEF6Q09Rd1Rk?=
 =?utf-8?B?RnVxSFo1SFhGUy95MGpiWWs2T3FpUUd1TVRTc0lYUG5xbGYyMUhhamEydFdh?=
 =?utf-8?B?YUNKUkkzbWV6RnQwVW1ZZEE2L1dIV28zbC9uMWVrS0ZEWHlnMEhuQXdlSmlT?=
 =?utf-8?B?M1pIQmkvK2tMcHRCYU12WDdXMmxmUmwrc2VKaEY1SUFCLzVmbXNGRHptQ3Jh?=
 =?utf-8?B?b2JEOE5jZkRNMzhiSWRHTTVDcmZqS1BzYU9pQ05nNnk1MHY3Ymk5SHNHVGlu?=
 =?utf-8?B?UmF1c3JzK3EzMVhsTHBOZlUxWmZRL3BwYzQ2d0d4cUp5bjdMNmdNZVFtUEs2?=
 =?utf-8?B?ZldnMHIyekYxN3BWaXBzVWVXR1dDdkhJOStaZ3pYNjBkS2dZcWhkeGFLZmdj?=
 =?utf-8?B?Y1d1Y01oSEtucytaTGprM0V6Qi9ZR1NFWitLV3ZCV1hxL0lUL3NhUFBleTBw?=
 =?utf-8?B?RXlOcVZFbkhUT200TWhVUEFscEZTWXhjaTZpUnZ1SzBDNHhFeUZlT0NlSWxC?=
 =?utf-8?B?NURnd0MwSWRCN00zek4zdTk0cmZwbURUN0RIS3JlbDBVOUcycUw4N2NuVnlE?=
 =?utf-8?B?dW1YRkRGQ0M2M0NMQWh4NFNFVEJtT1c2NXp4engyYU0zTWZsNkJ6ZFdMN0F3?=
 =?utf-8?B?SFgvMnVqcDk2RlVPWnYrcnlVeXdRZ2VacG10NFZYUjdQbm02N2FVYTcvM21X?=
 =?utf-8?B?WUphWlJYeXlkSVNiRWxSYWMvbG5Pb05xVERFeEVwdmNYRUtOUFcvT2FheHNS?=
 =?utf-8?B?c2d4VFB0ZDRDR1lRSHFhd1VRcmNSUVZiUis2aWFaT0V1VjJ0SkRHcnNLcVhH?=
 =?utf-8?B?ODkzZFB6cDVLaGpsaTlVSmtTaFg5UUFhb0kyMUVCcnhJZFNrWXZUWWJnNGZz?=
 =?utf-8?B?OXJWb2k3dThCMG1pT0RKQ1NFQzBNVUwvZXBhdDlJN0pxenZSRk02UVFaWTFj?=
 =?utf-8?Q?l95GrAPD3HLwbt22Y2?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ix7N8zFSaPf0qs6x0l5+p3HfjB9NfSrjj1kKUGiYbSEkC8xnx8M66F0hF2eM44gyEAlkT0IKA63fy9myxZimjXuP9hpf70RQVQTvW8nDyjLbZus157Z3DLDZk5fy5mKr7JqXrdGh7YBXqUvk4Kup3jQQvW7iNi7dsc0JrqUTjzaH7ccnEh+nE/ah9T2VwEO4zeEMzxc/yz9qa6nvi3QVcEombUqu98gvkbCdGnbG/JVxMzgNKshocTqFrrWqG/+/I+/YyVOVkRyuGcocwwdgFjDgGPMymhdrXM4H3wMDIC7UMO8ZGtsuhqJkpWPfOK1tapDg1fTyaG8JdRvMS0mhmw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7012896b-049f-4f96-39dc-08df5b76757c
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:14:04.4967 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FO6N69vuMOYWHNShoFR2+bC0C8zKfPyDGrHFUhehOM+8t0wnf9bPI1njx4WtaExbRQpoJvUn8TWVornsnSNoDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4588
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC1nZnggPGludGVsLWdm
eC1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmIE9mIEltcmUgRGVhaw0K
PiBTZW50OiBNb25kYXksIDcgRGVjZW1iZXIgMjAyNiAyMS4yNA0KPiBUbzogaW50ZWwtZ2Z4QGxp
c3RzLmZyZWVkZXNrdG9wLm9yZzsgaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFtQQVRDSCB2MiAxMy8xM10gZHJtL2k5MTUvZGRpX21ncjogRW5hYmxlIGR5bmFtaWMg
RERJIGFsbG9jYXRpb24gYXQgbG9hZA0KPiANCj4gSW5pdGlhbGl6ZSBhbmQgZW5hYmxlIHRoZSBE
REkgbWFuYWdlciBiZWZvcmUgR01CVVMgYW5kIG91dHB1dCBzZXR1cCBzbw0KPiBsZWdhY3kgRERJ
IGFsbG9jYXRpb25zIGFuZCBIUEQgc291cmNlIG1hcHBpbmdzIGFyZSByZWFkeSB3aGVuIGFkYXB0
ZXJzDQo+IGFuZCBlbmNvZGVycyBhcmUgY3JlYXRlZC4gUmVjb25maWd1cmUgdGhlIERESSBhc3Np
Z25tZW50cyBhbmQgZW5jb2Rlcg0KPiBtYXBwaW5ncyBkdXJpbmcgc3lzdGVtIHJlc3VtZS4NCj4g
DQo+IEZvciBub3csIHRoaXMgZW5hYmxlcyBvbmx5IHN0YXRpYyBsZWdhY3kgRERJIGFsbG9jYXRp
b24uIExlZ2FjeSBERElzIGFyZQ0KPiBpbmhlcml0ZWQgZnJvbSBCSU9TIG9yIGFsbG9jYXRlZCBv
bmx5IGR1cmluZyBkcml2ZXIgbG9hZGluZyBhbmQgc3lzdGVtDQo+IHJlc3VtZSwgYW5kIHRoZXNl
IGFzc2lnbm1lbnRzIHJlbWFpbiB1bmNoYW5nZWQgZHVyaW5nIHJ1bnRpbWUuIFJ1bnRpbWUNCj4g
cmVhbGxvY2F0aW9uIHN1cHBvcnQgd2lsbCBiZSBhZGRlZCBpbiBhIGZvbGxvdy11cCBzZXJpZXMu
DQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBJbXJlIERlYWsgPGltcmUuZGVha0BpbnRlbC5jb20+DQoN
ClJldmlld2VkLWJ5OiBNaWthIEthaG9sYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0KDQo+IC0t
LQ0KPiAgZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RyaXZlci5j
IHwgMSArDQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykNCj4gDQo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXlfZHJpdmVyLmMg
Yi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXlfZHJpdmVyLmMNCj4g
aW5kZXggZWUwMjdhOWQ3YzNhOC4uMTBmZDQxNmFmYTUxMCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RyaXZlci5jDQo+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV9kcml2ZXIuYw0KPiBAQCAt
NDg0LDYgKzQ4NCw3IEBAIGludCBpbnRlbF9kaXNwbGF5X2RyaXZlcl9wcm9iZV9ub2dlbShzdHJ1
Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSkNCj4gDQo+ICAJaW50ZWxfcHBzX3NldHVwKGRpc3Bs
YXkpOw0KPiANCj4gKwlpbnRlbF9kZGlfbWdyX2luaXQoZGlzcGxheSk7DQo+ICAJaW50ZWxfZ21i
dXNfc2V0dXAoZGlzcGxheSk7DQo+IA0KPiAgCXJldCA9IGludGVsX2NydGNfaW5pdChkaXNwbGF5
KTsNCj4gLS0NCj4gMi40OS4xDQoNCg==
