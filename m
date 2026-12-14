Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631AF606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SzrSCXor
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A66A10FA66;
	Mon, 14 Dec 2026 20:31:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E020410FA5F
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280278; x=1828816278;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=1+gZNgLXgyLWI0f7FnCRHDV5+XcNW6nP1A7X+8f4FQ8=;
 b=SzrSCXorc2CGu0BqrFqUTv2lgjwoUM+6U4NBGDzDs64+E4+cOZ4kDkDD
 skEoldz4ezXPP3XSzjbuMPsmMllS7eh0hSNmaQxm5siWcTKMxmjQB62J1
 I9gHrumdEtesMRD3y/xem9JNWdDzxAA2tqpJjGbSjmqCC6SIECc/zEH36
 avMavc/IS+4Qqz3H+QaMu0KMo9L3zhShgoT30k9yIxoy1XMTd2Qlho518
 bEJ45kKorYcqKoiiU7s9zS8kfZYJ8X6De2Y20ao8f+RyZz4Qjze+fI33o
 95GnDlDJWIJqFOLdLCne/WshJ1StNkimJJsDwhjhl24D9z+bJA94/SGU9 g==;
X-CSE-ConnectionGUID: KBjDEGjrRtuL1Dv1Xqfn9Q==
X-CSE-MsgGUID: YPq8rEodS1agbog3jwzHMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6351467"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6351467"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:16 -0800
X-CSE-ConnectionGUID: fp6ewoOhSY+xKZ1R/MSubg==
X-CSE-MsgGUID: gFzeqMkoQDyDGtldIY6McQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18479171"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:14 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:31:14 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.45) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u11ZfV3v0kxba0n7p0EbSCBeWjiZT88GIdw1tUe04DggC6gQxi2e0m+VF53k6j037n91kvQZqwLQQjwSYgldn6wU1J5RQzyHRXvFZUlCZG5qkar2czrb2W8ojk9QqtzTnBOhrO2T1Dd2jRSrOBPvneZsTmEgcRyBUVnjd6Sp/EKdnQQ7euyz2EL3cICeWucwWVD1iisBlwZZ/8QXkBpo3GEkJOTaxsZg3kg/QL2BtgchCizTw0/Y3Zn14LV588KqgcyifP/iK/q04SWf9/B1f0JUI0LIOOd5f+BQXRKQnMEnYXhhDlDFB5Yb2ui1rMeIfET4e0xJ7cbH6upYMmdRYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1+gZNgLXgyLWI0f7FnCRHDV5+XcNW6nP1A7X+8f4FQ8=;
 b=Um+rx+SdWWWK9Yx++pAS+qNecTvjHMlbRMTIIs23DlrHpClD/ks4Og3FUN01ackkJgQ1SQNv1vPhLaBcqxBuug+o53YpUvSKLgY1hwBa/rBgTl4ahTZTJCTHrx42apWNxTnkvSWE5go1Zxv1X3MPtVrAWzTSgrZKHlEYuF9y4deIyR3n8W+/zQYJL4Rlvi/atonQH6dTqhYr9XKFnWBBrBZ8IT+yVY8+jxoWwbSkQ+AMPhH2aF2atTZwWUnJ8UG1EzZjI1AqjH4/M0IsKFAJRip11SkLcK7VsSWPYbgW9yiLzBaEWSXwPLV3JSOtMQlc8SjMwZUbZwnJWKWgxMDOkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB5921.namprd11.prod.outlook.com (2603:10b6:806:22a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 20:31:06 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:31:06 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 12/13] drm/xe/hwmon: Do not read the BMG energy where the
 PMT telemetry has none
Date: Mon, 14 Dec 2026 15:28:18 -0500
Message-ID: <20261214202805.1739731-27-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0213.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB5921:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fe0c322-5084-429d-3e22-08df5a212d76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: RKGdhrWDJE93segMvMWpwMM5a1NINtU7JBAonsC704j3S9WfogV9Xpf4vt6MUoYBOgasb+DCuznofoYV0r66kTCMkt5OGJsPlmwQAiLjU6ygVLi4XY6bh/WcaYchGQlJ9a58oPmJ1jX6rlcvbj1T0kxNuk41JpdeIwbj3ztwlNkdC0mRYyEGwvbhfSo0F+s9o2Q9nzSAC6RKqptL5qZao/gaUZuy2clfBq9QK+ZwXg3RDl5d6QTRdDPW3QUotsLORNtoZJ+wkYcqRcZp6c81VO0zmvvg24zdilw/qBUgmZQZ7VhlJIlZErUar5xYU49ALF1uRAfLozwM25qCmHLDvoQyLj5GK5qTUf6nXmxhQ7xMjg76pQjnX0VBdNd6pZYAg5HJw66vEun/e23D/72xd36vfqHZrsqGez+vnLHfusYKCdQfbnKEJqiuU+3yvMG9RLt46G9M6MWiTDOd5K0Q2lataJsJhFY9H5UsjvUs4S0mNEkLr2okaPcu0VHF8p58PdcrYilqEe25SH5mf+Is1pclKVe3+BiMJopZBqzcuiqxjb/JR2LhaAYqdl45saqhrSPlKgLNok+wx0CokaJFuoPdLpXXkPpDCwwYn+5Qm0E/IP+onDc58Ih4DnzL+9o185wg4YXmA5SQ5J8eJC9mLGY/7nMUaNgsv5LDr/2aj4E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(5023799004)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fB4K8/fSWyNnNtMk87b+UZjNebDVPOHPsEG0MLylauSpN1pCPd3yiykesdKv?=
 =?us-ascii?Q?u+8nyBau93Gkym9r5iW5kNRpNj8CRm5JsdiJA0NWn6KxZxwyM5LXe0+QAtut?=
 =?us-ascii?Q?/Dlti6J1VcyVP9brYU9BaMg5J9GIDkD/SxUx1iKPtFzZAKMrhJVWIeIwmnpx?=
 =?us-ascii?Q?IZwfxMgkspWiM17HUvn4D8ZK2hIAXbk44LpcZeAYP2xvOCC/UnII2OPq7Ov8?=
 =?us-ascii?Q?ugTsQ4/QA3dQmgRPG1mnJvGF20QnTPmXRZSWgB1PKcxLSUoIhXHucJz3DwcD?=
 =?us-ascii?Q?Qrjz9SWruuvObio7lBL2wEWTIQnz5H9xX3lY2FZzAGb7aNtklnVsWg7+XvJ+?=
 =?us-ascii?Q?UK+UMymoNQX/MX1r+VmrESN4cgzbIQ9Fgz3ACQy8YN0GKNAvNDee3dTZcLK4?=
 =?us-ascii?Q?sSnBu6rLgZCC9ZaJ8o8eKQhQyGEAWyfGxh0+gPQr6p27FriXZX6HtUTWphAA?=
 =?us-ascii?Q?ZHcqIR9qutL4lhzRRCsQGgOqxrq9QPeOSJC38qJw+HtTzJEkj6gYWEyA+06i?=
 =?us-ascii?Q?7xVp1nDVM9pCJG2GCEbYBKsA2galoLgQMc3R33u9Wh7IUO8Gpo2pV/uK7kb1?=
 =?us-ascii?Q?ODO1jOgoQmH9FuRAlsq9+Hx1HcF28JdtXozTpc5Mge92diM85nBRe8G2pYIs?=
 =?us-ascii?Q?i6FFzmtfLN2toF91Yp9447+2wp9f2a1vbUjkSGzJ8R6lznlDv5V5eSMEkojJ?=
 =?us-ascii?Q?/JKkRlgU+TzXriY2lbVeTetpKA+2iEY07Ly+4BL87JJqVWz/YV8zXqPseQEU?=
 =?us-ascii?Q?TttxGxs+/7kV3Ma3yHamQMUa5HrfI95vaZE6PlkrK/e5S7gbS+a+t9alUChm?=
 =?us-ascii?Q?u16gVzdxtAcMxxRN8oNL7afsdAVykHSkaZ4X+cjvrzkGMI1IZ4pcQjyOCBX4?=
 =?us-ascii?Q?YTBPT8g9RGMqeOW4vi7+a7aft3zuLFnuvC8IQy/70DtiR9JRPIyuHdSMBBc8?=
 =?us-ascii?Q?q49qzJARYVX4SC6b61PexZhaTBEB5mUuF44X/krNwT0vD3kwKRF0Skw+/lJU?=
 =?us-ascii?Q?QbD+Ld8eS5EOq1PcY/6JFUkIfPMijVgAHEamW6nHYjQA+9Hhfo0CnMis5W9P?=
 =?us-ascii?Q?PyFaNVdexX3jf/gOeg5kdn8767XOy50fiUg5nyrcFtCcG5G9zj9oVX2BjZuR?=
 =?us-ascii?Q?hxfH88kM1xG7JRfL3PWCIR+qK+W/qAC1pcwhAzaBBt1bx+Zmvu98dCNxUWC5?=
 =?us-ascii?Q?7n0MvWAKlRBKgh/Gwy1l6kconGFtlInluSy+Bdo8uAB7rIehLhtg+rNgXXze?=
 =?us-ascii?Q?uU+b72G464FO9DqAs/xbs/l7XQeNPbvAmdRmWlhhmtto21VVWjO+NTDQ67dz?=
 =?us-ascii?Q?Z0uZRw3H4PbQvn7o4WOH/8JYo8zXzRY9QmFi3U1e/XhqZW0etBIgQIKAkwYY?=
 =?us-ascii?Q?mDcUUajV1IGGnCjVkKZinU4xnKnRDm4aZ9lKc1Nh2kryzO0zHn0G0t8KcNwv?=
 =?us-ascii?Q?aeJkmkCmRrJcOdizUm4IY3Uzs9arpaOWgsuhTmf0URlBxn1g/gha1tiELju0?=
 =?us-ascii?Q?FYIX4NRopkZmsjip/wkL/BGmohdVV5oO0yY/xrtoV8047hyUv1gkU3VD2Hjz?=
 =?us-ascii?Q?JLmnE9XRsPGwGYG4H0FUc3Xjn8kvgwz2ERFSD+yVpab9PU4wxF7CnjyMgwlx?=
 =?us-ascii?Q?IFYrVeuvGK/G8r8Nw3lYrpyqgyTrF5Ux2YTwKrUvM3FcXJdLKdW7PPtOBhaB?=
 =?us-ascii?Q?xWFlASKUVTZXnhE5VLRTPuKfZ6lY5044gI7nG58jzD4cQm8830gtm0EKzpAj?=
 =?us-ascii?Q?uWahuMagyg=3D=3D?=
X-Exchange-RoutingPolicyChecked: MTE9kQ4TfbNebBM+MnWvHSiKl3QZcVZcSiqUDKAoIH/qWQcsFqgahvD/pn7Mljz+zuAXqZ99GXAEf+wk9eWd/beY07P6BnbPhL7pW7FlWGJP2A3RXeNyfGeO4gAKF1ZvH8naxogPrdjTbr4HQfa+m9B3s7i3GtzuVCMVvv0LcqMJMq/qQrDYZoVegZ8t0bYmkAXTY/UUxKq1zebInfK5oGuCnc0/JAiaTvhH6eYxiawVJbGdvYT4UzuKntlzSKGISUmICt60Z2UmND2qQ8vOOPArQI5U9ndNUVFP13ZppcdYqfJd0MW1w+3BZtAhc4iiV6Akl6kqX8DWkgSPVFW15Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fe0c322-5084-429d-3e22-08df5a212d76
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:31:05.4765 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NH1t23fYlYtsbjWhpn5okjQ5eGbzUF+q/TEq+G5FV8s2Kb3J0WrZSzjmTcma8B/amsdMJawyR83ICpjnuHVRig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5921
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

The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
energy samples: where the energy is read, it has ADM_FREQUENCY and other
ADM samples. The energy attributes are only hidden there because those
samples happen to read as 0 at probe, and would show them otherwise.

Leave the energy out of the definition of that telemetry, so the energy
read returns -ENOENT there, and do not warn about it.

Behavior change: on BMG with the first PUNIT telemetry, the energy
attributes are never shown, instead of being shown if the ADM samples
read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
where the energy is defined.

v2 (Rodrigo+LLM):
 - Log at debug level when the telemetry has no energy (Karthik).

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 0c5405d3aa4a ("drm/xe/hwmon: Read energy status from PMT")
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 6 +++++-
 drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 767c6b29e114..4fecb479a7e1 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -809,7 +809,11 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 					 XE_PMT_ACCUM_PACKAGE_ENERGY :
 					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
 		if (ret) {
-			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
+			if (ret == -ENOENT)
+				drm_dbg(&hwmon->xe->drm, "PMT telemetry of the device has no energy\n");
+			else
+				drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n",
+					 ret);
 			*energy = 0;
 			return ret;
 		}
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 20cc26ef7929..c6001eafefa4 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -778,9 +778,6 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
-	/* Not in this revision, which has the ADM_* samples there */
-	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
-	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-- 
2.56.0

