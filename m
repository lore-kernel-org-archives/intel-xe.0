Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DD7606A338
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9R82BcK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8A7510E9CA;
	Fri, 11 Dec 2026 14:51:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4DE810E9CA;
 Fri, 11 Dec 2026 14:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797000671; x=1828536671;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=VrUka6MNnWbS0icqQkVXA1gciGz6V5WiwAMhX+qNID0=;
 b=A9R82BcKQoopHo2+bpQZM++CRsBmozwWBVz2knzfOAsE3vCV1rfwBAjg
 3r8ZXESq/4uWCrgENP2gFdiqLrVpr8txZHHtqvf5CB7SlIk0OJmgx1Awm
 f/FGmYVSfVrom5saAjDCdVfCveJg8qUAaQQ/ASkkzNc+VMMUz1YmdZxmw
 tNEnIeklVgONQwNaXBLjJVEMF2H8HyF6KksfMtuNgwzi0jzMmEyWveqp2
 t9SargHsBPQgTARmFzSfDXSTEnP/NjMsSog/528VCDzwgGl7Hl3kKgCPH
 6OuczsfxYI8eIQ7KVUv4lfwiT+GUuTwYSX760Kssd6BKMtP7N+3OfivD4 g==;
X-CSE-ConnectionGUID: jOgaaHFLTfyj7aro51F/8A==
X-CSE-MsgGUID: bXPMc6+xQMiPI5OqeKGX0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5926051"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5926051"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:51:10 -0800
X-CSE-ConnectionGUID: snS0PXgYQtu2sNPxVnPHUQ==
X-CSE-MsgGUID: XV36oVLhSByde30YJr3rIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15648990"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:51:10 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 06:51:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 06:51:09 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 06:51:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SPXfeOmllOfUZjl3FLgWmPyRvrxyzjymR0+n+7DcQ1IQuUFz7/i7pTgU6ZnH09hHHY9rjmHGPkrvMrkB1mXmst2SRenPxTcGqtRPEr0UEjjdQeLKYzA6tm51EqV65ntWVnFu0L7Nt5U0kuacTu5UhvfStbG10QHJLeNpRSRN+AoLkS9X6lVFHL04ZlO2ruuS0X29BTayQvhc5xpFqNph6hxkbS8ADp8uVfvgCSEbjcIpO2Qo03rdo9rFN7SbRg8Ydw1sbQl5oWZaLOa9bMdoIH3NZuXjvRmsW80KHJJBMKxt/vSswLtvfr+zwRfmDaj9xlw+diFXpHK9EUvEWiBoaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VrUka6MNnWbS0icqQkVXA1gciGz6V5WiwAMhX+qNID0=;
 b=D3hJYcllAa5yDtpDwZay3cWsnuRyMaDy820UTosEhaebtJ6V76QHWLfklPtwwcu4YVidV8+6kUUm7f1vkiyBPsELPK08yxORgaUyG5QGCuU9nmtVm4atH1z4R1nokx7DVTHgF0rTUejCcb2/LRfYYPmeslVWyGiQhgVPSMXTv82EQESePmMAfUS6/m/auE8JuiE/TT/zMAYWUizKSOrskUVjA2s4NYOyYhLxvb6Bt0yptuKYkxL5/FGhboeaFsyLxs9jx+OYoxXuxwGUpC2JGBZKxLgJcwYrPfbPvr38NDdtMeknUj0p8X7LWPa1aGSqPoCQ6rhTirwKPiAeYXI3tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by DS6PR11MB455487.namprd11.prod.outlook.com (2603:10b6:8:52c::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 14:51:02 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:51:02 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v2 05/13] drm/i915/gmbus: Extract a helper for Type-C DDC
 pin mapping
Thread-Topic: [PATCH v2 05/13] drm/i915/gmbus: Extract a helper for Type-C DDC
 pin mapping
Thread-Index: AQHdhoC5hzH1Im3aLEKIN+OuLQCYm7dX8PbA
Date: Fri, 11 Dec 2026 14:51:02 +0000
Message-ID: <MW4PR11MB657017B4B5052657C5454D47EF532@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-6-imre.deak@intel.com>
In-Reply-To: <20261207192418.1584765-6-imre.deak@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|DS6PR11MB455487:EE_
x-ms-office365-filtering-correlation-id: d4cd1c31-d843-467b-1c77-08df57962d1a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|38070700021|56012099006|261102123227099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: 3WbvrYt+lH9+o9QmM/HgjCMlcllkeS5ckqKtaJ56NSuk3SZ7e542YpEdS8VwxDteIEs4OjVUoQl8oQHGMPsLrEqRYdl426R/w53OoWnuaT/2uxizZ+Rb8VjL6mSoF9VyiMAKhL5OkHIepOTXDc5vsdOw5oyWi2OnS8FIYNSz7JlUY2k5uGMBkVQRwwM+rKQo5rGs9hHpDcoVnCQKK/tBPsURI5pE+FaSnqtSswq0bBz0ZgQHWLfnps0Zi2wesr1dpA+lMJGriuX4DeDJZxiukQdjNOLR9bTBJZ/y8ns90NFkCV1muRnMzQWIYph38isyFchJ0+ZGcNuds30YiCN9hdhnUObUD7SueLsfWOOu5ZvzkmxfigRerm/ZpwUhx/fUaS2dSQ3Pn6dkEHln+okOVja6c0IN55F0LVHdsf3efhtIJG+4kenb/R2+VlkcRlFVgvmS2pa0nSCsut+/0m7ifRqRAsnUn2xwjMxsjywfC1+7uXEzNlOtr1e4Jvmh9RhvBwimSam9JydCWC1K2R3Mn+mEdSOCqdLwUdFk8WqzBJKxENNwA+82XfAFkyixSI2LHdQcyEiWOj3q1H7Kebd9b5V2ma8FlyWqx4im/4STzKJSXjCDyOZ4POjS/4YuOe4qA/lBM+NrTf4Ga4fgg7dp9elYvoZMSashyIS9Ba9Hu5phE/ptoxGchRTsKPS0F6MxcMdLw1IUku8fq4TJ0thVdhcarv24lC4V9tDG9lizUAc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(38070700021)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TitpNUt6YTRscGRJTGdvT2xLeW5KbU96U1NUTjloZDdjQlpwUE04akRhS1J4?=
 =?utf-8?B?ZFpiYktkOEQwdHcxYTIwSFJORy83empBdXRYYXVJOC9IbkZzckI3WG92WFRt?=
 =?utf-8?B?Y0xZU0U1N2czOHFuYVZIM2d1SVN5ZUpCaGI0WVcwTUJDalJxY1lrUGFrS3k2?=
 =?utf-8?B?eTJVY2U1MmlkQ0EwQVMzKzdIdFc5RVF6bC9yRlkxemU2VzhxMldqb2hWVTZp?=
 =?utf-8?B?dEprSDVDaHdmKzRkRjJ0WWpsVkIrQUFwT3FxR0swV2VlTUh5MjAzU0Q4cWJx?=
 =?utf-8?B?ZUpNOVBOemVsb3JTY3ZnUFlTWWhnaE1CWWdrNjA5aGNkNXRKalltSnJ5eno3?=
 =?utf-8?B?Qm10akhGbWtEUExBVUxCTUFwR0hUeXFrb3pWd1VmTWNDOGhKM0xmblg1RWJs?=
 =?utf-8?B?cHZTSlVZTlZKQjBoaVlyRGk2ZXlMQUpIeS8vK2UzU3NGOWJ4K1FUNjlFSlVS?=
 =?utf-8?B?eFlvWkZhZmtlTENTSmRneG0rUWU0Qmo3c2Z6b2Nhc1UzeGNJdGhzZ3UyY3pV?=
 =?utf-8?B?M3NEc1hSTjd1VGJqZGpDa2Y1cFZoQmJJNFZDUEdsSmZUR3lVbEdHTTEyVUk5?=
 =?utf-8?B?YWtZcU5Lb1pxMGtHWjlYTmpPVmxHc3JBY3FYU00zc3ZSK0pHNDVJdlR2WXBk?=
 =?utf-8?B?eFdleHAzazJseTBaK3pJdWZDQWZSUG5jb1ZPN2xUbGxtWURsanQ1UU9xTW1N?=
 =?utf-8?B?M25YQVA3ZWtjTC9POGtHZlpQZmNwdkRSMExRUEY4cU1jUWdNNzlFVk91QXpI?=
 =?utf-8?B?Tkt5YlRMR1dVMk0ydmRySzJIdWtweENKSDJmRlVCeHhHV1pTUWIyZ3pEY0Y3?=
 =?utf-8?B?TkFEdTdleW9seVNYWWswVFBWblRMUVNydHVSTzlwL2JWWFg4dGg2bGRJS2di?=
 =?utf-8?B?YTQzSEliZ21IdlVXalJLTUZydy9Gd1ZoSDI5cXNSV1RBT1lTOXkza2dqSnN2?=
 =?utf-8?B?YXRQYm5GekpCVXEyUk1MbExqRnUrb3d5aVdvOURpWDI4U21yeVRZbnBlS1dv?=
 =?utf-8?B?NG4xS1RLYkZXYlkvWm1DdnZ3dHdZQ1JxdGZ0YlV0Z24wTDN3TjlSaUdEQStX?=
 =?utf-8?B?OHpwdVIxQmxrdmFmb012NDQyN2ZlQ3psSTZKa2g5KzlzbzYzc2Rzc1FRcFc0?=
 =?utf-8?B?Uy9XUG9vV0k2WEpKL1ZPc0lmVDJzL1lnaVhjRkV6cThKTnlPKzlJci9INGdN?=
 =?utf-8?B?SlYxSlYrdExHRmJyc283UE43eDNKd25DcmJKb1I3bzhmZEV3SkQvRWJRNDM4?=
 =?utf-8?B?dlIyQUtQa2x4SmFXeWdqV1JzaVYwZVg3VC9qTjNFeVZvamtsZHJ3aEgyb1Y4?=
 =?utf-8?B?YVRoR2FSVHJ6bDhka0o3VUg3S1htcldaTmNRNjloV1hoK0dkcjhXV1MrV0hp?=
 =?utf-8?B?MXMrYUNOazdnL2Ixei90bXRyMlVWcENVeFU3bnRjczZNeG5CcStWT2UrUFZE?=
 =?utf-8?B?NjNldmR2WDlaVS8rVUVRUmV1WldXcGtEdktiN1hiVDZ6S3QvK25SemtOME1h?=
 =?utf-8?B?WkVZTzVWYVVMU2JiRWVza09jMnA2YlQ2Ri8vS3hGNHJWUXJjY2hjVXkrVnFw?=
 =?utf-8?B?K1RzTzJCWkFVUFlxMmx6M1R2cDN3L3FOa2pjVkhTemJiV1VsTjhPMFhWRWVP?=
 =?utf-8?B?aEs0NFIvbC9uZ0R6RE9Da0VCTldUNFRTbStSenN3QzhJMkpNRlEzWVc5cVZM?=
 =?utf-8?B?OUFzTFNkd2cyRUF0a3A0QXUxRmZVR3huV0w3RUxSU0tocnY3ZEV0VHdXWEZJ?=
 =?utf-8?B?cVJhSUFYTHNpdnJDYStSNjB1V1VYRTZudXBJOEJnWGRqRldGdzBEVEx3NkUw?=
 =?utf-8?B?ekd0bjhTWlBZUU04K3dTTndPYU9RMjFhOXJhTmZBWk1BUnMwWmhMZmY2U0tH?=
 =?utf-8?B?eWZhdWNZNEJTQjBEL0kyUzZmM3FtQXBsaWJiUTVtckI3N3g3TXhVeXQ1K0dL?=
 =?utf-8?B?QUpXd2RuOUx0cm1Jd09FeEZyN25kVjVReEJvaHFlbUhHRVUvOEtGakgybkJD?=
 =?utf-8?B?STRJeG9BMzd6OVFobm1YeVBzS0Y5Nms3eldPZFNUOUJpNGZMb2xqc1NZK1dX?=
 =?utf-8?B?K0YySFhFY28xNStYaXBXZVB0ck5WYTdHbnV5SEQ2NGg0UDNhTU1ZYWFhMHk5?=
 =?utf-8?B?K0cwQmljTGJ6cDVGbnFJaUJiWnp6bUFMMXFOdU9OOHhrcXRBbW40NmFwT2Ix?=
 =?utf-8?B?RUVWSXRmY2craDhNRXFHUW0xVlNqVTJCODUvL1EwR2ZxdXpZWjZ3eWJqWXhC?=
 =?utf-8?B?aFpRd1dia3cyOC9RQjBrR1VqYlAvajNrR2tMQTZrR0czbVJ6Yi8wT1hhYmxa?=
 =?utf-8?B?ZU55b2I4Q1lEZ0NrVVNZZjhSbUI4RTVhRnQ2eVdMTmQwRSt3L3ZSQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VSyPa9bwP82JJe78zahAKpdbACQQK2xI+4Uv7Lq5mffxQcxlZqUUZEeiHDxHuA1ECUKT1iklJkZg7zVZZLRHTDkK9O66D2qhQgmCwizUkZundXx/y0Q+Zs03J2v2HVGNuL2ee6WtcezcWzOMlLPn63hH42Zcaj1XOvdcXYCjV0qjYKlfGVIQlmddA1DVXguolWGugI0sp+puiInWFccGgaeOOqXvnSwmJVufvWSknFFEWAUaZaEA9al40veHyqlJYmba2pR34DiHLV/7nZv+rciBfHxL6hMk+9KVGGXPnzoHGoc78pNxenC7DdON/Y5V8PYzE1oEgQxETa9ZSv4E4w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4cd1c31-d843-467b-1c77-08df57962d1a
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 14:51:02.2039 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +lGIiTcQGn16Exg+1dxy+QTJyU6fv1Ug+c9EdJb7LK+39VEgv6mKFkpI6upxxkCv5WSEGsaTF9agbbuLbTkOoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB455487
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC1nZnggPGludGVsLWdm
eC1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmIE9mIEltcmUgRGVhaw0K
PiBTZW50OiBNb25kYXksIDcgRGVjZW1iZXIgMjAyNiAyMS4yNA0KPiBUbzogaW50ZWwtZ2Z4QGxp
c3RzLmZyZWVkZXNrdG9wLm9yZzsgaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFtQQVRDSCB2MiAwNS8xM10gZHJtL2k5MTUvZ21idXM6IEV4dHJhY3QgYSBoZWxwZXIg
Zm9yIFR5cGUtQyBEREMgcGluIG1hcHBpbmcNCj4gDQo+IEV4cG9zZSB0aGUgVHlwZS1DIHBvcnQg
dG8gR01CVVMgcGluIGNvbnZlcnNpb24gYW5kIHVzZSBpdCBmb3IgdGhlIElDTCsNCj4gSERNSSBk
ZWZhdWx0LiBUaGUgRERJIG1hbmFnZXIgd2lsbCBhbHNvIG5lZWQgdGhpcyBtYXBwaW5nIGJlZm9y
ZSBvdXRwdXQNCj4gc2V0dXAsIHdoZW4gdGhlIGVuY29kZXJzIGRvIG5vdCBleGlzdCB5ZXQuDQo+
IA0KPiBUaGUgcmVndWxhciBOVkwrIEhETUkgZGVmYXVsdCBtYXBwaW5nIGRvZXMgbm90IHVzZSB0
aGlzIGhlbHBlciB5ZXQ7DQo+IHRoYXQgd2lsbCBiZSBmaXhlZCBpbiBhIGZvbGxvdy11cCBzZXJp
ZXMuIFRoaXMgaXMgdW5saWtlbHkgdG8gY2F1c2UNCj4gcHJvYmxlbXMgaW4gcHJhY3RpY2UsIGFz
IFZCVHMgdGVuZCB0byBzcGVjaWZ5IHRoZSBEREMgcGlucyBleHBsaWNpdGx5Lg0KPiANCg0KUmV2
aWV3ZWQtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9sYUBpbnRlbC5jb20+DQoNCj4gU2lnbmVk
LW9mZi1ieTogSW1yZSBEZWFrIDxpbXJlLmRlYWtAaW50ZWwuY29tPg0KPiAtLS0NCj4gIGRyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZ21idXMuYyB8IDUgKysrKysNCj4gIGRyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZ21idXMuaCB8IDIgKysNCj4gIGRyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfaGRtaS5jICB8IDIgKy0NCj4gIDMgZmlsZXMgY2hh
bmdlZCwgOCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9nbWJ1cy5jIGIvZHJpdmVycy9ncHUv
ZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9nbWJ1cy5jDQo+IGluZGV4IDk5MGU1Y2QxNDg2M2YuLjRk
ZjUxODg4NGYwZTUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfZ21idXMuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVs
X2dtYnVzLmMNCj4gQEAgLTIwMiw2ICsyMDIsMTEgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBnbWJ1
c19waW4gKmdldF9nbWJ1c19waW4oc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXksDQo+ICAJ
cmV0dXJuICZwaW5zW3Bpbl07DQo+ICB9DQo+IA0KPiArdTggaW50ZWxfZ21idXNfdGNfcG9ydF90
b19waW4oZW51bSB0Y19wb3J0IHRjX3BvcnQpDQo+ICt7DQo+ICsJcmV0dXJuIEdNQlVTX1BJTl85
X1RDMSArIHRjX3BvcnQgLSBUQ19QT1JUXzE7DQo+ICt9DQo+ICsNCj4gIGJvb2wgaW50ZWxfZ21i
dXNfaXNfdmFsaWRfcGluKHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5LCB1bnNpZ25lZCBp
bnQgcGluKQ0KPiAgew0KPiAgCXJldHVybiBnZXRfZ21idXNfcGluKGRpc3BsYXksIHBpbik7DQo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2dtYnVzLmgg
Yi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2dtYnVzLmgNCj4gaW5kZXggNWMw
MzEwMGNlNDZiMC4uNmYwNTQ1NjM4ODMyOSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9pbnRlbF9nbWJ1cy5oDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfZ21idXMuaA0KPiBAQCAtOSw2ICs5LDcgQEANCj4gICNpbmNsdWRlIDxs
aW51eC90eXBlcy5oPg0KPiANCj4gIHN0cnVjdCBpMmNfYWRhcHRlcjsNCj4gK2VudW0gdGNfcG9y
dDsNCj4gIHN0cnVjdCBpbnRlbF9jb25uZWN0b3I7DQo+ICBzdHJ1Y3QgaW50ZWxfZGlzcGxheTsN
Cj4gDQo+IEBAIC0zNyw2ICszOCw3IEBAIHN0cnVjdCBpbnRlbF9kaXNwbGF5Ow0KPiANCj4gIGlu
dCBpbnRlbF9nbWJ1c19zZXR1cChzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSk7DQo+ICB2
b2lkIGludGVsX2dtYnVzX3RlYXJkb3duKHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5KTsN
Cj4gK3U4IGludGVsX2dtYnVzX3RjX3BvcnRfdG9fcGluKGVudW0gdGNfcG9ydCB0Y19wb3J0KTsN
Cj4gIGJvb2wgaW50ZWxfZ21idXNfaXNfdmFsaWRfcGluKHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpk
aXNwbGF5LCB1bnNpZ25lZCBpbnQgcGluKTsNCj4gIGludCBpbnRlbF9nbWJ1c19vdXRwdXRfYWtz
dihzdHJ1Y3QgaTJjX2FkYXB0ZXIgKmFkYXB0ZXIpOw0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfaGRtaS5jIGIvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9oZG1pLmMNCj4gaW5kZXggMjZhYWZhYWEwZTUxYS4uOTc3ZGJhNzA3
M2FkZiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9o
ZG1pLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9oZG1pLmMN
Cj4gQEAgLTI4OTAsNyArMjg5MCw3IEBAIHN0YXRpYyB1OCBpY2xfZW5jb2Rlcl90b19kZGNfcGlu
KHN0cnVjdCBpbnRlbF9lbmNvZGVyICplbmNvZGVyKQ0KPiAgCWlmIChpbnRlbF9lbmNvZGVyX2lz
X2NvbWJvKGVuY29kZXIpKQ0KPiAgCQlyZXR1cm4gR01CVVNfUElOXzEgKyBwb3J0Ow0KPiAgCWVs
c2UgaWYgKGludGVsX2VuY29kZXJfaXNfdGMoZW5jb2RlcikpDQo+IC0JCXJldHVybiBHTUJVU19Q
SU5fOV9UQzEgKyBpbnRlbF9lbmNvZGVyX3RvX3RjKGVuY29kZXIpOw0KPiArCQlyZXR1cm4gaW50
ZWxfZ21idXNfdGNfcG9ydF90b19waW4oaW50ZWxfZW5jb2Rlcl90b190YyhlbmNvZGVyKSk7DQo+
IA0KPiAgCWRybV9XQVJOKGRpc3BsYXktPmRybSwgMSwgIlVua25vd24gcG9ydDolY1xuIiwgcG9y
dF9uYW1lKHBvcnQpKTsNCj4gIAlyZXR1cm4gR01CVVNfUElOXzI7DQo+IC0tDQo+IDIuNDkuMQ0K
DQo=
