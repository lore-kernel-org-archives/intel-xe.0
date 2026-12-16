Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA312606A339
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRt1hX6Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8287F112BC5;
	Wed, 16 Dec 2026 18:59:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15D24112BB9
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447582; x=1828983582;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=XTjSZpraQzt43YmlLxXnbI3I1t2s0Xw+p0vMblf/30k=;
 b=XRt1hX6YbFfn8ILptaUU7khQuysOzaAGo63tkmPVzTqOsVpO0KVP0Zm8
 U7dQ+6e30QcKoPfy9SfbVJ7XTZYgSsibv35SJ0p90zceXBrkxKxtGSFzB
 Yqb1SUuKkEUrEY1v6D/UjLtsIHbS35li9xDFZHs0OazzhKVxXc/pb58CT
 n1XDKqpkfUVF8G6d+E6paRWT4PNYMWY3LTIYcQ+Ckil5x+155Yh+1jGgI
 zD3NwkII/6XbFSDGFXQdx6XO4/cs80QwLqYnVCVCsp2xDsiWeoco56wlT
 A3lFrumE2SB+EarimkscbjGlImO9sSfXfphJhXa9PbrdK3FDqkpJwjTBY w==;
X-CSE-ConnectionGUID: SyoGzfLWQdaWcO29JrXJMQ==
X-CSE-MsgGUID: A1Oy9KsLTZyUvwBFXx3Z2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552782"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552782"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:40 -0800
X-CSE-ConnectionGUID: Rl+va3W8QBCn410TTcy8mw==
X-CSE-MsgGUID: aCEd0ywaRRCM/G2fcJcPvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17216506"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:39 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u5d/cFnX3f4PCb9mWCcSrbBSX47gjLsuJJbhFkFQzq1rNet9YZ1kGJ2t7RkV6mSkLeWzjiyduI98l4/3A8XnTK6uEm+urEq+9A7yy2mdmsX95gV9GePIsMUNGN3jO/a973DwkeoXpeWsn//I5hMTPBgTnxn/wuql2lmoN67yKdsPIKrnhSojY93F1GO4NugneMhI8PQs9rBumx/zY6lOyrfCUDtqaIlt8IAkuJb9kjMQahR8wSaHffVJHC/W+W2el2/hS2vyg09+s8cSUcFQo514z+LuIxux1lZx5HSvi+zYksGJOprqEqIyQ2rqsghYGKXV7XN/bdKT2aMCm3p9hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XTjSZpraQzt43YmlLxXnbI3I1t2s0Xw+p0vMblf/30k=;
 b=NMBxqU9p4ro5KJu5+1Rx5d70FSBeTwoJptbu/8yUjJGfqc7XH8hpYcYRbSMLKqZ8tPXqdBsv4XdSDkSPEGlOJONB4xZ3Iev18KwFyVklcAZZ72zFJfRg2Jv02Jog9e82A7PWn/JKdTrQPFqmacxfjZvrWhTyoBUQHhBVNVBzMwIuPipL8Kct2U2TCcp4oS4ESrRFtIGrMCt/JW30tKfqFvkIShvu41CupfFNuWxXpZnwNmmFIWpAMsSasnWOneoiUhZhMeh2s0K/P1hhGmKwXZeOhnfhk2RFiFRTETPwy4yWpcbwWKvjv6gkLbhmEASyy2L4qv2zilJvQ3h+vAdYlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:32 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:32 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 12/15] drm/xe/vsec: Remove xe_pmt_read()
Date: Wed, 16 Dec 2026 13:58:15 -0500
Message-ID: <20261216185802.1920764-29-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0005.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: 61175a45-f97d-43c7-64d3-08df5ba6b7e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8nnLLtHJuvc4+nYC4NMde2020xAXCjQOJIZ75SVH80kw1ReKLvcLT6f76g7lh6rG0lqC6NeHEMXKN80RJ7wzT6i5k1FeLCFGPIJXsu3SLEB2g/a4gt8fdbROp7k+VwL9QbOtF8fjlozMQDA/8SLv1OHAX/mG60GamwMxvoluueazeIdhzZh4WplW8CbCVRykGefdgH9MhuCFYoVRb9Pg3XWJJT/aqE8rH1xzyWGMVpaXFuAuAfNyBfVTAUTjz+7fipa0fr7UD4KynnjkGNui96lwBu4xVBgRXi9pjMLh6StxuIBfekf2+UCreuZQuMNVDYybjwX6g9U1/efltuO4w4bN20SxhZh0awetK0ggGFsh8H5inP0ok0RJ4iGGu9mqqH1Pjb6R7CApmufv5oZ32hs4TsdNnqgcQIkc0ErxiMZs9fiXX3tEsMSBileGctPvU2qlseVoyC99+fw8h/1JewdXrK9bHeOWhSD6t/2TfguzbhAn5DKqU9+jOahlHcY2rIW1LMQbMM/dTadMmEAAW5wR6qRe/Wj+/6NCVNyKlxau9N0MBiFZmEqocmHgX28ptZyLqy0Bz4ZfBb7IJ+QEbgZkW2o9+MDez+NxNhJgZwUajkFYW5ZQs6zOOeTMq125fNvrvURlMRQr3pe8yw312ic2/MGI8IkY5CTPPeRbbo0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gGTYCzhcYqPZgeNIsliTqkOykI6f2jqhRYvK31PCsEtN5tjPZYT+P7ckiVYs?=
 =?us-ascii?Q?ozV7JXzurdqB9YPq1jFZatIWHIAU4Y5q/+iOAaw4comt7eTdGAqMgNRKgZLx?=
 =?us-ascii?Q?LKrwzyEHqNuzDoOmJlnr8Jmmc7YT5MtK9ZX1QbDJcWMX3vui4u0A3C60ZokV?=
 =?us-ascii?Q?cgZ7QOIaw3Y1q6KxtQSPh2n5u+aTZyiEr//gQ0noAM/HkW+H5wNNYmZVtGa9?=
 =?us-ascii?Q?oVnqAXkXaY3suICIZdN1iAEpiIj5TYud8+cB0gElHh1Vo19dUu/61dXY4HgE?=
 =?us-ascii?Q?qjhwUxgoRsaxzXOgmZAUp6LX+A72yS6oqkETogTiEbzh1CZX+ZjDzgsITRFN?=
 =?us-ascii?Q?Pv/TB+xI0RUay8buNJd/KoVF6TV7uappBMxh1wsPik4Yy04DVT5LIqC5WHH/?=
 =?us-ascii?Q?Sfi7uI1QSiN8eJMGrXbX75W/+Qnc25MehnPOUcKE1y8NM+HaGpVc6K0iyjfO?=
 =?us-ascii?Q?u3goeALOWYziC+U/fKWqXePZrZLccMqjDp68SemFkO+h+NR4ndYXuqem4hY6?=
 =?us-ascii?Q?AdPakPCOFRDgSj34qbNUqURsj5nyTavN3e5K71CxZveD/2CuKZfL+nIOAQQ+?=
 =?us-ascii?Q?xinTbnjJ5k9U6p/0oxI3dYMtKDiZP0iovpvka09zWFl19wMmcucNPdhMuUk2?=
 =?us-ascii?Q?8MGK2EaNbF3cYx96Tkcz/8UnIyGo7KmMT11DWHqcvPGdlJGvOxtoSevd2voM?=
 =?us-ascii?Q?JSXZ6QDKFmjquPr8PyR4JRoTRpFafLYnjcwpfspwHwGdrdSUgWNdUd4kcp5H?=
 =?us-ascii?Q?C65iUQ5QLER3nn39PcAA9T/Ogonl4NL5DDsLl3bbFTXVpf28COY73tFVE6ZX?=
 =?us-ascii?Q?NtDlsyFCHinYQi3jomoJOnWasTYyZ+ce3kTeX72E9718yYimlgNPcco9k/CH?=
 =?us-ascii?Q?cG/UQmF1hDY8FE+ZLxOwfwTzZpv+qhSo70PpLGMHw21V5bHLctrQ1BhAtNXZ?=
 =?us-ascii?Q?PJpoLY3ZJfc1vCn4zP2RV4K3OTG9Ikpsyeif7pTJxIS87DUigD1/jO63DGDF?=
 =?us-ascii?Q?RTnvYqEqQGPzYxBtb+xPlAim+UjPqZBVcrWEtb6MiSIgi9YS9rVkzjxDsOkG?=
 =?us-ascii?Q?v0c7TlQ9FLSbCvQSQjfOpqt5mqT1PX5kN8crRp31rm7rSHrJ8l/QvJwbunoG?=
 =?us-ascii?Q?8ZNUHKsSNCMBzjZ5tJ08h7JPT7t4pdgZvvdtJbPyj+lCmrquFCYt6IulILR3?=
 =?us-ascii?Q?dqfCkkdBUk0Hv6u6T5MWjm/eB7wVuOFjHmv/sERycWwKedVMAFPA5S7HGGmc?=
 =?us-ascii?Q?28u6WlRmJ8YS66ga7Kge2ZCzWzJbmp03NFKgNKMH6pqsPp9+YXN/6WwN2oRG?=
 =?us-ascii?Q?jCd711ckoQUtioXog7bUKd6j3/oXEImoB5aMRtVLGgoDC809d+JMpICiZH6k?=
 =?us-ascii?Q?PT+rUzFTewruVLxciya2Tg9PZAWvh2dKDSfisT/iJY7oEbdLZkQOyOlV4PN6?=
 =?us-ascii?Q?HxXIlZZKeQzpDn9wO3tOjjpWlziG2EtfMmLEK+ZnmCtbb+ymabZk6IKHXmQe?=
 =?us-ascii?Q?Rl5841OuyFrwnpSNrBSkdYRppQ3NcR4SxDbfx5r7WK56j1lwmQTy7f/u702d?=
 =?us-ascii?Q?zdICEbAGPOW+vjbOaIFS959qdlxA+IuDrq65TcwsjiFzf4KhxE2IaaOsSDrj?=
 =?us-ascii?Q?wdn+gNPe0U6/6T2KL4oZz0dhXArxomyGyaYWJaN3qB/FUtQBRTUvAUIKPMPv?=
 =?us-ascii?Q?oX1+sW/E7mmRHFwJQNeG8fxyVDPRDlrng7MBRqHRIW35YwOWE4C2LBaPx0o4?=
 =?us-ascii?Q?m60ZJTmAMw=3D=3D?=
X-Exchange-RoutingPolicyChecked: C3M0yDRjW24IA/Ods/C46F1uNByPL2T3dPmUPXxybCE+UzSlIJA7TfkfpIjpQxc6iCspw9nT9x9YHlPH61Smww11eODw86hLze+/bMceyKzHG/OmdouS+QtPNcl7UqyUnyJSRjRR80908Q+1SmDqoY65JTC5sr+IrC7PzReIKZZAn9H6a9fKSFrtez5K/zXmAxtAzNjIno05/9WhJaQogdPYumPV1NJJl4ESsTY1dJN8KVNO07sES5J4Vy4kzt388G5HSQyTfGm4PRbVoVkaGnas6QO6tCVTxnw7ezmK518e7SoeFwfd9Kn79XCxlwS0bgs9vz/svfYq+Qg8VauW0A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61175a45-f97d-43c7-64d3-08df5ba6b7e6
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:32.0568 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sz7kGBJXGwG/l9A8ALNJ176OpwVBq/XW9xzQIBdbDe01+jJPfISTiLV6IEl7GcVegXz+pbeErbVeTuiDDliSiA==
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

xe_pmt_read_sample() reads the samples with the GUID it already found, so
xe_pmt_read() has no user left. Remove it.

Without it, the PMT record enums are only used in xe_vsec.c, so move them
back there. Only the PUNIT records are read for now; the OOBMSM and GFSP
records stay, for the GFSP samples to come, like the IFWI versions.

v3 (Rodrigo+LLM):
 - Remove xe_pmt_read() instead of making it static, since
   xe_pmt_read_sample() does not use it anymore (Sashiko).

v6 (Rodrigo+LLM):
 - Move the PMT record enums back to xe_vsec.c (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 64 +++++++++++++++++-------------------
 drivers/gpu/drm/xe/xe_vsec.h | 31 -----------------
 2 files changed, 30 insertions(+), 65 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 8fece5ec3422..867c43ebc317 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -202,6 +202,36 @@ enum capability {
 
 static void cri_late_bind_probe(struct xe_device *xe);
 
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
 static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 {
 	u32 record_id = FIELD_GET(GUID_RECORD_ID, guid);
@@ -751,40 +781,6 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
 	return ret;
 }
 
-/**
- * xe_pmt_read - Read samples from a PMT telemetry region
- * @xe: valid xe device
- * @record: PMT record of the region, an enum xe_pmt_bmg_record or
- *          enum xe_pmt_cri_record value for the platform of @xe
- * @offset: offset of the first sample in the region
- * @data: buffer to place the samples in
- * @count: bytes to read
- *
- * Read from the telemetry region of @record, found from the PMT discovery
- * entries of the device. In the aggregator XML of the PMT definition of the
- * region, each SampleGroup is a 64-bit container at its sampleID * 8, which
- * is the @offset to use. The "Groupname" address in its description, and the
- * sampleID of a sample in the aggregator interface XML, are not the offset.
- *
- * Return:
- * * -ENODATA device is not active, or its firmware is not ready
- * * -EINVAL unsupported platform, or @record is not one of the platform
- * * -ENOENT no such region on this device
- * * count   number of bytes read on success
- * * or any error from xe_pmt_telem_read()
- */
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count)
-{
-	u32 guid;
-	int ret;
-
-	ret = xe_pmt_get_telem_guid(xe, record, &guid);
-	if (ret)
-		return ret;
-
-	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
-}
-
 /*
  * PMT telemetry samples, as in the aggregator XML of the PMT definition of
  * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb of the
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index eec9b8bb59ab..bc37e5f0dbda 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -52,39 +52,8 @@ enum xe_pmt_sample {
 	XE_PMT_SAMPLE_COUNT,
 };
 
-/**
- * enum xe_pmt_bmg_record - PMT records of BMG
- * @XE_PMT_BMG_PUNIT: PUNIT
- * @XE_PMT_BMG_OOBMSM_0: first OOBMSM
- * @XE_PMT_BMG_OOBMSM_1: second OOBMSM
- *
- * The values match the Record-ID field of the PMT GUID.
- */
-enum xe_pmt_bmg_record {
-	XE_PMT_BMG_PUNIT,
-	XE_PMT_BMG_OOBMSM_0,
-	XE_PMT_BMG_OOBMSM_1,
-};
-
-/**
- * enum xe_pmt_cri_record - PMT records of CRI
- * @XE_PMT_CRI_PUNIT: PUNIT
- * @XE_PMT_CRI_OOBMSM: OOBMSM
- * @XE_PMT_CRI_GFSP: GFSP
- *
- * The values of XE_PMT_CRI_PUNIT and XE_PMT_CRI_OOBMSM match the Record-ID
- * field of the PMT GUID. The GUID of GFSP has the Record-ID of the OOBMSM,
- * with instance 1.
- */
-enum xe_pmt_cri_record {
-	XE_PMT_CRI_PUNIT,
-	XE_PMT_CRI_OOBMSM,
-	XE_PMT_CRI_GFSP,
-};
-
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

