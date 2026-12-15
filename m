Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCA3606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a4EMwaWI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3528410F467;
	Tue, 15 Dec 2026 03:36:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D107810F1BC
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305772; x=1828841772;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=J19wUa1xb/8RVrXLpa1UWqDtxiUhrtxozlKF49z4PcQ=;
 b=a4EMwaWI7B8Nre7lPHxAwy3MQ0p+MAEx9hxKMwV0RMRCET5xUPFoyMU4
 31IOQRD3hEJ5fVMGKgBXjjsmf3Hrwh9hv9cNj8OO0tARq/3oBEor2kcn5
 e9BCIpWmwvyXcXCh2X36g8107q5MDjDg1c5XtqAJYTxOM5/bmUhst2+FQ
 KfQdoTFrcck0GIO17WUK6cMgi3HfHEHUJTYTaWeQNBQfyNs5b100G9+vJ
 whNZaD2NUtLSIttEWnCHjIGYoNrjqk/pdZQqfGh118RCtPKcoUPSaI5Vu
 Jmnv5Bh64J+FYMOMwt8ai7EkPsWynRT2YvuvYWkUi0ATb3rtD2GUItmKv Q==;
X-CSE-ConnectionGUID: O5Nla0WjSpeU4W7ygqzvPQ==
X-CSE-MsgGUID: MAxucbk7Se+GMoB4wvn3Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6333771"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6333771"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:12 -0800
X-CSE-ConnectionGUID: w9QmP+FuT7qY4uAabvmWQA==
X-CSE-MsgGUID: GWoEEjOWSJqhd2uiTGshdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16776919"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:36:11 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.32) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oc2GsE/ttjTi8QOF5GXEvPEVnplIFTWZOOkNTyseQT+r0NmceLvjFLnpV7bY8mKEkzACY32kRZZkfWjHqEfL9pzNoJLy/AkROPO9kKz7K47/a8420ZfhEDiJUldCk/BIeZVPmLIi53LZNA+I5TIYRXPcCOJuT+P+3NEFS/R75mWD5+craxM7VRr7aZwreCsU9aprXHqPkAd5H29K+bDTOkszv3TszLJKk29mnInxF4j7l5lBdGaGU32PSJq27I+bSCoHZXu6p2jSPIcCmIqUgI9Y6DTQIQV5T3dlubRbTFyGRrZ/V5Iytg3B1HEw5BJJAwvs4nhUcF3rAS8C8h97pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J19wUa1xb/8RVrXLpa1UWqDtxiUhrtxozlKF49z4PcQ=;
 b=pr5gV2U6+pj4P6RfqeE+2li8DJ2UJIZSQXb9vIPTsZ3fIKZQ19y6qEDJSbcKfUwYf5ye442DbVZMFefvAuXTk35PfIIi+FzM0juFv+r4kxx1N43aSEo40ntMz+AlA81mFrxuGmdRHqWhkMHP0BJhgORPwLovIDaV+wO0UILa0Pj2hN6w/oXiXDoVxWtFVNeimpXIWvPZiEug4oNXBxT/s4UI5ZF26NIFmSyYT6ZiJtZdcK8dF7qZCCKsXThuPJ6Uh+j9GweoncEliZcI07fgXTpsorifuf9PGGopz2o8en6luNADt+AlO3teg649hGGOAplh29fMDh8aMxWJadgP5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:36:08 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:36:08 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 12/14] drm/xe/vsec: Remove xe_pmt_read()
Date: Mon, 14 Dec 2026 22:35:45 -0500
Message-ID: <20261215033532.2970763-28-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR13CA0014.namprd13.prod.outlook.com
 (2603:10b6:a03:180::19) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 495df8ad-0679-4d71-83bb-08df5a5c8e41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|11063799006;
X-Microsoft-Antispam-Message-Info: PO04RdCIwI+Wk+DXsgU2jFlBZPYdovSWp1nCuw9y+EkM9r8y5HlxZf4EaPFH4i7ziTe4RQXU/qd/FDPrL2z0aKliUPnM0HxYX/QRO/0QLxrYEgiexPuSomIGh8YOf88fzJr7zm7kqnS0cHDzcJ/r3RgBDkGLCn5tEyeWxGBc0kEuUBF1a8cbzFtcQ/rsphBGmL397lNNYTaQ8yBCtlmZWfN8A1TNK5mGZmYr1XsoZRQZXKqq2OEBA3vzT5di9ptPVzLomWPW/jFRioL3Y7tQ/LKNUuPxlMr+Z9LKbrwI2aNo87SXfsM/zwQyB1PQLmhZwW50P4qC9nbQPZIAVYDyhjaKSMX0nX8vAHgOn8G4ko+xuOSnR3vIxNPbp37ZJEylJdHvM8ERBo0iS1/GgeIhFc7r35wM2mmpDG4yezCxMHolEZwBasn3J2JPUyWsLlxalGJICFSMzrRFzxuPSJtUELufoKA82aQqpNbuiJ+Ed2+Rcld9Wi3t3OoyXhMFpfqGmC+TKJtGu9BgzLfEu/7DrKiQ0KqIxRbNXAGH8q0xhKZ9aUR87+9+Lwiv5Lchirx3MCoBgQUBy6+j7UXVFdJViUJz7nkyzt6rKaAZEIVSiTUVORbo/s84e6KUFclf74WLXbDBc2YzlhbgsQqFh02+VQB4EUCRVLF+gRb9gp9IFqk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3v7HV/Yp4f8v1UtCf4lNvIQYq1u25AN4Nq6cumcbvHXoV5eUjzs+Ru8wWFYB?=
 =?us-ascii?Q?c062To/e88NVNy+Ww9XWAjLj6+XiKCV7IRrXCzmPNV0kHB+8gMlnM+InY6Ft?=
 =?us-ascii?Q?4lXVgBaX2IfslQs+RcumMn8BD22vjSRWbAuxFG3+PDakihxGMMG1L3puZYqy?=
 =?us-ascii?Q?WRkzoU6nLAjbT6K+dc5LHnlJK4F65zECnkmarJS8rA9CRwRNwRlrbyskIuvO?=
 =?us-ascii?Q?Yr7bVwyZO1JICGR67PvT8GbJIxGqjs9/wbFNoti1ACMDB2kmSypXP4Tfdx95?=
 =?us-ascii?Q?mK31SXHBQxPKD40Boe3bOcHoZstG2F/jKpZ+oKVnMdflzefZh8IfIlkD/gDI?=
 =?us-ascii?Q?ih4J93yqGrH6bhcIzZit3RMnmzILodkb9hsicU60sch7ZMB1n+2xONOYDINT?=
 =?us-ascii?Q?+NbFrQDL93N8Uv5moSNxxtUIjlR2gcDN/DLG+MwvEUqL++P1GN3Oouecu/rO?=
 =?us-ascii?Q?V/0AuAPyNRF2J74RdIZTU3aPW6PLUrUqw2qiPo7dFtWjPzmaL+854ZFr5opf?=
 =?us-ascii?Q?Gc8pEIc1EzE4d0uUMhXLTudojmjDX2khrePa6htzNyZqRQkIUm9q29oeTK06?=
 =?us-ascii?Q?JYb0ZXXejxBv6Hqn7cVtU2yq3S13s7cGiqcefkGEBbAfR43Xk0LDUt9L4OCA?=
 =?us-ascii?Q?9cMPSn0vtwDDF8gRaMHyQapel9vhi2bigjCpXt5eVVb0L9vmvQwEBLEty2YQ?=
 =?us-ascii?Q?RpdHLUy4ZNOLQX67/tHtUDPVJAx8JI0nq7zCcTBXyEFN1DmkZEZU+WH93EQs?=
 =?us-ascii?Q?tpEq6yG/s15K1fZ12KsGbnWztc4hTx66fU/XUnPmBxpGQyoLRKXUT3Pqxruw?=
 =?us-ascii?Q?NRcUtgaeNIUiGZvyZl7rO8cNLqcEicPdWuJEBQ09fjESotBLVTd7+5YLANUX?=
 =?us-ascii?Q?hHXkYz/LqsMJk81XsZjRkz/crhAZNh4MoqOxA4HykTQAQrSAVv+t5ZMYRn3b?=
 =?us-ascii?Q?DMOza3mWhEve71sLis3n/6dCza+n4rovPcpgEzKI1KXgGRVW3mnLe6/8X3Am?=
 =?us-ascii?Q?qBSeU6RZD1w4MjTI00/V6iOvVPZPiSy2DxwXsEHtBnkmkRlEo4ICHbM65/gb?=
 =?us-ascii?Q?qLRMw/CTcNCY+IFto2jRVSvXcQRxlkmYT9RxaK/yfBh1IWj3OrdsDFAlBwQH?=
 =?us-ascii?Q?jpx+i+7q/xH2EDP2goqU6eULZsVdFL69LOm1JAsaInSEmXjbvZFyavIbaYvR?=
 =?us-ascii?Q?y2zx+klg+ySUR5Jpr4jAQiemTho6PrAlKD1MBuo8Yuo8V32xUuQK3JIBpDBD?=
 =?us-ascii?Q?D241lDrPiMSBrzTf73xSUUJTLxlyCvQ30HUKE3MsvFKzX13bJmHM2ZqSziFP?=
 =?us-ascii?Q?Oi+9q4iNGw/Vnox+YVrNQbcJ6Ua1/S3J5sx/7DToL0skQU4CPr5KMX366mX+?=
 =?us-ascii?Q?bljlWcNT7LykNWmyWPwMhQoKCkSa9H8GGX0MyFnq69cohBs817UHQR+VA/Y7?=
 =?us-ascii?Q?1YsR8T1fnoAsrt98eNJJLOd+gHpCyNWHlHCAKLEKBagEk5Tb+jgsy1oLd6p0?=
 =?us-ascii?Q?SFtNVYDf0kCEOKjcnanRuhDILznbtjG595HweUZWFwc7SzeyH2+pKM6qDD/D?=
 =?us-ascii?Q?ViQLDytMGKEFmqhBONQ+Ovh5LEtH259C/jrP2SfepOqkSaePJ6ZibbiP1WMl?=
 =?us-ascii?Q?EsrfYTuogyq6O2XC0sI2bg+CsRPupFiJdP/nxM/XZpX+mbOHSgqopCGUcY2b?=
 =?us-ascii?Q?yfvWEKpH0NWdQhKhXFHbIkz3A9mlpLnuWft93Ak2XxJTP9serQLwStHMtqKw?=
 =?us-ascii?Q?Ze1PsqaFbg=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZHsjyB6CR9tOB2edgOuM/bQ/4fPWZfYbgAhnOlHyDJaFBTfaa7p8VbQ30HLPrv0KBlsPGMS7yU5DFHo+9sMmgrb+xE0T9sLlEuJWu/7rq08qd/JpMCnYPhBJJoZn9GwF3lFHNhnBsXreWmzyduAawrRuu0W5e1Da0MIw4ptlSjB+/p/ptnrv3oBTK9PBdPcm31vntPVYl54VPOfNkiAOMjkj/dwbhpYjGtmzljY0GP68F93OmRwWjkKYnmhHbfv3LpmFqg9taTOW/p2IMaNuPPolTH+j8WndNZQvT1EgebLXk2v6Y4nFGnLsZG5YMuDOY4r8dIM0eUAkaFlOxMol+Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 495df8ad-0679-4d71-83bb-08df5a5c8e41
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:36:08.2648 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7fnThlUxpBpL7eIsf32SWoWNWWy8XSUOE4Of7arTmGlLY3wuYkgX3P99p67DNZHSODTkOO7ZH2V7FwS+PWEenA==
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

xe_pmt_read_sample() reads the samples with the GUID it already found, so
xe_pmt_read() has no user left. Remove it.

v3 (Rodrigo+LLM):
 - Remove xe_pmt_read() instead of making it static, since
   xe_pmt_read_sample() does not use it anymore (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 34 ----------------------------------
 drivers/gpu/drm/xe/xe_vsec.h |  1 -
 2 files changed, 35 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 3fb7eb51458d..30d0600d118f 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -752,40 +752,6 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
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
index a99e62d7c5a1..ed280d22fd50 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -82,7 +82,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

