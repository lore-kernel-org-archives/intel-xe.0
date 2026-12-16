Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7382E606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kaMkkJau
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CFC61129FF;
	Wed, 16 Dec 2026 15:12:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B00CA10E9CA
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433968; x=1828969968;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=kaMkkJauSliIgCj1TU0nORHCYjKMJl6dBXvujpjLx7kutcXvHOa/Tb88
 LgxzciE3blFyY2vh6YgDssjHT6k9FoPQq/LZWmTUY/3Wb4bl+tPbxOI5R
 G5OAkb/3zzhqLcv0U3LTryA+Xg4I6FTtBqCSxDdaCJydZP+bxEHtMNmrr
 PiqU7TNJVnGtYG4VqEbGx5+NiXy4118YM+EQOtHUVzXgfneVbZdA+Ml9P
 a9XTK6P6aC098hGHF4+K62SkmB7/aGafSRpsbSVoM+Zq16wI/Z6ur4lic
 khw+KDMv2h9CbCPTWUIL0ynVrCM2PxCeqiUkwpt3eM2VDQC7ollqmM38k w==;
X-CSE-ConnectionGUID: /uaIp35LQROAn/Gd/hP6/g==
X-CSE-MsgGUID: 3r67nI0bRceGFXX8RpL6ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524829"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524829"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:48 -0800
X-CSE-ConnectionGUID: 9H2ehvS5Rb+Y0Gc4wgk+6g==
X-CSE-MsgGUID: v1vHu63RT2unnzxWH894ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090571"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:47 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:12:46 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fhffLyvNhPqixnTmPxeA2r9nwICem8RaCOtLUnlP7fQo4JNhTtkD+dC4vvntb2sUJ2ELyvUAQp16ktFPyaF0RIBYH5nNEODSZ9hBeQNc71FE4zZGMvxDZZv+Rb2x9f6njp/JVUuYgEIHsWxtbSEw/jb8sFeL1cUj/LTEAVb8NB1gjN++MpX4okt6O9B7jlFJ75WCHSAroahPNgv/UOR4tNW3FL9YVSGO9EeKDoxXAcdKqrjjGhUAu4CtffBajMMuoNs8wc6UZ2mY7LbAJzWrrPySSAHsp3RPOFqb4hCxHfk2Si5oc1/YBJ5Oj5mfwchXEp3ID6n9JBloNnhQHosxzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=eCbuzn4lg2QEh8iE2b6lffu/JftftjmD87OpA9Tc71gve1COaXvWASJQcGm5Fm4aKB16469BGG0+E5hrfeHqyB4dGaeExD3YXMaDAwsXCpkCDDg+m5jZfEd/pAKlUFKZJ6eIIx771CuiLtt3l9dTOqPdIpOK+W0gBYp1Tln5U9dTwlUKpHP1tZofk8MQpkBwDVS3a8SAveJcBPmOBsGBZY47lXel16Ith3+GuCavG1J+OS8Zn9EtVCigKbjofWAs1CsRrNenyiteIHVUtGY1h0D15NkRzLoAQgIk1FnoiYU5SpJWw7QGZh1dcsXjffX+B1yxyguzGUjEqUNmvjylDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:38 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:38 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 01/14] drm/xe/vsec: Move the PMT record IDs of each
 platform to xe_vsec.h
Date: Wed, 16 Dec 2026 10:12:22 -0500
Message-ID: <20261216151220.843098-17-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0172.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 628101be-162d-41b0-3aac-08df5b87045e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: mXIsnsHuiZH7ToH+1RpNaeSz2shLMj8/bvrZZafo6y6onNTezTx+kHNGJljuSTzVz6LwvTmovL1JS5N3/7A1tPOdcekXZKB4rNt2gJWPkZs7iJyaqzgHr9A9B3Mv9NuMq0uWsTwvY3u8frp1XZFe/eR5vMKBdmLl69F8ggUIRb5jjR/22z8/QpKunO+J0nFddWaLhJwHsluYdA6lTt1PlMeqGTExtVkv65TqYuTAFWlQziWGDwsxzc4PYy0Yb+qJrx/mwxDb5lIhJT0XakE2VVNRjPx9DAz3XFWkuDsaUMM2ExnRB1NucZW2EjN2114qdDIbIGZslukhkUiDNZLXI9WapmLNnsTeShToZDhGxB1Sc9CIhIdkIEWHSrkOk0oDhmrcoY7EFXaXf4L0QQkYFewKKUM7t0pgRHoKFAZM9d9PJmhlnjEMkNMTZPzvMT5aSOF+OWbcRrWOLcwxgTIWrXbqjtkYtdiZYtJzMBxZAV+eKTAsofYm0vobbkK+VQF3yH7HUSzTlSOEOt/Y/ICFBHJEaX6Kq1DK7aM/TycrFkightNxeCKVjTMKcCdpWD874zP401jngIVaomN2sbu9GffUI7l0ZRfLGi/SEJJhKDk7O0qJQ2PkGd1nTlqZz8HwKFo5OyqJiuBd7dBnT7dqWIKnuv7u6osjEqTqx4g+NyI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xwqqeH6vDinaAUVIiOaWHtjC6inJeX2XoO40d0Q/i7VXS7zUMeWOI8FrAeGN?=
 =?us-ascii?Q?XR1MHdk4HJ9teSGXZdaDP2ajjBFl5CvrkhMp1sSsjUOJfdQo4kQvwri1FQiT?=
 =?us-ascii?Q?TI2yBv5lNOTdZFuTg5kYstkCEOirMKjwoIshkFXO1ivdfxSJQQ6/kDpJmDbr?=
 =?us-ascii?Q?nsUXqet9I14bNbrAO7g+tkDk1dehRfPo3UqhWlpVjnNevu6pCjcfT+LFoZO0?=
 =?us-ascii?Q?CwEoE9/YP/S+5GJar8Oe3IH0zo8FQZ0NyATgwyVindEZfjPOBdEZDKIIZoLl?=
 =?us-ascii?Q?pIilCS2PbJB5Uv7wpkAsts4HyQwoHamz/S7KP7vljuRJcTyYSGqeLvnlzF0F?=
 =?us-ascii?Q?mZFywz9PBksBv48SLVRPDxQ4hG1XjGOLMrp9sX7rQfA+/In4v6/0HL2yrJFs?=
 =?us-ascii?Q?iK4LlJ0t49xDQWWNyjw2GAq1gwdnM7V57tsINUkUpHhldFysDBwNcCdzZFcW?=
 =?us-ascii?Q?n/zn7B/GALRguzM5aCD94hJQRoG2dsbKGMgmDbGmyK+lvTUy9Z/k7DM0mmNr?=
 =?us-ascii?Q?7faNDf4A1Tt6K1rsPwsZ2HUKeeAhjwZCx7fZj0N6Jq/LrV4P4ZpBpjXmDOrc?=
 =?us-ascii?Q?kPI3zzJajFt6XLwWxMI97loAfEC1kXl2smza819kCVfBiazzWdfsrdSB+5Uc?=
 =?us-ascii?Q?ZBlGxZGd6Xc6O8jgrQdRtzh9R225fKTXgWfsmuXnwjbZEFvFmAaKH+KVkMlM?=
 =?us-ascii?Q?ekDZizrOQ5QsLVlk6MnpqLLih/5LAV6u8Y7852ZgfJ042M4egEuh2aZUFMTr?=
 =?us-ascii?Q?EP0PUvs3fcirrVTH5OFea33K4UwBdwfAjsAyK9bSfX5jODbtomPpKpY68iCf?=
 =?us-ascii?Q?QWxeRZxCTAIlv4rCaP2KD38VWv6UtgVmEJkqEWQ7gHkj3rTnHMDoSzKLj+DK?=
 =?us-ascii?Q?zsI9Lc0A9Roy5W5BBurxpouGdvyCTaS72D5gFr6oTX15L2nOQf8xbL9OkYik?=
 =?us-ascii?Q?MW+/EZSlW8mV9J1ZKxzQuBpDzogzyUPD2f6KREDhgZqfeH8fdvnchgmElF1g?=
 =?us-ascii?Q?WhPseWONV/ywUG2aw/mmgGQ0PaP8MwHlktPveB0r6zrH/BxxPk7GgU1IWDmZ?=
 =?us-ascii?Q?h43H21dqZe1p1ak1AUT3/+GJVJFTznEIMvOkwMFruh6YhXImmT/LYUaq1TU5?=
 =?us-ascii?Q?5td9xuaI9S02s2lBp4CCpx6cMv0G4mspYgyuYui6lse8wWkBYg1i6ekDVfVA?=
 =?us-ascii?Q?NuP1VJJvnTw29ZHaUAfwEWd7qQKD2eOuv8FJJTJUbmDtQQ8G2OZDjdr0H8GB?=
 =?us-ascii?Q?u66KPTQwU7hx5w3Wpafd6rnTCQTBYLvZ89oY2Z1RwXDY3jr+oAo1GN8MZwuC?=
 =?us-ascii?Q?MTexgJOKlDGCg+sEGtdFrOYFGbupK4Zn/02E1TPj+/T/64Xia+gMlM7nZfEo?=
 =?us-ascii?Q?A5Q6MeYgD2fjroV0eYxBz7O4tb3WJObCE/GTUagjU6lm/dW2DApPMwpVTrvk?=
 =?us-ascii?Q?MC0fsUjPanjBTPcGkMUtYP0iXqu3vPeijQKZNhw86z/2rdGMeCkaFW5lf3db?=
 =?us-ascii?Q?yaZ8eHLqBcMRUWFWDiqlcVwYns+BIsLzetcLU2StAv3UP855nBLD5+Xtb6IS?=
 =?us-ascii?Q?0ugs51LynOfpXolsps3JOubFwRmMQb3gIazvLEQ3wuKc3Pjx+uNaPZWUBhws?=
 =?us-ascii?Q?oTlJ4mjpPzcqFRM4Wk0M5J5tEWKmgXPquJeJOxDA1flXZy99/SbDW5u8paFi?=
 =?us-ascii?Q?nRuVOV07mDG2KxTiPoo4irt3ruEjBdp94K0L3YdHc1VfGJHsCJPZEaqR/8tD?=
 =?us-ascii?Q?uW/P1B20Rg=3D=3D?=
X-Exchange-RoutingPolicyChecked: AAET//0e2Zi/q3gCOudTOpoqFQuYaJ1s51RIY77FSRVHf5g5tTjS1yAgm0TDJsMLLMvX5evzNY5DYnVah2GGF4ovYFZ7Y4LP9E0uCnW9aM/tp/ikmEhPDborF1Yt/DOOynlhvS2JmkVG5Yyk6Tt7qnDGMMFxTlas7gZCAFZh1aaNZaEPASZ6IGlV3A8xt/nrrNgXSZq8+it8jRf8m8hoewNE20x8F91Tyyw6tun08gZ+DU+hp1Ry4dycdIn7HXJKtkw/1m9erQg5zU53WjatDJpfeZtpBKnX3fbBrrupMNAfOYfRsRHJqUtPv9GDvUXAAepFj659Q7LERss8woQoBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 628101be-162d-41b0-3aac-08df5b87045e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:36.4531 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vBnv8sM+X4Qe8KG0IZ6o/kgEFuS6krjorss4clx2O1euc62XOqIHdAPH94Tn6KNMoOIjkMYHv4oTu5JlfXlnaw==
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

