Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B746C606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 06:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ltR6idWH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71EB110E40B;
	Wed,  9 Dec 2026 06:24:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 650F510E40B;
 Wed,  9 Dec 2026 06:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796797468; x=1828333468;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=Ov3tf3nXm7J7SB4GxGOqkYnWuC84f2ZqkCxb1VyODyM=;
 b=ltR6idWHqNxaZaW8sCK4xLrZhhY9nzDpo7trvfvHKhhNGeUj6N14dZe1
 x8ooMbcFEX/xJ47Efq3DS5YEeTyYJJem8pFoxLHT5hMxE+cjgMPi/cRbT
 kRZZItnTALLtxDhFPKxqXIOwgYDFaErm6JmDtXoLv/gBPbxr9WymhAAE9
 haDkmT+9iTDIEFOtrfC9zPBImquWiLBXu1TvjjevV0c/aIcl1KkL1Lr/I
 4NIgJ6Ge/YtaU2dJw7hOPUNDF+0FHL35GQFkmSNhp5tch0w9jhOgPrmjk
 8g6Y30rJKG9YgAqaXd9IICk+U06iRMjdry6Q7+7mSMGsRia0YRi2vmj4c g==;
X-CSE-ConnectionGUID: Ve2jXy0gRLqcrQCxlfllVQ==
X-CSE-MsgGUID: HggTOc48Tp+N+xxkto984A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5646202"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5646202"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 22:24:27 -0800
X-CSE-ConnectionGUID: ZydNvSO2S06EIRro35xQ1Q==
X-CSE-MsgGUID: MRrC0R3MR/qyI1RxOxB2fA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15097108"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 22:24:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:24:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 22:24:26 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.23) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:24:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sauwg/3CBHJkcyIQPy1zgk23dWLBU6ocsnrZoNthstPoI+X1qcWIeB8cAPSwm/F86lIHpG2/7JTVVzrGLYKzaIErhUHMwxHEnwyM6PWQO3zJOK08HC/YMVa8kMYG43ZD2v/6EkQYjQFfrDPMYlnXSW7tuHtu8+tZF647TvjeqWjdt+ISt6Q/64uh+VmZ4u1m3kfPR1nu+6AK04mHXLFtOr89fW2Xea6M/zuMz29a+vFwt+I82CYpQJU1cwm8venmeMjjGteId6lQE/4D+UKFNOevoRsLqd+gCjHVwDctbf2AWNdV6ZTflCd96odKilaIl5fqqsXxDYiVvY4T4CmSPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ov3tf3nXm7J7SB4GxGOqkYnWuC84f2ZqkCxb1VyODyM=;
 b=Z4bx7snm3ogVYP+ciSkjGKbLrvJfoG6SpiuP3W5y3QEGt4ToLsRkeIB0dHIOyC/dGIioMHY50OHcBI/7FGHs0R5AVhexmmMH5fAyHpaf6P5S6fp9yeA1+DOTJQOYRh26cADJWy+dkH2MMjfqXDMZxBFbehJqZ+S+7V0HosYWFzNYAGXKbQJ04liLtNGYTlff33d88wdumLmObY2qwItpWQ8CznmdBgiHn/FlrPmzj3OKKouU4mzRDCQ2qqQ4yQdGgNgygmfHEQvJF7lI9uBevOT8by4f1jKK7sz0d6VDFBjym0SHvj2C37vJdvaxLqP0b7xMV3vT3vmKAADCfZrCYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 BN9PR11MB5244.namprd11.prod.outlook.com (2603:10b6:408:135::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 06:24:24 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 06:24:23 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Kahola, Mika" <mika.kahola@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
Subject: Re: [PATCH] drm/i915/psr: Allow PSR1 with joiner on display ver 35+
Thread-Topic: [PATCH] drm/i915/psr: Allow PSR1 with joiner on display ver 35+
Thread-Index: AQHdgzGbVEAHJekRr06XMQEkHptu+LdTLD6AgAEZOYA=
Date: Wed, 9 Dec 2026 06:24:23 +0000
Message-ID: <453fa13c280cbdd1e7bd1e24555c9fdfabeeb778.camel@intel.com>
References: <20261203142101.2040686-1-jouni.hogander@intel.com>
 <MW4PR11MB657036E86D1FA5B9CDE4A4A9EF562@MW4PR11MB6570.namprd11.prod.outlook.com>
In-Reply-To: <MW4PR11MB657036E86D1FA5B9CDE4A4A9EF562@MW4PR11MB6570.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|BN9PR11MB5244:EE_
x-ms-office365-filtering-correlation-id: 1fe8fb72-4b7d-49b4-3dd4-08df55bd1101
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|38070700021|261026140227099003|56012099006|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|18002099003|22082099003|4143699003|11063799006|10067099003;
x-microsoft-antispam-message-info: wN+EF+7UfLZEj6NxlfvHbmDoXTHwnF9wPShZVgS2ak5shwgkIQRxB/PmCwEDdI+Z4BXQRm+QVTuy6kkSxGUX7pnQrmDs+eXT2v2smp1vTS9NfxArOYN6ysYZur6cmTm+M64PqnlPOw3C8bxhtof78PodNaMrPuHfKMxsfERnaM7yEQz38CKxlpBXim8tu4AqyueNMMmuBM1rwbRIVf6Vs2Qmj/Y6ge/V0ELnJub/8SOYSjcYeoLZbn4zbR71YVaBbwXQuMxzHn1/Dk5sNcnFFm1svtB2vQ5jRMaO6hiou0+zpQiiLeTXTzG2r867BqZHkmAHxZPxYB2kNvyLLgO/myCcaIEl9kS8wISPWiQeXUt9bBF3YSiKK2D4AjkgakQ76ygYudP38wn6WRMRGbFUF3lURM8wWRfOFwrfbg52msq64+VX7lwCFNRz5d4K0wNkwAqMLwZh+jCJO4EPYGr7MaRcBVbpz3zaOixYMAybo6IBYDKnDVpJIZwkDZM0rxMwtvu4g5q/+FlH+pfdXLtYTz0dsEfMf7jsxD0bwJ0wk74Or+m+K35qWNTrIFkiMQlUDWIRiEU3ztHNNz9e3GVWlovCtkaESf+EMsbqCC+v2tdGiWPPCTP3cK7mDxab13yF8jCU4YnJjYqKyqyFFCqx5MtLlC4qgmjS1AwfvPMg7ibvro8H0MCYr57wvCDHcSpIYsVhChvLdFy+vPSltprWIblfVDBmezVpNGLzKiqDKK0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(38070700021)(261026140227099003)(56012099006)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N2tQdHlQaGg3RHNaNjVDZjVmNlFGZHMxNTFOV2cxTWdyLzZGc1d3ZFd0MDJu?=
 =?utf-8?B?QStsbHRGQm1oeVlFUUN0UlQrVFQ5RncwZExBd3h5b2h6SSsrd2xWOGgxTmlh?=
 =?utf-8?B?QlZESzJrd1pULzdVNEdUZEtBUEtEaGVhYnVxZWtLdU1rNnAvaGtqVW5vNWV2?=
 =?utf-8?B?SUwxM0pXM29mN0Uxb3ZSQXVDTUUzL0M1RjB1bjNNOFpTeTFhTzZqR0VEdGM1?=
 =?utf-8?B?L3VZaDNEeHZTUEkreHBXb1hMc1ZIbzQ3NDY5YjMvVytGZGVvNnhBVnlOa2Y0?=
 =?utf-8?B?a0djTlh5L2xkeFIvOHlMckVYQVUvM0FlK1NIaTVEZnF3Tzdpc2lTYndLKy9R?=
 =?utf-8?B?MjBxbmNMYmFkZmJJU0d0VHJhemV5aFJzMG1oMW8wam5YUExhb1B3RXYzWmU3?=
 =?utf-8?B?SWxJOWhCVkszNWlVa2gySWNnTitKUHVTcitWbXZZZW5uMTNaNTJnZm50V1VM?=
 =?utf-8?B?ZW9QMUZ2bTREdDZtZExlUzE4UlVnU3hlK3ZJb2NoVXZHUDFERmVrbTRVU1pM?=
 =?utf-8?B?TFE5OVRrUy9TQXl2dXVESkZNV0NpR255a2d0YTQ0dktSNW15RmlhU21tTVc5?=
 =?utf-8?B?RWdSSUFHa1ByMmtKMCtPZ0Fza0FSRXNkRjYxSlYrckNPVXhkZE84ckZlVnoz?=
 =?utf-8?B?VW1rSEw2UisyUmtMTGNTNUw0bGhBaDhEbUNva0I2RS9TUDRQVCtnYU5hZ0Q0?=
 =?utf-8?B?SzkvQXdHekd6Nzl3dHMzWnUwUHB3T3VIejVNNnFuWitVUnZEczZmdk03KzNR?=
 =?utf-8?B?VkhVVG9hSVoxbWFOTkRXRExES0dKZ0dDUXFXUVdIdkFWSDUvejlNREtrdy9s?=
 =?utf-8?B?TU8rT2JxbitMSUlpOEJtQ2hhQlZlWG9yTzVWVEoyV2M0dzVEdncwUTdIMTZE?=
 =?utf-8?B?RHJFOVZnK2pzNWM4bEtoK2N3bmFrMGhSdm5SWE5Ob0M1anhKZjMvbHNoY3g0?=
 =?utf-8?B?S2xaRldrckRyT0taRkJLNXkreGViYkVMWXdzUHhrVVBtTmlBaFhMS29yOGlJ?=
 =?utf-8?B?cklnaFd1N0Fmb2ozSW0za1M4WkZFeUxYYXI3L0FWeDdwOUJ1RnVqQXhKQ1l1?=
 =?utf-8?B?dmtwTG5MRWRFS1gwd2I0MDBxTlFBMHB4N1lHMHlZN2FJV2pIbVpERXlFbXRm?=
 =?utf-8?B?OERQNlMyZ2tMSzZocUdZS1hTOUpLcUdubFVtQ0ZQekpyNlJDMDNiZUN3Q0Nz?=
 =?utf-8?B?TXh6K3piMGkwTDZpTVIybm40YW5LNjNHdlJwbVN5UWNkMnpHbUhBdGg0allv?=
 =?utf-8?B?elkyS29OS1MwRUpsS3ozR0dKaVp2NmxEUURzWkluYmtNSjkxamYwcXQ2Wm9Q?=
 =?utf-8?B?Z1YyVlNnZDdGODF6Wk92UzZNM2ladjJGaEVNaTRTajhPSzJYaTRTdm9YUG5T?=
 =?utf-8?B?RUhjb3lHS1cveXkwcWZERnZYenBRaEpqU2lHWGh1bjBrcjc0TGdmMnhPSnRY?=
 =?utf-8?B?SVRCbEp3REIxUnFIVU1xcmNWd1E0a1g2TUhxUDRCdUVyZ0lKbHBMQmRhQW9N?=
 =?utf-8?B?WTVTWExqMDBGMGM3STlWM2RPbHdrN0VNQ0UyN0J1UmJZWFFuRE55MnBBeXNJ?=
 =?utf-8?B?blRuSkVKVnQ5dno4Qm5VNFUxN05xemdaUEhxNkdWdkY2RjBvN3M1eDltb3Iz?=
 =?utf-8?B?d3dqVDhRWGhBU1NmQ1IxU0RnM0gzMnU0QlhPRnBWS3RuTDl5S3F5RjN6N0JF?=
 =?utf-8?B?TytQaDN2ZkxuU2VBdFdaMkFpemRaeWpUMmJkd3pDLzFTb3QwSnhQNnlxV0FR?=
 =?utf-8?B?MmxyTzNsOTZJVWNTWlhBS09TNGFRdXY0ZlBBRTdPakpQYWhmenJZdlVLTGpS?=
 =?utf-8?B?eUk3b2FHTUhVTUlDMFk3alFaTEU2RHlIbkxmYTIvR0trSTkwQ2FoR1Y5aGpR?=
 =?utf-8?B?dEgvRWRCNXJtNUk1eHlidGJwckFGVlozdllwUWlxR1NLWStVTzJIOURyaUU4?=
 =?utf-8?B?SWE4Qm1PaXVwbTlmK2J5bGlwMllZRklOY0JEVTZJWEErNlBYOXl3cTh4MkpR?=
 =?utf-8?B?MlUzS00rTWRDTlF2MURKVm9va2lKTGtvZ3N6eE9lVTZSdXl2OGdBN0lUbmF1?=
 =?utf-8?B?ZVM4clBOcWN5TTJRNm9uMzlMTHBSdjBzL1o5RXlBUzhQa1E4dGJNZ2RvQUVl?=
 =?utf-8?B?cmZWQjlvRXBYNW9yY0N5UkxRaG40ODhsQkFXVXM1dG5qYVRsZDc2SVVvRHhj?=
 =?utf-8?B?d1dlNXd4cW43ajNTTFFUdnZZQy92dmZmOC9mMnc2TzFmS0p3OC9TOUl4NmVD?=
 =?utf-8?B?N1JjTFNXWW5GUjdxK3Z4SGxHU1NVVkFZU2NKY2Z4eHFhS0dEQnFEQkV0S0pQ?=
 =?utf-8?B?Rjd2Z1hvM3JpYnRhZ3c0dm11bUhwb3Fqci9UUVpWUlIrWk1iWnI1UTJNSHVl?=
 =?utf-8?Q?jJjVXCz9U9YKo4Ws=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F7DBB0E2D39AB94B91B77CAC410A7669@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Tq/g5eB8GbFSqJvHqjebOZBqXNz/4oR73JKscU3/QKulpvTbVJ2LZVx4PD86Y2TtJ5LlDid3HxHcJHvFDviPjWPAFm+iYUgzstuPsxy0+cEERJuIIgTyLgv98jnOnIWnnWcE1Oqg+eGkFGfYZn9tgAbFh/sf2gbi3snEGv61o8vZNx7ltdzigpKU8xRcMHeXbvYijgbAKUSmpnhPNIqD+e2XmZHs9GdhEDLHGUoInIA5xUIoQDogV6ACN2gK5z/29YUC7Jkxr17Z8OMusm0fgSbvMOASejBYcJKJDppgvcOvIlXhKCJotlCIt1icrOzdhTtCav5Hb2BXgrniO9kB5w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fe8fb72-4b7d-49b4-3dd4-08df55bd1101
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 06:24:23.2093 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NIGdWcGy3m4T3hKZUt/e86A0jeCakuQaad501RpbkFNHrLVo3DsITivLNFWPGcOK+D0A5XHlEA5wkEzf5or59uWiLv/cGU3CSGynPSyOuGQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5244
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTA4IGF0IDEzOjM3ICswMDAwLCBLYWhvbGEsIE1pa2Egd3JvdGU6DQo+
ID4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPiBGcm9tOiBJbnRlbC1nZnggPGludGVs
LWdmeC1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmDQo+ID4gT2YgSm91
bmkgSMO2Z2FuZGVyDQo+ID4gU2VudDogVGh1cnNkYXksIDMgRGVjZW1iZXIgMjAyNiAxNi4yMQ0K
PiA+IFRvOiBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBsaXN0cy5m
cmVlZGVza3RvcC5vcmcNCj4gPiBDYzogSG9nYW5kZXIsIEpvdW5pIDxqb3VuaS5ob2dhbmRlckBp
bnRlbC5jb20+DQo+ID4gU3ViamVjdDogW1BBVENIXSBkcm0vaTkxNS9wc3I6IEFsbG93IFBTUjEg
d2l0aCBqb2luZXIgb24gZGlzcGxheQ0KPiA+IHZlciAzNSsNCj4gPiANCj4gPiBBbGxvdyBQU1Ix
IHdpdGggam9pbmVkIHBpcGVzIG9uIGRpc3BsYXkgdmVyc2lvbiAzNSssIGluY2x1ZGluZw0KPiA+
IGZhbGxiYWNrIGZyb20gc2VsZWN0aXZlIHVwZGF0ZS4NCj4gPiANCj4gPiBCc3BlYzogNjg5MzQN
Cj4gDQo+IFJldmlld2VkLWJ5OiBNaWthIEthaG9sYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0K
DQpUaGFuayB5b3UgTWlrYSBmb3IgdGhlIHJldmlldy4gVGhpcyBpcyBub3cgcHVzaGVkIHRvIGRy
bS1pbnRlbC1uZXh0Lg0KDQpCUiwNCkpvdW5pIEjDtmdhbmRlcg0KDQo+IA0KPiA+IFNpZ25lZC1v
ZmYtYnk6IEpvdW5pIEjDtmdhbmRlciA8am91bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KPiA+IC0t
LQ0KPiA+IMKgZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYyB8IDkgKysr
KystLS0tDQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9u
cygtKQ0KPiA+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX3Bzci5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bz
ci5jDQo+ID4gaW5kZXggZDNjN2QxOGZlZmY0Ni4uNmM2OGQ2M2EyYzU1MCAxMDA2NDQNCj4gPiAt
LS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+ID4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiA+IEBAIC0xOTA5LDgg
KzE5MDksOSBAQCB2b2lkIGludGVsX3Bzcl9jb21wdXRlX2NvbmZpZyhzdHJ1Y3QgaW50ZWxfZHAN
Cj4gPiAqaW50ZWxfZHAsDQo+ID4gDQo+ID4gwqAJY3J0Y19zdGF0ZS0+aGFzX3NlbF91cGRhdGUg
PQ0KPiA+IGludGVsX3NlbF91cGRhdGVfY29uZmlnX3ZhbGlkKGNydGNfc3RhdGUsIGNvbm5fc3Rh
dGUpOw0KPiA+IA0KPiA+IC0JLyogUGxhaW4gUFNSMSBpcyBub3Qgc3VwcG9ydGVkIHdpdGggam9p
bmVyLiAqLw0KPiA+IC0JaWYgKGNydGNfc3RhdGUtPmpvaW5lcl9waXBlcyAmJiAhY3J0Y19zdGF0
ZS0NCj4gPiA+aGFzX3BhbmVsX3JlcGxheSAmJg0KPiA+ICsJLyogUGxhaW4gUFNSMSBpcyBub3Qg
c3VwcG9ydGVkIHdpdGggam9pbmVyIGJlZm9yZSBkaXNwbGF5DQo+ID4gdmVyc2lvbiAzNS4gKi8N
Cj4gPiArCWlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSA8IDM1ICYmIGNydGNfc3RhdGUtPmpvaW5l
cl9waXBlcw0KPiA+ICYmDQo+ID4gKwnCoMKgwqAgIWNydGNfc3RhdGUtPmhhc19wYW5lbF9yZXBs
YXkgJiYNCj4gPiDCoAnCoMKgwqAgIWNydGNfc3RhdGUtPmhhc19zZWxfdXBkYXRlKSB7DQo+ID4g
wqAJCWRybV9kYmdfa21zKGRpc3BsYXktPmRybSwNCj4gPiDCoAkJCcKgwqDCoCAiUFNSIGRpc2Fi
bGVkLCBQU1IxIG5vdCBzdXBwb3J0ZWQgd2l0aA0KPiA+IGpvaW5lclxuIik7DQo+ID4gQEAgLTQ3
NjIsOCArNDc2Myw4IEBAIHZvaWQgaW50ZWxfcHNyX2NvbXB1dGVfY29uZmlnX2xhdGUoc3RydWN0
DQo+ID4gaW50ZWxfZHAgKmludGVsX2RwLA0KPiA+IMKgCQljcnRjX3N0YXRlLT5lbmFibGVfcHNy
Ml9zdV9yZWdpb25fZXQgPSBmYWxzZTsNCj4gPiDCoAkJY3J0Y19zdGF0ZS0+ZW5hYmxlX3BzcjJf
c2VsX2ZldGNoID0gZmFsc2U7DQo+ID4gDQo+ID4gLQkJLyogUGxhaW4gUFNSMSBpcyBub3Qgc3Vw
cG9ydGVkIHdpdGggam9pbmVyLiAqLw0KPiA+IC0JCWlmIChjcnRjX3N0YXRlLT5qb2luZXJfcGlw
ZXMpDQo+ID4gKwkJLyogUGxhaW4gUFNSMSBpcyBub3Qgc3VwcG9ydGVkIHdpdGggam9pbmVyIGJl
Zm9yZQ0KPiA+IGRpc3BsYXkgdmVyc2lvbiAzNS4gKi8NCj4gPiArCQlpZiAoRElTUExBWV9WRVIo
ZGlzcGxheSkgPCAzNSAmJiBjcnRjX3N0YXRlLQ0KPiA+ID5qb2luZXJfcGlwZXMpDQo+ID4gwqAJ
CQljcnRjX3N0YXRlLT5oYXNfcHNyID0gZmFsc2U7DQo+ID4gwqAJfQ0KPiA+IA0KPiA+IC0tDQo+
ID4gMi41My4wDQo=
