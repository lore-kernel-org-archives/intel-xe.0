Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486B3606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PtTj81G7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12B4710F1BC;
	Tue, 15 Dec 2026 03:36:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AF3D10F1BC
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305783; x=1828841783;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ZiKnBQZuWykbr7J0CJnfTnP4Tg8enjq0mmnlouKSTL8=;
 b=PtTj81G7qsfORQTt5hG1BiiU1NH34zW0QxUhOjeF3Jwg6veMh5Z9efpR
 mvj3tHXlJ7Vp7RTlB0uD1/iXW9PA140hAsVpcbUKbgjBE/ydNomJflvmR
 woxMZZ6yDifCSzP4WE6lI6PWzlQP39fyi9sPfW/Q4I9diNvPnLG5Ej0l/
 Knp1apJig7cphMS/V5/fFImDurppYxMNQ88XoxbWHL6QM2vhamJ/tx/fb
 /cBGNAuCvwJ9TcdKG27kkCumxBWY8MT9EO5nkwB8pOJVK+9jUQw/x80va
 MIu8x+ugLwzNqtWNPIdssz9Bi6db6wuMmeOuH7B4afgJKuRxUmfcc9Zsc A==;
X-CSE-ConnectionGUID: kfttz/+eTGa9Dyhy0C84mA==
X-CSE-MsgGUID: ycS/u3xmTnSlb2eCaXVJZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342583"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6342583"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:14 -0800
X-CSE-ConnectionGUID: 42X7BvjCRYeE1/m8/t73UA==
X-CSE-MsgGUID: ZnHMlwulSp+X8hCBnlZSFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16889506"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:36:13 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=apDPwWfttcXIZ2Mwzi2t9F9Co9VQ16Rg7qsugbfJqqFLFDcR42Hwv8PbRLlYMpRPS2E047oSyWDlbfo9RO6KPlLp3ussc+88E7RP89zJC853WHcsQu8j5VaxQ9sYSK+v8HGQ9PgHfwWzc4UaYxd/CMDFaKPdwvrWxnMwRxbxeUpsTA2tgw6hjZjFd8IoBq89klhvUIujuoZCZ73/FLUDGHhFli5C75VFMWP/xIvHdDxnvfN8B47zHBaevBMjgeWtCVuYykWLmaDXYdBm2Hbb6cC7cxcZOhxYe4DVSccPtMZ4CH1VatDw8ufROd2eGbetvePAiiq9imID+/rsK262MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZiKnBQZuWykbr7J0CJnfTnP4Tg8enjq0mmnlouKSTL8=;
 b=eEWanVCLrIXAQE8shd4mhRjvUZGmXqr+yLqji6PdK/niNsQCueaZa1nfU88997Y8apghouFl7kyybQ8Ah3qPcbHPNsp0MyLYfaG2H6a3svCQf3Qb5e01uqpp+TwH6oOMR5EXaK+capw287F8hTIY0JPiW7xSw20Dtamz7zO3zH1ZMsvpOd8Fzjq6JQ2Kr3JggxjjZ13QISF+NaNYlVO+YDuOeZwr1bhSPSnV3RmcmKBNCOj1RHOEBbTcqV3JjIIBMDrYurirS0Y2k0WRh7Dxb00akm3ekCSlP9dZaVS4HyFweivB9ThmqDikzBQj+GIcYreUmeQ+sN3yYxruXR6yxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:36:11 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:36:11 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 13/14] drm/xe/hwmon: Do not read the BMG energy where the
 PMT telemetry has none
Date: Mon, 14 Dec 2026 22:35:46 -0500
Message-ID: <20261215033532.2970763-29-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR17CA0049.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::48) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f7f9f7b-17fd-42f2-a5a2-08df5a5c8fe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: qoyenZoylxv6E1gVCe6p/AgiipPpnu85Qb21Yjpi8HckTQgI8ByIkSTPZqO6abv4/DKlx9A74ASM1NHwaEbpKiyMFRcUrq9uMkQePeuWEmn1rit5KRgzlS4PiEvkWa0z5+TzWIq3aXvu80YqYhZZnlrfjIY43eHuPj/HMaV7wrnF4cjZVNhIdb3NytNyXKCEoNKpG4plJcr31oFF3pywyTdyB2BJCZdbt7wU0jCS6HKI/OFir5Pi5DFCj2HAhb7QX8DWplOsTF0aEFJkk1w9J812GuT6R/U0TygS8iDjlitFfvHDZONGFjV+Ivw656FJgI8v8x/n8lAOi2pQCLlVh0cMdPbltH3Ge8aNmLUBqLr8qhk4CwIkz8E4XPlQEmMgw+Rk5/grdhYmEL/MUcTib/8OtFlPwCnlfCFxdR+coISkEPtsPWZjGZ7ICFN1cAODPUTtO6R/ma4/nX5npQfFfDi0l/m29Y7vxuQbiNeEDBgErwaxHcOsFbra12ByoEGkj349fC0IJlHiAZE6PiQe5vcA3cTDNs8Ov8T845gGgG9UaHwuuEbNxllJ7wD3od1TMDvvMp14Vk1pgYBVEAPCSvvjkHcojznB8CTFQSgSuvTDYi2p6KkvbO9TdqGTP1wgIeNWlEujzomgYYYSOAGxzLyunxVmvCs1D2bs7G9zcxQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?saNT191jIEsXTpTe9C7n3Mk+o8m+1kvrNemkd8RSw42GVfL/VQdnZonZum3e?=
 =?us-ascii?Q?jcduO6EssDCxbgWfdWAHoGw++qo8AijFh81b6FncICIqXBYfyCeYf9EB5m5+?=
 =?us-ascii?Q?2cJ3DOtXZrntj0RJipdegorrsze9ylSF/YuPqqBGbAS3UjnDM4Aws6z0BZRq?=
 =?us-ascii?Q?hC7newFwujv+iLUz0KWFH/bQfBWahQGVoWIGXPohxyFwbKKTvyWSMieQ8EQb?=
 =?us-ascii?Q?nZKffDnj+E6hW53mK+A5Wn8phe7YgQbu6LdWHF3TqAwfBkagMZCdbwJ2BzSV?=
 =?us-ascii?Q?mjM0r2IsslVbtJD186pzdvdHAM4kiYrzkx5fJke5qmXkRUBOjeoBGQ1//tdF?=
 =?us-ascii?Q?2NKxsgkN8gKH3z2J9AbLomW2MtA0YFZvAg51aa6a1oeqL6Wc3vHLU6VdA6m2?=
 =?us-ascii?Q?PsAvPdB3uoMlwG+TA0g+jSUn8cMV7GS+13FhkMNOC3kGjt08wqnb5NU0Q7aV?=
 =?us-ascii?Q?ohtiKs2sLo2WsJpHDVGnlJrd2/NYCHSuayPy8fhUPlEJp95iJ2CAZHaAOubJ?=
 =?us-ascii?Q?HR7oCjDBKQ+p1zZnaSQHdzY51/xj09C5e9l4D4HLodRD0aCxB9HdLxMkFT5k?=
 =?us-ascii?Q?5FXxI/SCtRnQu6cxQJWAJ6pYxlJIxP08/rS6rIzomzz5JnH740icuaIMNBWE?=
 =?us-ascii?Q?eQ1AJ3apFwAgZB16jhJoY+RiKUSDWoeXRmdb0x1N9wQbIXzOpvEeGo7SRj94?=
 =?us-ascii?Q?JbPkU8vGaC3rD9e27SmxlAqIrGbOLPk+8CJ33c9RhTOrojjrqS7E4DTre2v9?=
 =?us-ascii?Q?iQtB2j7HtLMYZUT+r4TQjL0JszFHURBkEgMuWq2Yp4SznXZEWUbqwN25MHT2?=
 =?us-ascii?Q?B8J3NGMB5Yl7Y8/JLBW+r9fSQU59hkILIgJOsJB7TlTMSAqcb5l79scT0I72?=
 =?us-ascii?Q?rZGGYKSqRlKKhteV5N14g0v5DbWUKL5bHQIsBu4re/7IOWOxNgWXaDkAVyWu?=
 =?us-ascii?Q?JGsL9O/Pu00aXdXBtW8IfyQoz4qn8ieug8Tpx7Z/QymJl/qn2pI5DntFrdM8?=
 =?us-ascii?Q?gMrw49411Bi5eFky9N6j5rEYEh89Y1eJ1bwSA4lJ416ItS4zXoZff+1SgJ2/?=
 =?us-ascii?Q?16im/ZkuaEABigNT2Men+f8kkA+NWFtxU/Kjj4y0eC8JO6HgX5OhSFggfpTU?=
 =?us-ascii?Q?hYv2+MiPMFHjaPN3MD1pUu+NfuJgELwl86ikmq5FTXNp3znauoISrVOM0LNS?=
 =?us-ascii?Q?PHsCAsA9/VzS+wO6h+mBefvoTMGCUprXi19CbqyXenM771gq+xhMDjrMMJac?=
 =?us-ascii?Q?18Yd9aPgq3sCHS+U78IsamwGTEBwawtebk+0OxihnFbaVo4Fwz0MRqTz2cmV?=
 =?us-ascii?Q?2Qd8Lgm1Sy4tCupEhkPK4nZ0BEiGzU8xIDNxUUmQCJn1v3MZOWU6HcQgGBd9?=
 =?us-ascii?Q?TuamGh0rwLKB27r5p43zruQ/G74OiplyfcXVf9D4qxQeRrVPg3p4UrDohUxM?=
 =?us-ascii?Q?sUQ9N4TxUGoKp9C5B8wLabUFrJH0S8m/3vkia0Z5/sNIZZ0kCAyGRNve9CyX?=
 =?us-ascii?Q?ArpZFVO796qb19uwtWau/BTCCvosGjvJ7wcmXsojD4CbZz6xVjrwno5ErPBM?=
 =?us-ascii?Q?ATooPiBQw8ReHXdTFWdW4NBhzhweq870A0QB+JnDGbP3oJTmiGI9+Mw8NO4e?=
 =?us-ascii?Q?pa/ZWoyw0ZqU5lOx7w7TjMIG0MBC3bJmZHlbxVHXYSNc1vx5IydV+lw554wD?=
 =?us-ascii?Q?sftdyUEedmjcXTh1PKqfKOJlHgzksvQf7LwaCrIc8+yqDfj5IlHsSWKHhFFE?=
 =?us-ascii?Q?6/hO6Y8CBQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: KwOdaoyYgDQ1PPI2u2wwOqd7fldETcQdJB+jzRkALC6cdwjZeVpYiNpXYA+CD9r0J8Xwx2NPn+uFhPekJopZ23OYSvulVExqtB2XrIal62W60AQ4hcfAi3GkKxFZa84xUh1PjiaLUKYWFBZr1Xre2kSGRniRcbP+RqBKhQ5UZzQHeuDSSlXafHpTLzX2bWB65C5K1ODcsRIACKhn/Pnw4bplxLKEGWbxqV1tu1EuRZQ52HZk0nYYt5dRl1lk4JGmS7MfsGXP9f3xy4s13eXgl/laKo9rDBfz789D2dJjxvcge3dyeo7v9wjn/dmch22Q8VVAH/F6AlF53IUpA/G1pw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f7f9f7b-17fd-42f2-a5a2-08df5a5c8fe2
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:36:10.9624 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uXZC3yARAFshPPvBKewV+tkPnAa6XEv2WQHIVpjFcM4eFEXy0KQSpM7Ct+BL5yH8YNNwQ35K3cbNZ42eYKXuHw==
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

The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
energy samples: where the energy is read, it has ADM_FREQUENCY and other
ADM samples. The energy attributes are only hidden there because those
samples happen to read as 0 at probe, and would show them otherwise.

Leave the energy out of the definition of that telemetry, so the energy
read returns -ENOENT there, and do not warn about it.

Behavior change: on BMG with the first PUNIT telemetry, the energy
attributes are never shown, instead of being shown if the ADM samples
read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
where the energy is defined.

v2 (Rodrigo+LLM):
 - Log at debug level when the telemetry has no energy (Karthik).

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 0c5405d3aa4a ("drm/xe/hwmon: Read energy status from PMT")
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 6 +++++-
 drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 767c6b29e114..4fecb479a7e1 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -809,7 +809,11 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 					 XE_PMT_ACCUM_PACKAGE_ENERGY :
 					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
 		if (ret) {
-			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
+			if (ret == -ENOENT)
+				drm_dbg(&hwmon->xe->drm, "PMT telemetry of the device has no energy\n");
+			else
+				drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n",
+					 ret);
 			*energy = 0;
 			return ret;
 		}
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 30d0600d118f..b7efd8132f81 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -790,9 +790,6 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
-	/* Not in this revision, which has the ADM_* samples there */
-	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
-	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-- 
2.56.0

