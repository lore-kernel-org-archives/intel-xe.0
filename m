Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F49C606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SOs0gnpZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D465310FA64;
	Mon, 14 Dec 2026 20:31:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7953A10FA67
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280259; x=1828816259;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=s28GgbV7YFjeh+o2Lh9yvuun/QxlWrAlYgMZw4aJA1g=;
 b=SOs0gnpZ6wFNu2fyUKcOIemOPj7dWjnVfeV+FHibDwQqfbITvGrnlOdN
 B0yiUktSxXtkf827c3dxYouYsIkbK4Lc5mtqGfL/edKjBLdKfgMPcZuI1
 v+S7O+pAS02z0qTgjdYhe+oF3VYL2l/RR5TEyZ5YjRNshKBrVxUexwB+z
 BlahXiN0hPPn29kJwUQMAOYy/MnxBeRbQ0dchtURFH4QnFryfU9pugRih
 09w+BwJucr9UXCrM1JH9bqlCceVmi1c6QQTO2iF51xiwNJ272geir+ZhZ
 kWn7EIg1kpQkkPa5q0MlW+2OPzpNyKXZKhhww537hmNWoU1Rh3O8LLIUo A==;
X-CSE-ConnectionGUID: Q6j8zHsmSj6E2U+BJgsLUw==
X-CSE-MsgGUID: 89QaDPhSRdyUA78yuanB5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6343333"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6343333"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:59 -0800
X-CSE-ConnectionGUID: ZD9TMADtS4a7LS1h+FsExQ==
X-CSE-MsgGUID: YrYhKm5ETpOLMWCnQLDtsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16678886"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:58 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.62) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pTgGAD9fvpt7JHJV8X00/qjeu+EfUAC15hpLM0KIgqY71b4DvQJJpk+dsOnqLBhJlyl3kccYZWpb3HdbBEMvPoAHs3F0ExjIuYkWkpGFBIuR11dDyLpxXY3VhdyGaINkjydsEYk16kr/Aoe0TpfPtZ/ymF8DXBBpRGbwgZdEsWyGOWUyUqF31rdpt290nO/wOs1ma2pAVeN47QAxJ7HUEyXHdBhP/HoCNx5KLa1CdaFgYQOw3pBUJl2yZQtAGRB6AbdPNEXFqoFxFxfh8wYXiH/ZmfM1oAB/lRTXxMQq9ZE3yagIA28GVapi/eLD78aF5uUN8uO+me4Dgv/iDtb9qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s28GgbV7YFjeh+o2Lh9yvuun/QxlWrAlYgMZw4aJA1g=;
 b=bNT9SHdvVj3ipz+HuGFWZVaD6We9yTDuuFbg4R4htp7N/UdtRTAy/wpHFiRaz+kkI2oanRxIl2gA7/3zMGTUDW7VdDDt37CjSQIz5xChm7rC2AOJGOPfPItZCHVeH+hMrmTicp7rRjlG1P1ma0N8GqKpvoPBbAx7GOsJJG3I4FeNaMsfVjUFmC9BUg3LAkHPNos5NBzNQIqrRC0LgdNi6tx6xy/nrWCtSdEs9kLZiKuna/jZDw12603HeOCLWAgDmuaSataWNgpsVEuVNBMfGgaxqfXn2M6id2bfbJ5Bwx6A7j6XgSx/JJVVDT3f0OqcDZ7pbziTls+QwYxb/PsJXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Mon, 14 Dec 2026 20:30:55 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:55 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 08/13] drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
 samples
Date: Mon, 14 Dec 2026 15:28:14 -0500
Message-ID: <20261214202805.1739731-23-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0225.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::20) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: b895869e-a23b-43e7-f581-08df5a21272d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261022115727099003|261026140227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: PMJ+d/bEm8Ql2yQv5rsGNQqMSzR96IdZz/ir1CHmiTNHQWbOoUI54mMhv5FDTPQ8qoRAZFYrN7uQfcnquewoNBI5f3GIm6AcL16xttNfMYGST3G+Qkys/luqjy81sEBiqJbGQW7ekfVSpwMiCg9faYlbVWOkcMP8FJZ9nbXNMY0zHoBzPcrw//1+7xzvIzBurUVnkNlCF8hjEZiIUqBPg9d7+3TJqLd8CyEH0Q2pYZH9Z680vmngRaUeigYQboVqbp6EFkrUuBkaC4Zx9hzkd8R4Ltr+/uFlVPh3ZyXM4QPcCq4Hn9K1iPse/DsUqGIo445CB+W8XoPce4zmzxMtXoc2FNwrcq13LcxBlORrS+JdAdUnGry2A5NYnRQS8xUfRIBBbuok3pt2ydf55hR74vYMATMr1zAyO3Rugj3zpAVwDsLLaf/0/r+y+CVR1m4UzDYsN2cddsrVvyg0djAr4qqGYlIQdevxYBhtUDppXvL4VAZKlAhv5RAalK603/UNdoAJqOT6zT7ugYgYy2yAaMH2ExPASBhSJe/yB6b+eJzJ4ljUDbXJg+nqUgQaAWsdStHdff0sef9SGkx2LCv41bwNuhLoU+6+fIhrkCJfBhy6V+IsQUWmMbNLmk+YVk0Cuo87HOJQfRHLTxiDjMNFRY+0V+g/JUgx2JUGcpTM3Nw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022115727099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3YCbKYC6h4sUweAmuSiXpP+Wn1W3BfwpUXlaJ/rGsjUwOWOLsKiXe96TxlDm?=
 =?us-ascii?Q?gaeTjw+sJOs5U9mlzEzroXJyuqnYtbSz2bXrMa9SpCGtYPr2i2yVrqeSqmtk?=
 =?us-ascii?Q?qHkaCIoT9GbV4o7T8sdgsAp9tCZVj75eHzTE4OmefpwhBUzQuWb/Eppw9Jol?=
 =?us-ascii?Q?RKgcHPL5CexVdTgv/RhAtmF2J2Tn50EU5aas31g12TEQETA5PtEFCUfn+9d+?=
 =?us-ascii?Q?EFZrrvN/rW95Ff4SVf4EAqggwy8BUBTHxeAF1PfmXl3xx0enA4aeOZhDbXzO?=
 =?us-ascii?Q?15RZgIOktBkOZYqgApRQuRTaDJQ4IasC+AStyw6f0UrBO5IJL898aDLDF267?=
 =?us-ascii?Q?XbxV3rDpozmzs6tbzpqmqH/O7+unWxxRkiGVAzXZ2Hygi+mtQVXRAz8XoGB0?=
 =?us-ascii?Q?cOtPdRMavqaOh7QXSgrPyKRDhHQbSwwNRB3sZ6xU+ay9T/w3T7XT1nR2xMjq?=
 =?us-ascii?Q?qWy9nMtMB2Q5jzOmexbKT976T3CBQu3TRivWqEO2AfcKhR093svDYHPlp3MJ?=
 =?us-ascii?Q?drB3PXnH4aEa/uO/kq5vLOsIjH1Vh/I5fkgDbG6jH52KwbIf3RB0P2saqilm?=
 =?us-ascii?Q?APAItWyyVCn++sdz1jwDMLIuVbX4NUQFFxbFwF5nmRp9F35dSfAsj0wLvWP6?=
 =?us-ascii?Q?tZy/FJAseqyN+05xCSOqwTNGRdJfmDKoSbz1N7Uh6oo9sKy5JSlSN6LPYP9y?=
 =?us-ascii?Q?gFuy1dDDPn3j4wXteG5CUAR11WKsCzi7IYBKd95n4FqBj08VCirhX1gPI38G?=
 =?us-ascii?Q?4C4ey9rY4AaMPYV3rEvRw6Zgm+CtLFPOjAZe3w85efYhfoVZ532OASHd9dbx?=
 =?us-ascii?Q?CFyiU4p4JHKrpWt1N2d8As2bWLHbxUGihKm6XeAlNzinxzprQgQuk3F8NRXx?=
 =?us-ascii?Q?ci7N9Jbd2WaRcqxxAjaOYxYqCkcPDJtotcTXw7G64HJARiBd8x1qrDw0hNUw?=
 =?us-ascii?Q?VZTCtbSQ22mdl6OkkEDRx4Y2SH5RSud9GjCWy8GJKycwoIL6z/2oASc2387z?=
 =?us-ascii?Q?cgs+YGfXlNo58j6r94/lfgg4/IXXJTmv+2lphTDZl2oyJ3jJ0qQns5lL4nJ5?=
 =?us-ascii?Q?0KSu4tNWjeGM/LT0Xy4gsUG/gjLxR6cXfk+S041gmRzYPNmxZf3lHBQUR1kW?=
 =?us-ascii?Q?IslQhwvie0Z8azq3AVsShe1qNQWUcTA06Cwrs07tf4q2ebeGAF9NTTD3VTv7?=
 =?us-ascii?Q?AO0vdwVw22ianzHy4B2hrDVs+fW9tE1AIGrH281oItF9M5A8K5OR81kdHUNx?=
 =?us-ascii?Q?7VZT2ThPOb7UI+LMqp5FRGIlDMpCF4G4OIDnafnUoyS2jmPPZenENG1MELEp?=
 =?us-ascii?Q?WTrf2sBGhMbveaRtXBv7X4YvAORqpw6IQuh0eveMPnZigHz/hnQQp1Xk3Tsw?=
 =?us-ascii?Q?5RRlmWRz7vopP0QQrHsvjPILDZWcO/cZQzFENRxyQhYk8oFGg4BDJfuQCorb?=
 =?us-ascii?Q?FQJM61rF7KEkkRvoQx3ZE0XB6mRNfZBlhbXrxmIHlqej7q+qx4cpCZBcEPQF?=
 =?us-ascii?Q?HRNvvz4B3Fjp4KdC0qtrlX2zq1x1pQTx/wT/pil6KaAVztKuF7Mlbrcy2ZKF?=
 =?us-ascii?Q?LYL2lssLhrYmhzbyDyu9EZbwwYh6A+0nY7LJLYOMxX/bdjobUWCd0J//sCR0?=
 =?us-ascii?Q?ESPaoMwXryRzhA3WNAzRCj03Jxn+WiY7qkewcvh3oENt6Ls1vv4qQkH7EYEY?=
 =?us-ascii?Q?MDwdUFIAHT0G6N2ymtB69G5XhJoicwI2Qk9xljHHrzmBtHs7F3VntI9WrlJk?=
 =?us-ascii?Q?I96RbtwMFA=3D=3D?=
X-Exchange-RoutingPolicyChecked: dYmNu11UAeLnhzUf2K6yovamy7PTEN13CaJnM/FPYMMFjO1epkhfzbLHODpXi55N1bUAFVkyxfSdfp7pJA/0t0gvsVd700mda9a26hPM6NfoMoj95qfCIWL7TxQBlgrDdePTJ35ZKhjU8GLrTUNcWX6g0skzPZ+Cw18XHYY1iNxLV6vFgsv0bAwbBPhg95H2z77vueQ9ptxb+69kcmYKggOsx3cqsLwOKk+/XqGau//CtygJxRJ7gw+B8vu944Z9Ryq8jSv4bTTujsQfYkcjWrgpktbPE310clnQmbj0N6k1MOIAcjRcsyge8k2oGxws2vBwD91Xt7ECRvKR8vgvug==
X-MS-Exchange-CrossTenant-Network-Message-Id: b895869e-a23b-43e7-f581-08df5a21272d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:54.9839 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V8Np5k90zt4+pINM7oei22dRa1Wd18A5RSC9MmWC1Sk/TkVngT1CHcT/3JNa3QElQroMqKA4CwKDjXVA/vv4rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6446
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  9 --------
 drivers/gpu/drm/xe/xe_hwmon.c    | 36 +++++++++++++++-----------------
 drivers/gpu/drm/xe/xe_vsec.c     | 16 ++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 10 +++++++++
 4 files changed, 43 insertions(+), 28 deletions(-)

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
index 194b84cf4015..767c6b29e114 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -26,7 +26,6 @@
 #include "xe_sriov.h"
 #include "xe_pm.h"
 #include "xe_vsec.h"
-#include "regs/xe_pmt.h"
 
 enum xe_hwmon_reg {
 	REG_TEMP,
@@ -806,18 +805,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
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
@@ -2625,6 +2622,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
  */
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
+	enum xe_pmt_sample sample;
 	u64 pmt_val;
 	u32 pwm;
 	int ret;
@@ -2634,27 +2632,27 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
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
index 34a21f2584be..b03cc305beda 100644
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
index 2c73e28cf125..9f5c0783f1ea 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -10,6 +10,11 @@ struct xe_device;
 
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
@@ -17,6 +22,11 @@ struct xe_device;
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

