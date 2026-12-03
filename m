Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81AD606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=StBQBn2m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEE12112B9E;
	Thu,  3 Dec 2026 20:11:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E46DE112BA1
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328659; x=1827864659;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=I/yLLhWiLvl/ipsX486aGeJn0mBMtU2ZYzQmkg3jutg=;
 b=StBQBn2m565E4LmGiblrYYMI+fQy+esEmvPnfNCDvnv4UQ5r5kLpml1A
 VxJTpq+rVrSLVC41UouCSSRdXS19zQiLtHByThM8OBYWWAojvpkTF+uSV
 XzxcUEoBbv1MtiiZv4Bv+JoKlsVE7c7YWzbWuuKtY1jsaluQIAbUBsBE5
 d17zcwUUmwzi4PHMp4NLwr3QXkwke9r96emK5TBRdKN7MVD276i/0iHi5
 3dCmGMn0OdMZuVNKwrUj2vXJefmiFChjxgo83ZJfYlxnWJ4CnBSu8b53h
 U/Dbf9Mq9cPEvMp4FpIptJov5anuJPtYXVmcU559JaZVvyXlmKdqXgZdi A==;
X-CSE-ConnectionGUID: cun25xoERj6XC/irOuwEWw==
X-CSE-MsgGUID: tEd6nyX1R520L9YgkjKPvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5158904"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5158904"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:59 -0800
X-CSE-ConnectionGUID: jPjP1ZWvQFSt0C25MpMQcg==
X-CSE-MsgGUID: FkNiKkllTiSXSy65W+SlyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15551685"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:59 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:58 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:58 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YtZphGjpaX/ussyQQdUoQ9zB/AxSY6rCYQ4h3oAB1vvIMO5L0WR0jVSMyvNfO/T509UXEVdlGM2ypO1wzJGVRfHrhKwy12n0H3agGXipxxiyLjYDuBtuCXeR5a2sq2n5JmBiU1+5d0fASpr7WTkcKhfhtc7jgYHZkaDH8Nw6kVcYRVgxC4Xw6r2k6xe7NqHp607810l6nwA4AbZoskd7hMylHS9tlHVEbt0ir1fa6u03dn89hjmhdopg74J6RRsJIbHPtz0qPAtgNf3Ae77HzwdGlrxmNx0XesYiCA0f9iZz3CJ+Lv3spcOaIsawZXoFhx54jjJQKFE54RD2nirLVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I/yLLhWiLvl/ipsX486aGeJn0mBMtU2ZYzQmkg3jutg=;
 b=osBzruxPYpwkkyZ0B7LJgOJdgPjZlJKJ+hI6eX+2grjwX4sz8vrViXXoAR2vm5nv+LrpMVAhhMcXQR6/Ad8i1Sd7ANTGcRwkVkMOimd0z9ReW3Ypx7TWipJUsonDkpOK7wRHDRNNLy6D+dQhZ3DlDou4JEheU83DvfRP4vHoDOPsfEToSeXM6EjoJnN/sbyInSo1zLcIJbNFRbXFzkXJE+nXjzMyXbIQZVT80jWItTmtyeO3ktcJcEGGQWhNwWwwsEbokbibvknimo0ngDrTbQlGwt1Al+CKgMiYXGXf3GO+ZjD7XuCJZz+aR0GiqxLKy6uolwPm1nkp+neBgu3Nrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:51 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:51 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 14/15] drm/xe/pcode: Read the pcode version as defined in the
 PMT telemetry
Date: Thu,  3 Dec 2026 15:10:18 -0500
Message-ID: <20261203201003.2301159-31-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P223CA0013.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: ff1702dc-6bdf-43dd-70ef-08df5179874c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|261021130227099003|10067099003|56012099006|11063799006|261022113327099003|261026121527099003|261026130827099003|261021121427099003|261009223027099003|261026135527099003|261021135927099003|261021133027099003|261022075727099003|261026140227099003|261028144727099003|261022115727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: lBOFEWNlNvyLF84tF+r0bTBP8WRCqtUrNSYLJoUg3TOlr7R/QUsIYXmAGPSkKyNmnK+XNQ+IzB+qIWj+7ofOEIyzLAAc0DycBx2hFqRjg29vn75VW53S5fJPiBUJnWn6+6ay7KY/rP5lnLkJgdZrMQMrPk7ZXD0qR4PN3rN0X73vDrp65ImM/GFoFM58MuV4mleBw1l28A4rqY1sHKTu7KCnbfDknIlivM4SUr1Ku9lTbc42+5hcLfBY0oSbDK+SMj2NCYTbf64Wt6XYXgbO47WHGpMJtiLpi45UUY6JYN/bBJKcE2fd1PKhoyjQ7hkhKpcsY2UGguD0tBIoGyZ6zvegS9M8PY9BHAcHWqfKGVS4gfkY6WYpDZWxpxNAGg9s4eolmV7+rNiiA3SPq24B1hysZWFDPjEDGyYyynlsQHuPmuvzDwqI9TBJx2aLUAWfqP3sdGdWKcndLOQiwo0FPFymd4hJKTgV91xRjylczjex2N71xOQR0vXx4N80s17ikiqlHv9USMPYYULgAigZHJAjHeA8Wp1k7/iq+pnaALgsRyvNiT+azXNkxSd7MWcoKBW37DYU6WRY68PdyVmvcSsg7yphgJRdRYIjbi9HhmkE0NaAd2sjO99WpcpQs/aLlfzD8cR4nHHzLGp54ShqWNkazjXlfvRs3zG6wuQulz0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(261021130227099003)(10067099003)(56012099006)(11063799006)(261022113327099003)(261026121527099003)(261026130827099003)(261021121427099003)(261009223027099003)(261026135527099003)(261021135927099003)(261021133027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022115727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XBKQrvL6C/bwm+YEK4m/8a3Or38IilmCMWbtv+ozG5D3GcBBAAMh6OV7ShWW?=
 =?us-ascii?Q?EU5arXRWU7w70dp5Z0aJYu1gDuoFNQz1LXUZfVj6BX5dX1po1o/JEEH/gOjy?=
 =?us-ascii?Q?9b7RjEdrRnoWqfcy15T8Jj4aqxJkqoWZb5PgyBrEkbPVT4gcFHgjPW02UCKg?=
 =?us-ascii?Q?iq/1HSCqPmpPYlWwW/9SakphopMZlIsuA1oPn64CjDRrpPMR87kHpOZHWkKn?=
 =?us-ascii?Q?gzGTRGfDkpET05rV0Lfqz+v4oJEvnbfMXEIG5SRkM2D2FqXAdazd497Do6ao?=
 =?us-ascii?Q?RDIYL8RVuRoDlTCUmwkUOsVnDFKKkCSowJXqMYTJInrrH7xuoU70Byoi1ocO?=
 =?us-ascii?Q?d+IrOFI+oDzBJ8HMOd6zUe2AmxbvewhJKyC44lwqzssffNwETyFbzxV2S/Pq?=
 =?us-ascii?Q?Ge0ZBBiEq/NjWgNJnHnOGQFJFcC62wJp2LSslGBZNY+yOGw37IORRt/4Qige?=
 =?us-ascii?Q?7oiuh2SA2yTj0kg8LRMoGHHNI2PJAHSy2gb8TovwPABTgjjphbkKrt92F5zG?=
 =?us-ascii?Q?hMpNCX5UyLEaNr2+v03P+keWsNVofm68c2wGuMAzBAPKcMOunQC+3q66DUcB?=
 =?us-ascii?Q?as3szpxbbQ5qfUNJuz2uwSMGxSe/ctGys7tQD/p/u/62K6JhX69oMVsA6UCh?=
 =?us-ascii?Q?+8k7Leq3wiFm90ImElvMHhFljrIdmvPScdOMOAv0UlpXDFwtpoaimyRLg6KJ?=
 =?us-ascii?Q?egPCBJuTQEUQMJNF45F4XZxqdKi4U7/q2OgYtzB3sSirUasujzrY3fk3nAP+?=
 =?us-ascii?Q?1WrWrgvQs04DASkT1KWTNeXvuU2Drgc2Q5bJkqXL/MQLx+xNfwaPbyRkk8n9?=
 =?us-ascii?Q?VpvmtlGkJ7HB4N3MtA5D2XSlsMdWRr5vOFQyRaXltc5PTIhBinJAMABNZRpF?=
 =?us-ascii?Q?8b6JWrscUs/qt0flB4qe6Hc9HinGbA0Bqg/n/Dg3Zx0iSe5/ELd2IQUEk6v/?=
 =?us-ascii?Q?QfzBX6F/OHB+9imuH8XL+m/k9oZv78LJ7hBHjsvVwv8kHywTyi6b433NlSY/?=
 =?us-ascii?Q?7t/GWUAebDNc2faRr/ZKVAOlmFqTdizci9meJb4IJE0V7aUPWhkQPMYSXzts?=
 =?us-ascii?Q?jZ7TAGmajA8K5Mwx1kppTftAAq2mXs45umEwX12srxoUE0SC7uFa1ye7SMUG?=
 =?us-ascii?Q?k2ba0Fhsp37Y+7BSFEp7bo1TwpFHeNBV/pGJLuwgIl8DYYY6hT+U1K9BLVIA?=
 =?us-ascii?Q?GO0V6rco7+z+K4Q5t3up4ljBCr4/o7myyCQRhKadS3IAWJUWVYDa5FkrcIKO?=
 =?us-ascii?Q?5GkC+lTL+fHwc/m9BGOEzMjHQi2ZqMadHANyTXuSKNxjWQeAaadG9BRxJodT?=
 =?us-ascii?Q?DawRk2hrgF/udDMx6FFJkdFkicRg1ksG7Iko4erHLTdN14x5rVQBKDWG2MDu?=
 =?us-ascii?Q?1FGxrmDGSbA887TLyN6XpxA3mdzS3i22m3CnPON1hbfTBiXYQstR+kGl9kt6?=
 =?us-ascii?Q?aNTFzCuaGf+qaWXrk29WCduFe2bkV+QoLwkogWVv/P1YWSFVIDU38pMkooKw?=
 =?us-ascii?Q?eYULMxCwGhnuR5v4255Lxy5Mstmb/wZtWt6/9RVCmxDMA6z1XIqlx8ycMMZr?=
 =?us-ascii?Q?BFx9hTHUpslI5EQLv9XmH+3xMdNiXPpi5T0B9QtESOZmZtZWV7++1wYwdcJF?=
 =?us-ascii?Q?3i3HD6rLKbzxOkKmU+nMBKNIhcf1JZ6t3f+g7enb77j6nO0oFNt2p9zjftXf?=
 =?us-ascii?Q?p3zs8BIZlxyi8AnmHJKzfYh9ceNo/xCkBVNm21m/w6hW+PyVh9upU9dNCcK+?=
 =?us-ascii?Q?tZFHx1EdgQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: L50V6ZbuAuHE80wEwuv8HfGE0aKhqWovYp8r6FGIhOFnLIHjDOmbHXphuKS2LFh12249Kvr0PhUrmqs7cQmTGfRLRz9X5fPdzmW1hR2ZmkxHuRUukGci/bg52LyPRDb4Rsz77SjUrGcyN4Gi1IGvuyjGvwIOEnnJNpH4MPvapcJ9FRrgVfZalttxRlk3Lp4elD68e3DTgERwuI5MIYOE0pf4wOaQB1lSyFDAaHcS21zoxgM6cv64a9MunSFlJOXHITkZe63n/2JH+Vb5izem2/t9fNcE7jIb20dDrYi+jaHPOOpd+u/vsFjZ9CSnBrVWo+npxGkMBLpN8o1/5tfHyg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ff1702dc-6bdf-43dd-70ef-08df5179874c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:51.4671 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YblvZfTe98FIDv3+RDUgNvwoTtJyHttIQskPX1biuucUW5PICsFW8NbXlasizdV4edGyvFs8buWVo7HDVBdaTQ==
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

The pcode version is read by copying its whole SampleGroup into struct
xe_pcode_version, which takes bits 31:16 as the major version. In the PMT
telemetry, those bits have PLATFORM_VERSION and STEPPING_VERSION, and only
bits 31:24 are MAJOR_VERSION.

Read the MINOR_VERSION, MAJOR_VERSION and ENGINEERING_VERSION samples
instead.

Behavior change: the major version in debugfs pcode_info and in the pcode
version debug message is now MAJOR_VERSION, like 1 where it showed 273,
0x111, with PLATFORM_VERSION and STEPPING_VERSION 1. The minor and
engineering versions do not change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_pcode.c | 15 ++++++++++-----
 drivers/gpu/drm/xe/xe_vsec.c  | 20 ++++++++++++--------
 drivers/gpu/drm/xe/xe_vsec.h  |  8 ++++++--
 3 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index 58f9044ab1e8..29d0ba3232ba 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -413,19 +413,24 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
-	u64 val;
+	u64 minor, major, engg;
 	int ret;
 
-	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
-
 	guard(xe_pm_runtime)(xe);
 
-	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
+	ret = xe_pmt_read_sample(xe, XE_PMT_MINOR_VERSION, &minor);
+	if (!ret)
+		ret = xe_pmt_read_sample(xe, XE_PMT_MAJOR_VERSION, &major);
+	if (!ret)
+		ret = xe_pmt_read_sample(xe, XE_PMT_ENGINEERING_VERSION, &engg);
 	if (ret) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
 	}
-	memcpy(version, &val, sizeof(*version));
+
+	version->minor = minor;
+	version->major = major;
+	version->engg = engg;
 	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
 	       version->minor, version->engg);
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 6db8733bef83..485cdc625517 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -791,8 +791,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
-	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
+	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
+	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
@@ -810,8 +811,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
-	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
+	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
+	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
@@ -829,8 +831,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
-	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
+	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
+	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
 	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
@@ -844,8 +847,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
-	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
-	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
+	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
+	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
 	/* The BMG offsets, not the ones of this revision */
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index dea53a646bfd..f761f3a37eb3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -16,7 +16,9 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
- * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
+ * @XE_PMT_MINOR_VERSION: PUNIT firmware minor version
+ * @XE_PMT_MAJOR_VERSION: PUNIT firmware major version
+ * @XE_PMT_ENGINEERING_VERSION: PUNIT firmware engineering version
  * @XE_PMT_G2_RESIDENCY: package G2 residency
  * @XE_PMT_G6_RESIDENCY: package G6 residency
  * @XE_PMT_G7_RESIDENCY: package G7 residency
@@ -38,7 +40,9 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
-	XE_PMT_PUNIT_VERSION,
+	XE_PMT_MINOR_VERSION,
+	XE_PMT_MAJOR_VERSION,
+	XE_PMT_ENGINEERING_VERSION,
 	XE_PMT_G2_RESIDENCY,
 	XE_PMT_G6_RESIDENCY,
 	XE_PMT_G7_RESIDENCY,
-- 
2.56.0

