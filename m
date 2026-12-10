Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0437D606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D6xT1ygJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA175112FA2;
	Thu, 10 Dec 2026 22:39:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3ECB112FA2
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942359; x=1828478359;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=BziSZeKVwLHqdE7CUxByuIizNrrcS9zbFG9E6Oaql1A=;
 b=D6xT1ygJA/nOejBwvKQCiyRTGmCR6Bp9z5xtORJGdA5sjierD7YgslCm
 jsDMm0xaaXP3Nb0b3gIR6+Mk9kfIjoVcJA6Sec3C2Y4i3xeQTuHIUzqES
 VXgBL+eYgkyMiblywAQb+HBz4Iur4OZwb3ECm2vw1S5e4nEIBFv+A6DHT
 ujDo9R3l0uy4uG1eE+YgD8ClANgZ7xReQeFDGdg5Si1PErwfz2WDkNQVt
 GpjqhSOSLu0eMEUbO0ik3rhrQq476mXB/JbN12a5VYLRMROW1puMOHU5e
 9xwx7gLdqDRziv/xIFse2boV4GcRlKWa6loZwr9CuCioPQosXs1Tvk8uF A==;
X-CSE-ConnectionGUID: cszIjwvkQnyAUb4BVZTkrg==
X-CSE-MsgGUID: 1dKIBSg1TrKNmHMZrNlDpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5837344"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5837344"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:19 -0800
X-CSE-ConnectionGUID: Rx5oNYNfTH6bjkjmNhbgQQ==
X-CSE-MsgGUID: SG0iaJhlSoWB4CV/e4s9Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15922762"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:20 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:18 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JyH8NO0SO7nYE/2NEpU1a2Tszw6f4QOfrPBG3thiJLlHm/2t67XjnbWeIjqXOUf4Bkj7kpMpYbwP/1fUeKHMm8jNmLU79DCp2H9XRcvt+bXXfBbJfcpZr9Ylg+HRT10OE388TYOMGOrRCLkL/5K7ElIkaenaLs0113Q5g+JhsofW+601Jh/4aIJjOh/a6otM27gchmbnh0/r7wsZATreue6u7249p37t/cab3agmk1wgkWTCpI59Ve7rg0+1xMcQ16AFKJuWoPzbVIdU7Jy4OPcKlNBKDOGNQoYv5kfGVzNIy38avPHY+11wUbQwzpWLmHWOJAJ4iHnx1OJIbGa+kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BziSZeKVwLHqdE7CUxByuIizNrrcS9zbFG9E6Oaql1A=;
 b=iZQ84+BZiS3+0Cr250pF54oMjtbCcQn5PKCpYAEMtmvGqID3kAH5V28FGCwr7UD+6riRduvm8GfZTEVNlOimjn9wLgEofNiooXCCzEvmUL4Nk5zMBdPJ1STncbf7kmuPd5JkL12dQvoZ0cw3ZxBJ/pHp4gjBhA4Uh/1ELilxIeqxXp3I4k58q4/ZPSHl5Eau0zxbd/vnVsSuW4g9qtdqzPGZul1F4msMnUJNndnfRn3h4ft3aKFH3onW1wN/Cc77RMMe+wP0HiEx3pRJ76jTz2mBdjCdRn6gOUcbhcn0RDfgairu/fZchXCdgu0aNgri0w++nTWU3eycjZu8HlM2Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:15 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:15 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 12/13] drm/xe/hwmon: Do not read the BMG energy where the
 PMT telemetry has none
Date: Thu, 10 Dec 2026 17:37:46 -0500
Message-ID: <20261210223733.1780862-27-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0181.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: a7f7eab3-157c-4927-e451-08df570e6b5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: vSSyFJ284RkeQD6fYenLJn36j4b2vW3jRMi74N1EiBTPoRHFt2iMuks2oT7RA074RrHjo1ZKgoOHRNIFkTjuArrlj/q2g0id4JfNO8DgIZvNMReb772YIxbuIyfSodSZXGU6RCoQEkcqOc3UDLUIw3A1bJu+wZMZtNUrZ6GwAayXPRGkZBlDoIM2HhMvo6BgfJraRLeZKjIZYqCxcDG8JvHMcLQSr7tV5B+9yfwqv3Swf/aoBHkI1yEsMvBl0z/HRPKjVzefqrMedwI3G87xzW1jW155TA+1gpv/D23K2iOeGrVp1llaG5/+Mtef4oyxGZ2U4HQNE17VnBvlwsY2RnGZkqWU3rxyFiMLckUptcXH2oqcVIKtqwYQJvM8/s9uHQxPBj/mic3GP6wvmTERNBGqOZdHzV0RziVji36GoeGzvsWG22OkH0OSjMqvNMPxfmi1JTB+4Avi5+TBUPLMA2hsNYk6/uiudt7coEC7aHAb3e1mjG55Qtd7i9L7xtIAM/6+gprXErGWMDaPDY/5ckWj6XXk2SOhCcOqtnYNdgBQt64bgDNXERt7sn18IhBTstcGSbVyfaAe1T3N2eKFlWj6HfFug83S72aUsc9VNCquC/dFGFXpOUq42TZGorpba4hH1JztOaPfKwxo//yuZ9yfkPwC+ZfRv9R4rhSD12U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qH3nWruJDzgl/pCAj7c+zxX76ijx1pJyeCKKCDc2QP99gR1m1SlqeanOBh9E?=
 =?us-ascii?Q?zprDKlHXwIuuNsBfIsuiY7wbN02ogySYOyQkT6DN61M8n9myn+gvtpHGKDkt?=
 =?us-ascii?Q?UyTLxdBg0GC7W3xjDJlIPJdCQsVKnDWJVpCZT3rTHuNXgp+7/NzpsZbr2KZM?=
 =?us-ascii?Q?+lP9zFuDMZwd/SRJM4aS4GJPO8lT84x7FiAkIjylH1t38XcLWdFSOilHZ8Eg?=
 =?us-ascii?Q?BsE1KpczAg9VejcGaVa5KUsESjMRQPZNoBZExPw4ItRMgT8Nwi2u27UzuBeb?=
 =?us-ascii?Q?PZ8pxuB6XmkdhFFk25GJi8V9lTCrXMLM9Hp2yJF8Zx0ebrL4UjFcuD6DVfH0?=
 =?us-ascii?Q?Pv+tcTpV3ocgh54mrpZYgsBRKbsxQLuSLzFlueZb8WygSwzSe3Kyu01G1Bv0?=
 =?us-ascii?Q?A6J9/jdBcUNoCuPKedkWi0PBsHoHwrS+qVBx+HGglLYbm3QFVBvoVL6NRzA+?=
 =?us-ascii?Q?uxvmDqj55+AzMv6mdd4hAZEeswovvSbIhPjBghozpiCsaE0tFQTXVsbxK/OO?=
 =?us-ascii?Q?H7IYBTTCguXWbr88SyuUsWC/6S2Mbf+k8ts0qaEZWYznLWgGbTz59zUr2Mwv?=
 =?us-ascii?Q?n82fphelWB4RbIVtiT3R/QfxsmHLer7vQqh/nlg42gwqAch3uDh6EHPUpmDm?=
 =?us-ascii?Q?OHE7Gg3mUYEv8dO1yt0Wf3HWbDfehOxjzvBIkStiCrfbSZF+IvnR0YRZTZ13?=
 =?us-ascii?Q?AJy8s1tXjMMN/hcN/YmY3UbAs7LSgrtlMn24dgzzkXTxdPhnXmq6ujAz4q7f?=
 =?us-ascii?Q?yYaRgQqrlXT3Aqau+5yqzS3vXuRN7t6ie6y0pXbQh37OWfMTEf1TbJrAzTS2?=
 =?us-ascii?Q?WqkiewlihsVJGb9FttRCmno2eHCSH3WuVm0ZWXshcHyCCN1+FSZOm+4p0Mx7?=
 =?us-ascii?Q?+0agcqYvepYdF/hr/TrRuGWQ075C2khaT005bWE5BdlPFJ3qprHeGwGeNu+T?=
 =?us-ascii?Q?KsvtlzoF7jkoLeUo0z2Cb/owbGIMh63beLX/AeXRRqXBGolmGEW+adPYEeFh?=
 =?us-ascii?Q?r5H8fp93blOhFqUYjNfW7twLcaBFZL1Mr7cgaaskdLedD5NtEsdZZGG1i+ck?=
 =?us-ascii?Q?Np8B7ztRQA7nl6cz1GcpUZZyr2hquVErle29pNZGdULKtU/OD7OWlXOH7cja?=
 =?us-ascii?Q?Lw0yCnAdNlSu5x/Xzej8Sb3KaIbkPC/9itKzicMkp9WJ1eYjSb2mXHU+xKxb?=
 =?us-ascii?Q?oBm5B8RcO82mqll48VvMSzubka/haQBjurNt8tqa6WYiJwWMY9lzhgMbT+9h?=
 =?us-ascii?Q?O0hY3ltYmkDBkA1ckahYF5UF0fzQa5Mi903NjS4ypGpXx74J/J3o8QEkt9J+?=
 =?us-ascii?Q?/1horGfNJIfK8p2972KNex81Nt82Cs4iZqcLqFwn7Lmx10TN8Cve73T7nCyD?=
 =?us-ascii?Q?k+EqBbQo5hACbWMm/rCQ8bwZzRgQTZlauY+kxQst5pqfqAM5qJ03h+V2+kfW?=
 =?us-ascii?Q?J16BBhUxtoT8wCA2Bet7NpPT3JGsp86CKnCFXMf8QNL1OSvUlHArsVfpB+9R?=
 =?us-ascii?Q?gOldOwBOzn1fczYAiZKpXjPd+oKvn22TcLQR9dnX2ST9bulw1DEjyJxXfojg?=
 =?us-ascii?Q?0PwX8DPl/JnoSmyqEff/5JVrbTW8jJgHOQG88t4AiuNsjT4i87qXeNihdWJa?=
 =?us-ascii?Q?C8Cq7mUKgflvpuqI1R3ZzuENaJoffXvCQbh8KJ/CEM4RLil+S8PjbbIADD1Z?=
 =?us-ascii?Q?QmeWO00eBW5L2QUqJa3eF0ZSLHrro1sm+m0YrURDDmG9x15b5v9Wfu+EaGim?=
 =?us-ascii?Q?55bw2eJX8Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: F+PC4y424tW12HmGg3uCXYjcaDgfCv+CcgvmJ3vnuKE5Zos5MAAjYaXW9BMOUjZgBzX9MPY6VGVwmgtYn/+t6ev/+P9jVeDO6UN/vFcmD42ml7nUVzUzi/p0VvlalgvTGWi+EWvJ2DuIbpd7rYOjk3g2TlSpNWfkUchAv12iO3lPXw1boDiTO3CkalbHxdyPegW2K75ttssCL3S1UHkapie2IKCmZAw3wNxEF8fethSs22/ryM3bXZMxiCDqOlxRySNnWe8xgSraxsKmsvCBCaLAzz2HPZR0MaJ51vzmSKKTtrtkkOA2vWZ6ez1RxtiJW6EHGoPHSd2HN/KyyNNQHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a7f7eab3-157c-4927-e451-08df570e6b5b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:15.4163 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mzb7hYllVg+IJM5mXkhUEUFEwHWTMyyNuLtRQzYb0ia3pKvtZmN4Xo0wikb9MIzKdIlY4shNKa1E2c+JmoXAPA==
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
index 7b89bdfd8ae3..a1fde1e35ae4 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -778,9 +778,6 @@ struct xe_pmt_sample_def {
 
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

