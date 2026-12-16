Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE6606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zu8LbLHw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9A3D112A01;
	Wed, 16 Dec 2026 15:13:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 337C6112A0A
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433985; x=1828969985;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=Zu8LbLHwJ5guB/0GCZJ1LOQWeYHLraWk87v8P2/xhViiFN4L26f5J/aY
 s7NNZNa1X1RYnO/mOtNR5FYhEGgnAOn2qTMSDwirncqhfFgv8bVIMhgRq
 hzklw3Hr2XfxCw/oBf5G1dqdVGwEGv5TsYbHdWvGL/vBQQXXdi7QNYXEC
 XtHJdl5CDhlU+4ovNjlnWY7HFKlaMNSWVOs+vxKLFYUnOWWmSkT6jsPws
 wBs6twzP6SsGR60Vqeb/dUaaoGcmrCkDYG+2+FyLVOR7GbGUMg2pNzKME
 hBsMpr76sCy+bqGIaWb6AIVsX4iQH4BP4qdGz7lLtOxlcaS27MAVpDcyl g==;
X-CSE-ConnectionGUID: gyk29uTiSSq854yVGex6+w==
X-CSE-MsgGUID: mPnLxd4oR5+7QPUB0I/RjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6547257"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6547257"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:56 -0800
X-CSE-ConnectionGUID: hg1z5KiOR8+/fcECQPMtzg==
X-CSE-MsgGUID: wxF3RqsAQr+HbsPt6GwdxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19357900"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:55 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:12:54 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.53) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9t6h7CjfzQ1HvqWwHGWSX45WlTKsqxNnnNntvpMK+6r9c/7Ho8ZFi1x/by9zCuC6Z8Ug1VNvkPEvnGvuYyTmDkPdfGsr08pRznUsHN/2wVWUyVM5yf9nZm1j/+ZkhF7iZf7J7Go5BpxoperodbBEI+MQJ8gmqcJ7Cs15qW6XBvKlbtgnpSBXVd+bO1cHZkGhb6HzIeldJjjRzf4DAHmSmRXEJetWx94SQpePAm4xW7lkhQCBfQkssjSHJfDzPMHF6V2QtZLZ7BeES5r9zGDbVjkgjTaWjftXZBekC3mOiHpG0fZD6C2Zom5jgVh1DsxxZ7rP4sXmtMV1RLS1IgRJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=PZS7+ChPfQJvEFB3BJiXNMTZIxfnRjDMp0LCH8D9y6BIQtXqbhV/idVuexJ91XNss/waR3d+as06m2bV6qYnrM9LmMwCXZyTmMUvFwsygL3kb6+9yZ+ZXXgaBe2frxrp8Kt614ZLfyyZnZOR4G0egwFOez9XqIkDEnllQQnpjH89dBpvH6rIZm+oKtEc3DCYq46LFLlRl9Qo+mgHjH8Esm1b+4AxMXY7OQd7ifuLYvaxACWUTxLMCCCxuXYXePk9RoF1asyuILSl8agku1cw2ALK4fGeuBQlXaiKg5NaR7inqTzlBwJDmUMjOi5S9HRcjZF+/WAM06qj3nKbWrMgUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:47 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:47 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 05/14] drm/xe/pcode: Use xe_pmt_read() for the pcode version
Date: Wed, 16 Dec 2026 10:12:26 -0500
Message-ID: <20261216151220.843098-21-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0204.namprd05.prod.outlook.com
 (2603:10b6:a03:330::29) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: a79f4706-f964-47e0-94fc-08df5b870b0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +evHx3bX+IyfAEMYsAXDQLZGDIKdZ4G2w6yhGeDgEOc9UQxMpY6VWu/jB5hfMdzvVtuJa53aHP11qRpjwaxwBAGjQ6xv57YhGTHc++y6TycrlgPqb7p26wy63Wb56HkuqHDpb2yx//V78MozrgpDHek1Et4IcOyQw/WiLHZAPzA8TUo00ikVkbMyeNWjHnNYvG2ER0teJuv9ZWYK+FQMwKJQENjCCP7AhheTjG+pCIT80pC1x8gENDbL/OWE1mBO0jbDKDRygGR5CWQB11GwNvBur7mxpdL3vuo9wbXctMFw2aXyiLPMAtLQZGJtBtvfY2ca4qUdf4OUeBuu7W5Y/XA7VL+7moHT7t58SPn7zuuWyDkb7DdXnU/bkhPpiFOfRxhVnnnDJiY2j+krRbuaJJGCz+HUEVXd+nO7EuEvfKQWB6/JNcZ04S7Qv1dy7neSBZt99wywS/zbZsHlCuRhb4FZD93PfFBPWaUSg9czh54DVnH8rqJs1P0HR/euBGLJ7y31HeW1iv4y31rB7uo5GH7glZM74JgOvyXReNFrEQEdtJEBxgesCOIDbkv39ONodiI4R0FXyqiB7LRnuGQ0hjOSXW3D+6C89ulNqQ1+ejrev18D2U9JTp/nBxEG9MJ5RZ48pxkFImL3LpIwOlxt1lSnASLEBXu/6kMjC1dCSKs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Se3uBI4UNOpspUuz0nBasygtZkUg5w9OJcwS5bD+2t5thlFhJeE1A29bfXQg?=
 =?us-ascii?Q?oVEXfsBbCg7N85Rqraq2BDdYyVdHS69wRX17dXK1PZfjcgRnwtOgQkGhZzVT?=
 =?us-ascii?Q?cbTknKU/JPOxwq3yxV4X1ppa+QxQ6r1XgxD2NoOjzkSsSMDWqKpjOn+RHduf?=
 =?us-ascii?Q?jZ12/eJ0Na4oVn43ch0zkVIhtCPEHGB/rMXxrgdv4p2WZOg6RzlHVN45XVgm?=
 =?us-ascii?Q?CV/2YtKClWB2nXfJR9eL98N08lWhOeRBnHb8I1NJ5Pn38s7Hc1BRKjZcyxuo?=
 =?us-ascii?Q?6RWOmlF+bkmvlSfp5uxpv3ZAxqJnfNYiaSiiTxa8dWlzQNg+EvQcK/L0Yn9D?=
 =?us-ascii?Q?wVxTUiexabJjQWTFwza7lTEk7u7eAIvCMz2ZFYQYudKDMP5Y2bAsMArUPP5H?=
 =?us-ascii?Q?GT3QUqWvMb0/3ybtYPHS5LOHAc+eQwZe0zuGNGnKkRtpptQEnI2MG+4BGxy2?=
 =?us-ascii?Q?2Pa2Qx7eNuV/SCXcnYEpchAtSt8vaYM1wWKYq307mLMe4fTcmkbH9jnC7JrE?=
 =?us-ascii?Q?kZa7BBwUwwdvKbJ0iHLQg43Wm6f+WfrQNTWIf9MavOr+lT2EhQqbW9OMjVlm?=
 =?us-ascii?Q?OODzd5FeqIbjh1WrPg66rI2DvL6aFz+xqi470nUeBCM8hxp1fA1UYVEFskN5?=
 =?us-ascii?Q?SgRbdaWzYK8LiVuW+fX4/5fuFzjhCrXsXj1IyyvLoTjPNOUxLwJE/H/HD6Sn?=
 =?us-ascii?Q?5nhpq041gT+nFifhFGyvxpNmlLi5YCdb2+PEgejjYac9t+UNKs2fIETrHbqH?=
 =?us-ascii?Q?deahDhkWKslMU9F/h98BDdXJL/RDf4XjZnb5chYEWsLEDci/ozDAeLc0iwCw?=
 =?us-ascii?Q?iHzT89bDmu7dDOddP0ZguS9tYtqxMWvVW0pWJFA5zcvOrsb4w0QVFQhq48Gi?=
 =?us-ascii?Q?g9HbSMrDne3wXzxJ7YWhCrW5b2FQNLmCNRLkdVZTzyvCfRFCqSmpvl03XlFA?=
 =?us-ascii?Q?L0D3K92GlBEBf+KgNDlxLR90bEUWutfU1dqxqPVnHGbylRYt0BO0nT3H5MGG?=
 =?us-ascii?Q?gCro/Z6O0HnKmpa0zgjM1biI+kz9lVdqNXg5DUu1+4Elf013TyAuUVkyVKZs?=
 =?us-ascii?Q?ObJdV/7R6Vqg5u4OZa1KMbphcxUxduE2T609N6hU7Pe4sDsgLroRMWe9RRtN?=
 =?us-ascii?Q?12Zzp60UA9qLUm2M2BJ6VDz87RHO5uTakAP27FcCsqEOXUGWnuvqaldDx7it?=
 =?us-ascii?Q?X7+ACao59IuyqGx+Pbc6WfcFOB75yIoSLu6NfhjC5kU5rh7LL6ZWqaKPBU73?=
 =?us-ascii?Q?I/6UtOtLtWQGe4btF0NPbIz+gnri8nHUXWorvP801ezBWBR7XqSXDRZuGjvq?=
 =?us-ascii?Q?4lUytFdFCrGdoEHjV67LfX0fqrhW9Ay5m1uPtLk7G1lMNTaSlBc9Tk3AKccI?=
 =?us-ascii?Q?LG7Hx2VOMbkX2eOa4w9eNwt0mt6oImVzvb/0Du9Ux9+UdeGHHuKqSAZQxuKW?=
 =?us-ascii?Q?AyATYEh9FfHJl9sdSg8MbFD8tiVjgKWhGJWNU7Yhs9jQLs1hqYHQlCs/uLr4?=
 =?us-ascii?Q?rvv17aP96gWELnEoeUWc4cNvvYX9k+RLARf9WXk9iWZ0ScdkwoyCWmGrdCKb?=
 =?us-ascii?Q?7XbixKTM92vIuOfk4mMoqXWUApYhCSCoTOY934XCAV/H6QD525vdceklk/ft?=
 =?us-ascii?Q?dS4vHwTP8uUcu+RiG1ukPlHfWTXt4phBQY4MmpdosRhqVfPhY6veaQuQBFXO?=
 =?us-ascii?Q?1AZkLOycHW9t+05bZ7A6YdX3lyqLXEDMR0DmYOhEox4lz2yVgG4cN6e0hfOH?=
 =?us-ascii?Q?8yB1q2PcxQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: RxbAJSasU4+Dg5IuL5onJHD2VrOdzrxfwHbQH6eWrU0UlzaY9fP+k/VPpIpmXJLVUYYKw1mBmJAScm/0AhzB2crtJ0cUr3Js2Mm6V1psncqg69jbKKuDbtlA1I9ENAUlDo8DHkWPT9sqFoL//vbxi0MpgbKF3qe1azh38+Tdm9ukxkIrv4NAInJZBLOrbpsWihlX8bpi0cL7UOghKIGnwtP0iChmF3nr7aYhqiG8JHgtJvqJ/WuFSoneU1/eWrb+6e54jWIQ/Snjl39hDoN6MTdXPxNApSIGdA+VFpgJ5M+Z/QEIdzGvTh1XFnbIgtxPZT/+a20FiGzkz+pZfZbh/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: a79f4706-f964-47e0-94fc-08df5b870b0b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:47.7046 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rvKosFLZ4gdIE2zQXMHtnv2zATgqByyuCooaeIzXMFJk0QQXOVKgpsNT5NRm1lQGqKSm3Y+N5EiJ5cmj659S5A==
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

Read the pcode version from the PUNIT telemetry with xe_pmt_read(),
instead of getting the GUID first with xe_vsec_get_guid() and then
calling xe_pmt_telem_read().

No functional change.

v2 (Rodrigo+LLM):
 - Use the PUNIT record of the platform.

v3 (Rodrigo+LLM):
 - Use if/else instead of a ternary of two enum types (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_pcode.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index f465decbf946..29abe88ccc0a 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -413,19 +413,17 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
+	u32 record;
 	int ret = 0;
-	u32 guid;
 
 	guard(xe_pm_runtime)(xe);
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		xe_warn(xe, "PMT device is not available: %d\n", ret);
-		return ret;
-	}
+	if (xe->info.platform == XE_CRESCENTISLAND)
+		record = XE_PMT_CRI_PUNIT;
+	else
+		record = XE_PMT_BMG_PUNIT;
 
-	ret = xe_pmt_telem_read(xe->drm.dev, guid,
-				(u64 *)version, PUNIT_VERSION_OFFSET, sizeof(*version));
+	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
 	if (ret != sizeof(*version)) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
-- 
2.56.0

