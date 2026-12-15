Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6CA606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JlgXZi4F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E7A810F3B5;
	Tue, 15 Dec 2026 03:36:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D59B810F1BC
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305756; x=1828841756;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=cryhO7VvE/aH+FqSN3WNqU4F53uNK8/3HcklMJ5/JAY=;
 b=JlgXZi4FKWYCLg/ASF5nDYXDAgD7AAujR7TghqhDdlRgZg3ECnW+r4ra
 LzFGKomTm891FVkBTj4xIz9+/wa6N3p74eiMqFMJkSI0Bh28Zgn1h5FXK
 JKns04rt335i+TPLoxNVAaYecTo4hlu/v3tPNvXyakatRtWiVrT2SDisZ
 BYp1OnFezV9XsboY9uf+fEhWN+YtPpAKMJS4lDj1G4mx1DL/YUp0goe7x
 +KtdirhwkaVcwAiSSkeOABTbHIl6KdnEREIYFG7/BvmJiGkS1R1hnS1if
 P4agC4px2UNwBZl12DkMXPXvJsrOF7oJyaXot+XDC2qhnAywErDZkG7iC g==;
X-CSE-ConnectionGUID: Nx/sqIx6T8qdudok/Lwy6g==
X-CSE-MsgGUID: p0pe9EWyR3eyI1jqQ3zAkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342521"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6342521"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:56 -0800
X-CSE-ConnectionGUID: vK5UYzOETCmdZUeqMpswug==
X-CSE-MsgGUID: uxjw4/tVRDCrnHt6Uy8fPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16889423"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:55 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.69) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sB9tHeT7s7styg7CzO/GZDZr6i7hbMx2cWHQ93Ko8BiPQ9VPQe6fZQ/oEQ4MnC/YsdC0NqCq1AEEqc4hO6pjI/pFgekVbzXPoygyU0f2mAxqKBPN5UDzOoHmcf234r8tseXmTjEXu06sLSh9TfPnRdEZGuoGhtSCG6z6/3IrhRC0WNIdU+AYW+9NW1+/Wv3ZmdIZXsfHXg4sZ7elE3kCw4Scmofdjy0ujlfNTvYTO8lFj8Uxe9lkKLaNlXGgxUOWG1J3jPLzujBiNCZvuHcKSlytUFtt8grrzEDjJjFUA1YRzqOS/heqZ7Xm3zSkKDUYq+jLiR3e+B1Cnxd59ofPpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cryhO7VvE/aH+FqSN3WNqU4F53uNK8/3HcklMJ5/JAY=;
 b=LEkuTZDx+ufUrbGQJG1N6+jue/1c3l4SsvSwwF5HYRmQtM+JhXE1Nmi3QEbSTq5leefqp3moVVqPfueKsB4ophoQX3X5Hg2kL5eFOPfZ/aIlGVs/pZiEgpS7p5Cc5DWyjA4vMF6XYT1FHvsGOHkRAlwqzosrG6GI1txiCGL7F31mI74XoBU3ifDvX1G/EiL8xyoC8UaBOb7DxV1EW/mJ4EetRdtzfDT0ZqG9FKthUI92et5eSi3+RTu5vuplmDiIbk0oxCJjUDKXpfPIqRVvSkpw3aQdP6t662nlzpYXXVNp+mEb1VolmMJcnmt3sY4jWMeF2SYW5H+5TYsc3pOGmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:53 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:52 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 06/14] drm/xe/debugfs: Use xe_pmt_read() for the residencies
Date: Mon, 14 Dec 2026 22:35:39 -0500
Message-ID: <20261215033532.2970763-22-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0024.namprd05.prod.outlook.com
 (2603:10b6:a03:254::29) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 7275e476-3eb9-4d28-ec6e-08df5a5c8520
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info: rvw7Fbzd5/O0h/ZwqTuB3OGfdPv7qwyu9ncTbn+k2hwnpx0r0KROCCOscPNMFl07O5cw1mAbWOW+N6k3OydICLZpmZmSWQwd1tJxT+LawE58gugVQyTrP8aYoS0n4wvuba6CKmcVex3VYdYlqHsE//26UfiKfiBySB4r1IL7B53h/ibmppcUPKgnYGJPBdngZExDcfr0UKAbpoo28AshGyMTZzyAF5CHvuFbT1oafG5zJoYZ3zAsWM+yX+2V1G+HX6qWbYmIFi9bDWdz7R/32SPu/0sRvGRekrZBNT+RmWchy8ood8ieHBj2tNfU430wcYUaHErtrzGS759g1z0r6WLs8JH31M/N7zHumqxdgH6LpP7Y3Pum7AYKay1pQEfZt/rfFfrG76/8tWtnEgRqcDfm0MWTUP0NhMp0A9u2cOf3cdI0MZor34utrXShVzi8SsG0GjcbGUY13eU7GQbJ+kKKSoMl38pMlLxM0sgkFJ1Jpn0zA8j8/50ZvGNtpqEXuDykqOc1z1UpSFPjpRxg3CCOiQb6QNkhn67MhSWsHP+f7QqRm2mfv4rrxKYFaaR0EuPetMBkyhfWTMwZ7n5jHHgq+taC3e+TbmMpWO5pmMj+xd7KE+MtAkUCGImJGGVER5xc9tDKl78bZ4jup9eq/K1IRx2OevGZDybK2uQ7Tgw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XQ7Zb6fK6LuJlMCIAbifD1z21r62jVsFpQ+xrU3c6Kh16cZJUKmo0EhZL6eh?=
 =?us-ascii?Q?AiCWXAmR8g6ChGxzLsL/AezSOWpoZvhPUPFZpfZm9N5ndWe++q6h6er6Imda?=
 =?us-ascii?Q?FqFu9MzXKiTjknf6F9lVI5pVCp8pdkkrgdePzXndk0Y+4pidn9D1Effc5WE8?=
 =?us-ascii?Q?N7q4O4VPvZUT1Jvf8TYpfz3cn+bn2gArH8euSlk/QNm+YpDR2SlQ9ngIunXQ?=
 =?us-ascii?Q?ggGtvVV6dKK/uaPHZjyPN4I3gZpL4dG5H4P41H9uWT4/tEmhiK2G0zeKAJLi?=
 =?us-ascii?Q?OWjLvKAH/b0esbFMlucNbHeYBLgRem0Q7gdAf4nDr77C7UijHSaM0WjpWpsg?=
 =?us-ascii?Q?yXXYdzRVEjSVMRorV6eZSzyiJPCnnn+r7s1g/jdK5s9GQA2ph5HfIx8IQ6YG?=
 =?us-ascii?Q?CL/uS2mRMich67hcRK6JJdKvsUzOAqk6/9hmHARDJlKmYm3rhuy3UNSQ4W65?=
 =?us-ascii?Q?WkZB8LFs2lUzR5qYLqQiycOsB00xYjcOnZ0LuJ7RyAKi5bzpDJvzrQkjMKGg?=
 =?us-ascii?Q?RZYSgmxqbdFXCQXI8zMwj6qYve74XXN31/aSG8uqd180HayScAz/Cbi/Pm6h?=
 =?us-ascii?Q?CoO/uzkoJbavhhXGu6p4D1sUDLBJeaRtJQZJskcORHhbpIWe9Nf12C4KRcBy?=
 =?us-ascii?Q?1guR/dqWvYWfm/J9t7FUH5usTryyJdbffv/BRM9cXTtRcc7V3yrsKlIuybvS?=
 =?us-ascii?Q?G0Wq4wzuadncke1+og203nQbDh+hB3nXjdQzPcSKDNQYZwL49diUXI7UQmBV?=
 =?us-ascii?Q?3x8f3GtDawfycT4bS8mt5BTfgChcs5IHrLuLNOxiz5EYF0mvbl+D/IwT/lYP?=
 =?us-ascii?Q?5Heo64Xlvpqxhx4h3SR0GNvF945vIoRZJoIaTzDDBQqCEKxvxwiBuXZtD3s+?=
 =?us-ascii?Q?wZ1ESPIdSf4WoiniFg8zsTnYWC/W4n9/Qpe+WFmp/qWkGr6YjKMkexh345L/?=
 =?us-ascii?Q?FA39edsUUsUjunl+0CDgSsF3CKb3Une5cy3RSVk2M1sH1o75tQVfFnaA2OoJ?=
 =?us-ascii?Q?6Mrlq2XFHBi67NRbQTTzcM8TpE1QgUigpV7ovrld/+8BkuWz/WRuVatl3yLN?=
 =?us-ascii?Q?N/yk+8B7V8omD4cbMaT4Hhs9h+9EDw9obFlsnajubxunBtRwAbirfxotDn5v?=
 =?us-ascii?Q?N1o5L3ZXzqMOc+0AuVkuP1l/ehJc9RJZ0yYubl/SHU/WLiABi0B8SGKppLwF?=
 =?us-ascii?Q?oJqIJ7HfxSPUTRxH0Tb5/YVHvamoJUErdfO/IYXy8SWQsZpUZBPMPncdN5Ye?=
 =?us-ascii?Q?kG6e+bPYKhjnr/3X0lAHAg2ljvYDnaJFwxGfaAO00biPcaOXYHQJFL0osZGz?=
 =?us-ascii?Q?7ylIANDmHWSdpcnD07GSY6AuIDfRqSsjSNWXl2bC1RGial68C+NpyKxrFBSO?=
 =?us-ascii?Q?DWXV9GcXwcuHAxIkTInC/DGamvsMISRbiJBzSgM0qFwH1sY+f0RiWhzxDwYg?=
 =?us-ascii?Q?61VF4SHclf+isHpWmE3hCExf7IRDAW//2g+FzArXAOuyEdDMTmNwcXyi0FMK?=
 =?us-ascii?Q?tVB3RKJkBzIVhuT5IpwyO8yME1RYe+8TuFxNAMVVdst74I3di9KPS5iT3MIx?=
 =?us-ascii?Q?iOLHYb9TAYZt+8Q8HsejKd3IPqxSMaRp3A4CZY2QefVp2mas8z49QnO8GLTU?=
 =?us-ascii?Q?bgq0FJuo4Cxvt4v/Wqchi/6R19+y3p/12aGCgjA/PP7QlI0Bh1v2QQuhl4yX?=
 =?us-ascii?Q?5rIRmi9YMBwWL1oqL1ezhZXfDhCu9Qry1NPAlZjcUDUMbwVFlZY38lRdS4nW?=
 =?us-ascii?Q?EAxypVpsRQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: LPn/CLigvkO9bAioWu466CcZh7xKTsIrwZpecYTTlWX9RqOm7sh+i6M9dsJ4kvzMXeU1ej9kNg8aV/5ZmhA1NCPh24KnJv9ZsKGj6OsBswzXjcaM3AIl7qwmIGyGVwYK9kUPp1OHUv6O0f1FYUdTD4DxNW2hS2OtwQzzDAIw/nNqLDSSpIcmFp5IvgBcRNkQ/AfHjbpqB3fvAEnwVInV2FYPVEQge7d0hdoaTtt+4x5v0t5TkHuSjpNkFTFrZRbBtYu2O3Pk5s6oeGGAp1n+B1qJ6rVyQQ4J/bW753KvBMS2yFKS23CPR4KRQVAOA6RT6kExg6eJqnQc4oR5jNko4g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7275e476-3eb9-4d28-ec6e-08df5a5c8520
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:52.8755 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QgNCv+4Njp84E5a/h38I1UY83FPPVnsMLUrlQrFJ0cGKgSu5WWAaoL6K5YvGrFOOoyv7B4WDhlJVy+232LBw7Q==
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

