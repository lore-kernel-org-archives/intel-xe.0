Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB0E606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgVb/SGX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EB7E112BAF;
	Wed, 16 Dec 2026 18:59:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39BA7112BA3
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447563; x=1828983563;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=hRHVUAxvn/PVQ6wy0sWhn53ANUgQUTPwGYX+6Aep86c=;
 b=WgVb/SGXi3da/FTxJRIdvkbsCzeoEagZTJh6Y9Ylj2DngnIdl3+Tnzyv
 0Q7nPV93jtkViiGMSPMVX4NkySfIuiuv8d0cw1WsbKdIX22e8mSOSXojQ
 3KAv8k9sQGM+8ER8e4QuAcphTk04hezgZ9/y2H7Nh1ndg9od3bpYh20cu
 lw5b8on8oA9hEt26kUq181pc3jMmMLljUuYk0TeWhhBvzEKc5wiirc1ed
 JdWtP3UboOV5LOuGItskTi5TcNgu8gKLDMDGM15sggg3JrXDcT81FDjFG
 OTxnUGaABH1GgcbR6ZD3WILJQh4Z0ii2naKAztaaQLsIdHOtS+RF2O3+a w==;
X-CSE-ConnectionGUID: azSZ2oF/Tq6ci93+N62LHg==
X-CSE-MsgGUID: Z50n1TGiQoWQSCEFOdTEug==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6572965"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6572965"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:23 -0800
X-CSE-ConnectionGUID: 0GaD8sCSRqOggXKSUKsz7Q==
X-CSE-MsgGUID: 87qCVpsQS3q0Z7GsBNREsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19063903"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:22 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:22 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vI6DeumjLSLVt4oAhSkcNzQJtDFdCs0ont8ORmCL4g1uljcD38HQr1S+IobifOJv+P/B0aVwu0ePH/UxUx95P4a8IhfNycnxvdjgJ2+hjmXblOHPfN7z7Fwi+H7MnaAH3xOiF7xlANlFMwMHEq1xiFQqNaTsV3IEtFtFrMlGBsQp/Uy3P7ETEsmknodfW07wu9WhX63VbBTBy/cESvp0DFZWct9YkLO/WN/ig+SUzzZIwP2SOD+TY/fEOx2UVyoT6cucLUPIlnCkA4j8DftBCVJFaGqf1FIoyXwwLjgS316QUf0uBWiEd535uUkT38HQtVnwDHP26O0EXW2qjoo86A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hRHVUAxvn/PVQ6wy0sWhn53ANUgQUTPwGYX+6Aep86c=;
 b=qZJ9gjd5XRNHBpx8qy9bLXa/RevytTAkOBZ2fdLUu4ag1/4LMVnJHMqOo7qXxVxMNNqUZNMn+QSWPiq387A///J3mjRuqN5uN9uYoPDWAdxY2Wznn2xXGpMAR63TRD5j1DUrPuDYoiUWLUSebJfDvOmNAiQOfmAb8WcutNwaJEsIUPlvlto27RRngCK6a9Ksm1XjKs5vQMsSRYU5jaqOTrsbcZ+i5d7jPKFNzFPq2VxTTM1i4HqkTeyohNibgVOoPfgrcSZpSTLpb5C8bN02npQDS0nQxft8Egeg6JojaV3oq1fzmyBArwbHt+h7clglSx5T5P4cL1eK4bJISTU/aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:18 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:17 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 06/15] drm/xe/debugfs: Use xe_pmt_read() for the residencies
Date: Wed, 16 Dec 2026 13:58:09 -0500
Message-ID: <20261216185802.1920764-23-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR07CA0093.namprd07.prod.outlook.com
 (2603:10b6:a03:60::36) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: aa1bd10c-0974-4e14-885c-08df5ba6ae88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Fwz7wz9QtyAl/cCK04/EZfdah4AOtfNt146C9xydTpiQ9sH5G5yznPoFBaClCeSmCrdmvBLR2QUarK+lHLHiavpHgvCt+QBqDcXuUUmAw5oQRkIzmT7XgWjcgQMRsae0n2SGtcCsoP0ryuaZPp1lR6GaWhF4b/S0kpMbeSZvsatDVDklfT8xywYxVcI2IRzoysXmeoBipUEE3H/R6cs+rwEe5lhtY3JcmBbd9YliZ6jHFiyAG4zWgiwpnq3BmGjMKeQP45AB8zyLfkofqNQ3DCxgGdpLMUtZ5oGJlQKj4sofpy4gvOL7OX/gi6A0Ml08PTtZg46zZcyycS7Ro2aup54mDUYCNrHtZ6FcaMxohbMWx7bxgrRTpdj1UpiXSMBXQDXua59WhNCOJwxk4P2/j44M4FP56sRGeBTqHHV38PUL8OYpZyUqA/Ko9L6hVZmCLMqxPkXafNtceGtAdvqHamacSjPMKI9Bt2XpZRCzugAT7tM+GWnGulAYmWOWUQUO5sghbPbu2ZW6uJyiJ6enU6O6S8XtjZYDv/8ru+DE3H1UKC8qZM9H+drdn4Am343PzFzxgfZw/ClbT98ZL6NLoCTUuU8W2xODppNxf6TSOgTQLmEf4ibbUbtJmhk9oYKE9vYKqUX83rvFNNdOb3uh1DZJCwtdvFXT7oYv+pt5ARY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eDM4Bkv9kPuovILTBp6bqoutf3RHOXfSRRANPD/Rbv1p0wCZJrUmhkOMHdrg?=
 =?us-ascii?Q?rnk76qOAL16j2oeigV2EwnTcv4wokbtnDGmg61gBAdxLJmZiJfcKJL9iW/nh?=
 =?us-ascii?Q?x4Sw78EmgNIz71zW2y4BRLVkfoNDQs9VLtW8VOll/Ix3OvhrIRY1uUsh/fnk?=
 =?us-ascii?Q?yaKVk0OrUEjF2EHib1Z066+8H+rdtYtXRQow1keho0LmfsT3PtgwIzvzAnA3?=
 =?us-ascii?Q?EN/QDIj59P9XOmUMQak53a1pn/e2bT2YA093Pt2ORchbGtdnjlEws3pA50F5?=
 =?us-ascii?Q?eejAGkCV5Vle13OB8FMZjOeEhVeoSL1TNtsutLCqrm7XU8QkRTCJ0WTDg0eM?=
 =?us-ascii?Q?k+fPepluPb6/Qc8cNAhb5IlhJPNOWjDUN6JIVXg0DzHs3SXWSBl4QjCbBchk?=
 =?us-ascii?Q?aj8sy/u3VfZdc6/a+V50W7W0a0vYzefus4vRcDfhisyo5a5n8y9qeSQCUhGt?=
 =?us-ascii?Q?CnwDmRswAy3hvETLBcn6YqJF9rLBsJ6V0iwkK6NohOZNoVQ2v4Wqm/cqZcA8?=
 =?us-ascii?Q?/QuRZKSbQHz5p6b3dh6996joVLLPsof5M5pWTHvpR7HaPsUg7BORC0Uq1k6h?=
 =?us-ascii?Q?cfmTHYQfyhhDzf+T0B01SKzAW0HyCCKj/opHCsyYJfabWo1XqyqxlPnjgQYa?=
 =?us-ascii?Q?4jU3ExeZUWqlKmi5ePtxD2UXA7DCFanyO8RGNAbY4MBdoKHJOl+qUWM/XJ0L?=
 =?us-ascii?Q?FaUnitVPxMwWdtsfBZ/onmN7eZ46QAiMTE/6h12cc0/RzzGd5DRV2g3UrPQr?=
 =?us-ascii?Q?XYYaNUKC8a7UL0p+mRF8Cl+z6F3h32MZGNPejMTbQVMIWnvs4cJqPZSCgveW?=
 =?us-ascii?Q?s4flC7rzVQammtBtuMLWDXtjfcznmjuwUItfVlDPuN3jS1cWabvKu/ZBpxSl?=
 =?us-ascii?Q?eHKZa+rpB4IR1QQPnpOxdD+BJE7MM7+h49PGOdB6djzs+MfRb3b/KZyuKhBH?=
 =?us-ascii?Q?dDHhufozFv1FaMJ2/QqxpRk0CkVWt1n8CdZi6M7nWrsThKGQ4VSGqabolXbg?=
 =?us-ascii?Q?YzbyZRDdwDQa3jxYsa+JM903FwCJT26KhYN5M/D6BfyphpBFNz7ClqfvJVfE?=
 =?us-ascii?Q?jRz7EX/fqw37s7Kk2mDGzpMTYR50LCyW7xrH8iE5vd2mFBQhsilLMr9XYwOW?=
 =?us-ascii?Q?Rs9WrIvVWgTN5OO0w+48e9yCEM82XwZOm9rblSM/2rmKf9pxNx9ks9Y+KtBV?=
 =?us-ascii?Q?CsgpR6j1VMtO6KNxmI9PP2rAyK61pcElOXW2x8btZygUoaoJdTLlvbZ1hyot?=
 =?us-ascii?Q?Wvzzu/EXuFiuSRyPoRr8bN0zdRdNKIzbCx3e5HxYq97JnHGFxjvUd6Bua7ru?=
 =?us-ascii?Q?GQ6F2YfIEaSX3N5Y19nWSrtgj3SxI4rj4zWx4figLYFSh0kYIR0qUlhCpS6s?=
 =?us-ascii?Q?zTFTTJBUBZtYk15792G8yr+B3qHdCHl+MhyK4Kicjl+fzvSQz9qN3n96wQrf?=
 =?us-ascii?Q?2aak6Iacua4IdklwPiel27bBAkvgnsefk9f1uK48AcjBB97EdoInlpNyj/tW?=
 =?us-ascii?Q?kUmUCAb+PoZ5Fc5phvI+0N1H0iomStlBOmuGdkZjy87rE+KN944pMnZPJFpU?=
 =?us-ascii?Q?8L3cVBkUNJof7Cwbt4B2uqBKT3HmcGpnfWeFFsrmhcNkUu4kj0W8UxDMrs4V?=
 =?us-ascii?Q?v6fc7GCuVytkOEDcPN5JUBMVlkcB/B9pOLdy8qsLRNMrm7oIQZqv549Xkb+H?=
 =?us-ascii?Q?pjTxZ2b/BG6nfPZmGf7dDVBHpgXsS51z48OZz4VFGRm+kJpMYlQ4D1In3v3Z?=
 =?us-ascii?Q?Hj96XAFq6g=3D=3D?=
X-Exchange-RoutingPolicyChecked: lEx0lcj5RvIpW7BBaPd3/ZMDmqOmWKNvBgM9/tbI49HDnsO5iN5P+mp3s2q0opJIBpL69B+1/JnTKuNWtdAtSKQAFCXWUqrUtt83mxhV77jKaH1lq6H+nJq0K2BoYB/tcv6yVjOhtXSLevZ7D0pciozH1XeLCy5Vqb5H67CqP0RLiMX7GY7Wq2Wd7lXIlYJJbadUyw1wQRhrLq0KZ+9RBdIaE6MtXLEQ/dVUHWZcFdkc3qhZaEGJmY+PedocG0DY8Dycvb35039Xzk9BBy2CsQvqvxoERwJ0k/3mWYTT8pwJQcZjTNzs+JGLgBEcII4HixAzDTxf4eWt1+4Fj5pDOA==
X-MS-Exchange-CrossTenant-Network-Message-Id: aa1bd10c-0974-4e14-885c-08df5ba6ae88
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:16.3397 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oyRrNZT4KiGJwP6U0ob657DOyk8Lr36NrhmfKCkZxBv9SPRSQahp9uD1MwsfzkUF5ogT5ODSiXJpJkVdK7gf5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5239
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

Read the package and PCIe link residencies from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with xe_vsec_get_guid()
and then calling xe_pmt_telem_read().

No functional change. When the ocode firmware is missing on CRI, each
residency read still waits for it, as xe_pmt_telem_read() already did;
not waiting again once the late-bind probe gave up is a separate fix.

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

