Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2FA606A685
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMr7RO2a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3563A10EE85;
	Wed, 16 Dec 2026 18:59:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83C1210EE8C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447556; x=1828983556;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=jMr7RO2aNGaorxTrO6WdV3UZ76t24cOIkbLHPcWKayxw1QaTHK44x1qP
 yfYsJW1aukDdI3hpa2BpHMZcqdEkf2hr5lzY79qFK75t8yzulvrgT38AL
 jR5rCmBaskyqHUH1EAnA4uUwKHw9yK5yV05e5uk9JPRxmrn9Rdp2o74CF
 BlNYciD2VKTSHZUsW6Q+KM/1Y0Yos0zhVGHY3y+4kg7ZDcbPLw55TdWpv
 HpmG7qdfkKY2LFCxrQ37Xaq2bQ6G3TH7atulmBXRx/v9HZs9X014Ji9OB
 RHI2aJJEVLExzor/GTGmm6n44MxbYv5OldTxKn4Ed9F5ZDvl5obXkuX/o w==;
X-CSE-ConnectionGUID: lDM5l1h+S4uYvJmtPZHoXw==
X-CSE-MsgGUID: U/BdGNb6SlqZGgOgy/9/IQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552751"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552751"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:15 -0800
X-CSE-ConnectionGUID: 1qqErX5hQSCWVJ7NKruGnw==
X-CSE-MsgGUID: aC4HErqPTjapKud4B6UREQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17196932"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:16 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:14 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.41) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kGQWB+jRRqsMKOaMxNPLlwzlNbmMJrpn+5B/6ztLbejWLHS7aVZuJiQpoagrGhtSxBw2/WCT9uxave4O9GZvHSlsuTLJKjIsu/ucqTm/0yO0AyhJdoJtoDqYGQbnAFdmd4ptFE4WcnIT7Pn5GUNBK9tcIOeboSB1Sr1ZmdAfYL4AOwNv0RQ4blY6yjRGl7L9QIzDnhPERPHl3cuSJUYLi6XJQuIY8PGTesPBBE8UFSQLe8pz26/5s0npNGtGqte2VZCCWYXJfiZZBfXhvnQzHJlGWwql/5B35Evz8hktM63mdiWl9d9WB70aVgHrX9ioONvpYbTH6s2/vBAUm45/3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=LIN5LLHRKad4HuyQ7QIdOf4ZxhdhgrpDdb0mmBoVuFPQHPeX95kMFhlUFQJepe/2llBthmpbmE1h2ZZxo0KAIy0dZDQQSRHcV9mlxJrwLyxF+QLMJM+XaP9j6tUGG7a4QtZ6iS0+AirAnvGj+u3s2KhTR9gR8LIXm0SjnMMLOkyjw3x+mLg8pUVG+ax/yjY5rletHbPuWVARyGlyYU3lRb5MdUfO2h2uM5RD/mx+q2C296IAEgCVoODxnV4YXSNBdjzhmpBxKcSQ6Z/jNKrdqA0MysdeFCvYk9USIolkTUmzklUK9T6cdFsv0OQPUPsG9kE6Ip14nmb+CdLVvi1S6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB8106.namprd11.prod.outlook.com (2603:10b6:510:255::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 18:59:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:01 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 01/15] drm/xe/vsec: Move the PMT record IDs of each
 platform to xe_vsec.h
Date: Wed, 16 Dec 2026 13:58:04 -0500
Message-ID: <20261216185802.1920764-18-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0254.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::19) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB8106:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fc44991-74b3-465a-5080-08df5ba6a55a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021123027099003|261021121427099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: X66Ep211BIyiP9rH1RVCOecEd4p8T0u041UbHtFJqbe++ndsuZpV880zhOY25EXtAO0FVGnvmVUodEI96DLxNk0nxjs6fai8j3kNKDtxyY/wm21aHnuQ4Esg27dauF3nhaZCeKF+rNDUDSMEkTUe4u676J0xkma7HPPUFefZQJxtVcHhfeEkmLur8eFaD5PHDwQ35kfPQtgIZ1cp2oEgPPq7wJuz/kKPSrAGsgFDl/oIl2Jqp30AHj8u2rkw0ShXSkU4+tAVrcGBl9/MduIVwme7GRksJynP5lBPjMXTD5X9gbzzQObIAPsy4Xsd5JAO5EI9ksiMaO10hVeUJYGPoOHDFWmNDR27mkLQQdkhk7iPrEmiqQeQdiSogg2ERPvW7pwWOKKUfx1U/iq6izr3zlWWVqaRW5t5K1fSShQjNTLDbabea+8TDBC0J+eaD9ItPiFogyJEmviPG5PbYnrFRcOzQUyBa104/pC8cb17inFp7RgdMpQWM5aNOyIhQh8U5bt0VIU9lRzijVqlk2Kfv0kv8PZuCcr2WwkV/dRKAgRT05w8FZyk40UiOGUF+WIWHI7HILEQGapDy6w10NjCPqfmQ+Ocv9rNX9kvy5c+LlE827vgJzZxHdcfpOhAamdVZheCZ0VxkolYPmMUBeFHy0TFy6OGsXUjTScy5rbWaLE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gx/0F+1hW3nK9lyQvxJeW4BoiA88dBCKwFUItj/GTkBKFU/PRV6SxWKB/E+i?=
 =?us-ascii?Q?tfhrvHeznzLWh4GAq8eIes5EJBZlmgk7ODeAhFJFZNjO6t/EG8gU639zPPf1?=
 =?us-ascii?Q?HLyrlPxDT+1+tCaQaAyKHCWpksTRaAGyj+Oq8pRAwrpMqGJnrXm/YQVnXIuF?=
 =?us-ascii?Q?ufECDvkbqug34VQW1rN2xs1Sv8flA4mktDXgEmrOQMy9IOGCMBwEC5w/jBzj?=
 =?us-ascii?Q?GhEfeMzFBVweoYHvjK9pTQBuP30OZepA5rQFOcmGmDCkQKyP0beDa7dZHOEb?=
 =?us-ascii?Q?gRLn/neyXm73E3q31PSI8alY4SiXpF5efnWRtT2jFzTI9X+hF5xqFFk3SVaL?=
 =?us-ascii?Q?DWsbxcSIKLHKUsSde9b2/1gF0t0ssoKQCnsNC/+IwUpUhGRe7duC7SYQLjF2?=
 =?us-ascii?Q?KWRUfHApNHb4i/G7bmm68+Z5KgoSBovwkrVHYM18ToCFSaVaUba5ZWMsPabc?=
 =?us-ascii?Q?a791kSHbFV1V/NcauzyYHij2XRb9Uw2hZQWlCwxbGPLuvjVPnJb16MzwF/L8?=
 =?us-ascii?Q?d+F+9kh8zZf6sUCHcJ5rwnukCsqIVO9zII7YfLFfLtZ5lABlcbYekhINsYEF?=
 =?us-ascii?Q?R0GK7C/otQIerUOQyPV10gK9SeBwiQJFIxO0CQZCUqU+xmxAV6FVxqiVp1N8?=
 =?us-ascii?Q?vf2lKSLB/nWuxrpiBv+HFTj8srQXlGwW0UL+pkFXQ69xX8nBJnW7qx7LiBMQ?=
 =?us-ascii?Q?YPgj4kOyjvJ4zTvj2EGfxlcn/gQZfm6gxsBkf6MaW7nY/2+uMFoqdA1aHENt?=
 =?us-ascii?Q?91CNS1sDBsDTm/BHzpw027xI1BHzOQkbBsCxhb3lc+debAy36+p/asAx2A87?=
 =?us-ascii?Q?WDBRBZRdKt+c7h2faR4arGIq1KtenQQBjO5kKzG9b70HF7SofREfmgRUEtEL?=
 =?us-ascii?Q?XZyv0E637rari18dNrpR564ZdHJGUW59AF1WAVxm0crSAHacIDJai10VCsuL?=
 =?us-ascii?Q?ubTtYQm6jmIi6y62XOtpDz+YH1xs4CZpjUFUoR3iWt5qI8gSo+pFPEEtZsek?=
 =?us-ascii?Q?hOix5n/xaCkUWRyFz/dfyHWit4/PVBW2iAoRAwQw4bpisZxcM5lu2tI6aNyA?=
 =?us-ascii?Q?kBi2qloBYRgkUOP5y0W0/VinksftTqpIzUg/YERNT7Jhe+eOscAyo3WohIgp?=
 =?us-ascii?Q?d1/g53Bpcio+art6MyzBp0jfTas8Z4CX/mTG8wKS0day8cPPB7kSxn8bliaJ?=
 =?us-ascii?Q?4fvEAX+QKsGhrb7Aizc7JcboSGO++eUk1TIBUyQSPMKLGFy5gEPuIXJk1GTp?=
 =?us-ascii?Q?7wBkd+hRyzmXHuHiLXcSTVPEIDpC+vcI+Yn0qOExAXRqoN/w7s7+eYIoRBZB?=
 =?us-ascii?Q?X77QYRXnIom+23dB1frqqRW24ljdthg8hEa+5n210Q6DDAvOStmjOnVwOFJ6?=
 =?us-ascii?Q?8Np1LtzW/oPn4erydaCIfIfQLJobg1EKZ9bJgfQxjlctdF71nbwezAto9oc8?=
 =?us-ascii?Q?k0EsL8TnXcmFrHqz6hTjRxcjDKkve8RL8no+9RXEXdpS1fehK5DuKHvVD4Uh?=
 =?us-ascii?Q?pF7J9u2HJkgRxQMqnhjTq+8vYxM0Fs2nZxru+mHUs/0BnOjtey6famlcQiLE?=
 =?us-ascii?Q?XKee6lrCln2rootgigy+Fl5gZgrkMuFZpyV5CpGQBYr0PGG7i8i4wYYkqB4v?=
 =?us-ascii?Q?cTO3mzFRfPfwgWclWSST04qxloF1qn1TPQwT1/+RIyKbqPKiHyZT3hl+cXHX?=
 =?us-ascii?Q?xRSwKjtaKrKAJgVDjFXx0BDNqQIgFOZFv65rSfnRnjoE5KlZ3V++OOLdU+ik?=
 =?us-ascii?Q?M3gpPqwK5g=3D=3D?=
X-Exchange-RoutingPolicyChecked: EHzuFhgCh8VxrSR3P9aGX8QsvE0waWtGfYxouOGxMCw0D8vW2ej93r2gcGxoHqMw01sOEEa7MvWflnleCCXsr75eCOn9yb2JjYi7TFfGpmqZqTK6fFOlcOlhtId4RVUX47d5sTPnMmkZK4Vysz5wQIuJYUIUxktCr/Lr+CNJjW3jEdN1DIC2uyJdvQd9nEQek7iGf/gp7C4TAlvXq2jNdtIDg2Ms55GT80wnJITERAZImJmuAPuGJTAlcT0AwB4HCJRCVRZIdGvH+1XMKUlI10VEJBaGRiaxA6dsmR5aG0XB7J3S9rRPSQPLSTQf9MYkaY4mTXmqylBk4WN2C3Bdpw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fc44991-74b3-465a-5080-08df5ba6a55a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:01.1639 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jedI4Dz+xvCNuUX/S4C23xx4igMWF+VaCkjtV1/9EG2IfW7XubZyxDYbS0Aqanw6TyIe74toY9Vq+3iHQrLIeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8106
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

Callers of the PMT telemetry need to name the PMT record of the region
they read, but the record IDs are internal to xe_vsec, and the same for
all platforms, while BMG and CRI have different records.

Replace them with the records of each platform in xe_vsec.h, as
enum xe_pmt_bmg_record and enum xe_pmt_cri_record: BMG has two OOBMSM
records, while CRI has one OOBMSM record and a GFSP region, which has the
Record-ID of the OOBMSM in its GUID, with instance 1.

No functional change.

v2 (Rodrigo+LLM):
 - Split the record IDs per platform, with the CRI GFSP region (Mike).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 25 ++++++++++---------------
 drivers/gpu/drm/xe/xe_vsec.h | 30 ++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 33a5237cf5b4..aa408434c3f2 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -185,12 +185,6 @@ static struct intel_vsec_platform_info xe_vsec_info[] = {
 #define CRI_OOBMSM_GFSP_TELEMETRY_OFFSET	0x1600
 #define CRI_PUNIT_CRASHLOG_OFFSET		0x0E60
 
-enum record_id {
-	PUNIT,
-	OOBMSM_0,
-	OOBMSM_1,
-};
-
 enum capability {
 	CRASHLOG,
 	TELEMETRY,
@@ -213,12 +207,13 @@ static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 	*offset = 0;
 
 	if (cap_type == CRASHLOG) {
-		*index = record_id == PUNIT ? BMG_IDX_CRASHLOG_PUNIT : BMG_IDX_CRASHLOG_OOBMSM;
+		*index = record_id == XE_PMT_BMG_PUNIT ? BMG_IDX_CRASHLOG_PUNIT :
+							 BMG_IDX_CRASHLOG_OOBMSM;
 		return 0;
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_BMG_PUNIT:
 		*index = BMG_IDX_TELEM_PUNIT;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_PUNIT_TELEMETRY_OFFSET;
@@ -226,13 +221,13 @@ static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 			*offset = BMG_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_BMG_OOBMSM_0:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == WATCHER)
 			*offset = BMG_OOBMSM_0_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_1:
+	case XE_PMT_BMG_OOBMSM_1:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_OOBMSM_1_TELEMETRY_OFFSET;
@@ -253,7 +248,7 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	*offset = 0;
 
 	if (cap_type == CRASHLOG) {
-		if (record_id == PUNIT) {
+		if (record_id == XE_PMT_CRI_PUNIT) {
 			*index = CRI_IDX_CRASHLOG_PUNIT;
 			*offset = CRI_PUNIT_CRASHLOG_OFFSET;
 		} else {
@@ -263,13 +258,13 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_CRI_PUNIT:
 		*index = CRI_IDX_TELEM_PUNIT;
 		if (cap_type == WATCHER)
 			*offset = CRI_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_CRI_OOBMSM:
 		*index = CRI_IDX_TELEM_OOBMSM;
 		switch (instance) {
 		case 0:
@@ -553,7 +548,7 @@ static int xe_pmt_read_reg(struct device *dev, u32 guid, u32 *reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_CRI_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
@@ -592,7 +587,7 @@ static int xe_pmt_write_reg(struct device *dev, u32 guid, u32 reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_CRI_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 88e6f6a9e4dd..e744eb37a02d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,36 @@
 struct device;
 struct xe_device;
 
+/**
+ * enum xe_pmt_bmg_record - PMT records of BMG
+ * @XE_PMT_BMG_PUNIT: PUNIT
+ * @XE_PMT_BMG_OOBMSM_0: first OOBMSM
+ * @XE_PMT_BMG_OOBMSM_1: second OOBMSM
+ *
+ * The values match the Record-ID field of the PMT GUID.
+ */
+enum xe_pmt_bmg_record {
+	XE_PMT_BMG_PUNIT,
+	XE_PMT_BMG_OOBMSM_0,
+	XE_PMT_BMG_OOBMSM_1,
+};
+
+/**
+ * enum xe_pmt_cri_record - PMT records of CRI
+ * @XE_PMT_CRI_PUNIT: PUNIT
+ * @XE_PMT_CRI_OOBMSM: OOBMSM
+ * @XE_PMT_CRI_GFSP: GFSP
+ *
+ * The values of XE_PMT_CRI_PUNIT and XE_PMT_CRI_OOBMSM match the Record-ID
+ * field of the PMT GUID. The GUID of GFSP has the Record-ID of the OOBMSM,
+ * with instance 1.
+ */
+enum xe_pmt_cri_record {
+	XE_PMT_CRI_PUNIT,
+	XE_PMT_CRI_OOBMSM,
+	XE_PMT_CRI_GFSP,
+};
+
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-- 
2.56.0

