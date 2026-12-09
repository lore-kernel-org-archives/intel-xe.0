Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A352F606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cDatm9ce
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6420910ECBB;
	Wed,  9 Dec 2026 22:43:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE3CD10E86F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856185; x=1828392185;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=qCYJT0wA9O14mInFfFarcJYUmIjFVc7Wx39Fh4lNxBM=;
 b=cDatm9ce/tHMhYzvu9xtnZcqg86PlbxHABq4zD4bUjeTOjsWj6L1g2dl
 3gpbBGiVQblzsTvbN+lEiB7XCUrA7KpuGxDvlZIm0G0m2TIorn60ifFWh
 ep8absCYiOHGxne+PGFzCCApfzH8+GZKvSh7EcbXHxLZ9bFgRKX34jbOS
 +YFxQalR3x49nUru46F6EYcY1cSEZXs23TSesLW+2X6cXKi4tLaXmHteX
 jZjqSj2rdiRC6xjjZuB/F7XkmCCg2REB/qwUqBsfwyhYXZh9B92t6sTHb
 t5BZD/WeEARuosJLG/abfmnvApALppgO0RvkSlRy/BHIxyRFIh52fIMj0 g==;
X-CSE-ConnectionGUID: TuGNoCaWTcShfnE1ddXjtg==
X-CSE-MsgGUID: ZGq6CvRnR9G7rFBQri+7Tw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5714723"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5714723"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:05 -0800
X-CSE-ConnectionGUID: 0KUKXMUYR9e/k7D1JvXNCg==
X-CSE-MsgGUID: SA5WMPUtSA6pSoZ3qxrWcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198752"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:04 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:03 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.70) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j8bCx0aZpVbrziyO3MvEa2zbdk5SvXF5fLXue5oqKlSfVYAx3XyptCBv0urxLgkeNqj2/RbhLW9ZsNpydcQ8Yw7xWh9ko5V2YPwaess6np+iQyOF6kfOkXQUWAN0ghWhfIU/f/99C9Q3+9SQMCrMNkytJRTH93ug5Xq1uON4vXQARLg6UY5KBzA7dRmiiiiiRiqk8cHQOarsESYLxpgC5uo2wKFHid/DHxMlxfOirUE5yFdxi7aWC9O5WbHKYIHTdG+hup4xwX7fBTQ1/nYtZVPS5i8m817QuhonSeCbMG2aRj62rCJRyX2cKZyt2568L37Ru6he3AGVeSJCqu44OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qCYJT0wA9O14mInFfFarcJYUmIjFVc7Wx39Fh4lNxBM=;
 b=Rx4FUB3wx5AJgk195AIkRef8DyeZ1WhCsZuuP0oJg1O2RlRANyKCFf9XX2cMbe3QWM7ZzbGlIb/gCLw7P2cd2AW7E33ZqmHTvrJcDR12q2/NEhMEfqH8PpBf8DeowLlg+5ba8ANCmM2PezHcPJul7COwHeK4an38/A+bsZujcOtom9KJh768WnfWcUHh9aNTQRLRZEG7uFCVNE2r0BKBJiJ5+Ezf29lcxkUkUo0w24tfBkwmQedTLd+wDVA+HvhYiOYsrJsJLzQjjitDCDLgiuqK1eh0OB6ciy/4mUsFoDdXH5SuH338umUQSjoQJ6tijtMIXgKLzsLWcGoBSAKmDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 22:43:02 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:02 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 04/14] drm/xe/pcode: Use xe_pmt_read() for the pcode version
Date: Wed,  9 Dec 2026 17:42:52 -0500
Message-ID: <20261209224247.164784-20-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0062.namprd03.prod.outlook.com
 (2603:10b6:a03:331::7) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: d75cd301-42fd-4e6f-f512-08df5645c844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|56012099006|261028144727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: V8rs4Xbs2oatR4E9MCm4Cp3Pur2SJVfZz+JgtAVuus9Ycg9mHNTd7ZsOZkWSDsfq61WrMnXV/MB0fALG4MEDC+6JxDwbS8O+xW0KV6tsgMB4J+du5lkVy2khcKGZeViKMQM8LZs0eE0p7J1Irc1k42S4/fNdh8c2alHZoHdWmjadIegJzc3VhOvkIhziaizTOtPlFAJiVHnzjFzx5FY/jqenJStyNFx+vmE4NA2m54uGjzE0nykFq7wEdiCAKM4tzLD4h/cWBHCiSJPlAhVqVgYCNEo1iALeZfnTvtdo40KwW+eYxWtj4laK2XvavUXUvjtLWLqvcfNV25YPLANyHtUN92XlMy+GGJJlTJdI4ie6odWPvQPfdsaGhZCbWj1bZvYfk2FRNdE9lRSuDjNrPsdyqdHtHNIbRKgnzpadnl3Er//SEwlmGGQwHa5RiKQhCztw4SBZqUjTuQ43qbcauEisw239TcVJ5PCyzYaraRY2sWNTHDyYTnDTr+aszjlTlDAaqlGx1y7xRQ1SNF8AEB8YayoK/3cHnpvsR7NY8Rh3sfRpfY+dVE0S2tEOQCA0Tkb0KzXkUzVdvNmsqSJCB57HB+W3GqkDHUSNmCpj8nBIe9h7RNhsJa3X2H9TdHzPwKX+5or2bOO6Bx6pQb1pj2ii80/jtKTa/qguyfnH6jM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?K1YOAu8SjI1L4sJkRC9p93rnVLj2H9BJx5NLU3eVl+znnhWDKofyMmFCyvoi?=
 =?us-ascii?Q?varPVXgZ8O41ONRpi6uRIKOWuFsxL+dZMig4zUgYF7yljRXV32MtZrEYx+yb?=
 =?us-ascii?Q?JPyvw3eHvgReCzQGmk3IcB8kS9dtiEe+CaQFveA9k/BaWAtR226BfCob+wso?=
 =?us-ascii?Q?fTpshPBmxNpYMBalF8vCWm5GyKVkty5uPCgs7IfsP3H1PnIna1aMM/Fjpj04?=
 =?us-ascii?Q?8Np+zTauGecoFQzaQlJMtyyWnQBExMK1FUzLMF9+tD1DtL5PGFkhXSU7kbTi?=
 =?us-ascii?Q?MvHLqH/CzHUYWRidOskbLpmGnHfwB5N6fdpm7Oq/0pP16rMb1j47zYLNGvpr?=
 =?us-ascii?Q?gO4Ok4aoPNXJGy/EwePei+dP6PXAEcdSr+dXUmskjpMIgaS0mgp8n4DC3897?=
 =?us-ascii?Q?lgfReupxluFsvboYM1sDqG61y09rrQoCUH3BRCItxRXVzZ2MoJxA/35yUP8i?=
 =?us-ascii?Q?89BaHnbaRFhSYrRY8j/VQA3tlqmt/1mgTAUpp1d52YrNvE2OF97Zo2WVY0Ui?=
 =?us-ascii?Q?pSHysDqpNqDxKJo/mKhTe/bG3ob0K/h6rZhUEjVsBL0JlrBC8WrLmzxe0xh4?=
 =?us-ascii?Q?JHHRGOlPh3G+Sr+KoEzhYb0edHpRZr+9DgHg6qYSc7nAXQvfAmuAlKEj2tHx?=
 =?us-ascii?Q?M7XsKBe7yy3YcEeC7Wy0WOKDQZu0+soqT84T6w5A81l0VIVvOZP885kUHL1S?=
 =?us-ascii?Q?ucP3wnH5X/PL4So72Bl9K9L1BZkdSfEZLo2cICIhxWY1u+dQiu8Yg7rvqYvm?=
 =?us-ascii?Q?cOcpq6BqffWHMp+lv902Dh5AdEtUUOf2Ml4xUdCetJZKJRRue5LV9a0iyOn+?=
 =?us-ascii?Q?F33laRWW3zozwQset5NYTki2L9r3RWJpaMJbHJIRW5f9wPWTHaB3hU6STasU?=
 =?us-ascii?Q?TToEUO1eIKbqWfmooxB6hKL6ktkFBWoG6zxOG+q/tCMFAqyYFl2r4s3eDy24?=
 =?us-ascii?Q?PF8JYNycr6JHDRId1PXOhXeW/uph5lWP9ZUrIgH8WW/Q/wkUgbRopn6ncSdV?=
 =?us-ascii?Q?AHztAwTxZ++Ty4jjnkEaDK64+vSqFW2IFSPkEqWabUtEnO4J5a5NmkElQFs1?=
 =?us-ascii?Q?tjBQ10nkTMO0FvrkVDKaC3EJ7lPC75jXwwkh5o3pM3gQOPsyX5F9Cr2VBVzS?=
 =?us-ascii?Q?Tok7FFEj9kwpACn2ymksZ6sT695b9gJPRVhHi+yYuMjK2ZHYpkHoN4NI34Zr?=
 =?us-ascii?Q?CxwahFxpJLUnbIanaG9ggUNACXo+jT1uaiExskbiNGTmah2lXA00unEEAg2R?=
 =?us-ascii?Q?0iS9CqZEnm2c6FgQ5i24fjUL242759H6GXk57Vl7ZmmN0QiXwH09WT6MFupu?=
 =?us-ascii?Q?JoyLzJHXKJoSisfUGPR6Y/d3bDNJv4D8NUindr3yiu3P6OXGl/bUMw7yORO+?=
 =?us-ascii?Q?LVyB9pKpWnoAXXREDZ8XhrAhLXC67zruvbgBTxaA2Cmd1xb4Ic03aTWU/W1b?=
 =?us-ascii?Q?oZC3Ockyei7rKHrSbAA2UdfE+mMlglMqk+Prz5rpapZKOagyAFhTeuCEgNdn?=
 =?us-ascii?Q?r8/GaVbA5IOBtW7ARGal/IGhWPBJA9mQhxcrPo3wRTekwUa0t1C+ZiKAbIQh?=
 =?us-ascii?Q?nMJbJiYJsSfxi2lHxH5wufpOvx2E23K3zEXgBuPW3jKHyFsGQFn2v3cejASN?=
 =?us-ascii?Q?O65WBFSkRcdc5WZ9wDv4ma9ofgBHKFcdkjqU0RpA4RuSH4sx1jzcnxIaB0rF?=
 =?us-ascii?Q?Kc2Fs1mkPnUt+P8xIxJ5yD4p6GbgOYKW2l4Jd9CKj58oxjYDy6yUZfUfZH7/?=
 =?us-ascii?Q?akCnRn1agA=3D=3D?=
X-Exchange-RoutingPolicyChecked: bqhCdrekIhVgRihcC3i6WT+/6DqfD4/BRmolspx8Wc0YqrrAGrQNl31Kq1X985bYfC1xpcTFHam2DNQ1jB11wS0s8RCBrzAmmVTSM8xh6UXlivV7OSfiXJJiiNpeuXmi4+ej4td7denYsFm7DA0tN0p0dW7Zny+wss16kQDjcRK/xxVlbgmC7icp6FsSDeT9e0a9qHymgE6riozwKfdGA8gfdWWjExBgH/DE7XeYe2GFl3rWX2/om4qSrVPZoAQOB7yqtXaSMnwccjhbkZiL9n8f1xeou5WyXr22If+OgOgvu6QBeRthrWkrfCaj5VGtWP4fnWI0rLBoruzhfxpGLA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d75cd301-42fd-4e6f-f512-08df5645c844
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:02.4748 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +s+lVbOIVHYo3klZd05MS3ItEKvmDw7B02A1foRvuNebY1l/pLu2JnQLR7ICHH3NjprS32v39F/aswudt6Iaqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_pcode.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index f465decbf946..40179dc0a067 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -413,19 +413,13 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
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
-
-	ret = xe_pmt_telem_read(xe->drm.dev, guid,
-				(u64 *)version, PUNIT_VERSION_OFFSET, sizeof(*version));
+	record = xe->info.platform == XE_CRESCENTISLAND ? XE_PMT_CRI_PUNIT : XE_PMT_BMG_PUNIT;
+	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
 	if (ret != sizeof(*version)) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
-- 
2.56.0

