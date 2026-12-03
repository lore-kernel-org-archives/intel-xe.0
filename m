Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC9D606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d/dR63ns
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 846E9112B97;
	Thu,  3 Dec 2026 20:11:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98952112B97
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328658; x=1827864658;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ihv7Z7zzBGkvAfWdckJuzhRtRzkRWiOo5ot8hs+ZzXQ=;
 b=d/dR63nsUG0JtZ2qZYcDJXv755pDgZZOGFXaUFAw4mbxwPdi0bjVL2BH
 Iv+2Ld8rjkxilj2ee0wFAQrf1YXYMTM2mYxsuIKkmzNbckgKMArrGEzfD
 cYRibuZl/j6EJ3rxxVX8vLIVZ7guOAuhbRnNj0bz4BkNiDUhABGSQwki9
 RX8JAW9A5uW2cqluyhJByobl1BnPPJUOiB9Yeixsx6GbYhPpEBYWbeUPE
 jdZl/uezZBxt0FtvwdyG05JRaC+nDkKjcMxFf0iuMLDHs9nUn0u7Mq8kU
 F7kjZ1bzZjexFI+EDSzLsAUYNGV44aAKzZrhV6EOZWC/6djlupvIir+Bx A==;
X-CSE-ConnectionGUID: bZ4GuwJpRZyNN6uTyhbwKw==
X-CSE-MsgGUID: IvE2nUL4QpWQBmw9vcw2IA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5158900"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5158900"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:57 -0800
X-CSE-ConnectionGUID: Q+Q2sFRVQeOzv9l0VPxaeQ==
X-CSE-MsgGUID: 5FsnpcpWSQaurQqWAjkAkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15551673"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:56 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t8kaEwhqRKtoqHyVphQmsgCPLSUQuVRnkfHPuybOaGROcbbhZZrjyfJgkb2QPQEBFZXv9DoNJ8q+Z+e47FyzkTH8NfjXqC88Dvyg5z1HFf5NMZuEH9dTWb5/6nDL9gSJRyB0aEJOQhXp/qik63HMIWBCQ6MSo2KEWOHsZaV1J1aIrbamEK7lzCaaDK7gzeiURXKk4wrtjbwfeg5E2BU87kTlcGO6oIxCt2FAcgUnkjdoeXG9MJxMLR+JTK+uDh5y1gzkkOrZz5Lzw92oKT9G5/06/RlzrRzR3q3u0wdig0x9vlmohrSrE5OEc926+TKXZ2xQdwr8NR288OCst4aSwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ihv7Z7zzBGkvAfWdckJuzhRtRzkRWiOo5ot8hs+ZzXQ=;
 b=rce0WJ61c1amQ3RLCSPdNUudg7iRdZHd53Yp10hHPYQY+PPde8cxw6bh+VCHyms65W0n125+/TBGHcRxGgcLVAUfEzoB4JpMIFbp22qJOGQrzkhTQ3x8aifndEbwmY9B7ndw8POGwJFl8V9rk6/z0tGnYMl8TbSBmdgAwieW1iqd0xGAR6FGmR+qkFJOCu1U+XC0wGqcVkBodgHiEaYqgSWv7cXS3p0l/wYf22dFYP8HuZwt+oiEe800WX4VAZY08+MhjUHsKZs2i4pTWxLZ4zZuyyCMz7AZ6tm25X30Y6mqhbk75Lnn0h3DxXjDyX2dcO1pVWSOQKniBN6xm8TVNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:48 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:48 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 13/15] drm/xe/debugfs: Only show the BMG G7 residency where
 the PMT telemetry has it
Date: Thu,  3 Dec 2026 15:10:17 -0500
Message-ID: <20261203201003.2301159-30-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P220CA0042.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32b::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bc63b5d-3ecb-43b5-7bc6-08df51798581
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|10067099003|56012099006|11063799006|261026121527099003|261021121427099003|261009223027099003|5023799004|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: oP9nicczaUIMAL7x6RJhTnRWipR6qD4tZD7itrVBAhmduAzoCLDE/n+PLTDDKOJHrTzpMpmnDOpq0wft2Y0wmj6XRtKQz5MzKaV1Gfen81n2HoC3scY1Vh/TX5feYi3+uWrdEXYre9ZBoriJo5soFas3Jsn2TrprmxjFeafXKnZxC6JzudFAu+cXhqUCNwYWAsRcGFrL6HGhRywcdOnAQvrqL4zxN6KBioAfXA339HPUGXzIcsgkBGBQUqDqG+2HPqxPOUzHxDIkl8FIzhGjHR0fx3bhFVF84ILeHRF1tETh8ByDWsZYax1I1tYryiBC8IRUplWb9ac7o5nUwGIXHFujzlKnHXeaK65IQGYUh3STUKYZ+y6W5TEIkLJzlRfowGA/xoC0o+qT03xC7+W2j7FQhN9eSFnbHREwjnHd4MsSoiFGqy3wOSmODUXNrz03RgUt+L4Wvm2fWV4vMZ7iI4n1/RVlcZOdVF43QJfUj8r+D88wufbzCSxaB2vciPJJGvjf1xcKUVv2U9G9TkldwTvkFbBh3KUB2rUpyBE2uF2GmXFfcJTWhSVcpiQWNH0+tDPPwjmNdyuwfIOCj+h3Jx170ZQsPitVbaUczZMvL4d4uJOedFgQasrALxAr0Hz2x0/SnrfJwymG1t1zOFCqkYn7mpbFRzamu9PSV8WDJy8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261021121427099003)(261009223027099003)(5023799004)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZEw9jGWlSLEuSLQy2znDsDcMu+frhu5r7mRr4ktRMmDykazxWCbWfja/iSd7?=
 =?us-ascii?Q?/yEa3KYVazYcVve/VN3rnmSuxK/ReB4vQoZeeMfV2oXFZfrLirDAO9nTFKj+?=
 =?us-ascii?Q?sk0O1q4L8VYD1UvaN6MgtyRdq6hVjHwScm6+yPAanzowXMI9W63uZI8iNWyV?=
 =?us-ascii?Q?yN8386qT3Ucf5htPv+MZ1JvCFL6VkhxbgjUrv0UxTw4t69Pi7twSQ+OCifEd?=
 =?us-ascii?Q?zx7UDdmoJ4OISymeYtkeZwO1YPrbP1ClMpo/Io7GuBWzOeW5cDiQLzFOaS0/?=
 =?us-ascii?Q?chxsh86/Ksh1O4dlWkesxYUuTEOy4/y1ps44l+K2Y2ISgzsbpKKRO8/lY3Yd?=
 =?us-ascii?Q?+1uvrkPKgft0rvaZfkZ3Y89+R+smVnfZy6Y3OAxe3m6UIuTwY/dzXLFs9ZKb?=
 =?us-ascii?Q?E9f7tTcmW9pebIa39T3k/n4Lo8XHlcHWF7mmQgUm5yysy7GM5Y1S71ysnQsj?=
 =?us-ascii?Q?gSMOnSwIaxXLSDTKC2Cpr71pZ+x8YnpG61jSD62JuwpQS13GJk8gfM980fTz?=
 =?us-ascii?Q?iKX9Qj6Z3Z4nVxAj4HfMyUP5wYR1zHhotQTCPmRix3QWX8Furd+wBHbVkU2g?=
 =?us-ascii?Q?fFWC2M+NYX8hJaHg3SsUjXsR6eWiX1etT/4rJ4mubzs0x9vfJYvN5In8i5nr?=
 =?us-ascii?Q?XYfb3D5Y1roykx6lvx3XUjn+QyqM9LXP81QIDwCvHx7uYSh15IofIqI6HzKp?=
 =?us-ascii?Q?mXwDJL66fCxP1+SRL/AyI2/dGYnVoW+7/dasfC03oFwChgCiZKtQXnSRr+uq?=
 =?us-ascii?Q?bIA+cMK8g1TdPa5zT6oV/ywg3xOIB6mB6qssFg8LpuYGuSgkQDH4EC+FqV2s?=
 =?us-ascii?Q?MEqnNqiVFwZIi3jmDERBfMRV2eNSW1CCyQSLSkbTDVr+lwXMUfvIm6t5FQgr?=
 =?us-ascii?Q?kN6ed2SzOmI3gM2NQ4FfWUMlad0I5cfbU+C96mKVIts5sNoFamxEol9miWiI?=
 =?us-ascii?Q?XBDIvhNl5IRPKZ6T3dnTOPjGDk4q0wtyqBSI9Wj2H7zkb0PzcsPHCKYN03B+?=
 =?us-ascii?Q?r912xIJWPjEi71sudPfSBWXy5fpo7MYLJV1shcTKXfEyc8OAkF9VxnyBeo2z?=
 =?us-ascii?Q?magSwdbvfsJxFweDyp/OS3aWkKsXxD4kxq9JjYJ6lLqBc7rPLk5W09JuwHyj?=
 =?us-ascii?Q?BwDBoGq758Ltk2nbOTRGtWo1+Y9aj2gMIYieu5oXC666m7rRPPCNpYT6HYhY?=
 =?us-ascii?Q?JlEXcErnGnFMfhdtI0byz1psps1PmtnIYncjxe6MBIf4HC1Bj+3XEbogzuW9?=
 =?us-ascii?Q?s91R5yexgz2++cW8vEI40HWQko21dokzSHtHbHEkVHQtGshkpr+A2nsufpV8?=
 =?us-ascii?Q?wglvEqbkb99GfzSNwJtkWNYXbykaELN39T1aKszD7G28Xz17j2TvN+JB4sl8?=
 =?us-ascii?Q?pS0jPWG1+urku5m1ajgkWNONduGBBkcqR+zTNU0dCe3wypEj2drTc0zcddgk?=
 =?us-ascii?Q?zLoH/0hDqO4mn7PSQhhN7EIyJZDqXdr1jcIT6FDt2EYlsv/awTiCOBNg4LzC?=
 =?us-ascii?Q?s9VzcRlZJypqFf3SpxR36Pj0S8t4J6IywByDEGpClz5xRB9pYcZLnLrgjXY5?=
 =?us-ascii?Q?sBYyFGBeKMg0ZPWvnICUyso2DwFJLe4xRp6qNuH2HCdW+UCP/A5stcK7ML5h?=
 =?us-ascii?Q?DoAUDslPv/lQN/wgrDkp+QhyXRKDzyxpCEV24k0eMa76SCu+u1l88VD1WXkG?=
 =?us-ascii?Q?szy737Y49rrk+3o2hcXdmSlzmP1qvODwO6HNL0qvTvAca08eItRUyZFgdOop?=
 =?us-ascii?Q?KTuXuNv+ng=3D=3D?=
X-Exchange-RoutingPolicyChecked: hkFkkLhE4gKe+r8HUr6Qx0F7MBXkq3Q0auvJBCMKD1HI+JDHPA13X+pQ/eOSr4uzX2hPaJWhTwZjFctkhBd+shyk9psz/AHNyZWXVB67qN/hNhvkcuKV77z432IXPS1YEtqW4cJrni8hyOTEfP4UV+zIC+DsBDCYtfFyK8upnwcEe52Mu9VymvrR1Csq+xFpb9R/ZklDLkkZXMzP2tJ+CHSN3r5k0BnMdxhcEdhFJomuRSq1A77hfLXdNCBc2+0P1ax3x/wWz2aoaWikeFBDaB6nhy4Bz6Q91vyHydw0h2j3ys1cpxMocURTeUOk2jlk9NONr2Ht558a6XfBWz2XHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bc63b5d-3ecb-43b5-7bc6-08df51798581
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:48.4999 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GQ3edhAA6zSEZManJB25DvwV0ICpvcu5yxsFN/WQR9kmkuKQB0NSAe7sxa2To1UQBNQ5UnayZh85A9/yvqkVGA==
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

The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
read, the PMT telemetry has ADM_C6_RESIDENCY instead.

Leave the G7 residency out of the definition of the first two, and leave
out of the residencies in debugfs the ones the telemetry of the device
does not have.

Behavior change: on BMG with the first or second PUNIT telemetry,
dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
ADM C6 residency. Nothing changes with the third one.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 2 ++
 drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 174e2893b038..d06b008ec89d 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -156,6 +156,8 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
 	int ret;
 
 	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret == -ENOENT)	/* not in the PMT telemetry of the device */
+		return;
 	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 119a8194548c..6db8733bef83 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -795,8 +795,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
@@ -816,8 +814,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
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

