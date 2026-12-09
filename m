Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4522F606A33E
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GQbm6fiR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C0AE10FFFC;
	Wed,  9 Dec 2026 07:39:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0893B10F985
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796801966; x=1828337966;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=/F+NA0+WZNFyf9zDhBtrBhOZK+tL8Akeh6NaM+QgFlM=;
 b=GQbm6fiRhwWVpDZdqO0WvRzPmECOXho+8aqhwivLz/rBLxkosatHl2FH
 OiXj2pLkj7h3Pp2Bbl+dkjmDEnxiydPv8Haa3anc3Z2G23xo7fKY2JjSQ
 4tZWAlV3Pf+Nwchkp42wBFsqwsdxae22Fi0TLVTqKf1+P0G73azV4lXwp
 ux1xi3Ll53c+XH82FYy43P//cLBza93WEsfituiG2CxLMgj59lUFEpJTu
 Bp3YJGve7exf1qPKZrkRMSY5xY0boCfKBbDP4zhOsLDoBTpX7j54DvKgM
 r+B4aTOll2ZxkbFx0BIGtuiANnMGn5cEip6HLKhN3+S4ShqOBBobVaQQF g==;
X-CSE-ConnectionGUID: Bc9giFNET+qElgCWYAGaQw==
X-CSE-MsgGUID: NreHUK4ST/iP9rn04sSRQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5870094"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5870094"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:39:25 -0800
X-CSE-ConnectionGUID: VThgNlneRzikrJRCcUzafw==
X-CSE-MsgGUID: 5k524jY6RFeNdNwUvcdd3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15157786"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:39:25 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:39:24 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:39:24 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.13) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:39:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pb95ymF6uDKwqY2Ioqhigm64U6CSAM8AxtDRCwWj7i8fUx/NoJj4IgZE6tTn+kGKvFhD1iXDVfIIHgI4eXEvzwLb+Hn3wTufT/Jr+87+eZTverxIoGpllzlVlid4mteeflBJC++DzL85Xx0G9JM+keF6mjgawj8KJxioun54DReufcv2ze2knG8BEHMuWb/ttgXKsuGA16bXjqgX80Pn9awc+3O6NrIzLWHJoqTc+4iDH0AsXvEFGYDmVXAlm/mTkTTPl+RoZbPv3be8AJy/cjivE5UzJdzEEeZiqasGQdYOYWZu9VlEEoKjA23jZd85HnREa5X8ZGs6aPDjr+XAHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/F+NA0+WZNFyf9zDhBtrBhOZK+tL8Akeh6NaM+QgFlM=;
 b=p+z/cZuafBFcHXEkMUY1lMNPtqgNm1XGx+qb5bzkaM+8SW/kfq7DG2Psur8WiQ8XT3fMz0I80frfNoGV/v9VEkxPDOd76NakDo28+TOax880gYvg4Qbmb+omB9GrlcNvsRh1EC0BiqamgGCzgjeCh+XcOUWLVHSclb4iDp3827TSMMA5NH1cZC0/sEOTpSy0ZnPx2hgoBtUYIy8jrWd8gkgrNjdiyovLnz5A+qvzPfsXAkOenxBTb404+RZWrhwu4Bc5WzD6m8Z0TmWyMcHAv7+Haj6q2ybiD/N4KbJ8AdMPD3H0jgfp/2qc1ewhFO3uiMj/CZJ3dVzE0MEQIIATKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by SA1PR11MB9852.namprd11.prod.outlook.com (2603:10b6:806:4da::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:39:16 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:39:16 +0000
Message-ID: <fd977d77-e724-4db5-aa68-c2d060e1f350@intel.com>
Date: Wed, 9 Dec 2026 13:09:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] drm/xe/cper: Add KUnit tests for GUID uniqueness
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>,
 <raag.jadav@intel.com>, <matthew.d.roper@intel.com>,
 <daniele.ceraolospurio@intel.com>
References: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
 <20261130140815.2227101-8-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <20261130140815.2227101-8-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0002.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::8) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|SA1PR11MB9852:EE_
X-MS-Office365-Filtering-Correlation-Id: d28ead30-205f-4692-af65-08df55c786ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: d0uy94z2WXCGbAQkI9tcAMwRj2sD35WZ5oEcy8hEG2/YJsLCuUUVWIt987aj7kAFq3aBGppEv1NEbT51/kOlLung1QyM6D2vd/g8yZa6gDYaa/5ySvUWrdwHCR9lcc9gJFH5Vkb1phQqavhycg4oh8YxUc5gt5rdXEVc6T+5tBq4x0+2+tAvGL0o8MVxXtuxIHtWUVWnJJjWDtp9959SgvmybDu69p3oy7kgPZEcPmjFoT4q4kXi/TRf1mnwDZVgMRwDEnZJdEXC43G2pMBDjVgK3ZhOzBMOOvpNPT7o/4PU1au/ONMD0GfxyPI5EMCboU4LrdcJCV8W6UovAfV59Tj8SXnIcnhjU47Jovb0s+vGO2BeJzqaAhFczceaTmuNpHVQ9gGay9ZwOWWUtKr9GOiXz5sGXarVzFqRy29kkNmWs7PRjcSSlSivljlcsMtjjDLMrxtisbeYfW5jiptSj4r+Urpzy9Qz1YxgBuowpWBy8AlBA0BAl1FQoQ87K6UG1c9O+3KqGe8519DOxG1/KS16bGwfjyrN9VilCIIfPOYgmOUic3g2IIOwo+tf80J9J/UWMBYblRofUqXZsdMlyVsgDPb/vQwSDngOgbz9iXJRMnuee7El8HfCaup0gezcY7EcOmc0h86eOuXbaoE1XPO511kv2kr5D6WzQKmem/M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2RYNWdxY2NKWHBRdkc3ZEtUR3liMytZZDJFNHZOYTVVVDhSOFdPclp6LzI2?=
 =?utf-8?B?QWxrL2RPOHQxQXA0VHg2cExNd0l2c29aTUhhM2gwL3AzRU5QWG1rZkVQZHJ6?=
 =?utf-8?B?UnhTYXprS0xXb0Z4aThmWXVFY0hLYlY5bFdDeG9xVU1RVFFoemwyUTljYVY0?=
 =?utf-8?B?SDZ3OFJ1aE5aRFFTUjYvNGc5T1E3M1M1MVRJL2ZMWFNSTTh2RGdXRTFldXZv?=
 =?utf-8?B?dHFDWk5tcnBQbElydUR1Ynl2UGtlU3I5Z3pnWlEveEhnamJITFg2ODhhVDVz?=
 =?utf-8?B?Z0xrQkY2RzdUckVzQkRlVGF6TmxkSVVaWXNYZHFzeTZzZ0Y0czY3Z0FyY1Nh?=
 =?utf-8?B?cW4rSGtwOEh3R1RnSlVxcDFKNlZuKzJwc1YxWVlpbmJWQ2FSODBMdWxJVUFI?=
 =?utf-8?B?Y2pyZndXM1gxRGRTWFljNWJ4ajNpeXRjSEtVSjNPVFJacTFFc0RWdi81bkNl?=
 =?utf-8?B?anFSSFRBUEFXRktjRncySThGbWV5WDZuaVpSVWxwTitIbWpWQ0w4NUdTeGdM?=
 =?utf-8?B?OUN0Zlptc3hSVzJDTTd6dEZiV1FmMHo0aGZZbWhYQ29ZUkc1eTNqc0w2UXFs?=
 =?utf-8?B?K0hPRmdmcjFsa0g5Qi90R2VIVzE5NkQvQTUxLzJMVGJ6b0lFOWZwQ09BYWFB?=
 =?utf-8?B?c1l5SGlPT0J0WDFsZWhab3Fyc1FKZzhaQ1FmUXhqUEtwUU1ubGtNTWpYdTJr?=
 =?utf-8?B?ZnZuZ1h2Ni8yOHNQVjlGL2RLbXFHdnVnZEpUTFZWTzVqU04zY3lRN0JIVlo2?=
 =?utf-8?B?SVVRb1NHejc4SFNDTVVwbmlXblBlTTgvZDFvazRkN3pmQm1LcCtOa2hPMmQ3?=
 =?utf-8?B?a0F1V2I4aEhOcnRDWS8xcmdsM0xXU2JmcGVqaWVJZ0tDVS92N2Y2ZFoxRHU4?=
 =?utf-8?B?cDFMMnNBaGFEcTY1Mmc5akVwQ2RERGpnS2YvOEFsaE5qM1JKQ1hIT2FxdXI4?=
 =?utf-8?B?R3hrZWt2OHBMYm02VDd2RGxxeXNlcDhXZlRNNDFOQ2ZnMkN2SGRZSTBYdDNU?=
 =?utf-8?B?SDdINkUvSlBOb29Ma1dNTlpSVngrTFcwMUJ5cnVITUsrVTVyWDZxNk5PcWI4?=
 =?utf-8?B?cXZheDc3UzdvYjJ2YlJhZXRwaUkxYVE0T0ppcW5XQ1RXdFJUenczMG40NmZY?=
 =?utf-8?B?S0tSWjc4UnNyLzlqT3FoQ3duajd3S01WTldIMkt6STg0dUQ1alZsTmlzcDlI?=
 =?utf-8?B?NnZKVnJJY3ZsZXZZSGdsUXUyZTJJMTZvZm5xRWVucEZZaFJ6OEZBWFdVeVFr?=
 =?utf-8?B?MjFDV09XWXFabnptdlcxNXJhYmJNdzJRWk9OQXl2am5yMGdTL0FBQnhDaU5U?=
 =?utf-8?B?MlZkUUI0dWEwdWRVeE1UeGpTM3N6Y08rVmtHUXNJYkFPUzRZUGhtcXJGTC80?=
 =?utf-8?B?OHNXU0hwcVRmWXhhMXQ5OWQ1OTRzTEdmYk95cUZNKzRib2FUcW1IRlg0emQ4?=
 =?utf-8?B?OFdxWWxCYXg3M1dLQWE2OXNGbmZ1UTBXR0FleW9ocGVka0g4VjhVaUQ2dEs5?=
 =?utf-8?B?ZlllMUNYcTJadzlmTm55UjZsNU1wdW4wamlOd1BIYWJVSThVZU1CR3lwSEl5?=
 =?utf-8?B?aDQxSWp1K3NvWEhCdDRWQlFGd1dKQUVuSXQyc1cybDVjbmwvM2M3MlFwNG0v?=
 =?utf-8?B?ekh0YlZuUytSOXp1NVVvQS85czRHU0R2RVZyYmtSRHNpN0dXVUJKaE1kZjhF?=
 =?utf-8?B?VUlUcnBMaTZqNXl4Q1RObndjbHR1bVQ1YjdWakxlTXNwRUx4SGU5U2dqRFhl?=
 =?utf-8?B?ZE10NUs0d0FGdUNBQ01zVGg3ZHpTcnEvUVQ0NC9kNVhWNUpIUUN3aWdadjEx?=
 =?utf-8?B?SC9lSmZCc3Z2c1FuVnErSlBmczNSbkwxVEltSjdrb0FxSC9CTUFvTmI5ekYw?=
 =?utf-8?B?TElNTzBLRnVHcE5ZWkFrbjRvcHNLQk9CSEVrUFkybHpKcWhHTFAwOWk5OGts?=
 =?utf-8?B?by9ZMzJaRVNMZnZDaW5ITWpPSXZDTkJvQmR5a2ppQ3VoaFZRNW9lZENUdHhE?=
 =?utf-8?B?cS91alAvWmM0NVBkZWlJVkpoNkh1cllGNWlEak5MRnoyTFpFQmlyVWxaWTJ2?=
 =?utf-8?B?alZxM200TDZPMG9uRSsyRmpvcE5ES1lXK1BBQkdlYkZPVEthblRlRjQzTFp0?=
 =?utf-8?B?T0NBV2R4cndKRnFIS0thZFpDaDBLRTVvZ1lpMUZxa1R1c01kQnRvRnp3TUox?=
 =?utf-8?B?ckFPR1orM0V5VlQ3NEhFL2RkOC9wU3dJTGUvdjAzYjB2Q29ZamJpbklnNFdl?=
 =?utf-8?B?ZEE3UmlVVmJIenVLRU5qR2ZIVDlZejVjek9BNStzamZyYlY2cjhpTlBHa2Ni?=
 =?utf-8?B?N1hlMWxiaWtOSGFtY1AvTnQ3RlFwb3VPNDgyenlodmtaajNsdy9nUT09?=
X-Exchange-RoutingPolicyChecked: iDTFphngm33/LoRrBKVmgreJA4WQywFz3c4htbYnCUUE22tgqjnLUpoYCUIFJV8Ygy67GRwwCG9a+hc6gVADIjrRo3VCVGo3BhxD/ky7SJZzDT9zPNgeiCStf7OHfvep0qRuSWkOAcphc6UElyImLgYTw6WRMecAs0RjydapRbYWdb2JIhUgYq4bGSJ8Bs0a3Uvz1Xof8qMUkKuxYirB7uRrsHZLB9dUo2l8B7A4c7H0uLqTZDX+E2ShFu/ZjNRu7x0nAPyLJcgvMybwVIwZgJYmjVCI5INaEGSwW6PIe0KgqvWNkSwSXenQhsPIWeRN1bSiHPXdDn+j/17U6vLglA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d28ead30-205f-4692-af65-08df55c786ed
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:39:16.1223 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H7U8ObZXuU6ALZSYsJHCBe1FhZKYZX5VNFmSWojJESP9ygC3Hklzh5jtuDqmKqyJlT0NLKJZhcGzEzTgE2NfuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9852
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-11-2026 19:38, Mallesh Koujalagi wrote:
> Verify that CPER GUID entries have unique PCI IDs and
> platform GUIDs.
>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 21 +++++++++++++++++++++
>   1 file changed, 21 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
> index 6376f9e91d7e..c28df26cc10e 100644
> --- a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
> +++ b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
> @@ -62,9 +62,30 @@ static void cper_test_guids_have_pci_id(struct kunit *test)
>   				      i, xe_device_guids[i].device_id);
>   }
>   
> +static void cper_test_guids_unique(struct kunit *test)
> +{
> +	unsigned int i, j;
> +
> +	for (i = 0; i < ARRAY_SIZE(xe_device_guids); i++) {
> +		for (j = i + 1; j < ARRAY_SIZE(xe_device_guids); j++) {
> +			KUNIT_EXPECT_NE_MSG(test, xe_device_guids[i].device_id,
> +					    xe_device_guids[j].device_id,
> +					    "duplicate PCI ID %#06x at [%u] and [%u]",
> +					    xe_device_guids[i].device_id, i, j);
This test is not necessary as pci ids are coming from CRI_PCI_ID.
> +			KUNIT_EXPECT_FALSE_MSG(test, guid_equal(&xe_device_guids[i].guid,
> +								&xe_device_guids[j].guid),
> +					       "duplicate GUID %pUl for PCI IDs %#06x and %#06x",
> +					       &xe_device_guids[i].guid,
> +					       xe_device_guids[i].device_id,
> +					       xe_device_guids[j].device_id);

I think this check is also unnecessary, given that the GUIDs are defined 
by the specification.

Thanks,
Badal

> +		}
> +	}
> +}
> +
>   static struct kunit_case xe_cper_test_cases[] = {
>   	KUNIT_CASE(cper_test_pci_ids_have_guid),
>   	KUNIT_CASE(cper_test_guids_have_pci_id),
> +	KUNIT_CASE(cper_test_guids_unique),
>   	{}
>   };
>   
