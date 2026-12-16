Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD011606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gTJ6Ba+a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71E2A112A05;
	Wed, 16 Dec 2026 15:13:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59C5F112A10
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433990; x=1828969990;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=wjYkjZpwD221YQ6GF1D+v0cZxwlbprHNLio/d/eYMJg=;
 b=gTJ6Ba+ag6FVSc5ljFKW4KIwdWvGqD8QUnjW3PIh81vQ5B+pnRzWvhbN
 qTOtXdxvQQEjjXrbMhdUK3UDKe7XgACXtd5k0QT6IGPOb1ukJumH1EH2H
 lQYwhLGxk05GlYh+6drUakpeab2svrmZ9Vn2Xh/VmuXT7R5Xy0KDA6HG1
 YMWkhQNmQLGwiX3fX2jio4L/KKbgpBcBh/KvdTOg32LKqOJsevrLHqV2e
 F4LG0Qt8eFkk80LMS3YrVSwSlHL3zRSa2dG6paT2kyJBy/siC/L842j5T
 Nww/QpwVaSaLBbKPvHI9ydz5FgfGV5ZTb0lDYeVgi5MjZGqlvuboioCNL w==;
X-CSE-ConnectionGUID: eGlTTwMrTQyFbl4VOoAh/g==
X-CSE-MsgGUID: DTyWa3JUR9y1OOcK7mbOmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6547300"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6547300"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:09 -0800
X-CSE-ConnectionGUID: VZOGyMquQtqHzUJcBeLr2g==
X-CSE-MsgGUID: XQ+yiibyR1uk3nlD7TYUBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17231556"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:07 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:07 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.17) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mQW3owNY/SUcqmMkw1VEaXoHy7Odv/YA0r3ooSG8biTBx0QOd3win6HWwypwHO1VGx3fxkooGaVh2lGVmqX9ksoy7NsRr3ni0XsuYexCPFz42ijysm9HkTXqK8ahHNiwsE71ucsEqPRwg4mRqU2tYKXhpdSy21Vvas3KN5HKsj0yldPDyS7/QLjlVcq/KRu6UEM2Im8Cuo2ceVsoda8o5NQIhi57rZOahJjJD5F+btM46AFfDlQWAzz+X49g1XGUklyxtIpJVZI1BFEcK6hnwL3LyavLOvNDGur2aEJhkOOceRjrwE/E9O9vn3F2A+yZhVdWz0KdOfJy3msoxhB5BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wjYkjZpwD221YQ6GF1D+v0cZxwlbprHNLio/d/eYMJg=;
 b=ncakAEMZJvfThuBI8PIjiffxBWSn0HGJSt7m9Gl4qQrRzBEO1ok3E/rOZuNjnhv/OxP0R3ytwh1cVGsOrun4kRJtVijIpDqkNxm1RQ2AmIn6q4/7vgbCHIFny3mF2D/MMQMjPrtdNsop+cKcpOl3Sll1l8F/LbXYl8Y7aILcniibVz2+k+9/4ZRNUq0xYm++ykL5nou9a71kR4B2ckjnD6aNI7i8tft6RkP5TW5NC5BNnz5hVXTfp4dnd2XLVUmMqyXQn+c3kWsB3S3gNGqYv0hcA6g7ElMaq1SbnQ0NrR4TmPv/mwdrSpY7MwiOf7hRiaQvGsxTPR8U1vZunN+IvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:13:00 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:58 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 09/14] drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
 samples
Date: Wed, 16 Dec 2026 10:12:30 -0500
Message-ID: <20261216151220.843098-25-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0196.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::21) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f66c81f-2691-4891-c1c5-08df5b87117e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022115727099003|261021123027099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: X9aLZepVjwAxuHWSryRlHobS9un+jfEL7vhOBml5+dhyiN9G2HY18yV7LioC5fV+vGMGAOZSxPsKW8QN9f/KlfDytfDlcOSP7EDFwvuNn0eQLWh6+5xiKQTtj2LsyzmXiScuQqUkEivMgb/uG5ayfyhNlJA1dM0M/GcdozfEdybkLabH7kK07wemrKPZsgVyuTNSNYsVpjSt3gAO6KoDb2bkYhLUPAOo8NHyIHGC0JEOeaWCv6r3TSBRavVb2Sb70scHEGxUc28z3gKWZM/vlc1FKYpdYEV5EpeCGTIdPzoiuE7R1J+PKYgsIY02BQunRe6g0bLFrMIVfCKZ2NyJsKhL6xxDlx5gBZGjaPkBzF9QwTlfEMagpklgQg9OmgiXq5TaSbx0VP185Vw+Rvh21leUYbIICuGtYSDmq3Ii78oXc1Jw4YLtly49bJFLik5PMlsgLqQgQyufbl9OzliFMAT/+MAId181d3W7/bFIbVwz8Npeq5cWp17mI3hnY7nebCUKTuv88o68ArZX21e60HI3vBAiEU58M4blwy7R9j0tPwBInOGJPLZYRdop6c8O4J53+G2Vesb2IXkvfH68GEt1QPVthy7rebuXbN29bKS/wN0eB/IY140bBf8Qf/OXMwESVCj9KjC9xLi98os87r4p+857WsESmbu1AScI/O8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yJ/111PQW7uWTJ/nQ+X7AQNP6iRh6mxPxR70yFsoLiUCINtxvjvZh3CNtGgK?=
 =?us-ascii?Q?QPklwcobwI11oNdMN0mG9cRxZXDrkDCs1H8ZlJqbJ1Oe9c4X30iy5mizxFeq?=
 =?us-ascii?Q?GlmGxBMin0ugR8TJ8Mve7g8wnLGhCC1M//Vx9SBCZIxxGoAkT85A4MybEYtE?=
 =?us-ascii?Q?HJ5HDkCZacL3H3cS4n1LN35SvVjY6KWBDB+6YWVMoCD0a4CJMyod9mxkvSmC?=
 =?us-ascii?Q?FablMdGQ5A2Ddrety6FJeE4zTm7FS7Uwkyb/dT8+G+iSvdeuujT4wSq/QGqs?=
 =?us-ascii?Q?sSV0BcivRRHse5+Oac1mySkiaW3q4DdSYsOh09DaN6GucQTXk+1TF2mMFSst?=
 =?us-ascii?Q?nnsY2Owa+ir27qhKhh5K5eBKC9KfT+1Rii396OGuJYrqg4emDKMM2thSwVFv?=
 =?us-ascii?Q?No5/jdD5Q4sfwW+xRJFEiMQizn3J1UUhsKk3vtiNLekqQiWnCGxLmmRIGNQb?=
 =?us-ascii?Q?yOSZyjz2w3eZuv3zH8n4JcGxLK3VdGI0feivvlwnlRm7FroxuMHz8BdabKuq?=
 =?us-ascii?Q?psXBzwJPW9Hukl/cprdFD2ndTT1Sb/UTupjfFDIpGk0nhRdWOCisAojSM/Wm?=
 =?us-ascii?Q?YWP+dwBzJClfOAQGl6CZh0KLFVd/R/0aQVsfF4RV9+4sYrSzPXfAfkMJR7wz?=
 =?us-ascii?Q?xN7SadKGba0p1+CGQYxMzAZdtoaMY4NeLPouT0zpqRKYRJHXvD2uXAG7SDy3?=
 =?us-ascii?Q?/dOSY8et+kfR/R4LVpgNR6/l4RWJm+quXeLG+C6olgr0c3oseHGIK4IeTFeZ?=
 =?us-ascii?Q?mb2FU45iPVaA0dba52AshRk5zp9spkSkNrSa9H+86SZN1bcK/6iBQimZhbRB?=
 =?us-ascii?Q?OrUSAGAu5NOg9w/m7vNiklwM7+0vHR49RKE4wAd4ggji+pJtiKs0MPBbSpzO?=
 =?us-ascii?Q?c3C05H3lR/LGqTsMBzVobOaNxIFl6Cxzg4PSA75C0/4wpgAoc2DmoLX6f9mv?=
 =?us-ascii?Q?VBsjipwNhJUyUXMmw+IK04TCmPaBlOu7OORTWcj0oZW8m4otHYCV2LIgoYkQ?=
 =?us-ascii?Q?FZw8ywQFJCUNyZp2sw650vp9pg59wh3A8Z4UHj6RURepmjnQ8t/qwyK5Xz53?=
 =?us-ascii?Q?bgTyYlgPhrMoqH1Fg9Qt84IMaILqbkFocv5EpmEzDsrwXGuUlEKgUAx1TyMy?=
 =?us-ascii?Q?kY6eH+l4LaOzhQPpNBNrjgTsihaFjT4nDTJtfSqqFBSueXknHgadd9CLFdmA?=
 =?us-ascii?Q?kvdMTrqK5oU5fzzTZX3UPYTetN7l7DIJWJ/bTOoN4kpUMcnF8tV97Qk13Nry?=
 =?us-ascii?Q?iHUmj6N3f3B8H4Qdo5h2MDK2478bkECkFIJ3c1LP6XioLGwGdC2GU+gcd6aT?=
 =?us-ascii?Q?1zccHhXczCTVM0IYXfikCrQl6ykZp+NoChhs4myUnzY+KWrV2CoFGWzznI08?=
 =?us-ascii?Q?25P/hi1ZVXjBgK1Oxa1Hf/FYOU2DvrOa8Y7KjWRfy1jVaDHgIv2gEuCJBMaS?=
 =?us-ascii?Q?esszED9lSQTqEwtFuNe+CT6fkbP8moLOhJqLip0l1VKQXXR+n2LArl8bJ4jE?=
 =?us-ascii?Q?Q4tI8+XkAWpKhUdf4KaCVr4fB49P6oUHRirPJTeWFSNhaLvrYD0IS5ZyM6vl?=
 =?us-ascii?Q?vZozqy/yvJJudUyh/P1P5BUIBEcMann0kAuQ8qaZPBi1FaOt75HJuu8LlbLJ?=
 =?us-ascii?Q?Q5dEjUl5FiCOwp42bxuBmgRh41jLZgLnRyrBt/Ig2+B4WrIhiyJWx0ibviIX?=
 =?us-ascii?Q?iZcgMK7yxZu5xgBJESTeJbovbl5jHvyql6+n04dLZS4M381ZFOo3kReqU/Uv?=
 =?us-ascii?Q?9h9P2fKPSA=3D=3D?=
X-Exchange-RoutingPolicyChecked: UGcApAeJw2ctQ6J/8B9zdJ47j8FyixV/kqwp6vtfyaZV0vremZ5bYU5k2189HmDu4ipvQ/z+A+riH7FMVFIiibcmflJqPNgL3NsJo9JfjYEegOPvyzvRWNc17tjBwqghza7YhZFe2D37osc4Diq3CmqB+J8utLOPMc9/LZf63wlh3zNKCBrcz+aVNz4QxcLBRhi+HW0PJHMZxpRBsX9rQfQUeay3xyDnH0h8R5jCWiLQst62JfqvmCs6ZR0n7o+UnMdZjx09lWJjOlvAoBtmUAlkHwyFgV2fTG+SV6MtT31DcrMNi9ijEFkqONg4hmOUQ1Q6j17VGBtrLAYj74MK6Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f66c81f-2691-4891-c1c5-08df5b87117e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:58.4302 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mw7Qc80eWvEwqxpi6F+MfXWYEPVSEPoyPQJrSdCfbVGZJAJNu5SMM+OMGmDIn8BLLQr6hdprckqWZj1JqYcViw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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

Read the energy and fan PWM with xe_pmt_read_sample() instead of reading
the qword at a fixed offset and masking it. Add their definitions to the
BMG PUNIT GUIDs, at the offsets read today, and remove the fixed offsets
and masks.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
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
index 72d39a9604e1..ede0cee8e872 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -823,14 +823,30 @@ struct xe_pmt_sample_def {
 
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
index d0844a2d13f3..87140aa747b0 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -12,6 +12,11 @@ struct xe_device;
 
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
@@ -19,6 +24,11 @@ struct xe_device;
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

