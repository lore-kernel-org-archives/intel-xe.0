Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA34B606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iGEnx5ns
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0F7810E192;
	Thu,  3 Dec 2026 21:59:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19C2A10E192
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796335171; x=1827871171;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=fB1ogyX2XXsUqZ55IuaUtkU0jEigz1xY8ZBFcvltbDg=;
 b=iGEnx5nsqIdrdq8v4rxOdVeR1QQR5yUMcha7HCWcKrrQ0DE6kX7w5c9+
 w65VJfhvKXo7J7pE5Lw8dFo5/bZ7YZFUniyIfExQntPBmyQFSW2yycBVS
 3a+XJWhGj4rsL2SHp5q17qBOfH2MHjeTceos3wXF13CdqLXMhPM2GprDC
 XyUqswteGz7Z3KpvLNMjn0tBT3tIKtw/Zj6npHP63NGAl/2NSIWvBQqth
 n/78lZOi8CxUaAQYpfDyPWQycxhGC+49yaN5uhT4tpQ/V9SkFYt8pGitW
 IUMyvuLRUKxg/Qi8vorvf/b6ZVb+9+T1OLPkp4OX3GN5KOFNC8Z0ihoKn w==;
X-CSE-ConnectionGUID: YTPrPjZ9Sr+Pi+BaBrW7DQ==
X-CSE-MsgGUID: oAEOihJfTyi1LeqzIKxSbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5166324"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5166324"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:59:31 -0800
X-CSE-ConnectionGUID: /21UYroFTp+7p7AgD9zR7Q==
X-CSE-MsgGUID: eGaCq68wQ0iJx58p26LtmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13828545"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:59:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:59:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:59:30 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.3) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:59:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cSjU5fkfAWC0Z408Fkl8ON8QV5Kohk49/zhBS8ItyO99I1s3VNeAcIchtPeL1TfFemrlkA/FgDQU9rzRUB+0SSMXNNvtKegtHAJ7moQAOcCUcVmq9FZzZL4lAhUCEYknn5wyc4D4/ZsE2YaXromReHLOb1aWtcB3isfU7gOeBzM0lBd41GJ1DLBAd0YqSXDIfVun/QspuC3G/VagbBekmbNiIu1J6zGgriHaUjbB+xFwkASVnbTIZRRNJhr+Au6Z2DGEpfHxC14/7myFJ9h3od6ear0OFrlxX4Jv+NCMTJkbFd4IpvC9lKQSkKQkSvUL4eESRN6hnFDZClqUIDYRZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fB1ogyX2XXsUqZ55IuaUtkU0jEigz1xY8ZBFcvltbDg=;
 b=SU4qNOmyFf6UodkBx+v8pt9623v33RnhUof8o05An6h83LAEa+B7kNNs6xlXvAl+U4HulBR9vW1KISP+D0cnfwnIwYRx137m93UJrOs0grQeCerJIM+zrm3skvveqRxv97/bTeOYzj9/FJBk86H/T3SwsCLFgFuVrsmz6mDasEsMpytZW76XF7fyI1A3ghe946OqhZz88Xvk5YtD9G1c5JIdm3IfiSeO/xO2k08Ma4leTxF3zn35y+SxKqJa5APKwF08AJeyOUULsTv1XmQ1CfeCw+OEcxOHABoqdvMy9ODiDOWwGIUk62ri75GiklV6BTzntS5Bji2RHRFxZp1j1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by BL1PR11MB5270.namprd11.prod.outlook.com
 (2603:10b6:208:313::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 21:59:27 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:59:27 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: RE: [PATCH 06/15] drm/xe/vsec: Remove xe_vsec_get_guid()
Thread-Topic: [PATCH 06/15] drm/xe/vsec: Remove xe_vsec_get_guid()
Thread-Index: AQHdg2JYbNaUFE+wfUGx8Zad7tjtv7dL3E3g
Date: Thu, 3 Dec 2026 21:59:27 +0000
Message-ID: <CH3PR11MB04614990DAEA33D71DF28B703EC14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-23-rodrigo.vivi@intel.com>
In-Reply-To: <20261203201003.2301159-23-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|BL1PR11MB5270:EE_
x-ms-office365-filtering-correlation-id: 94d35f0c-ff90-4bbc-3189-08df5188b343
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|38070700021|261026121527099003|56012099006|10067099003|261022115727099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info: dS5jBFExkP33nNoRLuGEKAuC6TBWmwUPD4dMu3QApgnozFmDpYKID7bIe27WBx73jM0OuhQZI2G4SOynU2YT0rnNrUCKallMmOn5tWKRMjLzKrUUtQcc7tD83STzun6Lw8G5deOTRimxhE6QdDUHGIvTLTm8ETpb5/fl/cpsBgTlAy0e/tJqfBb5zJ5umHRO4lMWwSnbY15INdz5OIRXyqUW2GUACEan6cTr49ImDgikXzKZBMTea0GGaL1J07TLPLmE9c4MbAM+AL2a91igIq6rAnRkj5icF1R6Le9w14Jt8gV4Mo7QbQhHP4fV67fj+1Z1Bp2m9MD1z0xP578zCucToupso+yAr8BWJESdwuDGzAjPANVduku3k/x438fnCj/o2k6Ytf1zAZvSevt8gM2tKQ35vhAcEqKJlMZmWpl8r8zmdFci5SLh0a+VMSAVM+XOUjkrQ1opfStvc4+EmGk5qEdR+WWSjnbfkacGJAE1CbtG/36KELAZm9CVqf6mMSCxx6xof2xpaTDNyM11/AOY0C6TwXffUhbgYFLoDH+88HnExqGRM4Ti1wH+eFRqXCd/u90MVGL/jxZwyY8N4SUb8mpsfaqL9PRyttQ/lbgkPccxyk9v09vceqzAInEDw7dTnOiHGZAS3z54RVs+3fU8K++Z+EX9j2WbMHEKKN9tEr6Sh9oPYqETXaHqBUBY4pFQFMVowzOTgDfHXdMa2w6zXrqG28CH+Hy5mCmiLKA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(261026121527099003)(56012099006)(10067099003)(261022115727099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?jorptjXsH6T75uqxMxL/jLzJ3Yx2NTr5zuV4nNeAK8i/LvqOLpPanqYugxPK?=
 =?us-ascii?Q?LztaqCrrWUtMUptI/whWfeE0GhTdKSa9CaH+FHZYp5UScpLhgMQPxp48sF+M?=
 =?us-ascii?Q?izqDJm9/7RcnqnI4iiF5t+eplJl4KO2P7791sCpM/tYcFG9wB+nc/pll8OqI?=
 =?us-ascii?Q?vzwgYhyKEkS94WchnCinlepSVWgJhPUC/dsuLWtmKcU3J0oTvkdxRcSuRjLN?=
 =?us-ascii?Q?Scs3K+DZGkFSfeHH51fUpdCFYtszfOD9U7rrNdoBYARIIviOOTny5WQylLtG?=
 =?us-ascii?Q?9R6GxN6KMTHi7zqOLbDmxCqN5qGPi0dKd3Fyj7s+iSE2uMQDSbFILs8Zvltw?=
 =?us-ascii?Q?w3nhcvb1TCnHJghSR76pDW4TINfcUVK/GXH/lv58uNBOWlzjqXbRuqTYZb2n?=
 =?us-ascii?Q?HlRoFqZjtor08jk863XyAqFYF5Dv+TaSUwWZaz3Mj0eASYu61o+zlYeILo/M?=
 =?us-ascii?Q?XG7201ghdz+6LWrAikP+vUqnMyKT6zzNFDsEbDznTySFdjqO7ngU29X9/AWi?=
 =?us-ascii?Q?e7GV3uGdc2eo8jsvtWqJ1hyYapff5Bi2+HyQvnxA+M0VSLuWBJbMSPKxPFFp?=
 =?us-ascii?Q?TCP2ry4xTqQxav08/ttoO/HMv714cQAvULfxRCzMdRvl6Ev2k0HCR9M7ZciL?=
 =?us-ascii?Q?eqoBRB28sXb1obovUYAZlKBq8WeoKImmOLdzLSDmsYG0+9CR4LEKBL/buUMm?=
 =?us-ascii?Q?LY7BKiUfSvwjuB07T3FDrtv9+Gufqo0StWI3X/RuIH1HHzrHIkoqgz6vFPj/?=
 =?us-ascii?Q?eI0gfJofxhTxJQ0usfEmSP4yqmv1hjO+DTcH6Oesvg8JCgP+7MAAxGCaL8d5?=
 =?us-ascii?Q?05bCd8AQ/jv55DjgT07UHBtJveh6YmUfawPOmqEZZ38cNM9Xxo6XPXiEk0fq?=
 =?us-ascii?Q?fs7B1C3ZaB/JuMjL1eVnlov7X3QTVIheGXFR2BH82L/KkrgzYDiTujRMKYdH?=
 =?us-ascii?Q?vnFvfH3TsD6HSsJi+KLZu9oj1cqG2UbCXzcac3vj7KDqG8pzDZCCG0QWiPEn?=
 =?us-ascii?Q?xANmb73yzHs2xuA5+X42pPJ/0K7lfiLoYwAJ2fA2ZuBnMqbyxjp9Z2At5Vtg?=
 =?us-ascii?Q?g1VgOTrP+pemK/Rt+PdPDDCm8jw14rFz/SnbY+QBk8eufgsOgi4meuVQy415?=
 =?us-ascii?Q?wU2yq8xvVC8VC/ksfT7avjTOP9PvjDoJCiAM8ydpYbhwvDC8UPoFzMXsIux8?=
 =?us-ascii?Q?ocVUF1ajoG/LyUhJQpr4jxWMAwrhpBKbGPO6twKERXQluhSNm0lUA3nAb5kq?=
 =?us-ascii?Q?P7GN3hIRmfAu5jXya6eBls2xKpDwJJAmckA2jJbBvRCh8KG0PFQ5RJNSrUMP?=
 =?us-ascii?Q?oVDHN13ZfpvoFUtT6VuJjfjUbLivBKKRl5QBJ/bHhLBljb9i7i5OXVHTszXT?=
 =?us-ascii?Q?UNmGxkwpMS9g+Ae5MSVsm9w5j36UvGR94Y9OlXwVZ3JWhQLgfLRwIgRL6f47?=
 =?us-ascii?Q?PfM7LvflnNh0q/DjXgDr+8PLXIVS4a79bGeXEO6rflCu4ApYiiBQzOBOJN7z?=
 =?us-ascii?Q?3reYEkAanh8Vr3IS19A7GUos+MGeNDyAmc1PKNo/K82Uk9CB8XnfLO1eGybT?=
 =?us-ascii?Q?+UywZNwPznnLZSs0tHYDS5eHpjYopJRNrNmLBR4q+Yzng8Xv238Y6CGpsMSI?=
 =?us-ascii?Q?3NsyJyhMfihPvfWfEeS4qWope+uaJHeca98uPBnsnQpIF9HT2wQxAMSU2Fy7?=
 =?us-ascii?Q?z6u4UAie2Ne+lboinVruKWYYhAh9vgmur0rFFJllkbzIvsDeBaA9iNjIDDP8?=
 =?us-ascii?Q?g7Pvrg3dCg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n+SDIhceylHFRkjeC+KshPFlykbdhcyZ2NYK6ztv8DcwXcQMtzRyKfFCBWPM4YsxpcbmMv/V3aXbkiCaGruXwoj95bf2FoPKmfBVa0DLjUAqwMzBtL+q9gwKSOI0TBR7oLT1P4MYOvoCuqYamHojbngyg+oCMSZZ7bb3KwGW4DE9JbxPZ784vprGcrW/eclFsx5+ulXA0rbfOvAcAKdb0PDE3lEM0rLIfbscKoGasRVN9cnW64/bZfXrIXxgAJaG07NPNeUWZZ8JP/4C/uV4kiZTJrVoUclVIDVSMFN3wGCbV5XL4HosRFeopG23+ANC1kdmCMhe2msa7ea0N3BGMQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94d35f0c-ff90-4bbc-3189-08df5188b343
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:59:27.3900 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +NBEDy35RBHx80bFc/6fGbnf0r7RipKQxPg9U1IoT+LZtH1RdJGq/5tgki62OpBqEkBDLCbwrl6b4ShnW0bap3+/ZdqGmyIJm+e/xnB+zs4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5270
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

>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Thursday, December 3, 2026 3:10 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Viv=
i,
>Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH 06/15] drm/xe/vsec: Remove xe_vsec_get_guid()
>
>xe_vsec_get_guid() has no users left, as xe_pmt_read() finds the GUID in
>the discovery entries. Remove it, with its cache and the PUNIT GUID
>registers.

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/regs/xe_pmt.h     |  3 --
> drivers/gpu/drm/xe/xe_device_types.h |  2 -
> drivers/gpu/drm/xe/xe_vsec.c         | 59 ----------------------------
> drivers/gpu/drm/xe/xe_vsec.h         |  1 -
> 4 files changed, 65 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h
>b/drivers/gpu/drm/xe/regs/xe_pmt.h
>index 2a55a10be37a..bf4c3959a91f 100644
>--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
>+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
>@@ -10,7 +10,6 @@
> #define BMG_PMT_BASE_OFFSET		0xDB000
> #define BMG_DISCOVERY_OFFSET		(SOC_BASE +
>BMG_PMT_BASE_OFFSET)
>
>-#define BMG_PUNIT_TELEMETRY_GUID
>	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
> /* PMT telemetry sample offsets, see xe_pmt_read() */
> #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
> #define	ENERGY_PKG			REG_GENMASK64(31, 0)
>@@ -30,8 +29,6 @@
> /* for CRI discovery and telemetry are in an indexed window */
> #define CRI_PMT_OFFSET			(SOC_BASE +
>XE_PMT_BASE_OFFSET)
>
>-#define CRI_PUNIT_TELEMETRY_GUID	XE_REG(CRI_PMT_OFFSET + 0x4)
>-
> #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
> #define BMG_G2_RESIDENCY_OFFSET		(0x530)
> #define BMG_G6_RESIDENCY_OFFSET		(0x538)
>diff --git a/drivers/gpu/drm/xe/xe_device_types.h
>b/drivers/gpu/drm/xe/xe_device_types.h
>index 62ca5c645179..2dd18c274827 100644
>--- a/drivers/gpu/drm/xe/xe_device_types.h
>+++ b/drivers/gpu/drm/xe/xe_device_types.h
>@@ -507,8 +507,6 @@ struct xe_device {
> 		struct delayed_work work;
> 		/** @pmt.retry_count: late-bind probe retry */
> 		u32 retry_count;
>-		/** @pmt.punit_guid_cache: cache of the PUNIT GUID */
>-		u32 punit_guid_cache;
> 		/** @pmt.survivability_mode: cache of survivability mode
>state */
> 		bool survivability_mode;
> 	} pmt;
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index 3d20065dd269..cb62179e48c9 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -666,65 +666,6 @@ static void cri_late_bind_probe(struct xe_device *xe)
> 	intel_vsec_register(dev, info);
> }
>
>-/**
>- * xe_vsec_get_guid - Get and cache the PUNIT guid value
>- * @xe: valid xe device
>- * @guid: returned guid
>- *
>- * Return:
>- * * -ENODATA device is not active
>- * * -EINVAL unsupported platform
>- * * 0 success
>- */
>-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
>-{
>-	struct xe_mmio *mmio =3D xe_root_tile_mmio(xe);
>-	int ret =3D 0;
>-
>-	xe_assert(xe, !IS_SRIOV_VF(xe));
>-
>-	if (!xe_pm_runtime_get_if_active(xe))
>-		return -ENODATA;
>-
>-	mutex_lock(&xe->pmt.lock);
>-
>-	if (xe->pmt.punit_guid_cache) {
>-		*guid =3D xe->pmt.punit_guid_cache;
>-		goto unlock;
>-	}
>-
>-	switch (xe->info.platform) {
>-	case XE_BATTLEMAGE:
>-		*guid =3D xe_mmio_read32(mmio,
>BMG_PUNIT_TELEMETRY_GUID);
>-		break;
>-
>-	case XE_CRESCENTISLAND:
>-		xe->soc_remapper.set_telem_region(xe,
>CRI_IDX_TELEM_DISCOVERY);
>-		*guid =3D xe_mmio_read32(mmio,
>CRI_PUNIT_TELEMETRY_GUID);
>-		break;
>-
>-	default:
>-		*guid =3D 0;
>-		drm_err(&xe->drm, "Unsupported platform: %u\n", xe-
>>info.platform);
>-		ret =3D -EINVAL;
>-		goto unlock;
>-	}
>-
>-	/* the GUID is static, read once and cache for all requests */
>-	if (*guid) {
>-		xe->pmt.punit_guid_cache =3D *guid;
>-	} else {
>-		drm_err(&xe->drm, "Invalid GUID: 0x%x\n", *guid);
>-		ret =3D -EINVAL;
>-	}
>-
>-unlock:
>-	mutex_unlock(&xe->pmt.lock);
>-	xe_pm_runtime_put(xe);
>-
>-	return ret;
>-}
>-
> static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
> {
> 	return xe->info.platform =3D=3D XE_CRESCENTISLAND ?
>FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index 20f45b890c70..14d57374678f 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -25,7 +25,6 @@ enum xe_pmt_record {
>
> void xe_vsec_init(struct xe_device *xe);
> void xe_vsec_remove(struct xe_device *xe);
>-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
> int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t
>user_offset, u32 count);
> int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32
>instance,
> 		u32 offset, u64 *data, u32 count);
>--
>2.56.0

