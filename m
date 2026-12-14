Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A0A606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kpHxb8oi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC02610E2AC;
	Mon, 14 Dec 2026 22:06:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7CAC10E2AC
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797285991; x=1828821991;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=5XsN+wjBwIZ4Q3r1o0Lo+ebeHiOb5ogBc76pggDF46M=;
 b=kpHxb8oiTQmyGl0+HLKtIG9u73UJLyFwQFM8pWgswjr13pxGZDVRWEkT
 QLGXcbaOI1yIPrU710ZFMVSw0m70Fp3aFkS0Yz5uUmvTRlum1h8Jxe17u
 EGBIjVHNlY5X/zu7ZUkyIXgz0JgXOSuMuuS0h8G8zn6IhghqHZOzArWvU
 v1/yr0jnjm7h9IpM3XtZ67S//vd4leCS1+ZkLxLlCp5R1qeymuvr6Q05r
 58gA55ubsBfVSAtVf8w/oB5/QksXGbZ1wCagX8zPUCfBWj1pzCzjNTaDz
 cNFJOl8P6A7tsZanI4PabtK/ERitSsoVG8C1lU+ulBV0253iilIfsdSis g==;
X-CSE-ConnectionGUID: 2HiCRNskRSylAS0i7CF02A==
X-CSE-MsgGUID: 786c4HruTg6GKy7i/+b2uA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6263301"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6263301"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:06:31 -0800
X-CSE-ConnectionGUID: STOPOqRNTAaevJXKwbNHVQ==
X-CSE-MsgGUID: vtC6sd/uR/yOHhbd6QlmUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16955619"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:06:30 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:06:29 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:06:29 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.17) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:06:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ceA5X2tqtoKU7fRt3pxqGhLvHi2PQlU7KFiJkcM20w/y4cnfEWp4tbQV/Zk+uXiXsN/IL/i0LbsXjH2bK0Z/PBlh2tfPzWHLkIBY8wxRPZA7c7wBrHBJnaVvCzY40jKvELDvT82m2zNxXJWUY4kcQM6xaP0g9kFPNAdgny71v5Z1bwxewSBR6hxN5SYMAd4N6ch+CDXeaW40GDrXiV6tuqMSccq3JH55rhxfy7tIUlHf/YGLaMxn5Mqu+CIm9PF0UORXSDZOEonc/uvHQ27uYsM4FgVp3+DWOzQy2iI/Y8aLdgAl/UsWyHW5GpZopTmqxDDf6yOVNmInnm5WQul8nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5XsN+wjBwIZ4Q3r1o0Lo+ebeHiOb5ogBc76pggDF46M=;
 b=K1/vZGOT/Z1z9aFAGFCiifHfm9D1PgixEGCPsg5U2KPRISo2+lm+3tuiSB7qEdOMd0uVFSYWufFV8vxMOiUd72ov9FBkCNm1tS+djNSjHDuwXKrC0ZCEDEEadcwUGh8tZWovHBJT9S/v1VYKuZWGA2KE7hb2/bNFxujiXrFXXGAt/ZlW42iIBIc1I42nrkl0ZYKQdXQ5ds5u8ldnPLHr1s8Inyw2+OCjgc11LH3R1bVttt36Xzr/mVv5NQVJeO4NwFZW0hfPWhoPEIoVvRjNriBXnp6vIPPBu7UCLO32ori7CxZzu5AXa46YthO+pPzdMdAg9RD8jquYbTPbajwmAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by PH3PPF9D9CDC305.namprd11.prod.outlook.com
 (2603:10b6:518:1::d3b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 22:06:24 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:06:24 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 02/13] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Thread-Topic: [PATCH v4 02/13] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Thread-Index: AQHdjAoAZUcPbhWKDUWq76Zlf/zjN7ddFoZg
Date: Mon, 14 Dec 2026 22:06:23 +0000
Message-ID: <CH3PR11MB046149E22025016E805D862449C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-17-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-17-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|PH3PPF9D9CDC305:EE_
x-ms-office365-filtering-correlation-id: c73e7c61-cdec-4325-2d45-08df5a2e7e20
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|56012099006|6133799003|38070700021|22082099003|18002099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022105027099003|261021121427099003|261026121527099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: oOWetBhbmbqVsAnf6OwlkrvA2S/RUTRXyDLATxyhwys+/UyXT38vBc/5HozM0FM8cEZegaey+2hL2Pde5Swyw8OEg5cgqs52TnqGK6//PvaCIzY038rdbIanHQCZLF5yP/ThbEuVTdj6GmsE9+ntHAhxeoitWH/yQi6D5Z1j/+07SKPKy6l0sQDti6m2gRj2J/dKeZ6uhzm0+qXKPth01W3a/UJxa17WhFBmT3iIFoHQuoy/ldbfh0JzjJquMvrL1njOCI7mT1vfHnPeolReXUpIc+dj6U063yfF7CqGUy2+wCDPlFfhgo/N2UfeEGQIQ0UZGWlHR0eMu3zAOYZtw2IjaaKRjBX2+6uS+fnoiKMiY/jnClrzF/7kujiov5hL7dEx74z/odzDryT7JtwzebS6xpV10JrexEpcO/GiZGzqr/u/soZBWZhbA5vhzacOc1SNY32+xQ5LazRIw5o8m8XGSLm18JEg5f6xHrduj1kj9+hnGhyA3cwj4UIfme+stvDlAD/YnUjOPoUryNVv8JZHkNE2ySYiHSweJR0v9wP40Iu2IGANyJ84Euu+TcJCtKakcB5oL+3hCsANdcqk8FacnYEGRhtqN+7SxBYLAsIe0GHhho+alJpdJI8xBnJNBIFu64ay1TMsmkT+3tt0dXSFUDwYVIQ5kdnwscWMnanrfmJUB2MMrhZmgwY8qdGD
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(38070700021)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?b/aTYRvHFa3gmJHtWByem3MU8rVCOUSB/pOlPjebFwhw5ik4oWMmknqFgVg0?=
 =?us-ascii?Q?zWo4dGrpFon+P7VycjKyjtXEK0DxDsFp6lzc3KouHMCtIwkoUWljLbJF2DNG?=
 =?us-ascii?Q?XU9MK2cmLaoDsx4JjXR2OF8hGrf4yjIvZfGvIm+0UpMaZLugpCc7tbSzjwy/?=
 =?us-ascii?Q?jKnZ1BrTP+RapHYXvf5Jq9GAImV79WbpR8M6+vYmzrgaC1eZ7beVHqN6u10v?=
 =?us-ascii?Q?kajZsR4bJnLSCBmkjQzq+9n4EX1LzZgFlxUV6+v61YrjjqZ+gfkUmPqYPWfB?=
 =?us-ascii?Q?LPCmODMr2G9fsbDhznaRqUXlQr7FXO8gwwwigEG+zBmLSPKly8ci5WqGvv3A?=
 =?us-ascii?Q?/R0aXub1Bc6iIVa7W5Ruf3J80aMealg2z2R7NWPqkF+1RXoMKmcvgNidebd2?=
 =?us-ascii?Q?XD+lPnM8MyCeVdKE4TgwUqs1vEUYbbXCLSsT58TwzjsNUeUAoaPDoFVstqGZ?=
 =?us-ascii?Q?MQ6eP69RiEmU8TJNI6WvMrS2Quou3301JpTN6AnPO3y/TQrdgO1LLkcABHJT?=
 =?us-ascii?Q?1svgMgfOEBcb80cJgJyqx6d2WmutyUOxXMhf9CA2xS1IGcz9+kIrKEibgFNj?=
 =?us-ascii?Q?Ne9ywtlpMBJqOrH005CcrqrXqX0ryXFB+Kj3G1oaRX/hF7sX1AcLKQjsnLMW?=
 =?us-ascii?Q?WEYmi/lE2vXV2aochEltzmwT8BstRf1pL90jQ1el+hyZmmVhcwBI3RFY4Kvh?=
 =?us-ascii?Q?WrSBFrAoWMTEZnuFn44yVK4btmJiAa63E3xMRKpBmZBP8OoENtS1TLzh3C+B?=
 =?us-ascii?Q?B3nukuEuNwMS46QG92deLQ14kOEjmQcenrbr1jtQ1dQPglrQ7f7ug+Gu5C6B?=
 =?us-ascii?Q?duKcgqMKsNPkzvhtQI0tNJdFI5aTdu5UXphufs7DPaAigxqdOmg9VqAvaipX?=
 =?us-ascii?Q?gsFZLuxxEDbRsu1H+Y77cSqZA68bbpKtAsNN/kAag9VyFCSYf7nP1DjIyKhC?=
 =?us-ascii?Q?Wiht4UjOwx3TjJO1Fwma1wBPML4s8fa53uyeeYl5tRSIxR02y/7oR4Fycclb?=
 =?us-ascii?Q?DtbMzyljoMEObBaL5H0LUGvwvtmj7HEMLzOA01ddzaqh8u28FAIRUvW07+rK?=
 =?us-ascii?Q?DzHVKTRAMox6vMYnV6fO/vlb9EJ4DWgR/6aGhlISM6dKuWSdvYXWFLYltlAI?=
 =?us-ascii?Q?U5DtGV7oIj8WCLK/4QR3QvbzeaPUeHzb0TXElnNms34vnmj/MOCIT06MIHg7?=
 =?us-ascii?Q?7uhNGEHJhp98v+3g7Hf4R+RaiIATSRA6pBIqFmyu65MkxviE94jgtmKjv01R?=
 =?us-ascii?Q?Avp2DYcnt9UfDLCHc5YKyMkH02l889+OGzYiHfwd4a6bm34dkAbgXmOTiY24?=
 =?us-ascii?Q?EjSoMjwoSvp58zxApgFuqeDscvuUijHc7b4IWeP9Y7zvTL8paHIQqUBZFdwH?=
 =?us-ascii?Q?wNcVQoQEtkg45nHqriPoMdnQlRrcmGova0151HUMiCNG3KEvUCf2DdwqlVq6?=
 =?us-ascii?Q?uWFdmZDDY7wA5dmtg9WNwApLr4P4713ehKo50jVR7jGOR9zZVawi2q2bWeac?=
 =?us-ascii?Q?UEb4BeWKGxJqe9NihJ2jrn4RJa4r1EFIVySg1/C0bV7hVb3HLLBiVnKduHvP?=
 =?us-ascii?Q?MTJ2Q/X0TU8uFvt3pIQBmX0Wjts7Lw6eHtrGz8qMp3lega35y1g+mIgCmKZk?=
 =?us-ascii?Q?GEsq5XUgyHBw5PuJYvya2f7bDkGA6M6KhgpswRMZbPSnG2u1M2cqu4cV1zo3?=
 =?us-ascii?Q?P5xTHcy30YpYUJNqfIT8Uv2v0F5zNHHrHkJfi5eRZJAMlA9iANXbddX29EOs?=
 =?us-ascii?Q?sE9AI5B8rA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DrAPkjhaEUa20eOEWJH1NtUOPNESb8BYSbD6yPT7o1gCPhi//ZlYxaYTjTacRrAuDdPPAHWpLzWqoahVkGtlWiucccAk2CosGCPW0uNfgUkpteyfeMn3Z2VrLApdKYY0d0ULqIa9S8IsEGSgWd78QiGbH05UErzZ9g5d4vUHqb7+1u+M3AgHRlmVJ86Rc6B2ZXcOJwufkR7CsrOo7bnY4qwkcam+7keYxewEruzhrdFPcZUV07nkZiD8rX4a4mbuxQWaMTd2vCt4gQ5B351gnjN/hKP9Ii0Y4wibvABybHbfnXCcqDrhrvspTp06jJ8IkxSduCZkkTkhBGhtMok/lg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c73e7c61-cdec-4325-2d45-08df5a2e7e20
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:06:23.9903 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vXQM3IHb/ZmGE+w4s0+8GlzMLatbHhdnzwdxtBkB+ugX3rzsjLqi43UDVPdo87jfCrFSVJGCnjL7xfgtZFpJH/JI3sIvN5vqhE4d4Ah2TXY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF9D9CDC305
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Monday, December 14, 2026 3:28 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Ruhl, Michael J <michael.j.ruhl@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH v4 02/13] drm/xe/vsec: Add xe_pmt_read() to read a PMT
>telemetry region
>
>Users of the PMT telemetry in xe need the GUID of a region before they
>can call xe_pmt_telem_read(), and xe_vsec_get_guid() only returns the
>one of the PUNIT region. They also need to know which offset to use,
>which the PMT definitions do not make obvious: each SampleGroup there
>has a "Groupname" address, like 0x6230 for the BMG PUNIT energy, but the
>offset is its sampleID * 8, 0x30. That is how the PMT tools from
>Intel-PMT and the Level Zero sysman read them, in:
>https://github.com/intel/Intel-PMT/blob/main/tools/collectd-agent/pmt.py
>https://github.com/intel/compute-
>runtime/blob/master/level_zero/sysman/source/shared/linux/product_helper
>/xe2_hpg_core/bmg/sysman_product_helper_bmg.cpp
>
>Add xe_pmt_read(), which takes the PMT record of the region, as defined
>for the platform, and the sample offset. It finds the GUID of the region
>in the PMT telemetry discovery entries that xe_vsec already describes,
>and reads from it. Document there how to get the offset from the PMT
>definition.
>
>v2 (Rodrigo+LLM):
> - Wait for the firmware before reading the discovery entries (Mike).
> - Take the record of the platform, instead of the record and its
>   instance (Mike).
> - Say that the offset comes from the aggregator XML, not from the
>   interface one (Karthik).

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/regs/xe_pmt.h |   1 +
> drivers/gpu/drm/xe/xe_vsec.c     | 111
>+++++++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_vsec.h     |   1 +
> 3 files changed, 113 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h
>b/drivers/gpu/drm/xe/regs/xe_pmt.h
>index 4fec057b2dd6..2a55a10be37a 100644
>--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
>+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
>@@ -11,6 +11,7 @@
> #define BMG_DISCOVERY_OFFSET		(SOC_BASE +
>BMG_PMT_BASE_OFFSET)
>
> #define BMG_PUNIT_TELEMETRY_GUID
>	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
>+/* PMT telemetry sample offsets, see xe_pmt_read() */
> #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
> #define	ENERGY_PKG			REG_GENMASK64(31, 0)
> #define	ENERGY_CARD			REG_GENMASK64(63, 32)
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index aa408434c3f2..48b76b7cf053 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -163,6 +163,9 @@ static struct intel_vsec_platform_info xe_vsec_info[] =
=3D {
> #define CRI_GUID_SEGMENT	GENMASK(5, 4)
> #define CRI_GUID_INSTANCE	GENMASK(7, 6)
>
>+/* Dword of a PMT discovery entry that holds the GUID */
>+#define PMT_DISC_GUID_DW	1
>+
> #define BMG_IDX_TELEM_PUNIT		0x00
> #define BMG_IDX_TELEM_OOBMSM		0x01
> #define BMG_IDX_CRASHLOG_PUNIT		0x02
>@@ -722,6 +725,114 @@ int xe_vsec_get_guid(struct xe_device *xe, u32
>*guid)
> 	return ret;
> }
>
>+static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
>+{
>+	return xe->info.platform =3D=3D XE_CRESCENTISLAND ?
>FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
>+}
>+
>+static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *g=
uid)
>+{
>+	struct xe_mmio *mmio =3D xe_root_tile_mmio(xe);
>+	const struct intel_vsec_header *disc;
>+	u32 record_id, instance =3D 0;
>+	int ret =3D -ENOENT;
>+	u32 i;
>+
>+	xe_assert(xe, !IS_SRIOV_VF(xe));
>+
>+	switch (xe->info.platform) {
>+	case XE_BATTLEMAGE:
>+		/* The BMG records are the Record-ID of the GUID */
>+		if (record > XE_PMT_BMG_OOBMSM_1)
>+			return -EINVAL;
>+		disc =3D &bmg_telemetry;
>+		record_id =3D record;
>+		break;
>+	case XE_CRESCENTISLAND:
>+		switch (record) {
>+		case XE_PMT_CRI_PUNIT:
>+		case XE_PMT_CRI_OOBMSM:
>+			record_id =3D record;
>+			break;
>+		case XE_PMT_CRI_GFSP:
>+			record_id =3D XE_PMT_CRI_OOBMSM;
>+			instance =3D 1;
>+			break;
>+		default:
>+			return -EINVAL;
>+		}
>+		disc =3D &cri_telemetry;
>+		break;
>+	default:
>+		return -EINVAL;
>+	}
>+
>+	if (!xe_pm_runtime_get_if_active(xe))
>+		return -ENODATA;
>+
>+	if (!wait_for_fw(xe)) {
>+		xe_pm_runtime_put(xe);
>+		return -ENODATA;
>+	}
>+
>+	scoped_guard(mutex, &xe->pmt.lock) {
>+		if (xe->info.platform =3D=3D XE_CRESCENTISLAND)
>+			xe->soc_remapper.set_telem_region(xe,
>CRI_IDX_TELEM_DISCOVERY);
>+
>+		for (i =3D 0; i < disc->num_entries; i++) {
>+			u32 offset =3D disc->offset +
>+				     (i * disc->entry_size + PMT_DISC_GUID_DW)
>* sizeof(u32);
>+			u32 val =3D xe_mmio_read32(mmio, XE_REG(offset));
>+
>+			if (FIELD_GET(GUID_CAP_TYPE, val) =3D=3D TELEMETRY &&
>+			    FIELD_GET(GUID_RECORD_ID, val) =3D=3D record_id &&
>+			    xe_guid_instance(xe, val) =3D=3D instance) {
>+				*guid =3D val;
>+				ret =3D 0;
>+				break;
>+			}
>+		}
>+	}
>+
>+	xe_pm_runtime_put(xe);
>+
>+	return ret;
>+}
>+
>+/**
>+ * xe_pmt_read - Read samples from a PMT telemetry region
>+ * @xe: valid xe device
>+ * @record: PMT record of the region, an enum xe_pmt_bmg_record or
>+ *          enum xe_pmt_cri_record value for the platform of @xe
>+ * @offset: offset of the first sample in the region
>+ * @data: buffer to place the samples in
>+ * @count: bytes to read
>+ *
>+ * Read from the telemetry region of @record, found from the PMT discover=
y
>+ * entries of the device. In the aggregator XML of the PMT definition of =
the
>+ * region, each SampleGroup is a 64-bit container at its sampleID * 8, wh=
ich
>+ * is the @offset to use. The "Groupname" address in its description, and=
 the
>+ * sampleID of a sample in the aggregator interface XML, are not the offs=
et.
>+ *
>+ * Return:
>+ * * -ENODATA device is not active, or its firmware is not ready
>+ * * -EINVAL unsupported platform, or @record is not one of the platform
>+ * * -ENOENT no such region on this device
>+ * * count   number of bytes read on success
>+ * * or any error from xe_pmt_telem_read()
>+ */
>+int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, =
u32
>count)
>+{
>+	u32 guid;
>+	int ret;
>+
>+	ret =3D xe_pmt_get_telem_guid(xe, record, &guid);
>+	if (ret)
>+		return ret;
>+
>+	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
>+}
>+
> /**
>  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
>  * interface
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index e744eb37a02d..36f343aa384a 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -43,5 +43,6 @@ void xe_vsec_init(struct xe_device *xe);
> void xe_vsec_remove(struct xe_device *xe);
> int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
> int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t
>user_offset, u32 count);
>+int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, =
u32
>count);
>
> #endif
>--
>2.56.0

