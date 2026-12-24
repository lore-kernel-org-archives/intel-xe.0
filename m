Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF74C606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 19:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eI4oBOyt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 747EE10E772;
	Thu, 24 Dec 2026 19:33:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFCA310E772
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 19:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798140775; x=1829676775;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=CrcXm1Lxu5UayiOhmtErHBuEkJl/RhAT/heyc30fxro=;
 b=eI4oBOyt90BYGdw8OSd7weJqff0ekWc9mEGzf6fBdWbW0Tn30X2aY0Nc
 AmprvyXm9rvws0LgokjpfQbEY8JLpZz2ekKbiJXX6sAMFbzeZo5JtI5r3
 squKoQ0s8PQN5Pt7lNmWTtfJgUolvvgT1/1DG0c+s1sxi7ws6gHXJhOHY
 FYHu6ouxOkWdMaKXt1YMso4QILc72c6yNBEtspYym3EgjOFwNDqxJSsN1
 S3K/LsIo0kMHeS9MrSHwxO2SMt/LX/3w7hgC2NhzzBCft1WmeSwKHRnTW
 7cNUT5nr8aL7xefTXuTCmqspkjE0danj31EbF/4AYDcdSVfXtwn3gAOYV Q==;
X-CSE-ConnectionGUID: 2dTu6xO4SFuzg3eNfZMTKA==
X-CSE-MsgGUID: 6apjCxv6QW+y1zaMGGKLKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7188050"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7188050"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:32:55 -0800
X-CSE-ConnectionGUID: KjP4Lmg8QB+cAZiwWjjAAQ==
X-CSE-MsgGUID: JS84lNIORv6vqM/fGlQykA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="19494302"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:32:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:32:53 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 11:32:53 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:32:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=psAHM0S/7DjAwoR9ROOt03OUrgWX2CmsbX9EAj9fQwvZ3iYZ1yqiIssRIBmFPZYxOoJnsMDh+8C9MADD4rAW5wCKs6TeHSBmlYpRiKX9QNy8SDPvrskE5+mNDjuL/GHX2zBPTDAeB6/5JKQiwa0YM070R6cK8VjyVRe7g1wX5+3v1qXndGFje6uPrnj4emLVpGw/znZOSbwM07Rvex7avixCYR9gQzkP3nLw/NxqGX94nCjtmbrVkuDxRLxXT6q59qCoI2osxTpuQpx6uMk8mhjhkAfImFzAyv+fGB/q+qk8DOfp/RQ+O9p1BlI0F93eVq/7Urorgcn1OZmmlZy4CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CrcXm1Lxu5UayiOhmtErHBuEkJl/RhAT/heyc30fxro=;
 b=GLAMhfK9Sj6dTMj9b0aouO7aKrJRTBfzsy3ta/IQzbjh8Ccbdw8sQ7veFHoQDFFzXj6PiN9qb7thkD9aqrgJ71wEbK4dxworG/H2JomvbKHNmh0qNCbA5fWlj35BaQQBrxAbaTIOdwQ+lTbJZr1ybYdkSl4YH0qZbw3wPIV0uD4x/zxldqnBi0JdMRfHreIQ4tV0INSI0ZBMXdUKt4gmUtmLps/yquZp2W87xDsTrwpE/UGQs9/MglCN4Y4gMj9gWHiTLD3WqgUfRGblTBLPWjNQSzLBD7lLhxRxwWa7xgR1Lpm04OhlgAoR6jIuLqI6wlMrLxqkYrW9yDZzNcyqGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by IA4PR11MB9057.namprd11.prod.outlook.com (2603:10b6:208:55d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:32:51 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:32:50 +0000
From: "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: "Filipchuk, Julia" <julia.filipchuk@intel.com>
Subject: Re: [PATCH v5 4/7] drm/xe/uc: mark GSC as only available on the media
 GT
Thread-Topic: [PATCH v5 4/7] drm/xe/uc: mark GSC as only available on the
 media GT
Thread-Index: AQHdkzH466A3QllqsUeAQXl0QPnLFLdslLqA
Date: Thu, 24 Dec 2026 19:32:50 +0000
Message-ID: <1c95707d7d6f5f6ad524b1408156f5de8d1eb16b.camel@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
 <20261223230344.241619-13-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261223230344.241619-13-daniele.ceraolospurio@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|IA4PR11MB9057:EE_
x-ms-office365-filtering-correlation-id: 008d0497-327e-4993-e710-08df61f4b286
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|261223233116899003|1800799024|376014|56012099006|11063799006|4143699003|3023799007|38070700021|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: xqSYxdGXpeGGsE2XYvrfNfWfRixk/4af0kT6m+dnOXA4A4rDjW20X7kkQZa4PM0oc/adwsBLkApvPi7TJnsNbvo+zu8n67DaxmCWOdhu0rafxnsh2ciJUvdtRIQBuBUZPAhleNvPX9VKalsm4yo0RzKeFfJhMfCMH87H1Tei3kXtR4QUNN/ZWR5x27KQ0W8XdsTqWD/WVaEWaVK8NmBP1eBmTDPocPjM5ahRHfWf494rpv2vNQwO5vD/qFEBzMtV8BPk+XAUbOl+hsu6vlmWvBycwGhjmyIM9/j+fyRSokg4qXav68tZIVNv+KuCiYw3fdVivLQ6N3kUVfThKaF8SYOOhqOdHVkDrXkSLeXClM70S0ldlfQ4K2KDfT5/LknfLCFppcHA/mEOFlrB+3eyfYsIWG2yTEpX4Lt6h2gmXHTHWmlItrnh1JUhrYOpHDntwndIGp0rnW2xypxIA6Fh9LJRgVF/KuoiBYzhGXsWQszQFhrjW7Z+ZjBFYDMgbECHuIVqwB8Upv/rl5HGAYm5Mz/7XiSA1brxiwb/qpAjePCCa9/Lg+xoMlxDTOuQvGa1ZygxSqy7KepO9x1sVNtVGN/E8zrYCDgRhR4orLz/V6nzPt+BIWtImNMfN8u9IQLMwBqgmy6LtMNCdRdU08SX9htBHvbDFBywg8XDSFIb1ks3hO9lyl+XEemcsVzOkdgEWqX1rfQzqZO+6jXV4v/Y+rIC+9cmKjV+yRvJzJrqsxc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LVWPR11MB9883.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(261223233116899003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(3023799007)(38070700021)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WEJkYUpPNU9MRVBXRjZJV0daZENrL283eE9oRkJUS2ptRzJVamhvWWY5bVhn?=
 =?utf-8?B?eFptV1dFelhqVkhBUytKVGVuanVLcHpsMkdSRFp4ajZPREwvcDZ6MHNoR0J4?=
 =?utf-8?B?TG40OE43bGZOMXRmWEtGNzgwZHRtT3hkQ2tPZ3RxbExGb3QyTGlYWDFnK1Vq?=
 =?utf-8?B?VDlmZ0I0TEJNdkpxUTBrNTVUUDZYazQ1MGtIUlBSQTYvcTBqTzI2dEZZNmZj?=
 =?utf-8?B?NCtyRStudytXRHh0NDMzUTNZWjRuVXBpQkNBdVZFWFh6eGo1YmhLWVlZVWUw?=
 =?utf-8?B?Smh5ODc5ZHFaREhwNHZCOE5TZUlpVHBmSGE4K2JpcFlFeTB1c1ZOa2lFRkUz?=
 =?utf-8?B?eW44bFpsTmdueVIvMTNPZmdxL2syKzU1cFhIUDQxQ0RxWjcvRlU3Z0hxeVJq?=
 =?utf-8?B?ZVJWK09zdXdZSDR6UXFWWVAxOExkTklmeGJIMXVYRTRuU1VacHVkQTdYbTk2?=
 =?utf-8?B?ZnJGSzBZTXFMck9NL0xpWUpRMGl5d3VabjlibGR2U2ZDaFprOHdMZ3dvSlBX?=
 =?utf-8?B?TU1kN1Axc1pSZ2xLK2VGNmpJZDgxa1ZTa1Z3bzRTcDVLUzk1cytJcDE2aDBO?=
 =?utf-8?B?Snp0aEh1WnN4MUZaSzlzblVkSkIyNXJZWmI1WmRRWkRVTlVDS3ZHc2Q3RVZF?=
 =?utf-8?B?Z2NuL1Z4QThJU2Nrb3ZpdWd6UWJLWWVOYXAvYmxGNUpwNkxnUGxmMlJvYVd3?=
 =?utf-8?B?QktVejN1VGs0c1lBUElRVVZ1bmRvNmNBa2ppRFJucFcxT01HZko5MlFvY0hM?=
 =?utf-8?B?VHBxS1dLOXUvUXZlYW5QRDl6ZC9KZmVrcWswWHNiZ0FXMWYyenZYZzhnQktz?=
 =?utf-8?B?R1NuYlZaQzJjUGpYbDZmRWJsTWNJTlNZUUtKMFBGcVJHRmJDaGxCclJLMEt1?=
 =?utf-8?B?dG9va25rai81RXgxdnplN1dhYzJQK1hNYWdRRTdjUTk2TEgwWW5oYkZoc2Z4?=
 =?utf-8?B?NVlhSFlPM0M3SmxRdHlFQ3RHZ2dCcThHcnBVQzdkWG1OT2lEbS9LQWlQdGdM?=
 =?utf-8?B?aVMxQzVOZGtRTVBUSmJJcGI3aWo1dUZRSDhTRUtnemt6NHJ5V2ZROUpHcUZG?=
 =?utf-8?B?VjBuSGs2NVFlM0VsRk0xV0FrSTR4ZVNPd3Q5aGJvZFd5WnEzNlBmMmhjUEZR?=
 =?utf-8?B?K0xGNUFYaC9ZdmlRaHBwVGkzSzhWbWNIM3RsK2ZlWHl1aEkrWGxRRVZJM3pR?=
 =?utf-8?B?Vk8xWnBMUlloR1JWYjQrMGVheUdhUG1SN2JTU2tDNFVuTDJaVzhzSGhDYTN4?=
 =?utf-8?B?eXpDSjMxcnhnS2NhR1VRR2lvOVVhNCtmckVhY3BvZDNPMDd3MUZFNGF1djZ5?=
 =?utf-8?B?MzFsdUw0NHlMRjdIcENlN3hsR0JNWkF2cm1nZFpaS3hQVE9uR1ZMTlJLQTJa?=
 =?utf-8?B?K3ZpekdlMTRoRkhBU24xTHVEREIxc2ZiblE2WWErTjVJd3l3ZG90OEVxRCs0?=
 =?utf-8?B?THJhbWVVVlkzb1ZUVldwR3lTYnNONGNaZWwvYUQ1U2pPNEFIU2JqTW02T1lY?=
 =?utf-8?B?L0JnVEU4Ni9kZjNDVUlSalZZU3RYYVUxOGJDZ3ZWZVhwb05TcHJ1bnppNkR3?=
 =?utf-8?B?QVV3M05aUVowUGNpTVpxQWZwS0ZRYmpOOTE0bzVVRVZMSFR3OTdTNTdzZUdn?=
 =?utf-8?B?bVN2elVEMG5RRVFtU0QxaDhMWGlXMXNKZG0rbys0V3JBVlZWL09wdmYyOXdR?=
 =?utf-8?B?VzMvWXZzSWtHclZhTVVTZnJDVzQvTjc0U0NteTZsZzNRM0cwN1FJVDB5MVRt?=
 =?utf-8?B?YUtmVjZJSVpwd212ekUxZGlZTTdLWTNwVUZxZVFVam5zeTBVbDlxUk4xSmkz?=
 =?utf-8?B?U0VQTTlpUEZET3JMSWhaY2doSjhsZTVmUnBYTG00VU5XbXJEaTZldEpUbk5k?=
 =?utf-8?B?QmRyWmZGOWlRM3hCSnBsUTJLd3Ewa2drUzJGV1c5QnlkVlpxNjJtSzFCWEt4?=
 =?utf-8?B?L0hWRVh5cTZkbnJRYndQSnhPRzYxcUdjcDk1amtLb01HQU5NNEtDa09Mclo2?=
 =?utf-8?B?SlR5bjVtTnZ1YTRVQklDKzgvS3dRWXZnVHhOUzhuVUUvMTg0MXcxNnFzUWdR?=
 =?utf-8?B?ZFlrNGVpU0h5anV2RWxFcmZQS2tjZHg4d1cxdVpGSm9Wb3ZIKzk3amZ3NG9o?=
 =?utf-8?B?R2VDeCtlRmc2aGg0ajRHTG5oV2d6TEptb2tGaFBoMVZrbGVlcGRCUHdSY0ti?=
 =?utf-8?B?ak0ySjNVblJwbDU3MW9iMXUzOVFLMVdCcmhHdTUwMVl4QjZQUEQ5KzFVVFR2?=
 =?utf-8?B?SWluYitOelFweFI2VGZMQTVEYS9pdHQ2d0h4TWlkdlRhaFNvNW9oWkRwV3V2?=
 =?utf-8?B?b3FGSlZ0aHJkazNzNm1BejNlelJTSXN0M2RPb0JrRFF6NTBVa2NLZnVRSHZ6?=
 =?utf-8?Q?USC614r/v/NMvyP27aWWrdzNkc0WdnJCm30PJ?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BEF14B430A6B304188E1FF4438FC9AA4@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ZVCLSElnvrTI3ciYmNV6xLaE9Qw5KQiEilff98ib10+a6Mie5V0kkNprqYeNJVtc2RtdowlEwSOUX5UH0aHTIALeFTY7TBC31NhfmFCDwaFPZcWWPerBmS8LvEu8vYLOrC3Q0SLlShIQis1gMoT0FpZJ5zzCjMkirojJL/UoJXuwCtiz+/dBY7vnkqvCHKyPNEBt+o8rkDvjUl/OwuNhI/GA3UXz1Rd4d+cdcN02zULUd1t+21Cz7jtfhYpcn7Ko3/kwh3/vhbdmB6f6WwLQunMze5UMHjEEMW8zvThqJjMY4xeLb0QQsfIuP396NdLpJ2wiw8xlAth5sx5VGfYCuQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 008d0497-327e-4993-e710-08df61f4b286
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:32:50.4432 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7O+ZjcZJ1Sdb6ipXA5rQ98r/9Xou8/a6YH3YCOwq2kZopLeyh+RYdeastPmIOYhh9zwpvZ/ZbW1n64HOUjrDV41Pq/+6CPw5v2KzULgLbvnVD7iTv7nZI1kvs3f8NpOV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9057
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
IHdyb3RlOg0KPiBUaGUgR1NDIHdhcyBpbnRyb2R1Y2VkIHRvZ2V0aGVyIHdpdGggdGhlIG1lZGlh
IEdUIGFuZCBvbmx5IGV2ZXIgZXhpc3RlZA0KPiB0aGVyZSwgc28gd2UgY2FuIGxpbWl0IHRoZSBG
VyBzZWxlY3Rpb24gY29kZSB0byB0aGF0IEdUIHR5cGUuDQo+IFRoaXMgaXMgbWFpbmx5IG5lZWRl
ZCB0byBtYWtlIHRoaW5ncyBzaW1wbGVyIGZvciBhIGZvbGxvdy11cCBwYXRjaCwgYnV0DQo+IGl0
IGFsc28gYWxsb3dzIHVzIHRvIGRyb3AgZ3QtdHlwZSBjaGVja3MgZHVyaW5nIEdTQyBpbml0LCBi
ZWNhdXNlDQo+IHVjX2Z3X2luaXQgd2lsbCBub3cgcmV0dXJuICJub3Qgc3VwcG9ydGVkIiBvbiB0
aGUgcHJpbWFyeSBHVCBvbg0KPiBwbGF0Zm9ybXMgdGhhdCBoYXZlIGEgbWVkaWEgR1QuIFNpbmNl
IHRoZSBzZWxlY3Rpb24gY29kZSB3aWxsIG5vdyBydW4gb24NCj4gdGhlIHByaW1hcnkgR1QsIHdl
IGFsc28gbmVlZCB0byBhZGQgYSBjaGVjayB0byB0aGUgcGF0aCBvdmVycmlkZQ0KPiBoYW5kbGlu
Zy4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IERhbmllbGUgQ2VyYW9sbyBTcHVyaW8gPGRhbmllbGUu
Y2VyYW9sb3NwdXJpb0BpbnRlbC5jb20+DQo+IENjOiBBbGFuIFByZXZpbiA8YWxhbi5wcmV2aW4u
dGVyZXMuYWxleGlzQGludGVsLmNvbT4NCj4gQ2M6IEp1bGlhIEZpbGlwY2h1ayA8anVsaWEuZmls
aXBjaHVrQGludGVsLmNvbT4NCj4gLS0tDQo+IHYyOiBpbXByb3ZlIGNvbW1pdCBtZXNzYWdlDQo+
IHYzOiBmaXggb3ZlcnJpZGUgaGFuZGxpbmcgKFNhc2hpa28pLCBsaW1pdCB0byBHU0MNCj4gLS0t
DQo+ICBkcml2ZXJzL2dwdS9kcm0veGUveGVfZ3NjLmMgICB8ICA3IC0tLS0tLS0NCj4gIGRyaXZl
cnMvZ3B1L2RybS94ZS94ZV91Y19mdy5jIHwgMTQgKysrKysrKystLS0tLS0NCj4gIDIgZmlsZXMg
Y2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkNCj4gDQphbGFuOiBzbmlw
DQphbGFuOiBzaW1wbGUgY2hhbmdlIC0gbG9va3MgZ29vZCAtIGFsdGhvdWdoIHRoZSBmdyBzdGF0
ZSBtaWdodCBnbyBmcm9tIE5PVF9TVVBQT1JURUQgdG8gVU5JTklUSUFMSVpFRA0KZm9yIEdUMCAo
Zm9yIGdzYykgYWZ0ZXIgdGhpcyBjaGFuZ2UgYnV0IGkgYmVsaWV2ZSB0aGlzIGRvZXNudCBtYXR0
ZXIgYW55d2hlcmUuDQoNClJldmlld2VkLWJ5OiBBbGFuIFByZXZpbiA8YWxhbi5wcmV2aW4udGVy
ZXMuYWxleGlzQGludGVsLmNvbT4NCg==
