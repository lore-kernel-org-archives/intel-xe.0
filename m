Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2603606A324
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G76OCo+5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74FEF112A0F;
	Wed, 16 Dec 2026 15:13:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 247E7112A0A
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797434002; x=1828970002;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=8ca+lnOKE8qz27Mrtwi9RkbgQ1cOM/CY8534SkXaJB0=;
 b=G76OCo+5L/x8GlTxEv5Iy762E+80PiX7GfMHpR0V6T7aKmFFBzvDxxZh
 VVA9W/QPPjpO8C9eRPfSFrwy1BJxC0HtUVnA+NDO7+B2JKQWOEb2WdZA9
 oWoUtUMTJDQ77NQiPYOpzNCtx1ypz1Ih7z70VYFp/6zAdHoVlz/Sr5ezr
 Okr0a5Hujas5QCqscNU8QSBBgo6tpNzzDShZ9UNuD7p/Prs88epKM5IGD
 KIjZHwI719bZKMfrFjxmg/tqsv5CLTiAaSjYXNNXaqF9mnopw1cWIn0HE
 9EE1+yd7eBtK1a9DYzHo/jPjQDU69KsDN/AG1+m51pphPaKeibV8cgGRJ w==;
X-CSE-ConnectionGUID: KZYz+bYSQLSXO95HsVbkEw==
X-CSE-MsgGUID: /y3sS7QHSKqajbKb5axFsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6547334"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6547334"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:21 -0800
X-CSE-ConnectionGUID: Ow+O0ZxBSJu+W/hxGZuK5w==
X-CSE-MsgGUID: qu9x9+jbQouSTyZI6QScqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19357981"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:21 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:20 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:20 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=odmbfh6vLkikK/W6EFayCtlUfR3ZMS1s/sRCvDAX295gDh7lEizGv5BPIDzLNQ86EuchhJRHEDuFE2cRwVEHkvHwtIMPYMdA66upz503Ew1eiw3NBH8Bf1+MnGMoSqmASrrmCk2lKFPcv5fK+NhSowOup6SNoTewlADlrBzho37yp6roSqqrokwasd+wArqWKsINZC7vlJLVk23NCvdllHNPyIp9m3sNJpTEtn+HINwYTl0HcMT3WfymfY5r0tfVgBdCLy69wahGS47NBi8+UowOgVdKWrqx7IfNC08ZZQt3TWjnSvVkaYRGrkYryQ5tdDEO2TesmO7CUmS1iUcUqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ca+lnOKE8qz27Mrtwi9RkbgQ1cOM/CY8534SkXaJB0=;
 b=qGW1SwXO/jIN/Z3WQxEP9gUJFacAlM8+D8mFPpunefjRZHONcrzG1rRtYMhDRmQIxmIz/g3RQLXdBUTvF4I9Ev76eBVRDq/IyrTSR6ygjip1K9TOWdqI5ubiBoIM+ovtaavAXZU5YZQ6DfSZb+VCjgTofs3WkeAecXdkhSHTrjvQCDAPZyStLvz3YgMAmvm+JnujyF0oIEuFihcYPX3iq2VyDER6+XaTuB6gLDIPrfv/sn9dyBkTyXmDvRiPtGdPnGPdMcfdlYoFDuAVC9jJxtCXGLLbRm9V1CBdBToRxA0dn6kA75f6Vj68OaQZvRSgHNqKVlxKlFvAgJTtgi/FmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7645.namprd11.prod.outlook.com (2603:10b6:a03:4c6::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 15:13:13 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:13:12 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 14/14] drm/xe/debugfs: Only show the BMG G7 residency where
 the PMT telemetry has it
Date: Wed, 16 Dec 2026 10:12:35 -0500
Message-ID: <20261216151220.843098-30-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0173.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7645:EE_
X-MS-Office365-Filtering-Correlation-Id: d1251895-76b5-43aa-0aaa-08df5b8719fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|5023799004|56012099006|261009223027099003|6133799003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5AT0/j3uFh7odZeUh0Al7hXNYPsnmvpcRTB9Q4df/OR1KnE5sI8q+bFR68jH/xNnahNpqWJ19ENA9jC9seKOkZ2ewUkHckUeXJL8f9AXSg6NIxMLXwIGQ84ncv/sHJM9fMY8W2Fb1vdynUTsyMpejig+adL6iFrOP+IqIIS4MWSJW0vrXaclsSek5Lyw9xyDFQIuFIklymuz2gSzRJqK/5bMOZfqEV5YF3E7LcsGKAD+KY0aYV8UEXrnZxIGX41bymhG//lu44CxRHmynw4xVeVpQJDfEp/ZWV6h8GYj2CinCDzu2lBpSrIPi0NvlukAfCGLzvJ6RfZT+cdgaAUGS9NOZa//m1iVCwRz4XlhwZa0m2kxnMNS6YZpLelw0rstdomPd7eeIbgmUbZ1RC8GvH44TyBg7U66tMYdR8OjKUkqSYAnSsse9tUffNWwPwHqeJzS6BSK492s1Z9OqGMh/MB3o+84/7LdulRhu/2NpDhVXvB4giMM761Jlp/G67IG73Owg2tZ1+fnBaPbMQBMEJXfBLvT8KaymUYUa0kmIQ8Ux4tWBqpj+LenWtyYDeGGD15oZY152YrXcDYSM5wD3ja2gQBakcD1n8QVMa+/2W3KM01n/Ptdbi+VKAodFRUUd9dmPFXgI27/i2jEK3b0nn1DDy4PnIg87JV0n0gCJF4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(5023799004)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lWrRh+sQnrJQSMHA13CffSB2fYRhS+GBO4kd4bjbsTtYePCOXkdLuBnW4uLl?=
 =?us-ascii?Q?DR48jnhyecaGfIENISZZB6P3X9GETA9/mroHnlvO/suNhpi72t7Jy6PWvq3X?=
 =?us-ascii?Q?9eLqvTI7LSK2zvebrQK9G5/uIhM/qnSjXEBxk7IRoicnDG7aJX7LjqqCDAXK?=
 =?us-ascii?Q?22MtMAK5z0UUP1GDZg1UlBekr5Ponqb2bNpMTEKlGfLiHtP8xCtZzU3qd2kw?=
 =?us-ascii?Q?AaDQoUqzCOyHCMIWJPUNpu7CA61dHMG/lVxBkIsoJvT1ruK3DBsaMtRXfgN3?=
 =?us-ascii?Q?eTGyrM0vDJfVcn7q3M3qEAy1Xay/iTe0Q+VhMcFF9WcaBgb1+u036dO1uGDR?=
 =?us-ascii?Q?BwyV47K7HhCbGsOIbFXLF/XQwsF5hfch30lonR7SHjhALCSE69fIc/HtAX3m?=
 =?us-ascii?Q?a2TbGDXO42x8f9S6/UJrz0CW9W4L5heQJ75WRag6XT98pGaonWEAAx6oIlkM?=
 =?us-ascii?Q?5mDbFdE4Z7wQRfqWj2kWF9dgqQ3VGKJlbGfpdUrTfeaTScdgC23tG1ec0Y6D?=
 =?us-ascii?Q?GRquqJw1Bm7MvGismuDnhYJdZFLF2DIzdCG6rjIISbctvMOof41t21yrpyaO?=
 =?us-ascii?Q?Wnfqz/Pte2fGTnTLQFmmb1hopjNqR+0wHi2IpBRwoKb3Dtx7pvZhdegumcfP?=
 =?us-ascii?Q?Im2HxVTf20FuOm8a0oLmobB1aqhP78EdYzwICfTnwzyA3dxiWG0+d3qPSZ3x?=
 =?us-ascii?Q?tk0ccPcx4ITFjX7/86APKhi/qEMnY+D8yKItqzsg0FOp0PizUC4qdIW/zoNk?=
 =?us-ascii?Q?lYP3/n1/lFqy7xjtwm5P9WrRWbKhss5xK8db6IaasONsS1REdAaE5iI909Uj?=
 =?us-ascii?Q?wusfHB5J3qVmE5I5MVza7X98S0EVPitspFlQ88Xu2Cz1kiUPShIWiRXFyznT?=
 =?us-ascii?Q?N5RyJKKdXjlaHz2qVnnTio68p9YU27V41Pmyb9x00z2nLMFWTtb3N+c0lp/2?=
 =?us-ascii?Q?M10W/xXxgUpWp+DXb+RkB5fhLO/eeY+gJRNmuS2GrTts6pfauq+I40x2dmU7?=
 =?us-ascii?Q?6v0lg6QyHXq1CiLyYYMrf8nCm/FpoDC8ydT6FC2NTaOi7ALQscve52EweAVU?=
 =?us-ascii?Q?dBk3hw3SUZGifeB7YCrnGrgbqH9xiU8o9KAvIKVuVy7//Jkv71QqsxrkfudN?=
 =?us-ascii?Q?5FIEzShMv3cmxKNTLFpfYPePDuq4KYwq+JjNUm9b/jiHZldSQlkKCL5fTsAX?=
 =?us-ascii?Q?7QwdJxykfbpZChSwa4jjkOTh7MiwcddG8XuuPj05tV2N+8qWEDNbfWhAdOqb?=
 =?us-ascii?Q?mY/pZQBxSUq+dS6ZAKLdd4b0ptXQXFOmnpMx2cRXohRT7X7zjMqWAb5VFKHl?=
 =?us-ascii?Q?+r9LGLVSNlhh8lYyUL8x0pbTlNwy/qqwA+pAiplP6RFqr9yFxQJ/8aty2Ort?=
 =?us-ascii?Q?viSZ1BtOZaBQ/eQwniQvlnuPhSwaJtWpeh1My6t1MvHBck2A0kVIo3IUymEL?=
 =?us-ascii?Q?VGK1azGw+pjBbHQdnnVntL29c3SQrlKS7VBunnPdYn++jja33bD2SIuUdlGn?=
 =?us-ascii?Q?T6LERPm6UGZGbP8aoHWKs9vak7i6gbi6pyZb6pEbAXGKpbY0uEYpBZH54DdC?=
 =?us-ascii?Q?RC9T99CgoQzJPTRReNroTSOY2xn/7cL+YLcZjz3l9WyXTPDmcazCkt54DCBy?=
 =?us-ascii?Q?42mmvQyBcuo3uj3Pda1D0gZTdfORi9LIOYWqR5wVgzPfv74paHiIYESyJX2y?=
 =?us-ascii?Q?mkYnbSLi/HQYSokiMQCbpET6Wdck5lOImf5Rv/yeq/ui20IHGe5QhllLWL/H?=
 =?us-ascii?Q?mspK0xlJyA=3D=3D?=
X-Exchange-RoutingPolicyChecked: XbkCqWWTagszI3hhATVin+FvB/YpagJ1t5jLruS2vGqCAKWguE1FHxM/Lpyety8+Ej5icH92F753ns+co2qWqyGuGDdKQ9tznmXIVJsPwFoCZi3AQX712IAsZVzOTWGKEnoaZyh5VSMFhiXw3i7YhLrxH/UYrKIMuW0+VcZ6rnNnBFOD+QOmwEiUgSxxMoFyrpDoUN7meTkRze/3WEuzUKGeksGdiCaCSXBC+xoOxw7/fpDNim4x/Y3CA6zMkHL8uCTWdV3A4Zn1oIPS66LseeOaIwJNdaduWQsvsYzaig5hpAScWlZblt2p+opIKL72v9Xhc0KI95EiEH1lZXBcTw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d1251895-76b5-43aa-0aaa-08df5b8719fb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:13:12.6752 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Sh8XsZ29MRcMf2mzOj9WldjR2U/64BZ23GUA6Wezk/r7OmPNZXcMwOQDwEtMq/fpurVTbUeu9xRfq8VqgkICw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7645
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

The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
read, the PMT telemetry has ADM_C6_RESIDENCY instead.

Leave the G7 residency out of the definition of the first two, and leave
out of the residencies in debugfs the ones the telemetry of the device
does not have.

Behavior change: on BMG with the first or second PUNIT telemetry,
dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
ADM C6 residency. Nothing changes with the third one.

v2 (Rodrigo+LLM):
 - Log at debug level the residencies the telemetry does not have
   (Karthik).

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residency counter through debugfs")
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
 drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index c51b21a0d599..036f7ad20183 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -155,6 +155,10 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
 	int ret;
 
 	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret == -ENOENT) {
+		drm_dbg(&xe->drm, "%s residency is not in the PMT telemetry of the device\n", name);
+		return;
+	}
 	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 81fd43d499d3..80f86fe0611f 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -826,8 +826,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
@@ -847,8 +845,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
-- 
2.56.0

