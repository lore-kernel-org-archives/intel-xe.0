Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0C2606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hiWxiibc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DC8110E81A;
	Tue, 15 Dec 2026 03:35:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F64610E756
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305746; x=1828841746;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=hiWxiibcTK7uzWHwIPXnYFXSX8e6TLnH4v0psKmthkekHNzIZ/4eW7Wt
 WPkF2A/0AgLwtDIxY9QsHc8frZm2n78ihjX3CBaxCfHZ9a8gUDJj91WV4
 IzNZKuejgRMMopvV3BeDK/o5NmhKraY5eHQxB1R3LwYF0jyG06i+XHvFi
 5lZvqz2poRvMRTDqYv4IOcZScezzv/8jtWvBpuz9tNkZRMUrSS5kVKapW
 a2ouMbWaf5s6lFsyOdTm41IKXZ4MAjf1PUajvTgi25uBaN+OWXSNXVhqR
 MgabKoPRfNaEkS++5rUz8HBaQMnCISN61uH+PSA+Du4sTK+CiuJWKV4Jg g==;
X-CSE-ConnectionGUID: jMhggVWnRlmiFyODE4xQuA==
X-CSE-MsgGUID: TZ/4jvDyQWCq1EtULK5SAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6366200"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6366200"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:45 -0800
X-CSE-ConnectionGUID: sTOV1P8dRD+Hha9DooRcgw==
X-CSE-MsgGUID: GVURU2AwSXO2VVdM1UT7ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="18832976"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:43 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:42 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.20) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X+RXUr4xFCYgrRDpcgXelchuiUBNBHewxf7iPoVj6yZeQIdGrThATctxnzFzXcWYLa5sICyucQWaf3Zn77BlE7Cy1Z20zy/194UMwNQM4WH6T21pg7XMnI8DNrEJ9BEFo2+IjpBrE9QkL6q2d6ZKEvS3lpDBi7XeHsnI0kGNss4aWc8H+cMuEYgxahIPpBKYsUjemnY00AoyAAHWEMN+X7ZjoAdSqlmVS4H5SFtt5mEiIL0GXF9TvTyBKPN5YtR69sF4ev9Bg6JFGbB/FY3RJ6KiFTAUEGhLECBwBXCpEvyvKq0LxcGZdvH8lNLu2V+2SyJtTKQLL5bs2USQadrRQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=w4u1i3XNffZzk54Imk4+Ya3DSNtsmCgdmVnUJc8fyZPlNH/L2TbgMfxbUSvtBnoLFGM8B/joLZ4E7tH8VfvoXNY8VcxvRuJz0UbyVMdXXzzmTz2oHWitPp7d88njH6uTYg7tRtuLB8/W7y/Igfs6KeYlclQbo8TG73PC7qNDVBS3atBJn8B85frJHak+RVvQW+XUNqULrbLucw7iybGvRGvsZqagUt1LN1fNCXOZqapkrUatqo0ahnLZkVPlnzrE6iWeRYZEhk40LkWFW6KVeFVVCiUu5VyrB2Fz9Qmy9FZGOrTeXxU3xHG51Dg9igBxv9yZv5Y5bfH0tq5dJ1Jtgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:39 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:39 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 01/14] drm/xe/vsec: Move the PMT record IDs of each
 platform to xe_vsec.h
Date: Mon, 14 Dec 2026 22:35:34 -0500
Message-ID: <20261215033532.2970763-17-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0017.namprd04.prod.outlook.com
 (2603:10b6:a03:217::22) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: bdfdab73-f5a8-4c2c-6c68-08df5a5c7d0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261009223027099003|261021123027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: QVpwU/CfJ+4pLGSc71z6YYbB9dgJ7i50GSkl9dfSUoqDmrJPer11Avg0oymcLSk+O/ySNlbr4L7WXfoILZs3ZPKwqy97NKwn8YLvotURztDjya4sLJfK/1u2Jp8zTGvsF2tCFyEgnkhATNE+rcN11ajGjSbSuMIP6cieyXmVdrX+T5/ML8qcg8WSbJWzk21JLW2Xi0uyWMAHWtQDDTwd5WZ+VH33ZvHWKm3jlFWU2XbTqj9Y6MRHEaI7sKBbNUwMzUScOBi+bG3ampHzKj4RvV/mVxSafLE2Rxbp9iScuEIL5w74ZO24VE3UIW3NGc/Jxm1K975IhPy2KRw/mzcKeDY5v4rwcP2yNc9BitU3CwjrAaggh8SfLEH6YzzsZF2gVmI352AJJl06Cj4+PwO8tfRxOyTIn/3s1tVoVPxNaAtAzUOpX4woprTKSz2tQBqye9l9EHWWmLbBCLMLj6JloI1B/QRr3xm0GRpw9iIdON9P7xJXn7jAmJ8SmcLilSIUahQT/bN+DAa12+t80B0IX1WbdHmYnRzfXoRkVNoEfllv0oGbll/E34hs/jXQyL7tY/ttxbFA6qSxPhr0wn7P/q/v6DWAA4DW//BTZ0ncgwZs4UpFzlR+P250ni162IuL6XXiXkFnSRX1A1ygBEH0spSGUzz7dPqrf2l7/Ixh7Hg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(261021121427099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DNGLjnJA9+G+Y2IZjsXB9I7jJEqdQe91+iSx5AZLX46WKCVF6u7LctbuufRe?=
 =?us-ascii?Q?8JTF8cQseBb9mmcuhlmFA1b6zjH0ho4XrhsH5uDbLYL/pVr4D4gK7hwIO4Ol?=
 =?us-ascii?Q?zW3U5zlbfl7VHNOhqFX4KxY5gro0EW+hUI3mPkovI4MlBKG3W0MTptaNyOZa?=
 =?us-ascii?Q?qc22zv7qQD57egBKP5l9bc6GaFQqoKDwUkB6SlC/sRQHuJrWfthb4EibNNH1?=
 =?us-ascii?Q?GKy/1LEttFnjlj74lMYlAXs0lXfGrPuPfCOsEynL9WbkNzZl2dh+CK0tm4BR?=
 =?us-ascii?Q?syLmEZ0KJHXkDYUN/LDLC/0yAfBHp/xSauvLAVgpag8BMWq1SbV5xWXyWPmJ?=
 =?us-ascii?Q?4gCqtLUk4IiRkA7Se/BvRyiwpsUoTVJKQIBX0PwKTu+3tar3xyPDSeBrlgnp?=
 =?us-ascii?Q?zMFyJq5vjzSOhl0TuVcIbxvHanM4OrjMwoAOWQDiMfOxCfBW5B6Mj7o1n/ax?=
 =?us-ascii?Q?oOm/W5znf/8PjwJUs/d0/SPPEcBnhO5o8PBEBhzuDBHCjE8YhBM6SQPELgLR?=
 =?us-ascii?Q?wCoFt98mmkXRJuwtljYI/Wrfi5V8+kJXsV+hEthi59PFCc/PVigZ2hoZQ9EX?=
 =?us-ascii?Q?K9HGThHo9luy4Fs1e8aZjbm+FWquMxEo1HBQMErj7WVyf7NWMMaUeubaTHLH?=
 =?us-ascii?Q?0PjxGkwZ4qTnf33Jt1zwOoH74FBwJ8k0aDsV4ajqj9W5Mgp8V7XcsbET3SlI?=
 =?us-ascii?Q?E8glr3hNUM9WPRXaQVWN7DzaMe6cLTCUr/0ETdhRDzQE1HlnvN90aTU3jaeT?=
 =?us-ascii?Q?4v8u1Fu1z64ncwZ9PdhnTF3xb/wAZJCcmAtYUgV9ym6b5fzBcZm6F2lqAMYQ?=
 =?us-ascii?Q?b1UPNXscaQJAQh+qs1GEXwwsv3G904aebpKXfbqtvsEeAoRVdcLWq2Hh2k4v?=
 =?us-ascii?Q?ayzwg//dO/N2Kex9id4bs1VfnvSrFjZAw0dbmXO/mTv7jiv0hm4DGNq/3/F5?=
 =?us-ascii?Q?PCcBCKyE6AtmNpkXkf6jGi+mfWnkmRbTFZGbvdIU4gRFe/E0hnGrckPDgrzq?=
 =?us-ascii?Q?fRR0q23SyRP9cHRh5nl9nokbTV37fLToQrBbn1biUYs4WgiGFpmrzaR5oliM?=
 =?us-ascii?Q?sx4dcPpD1uBCmt5wqEEB15Xk6ZG2a5qAstECBFq0dovHHHzGG+qLwf4yQCk4?=
 =?us-ascii?Q?V6dL7SsID/r9PFwaIGJ67ZhHspHzVvJ5NHaFG+ERkT1TKeNnBwPynq3qJtG7?=
 =?us-ascii?Q?zL0RIXOFtlu795AvMWPli+gAFCwHIDhpbKbWnQ+6NVlb2TW8j/KfV4cIrxg4?=
 =?us-ascii?Q?XEI8cXSUC0WglrnRd2srD/zGstxLYhW4rgJCLTW3emHZG0sZl65s8L1lBhBq?=
 =?us-ascii?Q?nyBvLCs7U5miop7nx4Qw35hX5JFdNcThoq8J081b1Iq4+7+T+awJbRWIxQp0?=
 =?us-ascii?Q?mHCVqo/8E5ZAIGlWumWzkT2hzOGOIEFhIZRm4ZYEgeHtlBxsqAeOrJKg6ofa?=
 =?us-ascii?Q?O1kbi1180f/yQG2T/TA7L7uY3xB+YXg9k83jg4azrj9YzMtMzQmcvcpmpOhV?=
 =?us-ascii?Q?ZdgRPghad878LukN6PeCAcBpqcy5uaGfCPiME9IirQrXNwjjAb8OcnivOekO?=
 =?us-ascii?Q?1Cl5NKNCmH0e6BixjxhqJy6qMDfNMS0ed8PqVoq3d9x7kJInkfFICxyUoCKW?=
 =?us-ascii?Q?t7DoVckNhk/JmsRWiuM9VqmC/rsSqFaTp/f7xLrdslqkqftVrZIFhx9hamQD?=
 =?us-ascii?Q?FPoU0oAGUwzQyDSFnQ68I0sb3eDohHj7xe0VlzOTOXIZCs3upU/JqIHm1CHS?=
 =?us-ascii?Q?T758Hitpqw=3D=3D?=
X-Exchange-RoutingPolicyChecked: fqGuLp44/LmyqIL85mVGCBYbMdI8qYOOipJiawJX6tH7/r8Qmyn+pjzZNsuPBPPLvGtIUa8g70W7FRpZOwHcz6k5CpqCk6KFJWNgBrAxf4drpx5fG3RpCyz/9FSqxOrsr4Y2mhPmqp8czA2oPPKeWiE9k62rwJk02IFG8lQ6GmzdWupGE/OTNzo/MR8CfeviwAYyqYaWWRpihxGpky9T71xAjAV3BxM11NGWHxEXDfoZPXF2fwVsd1Um1ZcTYKC8m36hmwctw+FPmsdDUM2Mk+Kj4vPXdGzl6EHiLa9+gIYaMJuE9ngm8b8cKByu8ZluVXBrau+MtgdbPSZP9S2t9w==
X-MS-Exchange-CrossTenant-Network-Message-Id: bdfdab73-f5a8-4c2c-6c68-08df5a5c7d0f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:39.4009 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NHnMFxAyCPaEBnsImNDtxAJb5pS+e5T9dbWuvaxc5Z42aZgYNRoihyRxVjUKecCfyAq8ErIiyEaj+5QzB2wZhA==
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

Callers of the PMT telemetry need to name the PMT record of the region
they read, but the record IDs are internal to xe_vsec, and the same for
all platforms, while BMG and CRI have different records.

Replace them with the records of each platform in xe_vsec.h, as
enum xe_pmt_bmg_record and enum xe_pmt_cri_record: BMG has two OOBMSM
records, while CRI has one OOBMSM record and a GFSP region, which has the
Record-ID of the OOBMSM in its GUID, with instance 1.

No functional change.

v2 (Rodrigo+LLM):
 - Split the record IDs per platform, with the CRI GFSP region (Mike).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 25 ++++++++++---------------
 drivers/gpu/drm/xe/xe_vsec.h | 30 ++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 33a5237cf5b4..aa408434c3f2 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -185,12 +185,6 @@ static struct intel_vsec_platform_info xe_vsec_info[] = {
 #define CRI_OOBMSM_GFSP_TELEMETRY_OFFSET	0x1600
 #define CRI_PUNIT_CRASHLOG_OFFSET		0x0E60
 
-enum record_id {
-	PUNIT,
-	OOBMSM_0,
-	OOBMSM_1,
-};
-
 enum capability {
 	CRASHLOG,
 	TELEMETRY,
@@ -213,12 +207,13 @@ static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 	*offset = 0;
 
 	if (cap_type == CRASHLOG) {
-		*index = record_id == PUNIT ? BMG_IDX_CRASHLOG_PUNIT : BMG_IDX_CRASHLOG_OOBMSM;
+		*index = record_id == XE_PMT_BMG_PUNIT ? BMG_IDX_CRASHLOG_PUNIT :
+							 BMG_IDX_CRASHLOG_OOBMSM;
 		return 0;
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_BMG_PUNIT:
 		*index = BMG_IDX_TELEM_PUNIT;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_PUNIT_TELEMETRY_OFFSET;
@@ -226,13 +221,13 @@ static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 			*offset = BMG_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_BMG_OOBMSM_0:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == WATCHER)
 			*offset = BMG_OOBMSM_0_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_1:
+	case XE_PMT_BMG_OOBMSM_1:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_OOBMSM_1_TELEMETRY_OFFSET;
@@ -253,7 +248,7 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	*offset = 0;
 
 	if (cap_type == CRASHLOG) {
-		if (record_id == PUNIT) {
+		if (record_id == XE_PMT_CRI_PUNIT) {
 			*index = CRI_IDX_CRASHLOG_PUNIT;
 			*offset = CRI_PUNIT_CRASHLOG_OFFSET;
 		} else {
@@ -263,13 +258,13 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_CRI_PUNIT:
 		*index = CRI_IDX_TELEM_PUNIT;
 		if (cap_type == WATCHER)
 			*offset = CRI_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_CRI_OOBMSM:
 		*index = CRI_IDX_TELEM_OOBMSM;
 		switch (instance) {
 		case 0:
@@ -553,7 +548,7 @@ static int xe_pmt_read_reg(struct device *dev, u32 guid, u32 *reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_CRI_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
@@ -592,7 +587,7 @@ static int xe_pmt_write_reg(struct device *dev, u32 guid, u32 reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_CRI_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 88e6f6a9e4dd..e744eb37a02d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,36 @@
 struct device;
 struct xe_device;
 
+/**
+ * enum xe_pmt_bmg_record - PMT records of BMG
+ * @XE_PMT_BMG_PUNIT: PUNIT
+ * @XE_PMT_BMG_OOBMSM_0: first OOBMSM
+ * @XE_PMT_BMG_OOBMSM_1: second OOBMSM
+ *
+ * The values match the Record-ID field of the PMT GUID.
+ */
+enum xe_pmt_bmg_record {
+	XE_PMT_BMG_PUNIT,
+	XE_PMT_BMG_OOBMSM_0,
+	XE_PMT_BMG_OOBMSM_1,
+};
+
+/**
+ * enum xe_pmt_cri_record - PMT records of CRI
+ * @XE_PMT_CRI_PUNIT: PUNIT
+ * @XE_PMT_CRI_OOBMSM: OOBMSM
+ * @XE_PMT_CRI_GFSP: GFSP
+ *
+ * The values of XE_PMT_CRI_PUNIT and XE_PMT_CRI_OOBMSM match the Record-ID
+ * field of the PMT GUID. The GUID of GFSP has the Record-ID of the OOBMSM,
+ * with instance 1.
+ */
+enum xe_pmt_cri_record {
+	XE_PMT_CRI_PUNIT,
+	XE_PMT_CRI_OOBMSM,
+	XE_PMT_CRI_GFSP,
+};
+
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-- 
2.56.0

