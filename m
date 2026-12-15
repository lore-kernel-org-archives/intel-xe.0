Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5D0606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H51gCeWt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0321310F431;
	Tue, 15 Dec 2026 03:36:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBFD410F1BC
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305764; x=1828841764;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=pChLDbB/6mbjH0A0rPxl6RFaig6hPNu8jKDB5qFZd/w=;
 b=H51gCeWtzjh+YHio2cmr6OOG/T4xed1Fvahk4iseKb7fzjcxpVEeSlQ9
 VkBjgUWIkDA0htUo9n3IZTDuleApny84wnD4KG4dRnDx6Bp3R3zCnm3JZ
 HgwK2NfVqxvWFfIiPiTYkAf30Kh8DgGaM9VNVY/HoNGo/IV8uyprFqNhx
 NrbwQ6bmRGr6XA0PAFQoQF2G9eQNmFn4DvXcBBkGAMFYygV0zAtC11lGt
 g7flnE/itAvsmZaTCSkNSXsySQvIjmWtPJ4B/C0nFUXMqzvd7E3z12OG2
 M9y3g7qJsyfAcu3iDy6iG0S4XNX0slG0xiawdim6CBzC9DW9nymSA6deU A==;
X-CSE-ConnectionGUID: IWsKX728QNur6CBRQJX4lA==
X-CSE-MsgGUID: M180FXBQSTWZQklVDIaK3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342537"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6342537"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:04 -0800
X-CSE-ConnectionGUID: X81BS3V2Swmpoojkb7qt6w==
X-CSE-MsgGUID: fxqM5nW+TyW3n6hB7gzDlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16889462"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:04 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:04 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:36:04 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DfJJjUxdv3u8zNoLt+2p9NSHnoTeUYT/L/lx75+6KfDYIeB0IpDAjDLx8JnBKP/9phLgTzly06cF7MR5AWzrOkiuB0lts5MAP4ZCcasszc15sHXUQa2hDN/ROYsTtKdCGLTnDRk5htOHhvCBRywmaTBAFThwzHgYbijN5XUGf9lJ57O7cCcULCDoEk0P/byhH/vzDv/9aQGJMgapBfJG52mwUbw3gPmY9EEgO0Z0TvEdsoeyJsTdo7ML9cGQR6imhXAqgRVzrYJ9HItl+oL2ADag++M6UqGydtfrMYiZfu+iqvo4/NChFILMXAcAUPhuTRSqlEyPpMm2zq8xhb4eQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pChLDbB/6mbjH0A0rPxl6RFaig6hPNu8jKDB5qFZd/w=;
 b=mhWGyIHRIHm9+DeLgXunRZ0/8DBM27wOKRpN7p67ETXD+Mipuk4vKy6MaCdfbjxgOARSZSkGZbVeKSDFMnzVl4Sho3B8P1asTjSD/e5LNMogY1JnBONeuvR4gKVmgztw9VbJedjUGn0xg7xhjrxsEEbEg0uu156+lycy/TXTtJ3suaJPX3c5du3LthrqN14d4Zz0p4hcdBeBd3odPG0rsrqHxF5Uz1x1NKpd1lBpHeutLwTMo5A7r38DdPybz8Mi5L0C4GmxD3XxOOJlXzG4Y/lxRnCKvkNpKASB0Fa2P7TVbd8Yh7JoL9XFAYE3C/cOr9484hPMSLUR72wCbsJ7PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:36:00 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:36:00 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 09/14] drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
 samples
Date: Mon, 14 Dec 2026 22:35:42 -0500
Message-ID: <20261215033532.2970763-25-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0018.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: f9352a18-e0e4-492a-d951-08df5a5c89b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261022115727099003|261021121427099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info: 3d1v43oUIwLoXC5AHrP3dgasSiIslC13aqtCDI/CaOM4dmTvaeb/W5X58l7cuZY4pICvniSXCIjwCZvehjeCcUnXk96TkC+hUm09nnGmJghpMVvFnYVJKZEFKbJhUeYugYtEBp/F+E324E2WbHdJsYmfPwQzPqQsT0TlJyOqC+C4yLOjEHLKPESMTD8sttKNjg3wjF1e4HqfThevtQRw7zzf06itzEXWiz7zpP6p7Ky4mrbFjls4rokQos913BIke4Dx9rvez28qk68W5p+dsLSMg8NfFZOZIdLUKMrWTU54ww5ClNlRvWZjxMWuKuBZLNiiybgPkIAfIXOpUsDcWCwqWk+txAmN/GXLbNM0OX1sZRC4vqFe9s05S2nlksygmxkC97NyRbV5kH60pXlwxHyf+ofR7S6d7VhvZqn6VyPcUzBsWckH/7bzftFSezaK1i5l9mawCi4lAgyH6WDKOcU+dWbBeiHidkCAcaffLdBtsTm+kSea7C9gtQNN2W5uMAxbTTzI6oO4YegEIkyX2sMR0JuqEliiUoGeazLF7ec3IxkBLvblnKIKFySP2gf7Dv8WfJARKadTkgOz5IZ/vqn1Wz2lEisr8eK5Dznh1DQ/pZQYma1Ejo/48VO5e/2GBife2T+IlyB8CJkwJw+81Nc1R72ivND79WTX2im+K2s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022115727099003)(261021121427099003)(261026140227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tkVH6zNZoxznY87yHoUnXEJfkFBLIG3GzVSK1sYsOUycNV3U2h6as9dyx7Y2?=
 =?us-ascii?Q?GI4egkga1qvdbslI+QOEfZeszC/YwPfAb9Gw+yt82IK23mldI/pc2Ohqfrab?=
 =?us-ascii?Q?VRdTnPV5mqXK85wTYebhXxu7royWSWL5w7Ts+SomdGydjWeUS/SN6L+kybNg?=
 =?us-ascii?Q?54ns7hV5jQXYyZ2QDYkAO1TudbLqphFmOY66IFhXBC0QpnzO8+ZiPOvEO29g?=
 =?us-ascii?Q?UFvkyTr4DPMzs2pXMj8f1EF53vSoZ3gbS+L5ChdhojPqwkd/y5wnQk5KZJeN?=
 =?us-ascii?Q?t9rfvRtPYtupgfhdPFR46lKmBtTZleXdbjBSu3AdfpYgscl0WVUxLHEk6S+r?=
 =?us-ascii?Q?G/G8GL6eVVTV3uj2B7oiF/euupA8Stv0Az8F/QINqwHnDBLhReshbWdymxot?=
 =?us-ascii?Q?ECLQAe0Eu6OH9XZJ8qYxkvzS85QaZVyhr+tm4VnzSIdPQR7knofvjRaxxCoS?=
 =?us-ascii?Q?zLRayBb5f4cvCLzf3MUFHAPpRriLU1B4RwDJxplHfiD1Kc4Up5o2E8uiXlya?=
 =?us-ascii?Q?OmDGZiXQtLS581AlBQvP1zE2QbqLXWMk7UMnzNcwJRfz8jABNXEIMX/yuQkY?=
 =?us-ascii?Q?+A2lPkDZXqPtiuMbuj5qwxSoc88rAe/d4hl2zix7a3TbZrp0D56OAoZn7rYC?=
 =?us-ascii?Q?MusRi1qfjUUNTKCYp6Cn34wOGCA1NhG61tY9pv2ImhRNh0YSSX4SxHrkFdOF?=
 =?us-ascii?Q?d81Gw6vEqQCTIYLDfjZfjn4jd+6Stea6pFrX3Tmh2IhovLBfcPfHUO7wjMVn?=
 =?us-ascii?Q?pGRGTau6bjBY4P7jlQ/6sAgTcgm5Pc/rBtZ/dg3Bp637VaPlE1TUQ20QTo0A?=
 =?us-ascii?Q?I8Xrb4Y/MSTL7b1Q3kSfZN/NEDOU+qMt/F66zgkkFPUBuOZ8i0GGg5j1cQYB?=
 =?us-ascii?Q?uhMBXgs9ol0LkgGC9rE1GtP3INljgz2XoHZicDSyzII6ZVEA3czuD0SkM76E?=
 =?us-ascii?Q?Kr8GQagGfI51UKyVOCG2KyGxPeFOv2YyFC/u0c7xmfKOyv1E5aPy9bK/o8yF?=
 =?us-ascii?Q?T71/G6PPiBr0OfxU5ffrHTa5yKFcp3lBA9oXJdCqjIlwyeizPrNLkv29zaFQ?=
 =?us-ascii?Q?RQ83SlWn1NEfqZipt8qhIvHdbUQ8w00/1Xp/1wtj67IdjdNgQYIW7pUerLPK?=
 =?us-ascii?Q?6Fp9tkmjGHUN/ACHbszLtCxqtTCV4wI4sRMGwhyjCdzlnjvI0pysJmtGcwK0?=
 =?us-ascii?Q?Y2rCOzXRealCljic9tjXwa+TN3p0PnS3GNKrfJho9D4tpswfCVHd03OKScM6?=
 =?us-ascii?Q?lQ+QcMk2AjOa1SLPUvamzerFBdurSoBPlrhI9/VmcRRYF7BsnvAG9yCsi3zT?=
 =?us-ascii?Q?rg34+t6n3wRBPYeRAP803LJHqiAg/J+4AKq0J3Z8tn+LPC3hM8LoC2JfQpRb?=
 =?us-ascii?Q?8VhN2i3dmkZBEDF1hhQeVcMBy4dkd1Hstg5pvY3TnRnU0J3emdPPALwFrZdX?=
 =?us-ascii?Q?CiOgoKVO5/fAKHqPJYuSTdyZxhGxLyfep3uCpKVwe1ozB31HfOAVvxP4osXU?=
 =?us-ascii?Q?1MEi/HSSdrllFlVYhnsWJsz+pY9HJJSSzT3UL6SjUqwb8eC8oT8stADAWLm2?=
 =?us-ascii?Q?wspidQln6cgRxZh1GX503UNICQip+05bkwUGxrt/CkmA5qp0dbXxBWprpBW2?=
 =?us-ascii?Q?T/nMzjR2oCRZ9Mhh02lp96une4wl6cH6ETGjQU7cX6AYsrYH8imMLXzT66Qz?=
 =?us-ascii?Q?pmQrl0fuTZUnLNJvh7LuT7eui19wPDkUN4yyi63q+KTyby7taZzgmcgFaHfL?=
 =?us-ascii?Q?+saJRcJ8Yg=3D=3D?=
X-Exchange-RoutingPolicyChecked: YpnJ8DgIiCeZLumxrNeTKXp2ZsOqf4IFOhlrjxIQIVEIeduLQ+CEyVFs4Lvoi9eX+IU7jHqfm3xLRSqQQhcDDRlLGoFMGyjMmDUuitNglz2x7pMXrAMpJwI6aJmmYPwPf50dnCY22gn7pZkJWCF+Oq2+CqZNc+0pipUWRTh/usrH4w387eBzNFX6+8ZprGLhhASgrcDzq+3WxRsobwwj/wzYPQVN6ApKZKERQg8QUyjlRveu9Ox9jZuk5S1g9vjEa3SHkYU7TOZ5pytZdAOgyZ6c+zdNjQuK7xRdqOUbnAaLwCiWwJQVZgCOoy2RR03RbvJ0K12QB/Sdd07xH1S28Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9352a18-e0e4-492a-d951-08df5a5c89b6
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:36:00.5636 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mUIKzuM1JORrlPataXJ2Ol7m7QRlIoKVmtUfZeKAjbspnqx/Z5pTenSoAW5jFYIRKLdtd0xT0u31toQeLqT8qg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6822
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 232e1678618b..61559d0628fa 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -824,14 +824,30 @@ struct xe_pmt_sample_def {
 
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

