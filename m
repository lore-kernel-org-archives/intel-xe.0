Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3709606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gLioLvw9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B57210ED88;
	Wed, 16 Dec 2026 13:00:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49BB310E994;
 Wed, 16 Dec 2026 13:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797426038; x=1828962038;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=yD1gNzoFcQZsBOADkX0Cbk0Q3BoPvl5nNf40k9sQLoA=;
 b=gLioLvw9K8ufOOVU7bJBhVJoCbA5AfKrR9d3tPLH1gs4c+yJ6KRpcLmf
 KqnYT+Qh/gke+LqRd2DYMty4jxQNJuQK129YP1dptBgKQXTZ7KCM2auPV
 TZ+kKDFL84RZlhc1ObLZeEMR3XlrAyxdNswDtMhwbBeKLzZMThBye/8Kh
 4m7pdy1D0MLSxawnvjlgd0KEjGdgx1LaATPOmTCqEHlEghQ/Qc/tXGHDg
 +MUjEuW7KTyphFc+Jkg2icbB+8pgAQp/RGWULvLQBIYvPC4005NNqM19D
 HUv+Hfoa2441o48xIqqDw3o6AqyRniK71UgUoVRAKRflLNYiPmfcYseKi g==;
X-CSE-ConnectionGUID: 9J2MAfigSVahVEASnqf0yQ==
X-CSE-MsgGUID: RRd7tl5pQtauxbrTn3+OxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6399539"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6399539"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:00:37 -0800
X-CSE-ConnectionGUID: d0dfxOBSQnq1AWuI8h5DSw==
X-CSE-MsgGUID: 2nHI76XmQDyUpNhyjiN0+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17107165"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:00:37 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:00:36 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:00:36 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.57) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:00:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ojbkT4bpFmIE7tanD/iWQ5AAYwyuTyx6TWQ6QYrRvWYtROSdmTNKj1hbBvuXcSXx152LvOPb07dDIY7JZVGZgNZr4G7RUJmfovmLoh7vcQ/bTavx/rXP4gepjikqEyo1mxnm5Rgv5mI/bp6JW1CDsvyRlS0zAScPdyOGDxrMeA6bEhoYSgSud/8iNLKqOeahvfi49Bi80jRuHxno2p5tFbw3BDQ6jZ70MI1mo33szcBNaMghq4JqRbpGKmmoC5sB2UDgm81xZ5fJOc3/k4ecr8GeLM65AopzrCskBkC9i8pMT/ROHHXNmBwmlcM4IowJOY+qYMLcrqpz1h+pgZGmxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yD1gNzoFcQZsBOADkX0Cbk0Q3BoPvl5nNf40k9sQLoA=;
 b=j34B36Njh7UCfEFa1VDz8FWfsavsg4/y0OKGv3eksowdAXkVZz2FwJNP2ZNFTKNAW+x6x7JZ8QJpXi7fUfbyIvk7ZEv57o0p9s7BpqEgidj0YnTHkyoYxqIYH93dkv/wnBw6v0dDAGnOSfFA+m8LUuKHueaeYWvd6KLfkoXgeSD/EXyd5H7nVsnBvoGmfYEoZTVZQmy8kI98pzBqdOZXMetX/0hxxqDijl7N9wqsAb79jMHNj0i7a+ylCH/9EY60HtBkyMRoG8vrr+3HMq1oRH1sPkBkNxyjwuqG2fqA6sVa58wbz6xS8/r8R5GVBgZzgzxtGhhxNVaToAJyzPTguw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by LV2PR11MB237639.namprd11.prod.outlook.com (2603:10b6:408:412::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 13:00:21 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 13:00:21 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v2 04/13] drm/xe/display: Distinguish failed system
 suspend recovery
Thread-Topic: [PATCH v2 04/13] drm/xe/display: Distinguish failed system
 suspend recovery
Thread-Index: AQHdhoDElMpXVCD1okygnBCcZ0QAYLdfrbiw
Date: Wed, 16 Dec 2026 13:00:21 +0000
Message-ID: <MW4PR11MB65700B02CBBAB52F8D366B9BEF5E2@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-5-imre.deak@intel.com>
In-Reply-To: <20261207192418.1584765-5-imre.deak@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|LV2PR11MB237639:EE_
x-ms-office365-filtering-correlation-id: 9a0dcd0a-6c34-4918-9540-08df5b748ad2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|38070700021|10067099003|261021123027099003|261022105027099003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261009221227099003|6133799003|56012099006|4143699003|11063799006|261009223027099003;
x-microsoft-antispam-message-info: 9GU/9qL51OYAt+Uigken/GxE8wc/m6bhB6GcreKFsIsvQtHgVm9jeXFKjOelsxnWFXrSCiYqabX1YaUwfq6FNwVXrdI0D7u/4NvO1/0kYw24Q0ciXrq0XRdVsFMyCanAxEOxSwPvm8wNn8nh4iHI6Ubrco3zojnfPHtpQLagoIDFHRoVmPKllBa2E8zmsqaycFzC/Mb3jLCpsYNC2gFzQR5G+DUR6yOZzdLidNGltXovPOTefOTJf1opzTIkEmlOClov702T5c9Ti5ZyRolML57lPD5P4dMdOGvxN9Fg0HVCH4nLwD/gKURdw3zkpoSRO5CKVd85mD7MvjRFH5CU7BNdtcgD7CQ4Q6QNCQ7a0Dgm4XZYAZckqYFxjFMcD+cO54iwIdvBDUjghntTKq8ipsm4uP43AaAcKFnuJp6SL5CBQk4HPnLTTKiOsC685Fo8Dwc98G9GlyVkj0lxk/u6rPU0Es9jsc+TmoqjcB5PnsGWNlvsNH5DJyLcEV5SF+g/a+0RUnpZ/vKxcaQ5hiItcOwkRzv1s9STdkAkrhSkP26jzloA2dij41bhKwTJxTzlLgPJ91gt/slzVcUO59rPzAQP7htAS5NCq1aokPiMXugmtqg6efrnnWwloKb1PNHXJ0dHKGxlYzSaQe0CNGme0UZs5YBBn7yW9c2Y4di6Cb7Ie4TMZLVD8UQQTWPioxOR9AdbbYkG+omejT8Wf1ubZrgUd2BGzWobQtqod5KK1YE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261022105027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009221227099003)(6133799003)(56012099006)(4143699003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cG9Ba1h5VFB0aW9sc2VJYXZubTczSHBGL1FsZW5ydWp1T3BoemR4V2ZKd1pj?=
 =?utf-8?B?QnQvODdLNnJaZlZ1VisvbjJHK2xRUUNNWWd2UUttbnNXYnlpRVU4RjVpM3lW?=
 =?utf-8?B?cHR4M1RkcnlmM0ZPeWNkdHBzLzZ6cGlkaTZLZjhweGVudEVPdVlCajg3WVEv?=
 =?utf-8?B?S2gycERKdlUyNXZvQWFXZjhSY1g3elRoYmFOK3J5RVI3K2FQa254OVNzemRQ?=
 =?utf-8?B?TGtZY2M4TTdCQ0pubk5MaHlFMXJkdkJBWnJaQ2w4WkR4cUNQeVQ2aG0xUTM2?=
 =?utf-8?B?V2FqYkhCMjRxMXE0SXBzYnV1ZTNkcGtsemZ5SU1Ea3IvajBJMmthekVaaTR2?=
 =?utf-8?B?cFd4Q21hRytJUTBqSUc4djB0S293dUtYSGZuN0EvMG5yT1RGWmJsbk5jRmlF?=
 =?utf-8?B?RHZrSTExTkJHT2orWkwzUEthUXFXVjdGWlRQWGRQc3NUUmpId0NxTWZrMTFt?=
 =?utf-8?B?Ui85dmJTdlNJcWtUZ3BIWHFPZ3RsSmhIMzZYaUZUMTZKU2RVMVlTQWt4T1BX?=
 =?utf-8?B?M1JZY3Y5VGF2bVZ0bitWQzBwQThYL0tFVzg2ZDBZSVlSbzhab0w1a2JGSEU1?=
 =?utf-8?B?UHVYQ0E0NkpqaVpteHNMcUdsUFFKS3FKZDRDQ2dMOEZtMFdFQ1ZvZVNVT2NN?=
 =?utf-8?B?R1U1WTJmRHJHVlYyazdWSTV1Y0NoUzlWc0E0QWVKWENQRGxvb2ZmajdxNDBE?=
 =?utf-8?B?R0I4SkJuTWMwSDRPODJzQUROSUE2SFZ6cXV3bzNQN0QxZzBMbFpaNzdvd1pj?=
 =?utf-8?B?TGZiU054bVFjSFlCOHVCVnpYa0UwN1g2TUFVZmhuNlgyd09XR2dhWFhPdEpk?=
 =?utf-8?B?d0NlbitEMWtDdmlOM2p3ck54MVUxUVptRldabk9XNHg5dzA4c2dtcmN0VElC?=
 =?utf-8?B?YWNKRkRlZC9pRXZCMkF0NjRIUHpINXo5bkRPSGlFT0xFMUU3K3VmWVhMeUZ1?=
 =?utf-8?B?UDQ1ektlN2xrK0JCZ2ZaTDhrWlhHKzZUL0hRaTZOQmJEWktJZDhzNitCYnlp?=
 =?utf-8?B?K2s0WHFvZGRBY2FZZ0pES000MkI2a0JIbVIzSGdXbys5WENxSkw5ZktnZDRj?=
 =?utf-8?B?dEJhNk15VVFXRzhuR2xQbEtwZEc0bXhqZmx4cWtJRkxuUjR0WWxNTkI3TzJR?=
 =?utf-8?B?VHM2WSszc3F3ekFqY0JnVkYybVVFclBJbFRnMjk4RStmRkNBazRoKzkwTlpD?=
 =?utf-8?B?Yk1oSkNsUkxxZkh1b2RiZEVWMVVXSThWb3ZOYXFSbmlWcDFPR0dUMUo5Tmo4?=
 =?utf-8?B?dU00VThpSVE5MFo2WHNWaWNmS0JnOUxlQWJ6MUppL0NnQ25SR1htbHRJTHRw?=
 =?utf-8?B?Wm1xZ1pIN3VPa3NkREovUXpzeWdDMUp5MGhwZEgyTzNwd1JwUXNKWEI1bTRX?=
 =?utf-8?B?ZmZ1bWJXcTlKdllZVTA3eWxRdXBkSDNjUm1POFVja2FCakJYRjN0QmY4V2dF?=
 =?utf-8?B?MGRmdEVNNyt1M20xNXhEVlZZYnM3Zko0N05BVGE3ckVSU09jVUJsODhHRThB?=
 =?utf-8?B?QWR6Z2IvRHhoOG8vdGZDZ0hDaDEwNUZDdTl3RVdub2ZoNnFyaS9xc2NFT3B6?=
 =?utf-8?B?c0wxZ2pGMkJ2YTI2QjlNN1FIT2o4d2VtdGZ5Nnk3bi9pa2JURzlGajFMalBx?=
 =?utf-8?B?SzZWRzVHd0p1K3hYZVhMM2FDdVhTLzlrYS9KOXZqLzBsajVMNUdmR0RXcVFm?=
 =?utf-8?B?WUd6Q1owUS9jTEdPT3h6VXUvcWxLL1JmY2hnRUUvb0VTYWQ0V0dpVWZkYlNi?=
 =?utf-8?B?RmdPTkl3NzU1bG1ham8zeUtDRVVzWk96cmh2cVFvOTNON0pIOGtxemg3Skl0?=
 =?utf-8?B?TVNadnVlVTNKSEhHMkQwWlJBTVBYT1EycFdkQmFmeVRpMWNjbk5hMldOQVcr?=
 =?utf-8?B?ekhTQXlRcThaVlRHUkhucDQrcUZQcW5rbnp6bEo4TEQyc0dhTm9RckdhQml0?=
 =?utf-8?B?ejdybGtwRytEcm9YbzJnQm9OU0tyTE0yc3k0M0NOTHpsNTFMWDMweEFXNmVC?=
 =?utf-8?B?bmJHS0ZyYUt4L28xd20rWHYxMDMvN1NvSGpsa0c1UnBCWDdMRVhhMW4zL0s2?=
 =?utf-8?B?SlQ4Nml1SzFzejcwd2F1clF2WnFidlUyeDdpeUpISitEWVd1K05EMTM1N0F3?=
 =?utf-8?B?L2NudjJVZnBTby8vZkNCa1Q4RlFycUF3RHYvYUU2N0xJOVlKWk1IRG9PRE5l?=
 =?utf-8?B?NTdDa1NPK2tBUjFVamluOG04aTBXNkkyQmhaUGpXT0VWdG90cWlaQ2RMcVpN?=
 =?utf-8?B?Zmt3aUEyQlEvRUFYdzZMOFhwbTQ3UnRjY3lodmJqZkpVd2pNSTRaa3BVdVpO?=
 =?utf-8?Q?C9HW4NCenCcwxR3izn?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IeTbMk5rKYYHLam6COfwzmr99BQaImKvnn3b9NfofiF95eO4ulbPQJh/zHLlFJ+ke2UhnAArXGz5vw9n0DQ1VcnhGxLL+rf16qa9g/mde//9eGTOGwzz2tW0gAfVt0QqewJp16ax/PTHdgZNawXKkiW1sGF+LLyMMypsyzsVnrIv8YdPz7JaQuhmjqVFZc5lJLbqs6n/LfT48ShxTJEauBXL1Y3+Su4sTYZdyd4lKujtfRPHyWwPN7WNzMUNfd1nUlpN0fu2zBWvd85Zb+E7NnRbc2fQM9jFC3pG8b1E8r6i2J6Qs6Bqd6WIINbrQLLW3JNGhyZzW5QuP1zLDRajeQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a0dcd0a-6c34-4918-9540-08df5b748ad2
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:00:21.3011 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: egglT/WmLhJMbX0vi19lT+y7ZutQPhTeEHHPhopAAQR1351Hnajk6UwxGr2rbJ9WqkAsxN2/V3S/6f+DiMj13w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB237639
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC14ZSA8aW50ZWwteGUt
Ym91bmNlc0BsaXN0cy5mcmVlZGVza3RvcC5vcmc+IE9uIEJlaGFsZiBPZiBJbXJlIERlYWsNCj4g
U2VudDogTW9uZGF5LCA3IERlY2VtYmVyIDIwMjYgMjEuMjQNCj4gVG86IGludGVsLWdmeEBsaXN0
cy5mcmVlZGVza3RvcC5vcmc7IGludGVsLXhlQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBTdWJq
ZWN0OiBbUEFUQ0ggdjIgMDQvMTNdIGRybS94ZS9kaXNwbGF5OiBEaXN0aW5ndWlzaCBmYWlsZWQg
c3lzdGVtIHN1c3BlbmQgcmVjb3ZlcnkNCj4gDQo+IEEgc3VzcGVuZCBmYWlsdXJlIGJlZm9yZSB4
ZV9pcnFfc3VzcGVuZCgpIHJlc3VtZXMgZGlzcGxheSB3aGlsZSBpdHMgSFBEDQo+IGludGVycnVw
dHMgYXJlIHN0aWxsIGVuYWJsZWQuIFBhc3MgdGhhdCBjb25kaXRpb24gdG8gdGhlIGRpc3BsYXkg
cmVzdW1lDQo+IHBhdGggc28gYSBsYXRlciBEREktcG9vbCBjaGFuZ2UgY2FuIHByZXNlcnZlIGl0
cyBjYWNoZWQgYXNzaWdubWVudHMgYW5kDQo+IEhQRCBzb3VyY2UgdGFibGVzIG9uIHJlY292ZXJ5
Lg0KPiANCj4gTm9ybWFsIHN5c3RlbSByZXN1bWUgY29udGludWVzIGFmdGVyIGludGVycnVwdCBy
ZXNldC9wb3N0aW5zdGFsbCwgd2l0aCBIUEQNCj4gbWFza2VkIHVudGlsIGRpc3BsYXkgaW5pdGlh
bGl6YXRpb24gY29tcGxldGVzLiBEb2N1bWVudCByZXBsYWNpbmcgdGhpcw0KPiBkaXN0aW5jdGlv
biB3aXRoIGRpc3BsYXktb25seSBpbnRlcnJ1cHQgc2h1dGRvd24vcmVpbml0aWFsaXphdGlvbiBv
bmNlDQo+IHRob3NlIGhvb2tzIGFyZSBhdmFpbGFibGUuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBJ
bXJlIERlYWsgPGltcmUuZGVha0BpbnRlbC5jb20+DQoNClJldmlld2VkLWJ5OiBNaWthIEthaG9s
YSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0KDQo+IC0tLQ0KPiAgZHJpdmVycy9ncHUvZHJtL3hl
L2Rpc3BsYXkveGVfZGlzcGxheS5jIHwgNyArKysrKystDQo+ICBkcml2ZXJzL2dwdS9kcm0veGUv
ZGlzcGxheS94ZV9kaXNwbGF5LmggfCA0ICsrLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9k
ZXZpY2UuYyAgICAgICAgICB8IDQgKystLQ0KPiAgMyBmaWxlcyBjaGFuZ2VkLCAxMCBpbnNlcnRp
b25zKCspLCA1IGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS94ZS9kaXNwbGF5L3hlX2Rpc3BsYXkuYyBiL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hl
X2Rpc3BsYXkuYw0KPiBpbmRleCA2YTE3OWQwNjgzZTUwLi4wZjM1MTA1YjdkMjljIDEwMDY0NA0K
PiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUvZGlzcGxheS94ZV9kaXNwbGF5LmMNCj4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfZGlzcGxheS5jDQo+IEBAIC0yODMsNyArMjgz
LDEyIEBAIHZvaWQgeGVfZGlzcGxheV9wbV9yZXN1bWVfZWFybHkoc3RydWN0IHhlX2RldmljZSAq
eGUpDQo+ICAJaW50ZWxfZGlzcGxheV9kcml2ZXJfcG1fcmVzdW1lX2Vhcmx5KGRpc3BsYXkpOw0K
PiAgfQ0KPiANCj4gLXZvaWQgeGVfZGlzcGxheV9wbV9yZXN1bWUoc3RydWN0IHhlX2RldmljZSAq
eGUpDQo+ICsvKg0KPiArICogRklYTUU6IERpc2FibGUgZGlzcGxheS1vbmx5IGludGVycnVwdHMg
YXQgdGhlIGVuZCBvZiB4ZV9kaXNwbGF5X3BtX3N1c3BlbmQoKQ0KPiArICogYW5kIHJlaW5pdGlh
bGl6ZSB0aGVtIGhlcmUsIGluY2x1ZGluZyBmYWlsZWQtc3VzcGVuZCByZWNvdmVyeS4gVGhhdCB3
b3VsZA0KPiArICogcmVtb3ZlIHRoZSBuZWVkIHRvIGRpc3Rpbmd1aXNoIHJlY292ZXJ5IHdpdGhv
dXQgYW4gaW50ZXJydXB0IHJlc2V0Lg0KPiArICovDQo+ICt2b2lkIHhlX2Rpc3BsYXlfcG1fcmVz
dW1lKHN0cnVjdCB4ZV9kZXZpY2UgKnhlLCBib29sIHN1c3BlbmRfZmFpbGVkKQ0KPiAgew0KPiAg
CXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5ID0geGUtPmRpc3BsYXk7DQo+IA0KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfZGlzcGxheS5oIGIvZHJpdmVy
cy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfZGlzcGxheS5oDQo+IGluZGV4IDZjNTgwZDk1OTNiMDMu
Ljc5Zjk0YmUwY2ZiNjUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5
L3hlX2Rpc3BsYXkuaA0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0veGUvZGlzcGxheS94ZV9kaXNw
bGF5LmgNCj4gQEAgLTQxLDcgKzQxLDcgQEAgdm9pZCB4ZV9kaXNwbGF5X2lycV9wb3N0aW5zdGFs
bChzdHJ1Y3QgeGVfZGV2aWNlICp4ZSk7DQo+ICB2b2lkIHhlX2Rpc3BsYXlfcG1fc3VzcGVuZChz
dHJ1Y3QgeGVfZGV2aWNlICp4ZSk7DQo+ICB2b2lkIHhlX2Rpc3BsYXlfcG1fc3VzcGVuZF9sYXRl
KHN0cnVjdCB4ZV9kZXZpY2UgKnhlKTsNCj4gIHZvaWQgeGVfZGlzcGxheV9wbV9yZXN1bWVfZWFy
bHkoc3RydWN0IHhlX2RldmljZSAqeGUpOw0KPiAtdm9pZCB4ZV9kaXNwbGF5X3BtX3Jlc3VtZShz
dHJ1Y3QgeGVfZGV2aWNlICp4ZSk7DQo+ICt2b2lkIHhlX2Rpc3BsYXlfcG1fcmVzdW1lKHN0cnVj
dCB4ZV9kZXZpY2UgKnhlLCBib29sIHN1c3BlbmRfZmFpbGVkKTsNCj4gIHZvaWQgeGVfZGlzcGxh
eV9wbV9ydW50aW1lX3N1c3BlbmQoc3RydWN0IHhlX2RldmljZSAqeGUpOw0KPiAgdm9pZCB4ZV9k
aXNwbGF5X3BtX3J1bnRpbWVfc3VzcGVuZF9sYXRlKHN0cnVjdCB4ZV9kZXZpY2UgKnhlKTsNCj4g
IHZvaWQgeGVfZGlzcGxheV9wbV9ydW50aW1lX3Jlc3VtZV9lYXJseShzdHJ1Y3QgeGVfZGV2aWNl
ICp4ZSk7DQo+IEBAIC04MCw3ICs4MCw3IEBAIHN0YXRpYyBpbmxpbmUgdm9pZCB4ZV9kaXNwbGF5
X2lycV9wb3N0aW5zdGFsbChzdHJ1Y3QgeGVfZGV2aWNlICp4ZSkge30NCj4gIHN0YXRpYyBpbmxp
bmUgdm9pZCB4ZV9kaXNwbGF5X3BtX3N1c3BlbmQoc3RydWN0IHhlX2RldmljZSAqeGUpIHt9DQo+
ICBzdGF0aWMgaW5saW5lIHZvaWQgeGVfZGlzcGxheV9wbV9zdXNwZW5kX2xhdGUoc3RydWN0IHhl
X2RldmljZSAqeGUpIHt9DQo+ICBzdGF0aWMgaW5saW5lIHZvaWQgeGVfZGlzcGxheV9wbV9yZXN1
bWVfZWFybHkoc3RydWN0IHhlX2RldmljZSAqeGUpIHt9DQo+IC1zdGF0aWMgaW5saW5lIHZvaWQg
eGVfZGlzcGxheV9wbV9yZXN1bWUoc3RydWN0IHhlX2RldmljZSAqeGUpIHt9DQo+ICtzdGF0aWMg
aW5saW5lIHZvaWQgeGVfZGlzcGxheV9wbV9yZXN1bWUoc3RydWN0IHhlX2RldmljZSAqeGUsIGJv
b2wgc3VzcGVuZF9mYWlsZWQpIHt9DQo+ICBzdGF0aWMgaW5saW5lIHZvaWQgeGVfZGlzcGxheV9w
bV9ydW50aW1lX3N1c3BlbmQoc3RydWN0IHhlX2RldmljZSAqeGUpIHt9DQo+ICBzdGF0aWMgaW5s
aW5lIHZvaWQgeGVfZGlzcGxheV9wbV9ydW50aW1lX3N1c3BlbmRfbGF0ZShzdHJ1Y3QgeGVfZGV2
aWNlICp4ZSkge30NCj4gIHN0YXRpYyBpbmxpbmUgdm9pZCB4ZV9kaXNwbGF5X3BtX3J1bnRpbWVf
cmVzdW1lX2Vhcmx5KHN0cnVjdCB4ZV9kZXZpY2UgKnhlKSB7fQ0KPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9ncHUvZHJtL3hlL3hlX2RldmljZS5jIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2Rldmlj
ZS5jDQo+IGluZGV4IGQxYTZlZDJkMTUwMGMuLjE5NWMzZmJkZjk5MGYgMTAwNjQ0DQo+IC0tLSBh
L2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9kZXZpY2UuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0v
eGUveGVfZGV2aWNlLmMNCj4gQEAgLTE0ODAsNyArMTQ4MCw3IEBAIGludCB4ZV9kZXZpY2Vfc3Vz
cGVuZChzdHJ1Y3QgeGVfZGV2aWNlICp4ZSwgYm9vbCBoaWJlcm5hdGUsIGJvb2wgZmxyKQ0KPiAg
CXJldHVybiAwOw0KPiANCj4gIGVycl9kaXNwbGF5Og0KPiAtCXhlX2Rpc3BsYXlfcG1fcmVzdW1l
KHhlKTsNCj4gKwl4ZV9kaXNwbGF5X3BtX3Jlc3VtZSh4ZSwgdHJ1ZSk7DQo+ICAJeGVfcHhwX3Bt
X3Jlc3VtZSh4ZS0+cHhwKTsNCj4gIAl4ZV9od21vbl9zdXNwZW5kX2Fib3J0KHhlKTsNCj4gIAly
ZXR1cm4gZXJyOw0KPiBAQCAtMTU2Myw3ICsxNTYzLDcgQEAgaW50IHhlX2RldmljZV9yZXN1bWUo
c3RydWN0IHhlX2RldmljZSAqeGUsIGJvb2wgZmxyKQ0KPiAgCQkgKiBUcnkgdG8gYnJpbmcgdXAg
ZGlzcGxheSBiZWZvcmUgYmFpbGluZyBmcm9tIEdUIHJlc3VtZSBmYWlsdXJlLA0KPiAgCQkgKiBz
byB3ZSBkb24ndCBsZWF2ZSB0aGUgdXNlciBjbHVlbGVzcyB3aXRoIGEgYmxhbmsgc2NyZWVuLg0K
PiAgCQkgKi8NCj4gLQkJeGVfZGlzcGxheV9wbV9yZXN1bWUoeGUpOw0KPiArCQl4ZV9kaXNwbGF5
X3BtX3Jlc3VtZSh4ZSwgZmFsc2UpOw0KPiAgCQlpZiAoZXJyKQ0KPiAgCQkJcmV0dXJuIGVycjsN
Cj4gDQo+IC0tDQo+IDIuNDkuMQ0KDQo=
