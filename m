Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5182C606A326
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jV0fepBS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13C9F112A0E;
	Wed, 16 Dec 2026 15:13:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97FDC112A0E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433992; x=1828969992;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=IgK80waBdPVJhVxaBWSrDpqHS+6AMBK7NTCS15oSipo=;
 b=jV0fepBSr9Z2nwWtDBrvtL0Br35mVGXvPl8ZtHszc/QE5OigPnBK4aD9
 Lr3FOVMFn1C+6X3WgK9hwEabjKNa5KDK6UhgQjGxVTA9p0LZLleANgAdm
 D/aBOXHc7Iikz4EhgorkG3d2A1uh1aUSZyYGBmy6zQPqUn35OkSYhR8Ty
 mPt88b+ZhU0R56GHD2q54LkTRfCvtaKuRvzNLakZxoq+jha2Cir+mF+rP
 rQYeZAXkj9ZwlkK7uIzcSk6JNsc8DebMUnkvV+Ta+gWLXLuALp5zT1apa
 vAB+hwBD50IijJenIWB5n1hegP7g9TOiBWE9HjUfF32uD/pA86zYdLID+ A==;
X-CSE-ConnectionGUID: 1H4+VibMSBmxIxqeytepLQ==
X-CSE-MsgGUID: TcwwxWixSfKQ9tvnOr2TPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="725433"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="725433"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:11 -0800
X-CSE-ConnectionGUID: nKOZbZGXQZSoIYVsYsVgqA==
X-CSE-MsgGUID: H50jkbt0RyauF84xAg5x5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17289673"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:10 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.13) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NwQ/LouQxgh1Iq5N0OZXSu+1TqYdjpuUx898UP5+t+qzld6SRwUEh/bqgobZEdqtIv9+/sxMIZIBU8cyj/3R1wrDDFF232htUWWdGWfOjyLjWX1bapL2min/Rr+8nydh3jUMrtM9MXCknzCAO0B3nYht4E5Rye6brxBHEPpluxsUz8fHe4o3HM80A1dHXGTR9AbZnjBs4GU5nT21pH02DmKae7x2GlBpH+PCTxN2+puZmanitOzDBeIdAczsuwuJ29daSoWUqQHpwm6gKxanR3q5dqTp+1T/9LYkWthpR79lvutHw5GEVIl7rsAU3CSXBwGgPdJyVnmuVjrLo/NYXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XTjSZpraQzt43YmlLxXnbI3I1t2s0Xw+p0vMblf/30k=;
 b=zA5fwvhJTQ16/yg6lkMCZGhnkwLS1GPmYwNfRfuPdigUIDswwBtzSgU9Fp9dP2oQ1b80b20eeuVpJnTMRTlWo5Za03r/0FYf17iUfDHnf7hW8WyfETMh0APQ/tdBWq98itabq5nkoEgEiXfl8nzzhawJ/CqNGehjiaPSaqzTZqe2iAzR43sYwhaZX1OpTW5Dou8cgSMc1bzDwTNqUtItlQL2Ucc8kpVJqEJJG3S/OtMi3xaP0urWBzmf0s69KdFjZMwk/V0hkSJCuuDTPn6MrQF+VVGSL19P7vJpKsCGyy7w9i0rb7F/ejZeyZWdxqUjddC6PVxweBx/e+tEIMXRnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:13:07 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:13:07 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 12/14] drm/xe/vsec: Remove xe_pmt_read()
Date: Wed, 16 Dec 2026 10:12:33 -0500
Message-ID: <20261216151220.843098-28-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0031.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: c3b02ea3-d894-404a-d86a-08df5b8716a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: hGxIYtr/2DXjq2gB+DQGzgBSsJmpm36JTJRDciOrvmlRlOXTZq+NwEpo7jf4a2m5IMsqf1ewv5l3cfEXRJpst1ParUHhL2AV1X6NP54ZCewA5xJ5T8nHCDHzKa5vDwqRN2vwjHj95AIsYzVNx+2qR2XpEFQ4ZudacvX+uPh4tpvSj8vZ4TR7x1RxytXuZS/jLdy80SbM5cWrtuqpJ6XKrdJkGQX0aTPcmcuGJewrAFHw9kkzS2DYYcNpBESeKOnwLAHMUz834UV6PLdCDLHfFTkMzasLUJuPnmmFlweS4oqeKPg5d4ZxbNn6U7V5mRidu5CG8K8j7HkoerJz8WnWgTBUo+LMls9nBmEg5KmAdk2cmcDcDDZRb7tCAbVJKL3FJWE/tFa3VLakdn+NYdLkmgdLnfv5jDOiuIacVC9/cLTwjRp/0Jxr9PGCbi8wOWecBYDaUta+kxpCKrW1gONmEoBJYwKPTNQQ+hN4d55EPHp5ZpAAmzTN2nZ+T/FTY3u0ph97CzsnmJtTh4hIgeBeipfuJN57GbN4DcRuL7S722PbaLblOtQ1LrZe5K76iUP0VIRJlasX18lrv44lllluHXpJ3/XPAaqFjGvh1anQm9ShNsgC5era/WWHAQcukIUW77v/LHoClkZraRrgCVBcEZKlG/y0DMa7n1Ao9qtrezw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?R8JqGLzSbYRdQhUyqeKN0ZM62v0JJ4fopZbg4Qy0o+H5GNmUEuAfohvNr6bH?=
 =?us-ascii?Q?28e/eMPuW33/ZdaBNQ3aNwneIgRhyolq82an9MM6/b6wsbruiROymrL8WfwI?=
 =?us-ascii?Q?KjYI+oL+pxmlkmHxlDHNCTMT0pDBQ037Js7IWGarKBry4aeTji9WaPgAqFBQ?=
 =?us-ascii?Q?GYQSqSOyTcYZZNucPk9UVHO52Il8IFvra7YFRcsJg6rhOaz8bdpz6qtZ9Enh?=
 =?us-ascii?Q?4s5fLh/D485eCl1b58eClqeCziUqwBf8eMJrqWu+rfZoUPJuCP846U/9vx8D?=
 =?us-ascii?Q?WRC4g91AnAU2sUnpKp/ugeNVzsZwQyub4eRKABHs/sXoo91jfG9lndc6gsmz?=
 =?us-ascii?Q?HSqLmc6C2aeZ+j2aO/cptnv3etIAuX+rFM4vvxFffgxKYocHjMmjNDk434H6?=
 =?us-ascii?Q?HKyDEPeF7bm8bQJuNMA6EF7HP+RERrj7connNN1MJFVHET2aQn/ZLYhUruMK?=
 =?us-ascii?Q?plX9+jEYkPBIYuozXZDVMqPN5eFNZCFsF09QHEyY9XIJe/EWYKK1hDCxO93N?=
 =?us-ascii?Q?rVQFFGDZiEHnClev7Q8omLPKqo+VPm6Jiurci2u5VrKXu6WsY2yncazg3nt7?=
 =?us-ascii?Q?jXfbGibXYf2KOwpAf/sOrxJgqHu0fegAxTnDm1/Vr2eRFM6Wk2M81/bMpepV?=
 =?us-ascii?Q?ksopWCz8s6pQVZq4JGq0nvCdaDRyZfQmKdxgNT6wh0Vd0Bdracz3fTdQejIY?=
 =?us-ascii?Q?3XRMqTmyE+OtgONzP/ZdK2tDMLFdgz8NPXmLiDpZTZbwHNu6iXorIlb4NloO?=
 =?us-ascii?Q?iTyUinnVqEzFlYwdoZrNSo7LYcqAHahvktk69Yg5sZsmbDS9ah3hYiL9e2wf?=
 =?us-ascii?Q?ZIHW1WGbeDW8IrEZT7gEXhdU9dVUBa0OrgaKAM9KWb/HwmpFVSFRinS16ZuE?=
 =?us-ascii?Q?F5KOpKAt49IiY2TO7pkf4wzaywgnrvHv5yebFTknzPDI07lhsXZ+KuCuBoN5?=
 =?us-ascii?Q?bXJ9lJyvZDcEGugccpPdyKXDQ+sVD6Tdtr9mLdfnTMksx1bfqzaDP1dE+aBJ?=
 =?us-ascii?Q?NCRflxhJ6sOpAHlygVbRUb0Io3/Mn7WE7hLbk4qRQFgZbcmH8p7CL6lX7Gkq?=
 =?us-ascii?Q?JwNQZqqluIl6Yp6rw4ebcuRu5XbmqaD/m+B/YVQaVEyBpOKnCyZnZY/b3+hz?=
 =?us-ascii?Q?zjZ6pszwpOxddJY2N2bCGMvBCi39n6gyTJJdLxlqLvW/btwOYuh5d4CUXqU0?=
 =?us-ascii?Q?NmV4GGlLgpnBsKEZlxzFVabnoi4geLXkAZGcU0aMBf2aMtkSn0MXzI9oeXcE?=
 =?us-ascii?Q?8NHSup8kefx5BVY2mZIPYhcVAqegS2OqB6+G2TAd84y3IBRHhOBityhu70vs?=
 =?us-ascii?Q?QpRJbiAlgWdHItLn2mx56PXtZBiP/BtKLCMHiLSrqtK/pbr5OJwdG3IOVYHn?=
 =?us-ascii?Q?n1iDstz3Z5LO0k1tMBIg+Nib71fwPv+p9UnSJ1QwtI+u5BifI8wRncMaeuU9?=
 =?us-ascii?Q?rSgLKZ9xHH/KYhvWED4Y/P0fBK3mEL1UQeQkpT7j9gXmLdKf6xKZA5yDlfrq?=
 =?us-ascii?Q?3SFPbU2rayhSR49gqLonyfSqhHYkyUVy/vPiLRCX/jd4XxVizy3nRbKcBDcg?=
 =?us-ascii?Q?bl8LcxSnpZXqIeP3I2fYqInzdq2v+HHaOvz1iOM6KbJB7xW91t05hjbun+OH?=
 =?us-ascii?Q?Yfag8Y9ScfVDiRW7HVs+zGtOwvhdv/QDSS76IZ6myFv7ax3VTfO2L2z97pCK?=
 =?us-ascii?Q?Jj7c8vM9FKod43DXtQunhbMLoaoUSFwPbOzdWGAViv5rYWE59ySb8hs0oRO9?=
 =?us-ascii?Q?s8EmDzhdAg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Nxgr4VcylsPwPDl0HbO9h9ZfnJRvyIy7DoaDDLcHnnktHMncgp4baT3IN49ODWmvS3JtU2SIKL6tM8TklCa99/0mOLuAvufYBP/vzIaTt4cATyAjugPLTKzIzuIbQjcnBbgmY5ArdjyRUDiZSlwKlYnQ5y14Tq/KxNP7TczhGeGhKtF2+0PnmRwa5lajIWU3wmlEt+o8uD2x3CjVtF+OPKvH813UqIY8hqmjst3WVy9IrYn+vQDUA7fTVCBR9gbbOMeJ+0FnPQEmpouzeSWjXFZzB5v27XhekSObvJutloSt0C7Jp6v+WzEkAB39UVqMae1vE8xmnw2SLuH5i0zQqA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c3b02ea3-d894-404a-d86a-08df5b8716a5
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:13:07.1315 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tb9GBRkHzTX4sGJYZgHAosuZlwHSLMlMV0OFy3bGx7TOEpa1cibm+GDgBJlnR4jCFRIWYTT8YVY1Nx5nFG4QyQ==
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

