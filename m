Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A971A606A326
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S8ILebVv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 711E410FA5D;
	Mon, 14 Dec 2026 20:30:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0981E10FA64
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280251; x=1828816251;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=rltKhGTRgKRWDvLuLGssF1t4DWX32TwDpqZisZIuvuo=;
 b=S8ILebVv/CtzozZWJgPJX1gVdmqXUz2dwfwelCqShFNkyiI31JprD65L
 CCJguUrQ2UpM8EYsVugtCIQDCBvAKJksH+dGFo0/nI8xsW6JWa0J0tKsB
 UeDACJCNNkfJLgJs/mPdcsbnlrcxpLLnqHgqaMf+IaADBn1HbdpNC8iEo
 AmKJJCH/iLF0IabbcW+SOazVq7xH3kGvbm/tqWrbHiuOxEr/w/EpMO5/v
 bOMkd4cavVu4zIdIsvNHQBfN6elNk5yNFa00Mtpk7Sd6BS0u6pGcK/X1J
 KaXFC6cZEgG6F2n+UGgO2Kbk57728Zeh2YVItPUckn2wdJWXwJZdYqamm w==;
X-CSE-ConnectionGUID: HmQxoQq4ScC/0xBrqBHqPA==
X-CSE-MsgGUID: nwMuagQMSkeO6JJgDf4+lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6351399"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6351399"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:50 -0800
X-CSE-ConnectionGUID: 2y2wEmSqRKGhwIYQ46RlKQ==
X-CSE-MsgGUID: bkfefyWaQ82Q76Ra9rXbQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18479046"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:49 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:49 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.62) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dHHlc6sdZjrDKfLiW2EuYXTerjkQwlabxXClQmG85DIvqjOnCmpySwRvzG4csjVSNb7XVg0MMHC0iIommsmfj2jkFHp7VxWjhxf+hS3VWugnpKXzL8V02UAJ8z9mzalcMMJ5eIndmf2i2R9n/TAveOKlzrOJ4dv4lNAR/ZcWdkXSCe03pS/rkVj3KYvX4828/Pgzgi7C/2V9mFMJUmD5foLSSWiXMu/4yWVTSD20wsmKG9E48MRzQ/NSK3DzlVwDeXhpf9XfGvAUxN2kcyMpperot7/lbdd2E0LKVVfe8ucU9OispMTtNJ7TtGl2yUPdhj9qrXZfrZwO9TjKVaBk3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rltKhGTRgKRWDvLuLGssF1t4DWX32TwDpqZisZIuvuo=;
 b=G6HwA9dZbPSEoRtcexjw44Qbn/9lhhGLeuQZLs9ovRvSVxYtSdeF0EfcmJgE7MIx6YHDT3MWWNPxoPfDKaY0TFvvkjvExui8fwq+TYdKzQmiJViPDfRUsJ1SrhZR/6sFzOZgQD+iq2Ob79Og/XJ35tmCDlbaYVCiqd3YVeoLq0PLhX6WsaNV6YTHN+QY455FB5GDTH6TrmIE1WZbWgS2J7pdl2SDecxeBS5oMN4hWn/bnk6eEj+PKLRb1QVgF7njDlY+9cwWZzft0aJ+ozSwoPy9Pku8pWgqg9ygyt33MsYtG8hJCfIDWIww2eiUk8R9eUtNJkIeOlEo9q3TjTlSiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Mon, 14 Dec 2026 20:30:43 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:43 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 03/13] drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
Date: Mon, 14 Dec 2026 15:28:09 -0500
Message-ID: <20261214202805.1739731-18-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0110.namprd03.prod.outlook.com
 (2603:10b6:a03:333::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: 800c70ed-7d63-45f2-3a21-08df5a211f46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261022115727099003|261026140227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: NDanttmvPt6VYCdrPPuyDhKNAN4sZoFRmujOqivR3eROBos77SRfGFI0foUyL6o/g9skjbFmOubt5n8wQ0JVKI/PWTq9tufEKZbwbok441KasQH5Zh09ngu41cpJpukcy5KvTxSZ4A8GW62chovMfeXIhVVx/wlhnD40484CJexwKAlvb55ndqcSxdLkDAVbjIBXc1ZEkA697qPLcS44OIJit+gQB9QdBGbG35A7tgAi3MNL0qMibkPIJYSCIFIxvAUgB6Tzq8zcP0i5efMTgKKnudeJWQ7dLo4qOb48QylQ+pXjUFQERxy2RjEw7+vLgI0qOYhKaGNtGAa5xaY9EgAPsxyb/0b+DhJCJGfU7UtrKHeIXwf43dX+TCIDtUU6eaqRSD9Z8N6CyZpKASIMHZP6ZlallqA5x3ocTQwroMPCJUeBcF9G8Sfqa/sSxrxUIsRgNMZas1zOvlUscUCn6UU1aQXucJVcCoPLCPMvJ+A1g7IpQ/ZNykuFRZ/z02Y5GnhQE+1QMeBphXcFZvOJpJcgoBSY+XoogNvOTyfVdthK6trEuEJX7F4dWIeO/+shnm9702w7MFX/d7gcsUJgy4F6lNII0gayjhRDy7EJ+oWhlb0FZzfsg9pqWZ4Frlng4qaQ0spTKTob9zoLBQL5Anr6+8+YwmdlblFyxBiMh2U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022115727099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hU03YP8JgpL0kb5Wxq3z8cTY2O8yy855Z5lhtymBWF1z2phaG+9M33Lv4gjf?=
 =?us-ascii?Q?RP0VUV/7uBtdOdeJvhBsi0/BHEuAlNLoeX2biybry6/JjXq75Euz7N7D/kQ/?=
 =?us-ascii?Q?CBsLdC7nP7o4eaSrCTzjutF4nZbPRJ6r5KT79ZW9Ro+WUURZhnV6i4eqsoDG?=
 =?us-ascii?Q?vwgJPWVIQdNy6UzcWIZZDFz5Fazsoc713LlCJ6qRazAg+i3EpyS6k5wPR3LH?=
 =?us-ascii?Q?81WTVlQiibox5kuO3GFunLTjez9g/uMjX/IsDGW1i8Y2zeiMhQsn4tBTtR1F?=
 =?us-ascii?Q?Qv/wmlfMTGGQp40YqN02XmrFftQNjym4O/JENjwT3NItYmv1XSKBZPouZWWC?=
 =?us-ascii?Q?7mtI3AlIaL3i5gqsdcvWtp64689jpEW278TBacVyJx1R3MVe5NZJ7q62BWaB?=
 =?us-ascii?Q?HeKUP4p4+Aq8Ua0N2xL6Inqm5/X3Our6JfMWaGtnKnH61txH9TzSyiLKYxK1?=
 =?us-ascii?Q?EUwdZs2MFj1lt7ZWpYATSqJ+0MSRVKDwVQszTF4OAt/Eg+owTR3qEll5kylv?=
 =?us-ascii?Q?vFvWzhpRlgY61j/tWDacCcNZH4Nu5J+EL2o7RkVHXTzttFCzoJb65cZ4MSmP?=
 =?us-ascii?Q?UBTOl0sJqc8WU82fBBxBLgGmJsYARKWRAHttu3LnUR2atFp0+YaKAinmyNdS?=
 =?us-ascii?Q?h6/P897xmQxTiBzB6Z6rs++e8rUOZKlz0wEIfR0MoDmhhOFCkZXCsiSacJBV?=
 =?us-ascii?Q?iUVe+B699Ws+YCY2tboEul4ncqO6Iq3KnUPadM2douzjPnl6jHCtxx0FJ83f?=
 =?us-ascii?Q?41GZufZ7CqSF2SMo25nU9s9rsOIKJBc+PfNwIWFyr0l1dJE0M+GpMI14FQGp?=
 =?us-ascii?Q?ajdEs5qHOYCRgGqMayyoZg4x0BVwPFT46T9m3zLrpUHnI4xBLi7oWAsadgFG?=
 =?us-ascii?Q?vULt1hJo1mg0KVWCCC17RqvKbxpNJ5GBiCCfEH9wsTdgO5cLsdMiqN0CuCLN?=
 =?us-ascii?Q?JivYwL6/1j/VheHP1Lli8o5R4qqOr3TN2/SUo7FOqSHmLfPmYOYt2Goay2zz?=
 =?us-ascii?Q?nS9dPrcbAKKpzTT0xaP14uzp9hDNV7QPGkyaxVbyymC1xfzhSHPPI4tWMP6V?=
 =?us-ascii?Q?HskUr/a0vI0q3Ec5bW1FF+CLGREmfBNQXJPw3bxexQsXRue0j4VGaWaVswsE?=
 =?us-ascii?Q?VJ79OgrHdg6iRFjiB21UtXIhkKOKdHc2GrsGn4FnPHxIXP+dNUlO61A8eU/B?=
 =?us-ascii?Q?NkTlyXNwmQeuJ/Hcg+VA2tIBGWl2cxLafcZRiUojZEZkESRnFAatxCo8PPSE?=
 =?us-ascii?Q?zDN73tyuOGX5C3zc47nsYe8pGcr2mxossYnnyDuQtTTqB4Ppbwb8g94knTvu?=
 =?us-ascii?Q?eZgiN9ADppGvFjz0YLOaItXGnXWTsa5nfrunoYvdE5vS6Q3qLc7gLLHlx/wF?=
 =?us-ascii?Q?ObWS/7+UxvFQA1cD3F4nHBbXAs5xIefhHC4tGl24WTm7rRDcJIgTZ+RLFHGT?=
 =?us-ascii?Q?pyca4bVmrcQSK/ssIZeEHBhRObdv6x3hMRw5Kr3LgAl5U2+4gZUnLULRI7Xo?=
 =?us-ascii?Q?NO+PD6DQZoOYClf4FesXBifbiX45y0JgRKxK0u7nDJYGbk7jt9wTy8AGSoO0?=
 =?us-ascii?Q?CYqMnF9Vf5+OvLqG0TFtB2lLA8ocN36zXcmfsxYJ4t8Lo5sNpKxiRlCpD8Ry?=
 =?us-ascii?Q?7p2BDsxS1JyarLsMceRtdf7G+tik5EqHSfSofe0MF9CARFGEt+FLU/AMD8jh?=
 =?us-ascii?Q?EfVhgEQLmCXXL6cgIqTwREXvDi4n/X8CIQSExsvjDDcMm4Q6NkhmIhKtL7y3?=
 =?us-ascii?Q?hJ7u85Mjhw=3D=3D?=
X-Exchange-RoutingPolicyChecked: Whmvix25LZJkz6d0yYOtM3Tvi7yznIAMGdPAiO2xH04fSwH8PgG5X6xEp71hwzqRMFxvunVkEHp8TSScv2L9cSL7DUCcgoyaD8ZWeHwmPMn/hFBvKS0oH3QBlN3qlpS/DPrWnKFjjAa6uiKMrqmPDX5BqKNtIdPjyjRuPVcTBnE3dOD0Bz9dYdL3SrOiA4vtKFo3BIWMqw3J/q1RVL82y3sNnslTuiDbrGkilbob0uKk/+NIkxWlslha7TWMtJPy8czQAIFm3JwzLYF4YaIUelc/yKdLJ5iavvWs5p7sUb+8jUx/ia3LHpOtBAz/ZrBhwyZtn0QuoIOWytszSJIxlQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 800c70ed-7d63-45f2-3a21-08df5a211f46
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:41.7858 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8DdaKmz/wiTYLMGtrWiVB0TlqJ2OTlGpngZULC1UEqo3U21BcrXWsN41t1zhBO/WuIOeiFdxg7YbyK9ObBV8Tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6446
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

Read the BMG energy and fan PWM from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with
xe_vsec_get_guid() and then calling xe_pmt_telem_read().

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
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

