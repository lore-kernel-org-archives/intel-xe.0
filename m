Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7DE606A322
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n5msPITq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E297210FA6A;
	Mon, 14 Dec 2026 20:31:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81F9110FA65
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280259; x=1828816259;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=cryhO7VvE/aH+FqSN3WNqU4F53uNK8/3HcklMJ5/JAY=;
 b=n5msPITqBki96qHU+QfXaSSvcrRzqvUn5wwBodWzNyW7sMNkaN9vDWo6
 nR53hbgZolEZh3Gk0glRHojlKtCmlkoYJm8o11LefgB63koMpH3fU71TP
 tfhuyTQaGOddnEBn0qSS4KaPEDK3r6FGQeJfArVhINExPRvlOCc4q/1as
 oM6Y9a0z9aNzP3MGLAVWBzTnMTNgajml4KC7hLFXut/Uia2UmCc7HMcjn
 2p9Fv+g6ljMwGIw5Px2deRx5wh1zw78CHoOXXVtx8BvkoTY3HQ+Z40UHd
 ShzPoBgRuNte4A/jYFk6HD6G02gSeUcmQAP1QXQh4XSwIlGDA/1pKUTLa g==;
X-CSE-ConnectionGUID: aL9dBydyRjCzKzwBvghl0A==
X-CSE-MsgGUID: +rHh+7u8SpO8nEAccr+OBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6351423"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6351423"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:59 -0800
X-CSE-ConnectionGUID: SQi2fCPyQTG8AJkEVhCBTw==
X-CSE-MsgGUID: 8DUcvR/0Txm2pSo0tdFEww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18479070"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:54 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.40) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hVKIRtC8xIgA2ZRKv0VaosKzOujLHm14A2oOLB1j2JADqa4n8IWiHu6CD7AbTQWNW2k3LBLUNZvjgJs0ETCKNwVVDO7vIoFTJZvIConPBV9r+GC1BNraKdQi7t7JkhB0VICkui6VQyCB4yaaAatZrD6STCKO7z0tIn9sGayOanKAE0iHZrJqZApa1Ppv2jSoe17YN7tdhzCMhAjGVfncP/BijCu3jcp6qYgIBR/xqd9QLpn4RaXjMP4Dsnckfzq5LVhp8vQwSxpnATWPQhG0po7wtQRgmTO1wNEFm1sZfCoA99qmG4zEukRQiHCEzSWx5+cPVXCkR9uAno19gbG8Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cryhO7VvE/aH+FqSN3WNqU4F53uNK8/3HcklMJ5/JAY=;
 b=IfigdPKVeb3qmlKjvZZpXYLyAAAW6+xfdsToj6z2LyXjaSTlwzjckH1Zw0Tbqm0tryKiNpqJz4YqbQQzIpOfm5pWLxYgnpj+D9QMGgpgD/+4qVBsgVx7Riwapfv8WIPdpRzFYGd26FtVG9TBGAF7yQqSCQ3CSC0QPfT8wJLIHOKkEIZ5CNMOb/AyXlOIsYagsJYozJOw02VwLoN9kYad+ppEh6s8yTrE8nJvi8gZeFxY5SU7SPjYDm4dilVWEU/v+pn24W8P5QAt/ISO4G8jl9GCjLbHFbQn9BNSLWYBJv8NE+s7bvUx9cFSMGet9/3wS1GRhhv41MpI5Oj+blyWDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Mon, 14 Dec 2026 20:30:48 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:48 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 05/13] drm/xe/debugfs: Use xe_pmt_read() for the residencies
Date: Mon, 14 Dec 2026 15:28:11 -0500
Message-ID: <20261214202805.1739731-20-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0025.namprd05.prod.outlook.com
 (2603:10b6:a03:254::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: 34735128-43ff-4ab8-3424-08df5a21227b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: O0Pm7tWNMmwwJ7fyuBJt2Szfh0E1khqRTAKzNjz385L/uRI08Gyxs4W0mc4AHRaEkIb6Xjqcu44dkx0VA3W3gIoHMpkn4CnPLAlzrEqHzISWNu5u92d+2ThVHMxxcpVyxtH7dC49xsmtQxytOA/zZ3CI08UQsrFlVgLnc9L4Prn/2szzBIm3FD1IzhkBvvHJfPxuHJu4xfDIiL1RgdEAhEm2EglXGSjdCgEs2lmjKDrCMHIZXyj704Pk3cPL3knQe2zQVW/jbZ4e2sgZ+BgQydgl9otQuuhR/LOMRAtV1SdJkRE9+Kg7OqY20Vsoe+z9clmgAcnEyN85JAL2JpYOLtF9AWAIbZSxbz0BoNfW3OyDZd8nvh96h4EeTBG/NDokXl4b4WYC9Lnn5H+BoXYKVEojS+2jaSByv45pM2iKv714F8Ay17jk7k9JQRvmKg/k2KnnasIFlCnGPwMZIk3BxNlxkO8RbYEy8cH7Ni6wkgG+H2Lbpab8+ZozATSdZ9AbTPNLUt/8vL2FxLTVKNaefPyGSZrGJX0x00CSpu5YTja/fJv7c/iK8gU6iLQMcAo+CPgB6539Ml6gM9OEcEKYKJSm5A4kMi9oM5m+fY5YWX/byI8pA5YWkF0kLbeZV+3G3UkAziId0VEe+sLZFYDpl/Dj9xZpSIbwFMktQqi30uY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uUngBXJLo7dijnCqGfYw6EXLUm5fcNVc7HOrCuTl9NAGoC6UKVnL5qV5c60U?=
 =?us-ascii?Q?igwFy/ohDg6AxxlvMvLEg+Dokc0KMCE7qFanuVRpWuuxXtnZMvl2tNKYbo+y?=
 =?us-ascii?Q?BxTEG/rVPo5JdBdIeDzIziy1K8QJzUnl9ijM657y1amLIrjDnnH2UPh7Xedg?=
 =?us-ascii?Q?VUt8RsEF/rPxJnjdsDNTOmDWnUeVjQr+w/buytZ+ZSe+mGilOHtyH3iZ9u/9?=
 =?us-ascii?Q?Wd7beSZLKgYQ5e0ErsvTZ2qu2xGt6qlFWEwerv0hPScAn1uFDy2t72Irxg85?=
 =?us-ascii?Q?zzq6gw1JoN0YjhGRRI30on0UbRNWXBhPQvq0faf8Oci+/VV5Uw5N4Os40Nbj?=
 =?us-ascii?Q?s9h3+ZpK0Hl7tONlzZciUQVd4Njc86a2Z82VfEU6Q8jTeHSs1EnbDnLnWKMj?=
 =?us-ascii?Q?TVwVPKRzpR1d3PusX3CxCaRqTzcNUXbyTtVns3masQRGu/adhBFAg11o4sfm?=
 =?us-ascii?Q?Ik5LJpgW5BLRW4eze7R7PtPCUkJ3lEv4w2YsptxEvaBtrOb5P3nUzXsCrCc/?=
 =?us-ascii?Q?23BaeofdgLZSv7x+OaprNU9KIb1C8izR3gM+aW4WIfk31vfs/r3E3HMd2+fc?=
 =?us-ascii?Q?h123C0gyCz9K5Q9zAEOagbHXoAma9o5Pc68kz5JUquvF+iHp2p03i7TcKtV5?=
 =?us-ascii?Q?L2AkluvmYBdPucjIIIKvOD9E1H5xi3gUEb4DAGiBRgApiMiST3679XvyTPvi?=
 =?us-ascii?Q?CDai8sVzIagY0rC8BFbUzsXXOmbPkpQBdZDHeueTdPUw+zK1Gi/T9qUF0WOu?=
 =?us-ascii?Q?l7z2G8a81IsWHJHR7lbCkZRLD7Av2mdmG7PaSPwzB3ekboLErr38NefWraaE?=
 =?us-ascii?Q?eGy4PXnhGEYN24355YCabf8MIh5pPGfUuDnfiFvR8ChYi3OJTVq41lvitRe7?=
 =?us-ascii?Q?7a2+WASaeJF3Wo144cZZBAmgzFESccAUxek0xZoMIohMtXr5LzNOl7YJw7n/?=
 =?us-ascii?Q?oxhG0Rk1NWiNc0+NCmu3p9qIUUgOEP0O6EbHqlxokxKY+1c59F0xiv17PxQl?=
 =?us-ascii?Q?gwKMVYtJ/6iFYzlsYmWtKOe9FdZLmhtLFil0rmVQ3RVEdlvq+rIr0tNq5R3A?=
 =?us-ascii?Q?KfAS4fnHXwo7Arxh7q4L66qSZCaSmacIsCxFIMHxqh85Epte9wFIE/vSh1oF?=
 =?us-ascii?Q?hMzNFfqvsyt8eYdlifcOMpDceBu++0J/YiNIjU0JWMur09yHDvBhNFB9EH7N?=
 =?us-ascii?Q?A783WwcyvHw6Nxni5lpAH/6/fv0cO4y/zd0y7U0uzGhLW1AxKSeuQYZPZa29?=
 =?us-ascii?Q?8qboubtiVZBdIjmJGG5p9Ubz5eIE4kGEG/ti1dw+RZcQRHAp6u25d8TczE6J?=
 =?us-ascii?Q?SP9C7YJeJ090asRWF94N8mXl0Q4OWDFsISnS1z+KF10e7uw7NaOsXGjcRxxL?=
 =?us-ascii?Q?iJbL0K7ZjfXdMh5Dvc9N9+gbLNrKKSjoYdixSlnyh/0xJ/oQpE7tnBxUOY8e?=
 =?us-ascii?Q?8OYwJtW/tZII1Yv+YGm9D/EBEwmHGK8CSl88WZQNl5nqQEBNz8fPQ07rA3Sn?=
 =?us-ascii?Q?oYAJGAkuWHzGXA5NH8QI3PBDlV2+yq2mGg+BBEy1vxci1Om+Cx+X6Y+p0xJT?=
 =?us-ascii?Q?njtEzbYJwtnGOj3wF38SCU+Gs3/c3U0ZupFh371TPqsFYCQqn5mEFQihXTKT?=
 =?us-ascii?Q?wH7HJQs/lAWJ6xeDCmbbBJHB6iMjDxTHZX+89JUBzUcgBOeezRMkNGKPpzCV?=
 =?us-ascii?Q?iluyijMoK6bhjfCN8qU6LuEKKHLivjNMhwgF4WYGZ4H6BOTVq5Y0u/km5yKO?=
 =?us-ascii?Q?B1BPa2ANGA=3D=3D?=
X-Exchange-RoutingPolicyChecked: g3P2nejDJ3ZKYZzFEK3h8Zz3+SEPNnRKBmtNdiKwiP9GuUfs9Qf/Ziq3QUjwhC2+Rzzf/cwfqhyn0MtsGGPjhAFNdeSJOeF+MykupHj8xK04hlG9spSsarUB8yu7j0qZB4O8nnLye9rKOkdDmTvfeWX0fVi6QTsjzqpK0121IDctDJTnRMtFgRqYJMAOpgsuhb8vtptswV63PW/uW37eqVhj+ABGdwPuvTlO5Oazm8KykiLaVLm5KDCLBd6iSoFCBFqgpoZEpv0a5f7g/+8SscV+Dib/PpVrzFHPrxW980QoJ4GMjMLjGL51znJaLgE1FUXEzDa1v1xQ63/eiB/U2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 34735128-43ff-4ab8-3424-08df5a21227b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:47.2079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RQTk26RCYAk+pd9L0Ju+pth+ib4ApUqKMh6YTsWYE72BqkPy5JZjZ/C/o+4nJcTjcon3q2UMwAhEWoOa6RVYfA==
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

Read the package and PCIe link residencies from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with xe_vsec_get_guid()
and then calling xe_pmt_telem_read().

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
 drivers/gpu/drm/xe/xe_debugfs.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 52c50496fa35..25c3f6dcb666 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -153,16 +153,15 @@ static void read_residency_counter(struct xe_device *xe, u32 offset, const char
 				   struct drm_printer *p)
 {
 	u64 residency = 0;
-	u32 guid;
+	u32 record;
 	int ret;
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		drm_warn(&xe->drm, "PMT device is not available: %d\n", ret);
-		return;
-	}
+	if (xe->info.platform == XE_CRESCENTISLAND)
+		record = XE_PMT_CRI_PUNIT;
+	else
+		record = XE_PMT_BMG_PUNIT;
 
-	ret = xe_pmt_telem_read(xe->drm.dev, guid, &residency, offset, sizeof(residency));
+	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
 	if (ret != sizeof(residency)) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
-- 
2.56.0

