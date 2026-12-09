Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E208C606A323
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nGT+d2Vl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4BB410E86F;
	Wed,  9 Dec 2026 22:43:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 099D910E86F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856200; x=1828392200;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=TpYVkNkFB/E83iecFFqmNFkqI3Ty2W+iTovUVG7cOC0=;
 b=nGT+d2VloRmYgqplYJ/hegfoQYFoC6yZHeXqvhD4/sLiJgHssdh/led4
 efq3BVyFIrgS9tflNVJlNFjAFoRS5JPUWzHWD0cy1aMJsQkgiJSDQcPWk
 Fin72Mp3FAcYjCRAhmDFm/MbvdHyp5zl3LqvrYqJNn9AvKh7thLFuxF8/
 gLiH+653x1melM0JjrgGhKoAsrhE4TdPEYmB1ggRinuHQX1D0gaTlcpLJ
 M/Iiv5hMLck2Axo06n4e417UU9RWDjulVZYS4s7McJauXF15bmH4E4H5P
 pfP3mC5HMPwfnj/AglFbHy6x/WKNCS1EwUym6BVtjtK+Fk9mlzmQ896lf w==;
X-CSE-ConnectionGUID: JuzD/SKPRyuy6kkoZ4oJVQ==
X-CSE-MsgGUID: xmXfus0ZTvaQRFrrthR2rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5953543"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5953543"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:19 -0800
X-CSE-ConnectionGUID: vFEiY1qfSlKW9Y51CD1bBA==
X-CSE-MsgGUID: fRb7sMAxSK26uC5Ha+3LnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15213446"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:17 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:17 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.19)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oadkVIR+UZWA0SEDEKojp02UDZJGMH8mnS6ziHZQVHT+kWlCOU/J/u0KqHPUJZYgTQ/llUepp3G3z9Gm8Y5qR1RJt8Qx3yP/zhb9WQo9Ji+QwDA64QLxUN9VCVbMQaEV7TT03rfZHi4o5VZHaIt3BFU/b7s99UP3dSfMKTAsewxQgULscqyooXGAcgzkv8jo19Q+vEj5VoWTsJpetCI9LJshuuRkPEf6SVvn21EMFDM+W9jSYh2Zz3og4DphLOSTuhN8PW+yRRw96mRSS78UxY5lcRYWGINq5OjQQS/iRBT9Rq4xRWaijNo8afFPYb4rsEcCwl15spxTLG36Xs/M5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TpYVkNkFB/E83iecFFqmNFkqI3Ty2W+iTovUVG7cOC0=;
 b=gOIN2o/ZXxnTy9TUSbQpb/4uWXcQzKKmo7AlZEZemxRI1XhX3rOMVkKRhkDxfgW/F1cJySFe+TIBupdUyhPbOcgOZD/Vxx9bSEbzWQL3V5wWWkMNi8xJfFqUFMfl5hz0yrsgczMiLd5P8P21ubHk58Bb2vjjz8veokGNKfMZlmlZH9U3clafx2W8i3RBRCQpwujMmo3WuFGkGOQQM9cRBbpgjLBcAULf/P4pIlKh1Dshojg4t5vdG8E4yyBjURriKKDrsyB96mrb/OOad2K1hZ6btjUW+yZbO6ujyVXOx2S6F2sSfLKpoW2lhGG2ZyNnUYFj5VbpC/1pmxn//9cQpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:15 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:15 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 08/14] drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
 samples
Date: Wed,  9 Dec 2026 17:42:56 -0500
Message-ID: <20261209224247.164784-24-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0151.namprd03.prod.outlook.com
 (2603:10b6:a03:338::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: b14bc684-be5c-417f-c677-08df5645cfb3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: guAY+lFc+Tx+MSJ6lWSTEWqmt7XRsXJ4gtQvY804G4H6ggc4gnWBgNOzpxiRzCP3SJG0CLRBXaV4lffasdWgZrQ7hqDaZ1aGqCHv2nPzMyBknymo+a2RihQxgS2zRiYrepHPa3hwC8ccmmzmHAS3FmaX2m1xjHjb9a/nreP2Hp9jZeEcWXcNLSA39/6ir7eXlemSuf2/n6Mb80W+UwlQkcj4mEd6J5HyQd9ESr/Aky5gJnmeg9AkVeuLaU3oSdA6qCx2IFvEoLU5TuNhK0dSdHSsIVXsFUz/SfcimfN7JypAlrWxVApc0+IWXrU4edjvp/2ZuC/g85PfKaiHn6waX4WJ3VBfa++Z6VOJ9p9k4Zy/iUVHkYDCJb6OQNTWNtV3kZE4n0SRCfT1i+DnmceLZgePQtw/Jz+2AQ9vKyYk5L/gpL4/Vi2DBp/srQ+dM9/+ESO2qxFsgsC1jPRjeZyvB9Adc/gml5ki3Tvisq1vDL6/ED1e0++g42l6M+EwvMb7eLJijq4DA80+XiP6nigi44DtbAomwG42Ax382ehAZ7uN2MGpJmsBpKupXs2wyGbfl8Iv4OPPiXeKuMfcW1dcxKUGKCj7cbIi/inSiMQc6EIeJecLWMYE2a+0RptxRl4/VYEDrJ9QqTv8VuYX2EcEUeoqOyb2BHOKcsuCYxVnI7I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NzjvNHS9MJCgXoEnOl8c8iAl4kIQHPC7z2TOFxwLTb1wBlSWLaHo/5qNy/rs?=
 =?us-ascii?Q?QHXiRsu1y0Kt2goeVOFZlVhoiABnUzJ2TBrfU6YuPWDq9bhb/gn89YseHg0x?=
 =?us-ascii?Q?iFP4R2qWcaavB3PVWeKNeMbuwHXq+6UrfHCRq9hhSjooj1Vr0QIydWime2X3?=
 =?us-ascii?Q?UQXCaeiqOPZWz6Yi3t7VS9tNXKFd1xRwbkTUXY5VH65ESpMdHLge4haUanzz?=
 =?us-ascii?Q?H0NmhmhMti0UBWYDeyeIkzin2/6rXhKwomRj96ga3aGkJ/EHNs1Cn3X7kaWs?=
 =?us-ascii?Q?T4WHUSgPhiVuhH/JZHCosUxhwa48lpEb1yk3FEoDkJ0yMpK3d+0fKsyRTuh/?=
 =?us-ascii?Q?BNLL0Twa+bbI5CcbRhTJur6rCdIDBcmN9uN13kdBQ9rFl9p123BVRKTb137N?=
 =?us-ascii?Q?KKUBm3QAYxCkDRTVzZ6X+DtWbbjIXVZnFNn++CgT0c8zpDKfO334jdAAA/Hp?=
 =?us-ascii?Q?TTYgOFBbBPD5ZcbCO7uKWjZfSaBaBbqXz9icq3DQDqzB1+pl26jLGwFgU353?=
 =?us-ascii?Q?aMigu+ypJFl+4CQKlPWxY2tjhGj2LvZip4BhlO7OnYqeO7/EFWSiDP0fi8sI?=
 =?us-ascii?Q?WQvuwJ2Bri6QP6hZm7pIo5sWy/iK/G685C6uBU/wr+OsVLXH/NLaEcNgobNG?=
 =?us-ascii?Q?D0W0ptLUSklVgQIxpAWl3H1+2+NE2ETqgYSls2xjwAh2BJ7m08oYclz0Z/dF?=
 =?us-ascii?Q?lajKn8GLUr0G7IVTFkD5NGMkCbmQQ/AP7ws3ick7wa92RM6cgC92IWM9VfkQ?=
 =?us-ascii?Q?kFStuAgSm4/F2CYDKsrQEidzOMVp6WGxaGntNWk+IwstjaXsjBJE+L4WRW8H?=
 =?us-ascii?Q?GzK2MUrHKt3KMTP0/4T0tAWLvefHpdhhrIxpnRAwt5WNZgnOUW1VvFlLiglk?=
 =?us-ascii?Q?ZkQnwcyId4mVUjlKc8DipW6yXRp8TOPjpDYeYAYdiSWSfqyJxeLBGDp4wJQd?=
 =?us-ascii?Q?4lnR2lBC4TWARve8TWbQicXkh3M2dR5F2JVxVrbGKt8Hca/uJexbXSK/cFXG?=
 =?us-ascii?Q?VT+7NONnBR3NbiimwDFDGUsOdH8c/ggtuS+Crf/W2lj4DIZ5/Pi+kpdri+F1?=
 =?us-ascii?Q?RJzZ179us2t/z2yT4vCfisYkRhrQuUyYkhHYGMW5TqleIt7/jifAc/24b0S+?=
 =?us-ascii?Q?yufKrdCu1PBgdbEXDy0tFs2evGU1M89PYbxk2aQ+gGSL9wox39aH6AWW8a66?=
 =?us-ascii?Q?nPQbcoz6TEmykjeG6/zbx+QOy11OuFADXjE/F0vF5mjhqHh+LeKGdb90xjIi?=
 =?us-ascii?Q?HIz7+aMs3wstGqMlYaHwrpeURMpyE7FFkyAW5fxGbDb4YC/GclIkLgmvskNY?=
 =?us-ascii?Q?KU3vqTm2RA3KLX+Q5b3f60Lifx1/M3DN0Cyu1fSHb8vxRMuv6KrKnhRU9uXk?=
 =?us-ascii?Q?tY24jICP+hDr2VKkInqICMQ/0FXjkm/87No6fcacP8DT1brZ6BBqz3zBh2cR?=
 =?us-ascii?Q?YqNMs2ORCJR9+LDImFfUZ9phOz+yrLzXiy37AxdtKrX7PjDcGcjCZstNsgVK?=
 =?us-ascii?Q?acsJhcckqJDMxRldq3oUZK0ICb1M1bs+jJtuoZYCTqBkXLjDH6OKG3QM6vgO?=
 =?us-ascii?Q?5dQMYHVT3h/7RkquUtWX9gHSVoM0JqjG/scGULPTepHg0jRoNtQMnpuaeIXU?=
 =?us-ascii?Q?qsQ7LCbxxChSQ/yjzHMj+HPIXRexSnxPKo1owh0xSwYWTD7Tg/4r2h0al52J?=
 =?us-ascii?Q?OW2S5MEZVVyEWJ5glAmp2k2DbNHnVoKvi+R5voKwYkBjUZ74Xw++h77GGaGM?=
 =?us-ascii?Q?lirrm1jkRQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: As5W4b6cbosjt2viWWL2l3W0wHws3+lRDGPvzSXOUURWnzSAcXyWznEVvN+Q18zIZ4ACOR+WwKZcqMT3RCWLDPm4rChjdmwg8F6Yeap6OxIcn4VevEVyjwhn1Eb5uYDy1dGpVpttw507fWXq+apA03svsxNRAqjNMe4eegU5kKGElSfTf/s8yhYG7m1Kz95OhCS9wVhaU5JlWxw66Zzdp58iHY0l/fy51pbaaTryJiSdP0eaZ8eV1lrIWWVDr70rmKjj3dc+QjqwwJERtMXWWSiKfzK5nLo9D/v/VYHTS4Ar7doE5NbaCnjanhPkad+UoQMjqwdxpNhPJ/LolCyemA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b14bc684-be5c-417f-c677-08df5645cfb3
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:15.2231 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8O4wq4xQlma4WFh2bp+fNtW5ZzVWY7PxYs00oD+ztLP+ZVVqO+TywkU78PoOEJP8L78mrAtA/0YS2GqpLAtswA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9629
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the energy and fan PWM with xe_pmt_read_sample() instead of reading
the qword at a fixed offset and masking it. Add their definitions to the
BMG PUNIT GUIDs, at the offsets read today, and remove the fixed offsets
and masks.

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  9 --------
 drivers/gpu/drm/xe/xe_hwmon.c    | 35 ++++++++++++++++----------------
 drivers/gpu/drm/xe/xe_vsec.c     | 16 +++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 10 +++++++++
 4 files changed, 43 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index bf4c3959a91f..4e6f659150b1 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -11,15 +11,6 @@
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
 /* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
-#define	ENERGY_PKG			REG_GENMASK64(31, 0)
-#define	ENERGY_CARD			REG_GENMASK64(63, 32)
-
-#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
-#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
-#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
-#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
-
 #define PUNIT_VERSION_OFFSET		0xA0
 
 #define XE_PMT_BASE_OFFSET		0xE0000
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 194b84cf4015..620e1c59c55b 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -806,18 +806,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
 		u64 pmt_val;
 
-		ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_ENERGY_STATUS_PMT_OFFSET,
-				  &pmt_val, sizeof(pmt_val));
-		if (ret != sizeof(pmt_val)) {
+		ret = xe_pmt_read_sample(hwmon->xe, channel == CHANNEL_PKG ?
+					 XE_PMT_ACCUM_PACKAGE_ENERGY :
+					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
+		if (ret) {
 			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
 			*energy = 0;
-			return ret < 0 ? ret : -EIO;
+			return ret;
 		}
 
-		if (channel == CHANNEL_PKG)
-			reg_val = REG_FIELD_GET64(ENERGY_PKG, pmt_val);
-		else
-			reg_val = REG_FIELD_GET64(ENERGY_CARD, pmt_val);
+		reg_val = pmt_val;
 	} else {
 		reg_val = xe_mmio_read32(mmio, xe_hwmon_get_reg(hwmon, REG_PKG_ENERGY_STATUS,
 								channel));
@@ -2625,6 +2623,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
  */
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
+	enum xe_pmt_sample sample;
 	u64 pmt_val;
 	u32 pwm;
 	int ret;
@@ -2634,27 +2633,27 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
 		return -EOPNOTSUPP;
 
-	ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_FAN_PWM_PMT_OFFSET,
-			  &pmt_val, sizeof(pmt_val));
-	if (ret != sizeof(pmt_val)) {
-		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
-		return ret < 0 ? ret : -EIO;
-	}
-
 	switch (channel) {
 	case FAN_1:
-		pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
+		sample = XE_PMT_FAN1_PWM;
 		break;
 	case FAN_2:
-		pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
+		sample = XE_PMT_FAN2_PWM;
 		break;
 	case FAN_3:
-		pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
+		sample = XE_PMT_FAN3_PWM;
 		break;
 	default:
 		return -EOPNOTSUPP;
 	}
 
+	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
+	if (ret) {
+		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
+		return ret;
+	}
+
+	pwm = pmt_val;
 	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
 
 	*val = pwm;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 49005d5de67b..ae067684ca71 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -812,14 +812,30 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+	/* Not in this revision, which has the ADM_* samples there */
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 8a1fd9bc48b2..4885a728a46d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -11,6 +11,11 @@ struct xe_device;
 
 /**
  * enum xe_pmt_sample - PMT telemetry samples read by xe
+ * @XE_PMT_ACCUM_PACKAGE_ENERGY: package energy
+ * @XE_PMT_ACCUM_PSYS_ENERGY: card energy
+ * @XE_PMT_FAN1_PWM: PWM of fan 1
+ * @XE_PMT_FAN2_PWM: PWM of fan 2
+ * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -18,6 +23,11 @@ struct xe_device;
  * read with xe_pmt_read_sample().
  */
 enum xe_pmt_sample {
+	XE_PMT_ACCUM_PACKAGE_ENERGY,
+	XE_PMT_ACCUM_PSYS_ENERGY,
+	XE_PMT_FAN1_PWM,
+	XE_PMT_FAN2_PWM,
+	XE_PMT_FAN3_PWM,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

