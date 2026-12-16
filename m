Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19ABA606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 16:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mUXU+6dx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC75B112ADE;
	Wed, 16 Dec 2026 16:44:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BE56112ADE
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 16:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797439456; x=1828975456;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=rZ9DdzzOva4KWGxhjwQjAqi031uhnycgSZJ1CBzqqOg=;
 b=mUXU+6dxyIFezLvLxoonZ+r12pwWBd+Fcy7t7n3/mVm0yr76agE9hWyp
 1e1mFqXnfjef/38qSXtlLrz/uq2hxrNc8xN2+A3tALCgaEaMWGf2r1eMh
 jB2tzZNCQ+C36D+CNp/AHce7hc0Nfos9A/rYU8YXLGoZnZosxMEZPaa9s
 mYw2w7Evz85HekmsKN4apt5BhhyXjXFfmKUp2Cq612tAGSIqfPY+uOm1d
 aNNtF60ZX/Q+IBXwZyuZAYJOjGp+GJ5Gx8YFyryEs98BX2OEHL0jJSyS9
 QQ1sZi7bRUWQKP6ZgC4kOe5kNpbB5G9zylJvg//hC2km9qUPG1zZo8l7N g==;
X-CSE-ConnectionGUID: idQJ99/HQla6Q0WpB/B3ug==
X-CSE-MsgGUID: +U/rayFJQF2SCsrcTcl6tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6556735"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6556735"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:44:16 -0800
X-CSE-ConnectionGUID: xydaFqDQSkmWKpn0jcKprQ==
X-CSE-MsgGUID: YUGiN3L0TBeC9BbN003FVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17479141"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:44:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:44:15 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 08:44:15 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.58) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:44:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=usdSpGUvyQEAtGwbzOsSlAQDI48Up6bAxU06QRhP6HAypeCnloh/ohRPLwnhs3eHqUQGTG0vCR7HSPnxrxXMmkvJJvzULUS4bHbhBfIfd5L9ZxJTgdYAdeGGJChuDjYmxqcMLyjwhhpOklJMf1O5YA5cpnrsxLsKnLmr99Fz0GrcxupyaAp8EfuM7T6ghEucVjaA1x4L7dPaW7lA0zzAVcK6KIsd/oYhNPyx4C+jwO+Gk1rnqZD9nyweKsfipKbVYJudqfKPHYM2aijkEuJeBAjqpU8YaRGI1NQr4EobonQE1EgIfWldcfiWmwAIp08CE1iN62quES0Qqa0aHxYMMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rZ9DdzzOva4KWGxhjwQjAqi031uhnycgSZJ1CBzqqOg=;
 b=ZLzuGlUJlCXlqegyQusznx6ZiKNORU7EC7cZ+U+K9xbTekIcorKkC1KJQk8+XhIEqsA3+SK7KmRZzj9RnTfrcDfAvy+P/xz9VmtQjlkez7yEFqKZWN96bmvT95tsYoIuytm+cx/xKHLJxaD13DiEGDht4f2Pr1gBElcGtGRHRAMfQ3oG1HSVjyzCG5/1x9Jhg6ddhNM+Umm5VMLlhHBc0G78o2E/cMikwihToRPPAnMX6T791Xw8beR1mSrUtPlCdS7fN3lXrCdbrKIo530RBs5Nn4Njd88BzoJystQ1s8ncDnq9i44u7/tCWMMz48BbOvlt0myf/Bi+r24lx6Gfbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM6PR11MB4754.namprd11.prod.outlook.com (2603:10b6:5:2ad::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Wed, 16 Dec 2026 16:44:06 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 16:44:06 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>, "Michael J. Ruhl"
 <michael.j.ruhl@intel.com>, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH] drm/xe/vsec: Do not wait again for an ocode firmware that
 failed to load
Date: Wed, 16 Dec 2026 11:43:49 -0500
Message-ID: <20261216164348.1120500-2-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P223CA0020.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::31) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM6PR11MB4754:EE_
X-MS-Office365-Filtering-Correlation-Id: 31832a2d-bfb7-413f-5e1d-08df5b93ccc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|18002099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: TczHVAZyJke+FGSDpsvUL4InDRuOgtCJb3VUM7Vz0ZaWPB3QPNaxngaEAOPfa9y4oM9EJi52TXxtAOTHkTf45f2eLap//qV1Mw2LaXKoRCZCdjaZdERYVxREOzjbW0v3A0UDkbRaXCQ7sbPiQeBrSV4uEMOWNIwx60ssxqrGV/4MPIjEy2n5L7rE2k1kkeS31F7tlke0AnHvTsx1f4sZFKuu1HAkZ/03R8zP+0I5ycisWWXLlEyNGnJTkMAAvR5LO8HFWtp5s6W6l1xWXKuhHY82RqTwkx8agmfm/lTsagjVcmj/3qGX3qaamjzAI6LNAcCYji1TycrujtLZl2FaFdcBN5yKpIVhBS2KULux/zCZt/5uCb8qY0br/gi6H7j+KaHPoq6k2Op9oTJKHNdSbBEsBCOZbio63oBd/4s9hdzCcYpkpROMOGeuMefApEt+a+K3UlXtFmJ9bbupobAEi7kEyYKuYBiCq2ccexL5sd+3obV9MxK2vTxDJZ3WgD51RxM51zVQXZBsnKO7jkNq2sOfVosrdJ4RkepEONBGCfwC6Bw2BC3vKodZpi04XobU+pFFd4J4KPIH0r6UumaendGrBeqMx6L11x86kp1ONp3ptbNHl7wseztkcbeD4mCKfc++U+XbyuDuuqeRD1i0mpCSk7JfwHIRYBbASqYJh5I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(18002099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fJkrHHf6ldtbIwwHEW6pTERjOGeNSulOSh+bxRg3cR6B6Nnz/mzEKscWfCuO?=
 =?us-ascii?Q?rKQXQRkcf+n3plZhq+65tajpkgSoq8FQjr2EQrtgaHwJHJwFwW/C7Z1QQAkd?=
 =?us-ascii?Q?eI8hlVZ/+exeQrhH+BBzyc2wen+17FCFLle2k43oU7y1cRKN+Lz7RN/oY9Gd?=
 =?us-ascii?Q?JLSqKyYD2jottU+vbG/nwoQUit/OI3S7Txuow/TFeEhz0g+FDn1mdsQGNH49?=
 =?us-ascii?Q?rpo671bBdmGaJCI+zuRM8PsEyaxQFN/wp5IXdoYfmzgn4aNZRC/7FCpdCEVS?=
 =?us-ascii?Q?gXkia7oucpTequ32II1f3MtmAJ1l1+prI6aiHaKQqvJNm7DfElNOHt5m+nUC?=
 =?us-ascii?Q?ENcuYQoYrgyOB1QqemNkgW5aduWrzTkol0Ov79zgu1tS1WuZoNmO7SStCG7P?=
 =?us-ascii?Q?t6kZIma3amAkL+tEfb30cw88VxKY9ecZVILJasG+ezrq/fstgIOBpu74LAO+?=
 =?us-ascii?Q?fbM4OGtqjUMvnBWwOt4mwEnf6ojUWghcPfAupyd3FYTchxRG89Cjdc73C/k8?=
 =?us-ascii?Q?7/z70Urgj27C+834dax44GtL+UdoM5AFSxU4PFXEP4IDR6BF9c5vt6lmSYOF?=
 =?us-ascii?Q?vQxnjzg7UNuWsnXeCd23uYXQrdudVB0e0wNteOUbXcDCPOoSyFrxgPpcByds?=
 =?us-ascii?Q?Tp1Kz4eAyT6JkYSUrkdTXBU0jYe6EPTTeeilop4lS79ajNtHN7EI6x//TnU3?=
 =?us-ascii?Q?lrYbFcShh47a4Lx7FKT58G+EF1TkiI2D3zREisCcljoZn8fC963ytxrT9jFs?=
 =?us-ascii?Q?55Y1v+zzng+53puwVBuUqX6OOw6HJo+G35zvvOs95hth0c84v8ExrHDpHxJL?=
 =?us-ascii?Q?3RA0CxEhH0pTem2zCvAUxNwGKEHnb3FACGjoFCDx/wkHO2oesQpMQDVK9n8D?=
 =?us-ascii?Q?BlSk/UydIkHp9/M7SfUh2kD9KTolbBQtQxZkLSEJG/Ay2aXVSHozfU8zBx4S?=
 =?us-ascii?Q?yE9uMdGUbpG7RHQJLzdE4Kra8kEr1iRT+Jhf5bwFLqWGGaj+08vOnnNyG9vR?=
 =?us-ascii?Q?2MS/jZeFRioakMQSWj8xr+xt4vfNJ6daDJiiukqaUEM4ORd/1k9Q2HItcHoO?=
 =?us-ascii?Q?TUwqqSYDpEE02yTj1CEmTaXZHQJztLjRWdckhpHDeKuqyjdl/w6ZndKKDQt2?=
 =?us-ascii?Q?hkzeJnXdWfThqpBrRvAhUN6yhg362HMvjVUK/gHMvjnlxbywREjENnWumN/q?=
 =?us-ascii?Q?G2vsi9thrPp6CYroE7b0U7Fslid9wLproYWd82zy7FMtnB9Y5HjI/T7QL2FJ?=
 =?us-ascii?Q?l6cmidqiqwBH/lIsoCEfXtQcZpZygV6Upfb5eRzGeDcNuATEgYeAKv96vKGa?=
 =?us-ascii?Q?noK5yIu7P7NaMB0zBOIgZ6wDeiSGKnKW8mDSii8dRe5Xjvu2nPCGVgFYpR+4?=
 =?us-ascii?Q?sS1d+UBjwZyQP1fcFnCd1pX2aqPW5MY7fktfEClA1TOwaB15wYcemj43snIk?=
 =?us-ascii?Q?IX4aNZjYYdruLrMc8aB8mGveF8p1ag36Z/+Gr/n1gwB+A/1FjjVE1XpYhIiP?=
 =?us-ascii?Q?Z9vuHhFwdQjie6W4n5SnsLM9VBNaFFW74Qa+nXCBwhL1zDe1WXr6f/r1L4yV?=
 =?us-ascii?Q?6bVnXL+OIAyrXEOOblI+z4IsE3pdFVdSTHh6FheIZI1xkLmocY8wEZxQe1Qq?=
 =?us-ascii?Q?tNnT6OnOEtGB7y2uR8Z2+o0mfqiuz+WAeIqlb80xk337vD7g5wnyMJTN5ZY5?=
 =?us-ascii?Q?1YH2L+5M/v4BZgBBtSfIib4SS6hIRAyvChoghn6bI0Aott2HYVhIuL+tAlwR?=
 =?us-ascii?Q?K3709yAwrg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Rb2b7YnaDgUYPUFNRZDyQHcqh3bDQm56J9gjfgyWCBDYIxSqhoBUJaP3sopJnkKf5o0rVFfc6f7yZtDVjiIjqtXAUF/ggli+qSNQrhrmbym7uOJMVxtUEFwAX9J5DBGiyoIlvz0ee6Hpm39jwCZ7LWXF7qgm5bFDPmlvNyHbY8vUbSuQ+gp9XsLyt+bzVgVi2QC+PRP9h/EuGiP+IpZZBZQVVQvx4MJfcS6Ips8B9uwJYg4vS0JsuP0d0aeW3gcO3C1QYUET/cSK+5uAwWmbdzpjAemTyjfXN7qg3fnS9uHTLe38I7tq6+/jp4pzTB/rANw6jO+cQyQynreMLsYTAA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 31832a2d-bfb7-413f-5e1d-08df5b93ccc9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:44:06.6521 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SUNthr2yx9RNy81s4ts7rDIVvXWq692O2XIvw05lEaQ5gnmNeunvTFin9I3evepUM1lbaY1Knppjl545oKN0mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4754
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

On CRI, the late-bind probe worker waits up to 20 seconds for the ocode
firmware, and gives up if it is not ready by then. But every PMT read
waits up to 20 seconds again in wait_for_fw(), so with the ocode
firmware missing, each read blocks for 20 seconds, even long after the
probe gave up. hwmon does it with hwmon_lock held.

Remember that the probe gave up, and then only check once in
wait_for_fw() whether the firmware came up late, instead of waiting for
it again. The error returned to the callers does not change.

The ocode firmware failing to load means something is wrong with the
device, so also report it as an error, once, saying that the PMT
telemetry is not available, instead of a warning about the late
binding.

Fixes: 3b4cc31db440 ("drm/xe/vsec: Support late bind fw information")
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_device_types.h |  2 ++
 drivers/gpu/drm/xe/xe_vsec.c         | 11 ++++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index b1674a9e6c8c..d268718cd1b1 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -505,6 +505,8 @@ struct xe_device {
 		struct mutex lock;
 		/** @pmt.base_offset: device specific base offset */
 		u64 base_offset;
+		/** @pmt.ocode_failed: late-bind probe gave up waiting for the ocode firmware */
+		bool ocode_failed;
 		/** @pmt.work: support late-bind probe */
 		struct delayed_work work;
 		/** @pmt.retry_count: late-bind probe retry */
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 33a5237cf5b4..6f34a05f832d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -327,7 +327,9 @@ static void cri_late_bind_probe_work(struct work_struct *work)
 
 	/* wait up to 20 seconds */
 	if (xe->pmt.retry_count == VSEC_LATE_BIND_RETRY) {
-		drm_warn(&xe->drm, "PMT probe: Late Binding failed to complete\n");
+		drm_err(&xe->drm, "ocode firmware not ready after %d ms, PMT telemetry is not available\n",
+			VSEC_LATE_BIND_RETRY * VSEC_LATE_BIND_DELAY_MSEC);
+		WRITE_ONCE(xe->pmt.ocode_failed, true);
 		xe_pm_runtime_put(xe);
 		return;
 	}
@@ -344,6 +346,13 @@ static bool wait_for_fw(struct xe_device *xe)
 	if (xe->info.platform != XE_CRESCENTISLAND || xe->pmt.survivability_mode)
 		return true;
 
+	if (READ_ONCE(xe->pmt.ocode_failed)) {
+		if (!xe_sysctrl_is_oobmsm_fw_ready(xe))
+			return false;
+		WRITE_ONCE(xe->pmt.ocode_failed, false);
+		return true;
+	}
+
 	while (retries--) {
 		if (xe_sysctrl_is_oobmsm_fw_ready(xe))
 			return true;
-- 
2.56.0

