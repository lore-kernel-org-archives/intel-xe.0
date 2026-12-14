Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF3D606A321
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i9YocM+4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 655FC10FA57;
	Mon, 14 Dec 2026 20:30:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56A4C10FA57
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280243; x=1828816243;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=i9YocM+4jnln0SJzbRbK/V6XMiMExSC6YXb3+a8zbme6g9uxQh85MkgI
 K0iujM1Byw3vSXyAaj4rz4pb4uwQtkJLsqvQIi9iCR9k+DjdJaCax3Xb2
 3VSQknv6WpIkZvdfyI8oyxStpbz2+fBrIa0HpTbErP72i+g6vgmFqUxGF
 f25+ADrPY3fP5VPAOHD+Mjn6Q2RDHaRlKLirvgPOxxYGtrIy8pafmLUWf
 L2ykjWHBHpMo87H8BziFMssQrAP1mbVhHG5Qz1x9OyHp7zPrHQA2hB3GS
 MD8w4jL+WRDeLkLsiAAbcNYawHW110zRukFewojCPYwREl1ckBJK4vzLV g==;
X-CSE-ConnectionGUID: MAA0IHN3T+ubtlO7MELXXQ==
X-CSE-MsgGUID: CJA/YZGxS52vBeNSdknHCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6343319"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6343319"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:43 -0800
X-CSE-ConnectionGUID: KPDvZjb0Qa+RW8P7rUPoFQ==
X-CSE-MsgGUID: 9dC37xOKQF6HxvzHE6DImQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16678835"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:42 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.42)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FdlHkMjQvs7ClzCXvy88WbEwi5weCrQNTIVcc0xDl9vJsAPGllFTVxZ6T09jEAqdqikr1cvC//4dQmd1aICHACRupCMTVG8DoBBTnJenhn9wpeSwzUtzdxOFxdCK9Cl0lDFRhVwMPw7Eu61UVocYFYXZbc/pVIx3euCyYPMrMrFVPXVbZXme/slXNcMEQBH1uHDeGSsR+z3soUjuyO4VPiXR++iFdLDWwDoXC4GPhNnb3f2fFZLK/cU+cZsPziZPKqiegwHqPg2/c83oBEdN0RZ10bKdgWxCrgYnAUHwGdeTbgH6ncG6uF4aJDsoe8pLJlu5yJfsfQx9kfWkGDWQ2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=ClV84QpdetUmAegbnF25TqQeMngMC0oJYSW+d5NM7YQM3j7w0wLG7BNgnz6iVGw/e9VaHCXnd8xzh0mS8Q7ity0iFxR9ocxlEuwo4W+ojwcAaXCsidlz5lu+ssC7/Odwo8lzha+zeR6P4H8ZaX8pAU+r65xHH7E/9Hl8+VL0Qj3xulwp811cOZXCVAmpfagInaLgK6YGZ1o0Soc1igRq2Qf2QuF+U/HLBGpQK4QapdeWPK/wRMbcPLbmElQWXSGRyfNdoS1X+E47LLAyenCHzTVNMe6tHm27KDg4oRntuzvPJgEADte45D8yGyBqFnlCEfwnek9vHjbHHGmQa7KW8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CH3PR11MB015790.namprd11.prod.outlook.com (2603:10b6:610:349::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 20:30:36 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:36 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 01/13] drm/xe/vsec: Move the PMT record IDs of each
 platform to xe_vsec.h
Date: Mon, 14 Dec 2026 15:28:07 -0500
Message-ID: <20261214202805.1739731-16-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0158.namprd03.prod.outlook.com
 (2603:10b6:a03:338::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CH3PR11MB015790:EE_
X-MS-Office365-Filtering-Correlation-Id: 80505366-1cdd-4e35-aace-08df5a211c01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: QxWHrktsS1X2C/C49t0g6eKjIYlEam6VXAJIum93pGe6g+ivxRlraBxk4PxyHeDvGm+Gf2igdB7yt8I+6uqjg/M2rX5j2iSNmXlQ4955uhghybGs2ike7XZFxlslTKzwviPeQr0vzrXrrGq1orYAB4FNg2+93syW/rTAq3nI8F1ZP7dlmZBYWszTacGI+7w/OfPbCZfN4JQ7baryw6w5Pga+1nQ6efYcArbRSo097CIRgGWNF1EkDkQicIYOLwZguDFKEmv9v3qxdWtv0BYlP+zAiZ8sFhtgLvcdWjMW5fWwdH/06FbuWzBpNiYZUQYeOseo55N+0JOYyglzead6+gg1NHhawtl5ZKlBW40fwaW+5o9Y4Ivv9smB8Y273nfJwEzSsCP3/Ba0U8ptoa1BlIA+aje+u6TJqw8CqS+ScrMq2zIW2jXYvZufeoDSKygPdaiwMuQVxJTPyID018IvxHMZyHDqkRIHNkxEQTCz5YkcICddA3aHVBIl0sWUw0RmSasPT2b2g6XTe5MkuJq3dhA+viHXJaAEgUpOzScxvZCYU4MNW5fLMP7RSIhaYpfVCNHHWfI3zV8dukZ0YQKODyZh42aS1GU7TnaohsEnx466Gc92KXllwGFK9yd3atPEPKvIKMVTQueIlEnhtM6OT+dbROzXdyAPEgJw3ivG/NA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7yuzA2OvY5rRaekgwbtu9zZCmEEbMeemfGRsymQ2jblpYB57Y/AlB9iJ6Z6o?=
 =?us-ascii?Q?uUvo4cOyYGnAPpIQkzzOPwC0wznaYOaLgTEAWZpS8r8ccftOFEmrCKftD5f2?=
 =?us-ascii?Q?0hkCN3owzxWydp6EAe44glmBwGc/1b6ccd1faZjFl6TCJTVyGO9cHqgG7DfZ?=
 =?us-ascii?Q?zE/m+zvu2rig4Mg4eW3BmOD0WbiDdJVg6bWKKqh4sep5qBbI6U63vKQ6vMqT?=
 =?us-ascii?Q?kfLoICRGVaU41A4GpM7h0K6V70bpHzf90iOVJisnaxPgUcPoALyicOIZX/0G?=
 =?us-ascii?Q?fRYy9UI4IHZu1wJFDpwkyzHvpmixXcDi2sQFrcgllw95p/AuWU3Nv7nLaH9m?=
 =?us-ascii?Q?tLHI2AgAe5QhYW/xEczqj/fMPsj7GKkbfE77454YiG1gld+yhv7AnF4+rJkN?=
 =?us-ascii?Q?UyRK6GmCol0Bl53bQeALSiST8BwAPHU8aEtZW0X1xEzIa8gn2eqJtDxUsqyU?=
 =?us-ascii?Q?nNc4YSE4BJEnA9CZHr2qo3sPz5uH/BCEvfblwDC9QOQjsYrlxIct7Vz1yHfK?=
 =?us-ascii?Q?hEQ6EIkJ8q63t3+cA8roVNX7I/a0PPQCr0lmx1ledhXSSXEahsf3wIard0NQ?=
 =?us-ascii?Q?C6fkRdix6qPRjFbPhzpQJy7kmvAq34Zl61GAliLULw8EpkJWZ8Y+fNmFmxp1?=
 =?us-ascii?Q?UtEeb9mFGKuiRkq7daDTUGwEBLER91EhM60GGAVqgtuzAFswDp/WY6D7xV8g?=
 =?us-ascii?Q?uvSk81YY8X1Fs6rj8I1DCBoLf/q7UVf6o3IaqIq22T2Ud5x2u/2GVViW4Gyd?=
 =?us-ascii?Q?Ap6RLWgtWULDOMxLtA5Tx/GiKOr+zHlKqFg+Kb/CPiddAhh2yoyE0TPH4Qhq?=
 =?us-ascii?Q?Nr7NPG7ejtKzxcHS/mMpIILQfuwJeQ2C2FGvCxm9XNPYigDcZuKt4YliiXC9?=
 =?us-ascii?Q?2iimXbaqY+yL8rqaPYlzNlZkQqf5So4EkUp6ZuAqOZ6YFlzXM62n4TYCUHeC?=
 =?us-ascii?Q?SpkyhQ9HznZVSls4mIUyzOfJgkZSLJz5nfpGdpDXqnpobhOCFXKMIQ2jlxJd?=
 =?us-ascii?Q?VTJEVD8pPl8PipCE4XiyUIpMoyeEdbbhpW6a8Kag5oj/oeSJ+9YvldrITNfx?=
 =?us-ascii?Q?kd70cmJlRQAz4XpFj3APak2z8KLDDtcH2uJGTjSEDrSS2pHj+pInR4juQ8rr?=
 =?us-ascii?Q?MU7Bftl3TwDXTm10lIztF6dUHTnFPwsSlr4qX7hTLWyo3cdo5QU6YWE32qJc?=
 =?us-ascii?Q?RdN/1fI5psETMSesaoZzsv55/pp3n0kdzGDkbSO7RqHupZPJOgKAh/3j/J5L?=
 =?us-ascii?Q?wxrVOAEYUIhfBGtRDzYTCp/3mYPtCcHt6pSArl6MjoDl2z1bNQClGdyHqdv7?=
 =?us-ascii?Q?ZfmtpgLqVdiCnpkejWP11PULMFMvaYNhatkKXV3tFtyaTYD9Kfb7Gb4Fptsa?=
 =?us-ascii?Q?bCVvvghZEykOm/Ij7FRd9GIuzdQbGyxo2wUf3W5ys30d5+LpF319G9GQPICn?=
 =?us-ascii?Q?FzglzPjivVnbW4GKsMOh9Tww80ZXfyScGpe8X2cnHDJc94Kr1fYL543RIFBP?=
 =?us-ascii?Q?07fc6VNP6HwYFEvsvPmyq1hOq7kXDoA637GZiAisiIQ+R2WrpUVmb6UeLoVT?=
 =?us-ascii?Q?GT6n5/5ZTnigNe0oFmJmP3dtpqOXF7j6k8YfXo8O8xLrUUqFAXhsMknhHyOQ?=
 =?us-ascii?Q?dtWDrhY+OmpgTDwyUXETE3VjHNQqiJB6LVqucuh5ug4ePfDwybV0vh7yWcVv?=
 =?us-ascii?Q?06khJtk0gIpHFgk0UjIoVNdImG3gLYuMlKO89PZ84VWl0U+hGh90YA/YHqIN?=
 =?us-ascii?Q?fpHTS4k4kA=3D=3D?=
X-Exchange-RoutingPolicyChecked: gZvtn/dHNyy5klElA7jF+IRN2Rq9/uJE0SoAeG1g7mRIsIJKjiY12Ikt5dK4KU5/qtj21rXjGK7GER6xJSCvovfqTB28v3HqostSAyetANomq/4rwl8QS6kZobOYFcx8r7mlCj0xICEosfopNuNkJRyVrgIFdAqa0cbBVaQAIyhdTH7Tbhoqt6c2LobuPVqJGBtJLVvth/Be1zxEi/dc2c1iJAERzu2r4WbQCYI7Kamss4LELwIWy4gumeZTIYP19zegXQ8VKehDKjX9bSoEaEcjK1R//+N9/9/d/3L53rIgtxbd01lQDjfD/uEZ4lPlFhdAa00N1VaVgCxplhZpQg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 80505366-1cdd-4e35-aace-08df5a211c01
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:36.2662 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MrXnj6/zQwMefhPh5KzzqIgdz6tGY6/bYRGnr30S3OtgPaTTrCSpPNoZidAY/YWF7bh4aUgyl2uV+QVwIuwA1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB015790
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

