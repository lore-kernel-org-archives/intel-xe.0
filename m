Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA33B606A68C
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 05:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ef1IThPA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABC3E10E93D;
	Wed,  2 Dec 2026 05:08:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BFA710E93D
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 05:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796188104; x=1827724104;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=tiIoWNL2+plpLPKFQt44NE3knZ9z0zzD86YxU7iGqWE=;
 b=ef1IThPAt8yABkADjIPhdvCJx+CdNviAxCQ8uFiPZAqTPl0CoYbll0cJ
 1DL3/P0o5MbJXy814A1TchNpEyO72VY8XhWEOIS02A8HGrB2rHyXGvrmc
 bsAyEECMKOz1LjdzMcvgU2vAnVFLWlCfQmVkO+qK8ZuRQwu6AN2E5GPJF
 7JE6YksW6i+5JX+7tp1ouUvTwlqVR/+S/yu8fW6YXGSPE0NP36DlhPShR
 toHq+RkMsAlWXkSXxIuJjjGZ4hnBMj2Z3VajYDzrlD5aJhRqTVFa2fyrS
 99pMrKvX4P6Mt7pDzN/OlPIpuG974WqYMPo8V4gbpbpwqcRwX253MzZrQ g==;
X-CSE-ConnectionGUID: BLIOXJOwRyGH4ZKyUK/buQ==
X-CSE-MsgGUID: 7pnMNoQHQ9ayQmR0/I2KDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4937152"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4937152"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 21:08:24 -0800
X-CSE-ConnectionGUID: 5/DUj6mCSVek7knQhemT3w==
X-CSE-MsgGUID: mcIe3qkyT9+3sn+MCwHa9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13650296"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 21:08:23 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:08:23 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:08:23 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.53) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:08:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rKYewWMIWYeiFGlNf8CwlN8hV2J6b43VCZJ/lCb0O9payRQhSd6+vpB8S+46eIF6I9UJWVqVlcwGhdIrLvCMn8+oRKGBbpTMEoatnKzEG15Dg92+SMGSrixur5vS7bZUPB0TvURH1ir7/uf0NyGYL0LpC4fo7c/0eLxigUaWSqvlwNYL4kiyRlO/Avu+MuIOJ1Adhv5UwElGifof7K3R2zwzYE9us4kRJmg6QVy8Gd/n+EttikFSfWwftUgRoXuXLlM1uzi890u5qv99dpc05NWP99nep9xgj7FkoPtSYQaz/8EQeqjo7cAbK7fuV304vn3wsj+D0pPEJKMHCPz+oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tiIoWNL2+plpLPKFQt44NE3knZ9z0zzD86YxU7iGqWE=;
 b=uN9WW2Y+Hnd5OLtBDGo2QhfHZ6MvPCfWEPBKtVH7FwPKCexfubHZl4en8+c6f+Z4ULpMqoORro+3ijQPoDr3GEPSteDnUg7APhBpfuTfqyzwLb6581NFTXKfMaxcKymYIs4yYRG3svaF1LWcZl2Wq2J6qYBpncPOoFcVYfcbLJyAlw8rDYMH8IxT/O8V7LYdW6jWtjs3BECIwRxOR+GSqvqELogGerQCIQQfkW1Nwyvfu7NOgbolhTe/B52US79lJ/bQwXZaREw2B2j4Aa28QyYpnJj8ih/zgNyHqHUaYC/fVW7eVHUEm1UZGTeUqXfHmVPka1Fg9FLHkHqbeLzJUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:08:20 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d%8]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:08:20 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Gote, Nitin R" <nitin.r.gote@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gote, Nitin R" <nitin.r.gote@intel.com>, "Nikula, Jani"
 <jani.nikula@intel.com>, Michal Wajdeczko <michal.wajdeczko@intel.com>,
 "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, Thomas Hellstrom
 <thomas.hellstrom@linux.intel.com>
Subject: RE: [PATCH] drm/xe: Register display as the last step of probe
Thread-Topic: [PATCH] drm/xe: Register display as the last step of probe
Thread-Index: AQHdgZ1tJzvy2qcJmUS+TscRz00kXLdJMrvw
Date: Wed, 2 Dec 2026 05:08:19 +0000
Message-ID: <DM3PPF4C59643286691050C095E6CBE071B814C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261201144805.3769682-2-nitin.r.gote@intel.com>
In-Reply-To: <20261201144805.3769682-2-nitin.r.gote@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|CO1PR11MB4787:EE_
x-ms-office365-filtering-correlation-id: 9fa49500-9c3b-45fe-bacd-08df50324834
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|10070799003|366016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261021135927099003|38070700021;
x-microsoft-antispam-message-info: 4Xwmo6gKMOCum9ooFChuBlNsnctq0hksbLZfTYpQpJof+FZHtsK8lo6pwiNp+2oG7J/akaRqcA6NWgGfjYiEuwfYYA/p25K8b5/yckSu6vVxNrR59dYjZ87xOYF8g6rx5a8wXTWhZPUYHEJmGsQdepFmHaAlXpgceS9TXszX0A+H6N8kZZVGt7k977lW5kIMjT/HRl5tYUpCTXrdCr8G9n/tfvD8jBJXTG734vbT4rhjHlG/SyMh2i5W7l9yB5KBq/L0YD/13XTH4PQM73wAAuTbL0aJpXOvYgT6JY5EHANhvigYEaZ+Vrs7CcL9D1ouM7pDL+SEFCWK/J1o2LqeZhbDsp+B2gfq7zSdY452GeWuJh5cCTcLVoxSQJpHXnX/jBmSeL0AIeh8Csg/tRZ8ifTncOg/PhtUVw796VKdBZp3gP1rlx++Lzo52nesT33r79iz8yYMXikdGCaAPvO2yY5rs+qhzuVP4A1RIlD1RsV2u/jjknZZReUWgacmCsTNh2OXJcy94LrczxtmMiJhs7BX2SJdSX1474ZfdHiOqaV90uOGaYLCsyjF/lEV5Kb+MHDa24YqLHRxmWtQ5hsId4di03BLs31Wpik7LimfNDRj5mZmmGZCL1xEWd2e2KQuGBrwG57o5j4PxnXYeB6Q6eEbIgwBAlH/BLZ3k9R05kA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(10070799003)(366016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261021135927099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?BPCqczJfsTgRYbH9HtO9qjqPmqMFagtONs9hylWkfn8Pxz35/SCDk0YZi+cq?=
 =?us-ascii?Q?zFmFHB8LuG3tKDbY7GN8D8Gt8AV6p1KziXrAPk+y94dxZo8GcOmvP5dGtHQ5?=
 =?us-ascii?Q?sL9t3D6c+Gt/Ro6r4JEqIcMDPJ6ompNESJnEdfn+NsdVcbVfvKllCIVvtv80?=
 =?us-ascii?Q?VhQbfHGrp6OqAo1TjiOYEMyo+or1crAx4Ft/pjYDNmdSAZF+ujXPHOK8RQck?=
 =?us-ascii?Q?lLtli9yg1sNY3isnqqPyzR9F51VrKAZePaofFkXYcxbGG4tnzigJ2fVJb7k1?=
 =?us-ascii?Q?HE4vyXbjlKQ7HVR1BAv6MFw1t5kPun4RfcB/JwLeboDdA53TLFUyHSDazvnG?=
 =?us-ascii?Q?wq/WHX5hv2PTwzPoe+XAHXqubgGRtod2irihbvM8XY17VdEEigVStKcyjcT1?=
 =?us-ascii?Q?gxYmM08WSI2PI6y5ixkVOnHyJ63ymLe3STrpXO/PGAuNKnAlh6whZLzipBpz?=
 =?us-ascii?Q?OC/kRGuslefIJcwiUiws45U0ULp3HYKVOb1xVKViER718+li0efu1p+xVauD?=
 =?us-ascii?Q?HQm9LgppsDy2QZGdRxXCLFdwMXdRvN4De1auCf5RFmIDgXjYPWvnsjg2IKD8?=
 =?us-ascii?Q?iAxQBXWygeDH+SSUYjDw49BcUvZ5vR4aytLJVjgKw/hGedSoi8cmrECc/Rs6?=
 =?us-ascii?Q?v/n12jNHgAtCQ36f5Jw1JudGRufii+hGbRsMCqsWRSSRPNyTfEGTgbiRbzyo?=
 =?us-ascii?Q?cmUMrWAAZ7mzHQnmYajpX1qF3vGgnpGB4fhpCGeOz06shVq0ZsLL6vmYpsMU?=
 =?us-ascii?Q?mCBnabPGW8qZ3BntesHpStTl1SlddSTPiJ9UhLGQADwxwxXR9TMcPJmVVOEq?=
 =?us-ascii?Q?YUTH+d9zIoo7k5/DiPgeF2Wn8YTUiaz4DmmMmsoh8dVw5F8J1MTxbVFURGUo?=
 =?us-ascii?Q?6Ja0xEhebvetCkpPrAxYL2h7UjUU1fY3tfy220PDnX9YpD/0oULxrZYWhPze?=
 =?us-ascii?Q?Z0AzUf4pEocsCWl+FjoC967eWeALsEF2myeQKSjxFxVIDnWAZT8Lwk9Eq6Rf?=
 =?us-ascii?Q?a0z6k457SebR6QlqKJHwCbb80UWkT3V2vsYD4UmpE+O12V/6U+4ATYNzdt+4?=
 =?us-ascii?Q?g+D1d59UMyAmru0tThkVo4AyR27M511wO01b/oPT5LCfkTIdJBgf+SRDinqr?=
 =?us-ascii?Q?1KW0twHoSegLeu1PuvA5cmWjZbnCU2hIEbMU3WfdkTPn2rSE2fz2jqFAT5Q4?=
 =?us-ascii?Q?mSjyPBUoDvryNg/EruKsfCSkg6P720FDmicYkVLypdDCeoUQAR4PWzlaMLno?=
 =?us-ascii?Q?enPNJjQ9snq5rZPqZCixmrimlvyBczJ1rCHbcB/mtl/UWp0AyvACk1rL6LGn?=
 =?us-ascii?Q?OjLjGB0CQqvcD4pOLMA6GzaSI77CxH8U/6jFRwOHSbEc4GdP7yqOMZzhlqLZ?=
 =?us-ascii?Q?M9uapehD13ZsT3sIwO/aLOr7S7XW62ckCsF773Yv56FuPgTYjAzdtFbXwfk5?=
 =?us-ascii?Q?3ougJZFaBRBVkQXCqs8rwVkWwixfq+qEw2sDIUrrM2pwSSPux6G365tF1Ebr?=
 =?us-ascii?Q?psLpSqhIZNewvbXpT7rwzTCFlIDQup3nKIYv/YvIGDz7igFLlP+8FnIWBMfN?=
 =?us-ascii?Q?8r1ux0AUexEEPt7J0sQ3VQFVpzDCPo+ea3kzNwdfPWyLDCQjS9BF4PoR/zkH?=
 =?us-ascii?Q?wArpp4ymdUCDmeNdd5u4+qL2seGGARsppPgnyJSizWiuf5XTkIlEX+dgy304?=
 =?us-ascii?Q?qU8oJ9kQH8j1qQGvIwHUfWt8uCT4c5etRBYnf3ERzPGaIjvDiajcxw+/skHV?=
 =?us-ascii?Q?Aw/LKi1ExzhnS5hGSleXNVbIjq/LS16jXCszygplRF25odelrOEsNKvft2Eg?=
x-ms-exchange-antispam-messagedata-1: vki659UXSYYYIA==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RLHyBtBOsTgH07Dj4DZ1zFW+sBoXszaHD1qigsgp6MFxMnce6P+nhQpNtEXNYtoyDai21iw6D5EZhl/7yilPpSfOeQPExf64zoR+HxDDQWB/tO1oqVb9J/Uh/Psn89ONi4xaSulyxCJDBElQ0MIz1akK2QI8cf5Y4WhzWgpaMnTDftgKeUiC6uQ+uoDoGpIFddf5iKP+RwW6+4scRj55CJZvnpRqFa5Bjx1WK9UGVkUc54rKekqHUoKd0m0LoZICn+jo4Y3NJzdW7ijs9FeBahbNuYMf7mP/fuWRooIG9GHs5xn/qXIJc5YqQy9U0cY/lCoBKCYJSAAXkIYENNDMFg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fa49500-9c3b-45fe-bacd-08df50324834
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 05:08:19.9499 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tkLp2rY7NwYrJxtEF+hMP4iII1VgdEg39otyPPhN3bbaiWel2lZ0iyL+/8CSBqD9UQjgE6iFlXAC98LbhTB8RO9j8W79dwKySxe7NLOnk4I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4787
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Intel-xe <intel-xe-bounces@lists.freedesktop.org> On Behalf Of Niti=
n
> Gote
> Sent: 01 December 2026 20:18
> To: intel-xe@lists.freedesktop.org
> Cc: Gote, Nitin R <nitin.r.gote@intel.com>; Nikula, Jani
> <jani.nikula@intel.com>; Michal Wajdeczko <michal.wajdeczko@intel.com>;
> Vivi, Rodrigo <rodrigo.vivi@intel.com>; Brost, Matthew
> <matthew.brost@intel.com>; Thomas Hellstrom
> <thomas.hellstrom@linux.intel.com>
> Subject: [PATCH] drm/xe: Register display as the last step of probe
>=20
> xe_display_register() adds the audio component, after which snd_hda_intel
> may bind to it from another thread while
> xe_device_probe() is still running. component_bind() opens a devres group=
 on
> the xe PCI device around the bind, so any devm resource xe registers in t=
hat
> window becomes part of the group. It is then released when snd_hda_intel =
is
> unloaded, while xe is still bound.
>=20
> This can free the SR-IOV PF sysfs kobject, and the next unbind in
> igt@core_hotunplug@unbind-rebind hits a use-after-free:
>=20
>   Oops: general protection fault, probably for non-canonical address
> 	0x6b6b6b6b6b6b6b9b
>   RIP: 0010:kernfs_root+0x3e/0x1b0
>    sysfs_remove_link+0x19/0x50
>    action_rm_device_link+0x15/0x20 [xe]
>    devm_action_release+0x16/0x30
>    devres_release_all+0x96/0xd0
>=20
> Register display last, after all devm resources are set up, as i915 alrea=
dy does,
> and unregister it first on remove.
>=20
> Fixes: 44e694958b95 ("drm/xe/display: Implement display support")
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9463
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
> Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_device.c | 15 +++++++--------
>  1 file changed, 7 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index fccb0eff54ee..478c5e4e776f 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1088,19 +1088,17 @@ int xe_device_probe(struct xe_device *xe)
>  	for_each_gt(gt, xe, id)
>  		xe_gt_sanitize_freq(gt);
>=20
> -	xe_display_register(xe);
> -
>  	err =3D xe_oa_register(xe);
>  	if (err)
> -		goto err_unregister_display;
> +		goto err_unregister_drm;
>=20
>  	err =3D xe_pmu_register(&xe->pmu);
>  	if (err)
> -		goto err_unregister_display;
> +		goto err_unregister_drm;
>=20
>  	err =3D xe_device_sysfs_init(xe);
>  	if (err)
> -		goto err_unregister_display;
> +		goto err_unregister_drm;
>=20
>  	xe_vsec_init(xe);
>=20
> @@ -1124,14 +1122,15 @@ int xe_device_probe(struct xe_device *xe)
>  	if (err)
>  		goto err_unregister_hwmon;
>=20
> +	xe_display_register(xe);
> +

Could you add a short comment at the xe_display_register() call explaining =
it must stay last (devres captured by the audio component bind)? Otherwise =
a future devm addition after it will silently bring this back.

Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

Tejas
>  	return 0;
>=20
>  err_unregister_hwmon:
>  	xe_hwmon_unregister(xe);
>  err_unregister_vsec:
>  	xe_vsec_remove(xe);
> -err_unregister_display:
> -	xe_display_unregister(xe);
> +err_unregister_drm:
>  	drm_dev_unplug(&xe->drm);
>=20
>  	return err;
> @@ -1139,9 +1138,9 @@ int xe_device_probe(struct xe_device *xe)
>=20
>  void xe_device_remove(struct xe_device *xe)  {
> +	xe_display_unregister(xe);
>  	xe_hwmon_unregister(xe);
>  	xe_vsec_remove(xe);
> -	xe_display_unregister(xe);
>=20
>  	drm_dev_unplug(&xe->drm);
>=20
> --
> 2.50.1

