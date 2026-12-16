Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79759606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R071n59Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EDE6112A0B;
	Wed, 16 Dec 2026 15:13:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88CC4112A0D
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433983; x=1828969983;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=hRHVUAxvn/PVQ6wy0sWhn53ANUgQUTPwGYX+6Aep86c=;
 b=R071n59QIhNFL11cTR/tKwCUc79ZZDziKzGnqgj5SCutW8V2eQL4TaDg
 DeUX1vweNF7u1i4lgkpE6aLo0suyXehu4g8sE9sMmQQKZcTpYX2PmZEKf
 Msa33warOc9WOtfCymur04H/r/pNZKv28fIwrfWxB0VEgclrjImbujXCK
 2E7feCG8gycyEFE2bR/qQvuRq+jfpiPc2abQf8N8qWzjOB0f7f/b4Z4F8
 v4XB1Fr1ied32buh/Lx41yeO8OsURzEPECQTgHx2MYdimtU5Egp2zl9Dx
 x3s+hz+9yZ7FE7FqJB7ad2cUVPcN+zf84D7o8TSST/AyXJbcpj1e8SaZI A==;
X-CSE-ConnectionGUID: oSEzEZX8TQiYpo/XpDEtUw==
X-CSE-MsgGUID: eSlyjc8JTXKj3zx1zpgODw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524873"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524873"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:03 -0800
X-CSE-ConnectionGUID: 6TfelRG+SheEvYpKHPxWTw==
X-CSE-MsgGUID: QXTRdWyPQp2VbJEU/MrIDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090619"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:01 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.31) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b5QToTgb1ZcQwrStcWzzxvah5EbMP00+2WEPD3KhLIQV+8qBeSEgehv+fbyc2iLH6iqrj9DiTaHAu1xQNmo6f3fAktGknJMbKWtgDkOXamb4DalVFB3/UfXPbcr2LxvaOZrwOlXIsceJ0cuBzIbO2WKQ8vdgQpYUcJr5nuhQu9xpFeq6A89tA5LtAEr+6tXroeOUQjww23T/3Rbapf17MT7DqV/x7zrSy05AXWqMoBvZu0nU3gsLoJodt6h3GA1QW64uD0Z/G6bVwJhcUbP51h8UxY9b47Pwcsc0Hzs6Fw9Ns57wWLejj3N1y/ZhkrAEB/r2++nbyTcekP/pQnrFtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hRHVUAxvn/PVQ6wy0sWhn53ANUgQUTPwGYX+6Aep86c=;
 b=sE6CFqwYZi7DYiiDQztG/GFKVooL3npx6M9UUpQ1v7tis5Tr9/tkZRFIYlMr4Qvqj307ENbA+BgpE+BSddh4Cgb6dAV3pXFC4/sGKaX+fayCvTgzSgz5290b6ZHhbyHEdhyDqyGD1cvBO0YLhixbskHmXg4mbq/Sni8NzRCWzag358GAgoaxbSuTYMED1mjpgAjsCqtoKHO2uN6ifVjE9QacOeCJsN18yuHJSMXNpQL7kBj22Pe4hPflKaOccvtnqipWhyUWNh6U+PHtBj2YEjOvpwrD/AUkN26MzxNWJ6UqQbRnVYBf7nX6nSuD5uq/XRzectkgmRmUxM6Q0xyhHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:50 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:50 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 06/14] drm/xe/debugfs: Use xe_pmt_read() for the residencies
Date: Wed, 16 Dec 2026 10:12:27 -0500
Message-ID: <20261216151220.843098-22-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0122.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::7) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: b35b9171-697d-4bc1-1f14-08df5b870cd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: C5crWYdzgzNV5viZpVEmsmSsBGrYLddt1CWwuw7jMgSiEtTXLgeL2oGoEjN5Piik9UJPWvsJ/F7Jiu0acY45Ie6TOzJXL9rtUnFbe98SggOFJnxDqBfnzZn9XEopREaPHYFfLcjAsOsPjjTR5oUBnhl2UBsGo3IfoMlw/CBenDYonio+ipAjDhN66GPhJ1q6WPLhp1DhV/5hxl+K8TGEbwI1+wOq/lKAjuw55WKWy1P1494wsQlt7oVGANBHqq7KqS5ofEd4vdiOVUYjm37ktOO8+jh+VeOEDAEejePET1VL3+qCYgrv1H5bBm7JPTPObHqYN0BcYTsBQJ7FpGIvRPrAZfRSBTECNhUhCy7biaHEe3lfuTQPQXda4Kudx7XIHldDjqKlFCM8QicmqMExIP1fvo0ur1QQ3CuhSG9ezqaI/KeUpVKv+j7b+rulAUYSHK+dqR3cEiITJDNhSb113id978AsDNlLRTkVOS45gYOkTXnlS/2zqW0GbjO/5f0Upb/c6EjIRgZ4GkhTV4ccOhnTbfW5klNaE6Yh8CX3fBx0CCCseTj9f7J0/tvz3BMcM5trihRMUES8AfzDAgKGT/Pva9qlY8bfFqDzi4awKS/AFnU9pe4lFdyN2GSk7AUTIZ0c/ZZ+SQAUB8pBUXAjJOEdYyNc8RMLUtdBa/zonmY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Gc/PJ7TLatt7HIxBIHty3NHkZuJUIVoBTIYhdeiuV3ip4itGytbSWZuxXCu9?=
 =?us-ascii?Q?U/ceIw9EpKpSMcJxYqL13aEkOUjbiCDOEk4qjnTbeZQCIcN92avfM5MYjxso?=
 =?us-ascii?Q?8mM053F50ghYHd9xjcuEP6DI8lhLMwwqZMKX8/r5QfIGm/8wyCN5n5tVi7gM?=
 =?us-ascii?Q?fYFC0oyGnwA6EF5f2xQ4DiPvI1iB0R6bG6+zXfLDfn2Pd0uXwUSQAtcReF3f?=
 =?us-ascii?Q?3kUXwOGvQq9vMbE6UOVXx+QUcsoIq5JwE2snU49XiXyskKVstEnW5osX8Ond?=
 =?us-ascii?Q?ncbB6pgDWtSjRuC9fkKzeH2hr3dpOK/IFMwQPu6T72ZnjrsyCG+V4CiTbZRu?=
 =?us-ascii?Q?SZfUXvYMVqA1KTIo1YDqkqdI89dWg/Kj26WnoNgPNh3/oTY6aJHDjC/ELHoa?=
 =?us-ascii?Q?2zPyyByV3zo0Wldi/xYb3Sb/y3jB8fPd6LaCPKSdpxcF0BLtox+ey3EuJjvJ?=
 =?us-ascii?Q?KrncACKSazT9vKnlySlS4hUSjzfhFI1AYza/nJhcjB9ZE9NyNYd2oAAX3x3/?=
 =?us-ascii?Q?5D6sq/vDg8g43637Ni8KN/pdbZ0hLgj9MOepQ6lkile2SmLcnDLvvVMMs3jW?=
 =?us-ascii?Q?dn1eZZ3/hzdaKCajtJkLaJLhZ2PLwQ9RyVXT/Srx1fGxwyX3eW1Ojoz7GOS2?=
 =?us-ascii?Q?HUOn/kiJnc2pEm5PVxLosk897p8jN7/nTrW9MquQvnDfriDDv8NZ5Fu06hEw?=
 =?us-ascii?Q?UNo2k/QvffdIzHEJ7G+68qlRXqevvOIt9Pft+D5w3ZgEn4MsR7BJg9juHs31?=
 =?us-ascii?Q?PuzrSD7t4t+Pda3MudWbfctx/w0P+lsdGRqfAuv0T38dGLWHmhvYsTUQW9f3?=
 =?us-ascii?Q?GgGvBxm68oST2oDD/6nETJWyHdRTJGFYMfbKbzWOUONskNktXN84uU5BiDSt?=
 =?us-ascii?Q?xq+/ZtQxUWr2rGGQhIxPLfuZkGpJZeA1KOZMQqJRJw+iq8CZ27gmIe/P8Mh2?=
 =?us-ascii?Q?Ek9ZTiIltbN+B+mbHOLuNmH4CpGeEfRX7PM2GxTjrn0kZRCH+7Dt8MM7paf1?=
 =?us-ascii?Q?BSJSpO8yvivnAAQY7nIbKwozB9dSOtxZQ0Nw590TrP/61GB+jYFX8BpZg/eG?=
 =?us-ascii?Q?QENblOoHcnodl22AwfPsIIoumHnPR/xNhtYDDXGBgy+3jODd4VvvTdZEMuJX?=
 =?us-ascii?Q?ePYyKYJ9BJintNkBCyQ/srnFomZZWrg73tbHVP34fo/GXVEdoaR0KQfW5yMM?=
 =?us-ascii?Q?JKxsFvw+7UqhHnqNLN+xcnAfc3vaA+kxlvpuFudTEkrek3oRYWM2+9AkWnKl?=
 =?us-ascii?Q?0cNtg1914w5Q8MzLnvr3ptb6LRAmsbcl9486D1KJK59IMKVSzdcsgi1kuCXb?=
 =?us-ascii?Q?SdyyJOtOenNETw2wPItTttNJ9A+kDwu3lvJ+xekfI3DCjxO3Jpna6qpqQ1hv?=
 =?us-ascii?Q?1NbNUdAGWqb0D7FGegsIXe4Nakuzbn/HVEOt3noC09MOMhZnzcXDDik5QPMn?=
 =?us-ascii?Q?WdbepRjT/uFfFEHWdSRFO8sSK3MCtQzbXwh48m1nIRJVKQG337b5pOGiHonS?=
 =?us-ascii?Q?nXvriae6ICRocEbsbdDPA7OS6UeIJfbEeypM2O1Y9uKTD2UK1lTQ3BU5AeIg?=
 =?us-ascii?Q?NvB8VrDxGHpwPbvGvVBqCZjwWJzCUHxNoAyV0jmkq8DNcL9V/D3kWdUALgcL?=
 =?us-ascii?Q?P8Wllhp/XNCtw1NGD9vq94vvAc+n7diMPjeF+6CE7Mi/2SIdinofzA1VrLRM?=
 =?us-ascii?Q?hsWabH+IhbSbFjvxlHMaRqh5K25nN5LBGhEjQLhwTJTt8VMakfo7+lDWTfeT?=
 =?us-ascii?Q?V+la3pRm7A=3D=3D?=
X-Exchange-RoutingPolicyChecked: GPutOeFnIwf9UyX38FaNNJ4CSUiRTCM/Onfmjc19ec48A12MnwsC75eZQ4z7xMfb2K9nJCMFCC36L8ewNecGX0HjpXbEC0LmJBM/lmrt8KVqhEIkHGSNsqLXGzqposIe31qSRSONnrP52z8pcAk1XDbfOHodpP+6i6wmEVxHwGve11295QFf/fMhqp5nHtITH7zQX4nsmyf/VVcPlVfivOg2sR+AoMmxOZqzVVylOsm35i360JoX6LUx4yWvObbnVcKNivlxLqPjJULv/lGZ3egsc0GHXheH8v8460E9eu4weaSwFtaOUbr+5oEi0W6GeLVN4vUp6tjOIYSA1D7/Tw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b35b9171-697d-4bc1-1f14-08df5b870cd1
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:50.5657 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: slKLKcZueJU/TL14wZsVqNGiiudRbsICNZouoeB+/9pBFHqK4iDricRix3BNnh+BgRK3w7SnaYTOmIMrphFVyg==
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

