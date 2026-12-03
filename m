Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C367606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KlMYF3m6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45B3D10E764;
	Thu,  3 Dec 2026 17:15:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1873210E764
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796318110; x=1827854110;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=sRmLowET+HgfjTX20ZLLv5g15VJJ4I9bjQWZwYrRzRw=;
 b=KlMYF3m6xeBq1dwf7sdCbqnjEKRi9tDR67Usmr6R/ayGKSlTCMHtiOwN
 DapavRY8eBVLs2MEeX185TMV5iQXXLY11XrkNNrRAcejVMYOZbXGvUsb8
 tUf/d1R968EhHRSiAkvkflKbZLmQwmms3O1/uFOUbULFTymv/BX4zDySP
 PAQ6U9fhWKnv1lRkVLt9GDFAyhrJV9yf7b8skurf8e+jFkmZkSwSzebk0
 FsvmNRR1Taz9FPPcqUpc8wmwLtxipqLld9tap71aNwdlr9m988m5n2BTU
 KzfW2oa+ofbvGmcBZBXVvaGbKCa+5bvrCazXq1AESvmdKbu1zq7BUDWjR g==;
X-CSE-ConnectionGUID: 89OOvj1eT6Cz5fIC/hUQ4A==
X-CSE-MsgGUID: wvHRwAYFReCO3HWOcXyb1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5193124"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5193124"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:08 -0800
X-CSE-ConnectionGUID: FDf22FZ5RqeeVX0AvBuSWw==
X-CSE-MsgGUID: 8SUbE9mXRnyJZfIZ2EHBUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13990619"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:08 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:07 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:15:07 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.30) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iRG157Zi+mo52myxi4bqHNSR42MJdDE9aqSfYvKv7aFs7O4iRNhW2Dht5Hngy4BKybCJ596cBqfK6r0etyjO8Ymfbs5BckkkZ+szXa+1FiPyBDU5CHGnBXq71EcYizekuyur7RmCYgLC978hwqlD//g9iNo65+QB3TghILiw2KZDcILDj4GmRfhUfxBKe88m/dYz5reVe2awGOzXdSCuFNh0AahlIHZ5VY6cbh29tDucnlVyCl15C63uUUwrJ7jH+IctkuONKCgHev08+Zz6KS0kGdRd7Bcb7RxpeAQxxKipSSxrC7ZIzBPFZR0E7+xbPgwN2Y69LfrfMMWcx7a0QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sRmLowET+HgfjTX20ZLLv5g15VJJ4I9bjQWZwYrRzRw=;
 b=Y1NXvBHfbklTsBVnHAoRgx0LwqS3UlY6bcH8gc0CsiZ0Qx5fTuk/TeejVLKDfyqQcl3fxmIQcudLFvDIeIqTrZgdk4qwEjW8umRnc4sIRAeR3umavAjltcKmgi+OfkOHNyna/cboyWD4Oh+c5SLDH/KA74QcB/aHj4OPypLhtewTf3TFO945YJKiap5GL3c0afLrmymUW27w39XgImi1ZP/JZszQihN6jBeSPDegY7ZvtLUTSD5I/5kOay1H1yOoRY56ccDPjl3123usTVE+YeffKVYbyCa5A7DmKi6g1TBnk5mWjCpzie+EEowBBVNDb1ahA397q3IYU9aLYyMP3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB9276.namprd11.prod.outlook.com (2603:10b6:208:572::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:14:37 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:14:37 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v1 3/5] drm/xe/tests: Test shareable GGTT alignment by GGTT
 address
Date: Thu,  3 Dec 2026 18:13:53 +0100
Message-Id: <20261203171355.335807-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203171355.335807-1-piotr.piorkowski@intel.com>
References: <20261203171355.335807-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB8P191CA0029.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:130::39) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB9276:EE_
X-MS-Office365-Filtering-Correlation-Id: f9728a47-2e86-4c11-11ed-08df5160e88d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: Q7nwfeyeBPuuO1EP1hQKQi0axKfTiF1hHSHQ0diMWFGjus1SWEmwNoCtZ848Uv7y6bTpv1x76izLhqkaJh7RItzNzuerGZZ5eEM2x5iUnfb1MwffJpH+qvCqn07Kll7cbsYElfkF0AZc1XQQlk1fggiRqM0FrxBDKG2nATmCv3tVATScLRwlS5XT77qhazdvyYnxtB1Abv0R4AagNVe2AK7e1nOEB7X1ZIaiOhaKe9P4r4AeQU6RbT/KFLybqJ9uQSZjHucvZvllarT7h9IxJUgtGi4Gqh0a32XyQ+6YVO1IBF4BggDZyUxCCbOQ9z4CSrl4Bd/5J1I0zmVI0qgyoNx+fAgy84dPSQFezhH+yikTaEXqb0mtnSPqLz3iuB82a9p4vi4vs+lKIKWAZsda38CENmXtdUG6Qf16idDm2pRB63YhKnS7B5TSJziZq2+gj5RsvL1tnuejZbm0VHGRjETiLq6+gqpAwFRuDwPbJ8/g8/9IK4IZvK7iQQGAQs5zpQqphqP4xNNh/GqYWqsabAvpPapM12MzAOL4ow+JvZ0OniaCuN5uOCu7z8ZeqSp/QGlfGwLXllRXyZNHVTCCrZsVolwWQ1Aek5yYJUoAI7wYSQmyQY6jQbBSXsY+8mnN843zsUifsz0dJNVTmZq/OGXYcQAWa74RDTQClcyZEUc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YU1uZGRXVmpqMi9MWXE2N04ydy9VWUFmcVZmbGpMdWU1dUovb3FRRE5Vc2Zl?=
 =?utf-8?B?cStmT2tNQktMUzZ6WVlpeFpFMzVvcDJBL0ZMVnB1Z0JHOTFaaFMvbFdrOWl5?=
 =?utf-8?B?MVN4dHFqbUtMeGFqMXlDQ0tJbk1TbTU3YVo0TVRBMlkzVkNwdjNyeGJQUWJn?=
 =?utf-8?B?QyswQ1hKc0FRc0htVW9QWUhyL2lGUlJ0b1lCcEdaMmhGK2dTaUFVcG9VNEZ4?=
 =?utf-8?B?VDVYZDRDKzcwQnlwQ1RFb0d1YWlvNGxNNjZ4cC9tU2JBenAyWkNXQVp5RUhU?=
 =?utf-8?B?N3FvRy93K3ZyWFhqb3Y4bzFqcXEybXZIenozbG15b25HMWlpWmZ0MThoRUpx?=
 =?utf-8?B?TStrTklySHNjZ0ZNcXpDK0ljVlBxYzJjRFVZdDVTbXl5aTEwcThSWlQ4QmRX?=
 =?utf-8?B?cDJHUVVmMkJ0bHgwV0lQb29iYmFKSlI1SmxxdmQ4RVFNcjhzTDJFREdCUzEw?=
 =?utf-8?B?Yy9EMkIvd3pIbVdZUTA1eHpLYmZRTXZqSFFSV0lHSDMvV0pMN0svWmZibnlz?=
 =?utf-8?B?eW5qcUloUGp2NzlPMUovMjNQQVltWm5ZempxQUtJTnZFQk1FZHpDcWdpK0Jv?=
 =?utf-8?B?bnI1RkIrSy9nOVk1YUZSaUJYZ1FZTlVSelF5LzVPbkVxM3AwUUl2YXdsRjBk?=
 =?utf-8?B?YWgydjFUTWlKV3FUSVRMWUhkbDF3VEpKTFV3eUxOTVlaMjVyUzFvcS92RVNS?=
 =?utf-8?B?R1hEa1VwRy9pMmtobGVmRzhXc3RGRzhUWnlOTktHSElRbnJLUjIvZ1pzU2VH?=
 =?utf-8?B?bVEzNVlxL3AvaXlmOVlWM3kxTnA3VWhhclVmZTJTZnVXU3VNajIvNmVWZHE5?=
 =?utf-8?B?M0JDQ1JXVXVKZFdvTGxtOFlkajVjVkpUc2JiYzJmclp1bXBobGZDQVdkL0h4?=
 =?utf-8?B?RVQrNVZjWDVaL1RsTm1SOHpGRlFrM0NyOFZPT2EzNmlFSGVTS2J1bU9PTFJX?=
 =?utf-8?B?eTdvSUk5ZTVOUHVpRzVJczBIbHNTV1Riem9KZ2dMWnk1cmlHbjdWRW5qNWlz?=
 =?utf-8?B?OFFKOEM5TXg2eEJtcm1Pdk1iZHIxYk5DelZ3eGxBTFRLUGdYazJJY1p2MjRs?=
 =?utf-8?B?T044eFhuVWdiNDJWL25MeHJrVVduck5CN1gxSzNGTTFQYWRvQlRtdnZxOUtT?=
 =?utf-8?B?TDJIZnNMOUw5L1Bad2pjVkljejRZa2FlZkgwWnN6OWUxS3lsVjdkbDdVWWVX?=
 =?utf-8?B?UmVYL3hmcWk0ZmxUc0tqMHpBT0VvSDlmckVEQU5XTG5ZWW91VldVR0ZvTThD?=
 =?utf-8?B?WVpVQlp1MlREZmErbVg5UnU2dGhwUE0rTDdaeDVDL0NHVE96MmtzMkZxTW1o?=
 =?utf-8?B?eE1sWG10VDRUbEtzVVJkb2dmd3lTUjZnTUdtZnlhK1NCWkpzSDdiTlFObTg1?=
 =?utf-8?B?T3lqOUxoaDNoWUhXaVV3TVlPNVlGODVQMG9NWkVZL3Q0dXg3ZWZ6cU56cWFw?=
 =?utf-8?B?UHBSUlRJN2c2cHFuME5wV0tGU2RiME5LU2RyaDYwVHQ4c0ZXZnduWXVsZTd6?=
 =?utf-8?B?cmJNYUNqTFV4NjVRVEVvNW95c0tqb09uYXZ4elZyVzgybFoybUJ3UmlKakp2?=
 =?utf-8?B?aEgxQ3NxTGVDMFYrbVBYdDQ3a3FaZ1k3WFhTRVc1Szh5bWkyN0ZwTjhRTVFE?=
 =?utf-8?B?L0xOSG80UjBXOGJHSmUxRXpzbUxXRXdvYzRob3JvRitiZXJDUmNIZERJc2pP?=
 =?utf-8?B?ckZJT20zM1VUeUtyMU9TL01PcHBCZURKZUVLZURlcW4wb3VKbEtjempPaEov?=
 =?utf-8?B?Z1pDV1JSU05IL2FWV29MS2pQSHEzb3ozelhBSG5Lc01CaHROVHpBWEJETUFr?=
 =?utf-8?B?NlFHTFhMRW1OYmR0TGdia0NuWm91bjV1US9NZWxXZlFNNVQvU2RwT1B3dWFX?=
 =?utf-8?B?UkNlSTdQbFNnVEkwa3gvYmxqSFJvYlZUdkhZWXVKSzBhalRMVXBwMGhQaEw0?=
 =?utf-8?B?VnlZbmhpRkpMQWpDMXVXdlVUOGNSWVdqbDRBQnJabGkxckx6VGNhSTRrcllD?=
 =?utf-8?B?dDVmeFExZEsyZ2hnZFIrNDQvbmliTW03VWJ0cnkySXJZdnF6bFo2YlBLZklS?=
 =?utf-8?B?UzUwR01sRVk4Y0J5MWx1YkpuaC9wSkd1WFlaM0l2RGZON21RNWZOeWR6Yjdu?=
 =?utf-8?B?QVdmc0JCaE5pUFlrVnMyU2laY1o2VWZVdEhJeUhVT2RoOU81bzRDTmRkMlda?=
 =?utf-8?B?eVQ3T2lJS0ttYlhnOXdua2wwTlFsT2dwLzNVcVVHKy9XTVNobUtyaEs5QnBE?=
 =?utf-8?B?SkJoUy9XbWlZaDcwZmtEQktyT1N1N1dDbHBya24ySUhEWDRvbzNzTUhkQjNZ?=
 =?utf-8?B?N0NQRFpHUzVjY0tOd0w4YSsxaTM5WENsbUFEbmpSNDROZEFFUVhrdGFZVXNQ?=
 =?utf-8?Q?rfnDbrpw1Oa1ACl4=3D?=
X-Exchange-RoutingPolicyChecked: hMsOvXDWXVNQfHhoL/FdMZYliZu6UFHsvtdWtCvd72CPFc0V9ZoyWiixn5VAWQD6C6BD/AL1sccfMj5E+HArzl6k3wh1ccXSGwCSOUGWyBbBWWIxAD2HCnaN6csDh6MOZa68pi/q3aCFVlFOEB2l6qfLzskp1LATfgsFwwsHmvSp9w9PhJFu1IzOfhLoJD8Fo6NpYq1WNM2gA8hxP3/IpN2QeH0q4OEDkQ61z630qfwfkEGDYw0fLeyQq2ZzmB1KQsq7sO59mHANoZ9uboiX5ynMOptROBcclhfURXjNUYzRfywMVhe0uqS+GTbWWpO/5lqjAMdeDjGF/eJyPZM24w==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9728a47-2e86-4c11-11ed-08df5160e88d
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:14:37.3865 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gGkvi0onSLsYqNPwM004HohwJJ8vqmsSeW4MCANyU3ljbynp3r6Cqjs3z1XCAiSLsq0GDaScsQx/hS4m6MhoN9HfEGMzCI+6F1w+aNkIbOE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9276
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add a test for a shareable GGTT node and the largest GGTT hole with a
4M alignment, which the 1M GGTT start used by the tests does not
satisfy. Check that the GGTT address of the node is aligned and that
the node is placed at the top of the GGTT. Also check the largest hole
before and after the node is inserted.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
index 202b48b0c984..090b7dd88888 100644
--- a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
@@ -306,6 +306,29 @@ static void alloc_shareable_pool_oversized(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, PTR_ERR(node), -ENOSPC);
 }
 
+static void alloc_shareable_aligned_addr(struct kunit *test)
+{
+	u64 accessible = ggtt_test_accessible_size(test);
+	u64 top = ALIGN_DOWN(GGTT_TEST_START + accessible, SZ_4M);
+	struct xe_ggtt_node *node;
+	struct xe_ggtt *ggtt;
+
+	ggtt = ggtt_test_create(test, accessible, accessible, accessible);
+	KUNIT_ASSERT_NOT_NULL(test, ggtt);
+	/* Force the path for a GGTT start that is not aligned */
+	KUNIT_ASSERT_FALSE(test, IS_ALIGNED(GGTT_TEST_START, SZ_4M));
+
+	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
+			top - ALIGN(GGTT_TEST_START, SZ_4M));
+
+	node = ggtt_test_track_node(test, xe_ggtt_insert_node_shareable(ggtt, SZ_8M, SZ_4M));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, node);
+	KUNIT_EXPECT_TRUE(test, IS_ALIGNED(xe_ggtt_node_addr(node), SZ_4M));
+	KUNIT_EXPECT_EQ(test, xe_ggtt_node_addr(node) + SZ_8M, top);
+	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
+			top - SZ_8M - ALIGN(GGTT_TEST_START, SZ_4M));
+}
+
 static struct kunit_case ggtt_iov_test_cases[] = {
 	KUNIT_CASE(init_shared_pf),
 	KUNIT_CASE(init_partial_overlap),
@@ -316,6 +339,7 @@ static struct kunit_case ggtt_iov_test_cases[] = {
 	KUNIT_CASE(alloc_partial_overlap_shareable_full),
 	KUNIT_CASE(alloc_shareable_pool_unavailable),
 	KUNIT_CASE(alloc_shareable_pool_oversized),
+	KUNIT_CASE(alloc_shareable_aligned_addr),
 	{}
 };
 
-- 
2.34.1

