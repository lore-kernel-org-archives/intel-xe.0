Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA565606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSR8Z9Qx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CE08112BB2;
	Wed, 16 Dec 2026 18:59:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D9E1112BA3
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447571; x=1828983571;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Hvqk/F/VaQkljzxtaS8R6jATKxTL2FoArKIR0fCD2Oc=;
 b=gSR8Z9QxmeMAmAz0BLZT1u+fljbzpHN4mncwyahkKokA4B4ogc+h8AX6
 B/fb+W/nhiXQ0Z89aaHvCfG8v9gZ3uS8ymQMDsxiKLg4goPXqXFAceuZE
 uwc5+2Ttv4JT9fmVHXH/gOYQ99Z+/0W0ScSGo/Xgk3lkrO4Qc7HvTZ2FP
 KI8nKF0JSIoynppfTvuUuXEsPZw2H89rP2TpAfAZRD3hy9ihy41q/vbow
 iE1rNsCa2ixNc+z4AUhx9GVsheggz64sKiL0wUS94/ntAx1zJxGwu3LqE
 Sa9x6m1O5iFUx1V0bByGrSsCIfDn7A1pa/NUw7Y0+fXBO5v3/wNGbfv8E w==;
X-CSE-ConnectionGUID: 8QOkEL16QfaYWEvJ5CPzjw==
X-CSE-MsgGUID: Fr+hyzyoTE6vjfhaEhOvKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6594048"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594048"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:22 -0800
X-CSE-ConnectionGUID: Tc8PjQU3Q2uhd9aW5NSAcw==
X-CSE-MsgGUID: hTCUGnnfRD+6LEwwSfwjrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17542116"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:22 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:21 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:21 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.65) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e8DedLiVjbvO+Af6v0GObBm6KZ/6kPOTB15mrQxLJ8A1qU/2ypvIYAgIrvrPqK0KZ7757y4PRlxYm69QWFxfJ1NQHVGE1Ik2HJMsPUffui8qG/P9qswVGyTSQQONoivpDjJEDMojreZEQ3uuD7CUgAtjJv6nR9wgPTmkc5VyunzOdztX4nPXqriUPP89UtkPyVNGwkTahdb5CQNfnMHnLr4yuOJxt/xRULObORNkaSUlwC0ukQYb+jiO6mXaJieOdWiVO31GNbM8yxbTNS1kksJ6ZIfwberG/kiqgwvc/gpKe7qRz+I1qExiA9DaHlgFmH/r48YGjdCsEc0jNw0HeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hvqk/F/VaQkljzxtaS8R6jATKxTL2FoArKIR0fCD2Oc=;
 b=qCypSP2soYYmxCIsUF0pAck26rrNBEpBmlTFRUEBrMvXjpNZxgWrBpM6t61AK13rhkw5XKV4t0hkDZuU/TLCWngatmr26hf+opKCj877Zf5g8qiJbziFZumv5qAQweY1Bhf9Y2JoBTu7+AyvpD1EAYBM8J2s7T7lb2W3P540UWauVMIBPkhojAJUyiQhB62MhTsqK32ZvyKVcTRuu8TNamDP9i++NHQfIXfkK6ltOTAsSanFMgtmfS9P/LnMe86Qimub8P6Pw9OOX2WwJV4lS5UxK+mep47fCsKU6kXBoDTqtJ2MAA7uOXoukb/qi/5x9i0WiuQBrmGz1LjWocMLwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB8106.namprd11.prod.outlook.com (2603:10b6:510:255::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 18:59:16 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:16 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 04/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
Date: Wed, 16 Dec 2026 13:58:07 -0500
Message-ID: <20261216185802.1920764-21-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0010.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB8106:EE_
X-MS-Office365-Filtering-Correlation-Id: cf693597-1e4b-45c6-8285-08df5ba6ab37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|261022115727099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: z9R1nCeZdIKPcq8KMM2lvWwMbJTZlDmdJTUUsULDJPQfGdNKs914Vsxk8pmb5maXuK7Pz2sYvUTlFqu7O9+DSSeg4O5sbtFNKF8VwaehLkSfFyOC00ktrBWUBBkq8jYSC0uCM/7o+JcQLCTPUEkNAbAvnVIyOpCz3DXYpnPQ5uPXBKqPQf2QHPK9tcFu4OR8m/M6EW82KqNUp7lTaSS/IvIHBh8u0Gn6fzQl4PjbDnPsj/jbFS5AvgfnBZQK0N6ze1qCoC3g5yaqRoyfjt/922d+HjGATsrgUfIsICpCRBXpYdJkvWo/4vBugv532PFP0YERsGqufv0DNC5mLmH1wIa8Gw9Qiey9ac14t0/mXUwF8PI6Og7sjRoO7crRA4bUjJC6j2MkD6vL9lND3FCyEVC9OKoeXflxYoM96v3imgd7ZCA38GhnVuH2VSARW5/0BXZWOOcUmQ5TK8Zvlp9XksIjOXO/rFYBWfmNUqFw9I3lCbAHWdFkLzIS94hKdsMSYbP//qYEzusC4Em/1QisnusvV0cMlWWtP9eEC1iw7BnSoZfwcQlRdqpHF/siie4CCLPVYGAl+0W6LYJtofbh8jwbqBq4mOtrtkGvIT73a8EcfkWWfNe4Hr1SWhWTLsVWnbLZXzlMaWEXwvsCNfv6xjHuvUW3kHx35/UggQl5pkI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022115727099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bg4ct/EGOuWvEN9+51G3JU6r4GgXwD5QCBuGu/49wjY8/9kxD6nPuIPzOk2L?=
 =?us-ascii?Q?tdg+rv9u45t5RrFwgmaB5eTEu1msaK6gaoY0WnhP+fOhXIqNxHS4iggbNOpE?=
 =?us-ascii?Q?m44tU6gxaKsrGoHOaRmdQD5xdfZCPlRp0agJFLpjvtcHmNr5NFKDCyzsSMSY?=
 =?us-ascii?Q?InBCkVFbceQnnc3E63jWDFi4Lqy0tILeAwR0baYd+kWDRbJcU611aZUe4WHo?=
 =?us-ascii?Q?RwEudAzSSL41kSwE7aeCl7lBNQmPzEuZDGo0aMnI7NedbBx2gEIhaykKCNq5?=
 =?us-ascii?Q?q2psKZSUlGYpYYH1x5I3IJefOnk7QxWOBtQhM5aoBnNuIhinPzFHAwCn+kEA?=
 =?us-ascii?Q?DxiafPgtSDmfW8Xt9GM5SnhyvzBh8obO1Ik103o+GKhACckrbGTTJHoX7TyW?=
 =?us-ascii?Q?QrcrJVZ7zD7XunbTrgP7KSea3AUAZoFoS2/Rj7qt7ku8+EV79hcRIWoPSdei?=
 =?us-ascii?Q?oWaPNGvhgBlRdHWSLqH+mU9959TnxvxHL2l77/IesU3Q50zp2N1tza/48/9P?=
 =?us-ascii?Q?zLVu4Uypt55ywgKVYVvzfQzuddiINnRmgyqOyoQnSsHtJBSVJ++RqthYdqM7?=
 =?us-ascii?Q?k878qJe9/4dWo1ERSp5M6pI2vR+whb9fseYR9yq+16Im6eV1ir9NFFYhvXrr?=
 =?us-ascii?Q?MdpDluZz9UrKG9Jd1mZWffFbQZvsHZN4FWbvRbmiy9T0ItzSUkXUSW2iC1AJ?=
 =?us-ascii?Q?WGa4zs74OIRxufDX4YnrtDFBt+vCf+znFRqFjA6OWL072NGaZlMkDWa7l3UH?=
 =?us-ascii?Q?P/vNumpp+GtwS+xLV5ahja3nT4IIDnXgCuqRYIIitmGnnkZVGOT2jvE/BRZx?=
 =?us-ascii?Q?Z4a4+2/j/xBrN0xYY8MY/E5dHJdxNefxxnB8O7AFf52tdqqYNIRij6d1Cbnb?=
 =?us-ascii?Q?5Ro8hq5JiRoG9aU/u06c6vSKhrVl2Er0LutIW3ZRXhL8auJVS2sgmijkdHnc?=
 =?us-ascii?Q?D96KGLx6178UVENeywmKb8TkjAvpU9xGV4kiGVtpVs1O8by3PVR3ZJWD5XKz?=
 =?us-ascii?Q?qrPCXEsiPDDJoXliCKa029rW5cyapt92MF2f4jFjrTHFSkZ5f4Cpxs2gAMf/?=
 =?us-ascii?Q?N7UQZMCBBbMDoSrq0fdU5ppOKcZyFmU3OJjJWXSQrBA67cEOIcdeZ3lR+86E?=
 =?us-ascii?Q?EeOS13/kfX96yI7yBaM0m+TyMXQiDbttXZqdV5+6ZHis+NSR4LwsBcjfmw3T?=
 =?us-ascii?Q?N1G27ipRG/9cTdy9eb1cmgaU/m7gV9HbaLn0/UOa+avK4qUXcHq7YP+IgtpQ?=
 =?us-ascii?Q?HfxDafiVXJAiczgT6A5LrfXD22MYCz6PZA3L5ub1dZsWyBhOAzY+yyvJIhqn?=
 =?us-ascii?Q?hSIVu+7+5oW+dfyTSf65jHQcBotarmJAyJl5woba93wCl9mN+YPZ2dYFRzey?=
 =?us-ascii?Q?BS5+gSOGa1x95VGn1kI+ajCo5CclIg1AhmlwXf4Tnk5kydu4s9/e0+AF+v3Q?=
 =?us-ascii?Q?BFBtfHpZm/tXvlfzrDPTsj2JU+yiujZurGQTSOJP02JuAP8HL/VbMF1DlL+N?=
 =?us-ascii?Q?nCPHa461WWOcEO/AZhBvq2Nrlda2qHgJc1ZAEHi2GPnFlRPBoN+jupILBZq8?=
 =?us-ascii?Q?Ytb9a+hJf1qL7XhYY3tuQsVIYYnyJgmO+pY0X5QrDkgr87mZ0XokqwzgA6F1?=
 =?us-ascii?Q?QlUpUhPlsoztS+OIjVnJIYY4tGqZdill3TPl64MFiW0l9Y8OQhCcgNII9rc7?=
 =?us-ascii?Q?Lt81RuexV6imGSJ3MFxN+BoFEBCgNg2mx9tBbF8w9cHI9IcL0+lAuaPGKy9x?=
 =?us-ascii?Q?F9xhd40Tzg=3D=3D?=
X-Exchange-RoutingPolicyChecked: gY1BXCgoqONbPxiGOYYh8j2Lf79zM1hzGA1fm6xSuZKdiQIgd/44H8kOHubTFo+yLkMm1K+hX1eLDfcR+RAC6JLeqUrghs1rYL5cfLt9s14P4ZqCZ5jbKRS1BXMogydoUvuWSMjGyzpSVF0t3xRLKHCBGjaXDvcDdUVBic9dnWPNAnX+8v89CWe0bHh9RgcSqgYpg0cDHaECp7CtVt6dHg0jL83MSA4a6fzG0H+u1pvyQwsVxd05Pjb9gGWkgKaWqhULKd4Vj8EapqQ6IAmd4/eWHb6e9i+RzfdGoe8RAjUrsJgPldX63FiRmsAJiBXXwFwyPrcfQ60lS4unDmkalg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cf693597-1e4b-45c6-8285-08df5ba6ab37
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:10.8340 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zK/SHI+sZsPKgjG0huINyEMaOHWRme/qfM8SluFZ2AO+X7jHUmeiVZtN8JeGZyQY4KTM9EwE8gizVe1GhRDmsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8106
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

