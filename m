Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626DA606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gIl8E9U4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A61E10F482;
	Tue, 15 Dec 2026 03:36:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8335410F1BC
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305778; x=1828841778;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=KL45B4rr+1rlThmy7Zw18APt4VX8oTrCq/nAh+JslhQ=;
 b=gIl8E9U4HIO/BrfWVDXGMoI1mpLPjZJyvkAYZ/dbRM6Apcr4SKRLb7wX
 UcFAw4geeD8dp6soO3QsUmWVAnwZzjzQj0O4h725t76EabUQ3EPLooFfF
 w8xibPgbZUBscRg74sKO6GYol7EU2xJL7nz7pw0jIpEuZO9ahtMHtAMPF
 0I9Da5kovB1GypS0eAUY6DS0DIDz8a0sSwgV3T7I/MAfPmmYQdUxgsgYG
 n1AdpbabBKQr7/M1aFPqRsO43+WvGTCzbeJ6q5Hc+M9Am0xASj/Umdukd
 b2zu9TuxWg7mSIOxLpvrglkFPjn6qDWgmMSGIW0SYCQn+ktr3B4ofaj1T g==;
X-CSE-ConnectionGUID: p9dj0BzkRjK4UAaO5Cz9hA==
X-CSE-MsgGUID: OZdyHpfnTt2tU7SAnTFZqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6366241"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6366241"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:18 -0800
X-CSE-ConnectionGUID: cZXea5jxTGe2GbkXp5FLnA==
X-CSE-MsgGUID: QhP/kTryTEei88XGDFehPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="18833264"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:18 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:16 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:36:16 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vdXY9/cbqzkJpYwoXwMldze88yM9Od2SpPt/FvHk8/wuz7tqncq+EnsHyLPMX1MW1hzW6NN7nzHfJ42buwHhaLS4Qpi0SuLBZVcAWDGHzw/j7tKISesQJ8gl5GpPtY98itq1csvKVuSO6h63eXW+Cn4R+Rtrz7jgbq8Bx9V3ox5hJcnfsu4kixo1C5lYfFFAQbLR+iz6uhzkm07fiAvSLMYMu/wJcAsT3mQKIjH7Lhm4v1Sh5KmmUESKu4KLlM5//baMBEAXVKMQdgxpi7v7rOtzHnpMwgwgVU8sozCwpcgLRoVk/eAAfzieMxG/3Y5mWPwHdPHxlJdCI9w3JG6JZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KL45B4rr+1rlThmy7Zw18APt4VX8oTrCq/nAh+JslhQ=;
 b=iGxh5Ddau9A/SkwbUFXUUbiwlXbzkvo7B9LAQOMhkiItJrNXMPHdNDufHWgOUGWqvqNqeBJ4RU1JC6I4pqn6DorG3hVnBLMtWp2js3JmF0fjfCSFfsKkj+BSCio6rlos3r6z3uvXV3MTMMGlHphsy0DKwRX7SM/XJ5GeetRELdkQHUJ7feV+EU4hBH0xzfwovTeYgId2JwLjgOqO9OpF6EKCL+lhaaFOIQc3iXTkm8H0xj5Fe4hA7MURLMVTG/yDUkQFioe3Sf3LE1dCUMbp2rh3zxHvElbC2lJVuGW1Wk7+luOf4ms5tfbZUwr/qayAoOmjyW19OI/+2ZA7f8gx1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:36:14 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:36:14 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 14/14] drm/xe/debugfs: Only show the BMG G7 residency where
 the PMT telemetry has it
Date: Mon, 14 Dec 2026 22:35:47 -0500
Message-ID: <20261215033532.2970763-30-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0027.namprd04.prod.outlook.com
 (2603:10b6:a03:217::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: cf562ecd-3a16-48f9-8ee9-08df5a5c9190
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: 9yesNDWIAE7Cq0V8zYzBJXipwTR7QIgcLXo/8o/8fS8mqtuDpenlAaYMgyC7TS2QcUEu8u5MEzdv531ZQT4TrCpSNrrMDzzXaGY6ufeUanMwDyI4l6WHkRaqQDENOVeEHBpOnI5JNvHcLzppebmMeG4cFDP+y9JNkU5wS4CXzarbbfarGMCdii5H1AdnX3xoT9NYXMVklcLnR+GV9PJAfwlaqWitIvPK3VfBaytyWEYjbg/79JgjnIVgcNBxx2RcS05fvw0Ul/GheKfl6yFwrbo7IbKKiDkrQcOY7gNQ4Av02WRQNeEgya/bN2hgkhDyvwoBOUXNx4dZLp7cGz3y//81BPmGGQtRbMLe9kvI0mHi60YcrNX+Y228gTRTeJLcHFvf4aWy5Vgy2BrPLX/a2NtZ7w4Qn/xD87lFURj2N+pN2smMRreecUQ3xWIKhHJkyOL4OcGTLxWV3zvRQ8/VbyTYvmToJ4Jq6V3k8MLmgyIDwrFCH7PAoQhRfMZ8s+quyIgK07JQ+u617g0Fc0KDETac8uvvYNvWpUeF9OF9o7ZnNJBSTxwDWwJH+rFa9FipDApY0YlpGyRyLsIFHXxBt/5U0IraSQ8wI2CeAF1STAKOhEmaqQpcJC77fNvKsTEgRoiCfJfEstGDJHcp6RIHXmiJHHTtaG8NcFnUajiNgHM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(6133799003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Psayol4w8IgYeMw7+LuDKf6tZ3/pLb4orkkWImVBIuo6eNk0e8/PqsSkMw7z?=
 =?us-ascii?Q?gB4YHGoG3fIJYX5I46Y6I2OmEA3BXRo2yvSNLieukTNQn0btKpHjrzdPvBfM?=
 =?us-ascii?Q?F5Y0iOxBrC0CmOy5Bsnof/k6p80W/Ih2Jr5fTuEoyWZACiRUOJVMZKvQB2YD?=
 =?us-ascii?Q?/WLoKCUSNQYnec4zcnn8ih1M/8pvjjAOhWEfcBpGowOKSkzhKNkCB1SjHhMn?=
 =?us-ascii?Q?BeJ3e10Gh72afnvTz4IetxfRsqHiCihCZh1J7B/yTG1xLe6LEjaoyxGHh5tY?=
 =?us-ascii?Q?An8mPzlDrA50nKfHU4Xedftt/uj943Cb6lXI7chyB8TDrAw7k8AWzXtPmdlc?=
 =?us-ascii?Q?y0FiUbh41jIEwqjTTIpYmdqQO5Mlsz2rWU/597URZj0D7dolMccM9EyyNX9s?=
 =?us-ascii?Q?7Nl/pfqebKFx20xC5Ma6MJuWbFjN0T0Rib8pyq6+5phUZSSzNQa6B+8IeqME?=
 =?us-ascii?Q?rSKJ/SeZ8v9D7W1VI7FMWQ66iHFrniVPgEdu2bHpg7Dh/qLZD+VODxFK9gG4?=
 =?us-ascii?Q?faRmMR9ZiyJ3sU2WGNOf+g4bFtQ1vOR9xk3XG5+HAyTa/v0GL7zxS7UtsvYo?=
 =?us-ascii?Q?hryAwTn8grVnlqqi+nCyJ1q1ORLEOg9U/C9U9brtJLyBbctoaxsQI1YqwEhz?=
 =?us-ascii?Q?J2JQVXidVaXq42j79IoBMlV6LpxxGiLPr9QRCOJc+wHOZQvVtGWfCztUFw/V?=
 =?us-ascii?Q?RZ8AIucKdUS0qXx6HEINIP908Wsf0xbQlfSt0C/IppyGefAZ1gJCRAYcSTCb?=
 =?us-ascii?Q?B+ukMDe8j725ypxh3uhWm9vl0AtW/29woQlYzSsKo+KS4KWHST2qzwVParWJ?=
 =?us-ascii?Q?MhvCwE76wB8WFPOD02RhCnL76hkmyDExTbF+u4LuDP/rRWDSAUMHgkvwD9l3?=
 =?us-ascii?Q?jzU/V7ooaIZcOVF+deuvJerKEg+rTdG2S/IDg7pIpz5IAfgHF5n8Hswow/35?=
 =?us-ascii?Q?kDIAiieGrPn/SxzqFkyVqddrRYHpesRRg8u6qCmuh75QN+tcL8Wd8tTAUiri?=
 =?us-ascii?Q?jcoBrxhbGE5vmxMYdz+PBUWJh/9apeCilsOOrx72qz08KtDvEJYG0Txaeo3o?=
 =?us-ascii?Q?2nZnVzk+XKvVDnr0cYPOpNX5lOEk77IgUalQX7/TStqlr8IP9Z8ygytdzJ8u?=
 =?us-ascii?Q?CoryX1aGftDBkFbHHDJNavFQOZzgTJsRjePtZkLh2NO8SgtjQk03/VPvt6zW?=
 =?us-ascii?Q?wu9kE3ZATKI59K1wUgSndGa70802t5CKB75IHL9oYtIbtAjNWcf5zrqxQzn3?=
 =?us-ascii?Q?bSlg0PsaOQ7wIj8ybZ+2e41ulYn7V+CZiz5P0wpLsNMdsjXBBQNu3mz8rvdN?=
 =?us-ascii?Q?SsEH5rMC/uLSFRSnLkV3iCSCMRR5B13+cF4pbhhXdNIq1FECX/tmKJPw+QFJ?=
 =?us-ascii?Q?xH/+sAs+m1QGN5Ib5DUcGq9P9ic5NgEfq1qZIBpKd5wvJDfWfk7vaosEprG8?=
 =?us-ascii?Q?pDLLZ33nJ0orK0jOzX5WqXothpS2qaSCMH4xkHF69BUcf43tKti7svyFyAB4?=
 =?us-ascii?Q?SCyw2fn+kfuRmBac1hE1L02JQZfMWEVuPQKSNhDXaJAXIPtpW80+QpraxzfJ?=
 =?us-ascii?Q?taRGxQExWgKWOSYExxAX7HV5zFU0btbBWAPm6nZC3Impd0g8QMDjxRwZHZek?=
 =?us-ascii?Q?xUEt41CsjR09nLbPS6LJl7vkAFcYy0eNpYHNPgf/TycdXTTXudILdLgY0YgZ?=
 =?us-ascii?Q?qxFAqBnivHtdp2bW33FqZLKXLQDnghkZtZc7GpfNvyeJ7iIcNwSVdVWgS4rW?=
 =?us-ascii?Q?MxNwIilELA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Cv+ntFv5xatP62btMoyrdlgzIAFvpbzLxoORq23DMHbF175a2HvgRr0tXQ8iSTpZMrxYNog9s6SQ+sjs3iLBC8PpysgugQGT+XS0i2wN4J/hjwo3nLD7IAGzUlvFBc8K3rRsUf7KlohStTi109w7mpqw9bK4Rk5tFiWeCuSOrZ8S32puMAF2ujGUvpZzA7aY7xlKqEQljGd0N3QMlxj64il9qUFTHvFccqflrqDPkSn9hUBCODNfNksyQbuhWfFSxJGtxKkyrSvdcQTW42K9q03x25fXkRbSxL3qJwHkQDGPWT7dmywr46V9fcrSXHtmd6H/s5K38GozoU85FqNRrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: cf562ecd-3a16-48f9-8ee9-08df5a5c9190
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:36:14.0441 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B6RDYVEWBoTYyLo0xMMUbeLpNr2sZStnh/4qrYM5cH4IS+ZKC+BSc0SmUaTR78z/72mJ/Jh5Mt1qg96tkQLW7w==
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
index b7efd8132f81..7488c81d2547 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -797,8 +797,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
@@ -818,8 +816,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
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

