Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269D1606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEFzpT3l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E208410FA69;
	Mon, 14 Dec 2026 20:31:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9318E10FA55
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280270; x=1828816270;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=z1Oou6zAOPbVmgIXgmECCvo72EIu/7IlyVt13Q2Kiwc=;
 b=PEFzpT3laYp5ACmsbRYN7QsPmC9K+/FLmyyQ68HGa49rxk3+yhUVMoxd
 os60AzA/vx6n4xr/3UxOqdnayx9cxMkx2MYl4u4kDcdoSTAFYA1kxq3Ph
 jwnNIioeOZCJMHvy+JpBMo6C93WYGRJ5tvYZgsjZY21wJquZZdMB5H4z0
 +yKr87bNHxyzVXwC5JqfBQlQjSqEuXWMYwNad2+gvJxeEPtFYyUCg1a25
 vFa1XRRyYy9efFj/WDGrVDZWmMW4cF7yMLlYOtjqz4IRlRO/PMMS6F1DB
 n0E0kGIuqg+AmweCO0X0xnmHfZZQVf6XPfLuPbuRxSx7t7wQLLlzjDig4 Q==;
X-CSE-ConnectionGUID: aI7WA/djTbKK/vk/Vwj2JQ==
X-CSE-MsgGUID: uV7RoGUSRfGU3pgErpLHgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6343351"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6343351"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:10 -0800
X-CSE-ConnectionGUID: pnkang7nTXmShYqWyYjq6w==
X-CSE-MsgGUID: 6EWAhyt5Q3+p39Kgu4cxRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16678911"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:31:09 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Exnb1AfIIZuXIl+YPVavnE+YU9aP2rfKQGcLMSFQzQrCd/Dw3t68NvLQT2fB6Cl6RInOorblFBGQffCc0F8O6CpJMM3BtjulScRAT58+2m3XEosFhRcACcapsq+2pjI42MIkBtXU2KkKG0X9OWLm5LHnm0JhbDSMAIKcpsafr4Q8ZWoJ45I69Sz85xCiTVqrpqFxqzieZ6y3dPBLz7LgsS14xY3yBHN+O7UecVJV8pjG3rayXFd5Wgrdsqt+8j0KvlixnITZ0C9GDKTy1OPKT2b/P6WPVe8YDB9o0pV51y9JmDFaVSxat7FIm1uUdQn8u0dfINxRU+fsfgDsm5MaEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z1Oou6zAOPbVmgIXgmECCvo72EIu/7IlyVt13Q2Kiwc=;
 b=m/jjKR3bCSKQHs0Tt2fltB1aQ2GTad7Zj25XfBcVf8BXmv4WOSDJftTUNSNPZSYTAZku18OwjA7FRZGDbwQk5iP0L0NxrgJJxw7y6TF7upZN9OavEyjC9OQt4eEyaZPgdedSSJpdyXhFcz8V85DlXK9aSuuCWkBj8M230mB59ZGgvWHrHi1i2W4zK64w5SeQ9px6OH8kBy/fGZcXQtZbM6q6FQTCS2vMDi2WEB5qbetaP4wZNEwDc/p+OvwAM6HmaPL/qFke2yEQYnuRlNg/TWt5GHOvalZneMpTB1hymn/JDHatu2P+lmm/aWdVnAu1cVV5l/JF/8u2a08DSD4Tpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB7063.namprd11.prod.outlook.com (2603:10b6:806:2b5::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Mon, 14 Dec 2026 20:31:00 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:31:00 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 10/13] drm/xe/debugfs: Read the residencies as PMT samples
Date: Mon, 14 Dec 2026 15:28:16 -0500
Message-ID: <20261214202805.1739731-25-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR03CA0012.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::17) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB7063:EE_
X-MS-Office365-Filtering-Correlation-Id: c06ed4ea-f11f-4385-2f42-08df5a212a3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: HQe5OsFVhvHb2sW9cHXbw+i5HlzOEI8UinMnzTwwkMEPqaA6GVYdkb2PVwO3HIoU3g+n0uA1soRJUTADVIBmzM/CyBl7jR5O4VC0fhNq1AlFQ/nnDkkyulCQ7SMmrVZ8I5eTuLrvUPLDNRyJbAO+g+u1LulFmPTN6O+Yo6PY2uh1/kqAS6/Xh1npod5sP6ar8FmnF/A/WQ+G+abhlZsrUKRPakA59wbK+diSY6m3//N596Y3s+MWZ7DLSjdAWaQ0RD/Hv6PKJY1/kDrUckh5lY8WzVBw/Z+E850bubUfYWGXDrt0irXQIDUUbTr7CMuk9GsNFulIynh4xh/ypl3C8LsTXNJT+GQZQnhwTMsO7K8JHywpPF2BprR/7ObiMOdhXR1QQU2BQxNCCA0vP2tUrjZ/fp2ezYQXnbpks982muJKepE62i0xq2l44v+hiRR/uaT1iuUGgYNA37kIIKX98DMyLbeWtTiE80rbGSOiYO7HY/Pfc4UmtKAtusnyNY7sVMjEwshRT/SD0N3Gmy3tPKSAV28oiQGp5nocj1JQltbuR3SapVQaRYLuIp2NjodVhy82D1ewvWtBbccrmwYpX41OBeHHo9OZ+NTE2CJ4fyuxbfhYq2B5Zwb7kiZ9+X84nP/nbf0NcyxS/+NbC4ivfJtO6O3KgbQEC8Cnt205llY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vu/bcedqZfE/HY6iPP/LTO27yzYSIQGKzKGaWBaTHhlDzIAwVRThHyoA0Q+8?=
 =?us-ascii?Q?1zLpB7rgREkBwIDoUlt+hu8+lmrdns71d68E4AcBP5CuSJc+Urw8hWYgxzws?=
 =?us-ascii?Q?N3MSVATLHid7QebA9bItWzqCDymzlA1KKaE0tUqGwAtyDOdbFmzb2SEu+gXg?=
 =?us-ascii?Q?f0+60oFc8qqheC80Ou8NhE1XP9k8z7uvADhS2SzrY531pqhUhvDlnG+XIT/I?=
 =?us-ascii?Q?ApMPE0BBNxvxQzB2aivl2BuPfiXj5vOoJnvZQn7eoPvxaNavCkPJVGme4eeZ?=
 =?us-ascii?Q?bBrlf4DQ0le8HELs9ooci74bKEEP831xkV7aDX0lVjzizO725VxuID6rPI1/?=
 =?us-ascii?Q?5eCoEAUnZ4qyZk+Rj0gaLj0wsfZtkYvAJIL8WVLLLg84ng/9O6j/88nbsNvj?=
 =?us-ascii?Q?6Go3VGWjLlxLQTjdBoAr4NEPy/YB08/RV+sRweNHVUoAA2Ef5NRvvo7Bl+bp?=
 =?us-ascii?Q?NqQQAVnAue7CWxofjViMyhrE416EJVTJsjpmFKMyFcBLegJu7teHmh7iEonE?=
 =?us-ascii?Q?PUASumhfQwTNFEckeb3tz2mb5SlZbuGKD8mH1KD5Oim7xhwXlokQTuMFIbZh?=
 =?us-ascii?Q?Pe8m8HjJacRRHybG1M/4uDWeg/2JJeo0+X0gflrZQOK84xSpcc4jfFHJ6fX3?=
 =?us-ascii?Q?PjwJGwdmUbBB3plBq9GteSz3kFlRko0EZkNzJM/UquleaqtLCxxFtttR72zL?=
 =?us-ascii?Q?zkQKq2ytoU/nxpXnz3c7R7qLyba6cvNMg7Vkg9JwA8lYw9Y3qLpruTXDz7Kd?=
 =?us-ascii?Q?glE2AIGsFDwyvK1htVm0ZB8qyh28k8iQlST0qCfEsxKbxRV1CfsPjpBI7WUX?=
 =?us-ascii?Q?mdnPHH/vnD2bwMnVShy7kxl806iY48m3Fv/tZrudkwIw4+zdezTcY/kYxb4M?=
 =?us-ascii?Q?HfhLi+GAeQT8rakleXOpOLSfUnatacs4kP4USn+GVsDbrksA4cFyST+kNDBI?=
 =?us-ascii?Q?p1atbslWg51+Oa++tda23Xym1b7vQV4ES0wOqqpWJZMdkUckoQoCMIdz4kcd?=
 =?us-ascii?Q?nQvvrLnD/R+RHRTsWGgSQeZzqNQjmtbwa2TwcQZhIDOYM9WjzqORdKXwnGqu?=
 =?us-ascii?Q?GJaL6X1yR8N7P7RG2dN1V9ju5rwsBKlZTfWwuUNi4qlPAsjfsRHbGG9VHWWR?=
 =?us-ascii?Q?Sb/zF/771enLEcH04NpOHGSDAvOk7csXGRYnIv8wYn3FG16H+1AVhhlIoYLK?=
 =?us-ascii?Q?L3/M2snmKVMtLNTSymRhqasqIisLSoHu1UT+JbOSrBIFJumdwiVCblOLWVgr?=
 =?us-ascii?Q?cLoZVaulXfyZJqQkpoqULuzY1OcxMhrmzbcgTMTMcwjdHf0dMgEE3YVZyl3b?=
 =?us-ascii?Q?cXyFg4Tn+5fO5/+GhKgcaQGbV+Nj8L8wOGXIULUHg4g/CPc/5cCC+8OmmmzD?=
 =?us-ascii?Q?tqaA47ZawLKqBoFg+jL0VIpT+FJoQZ1oYuAC3gMRMf0IekqeFT3FTEG9yMnG?=
 =?us-ascii?Q?DX2FNQiUFXb/KuWDqNDjBpMqMBXTSIS9MxVq5Z8lqZY/9dzzZsGpSasLcWzO?=
 =?us-ascii?Q?Iw0PUVa776WdYOEBLjDPqlTBMmzAPSG+UkiSK8VlR3iFaGQk3SXTYWlOwKF+?=
 =?us-ascii?Q?YZhmTKnrL900ngFRjAlcYNSzWlw1WGopYs3B8egBScF/xlfwfU3Rvl4XXNDF?=
 =?us-ascii?Q?+1FdeiLCNvTcj/U0sm2aMpMoeZ4Ct5yYh23KrLXjJtfU6gwgUZHcAbWeZ6Lm?=
 =?us-ascii?Q?uII4R5z+QL20bSd2VD2oGjxWG/DFwT4L3orSl81JA1n+1PRX7MZH3e82xmv+?=
 =?us-ascii?Q?4Dq0hlgrLA=3D=3D?=
X-Exchange-RoutingPolicyChecked: kAPL7KO0wt0Mg2QIG596SxoGVIqkEHjmD05Y7Ux/wPGNiWmOyf3q50TshbpAYZbR62ysCMGjEfDdABb6Cu3HcyAx0yol4Ei5FfK9WRmvRm39Dl+96fxNYjPxE3Cyq77n4BOo8cfFaiADlVTsUK1ZS8ORj2MZP4Rj9d318WZvua2rVQlZr9xRLE76SQks8xhtDyCu/GbJNPVTzPoCaK6+AO8/B0if35N/z4bvaVj3j6T2Uy7nz5xCO7MvaNWK44kSEsrq8Dlyhdd02oQk5x6Ldb0Duclu/xxzL5WtNuIGxw5GFOkqdc2T4bKB2asuZCLcTCl8iHWaJQTdBRrimy6tEg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c06ed4ea-f11f-4385-2f42-08df5a212a3e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:31:00.2409 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vtrpkATXKVHSZ4FidqppErfgSHzD8v2z2oaYG4+Lb6nzK1Uy26voGZ5/kTW59Xni4PAQ1T+AS4h23sK2D095iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7063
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

Read the package and PCIe link residencies with xe_pmt_read_sample()
instead of reading them at fixed offsets. Add their definitions to the
PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
 drivers/gpu/drm/xe/xe_debugfs.c  | 41 +++++++++++++-------------------
 drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 18 ++++++++++++++
 4 files changed, 74 insertions(+), 36 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index b9e2edb38a50..a736146edf90 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -17,16 +17,4 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
-#define BMG_G2_RESIDENCY_OFFSET		(0x530)
-#define BMG_G6_RESIDENCY_OFFSET		(0x538)
-#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
-#define BMG_G8_RESIDENCY_OFFSET		(0x540)
-#define BMG_G10_RESIDENCY_OFFSET		(0x548)
-
-#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
-#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
-#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
-
 #endif
diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 25c3f6dcb666..c51b21a0d599 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -15,7 +15,6 @@
 #include <drm/drm_file.h>
 #include <drm/drm_print.h>
 
-#include "regs/xe_pmt.h"
 #include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_force_wake.h"
@@ -149,20 +148,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
 	}
 }
 
-static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
-				   struct drm_printer *p)
+static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
+				   const char *name, struct drm_printer *p)
 {
 	u64 residency = 0;
-	u32 record;
 	int ret;
 
-	if (xe->info.platform == XE_CRESCENTISLAND)
-		record = XE_PMT_CRI_PUNIT;
-	else
-		record = XE_PMT_BMG_PUNIT;
-
-	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
-	if (ret != sizeof(residency)) {
+	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
 	}
@@ -307,19 +300,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
-		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
-		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
-		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
-		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
-		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
+		{XE_PMT_G2_RESIDENCY, "Package G2"},
+		{XE_PMT_G6_RESIDENCY, "Package G6"},
+		{XE_PMT_G7_RESIDENCY, "Package G7"},
+		{XE_PMT_G8_RESIDENCY, "Package G8"},
+		{XE_PMT_G10_RESIDENCY, "Package G10"},
+		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
@@ -334,16 +327,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2 RESIDENCY"}
+		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2 RESIDENCY"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index ffb092f4b1c1..483a5ea60916 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -820,6 +820,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -831,6 +841,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -842,12 +862,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	/* The BMG offsets, not the ones of this revision */
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 8b87ec959a0e..a99e62d7c5a1 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -16,6 +16,15 @@ struct xe_device;
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
+ * @XE_PMT_G2_RESIDENCY: package G2 residency
+ * @XE_PMT_G6_RESIDENCY: package G6 residency
+ * @XE_PMT_G7_RESIDENCY: package G7 residency
+ * @XE_PMT_G8_RESIDENCY: package G8 residency
+ * @XE_PMT_G10_RESIDENCY: package G10 residency
+ * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
+ * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
+ * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
+ * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -29,6 +38,15 @@ enum xe_pmt_sample {
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
 	XE_PMT_PUNIT_VERSION,
+	XE_PMT_G2_RESIDENCY,
+	XE_PMT_G6_RESIDENCY,
+	XE_PMT_G7_RESIDENCY,
+	XE_PMT_G8_RESIDENCY,
+	XE_PMT_G10_RESIDENCY,
+	XE_PMT_MODS_RESIDENCY,
+	XE_PMT_PCIE_LINK_L0_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

