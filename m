Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F8D606A339
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I5T1gGmM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BE97112B94;
	Thu,  3 Dec 2026 20:11:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35C83112BA6
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328666; x=1827864666;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=TaO/kxRhMRl4mjpKqMbU/oDLooLfSY9hXiOevw+u0FQ=;
 b=I5T1gGmMjk8XxKbxmud/r7DCq8pLALPtSFB7ardv4stoHwZIhgzZqdzI
 iP0yffDi9ynLYloKyY9Z3FsvOZWOsHbiR3aYRcoMvDv9vZtgSx10TCXxf
 r+dbcur1quaou3nVz4zXt1I0uP/q71zSR609BjEXiXUPboixFCAs7aZi5
 m6twtki7sBvk4hayh9N1sxvE1Pw1YPBuyktBNS5YFO5EJSPN5HBAAwXvJ
 C+obQx2fEN9yya0VstoVD8nbEn+KGu0xivb9u2mlq+KK1MdzYZ114bhoC
 gls/3MfXxmSFntKpB/5NkXy9T4QB87gYR1JXtJTPgZWOd896rLrfYi9dp A==;
X-CSE-ConnectionGUID: XLpDs4TQS72IC0AQt0AMTQ==
X-CSE-MsgGUID: TeNcmm6EQoWjgpQEXD0D7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5407348"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5407348"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:11:06 -0800
X-CSE-ConnectionGUID: jFYNeE2sTLakN6OSM86slQ==
X-CSE-MsgGUID: avBw1glSRfmsDy+y7MhEfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13724578"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:11:06 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:11:05 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:11:05 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.14) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:11:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RMjx0TBcfkI6UiZ8e1ZdbnPvefOoGRhZYPTFjNzzqgfGHNF4Y1wg298ekMTeknbyu+8sUt/3SQrB/DAvOn1lj3ts+j4ZniLBHMIzdEQ439tTmJW9/C0QiLkp7b4rjgHFkoTYN0ID5NTfktqWgVYKIS0tZ/OQQbTC384j08VSh8k7GCd41uDjJA4JFVMVEVeZM9tgsfJOG9wYIGN8sCCKvdSiltpThHrNJLjQV4bU2oQ8520qUkkoJEY3ZHAJgdFRNtuJCeT97d3PRJ7zxo5obbJ3chDUHw+xJn6lLjs3XO6hT4YqkfXXwN8zSbZOnrBxXIth7Mv4lnmuEf65gmcULw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TaO/kxRhMRl4mjpKqMbU/oDLooLfSY9hXiOevw+u0FQ=;
 b=I8+yD6DJCf7txSCMwDIIJeotNK7PYQ8tqjdfBgmwfJiqlW4h/fsV7K2HiMoAEz0wS/3JLj7XiqC3TfRFGmh6nxs+JmaBANYCIlUuFkBGK5A52NIl7FZJmNQxVCXEh8EpraSWTKl4nUYkyCKIP/ekD7Y/9D91cqsHMTUv/HRRgUC5l9cB+U+8H27+LiWfiddhRWMKVG4pH+eFPFjvfjVbMB+CyXVLSJZ+CHWSsGF5FGfWmDhmexfeXw7bclmh9utdE4ZAzqLzOxu+ioKcDvx7Fsl1sar6w9tjB8uTvevdr56lsc8OUcvWfnyIiQ6F1IembbL6U67+Mlr6rWs4LiU2dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:56 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:54 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 15/15] drm/xe/debugfs: Read the CRI residencies at their
 offsets
Date: Thu,  3 Dec 2026 15:10:19 -0500
Message-ID: <20261203201003.2301159-32-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR20CA0018.namprd20.prod.outlook.com
 (2603:10b6:510:23c::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fb27193-f080-4f2d-cfea-08df517988de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|10067099003|56012099006|11063799006|261026121527099003|261021121427099003|261009223027099003|5023799004|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: Z2belNbB2aTI0FB0RQNhBBbY3C1GSm+zUewe+Jd8pXdq+OquEwD4YjkWhqS++j/6ZwBRUujhQiEbtuRFFVX7GldNoo4Mn98kH+rEQD0aVRi35XYkJzgIkitsAsGF/Qcj9MXgR4+/79YwBuw6ECN3Pm+l4c06x8GZLv2hBpEbzxfu9xzjNtaCUqf2u1xZxQL4iO2AbRRSP07qxs7t/4NJGx65Ds95Ihn5u1YdnEY4021mFRqewdtpMGkU9aYELYlQday3A1jmU6xq9NS1+4HLwm383ezfM5MLK4MMDrlgCeM2PZuSYbX0/6JJfynL0p1r6Eqq0eYC6MevEPbNT9umiNz88tseHztHLkARgl02mepgblC39NEFnMpnx1alk3Fm1wbyuK2SKr64c14QNMii5vek3WoBLVtv2rF3i67C15ized6dGuB4I90+1afooUpDG/1BLscDG4XA2nvkfWc9dxtuuHs7azxkUhlSFP3FhSG3VbWHYmBfz7t2lFY1w+zHBIdnpUTjiuCI65pAxZBXppZANR5ymgoSv01TnMOd5xKLSyYKESuLVpmoQS2A0KKahj9en0iFAZIZFmZl4M1rUL3oUwhdZJMkld3E6tnYnvMMtWNAqq7NNdaJG2JtgaeE+u+v0WzSWwKk6xJdyvJ6h3/OAoYW1erm5MCwVeO2880=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261021121427099003)(261009223027099003)(5023799004)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CCJVOqQwPUloGdvMf6cdzTZMAl7MNWaqmEjpJT9GXZxYRVBfpt9pnk6sTVI+?=
 =?us-ascii?Q?ZRTPpe78Qn5N2KWg4KQ2vzL+dIzlsAJPW4glUtw/1cdxr/ADdqBrVYFhGq1z?=
 =?us-ascii?Q?xp1pxEV02nxc/jxlKJn+YqZhoUJX/0K7Yfg7CcCHk9/hAnd+83YpzAJgWXky?=
 =?us-ascii?Q?5ghJKiY9jGg2MpeBS3d0Luu10CNjvhVsLGJPLQm2Jdwsz8ZWxuEL81SSRjqo?=
 =?us-ascii?Q?c94lJtw8PGv6YAcjDhz+DDf/vH/s68mXI4PZ9xuhwPufN3Wq8mtVsQVFFFQA?=
 =?us-ascii?Q?VLLLhfRppNASSIxrooE5hP0ukAyo07W7ZTnnjp3EielcYwUm+XdsNuv1evd6?=
 =?us-ascii?Q?LntylYMrbGxJ6+NhB03FFclYy9fFFvZHfoyimCIUZ1PiLWdCob3sbWZPfIE3?=
 =?us-ascii?Q?KyDr68HU/4eynnWP45Fm2pEhkUDBGIMTYepI6D/BwFq1EGNIsDVMKLBi3X6H?=
 =?us-ascii?Q?PeeZHR4Rg47OjQUcyt/z5zsFKEbKGqhSNF5H2GFXfjiND2T3zDjkk1C/kDl0?=
 =?us-ascii?Q?YKnh5mViu9owd4yfRE4hdAq53rrvhzBqPLCSEwUDexChIbKCXamrRe0LkjL4?=
 =?us-ascii?Q?fe6A1wZnGuQxTcRYVlQwlBfNxYe01eumRrzRhQt2e2xBIzliSGKhmjWCczi7?=
 =?us-ascii?Q?2YZKrZoaxwZTAp3i+w/2H9B8flvi8OXVLJW/M0WtU/3+mZgwHQWneWxFkOdO?=
 =?us-ascii?Q?CiDFE64uEIBYNg+URO8YX/1Zk/QAu8vROYw58N1dJIceeVT0XRsmH9BCDilQ?=
 =?us-ascii?Q?JD80Zeb4+F4j7VardJyRA6ImOrJkeknI7GRkBcQSC5q2IipZpZSbEHu1RsTw?=
 =?us-ascii?Q?1VJ6bRgS2EdfiIeE1UfQuhhXTS0QWn4ayLakA8ZAEq/j08ppOIU8gEKQWZIo?=
 =?us-ascii?Q?RzGnpxrOyjpuK7j05k7InyCSRdtppeW7c+Z48ZL8u2uiIpNtrgk8Gq262sdI?=
 =?us-ascii?Q?uv7wwfYQ0WMDJl+SoD87ZGpLyKgvyqE2y7w4St22a3T3R6apYK4ihpHpNHCR?=
 =?us-ascii?Q?+W48NqnXvi1D2mKx7sQUOYXsgkBQ/qn8Up3X6uPJYGh5kkGRPLs67XEXiOLn?=
 =?us-ascii?Q?P7mxNtCpgluY4N1siM8DY6mDbowSUWcNe9Kuf9Ny9ToIoh9TT26b6CHp2Ic8?=
 =?us-ascii?Q?xQ0BbYPDAsJhT0wMVYVP+Sh6ANp/w0a/eQtoH+/cPH6IeEbsbYTgTdcrBCd3?=
 =?us-ascii?Q?7edRl6nbPtvGOrFpCtitfxqg3Z5IfLr/XSmpU2cdRzeaUWowT6YBgxl02p3p?=
 =?us-ascii?Q?zTC6IS9WR19zWT1GEx7rgs27Rb8ymFCfH/T85TuXwY5qpYOBDwDdTAEMd6lk?=
 =?us-ascii?Q?ehEe5Idf/S7pQd77c3WdQ9QZigLIgHCC9KCSDX7z6zvR5GMBBOgh9p6YfqDh?=
 =?us-ascii?Q?uBe7ePcTekEGhWgSXiwc5rwrIpSPh2+nkkrzUwFUYl1w8e2pILDHgrQ3nLrJ?=
 =?us-ascii?Q?YxqB1sMScJ0+Pf+tQPy2F7cufntuMQhzBLXN7PLUQFve9Nf+fxT9ZTehhG+A?=
 =?us-ascii?Q?daAH89VM6XkzgSTkaGO7/KcVfo4k226xa+LYJy54aqSlBbMI1Z71d3i41L8S?=
 =?us-ascii?Q?nqlRs9C7PXfI0BlQ6ybslIBlE0b5u0HGK/dbQOTaSz2X2U+lv30nScl85/qw?=
 =?us-ascii?Q?LQ4ddNrelziXidPZv3x7zN3nQzMpMeaI7KB6gcXQPzbdyHROvzLqtVcn06uj?=
 =?us-ascii?Q?KXloAEhjPlMAV+si4RQKW/Vzu5EO6DUQE3gtGbTzNsT9NNmNM/l3K8olkrCF?=
 =?us-ascii?Q?zOebXIA00g=3D=3D?=
X-Exchange-RoutingPolicyChecked: otOBWPWfU/5KGuzI1ZiOwPHtcP0A5d4/YzpeFoW4RQK0gSYGZ2LF+KNNol2ZB/g3o/YsIpGfeQ/9r9lD26yYOIl8HXfwYRjAdMHMVdIoGsj1dXOGXq1pMDuDvgopgat3tylQIfthOoTrXvUjqIOvCJ3jwoPZ4Y0em/oCZlEQPUNnrWXOr632E2/t3AkFYMEzm1er2KdZA3WVoUfk3coOuNoHrGRn4e7iGP1jV7x3oYYm5HKxvlhh/fCxT6FzJtCMb6l+tkbEuSFX1xm7G4pdsZil4OlTBMPgRKK3FItNQ6RK0qzjF0CbS2U5fGDBdHSel2eEIUbCS8ZVjI/FMUFqQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fb27193-f080-4f2d-cfea-08df517988de
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:54.4152 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ngSJhxox8zBwUQyOtlXA7eBkeKxcIA1VTmE6/37F5x6PGa0rWooT4i7Q5jUjhRTZv9uq9P3E3NThQlgEC7q1lQ==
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

The package and PCIe link residencies are read at the BMG offsets on CRI
too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
at other offsets, and most of the BMG ones are past its end.

Define the CRI residencies at their offsets in the CRI PUNIT telemetry.

Behavior change: on CRI, dgfx_pkg_residencies and
dgfx_pcie_link_residencies show the residencies, instead of what was read
at the BMG offsets. Nothing changes on BMG.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 485cdc625517..ad0e9d27c6b8 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -771,8 +771,7 @@ static int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 inst
  *
  *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
  *
- * A sample that a GUID does not have is left out, with size 0. A sample that
- * is read where the definition of a GUID has another one notes it.
+ * A sample that a GUID does not have is left out, with size 0.
  */
 struct xe_pmt_sample_def {
 	u16 sample_id;
@@ -850,16 +849,15 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
 	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
 	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
-	/* The BMG offsets, not the ones of this revision */
-	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
-	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
-	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
-	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
-	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
-	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
-	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
-	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(102, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(103, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(86, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(104, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(105, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(90, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),
 };
 
 static const struct {
-- 
2.56.0

