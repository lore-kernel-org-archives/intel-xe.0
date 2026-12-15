Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C84A606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLZ5hXNo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6179910EC01;
	Tue, 15 Dec 2026 03:36:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17E0A10E756
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305751; x=1828841751;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Hvqk/F/VaQkljzxtaS8R6jATKxTL2FoArKIR0fCD2Oc=;
 b=OLZ5hXNoFrIYUpR9nAzl9o2max2ecoHH2b0J9WQLDzHU2QEA5M79xm2e
 pDw+XUsF2iuOIAjM3nET5yCHLXBPkycnmb0Ldc69B2QMiuT/5zyw0ONts
 XOHH8pkLS1+KTY6eweXB9NOddLiTc/RkTPt/6nSsfufF2FRLW3bPvElJ9
 cZzmP+iX8ObKTgJn8Cw2gw+ja/CIuxiQde1Nbt6TTtodKZSk60N0EqIVR
 dkKfK85nZUJlab1rSESON9ynNm/FsdYtR4WU9OP4sayc4l4XelSGceppW
 qb38H6u8+LOm3xUVQ0r0ObAeYh+Q8Llh2eU0ZRZuXKL1iNNEhuPmG5Ecg Q==;
X-CSE-ConnectionGUID: eFcnRsQER6qmuVnn3ccgDw==
X-CSE-MsgGUID: v/iIffTQQxy23YMEey08ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342514"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6342514"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:50 -0800
X-CSE-ConnectionGUID: ysG/n/H7TwuRUFdBK9UvEw==
X-CSE-MsgGUID: qz+liVsrQRKvdLGd62jvyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16889396"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:50 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kS5uQNKwa06Nmi0HSjwv96H0wOfxH13+/UP8Vl53dZP1AMZrorNgHCDVoeJhdrBR24YzLVk2bEHJ3cmLTskFRVSf1fhAwZJ/LFWmYVhS6Wupt3k4ckXQl591wzF3gZUcLFpMnTfabMmtxMVSBXDbTeyPeiNFUZbHXvDdZ/0rZMHp9rUCCCXz0Stz/S8DHQq6RgWvWnRcITadxP5ewAtlJyhZShKEWPa17sKKS9PHD27CCIbZeVNPjY392kW6IlgqxrPQ8gGlhrC74TWNbEBYAWbh0/8h6mQ3aHlibHaSdXyJLTq/KsVjBUhOigGYY/4jyJvak76Gs6hmSqaWog5h5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hvqk/F/VaQkljzxtaS8R6jATKxTL2FoArKIR0fCD2Oc=;
 b=jcwI9vhP2n46oylIGBCGck2CA0gtm86R5KO3SjilyTmIsQy3oYyCnPafNabPPbWw8R/sgbTtsj6em4b6yTKu1LDDgSHUfwL7LIF+hb/fVv+FiywmkmYYhbHU41LSl8+tK5jtx1PoteGHYNomrKHuiChMzgFZsUAZmSyp4POCACO7NKc6v8viLIhX7sMOnZcOp2odwdliVnkH5qi2Es+ekMhor5sp1pYoisjvTh8/HR0jBz/MTu36sFOr8MBsbaPnMXHKFYIpqeV40F7vxSa+c4VmlvXMwbBAdTiwjdaugzuSJgRQtkLsjVbtHob55kZTqnUqRVKzE8SCT6fzrugQpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:47 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:47 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 04/14] drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
Date: Mon, 14 Dec 2026 22:35:37 -0500
Message-ID: <20261215033532.2970763-20-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0254.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::19) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: b45baa38-346c-4b6f-91dc-08df5a5c8215
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261022115727099003|261021121427099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info: sdpIAHbm4/FIp6c2agJRP+HVVvfW51rmlWIlvDjRAvAN39YtFyieJtluJ3tCWCnI1AB751jovzkUOXyJrIJUJY5SFZ0ogq7exHtiJmREUtzUrbvVosBsaFLF4cNMIDIAIDKFVd6G6YYXVHe/r6Mjja/fC783KAaDHydiVkGkD1X700xnvE4OYcNkRb8xyX8rXct528FSItEDa5RQ7+4weAehKEVkMtJJzONDsJYtHMdACLWZ3eSmENh/QyBxxvAhJdTYtIZQ+wsq+ltFr363M2LuwM0bRhNZixYXoygeB+4ZCQbgxpQ/+Sb9D3880lx4iyuIrnkD87x79ZLydLfHBnVAsTJnm16k7GaMlUd47L7cCo/bmy3hFFQ29jrG8GF/NEvPQnzEtghZqURtpJs+mxkKD3R7Tjsk1mEZiUD6v7dpqd7cM3XYsdWaBNpDHecVD6Izq8ViJQDRYEmsNfws+ooLz7CpQanqoHZ1WTtUKo5ySeXRfHMbfknl9E2ZD8L3UsKsuhwNsCl7qQG/YyKPYX32V2W6jTysz3KDQ0jAA1yC4jxJatDCcdke96KQmmNm5PG8TDm7JRZ/mKZXubRRjX20keuvVEzYs1WuKc8ha5HQc9cYoATSIJzYSKxFk3EiB7XsErz5Irrgq0NLUAuuHRLZ5VIAu/qCH/oE5FF4MB4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022115727099003)(261021121427099003)(261026140227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hMvVkNkcsBPDt6ynOSNeyuTr5LKTyhUPwXEiSPGJkn0sJadTIqBh/mr1SSGr?=
 =?us-ascii?Q?T+etrRXpF/MiTwf/CDUjMCvnIg8sx2ONmlQCIefoe3QWC+Z+T/5GJ8wJxEGG?=
 =?us-ascii?Q?bo2hjKWGvV6thtKvOGFqqUeBNd2H9Gg0Wh8/vCCfQGMb0osaGh7iQjaNe2WY?=
 =?us-ascii?Q?kkkkolrsjN3xieqpgvD4aTRjW8nkMS6BsmcilDi2pyb2DmhELBlMUmH1mcwi?=
 =?us-ascii?Q?6DXRN/PFXz9TVFZan6QKkFOXUPqwgvksDxr6B6GegvN2WOshiPDpS5Qy1Jaz?=
 =?us-ascii?Q?l00j+3+yLN8kEbjZk4eySmzsDaPFqORyZGYrmR/XlHG2F+QcExPs6jKBU/ay?=
 =?us-ascii?Q?wLhzzfRYbGZhTKJ4nwCPgY/EvUoGH+8iG678wGkHps/QSW8X7/DHRxL4tjev?=
 =?us-ascii?Q?wXN3xT5R2hUgBbJf2sHEKRWdiJyVme2QCurCKCp1ff5yHWfwPUZtwYO5GM/W?=
 =?us-ascii?Q?oOzkKCtS+CZ3+d7DMOFOCotrZICJzRLJMzHM3V1iT0J//J6c6GHzlO/CJazN?=
 =?us-ascii?Q?kBmqTWOU6GFm+OO6Hi17KT0Lw0T7FrIw443rvOv8x4is7nXAP8bM628xS6Pf?=
 =?us-ascii?Q?dKNAWquSXwCD4V84o5p4iPb0zhZOZmrjtg4bjvkq0GWpGyivFa3bSWsmMRIX?=
 =?us-ascii?Q?yr8jcO0HKTjSarDOrU2CZfBebbgXQMiFK273x6jsjC1I/wuEYS3k9M4e4hjv?=
 =?us-ascii?Q?dZjW6iuY4fcS8IKIoSYyElIqU8m8P+PV49PR2QeGkJw6XkgGGh0+0fo8hI2o?=
 =?us-ascii?Q?zuGGtwuN33a3eSMWEr3/OqKanuy4cds8s7oEZhhPZrgzS23IvX6PCtF/c38Z?=
 =?us-ascii?Q?6XwaFRFW6nrvhpXVrPXIkyPgg/PRhu3UdsYVIlD+NNiHQmuFYZP/c4WfebJ+?=
 =?us-ascii?Q?UnFAjZsHEYMuu501tWUPP9uoD1LY4PppQqbUa8YYnIXnA7z/2CDk7OgXIotd?=
 =?us-ascii?Q?rTPHLA+PO5O+/1sU9He6dlDnzriJ2DHDOVykD1j6NhDneo0PrKg8PidS9q5B?=
 =?us-ascii?Q?DJm2i0IHl8zai/LNQLPdM9/DXV3cM/hXAzRjUYW1XfBtFLM0Tu4UDdXIydUT?=
 =?us-ascii?Q?sr+GUn6AwS1giIFfsNpJYg+sbd4DnX7eUxZ0lb2G89noQ7YoDmUFOfGT1OVA?=
 =?us-ascii?Q?Fh0Mr4DM9giTmAXMPwekl4HQa887rq5QXq6p7V+LWlaSGXMRj4GACL2rsovR?=
 =?us-ascii?Q?r2cGWBRpksr3lDKpj+WxPpAeg16sKnwWfx1A7EC+wQ1Stpro0YWMDtMInhng?=
 =?us-ascii?Q?TZut3FQbKIzqMTgkJet6wW9B9SDsCZf33ckWQWRqkSHGbsDWJ7il4aS7/eQU?=
 =?us-ascii?Q?Mu5ql8xHx5chSqestiXZPkJxg4n2GWt/21k/CtOtCeJPSSDJLgjKNzxMRcF7?=
 =?us-ascii?Q?ymCIwH+BqJVFrAoew+JhSZjeukNaR54ZGHkIDrIuuuXPQmbePEcIeXPm8VKZ?=
 =?us-ascii?Q?DNWYO3xdMD29N6YyB9Lfixcwev6RbASEhYP+YcbJRmQRKzClBBAyp2+YJN9D?=
 =?us-ascii?Q?GAT5e52kId+ttTMIn5qHfm+NN+8dKBZvGDwKxysaP6Yp94MRwS4h7TfpOR9Y?=
 =?us-ascii?Q?TnTzCG2nWMcWf0bs3ML1McOQ+T3mYSyTZEWoGhzyaiOj1kuGyFN1rZK6/tXA?=
 =?us-ascii?Q?98VS6SpaNxPESbHYVvkWdeaBOUKUgusRN8wlBbL96NEHRQLDT6XH07tutCLy?=
 =?us-ascii?Q?aOdGSmxMZkvP0B+KZqo/6hJ1beUxnBU4LSwQzHxkE5IEZDfMMIxNwC1Ke6DQ?=
 =?us-ascii?Q?3mygPXll8A=3D=3D?=
X-Exchange-RoutingPolicyChecked: X6uVmsvoi+238cDYpLkZo9OS+2bNK0i/RETsM5d8WZ/5buaumaTaMUM1SAUHlmoZftgobSQk4UN3DPllq9UGj6jJkqCOx4wIUEY0mJ6jTd+QYa7cRbkvdHwHWw7v8p6XDsjAYnZAMizx8wZTmz5EA7RQf/C+kmu8K3CrJmHVbeRv0IA2MF8GZOMwbzw0PpY/4JgxU6WbM0V9oafXtsBpItnOoZw5/hO4eFqN9Hov/0RqDav4wnqHALIwKc2lqWDCOj0UbrxlePkCTdN6TP/1fTnujxY8IZTg4oxKS5+atk/7b2xOlRui1W9RwnNfi1I3t5zLdTMWGS60W2s4dpqq9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: b45baa38-346c-4b6f-91dc-08df5a5c8215
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:47.7587 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mu0mFcguZpXuqHpKSn7M9vweNQK2/pQEdfozNHV+b63X79vITtI8zcY5jlQHRtt70n1bQh141i5S2xfPrcDSFA==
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

Read the BMG energy and fan PWM from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with
xe_vsec_get_guid() and then calling xe_pmt_telem_read().

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 152699801e05..194b84cf4015 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -805,16 +805,9 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 
 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
 		u64 pmt_val;
-		u32 guid;
 
-		ret = xe_vsec_get_guid(hwmon->xe, &guid);
-		if (ret) {
-			drm_warn(&hwmon->xe->drm, "PMT device is not available: %d\n", ret);
-			*energy = 0;
-			return ret;
-		}
-		ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid,
-					&pmt_val, BMG_ENERGY_STATUS_PMT_OFFSET,	sizeof(pmt_val));
+		ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_ENERGY_STATUS_PMT_OFFSET,
+				  &pmt_val, sizeof(pmt_val));
 		if (ret != sizeof(pmt_val)) {
 			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
 			*energy = 0;
@@ -2633,7 +2626,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
 	u64 pmt_val;
-	u32 guid, pwm;
+	u32 pwm;
 	int ret;
 
 	lockdep_assert_held(&hwmon->hwmon_lock);
@@ -2641,14 +2634,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
 		return -EOPNOTSUPP;
 
-	ret = xe_vsec_get_guid(hwmon->xe, &guid);
-	if (ret) {
-		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable: %d\n", ret);
-		return ret;
-	}
-
-	ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
-				BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
+	ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_FAN_PWM_PMT_OFFSET,
+			  &pmt_val, sizeof(pmt_val));
 	if (ret != sizeof(pmt_val)) {
 		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
 		return ret < 0 ? ret : -EIO;
-- 
2.56.0

