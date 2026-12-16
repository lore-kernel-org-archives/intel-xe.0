Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF0F606A33A
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EAK/BQSV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFBBB112BC8;
	Wed, 16 Dec 2026 18:59:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72E15112BBA
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447585; x=1828983585;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=f7JGNwz4SBz6okKV7y410TZvZ1KM1uYANKtvlZwvL80=;
 b=EAK/BQSV+vWxa6dSEiYDCfmb/GY5BsTepTso/Wb3b92kNXf1KWojyOdU
 qpdFh84syrCzJ/jaxlc/xrOwc21fX3HftElC5m2uU/2CM9uTitOVy+rAe
 dcfctuLGDHZ/DBpUjb2z/JDj4OdMoeX5e+MH1s6Bc/Alws8QhPeL3+xSL
 H1x7CyMnd5rWVVjVKbdi0yDAkd8nsUuhKOeZrVU1OSxg3Ggnq50PiwA7Y
 q5eUsV9ZNvKsRkeLTE0p10Pu2+m50pR8mh9FFBb0Wb+5Jor+LllpYEH7C
 JZrFsY8+inv8OjixKT5lIwc1km0hTedKZYla5jlcbuV++llZqi+5sQ9eb A==;
X-CSE-ConnectionGUID: kYpdLcP7S/q9rELIrBYAjA==
X-CSE-MsgGUID: 8KM4ulRfS027BbFrHpekbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552786"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552786"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:42 -0800
X-CSE-ConnectionGUID: iLD0/apOTxW2W2mfq28rcg==
X-CSE-MsgGUID: ErVkNmIjT2qqegepw0Eb0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17196999"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:41 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:39 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hX8Y8S9gSjLtedVVVbWj37l3DeupXo8m4m6M7h/KQ0WmeAfRNI5poIw/ip004UD0evfnQsQGhq5F8UOpqRzw/QnDhknkHmsWeKZ0eh5cmkVV1pJegoreYePeNA2yNSw8CxDH/cZZCR0tLWpbo0sKm7ogJn953crmG+43pel+YYKS/EqrUJ2hucxWEiy6LAQZQatxVYjm0kmIzoOVBQAy7jLHVXOmVdAAOYhmbE3XoNTngR6tgFxnTWV4fh4ve1NUR+7K3MRMuo1nspXeGcZG7yXSX0Y8GrcVADIWU78Daz/MPdGmzmiylzLvvt5V8YLyT/xOTPrbwDqDVpaFWrjGkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f7JGNwz4SBz6okKV7y410TZvZ1KM1uYANKtvlZwvL80=;
 b=GcBG1lXjwn7fVFnuLlI2TFrSpNncH3sFFhFYgi+ijMnuGvZCpyrnio17sVVZDH1tiGH8nkNZ4bYE+okx5CBMkuQt1VguetfjeVo2PWVxn4G8KvkA509I3FCRg0vCsI2pcKj/kbuzQ2bDD4hKRjF6Rhvtj5C7ClZGDsTw5KpMc+ImWhV20MgwR884o6wH7HNV2w8gdUp0N7+aT38xMrjgXiRs3w55PGrV5VjSm3+lSqUq5BVPVMbGGu791u+N6T+x16mL1WvkIKKSMVnxWoX5LzvbWcVi1IIEpURzWJ9MYIGG7k6z/tZaLiXalYJtM0kHPRtmvYNxm/NkeI4UxRHlsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:34 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:34 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 13/15] drm/xe/hwmon: Do not read the BMG energy where the
 PMT telemetry has none
Date: Wed, 16 Dec 2026 13:58:16 -0500
Message-ID: <20261216185802.1920764-30-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0014.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::19) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: 57fee804-ca82-4c44-f4b6-08df5ba6b96a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: e/SRxoB0qeqojzQxphUxt8uM6ZifoHqGa1QIIM2tEAl5ONqhxpzkWg+lXJ7ptKKCY7+YLiKnxh+254C7N5yBE0oB3EzQ0G4lug/iVwiZP3cfhvwvg4OVe5Iohr3UFdWNmaw0EpmfsHZyGnh5UAV9trD22NgQiIgOPe3fdPq97buEM2Ue0YzJ7+TK4R1ToOj0Z2Mvf9hf49aAB5tK0QpUgHc/tg/hB+gvYBcxzja4VlCBaFApTm+Q+7dx7G6KJhKh9fgV0N+xnuAynE7KL2rXOq6m35IcCxvOpSb5NuQrVNPZNM3/+vRCwGF23egN3k2OMvflmRbS1Mypq3Vq4nNgJLpdXRV9Lh8Wp7RHiV+zvgOEU8SkW5ipY5zWPXsIGhL/1kamA2wHcQM+IM1BP5hFRFyTNtrXeuj+uQU6i0SxeUa/dJHd66w8EyJMIVVkmzlN8XEhuBsiC0oH9jtbLTMDW7u78Ws6ZLA1VdurrotO7Q4N09QXbVTPSBAi1DsgoPCQZREVEBqcOZLEeMZZSi+c1aDcVb0CRoBv7yZV5/B2XVUdB7tjRJ6nsCN7ip5HoFsYfvGVRbJOQGU5FxNgCf9CPFdcpCu/bf+1VWmA4kU+MfRVqMe3Ilk/zLhKigL3dHiKhs2a17jI7HOQXEXfDnBwh3x19g9vDPEeirnpi0cmS+Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lBnejbOgJBYH5om3XB8IGN0qQ1MBbf9amqZMZ1Nd/LQZG0yrT7x/ftd2dRwf?=
 =?us-ascii?Q?u2jD/Z/CDKSOHMwsE/6bxM7w3Ig35oyQeqGGHplFsAg1ZDQdGlAVsEi+bPj1?=
 =?us-ascii?Q?y44RaGXnTxNkqFNWAhqTsgkvy7xd/I6ESt993iNKyXfDCOqXI9IblviHw2I/?=
 =?us-ascii?Q?cy2XyPSufc7bsEaxj5Dzegsb7UGaPRpb13y/LkLTaAFQFjd1HXP4exvBfdY8?=
 =?us-ascii?Q?/Le6YRFveu2Df4RFzwibEdNEiVGuIb/4Wzxlwg00+bC8x2+I6WRu9O+tk3E1?=
 =?us-ascii?Q?XMW0zTFveI78H8AlxyYupq9IumhtG4LkNYgWWLCaukVbbQPIaD/dLxJWUSMz?=
 =?us-ascii?Q?vxVii97jNGpxPIPDaazkaWVmmXRKX7brUYk//EgS3J9NhEFdYLdPxy7Uem9V?=
 =?us-ascii?Q?CWl+xXMRJ7TyB5bUGmKFVxSDNJ8A4JbpEkZwQ0eAzjmCSXip7SFKBHbPrUWF?=
 =?us-ascii?Q?ebK7ZIKGpQJYdYtlzUwKU2e+ni+of3LM0HWp6KolhWEolR4DJuf0jnGZDpoq?=
 =?us-ascii?Q?ap88uzTWCbcWQGfF7P8mwksMXHiImd2BFBOzfJc/Oo43w9ya4gVNMr0wVz+4?=
 =?us-ascii?Q?P9I/1rbLgqhID7DYYVOkRU3MsrAC0cSn+WP5AgNnRlKJlsJwNQ1JHZO/eBuL?=
 =?us-ascii?Q?WBIdJD6kSCTYyOGoXTveLDgSYMo+lfsiruHhRJd/1tlvO4E6sWR5V+I8MTqA?=
 =?us-ascii?Q?xK8V0P+6fANue506N3vv6w/05fBaviXImFZyuXkAlidTfCmwp6mFiPs5ykby?=
 =?us-ascii?Q?TCMIUxOqB146jKMRPPYXsvwxH63hzuJcRBgKJbthC2tHCgGYff356KEez8kP?=
 =?us-ascii?Q?XEMa01aC4GcHRYbxjzJF7/w0dmbYhbQfGYRUlfMO6584YZZXi7a/luwMDqwF?=
 =?us-ascii?Q?7bya045ev+iMvAiUuswZ129alVrVxTCMwU68M64imZKhNsjFhM8BpID1Yd0e?=
 =?us-ascii?Q?bbyxFiXkwBirValkuF61L9wY8l/piUfmrqGtnGSXKl3Qk0y6Chmo8vfzx1K2?=
 =?us-ascii?Q?aVFJZnzLNBhhBdXPFmM8/CYOVR2WDKWvfOH8HOnCJQ28RoA/5+3lfuy3TjhD?=
 =?us-ascii?Q?1cLGS0La2qaeJf8Orap/XRI+/LOHWDMAt1J/EmNAcfNF9UwgiAbyiJwbZqC8?=
 =?us-ascii?Q?mTap4jKcPd45YPCta22K5JiI5xbxAKJZwTCCwjC9C8tTx/QBRKCVaS/B9I/F?=
 =?us-ascii?Q?DRm/6CsVpvliQB5eIMwNd/NwASMozejob5gUH8CBAslgwjoFVNy1hYlLysgF?=
 =?us-ascii?Q?OV1MtQNJ62+UyN7YMdnJ2RGED82xyMlxREgrz7cbhafEnpmZoiQmnNVB7agF?=
 =?us-ascii?Q?8kK7dTg/sfYWVUqPwYtLN5fi6K/Ihj+6q8da6FzjQHDET9Mypw7yXYYA4H6V?=
 =?us-ascii?Q?rM/6xRCgiMZvFAdrnDz8zVlvRqV0Vttj0sa38LJZRrxU3vvIKnvLaCZ/JVD3?=
 =?us-ascii?Q?JIpeu7UU0FgU6YIxfoesMBbULbM/oz5glemcTzsFUaWOnIpMZYp/F4MCTNEk?=
 =?us-ascii?Q?cmpCEMECfXta86orFovdX1G2vFaAL4h4p7kquZOSJg8aPfc7zOmAvSnmj4i9?=
 =?us-ascii?Q?6jiJtQrp9p78NLUiHPA6VB3LR+5+NB1pltfiZ3XaKaZMo+OVbIcDrgH3BOKZ?=
 =?us-ascii?Q?AwFbThYrBX/RFdSZ39NnLnKizFLQ5glnud5hCt88ZzIkPmgbBoR8311i0R8f?=
 =?us-ascii?Q?+chVSs/n8p/YJw5fvOfTOx3Qel73pHPnjREuoUZ0WZ7jGbi9CEXlttaEAx8Q?=
 =?us-ascii?Q?HiSIQ8OZKQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: bzoXKklSVqH47cqZqx6GJw+Yuqh8SmN5OzTNNErDfYsm+9lKl4bqaiL1peNzh0TuYARtHWes18hzbAZl+6MEuaZ0epY4zvywJw5e5BU0fpQGkps16z7DNkBZykJfTGI4o0QJo9xIao+1AscKftF7L/pP63Y2SxEfk7qSo2V4/eG0r0erdB4k+SuFVK+NqGL7mn05hr9wYYmUoKgOdq/9eX5qwa+xOpl0vLZNwkrxjp7O6MpTqRS3bzBhgKwfgZYpNc7BmxuQilm5RGbBEQcOtwDUjezoqP2KtHPq5O21euDaX6vVFtuJ2zFMdvGp9ZqUOWTEOv1CAEeR66dI/i/Qqw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57fee804-ca82-4c44-f4b6-08df5ba6b96a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:34.6022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MfexJr1Z+WOIOOIFRl4dv4BtVdsnu4RDv3q3WgVO4NImKR/e9wmr2A10NQo+64HBGOlEp+Gg4Hdtx/W9bFz9ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5239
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
energy samples: where the energy is read, it has ADM_FREQUENCY and other
ADM samples. The energy attributes are only hidden there because those
samples happen to read as 0 at probe, and would show them otherwise.

Leave the energy out of the definition of that telemetry, so the energy
read returns -ENOENT there, and do not warn about it.

Behavior change: on BMG with the first PUNIT telemetry, the energy
attributes are never shown, instead of being shown if the ADM samples
read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
where the energy is defined.

v2 (Rodrigo+LLM):
 - Log at debug level when the telemetry has no energy (Karthik).

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 0c5405d3aa4a ("drm/xe/hwmon: Read energy status from PMT")
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 6 +++++-
 drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 767c6b29e114..4fecb479a7e1 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -809,7 +809,11 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 					 XE_PMT_ACCUM_PACKAGE_ENERGY :
 					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
 		if (ret) {
-			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
+			if (ret == -ENOENT)
+				drm_dbg(&hwmon->xe->drm, "PMT telemetry of the device has no energy\n");
+			else
+				drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n",
+					 ret);
 			*energy = 0;
 			return ret;
 		}
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 867c43ebc317..81fd43d499d3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -819,9 +819,6 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
-	/* Not in this revision, which has the ADM_* samples there */
-	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
-	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-- 
2.56.0

