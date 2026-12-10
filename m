Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC265606A331
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BuDLUIir
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74467112FA5;
	Thu, 10 Dec 2026 22:39:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7246112FAA
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942359; x=1828478359;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=MglRIrMVDVjREQOyLVQ1Ula/w3tl9HvCVWRYhu10ojs=;
 b=BuDLUIirWOLggQDsLovIRIvfFROEKSfrk46N0abF9+UGBlqK1whF9qhR
 ieypi0XePM33fyCk3GdHc5sDhp31/WwAw6mPbHKzrUSgPHbWkKZmd6J44
 8GG7snbbAErv2Z+BXwmg3O3vUTN1SaMRQ9AUGACKKyTA3IVOYtWkWT/38
 JQMeblxXdlOZXKpaGNhbMsKtYdDVWg0gmyoexu/zW+Z3IhYxDoOXyDLso
 YnBdAoKyws2UyZ+zUBGriP+YraVsxPtLhW5ba2k8aWlmXtOpS/knhRjZb
 fzw4JJNEUjOuBt/KYIa+93gFXEtojYG8Fpid/cnDh9vCtlRlxb8DZhDxq w==;
X-CSE-ConnectionGUID: JCkgVlgxR52EskM7AizdvA==
X-CSE-MsgGUID: XIzEISa8Qcex9t+JfTJJmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5966212"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5966212"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:14 -0800
X-CSE-ConnectionGUID: +PxUYP2kQRyGAfFDs1RoLw==
X-CSE-MsgGUID: c/A0pyX1Sa2J9qlpsdn0QQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17350442"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:15 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:14 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GsQCgZLVqtnopykjfpoliNOcEdIfL9qUPJBcD4aOVSdHXKLY1YfNumV2oWXqOzOm6VLPMtDzKxY4FsnJ6Sdmk5p+LVuXaOGOrN5gmPpVai5Kau1WJEVfhFTXx8N1m/KoYNFDy7wjr50BwbyvYsT+21Txl5P1WOtiDRWSJk2AfA+t60afomB/qT8iwImHMsGWHUvGuvVYnJhLeAZkCzvk0heGngDDqbUJUb3D9ytWxMmXxo0zIodimMmYgmZhbdddkRf6DDUUwhixby0pT8dHKDil2dw1s94j8uIAidGICc5itZPn3G2cYxFM3jz2BLZWKLrZ84SC9FBFzkPOzbtz1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MglRIrMVDVjREQOyLVQ1Ula/w3tl9HvCVWRYhu10ojs=;
 b=elQijlGzZxJ9XAXaF8BvnIrthsNunpcOPFgcWDL8xIjhtyvjgYVTEYLVXL7PNmmjXbAFc3h0yNjKENOkdRcQ3vUE1HUb4grtSjxNGXjdDN360Ppf3oY+0KG/9rPC/zRRTWRrCHWKkP0Zejq5sp2E+BCcdteCgmnKAr0MX4WNjfaoeHsyXHPPTWdwMLE0DisYFVDV8q6T01qqj9Fa6uyyv09tHozY0aAVdE2Km9JrCS/d1aWhCwDvyFHe0TrWv0SVn9peohnwuWA0ent70l2Yx99YbDGc9ucyLnkiYsvTaeerp7ZCm1BY58w6g90yR89Jqd5bO2JcQq9GQvrN3Pc2JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:12 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:12 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 11/13] drm/xe/vsec: Remove xe_pmt_read()
Date: Thu, 10 Dec 2026 17:37:45 -0500
Message-ID: <20261210223733.1780862-26-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR06CA0005.namprd06.prod.outlook.com
 (2603:10b6:a03:14b::39) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: a0e64170-85c3-4322-ebaa-08df570e69a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: L7v09i0MrXFwkStSZHqbdHegUvpMPKwZIitx7Mo2Djc7nLnbWeOWkGhuRgvjGCVxonUjEaKb/E+TGXN78aPeJsaQbk4ETjWrPGcE8HbwtcmQ14OD4r6HrTRv1ShgrNgupNIoCm/+qtNWMSKMNz7K5DK8CMj39IOMbkNQkAcoNBuaf1JjAqTUKGoNTaagjlnFbPO2FElFbz/tTKW+CPMMx25muXmYHERFnNIBgUhiR6z0+nLLylge5o7D4eP/9acXGBayEeEZYUs8G8ofImrroHPcEk0+hVDWqYYv5ap3WR+3k0GsdbP32W0bvQuGEhiyzBUmgs2wdxyGhxBRdu/Sxy3wLLUiyrQKYSRzhBXk2X057MCDmhjL7cS7aJElXN5z2XTIyi+eRu1RDGKV35nrPmFE8WPSBGTQ9f5F3PyG1n42K37/JNQXe42KM3QhPWAfKYebvlEXkidD0FKu+aSIdE7HJy6NYEH/SnkF20NI8bK0j15U2dCFySnSviaTqiAkP3rMssSVahRFq83y0HnM5AnM32XZOfn2KWfUQkgcfRnwL7Glu/0aTWaUbJQDKSliHdCLQCIG5bT6dQgPtm74+xFS9vVTM8piVA2hl3mRT22NwixpzyELUg3YN4NmzSHgsCSvsDselTJB2nCiGG0x+/PFZdKS5w5oPyVbvoHXf0s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RHv6dpIXM6LUT8TrT1R7efpXhZHXBZEz3Z36qsqNMyA0b7WmLEWaJI8rTIL0?=
 =?us-ascii?Q?UgQuzxI+X6nJgEHzvfYv9m6rrTxREc+T2hVtosBZQ/CCa7Db5EXu5G1/W5m8?=
 =?us-ascii?Q?En1EJvKkA3beQvqMvGyhhN5QbzN+d3b+xTU8sbJZTUAXvcyGtOeqsSb6ugRj?=
 =?us-ascii?Q?0gQBpmdPqT5ny/6fl91+UP8ZP13yWNOJfcv4wYx+TmZGVv3FuDNqw7L6A31M?=
 =?us-ascii?Q?updHGOxpNT4iNoPd2DytVYiWr3ayIiWQJ5IfmbHnobArrVgvGvgIfJOms/fN?=
 =?us-ascii?Q?H/0POotzd30EppCdxJzR9EJBCbD1mc9NDszBcd5eIwY4qK4yh3al3CHsuxjs?=
 =?us-ascii?Q?QNp2Pfto0V6STazTmxf2R9xIHIPgKr+o1WymOpJnl9+d7hV+mzSYAmjWuqno?=
 =?us-ascii?Q?wKscMcQ/03ZN+GoG8mnWidAdtyeklYNhB0dDvl948+tr8sR0ocqZORvwRNkS?=
 =?us-ascii?Q?NWivDdpY6+NVOngQcvLOrrOwOEubp3+ZVG7ywdtSGzK358EcP9eF7qowXbUo?=
 =?us-ascii?Q?h26NSCwLaG7uD+ich27XkCAxfdfScxEKDT84AVR/xPxLMhYyB/KwsaVat0Nl?=
 =?us-ascii?Q?24c3PjpIFLBAixkmuq2pw5KDO6cyH2aGlIPwU8Uhg9Ya0p4ht1lA6ZwPjosb?=
 =?us-ascii?Q?hC4eRfBVnammbVYcz8vbE6C6VZg68/GtzrnZG8yShYL2eOGHWaUEFOTAQoJU?=
 =?us-ascii?Q?5IyH6MkBAfyu1CElbHC5vMvWug/wEsStEBfByG+6cK+ygBze5swR1CBwBjf0?=
 =?us-ascii?Q?OzHQ+eiphvXh0WD+JlWqrImK0xNCoKPX/PCnC+7o5IXTUM5DQBOFfpmotZe2?=
 =?us-ascii?Q?lq9ixw+4Ghy8GVhIaQOl+0jgZW7Er7CSz5GlciLU3uQnhq3lzzZFIaQGWpz8?=
 =?us-ascii?Q?4i17F8AmQhZ+4Xhz7+lXukTWDPOxohQGlN9/4B4ZY7W+/4wjlSiYT93sP0S6?=
 =?us-ascii?Q?jzJbKbgqbRtGepbabkTFyRsA6B8Kwk7LPObcCOHN+nABI/QMPvxlj/m25LDS?=
 =?us-ascii?Q?IQlt8+plyXUR0U/ilIG1kS1YFBuZqwfN8llHOx265/lpqLTHg24rksGIsI8R?=
 =?us-ascii?Q?uKUEUXu7gikis+U6ry0nvs8qm0ckTLmWRq/1t6mIjhmiBlCbxHYjCLlCL4sj?=
 =?us-ascii?Q?zsKl27fh72kojXRJc+2FEd8oYLhW3x1oZL5MaduSROd05RG84NFWHgPueDR1?=
 =?us-ascii?Q?ma3NbU5ARu8ZLzuybs8Ngg4jeis/ulwQkz4XCxcj2M7pCn82CcNh8JZ6Yapk?=
 =?us-ascii?Q?aUtBX5CBy9d6eX9K1byyAjCZdzxwSzLZw83CMtFbT0ey962qY3yeHM68Etjp?=
 =?us-ascii?Q?mh7QBCn4MI3bAYrh8Td9wx0gM2W1ydMHGTOQBFp6EzJgieNcpcAyp7OLa0hY?=
 =?us-ascii?Q?hL+/BePY0IuR66YBn20JZ4GHHJz0UbJ5abo8t9qf6rhT2tWQtCvoCjlMB19c?=
 =?us-ascii?Q?JbcAmk03GQmY5MqbSjP/5t+3cn1rSb3J1XucbwG3xj1xpO598d2AK+/S1ec3?=
 =?us-ascii?Q?yek6Er/d17bex4i7+5+Z+zEgQ52YS8ryF4YhZnGwg/1SxvJOTdtsdJnlFMGl?=
 =?us-ascii?Q?fkMajwXhn4VsOZeHQW7+x0wCMf00+UEyGYKvhGtrQ4b2UL3jQydmf8ou2cyW?=
 =?us-ascii?Q?rcj7BveKP4kpbht4oU9WKDsuafKJpSkB7OTSIzFv/rN35iPhONoUevNCdMK1?=
 =?us-ascii?Q?d4M2pr5dyQ7pB8EVpGTDbkNVgrRs/cks9D52NueLk157M6JEFbn0lYtS7mUl?=
 =?us-ascii?Q?pYlMxibRCg=3D=3D?=
X-Exchange-RoutingPolicyChecked: H/Fr0csPZ2BbxuXUylv95ZewJ98WYVg1PVmZ2tFIaXnr+1i54jbB4TU3IiweS1E5F+3vjs0CZ4d1LbrfHIDzYkaDuZKk4F50nvPkzYK4rUhycLPZh1lypDPwrW1qZdXTrEqDUtHUv/Gwe4Upe+qEKmLfFfPj4kkMAUSj4JUCKDsi1rOpDxfvl/zES9CEGZqswqnYcen+n6ytESGQOTAgkn+/5+7n9V+ZjvITS81OQijU6dN/ItPRBjAdkNSiyjP+CHJ95UQiWdXj9O5tN4Ml0nHgx9DImHLGpwPW3ise7aSolqSGji8Lizs6NXcbCmOkCXSJ5mSAj964+XkKIlTXrA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a0e64170-85c3-4322-ebaa-08df570e69a0
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:12.5319 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GABvBcB5Xg9R6bapGbEl9jM/YljNQo9pUe9Ebgx0y3M76FcYhbwRGWNXS0BTcIy+PcVi1AawE71eSi47eTBVQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7518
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

xe_pmt_read_sample() reads the samples with the GUID it already found, so
xe_pmt_read() has no user left. Remove it.

v3 (Rodrigo+LLM):
 - Remove xe_pmt_read() instead of making it static, since
   xe_pmt_read_sample() does not use it anymore (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 34 ----------------------------------
 drivers/gpu/drm/xe/xe_vsec.h |  1 -
 2 files changed, 35 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 1c75dc173c60..7b89bdfd8ae3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -740,40 +740,6 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
 	return ret;
 }
 
-/**
- * xe_pmt_read - Read samples from a PMT telemetry region
- * @xe: valid xe device
- * @record: PMT record of the region, an enum xe_pmt_bmg_record or
- *          enum xe_pmt_cri_record value for the platform of @xe
- * @offset: offset of the first sample in the region
- * @data: buffer to place the samples in
- * @count: bytes to read
- *
- * Read from the telemetry region of @record, found from the PMT discovery
- * entries of the device. In the aggregator XML of the PMT definition of the
- * region, each SampleGroup is a 64-bit container at its sampleID * 8, which
- * is the @offset to use. The "Groupname" address in its description, and the
- * sampleID of a sample in the aggregator interface XML, are not the offset.
- *
- * Return:
- * * -ENODATA device is not active, or its firmware is not ready
- * * -EINVAL unsupported platform, or @record is not one of the platform
- * * -ENOENT no such region on this device
- * * count   number of bytes read on success
- * * or any error from xe_pmt_telem_read()
- */
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count)
-{
-	u32 guid;
-	int ret;
-
-	ret = xe_pmt_get_telem_guid(xe, record, &guid);
-	if (ret)
-		return ret;
-
-	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
-}
-
 /*
  * PMT telemetry samples, as in the aggregator XML of the PMT definition of
  * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb of the
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 14ebfd0b7bf3..ac8f84912aae 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -84,7 +84,6 @@ enum xe_pmt_cri_record {
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

