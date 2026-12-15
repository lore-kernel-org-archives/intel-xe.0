Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080D6606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S6uBQ6r5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C00A610EBA0;
	Tue, 15 Dec 2026 03:35:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62B4A10EBA0
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305746; x=1828841746;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=/KqLrDJPkwfId8PXcEMwoptxmyafZflMbD8fZgNofMk=;
 b=S6uBQ6r57L5yfac1y8hIldTg64MuPo1UO0RTehY/dJcnOOvEMjExFTnK
 jFmIljh4e2DKEBqcpcw/i29PuwbrGiiZkBUY1Qwfg3qPOD5lv9gfdOmie
 pQRO8VXuiYnIqIRaB+iM3q+BEF0CFI98YALLqQrolarL4dcgf/uB6DxkA
 4D4HJzB7LVq8YCHP7oNe3WjznSJOb6kEnJemHH3DeSJU5EaVqckWzzpkm
 6j7aJASClmnSpzBf2Tk2RYHP1wMpfxoUM1xdlDFNzwfAf3jeXhUhtRsmO
 mcOPXEfgupeUYmzPpx4ZbQpVr4ymFVsich3IZUxu7NwT+UnGoKn8rtl4c A==;
X-CSE-ConnectionGUID: MTHFW1mUS6Ooq85Yz4RCag==
X-CSE-MsgGUID: 44I26Ko1QvqSOotHnJ3SGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6296395"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6296395"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:45 -0800
X-CSE-ConnectionGUID: r4557jYNRfe9YSS2Rw6Q3A==
X-CSE-MsgGUID: m08AoyR3SBuoIuTmF1aUUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16760829"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:45 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:44 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.31) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p16Ox7Jy77ClO8iBFmmfIRwUyfimCD5wY+IsqS3/JcaVI0ZXeWuUpwD3ZUGBIsTv2StE3vdXgXmEL1IBTYmX1au9lS9RO8mvv+XdjMhNF7Oeo4qt1lF2rmKY1jjsCrHvEftKiRQtGOzdjGCfAW13EJOj/9G7z32YgleSHgyTAMUx6/XE+RhpG3gciwt1X7Fpi7/uIu6F3g0K0QTztQD4lDrkgMfjIxkWr2t6AqibHIltMkJlXprcaZxhny2JAZ/mBGvisy8LPYAB+28+r7+1ubYc/6FKh9DRZ6g4Q6KH1e/e4BErVt/uxqu4rpiL6X7vJCaQvBTupJTB6TIz6jPn0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/KqLrDJPkwfId8PXcEMwoptxmyafZflMbD8fZgNofMk=;
 b=otICIq3wk7h5lwCfzsftzvGG8SQgaopZzarDegnzsbrU90NhxgJ7i5QBoSZL1XAudEV/s/vHFhEXTmrRpJcwoQ1SNACgM+njBIBmsQpX+Jdi3r5CFb/8QMcd2+z3U3nHyPQYymxrhj2BgFQmdym3LV5u5Vqa0FuJYlPP2d/ZD5meHeOBYiBGgcQWdB9tvyw8lZouGbgeRRL9WWu0TK+bTEkjd7vT2PRHjFlHiJNlhyQxs4aKOByt/GkoasjV6gE3BK2aWjeS81uFXDceZ2ttKcvizEUa2h8X7ASy6QrrWy3x0kfBfky3Gkei+8ZOOFxBOEgNN4vikpFZI0JpwoJ9MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:42 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 02/14] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Date: Mon, 14 Dec 2026 22:35:35 -0500
Message-ID: <20261215033532.2970763-18-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0176.namprd03.prod.outlook.com
 (2603:10b6:a03:338::31) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 02d2a6e6-9d27-4466-27bf-08df5a5c7ec5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261022115727099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: A31zgNzJaXsBK4+1O8AL9dPh+D0K+hIt4eHPkKybp+h2ucoat59tFT4HtVnk12EUKfvOGYwkt1kYRASBqA0IOTQuuQzR3dVaM7kQE+ugqOuuc7PMT8AJxa6uZwaQCbsSZtMmmoLHV2kxe6zw/rY7RuvSzeu5IXuEaUmKc4O0z/WAVSNjz1e2TMXcFLE4w7Ty0iyQ1/o0cej9iX22ySK+9pYSkZmuhI8sizeQv7M7lJtVz3vz6aGWk3yW11lUQKjhvACMBRU8ZezK9kk1s2bIR7vU69rmzx0xoex14ZmnWUfoobNSIuHCdHpyukbVrs+K0cGCW0NtYjQWlQ4DJT7dy3zCRLD1s806luisRGqNzzVDdm1cw2Lh28hcfdbTLFHOP3VJfv27CMGB5pH6oGrl/xZ7OHd9JDR4vPdWgbxVK06G0/4C/xxqf3rHHB9rUoHKus+XgqRaZN/Aw4UmbPBQp5qEzBm6UqyptxVgJk60xFepMtkvXUjC4V2Hz/P8xaE07qHjiN0YFQP9VZgdZjYIlxmjoldZPSMx/wLBkL1c9yt/iBipoExLbTE9Uu9d1TrnKL0MsD4qIL2twsfaynhRDnl7X59m3WkEJUe4SOxzJM87SoKjEda4ewPgDqWsf2p1
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261022115727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BjiKSZM4Ru8Y/85YDK6loI7YlazjsS9Ik4ZPzYSmc0SPl2gjXdvmHQWWJ5r7?=
 =?us-ascii?Q?949iKNIt5FFXOv6UyqPMc2kah+xumgXF32TCBkyKjSghNWG7fLD0D5WzlqNs?=
 =?us-ascii?Q?jSplp1PDT1GyVOEH3LDrMl1lCF7x1YzFuFUdvnrOMgIpTlA3z9de3J8Ki/tZ?=
 =?us-ascii?Q?3yu845bH2D8ZVnLrYha4XsVAOfkdVVtHyZv/6+10mLNBuBMT1FoSQ1X+l2wQ?=
 =?us-ascii?Q?h7A1toYl67D8LptHzVDp9DZPUilvEBaWaJYcG+b6+PIRzobUqtKA4HcRSNS0?=
 =?us-ascii?Q?QPFpyt4j09dptXx5DankV5neUwwCtJPySuOOWAebnPR3Q3gKsVy9Fho5PNQL?=
 =?us-ascii?Q?+QIjQdYfrQdWjMC5ANMnuCH+GJJu96cQfNYhJ3UaSJ7ZeZ7ICA1leKmsz9Gj?=
 =?us-ascii?Q?g4Cd79lAUEKhTolReDyLML9GJU6z2X5cVOYsM7kgOELKn6BDAx33iFrKR/Qf?=
 =?us-ascii?Q?NUHb6ZjRGKujoG+eGfdAHLQkXbil/MtGxp6ZDitKnNnnxu81oqOpgqisaVxL?=
 =?us-ascii?Q?hHCWZmy1mvsawwxBeBLhHrts6/nrYe4MfgsYBsyXCOMaLPHjwWtyjXwbfwQU?=
 =?us-ascii?Q?GmQveEtM7iLpJSpduH111LTIcMRjGz13qRt2oNwMWacoAILubUwzoSketXLW?=
 =?us-ascii?Q?a8PHPnG7rweQfCp1IgHAT6U2vctnVp7JHbUrkZe/p3tnCJsaC3ix2R7iceOJ?=
 =?us-ascii?Q?rDYFeBKtWfJV70Z6tfI0KRdjOui1q67HvT/5cw1cqxu3d4bEl2UXrm5SVqd1?=
 =?us-ascii?Q?sYK4E00mT8FwuOQrnY3XPPu38vHkem2XW3OAuDaib6UjXct11B3H1/qPcDNT?=
 =?us-ascii?Q?8rhnT9T9Az0nuobtIHy/GuS/Vj7R0OtZUx8urFu0WhXrxELzlL5n6HdkY/oQ?=
 =?us-ascii?Q?dSxSRBeoXQcJaMACTMx77U4qh8I+HFdO6X+d+OS9FHt8ovf23zDe1lJOVrCo?=
 =?us-ascii?Q?NQb5nHlW1QKqd25pfRGNkHGxAUVTbFhYIurzO2jupg2acxokbAeq0Qzg3XSG?=
 =?us-ascii?Q?uYkcoVNToVt/UvD7/EgvPa8qqB92ZEe3Q/BzGIC4z5l0i58f6f14tjiaaPc3?=
 =?us-ascii?Q?LUcWfRr36y3nmc0YJIdS3xUifFDnID7pG447HwZJxVirSPCZTPZIZG9yPs7I?=
 =?us-ascii?Q?soSqCvKHQCVLqxjDfkYwlt3cYoJTPro22XXmnUH251JRgfgaoTh8jsinP6Sz?=
 =?us-ascii?Q?IQlb4ZQ1QurEBrYwaCv1wnMO+0WnWHO+3KIu46fCVeR+z9Nda65KU63eMbzh?=
 =?us-ascii?Q?qxMJFUaet846dos6l2bXwk9tPuWUbKp5nNo9xG0C/cU6IUq1AxO/v5WQO00L?=
 =?us-ascii?Q?d257cfrFKvwUUacrr+10isNFUWHWcuDfMjTCa5ObdD6MttREc1GGkGr7XAvH?=
 =?us-ascii?Q?PgeYXurZBzmthXPA7jD4EKQVgvnnN1SnxrA9sNttuiifVx4xV8K6zV1XtwCg?=
 =?us-ascii?Q?mMTRN3OuJmHixGY54obspd/y1WEFC01FOyqbsthLiBpdZjxARYTonIWrpWXr?=
 =?us-ascii?Q?vAxmJeHzULxJPv3rCOoaFmpylrdUPr4xXWQV3YyWI3fWOO5to26Y+4sbd8iY?=
 =?us-ascii?Q?GLHHnQRZQkJUoXNnmE6jmYSN8jvIjlF+R6DrPNb1xvWlPpGykhGS0MtzVwmS?=
 =?us-ascii?Q?9qsP4Mg36pba8GH9+DFuyjSeM/iatJByMRn/TCPzP9r6kVuZk/TTG3lo0bM4?=
 =?us-ascii?Q?F3zsHIrQBMRWgtOFaAgIloxSQ9mRrLhU+6y2opsUD0i10TUEB/nxey9yEsQf?=
 =?us-ascii?Q?A1vRfTq9lQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: e/DkS/UKu7R4jmqDJGp5LlxpsCRLHrP80mYAXPn7NQeQ2j97OXKxZ8C+Goakxl9RUPh8W7emriXA3yTkPXULuE2ZwxbhOF63UqAFzfud5ScjCSTUpmVMHH8tmhjagjmeJt4AkgeLsbUPKEEsIlly4t1UWELC/B1ndX44XeLDxEhUsnN8KipJAILSfAFjgfY9YmNQD/PA+jQ5yACbm0WPxLICDQoAbTkZ6PZMsk7QODEfocEL6CcNlLLsh7DSxkgIZC4OL6iYSJGYbqkktYZ3x7q48EpLFv6bOWKMD+vO64CTZqCZDIkC4dYlFoDWCfRgDluGoE6oPmOwK7S4q0Xc6A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 02d2a6e6-9d27-4466-27bf-08df5a5c7ec5
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:42.2163 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FBkms0puoBRLg+y+mj9sJxm2WNj+A6wPIwVXqW0lfH3jUe48jLcfU8Aj/Mwd9f4fK4PKRJAXs1/oBtaN/+zqcw==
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
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Users of the PMT telemetry in xe need the GUID of a region before they
can call xe_pmt_telem_read(), and xe_vsec_get_guid() only returns the
one of the PUNIT region. They also need to know which offset to use,
which the PMT definitions do not make obvious: each SampleGroup there
has a "Groupname" address, like 0x6230 for the BMG PUNIT energy, but the
offset is its sampleID * 8, 0x30. That is how the PMT tools from
Intel-PMT and the Level Zero sysman read them, in:
https://github.com/intel/Intel-PMT/blob/main/tools/collectd-agent/pmt.py
https://github.com/intel/compute-runtime/blob/master/level_zero/sysman/source/shared/linux/product_helper/xe2_hpg_core/bmg/sysman_product_helper_bmg.cpp

Add xe_pmt_read(), which takes the PMT record of the region, as defined
for the platform, and the sample offset. It finds the GUID of the region
in the PMT telemetry discovery entries that xe_vsec already describes,
and reads from it. Document there how to get the offset from the PMT
definition.

v2 (Rodrigo+LLM):
 - Wait for the firmware before reading the discovery entries (Mike).
 - Take the record of the platform, instead of the record and its
   instance (Mike).
 - Say that the offset comes from the aggregator XML, not from the
   interface one (Karthik).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |   1 +
 drivers/gpu/drm/xe/xe_vsec.c     | 111 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |   1 +
 3 files changed, 113 insertions(+)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 4fec057b2dd6..2a55a10be37a 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -11,6 +11,7 @@
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
 #define BMG_PUNIT_TELEMETRY_GUID	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
+/* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
 #define	ENERGY_PKG			REG_GENMASK64(31, 0)
 #define	ENERGY_CARD			REG_GENMASK64(63, 32)
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index aa408434c3f2..48b76b7cf053 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -163,6 +163,9 @@ static struct intel_vsec_platform_info xe_vsec_info[] = {
 #define CRI_GUID_SEGMENT	GENMASK(5, 4)
 #define CRI_GUID_INSTANCE	GENMASK(7, 6)
 
+/* Dword of a PMT discovery entry that holds the GUID */
+#define PMT_DISC_GUID_DW	1
+
 #define BMG_IDX_TELEM_PUNIT		0x00
 #define BMG_IDX_TELEM_OOBMSM		0x01
 #define BMG_IDX_CRASHLOG_PUNIT		0x02
@@ -722,6 +725,114 @@ int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
 	return ret;
 }
 
+static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
+{
+	return xe->info.platform == XE_CRESCENTISLAND ? FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
+}
+
+static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
+{
+	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
+	const struct intel_vsec_header *disc;
+	u32 record_id, instance = 0;
+	int ret = -ENOENT;
+	u32 i;
+
+	xe_assert(xe, !IS_SRIOV_VF(xe));
+
+	switch (xe->info.platform) {
+	case XE_BATTLEMAGE:
+		/* The BMG records are the Record-ID of the GUID */
+		if (record > XE_PMT_BMG_OOBMSM_1)
+			return -EINVAL;
+		disc = &bmg_telemetry;
+		record_id = record;
+		break;
+	case XE_CRESCENTISLAND:
+		switch (record) {
+		case XE_PMT_CRI_PUNIT:
+		case XE_PMT_CRI_OOBMSM:
+			record_id = record;
+			break;
+		case XE_PMT_CRI_GFSP:
+			record_id = XE_PMT_CRI_OOBMSM;
+			instance = 1;
+			break;
+		default:
+			return -EINVAL;
+		}
+		disc = &cri_telemetry;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!xe_pm_runtime_get_if_active(xe))
+		return -ENODATA;
+
+	if (!wait_for_fw(xe)) {
+		xe_pm_runtime_put(xe);
+		return -ENODATA;
+	}
+
+	scoped_guard(mutex, &xe->pmt.lock) {
+		if (xe->info.platform == XE_CRESCENTISLAND)
+			xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
+
+		for (i = 0; i < disc->num_entries; i++) {
+			u32 offset = disc->offset +
+				     (i * disc->entry_size + PMT_DISC_GUID_DW) * sizeof(u32);
+			u32 val = xe_mmio_read32(mmio, XE_REG(offset));
+
+			if (FIELD_GET(GUID_CAP_TYPE, val) == TELEMETRY &&
+			    FIELD_GET(GUID_RECORD_ID, val) == record_id &&
+			    xe_guid_instance(xe, val) == instance) {
+				*guid = val;
+				ret = 0;
+				break;
+			}
+		}
+	}
+
+	xe_pm_runtime_put(xe);
+
+	return ret;
+}
+
+/**
+ * xe_pmt_read - Read samples from a PMT telemetry region
+ * @xe: valid xe device
+ * @record: PMT record of the region, an enum xe_pmt_bmg_record or
+ *          enum xe_pmt_cri_record value for the platform of @xe
+ * @offset: offset of the first sample in the region
+ * @data: buffer to place the samples in
+ * @count: bytes to read
+ *
+ * Read from the telemetry region of @record, found from the PMT discovery
+ * entries of the device. In the aggregator XML of the PMT definition of the
+ * region, each SampleGroup is a 64-bit container at its sampleID * 8, which
+ * is the @offset to use. The "Groupname" address in its description, and the
+ * sampleID of a sample in the aggregator interface XML, are not the offset.
+ *
+ * Return:
+ * * -ENODATA device is not active, or its firmware is not ready
+ * * -EINVAL unsupported platform, or @record is not one of the platform
+ * * -ENOENT no such region on this device
+ * * count   number of bytes read on success
+ * * or any error from xe_pmt_telem_read()
+ */
+int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count)
+{
+	u32 guid;
+	int ret;
+
+	ret = xe_pmt_get_telem_guid(xe, record, &guid);
+	if (ret)
+		return ret;
+
+	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
+}
+
 /**
  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
  * interface
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index e744eb37a02d..36f343aa384a 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -43,5 +43,6 @@ void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
+int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
 #endif
-- 
2.56.0

