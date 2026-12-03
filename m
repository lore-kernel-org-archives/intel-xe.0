Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDEE606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dDmokmRb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 819F710E78B;
	Thu,  3 Dec 2026 20:11:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 236B2112B93
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328651; x=1827864651;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=tdHmYuMzP0L+HcAh/48GljepSkn4Jw/zrBVOc2ncxb8=;
 b=dDmokmRbDscHI+5VBly//cgFHvGI4X4QBwqGu/qOLaazjikMdOOCIaCN
 RkHU8FOx/1nvTtU1KQDMEZuXRbEoO0BWAPg2qSAxZ4/+lgIsJvRiZBulx
 adaGAAwuhN7SgaE6dkGg3/4/KN13Q2j/Kvsx90ONC0XPNrjgXc52kk2Bp
 0S+oN6sMiJ8Zx65wxFpvk6WR5e2sofXw99MmTqYBZ6x9T3+EOxTB9/unP
 Ewcmhri1pdOK89ANK2RjMmmPfQjXh6ojxjmADgfNtPK2rWPjYInrp1jkl
 Zs8BKkmVUtOh2Rg9KLbBMVLR1Em5kCekOd8wHvqVH2Fz0wkV5iU3Yp+hq g==;
X-CSE-ConnectionGUID: QYjagALGQhaeUlYwnO/ILA==
X-CSE-MsgGUID: yzU8tZXDSZqolBWOwPj17w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5275089"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5275089"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:47 -0800
X-CSE-ConnectionGUID: YODh5xBYSKWWg2ZBDDphyQ==
X-CSE-MsgGUID: 414426okSzurN0OAc+nDqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13938610"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:46 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MsVBnSv/kM3njMIjyE90cMmvgmYsUuGiSDd6UtFNPoJcjcqzpxEBoVJyQzVOMcZKQUmWEEPhrrV8qYyKspUD8oRGLvM5NPbGsaxThnQB+46xKS7tMu9juFawGdBYk1x8Ksim81IZ6cNmYIgyggPf4+XfdLu8EQzpHjbtPU5s+1YkS181sBQfKtr5U04Sm9IybFb18m68Y3+QJTJ9yiXta1sEco5QRRFmVPLLRU4am+XVr3Ly3V38L3ro56QbQ5vjrxxR3i0+QlZcC+ooZR0TUCAa2XC9s9NgSIj5XOEAV0/7CLE/drIJLi1JZ7ViDyGx3VXPEsuiV1x6JzrufUCXTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tdHmYuMzP0L+HcAh/48GljepSkn4Jw/zrBVOc2ncxb8=;
 b=P2OrkAMnFvobJfk8jwhnWM21rVpLJqf03td2dC53G9gDFLl59QBB9UMu4HOw7ccs4uFsdNh1kDoNAv5erahwjWzGgtAQjZLX6xF7qXXXb16dgNzUZh5Be1487QGrAbpa319alEIxH+6SnXUFgK6OL4Ym1TpeXoRBatfflS8vwk1w0pUqMyiKcZUhdAoreC5g+elsDawtuqM5acYPzZERm9e/E2Y/Ijpx05AIVFR7JNM1oQjwuGhePB08Wk2gKTHOw8UVX3/WRh1WX6WX8qUQHxxbsqJA4fTSyqae3MHecglAqmZI79ZzbLCnR+aDxAPVfxGQ4PnLvxaOVPtvFOAbxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:35 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:35 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 09/15] drm/xe/pcode: Read the pcode version as a PMT sample
Date: Thu,  3 Dec 2026 15:10:13 -0500
Message-ID: <20261203201003.2301159-26-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0232.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 426c3e6c-3a1f-440c-7c6a-08df51797da5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|261021130227099003|10067099003|56012099006|11063799006|261022113327099003|261026121527099003|261026130827099003|261021121427099003|261009223027099003|261026135527099003|261021135927099003|261021133027099003|261022075727099003|261026140227099003|261028144727099003|261022115727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: TPcBocpC6aVDTUeGvGQfmz/lcWkBbwNt4AHWHEABtk8p2G7Zc5ThztAO8H2zSPDNK8amb7fD7YNy+7Se1DZONaKqd3J46hoZfFmB9H3Rv4IN68I/1yDfVWNrhXDssxtMEk2qMUwjhXNqHephWpDh/twnRmliiPbp/GU+gHIGZAdRjmCnMCrITm/XeH1FTPbWz3eqm6dQsTEKifF15J9kCJkVKS87L2usfUsW9G3q2ty7G+GD2MgcvpTf3MbraER+CIgNoRyBQAQSIdg6I86GN6z/pvB9M8I6RlT7zcw0uuQ+B7LS42H28X/AezZF5dT4C3zQDLhu5Emulz4l0IDDH4z5qfsjb1STBi1ewiZCcRHQZSNtNYQRuAtsupCrGwcxKLmJG6DP/tO8Lbp0uLkC0rUv+BpxwYuac25EhaEazF6uzjZ5Z10dqgL6YDmVJe+EnH87dLdeXxUzxXTnAWHCnOoBuUn/bm3mJ4POEyUxceBIsBSjKykzvTxJkRX67/fjzmKL+WgqXWm4Pu4CEmpOu9Y+vJr9dk+uu+xNOcP7R1pxeuq5Z0GFh4OvaDntESJKGFdjhz+YfJoeoupuk6RUSHFqhPyDwlmL2XoDlzB0P60yavUKYWa0Aq9kcwtGOh8It0LFm1tWpYh+qhUlRDuuHkdrPzpwK5NvrzwoWwspgzE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(261021130227099003)(10067099003)(56012099006)(11063799006)(261022113327099003)(261026121527099003)(261026130827099003)(261021121427099003)(261009223027099003)(261026135527099003)(261021135927099003)(261021133027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022115727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5tozQSgGb+1G8Wsz7mJsuQ+32p6KKqW+Yr0GjFuomL6QgUeF72H/LqwLNi1U?=
 =?us-ascii?Q?kz6zDS0baGWwXlVVfyORUk4Fj9zEnO14GXI3juMSSckFc04as+InExEw8cw1?=
 =?us-ascii?Q?Gw0k9t9sMIbjPy0FWXCE+F/aUF7ynxlKsu2svPCwbBjoXkxINYnGCzGtWjEb?=
 =?us-ascii?Q?6EZEDUEy1q63JOfUl9kKIqn685DF9JjaagdW8BQDi3DCpFZo+5g4YO2iklkz?=
 =?us-ascii?Q?Qng5IcyC+odlQsFBv0JxJkOCmXPTWZzMoQjzx2JX1A0i7Ce03d0pB55p1NzE?=
 =?us-ascii?Q?2BgIeuu6+0wcwSbyFKBqEmPMepChWbSfTWP/EQHvKu7Hsw+9Mshma91YDao0?=
 =?us-ascii?Q?52NBjLH3y4DKhsoS65i/hGLtv3eciStvz6DVe2DRUzhN7qcjdaPBrYb+vwHX?=
 =?us-ascii?Q?SavX16CvahRb/RHJCrX2ZNBknPV1eJvoF3lQ0clDzI/ewuUCu6rmOfS/RhLo?=
 =?us-ascii?Q?oq2e2wgkcA9ABFrZJZKkN24Z/tjgEZS4gB4SSD8er6qGfnIt7CWIcd298zny?=
 =?us-ascii?Q?EmnFnahhJWqnlnLebFxrNhkd2Ta4z+R46K7uzOKiOCYnAg12wmnUvsuEChXn?=
 =?us-ascii?Q?E0cc/LG093CPKboFuzAWqD/HRk2Q5dX/GyvVQWNzXDnI3QAjf4ljeaeuECob?=
 =?us-ascii?Q?KmMHfhuLTVatPWVJWxHiRSejW6eBk0t3IKeopBu9NsB1H0e/9nScSTiwXQiw?=
 =?us-ascii?Q?Jge+2YS3p0uHK2vBUSSIWYCABo/raLH5ZEvLWv5uXE946R5kt4l7SWHiMBSM?=
 =?us-ascii?Q?UQSBCGdM7GV394vIqAjL2LT1SBKPK6n2Bl4jyfFHSjLTxaMHWZdRVam+q23V?=
 =?us-ascii?Q?7lo4yEItxnctol3SuM7YdPtbi0LIFIdAH4mpMeNRyDW2G+a90qBeKkOiPpKp?=
 =?us-ascii?Q?Jmk3k/j8XCS85le0h+m3NQxJQ5SZaPlEJFJiazXfQubijLUkIGrA+F9Xiren?=
 =?us-ascii?Q?cWVPlbt9Y+VGDrSzr0ESxNnr7YaJHl3VQONW+hmZRke4xQQ/f2E7+eKc204Y?=
 =?us-ascii?Q?mRs05k84Xum2ZH/y0gNQIapbxl+ioWUxna0kOM8jTr2fpa7y0mGvv4qy555H?=
 =?us-ascii?Q?sYmkcE+eOpd3D3UFzco1vZL2Tp5QaRvbENQ2XDQ5lrTUR5Eq8Ovqy77vNABo?=
 =?us-ascii?Q?84bH7+Kecu8UwQul3fi6L7SnWIECZYUuION7jhCMKoLWVzEODqo22z6mB3gk?=
 =?us-ascii?Q?eknzZ1z+Cka2PuIRbs8osnialmtvuRk2sVghGnMjQbTOn+F9YMgbdxRXXOEc?=
 =?us-ascii?Q?z9kBE3Py8Xc1qvqzA4h96pzKyQyMD3AQ0FUKBdkyyh6Qgl6nxEe9RXY14dP+?=
 =?us-ascii?Q?ONBOXOOig5d5kMhnjg73ksWz37Zdy940c5Z2BFFhbE/QziBIcQXoanO35cdj?=
 =?us-ascii?Q?0FaElYSSAUmEO1K0+k0I46mMv5cAi04X76oJRGdw/WnHa9Rx45JFNLhsTEGm?=
 =?us-ascii?Q?hHZWSaKPojRqEBfWXRLNigrVf8ZxfN9bMPWxIZSWjgrZ1JTCfX31EkT6qMCU?=
 =?us-ascii?Q?WweOPPrw3wWwYs+miok/dKEDDhPOLXQlvUGZsbzd2BZ0Sit/8odhuq7kiGgj?=
 =?us-ascii?Q?FIhPWXyZBJcvWWXpLLFjOCSg5RmPxqhVAMDqIT9iZweH5ZD/tbf45N1gVhuK?=
 =?us-ascii?Q?fpDgRCPtQQ00MH5lcE50TKptnEHK44pFj/PDJR61bNig63MC2NYx5SLW285U?=
 =?us-ascii?Q?wdB2wa5bkeVeY4/pS2NSJtRziPmkz/1Xz+Po+cP0d0JtQ+fkWWXM9M96T4y1?=
 =?us-ascii?Q?8OpIkLNGKA=3D=3D?=
X-Exchange-RoutingPolicyChecked: ih7kEUPuDcXF2LCwOkxrzBJV/PLAjhycnbVRrp9C3KMReWIZiij795x1yRXvz3Cmy7Z3LvYp3v4JXxECtbcSS09hTu2rQxnQ4GPXVxgiLkosw3f0o2E7K1Y2LjVhSHNEQr4mVE6hzqwOmEfO32DLPFiOdm/n7YkwNPZZD2A7K1lXfVW3AQ1eYhLJ1Xdr8zDKOMNnvUSuc6LfC6yPv49EsameGoEl5mVmo3jTwoevX/l2PTjTdXUNNKFW0ap1d41JeDlN5vZ/yYbazfXbzbkOtyGAyNxGVNcG6IGu6QGG0sZ+qLqrr3j7FDgzE6Jxy8BnEKnsNrOKmBsaleKW9g82yA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 426c3e6c-3a1f-440c-7c6a-08df51797da5
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:35.4332 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qrKdr7mPQqJyO7nU9BAWdCEyLG4mHVGVDFyWOe68jPVe+X9AH9YLJVJmiljYSmtjBwXgMIlCAispyDc5l3TEUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9231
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the pcode version with xe_pmt_read_sample() instead of reading it at
a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
SampleGroup read today, and remove the fixed offset.

No functional change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  4 +---
 drivers/gpu/drm/xe/xe_pcode.c    | 11 +++++++----
 drivers/gpu/drm/xe/xe_vsec.c     |  8 ++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |  2 ++
 4 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 4e6f659150b1..b9e2edb38a50 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,9 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define PUNIT_VERSION_OFFSET		0xA0
-
 #define XE_PMT_BASE_OFFSET		0xE0000
 
 #define BMG_TELEMETRY_OFFSET		(SOC_BASE + XE_PMT_BASE_OFFSET)
@@ -20,6 +17,7 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
+/* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index 7d4901780d7f..58f9044ab1e8 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -413,16 +413,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
-	int ret = 0;
+	u64 val;
+	int ret;
+
+	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
 
 	guard(xe_pm_runtime)(xe);
 
-	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, PUNIT_VERSION_OFFSET,
-			  (u64 *)version, sizeof(*version));
-	if (ret != sizeof(*version)) {
+	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
+	if (ret) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
 	}
+	memcpy(version, &val, sizeof(*version));
 	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
 	       version->minor, version->engg);
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 7ff64fee320d..98d76a8eef65 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -794,6 +794,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
@@ -803,6 +805,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
@@ -812,10 +816,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 68ceb804096f..80f3117a27fa 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -16,6 +16,7 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -28,6 +29,7 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
+	XE_PMT_PUNIT_VERSION,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

