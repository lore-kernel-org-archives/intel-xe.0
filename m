Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979CE606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eb3eoHpJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57D1610F8F1;
	Tue,  8 Dec 2026 10:07:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E10210F8F1
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724471; x=1828260471;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=lVbGPAy21wCPGiqq6iPuXkJlc/j1Rdu0GtcvP+xw9YY=;
 b=eb3eoHpJR0G6/nKPx2lipVvEn5GJ97wU6V7dVyRzPXm8dzA9QS/wkIox
 l3e0LSIEdRMz43dX4+Mx3PoUmWxYyRHrfWX7sWceo+JjSWwgBJC3zqxCb
 iBtLmdPzF21oGE6SI/RX7B080CJTbSCmVkGTKpAMDrU3vsjGH2u9E3EZt
 SvY7LMlBec/DNsJakQ39q45b73wZboCv0EYQSppGb2gP74Lx9eem/4pva
 yvSWnDFykr8EBjKQdELrHE1wC0a6tY6u6LB+PKbmZ6zc/ln9Y/CfZW+OH
 uBO3RVUc7Vs9+mfL45KUhQyi+h8U3MzzMwZTolz+LY1v6OFFb1D7GKiBB A==;
X-CSE-ConnectionGUID: 4f6awDNcS6ugeJzonneqDA==
X-CSE-MsgGUID: CreRfwXjQ0mOa0Br8rCV8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516778"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5516778"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:50 -0800
X-CSE-ConnectionGUID: v0lSRsl+TD+9WU3zdl3hkA==
X-CSE-MsgGUID: Li02ygZjSrWohoaeE6FI3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15187623"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:49 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.28) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gXpwX5+D1bErNhqKMtTof/ZOjC32/k6JRFxPxrjDvVPqHZg/cSto+H0IKtyTxBIUC5+DUrDJ8mmI9mRxHE7sKYi1esAO5zUhVv7ntuWdAWCgNCY+v3mKuChR5qndxA8f4O8xRiaXkGjJIV8phL2hXKQY2+vYlYvx0NTVkfXM8aY3V06apuT/bf8be2RfSzOcyFw5vy7EwfmX0rdetBE8xYwd1rI1OIc0xi2BTYigS5c5BGkAWZCc+Om9esjpdVut36abcYWm4I6kGgNu0yepXVZbtUdXtm6HGacUcSD7h4T92Hnkxgj74TnMFhgw4tuJ4IlCvo8+K9eUavAYC9yYGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lVbGPAy21wCPGiqq6iPuXkJlc/j1Rdu0GtcvP+xw9YY=;
 b=IwH3wSkDvQ5DicKnazqxedhobGhs0JvuPl2J8ugflN99nD5Yfnl6oLvY3wZB7o7qEmN+BBmK5x2bdTq32xY/HFVWVcWlvjlWZWQJOK0OzwfVrttSycvHADBLcIc24k4i919FXeOjxMaL9rSziMqhcxRwZEqMbR+H0os7kB4UPrIc4kPDJB9I4BT/v8neYBFxMqsTYulEY4pyAS6o6YuQrslggLbPdmBIw5bxh5q3JPBTYiZvFpssUXPMXyfS+x+Z2Jc8kYWBypm6ouPlkBCIyMu07Dsip3emR3pN0tGQx4jYDbE1GRiE/bkMlXSciVqPrndvh7TgXABs6hu46MHZNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:47 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:47 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 05/12] drm/xe/pf: Provision VFs using VGPU profile
Date: Tue,  8 Dec 2026 11:07:08 +0100
Message-Id: <20261208100715.967706-6-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0097.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: ca197c3c-3117-4229-dd20-08df55131c25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|18092099006|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2i/cxVkodW+2yoJE3WRFt/ScD+vMIZSE45L9yMLuTrMIlFwPfL9GGDq5P0LvnEbt/pZtggYXhv9n9eqXWMTdgGXdLMRS0sUSbfeQVae4zukli01T6eJwKriF2cfUWAEGV2vrkNzD/lNqeCxod9FVvkKiix1y0JUPgTiLBiADIQ4KY8gMT+5YExBodn1DvZDzsBqULsHBRMdE+0AzoYLfSSX8BSTyE53OUjCoy7bRqZwB/5VReg+ZAXKLgBykSuU8yGgVLM6FCrpb4boTZrc1KWLKofmcbnYmhse4CcduOapnGXWVSRsEKWQrI5Jd+ZKEfbVrTYOGJwFrjPbB/uOdcEuzRGOIE8xX7X/Y6ezif+ILEhgBPl9rlFO7/NJdHblu4WLbnxeLR8R4wsomDoWtSoPh61aInPhKoSjTsqjZB52+fG0FyvPb8g0nRZQoCPCZEu8yNHvqcG1Yz8Ko07bYqz8BYoJXjZTptZrJZT8dl7YmAprEommu5atfkxQJjFK+5VULlJVO14HE8oHrSkryKAJ+VjCSTCAD/UwNHVQTiNuhmnKWqm+332UnTzR8vwslgi+sugHN4rv4eXpCNjCMn3fWDhIRo5RjgQ5UNMtndVXDNtRnNLYmR3CRVwl2bN14VPgmtQxp8TlqNt1NNr+g0hYkr6lLzUyx+XdXDtPA9+Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18092099006)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RXJjY0ZBMnZjUVlhckZGWTNXT3V1WTZ5S0Rxbjl6SmJjMW5nc1ZsVmlKMEVE?=
 =?utf-8?B?bWZTNzFCSW9LYW5lblNmZjhCOWI4NDdyVlZGZFMwclZnRTJ1VjZtTW5YRjIy?=
 =?utf-8?B?L3JJWTg4aDlXNW5mUFBTeWl3Y1VtdnIxWThRMGlzL2dLd2czWGo2SlhQZFh1?=
 =?utf-8?B?NCtsT0hGMGg3Wi9CUEdoa2JaaXBlT3VvNHB5ZjdXSFFXdXZZZTBBSzQ5UWRj?=
 =?utf-8?B?N24zLzNBb2YycnM0dE9oY3hoTkhZZkdmMmZEL3FxTEVZSHR4em82RjdYTEty?=
 =?utf-8?B?dy9KQVFoMlptdU8zNVZPL3d6Q3BKQThBc2JvU0ZmanFUTmxkUm9PaEpBNHNr?=
 =?utf-8?B?UDlJcnF5OUFZSG0vaG9sS2dkU01OL20vbmhtc0FodkI4RnR1RUJxa0c2LzhL?=
 =?utf-8?B?cVRia291TTd1bEdDaUkrTEpwcWF5QmlDR3VCcFJWN2o3S09jYXMwS3g4ajND?=
 =?utf-8?B?VkowREJ1Ync4bHMzRmFsL2VYNEVHRCs4VDB5YkM5RVVHNC84dmlSN2dyWXMz?=
 =?utf-8?B?aEl1MkJtRHlBK3JFVmRVeTdGMkdOMVgzZnU4dFBYajdIYXpWZ3ZwdWdodWxN?=
 =?utf-8?B?RnZZL1o5QUowNStZK3hhVUdPd29pVTFwWkZsOFk3OVZ4cU12eEtscERjc3E0?=
 =?utf-8?B?WHAwc2FMWEJqUGxCZUxNb3hNTDlEOXJrajJTSFVScmNlWUxBWituSjBvNE1Y?=
 =?utf-8?B?YTZnQUZNOVlLeExtNzdNYUIzSGtKNW95RjNpeVZHcmFTU0pnSjB6bmY4b1JS?=
 =?utf-8?B?R0xiYytUL0hlM2plN2xGZ1RnMDk2dk9MRUNTWnp5LzM0NFBSeXZDMVNHRWVl?=
 =?utf-8?B?ZmQ0emtYMGUrdkV4RnBvZUNDK2t6TXpUKzBFZGZsOGFqSGw1bHJNRzdENkFl?=
 =?utf-8?B?Qi9MWXZnc0VVQldpbmh5bjNkU0xmdzhNaVh1QjNwbnJjbW5nQUplb1hPcW03?=
 =?utf-8?B?eTg5TUpaWUgwaDZrc3kva3lkVHdRTG0ySjFteXdXUFZGNUsyNDRZK240TE15?=
 =?utf-8?B?S2RNMFJpSmVoN2FnSDNQYVI0eW9HRldYR1ZuY0QrTXduLzArZHBsclcxREdW?=
 =?utf-8?B?M3g1VnRmMmNLZWhsT3hZNmRsdkNZYnNGbGJvcWkwOGxnY0tEQS8xQUlUTFBB?=
 =?utf-8?B?R1U3c3JjbUIyMlhETWNPL3pZNkplSHVmblB0UmM2NThBQTZyR2JrSVhoZFlS?=
 =?utf-8?B?U0x0b1JCS1kvRDZKTklONnhSWCtsRUZ4UzQ1VldmVSt3M0xpNjdheUh1VVhD?=
 =?utf-8?B?bWVkTkpFUjlMRHFWVGRqVFhYd0ZBUFNzTzFHaktnZU5tdm5YanRJeWFCOVFq?=
 =?utf-8?B?MHR2WmoxQzRQdzFYcFEzY2FDYmovd3lvVkJGbzhjbVZubDBQR0ZuRzVtV3BQ?=
 =?utf-8?B?b0JkSTdzczFPVVRhOGlxRHRyR2xZc3RhalY0N2RUVHVsWWE1TGNLem1GZ2Np?=
 =?utf-8?B?di9NTkhJRmdJTnV0cTRuZHBzL1ZReWtnNWN6Nit4aUZUNXQvWlVwSzVqWWQ1?=
 =?utf-8?B?cjQyVmZQTnQ2amlsTmhhMHE5bVhDRFdZL2l5Vm9NT1g3REx5TlJ3dWtQb0g1?=
 =?utf-8?B?U24zN0pNQTcxa0VOZUZzS25RWjVzYVFsY0hhUGkvc2gvUkVXUS9ITWVUUURS?=
 =?utf-8?B?TmFuSk0xd3JnM2IzendDcFlySVFRUjB1b2xROUVIcW41Um9wL201U1dZZ3Rz?=
 =?utf-8?B?eHpEVDBVcldaaUlLZWtwZjdZc2hIQ0ZRaVpzWmU2WkZGOFhpVk9SK2t3U0ZC?=
 =?utf-8?B?Qk5MZVRINlR5Q29YeWF3aTZKc091bmJFR1RrUVZMRzd0VUFmOEptOFo1S0xh?=
 =?utf-8?B?cThremd2cWtEbndiS1hhV1NoMEtteXN6NWxWbEp1MGV3VUJkTTRlemhBeVlQ?=
 =?utf-8?B?eUJWMHFJUWZSd1pwdWpvSlZvak03RytuK2cwY0ZDOXpOSlRUMzFkVWpmOFVY?=
 =?utf-8?B?bTFpN0IvRGtFSi81WmREQlFZTE1lb1J6dklvaVFhRXpYVENSVFMrOWxoWEtP?=
 =?utf-8?B?WDFTS2drSXZNUWZ0eGQ1cUNtYnhlaDBZeW11WDhtTVdSOHR3eitrUVZwSzdY?=
 =?utf-8?B?Zk9TcEY3ZzAydDFGdDEvaDVrL2tCNEZ4N3R4NitzQkpmQm9EYSsxaHREcjRF?=
 =?utf-8?B?OTdCM29MWVEzRk82WGxseE5GTkVENHk0YXpRc1lwQzAwc2ZBM1hiV2s5dmZT?=
 =?utf-8?B?RWk2cUpJWmtvdXRTQStqcmJxSWNUb2NqNjRKUlVoQzFBR2xVZTl0R05OTkVR?=
 =?utf-8?B?TDZyRXB2blJzRG9Pd2hMZElhUVRXUDY4bndQQ3VzWnovOHBoTGp4dFpFNEwz?=
 =?utf-8?B?d1l1bmQ3djc1dzlnMVYvRFlzTnJHaXNzN0xtU0pFY0xOSk5HYTQ5K1NnTWll?=
 =?utf-8?Q?XfvdTCQ53fdw/z4g=3D?=
X-Exchange-RoutingPolicyChecked: a8a8sdwCqImRg7QiyvLIJvQ58Uw0oSZ5AXm8JTnax2R9lZrABlvEs4JGqBoJDb5rFYrv2qemgJUlHyzK4uNKFkOm+/vLfhsjJ6Ifq7CrDegdv6gT6OA7TUcvSzGC68bvB96Y8LjxUfsSjJwGNZFxkK7n/DvTKRj8mhKAN3jHuaMHMgfDo7cIbTpCBK40GxIsyp0nq+WPyWm+IwDCMYC5y3GpTCzDoe+IEGoMzFeZLczZurphRMM9g7gGpXdzTVs7Ua4+at08s0cuhSkeH5IgiOQaNiyXD6RfHnqjnFBbYJ8QjXjx+3pFqDtG0bjmm4whjpK8DylEXCua3ty0XXUENQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ca197c3c-3117-4229-dd20-08df55131c25
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:47.7080 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BwAPwBn4rUz8QM7U/ikjviGlv6XMm49bLVSRHtsbPWT7a6OpX1TUwHQQmL3/OudBn13xmOKoZb501OMVkVq1bIKPqxPnDRNQJgMI70ESb20=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

Based on the VGPU Profile name we can find full profile definition
and use it to reprovision PF and VFs.

The selected profile is remembered while in the profile mode. Once
the VFs are unprovisioned, either after disabling them or after a
failed enabling, the mode changes back to the auto mode, so that VFs
enabled later using sriov_numvfs are fairly provisioned again.

Only the VFs from the profile are provisioned, including their
execution quantum and preemption timeout, as otherwise the remaining
VFs would keep these values and block the fair provisioning. The GGTT
and VRAM sizes larger than available for all VFs are rejected upfront,
as they would also overflow when aligned and be treated as no
allocation.

v2: - kernel-doc summary update of xe_sriov_pf_unprovision_vfs() moved
      to the "Add new provisioning mode" patch (Sashiko)
    - set the profile mode only after successful provisioning and always
      fall back to the auto mode on failure (Sashiko)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 194 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |   1 +
 .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |   4 +
 3 files changed, 194 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 7645151b944e4..03e62f6b10500 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -3,6 +3,8 @@
  * Copyright © 2025 Intel Corporation
  */
 
+#include "regs/xe_gtt_defs.h"
+
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_gt_sriov_pf_config.h"
@@ -14,6 +16,7 @@
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_provision_types.h"
 #include "xe_sriov_printk.h"
+#include "xe_vram.h"
 
 static const char *mode_to_string(enum xe_sriov_provisioning_mode mode)
 {
@@ -43,6 +46,13 @@ static bool pf_custom_provisioning_mode(struct xe_device *xe)
 	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_CUSTOM;
 }
 
+static bool pf_profile_provisioning_mode(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_PROFILE;
+}
+
 static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 {
 	struct xe_gt *gt;
@@ -106,6 +116,7 @@ int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
  * @xe: the PF &xe_device
  * @num_vfs: the number of VFs to unprovision
  *
+ * In the profile mode, this also changes the mode back to the auto mode.
  * This function can only be called on PF.
  *
  * Return: 0 on success or a negative error code on failure.
@@ -120,6 +131,20 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
 		return 0;
 
 	pf_unprovision_vfs(xe, num_vfs);
+
+	/*
+	 * The VGPU profile only lasts until its VFs are unprovisioned.
+	 * The PF EQ, PT and scheduling priority are expected to be already
+	 * restored to defaults by the xe_sriov_pf_reprovision_default().
+	 */
+	if (pf_profile_provisioning_mode(xe)) {
+		xe_sriov_dbg(xe, "mode %s changed to %s\n",
+			     mode_to_string(XE_SRIOV_PROVISIONING_MODE_PROFILE),
+			     mode_to_string(XE_SRIOV_PROVISIONING_MODE_AUTO));
+		xe->sriov.pf.provision.mode = XE_SRIOV_PROVISIONING_MODE_AUTO;
+		xe->sriov.pf.provision.profile = NULL;
+	}
+
 	return 0;
 }
 
@@ -178,6 +203,18 @@ static int pf_reset_provisioning(struct xe_device *xe)
 	return pf_reprovision_default(xe);
 }
 
+static void pf_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode, void *who)
+{
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	if (mode != xe->sriov.pf.provision.mode)
+		xe_sriov_dbg(xe, "mode %s changed to %s by %ps\n",
+			     mode_to_string(xe->sriov.pf.provision.mode),
+			     mode_to_string(mode), who);
+	xe->sriov.pf.provision.mode = mode;
+	xe->sriov.pf.provision.profile = NULL;
+}
+
 static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode, void *who)
 {
 	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
@@ -193,10 +230,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
 			return err;
 	}
 
-	xe_sriov_dbg(xe, "mode %s changed to %s by %ps\n",
-		     mode_to_string(xe->sriov.pf.provision.mode),
-		     mode_to_string(mode), who);
-	xe->sriov.pf.provision.mode = mode;
+	pf_set_mode(xe, mode, who);
 	return 0;
 }
 
@@ -212,6 +246,8 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
  * VFs resources will be immediately released. If VFs are still enabled, such
  * mode change is rejected.
  *
+ * The PROFILE mode can't be selected here, use xe_sriov_pf_provision_profile().
+ *
  * This function can only be called on PF.
  *
  * Return: 0 on success or a negative error code on failure.
@@ -219,6 +255,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
 int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
+	xe_assert(xe, mode != XE_SRIOV_PROVISIONING_MODE_PROFILE);
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
@@ -276,7 +313,10 @@ int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names,
 		return -ENOMEM;
 	pf_enum_modes(xe, array, count);
 
-	active_name = mode_to_string(xe->sriov.pf.provision.mode);
+	xe_assert(xe, !pf_profile_provisioning_mode(xe) || xe->sriov.pf.provision.profile);
+	active_name = pf_profile_provisioning_mode(xe) ?
+		      xe->sriov.pf.provision.profile->name :
+		      mode_to_string(xe->sriov.pf.provision.mode);
 
 	*active = match_string(array, count, active_name);
 	*names = array;
@@ -585,6 +625,150 @@ static u64 vram_per_tile(struct xe_tile *tile, u64 total)
 	return div_u64(total, tcount);
 }
 
+static int pf_check_profile_sizes(struct xe_device *xe, const struct xe_vgpu_profile *profile)
+{
+	struct xe_tile *tile;
+	u64 vram = 0;
+	unsigned int id;
+
+	if (profile->vf.ggtt_size > div_u64(GUC_GGTT_TOP, profile->num_vfs))
+		return -E2BIG;
+
+	if (!xe_device_has_lmtt(xe))
+		return 0;
+
+	for_each_tile(tile, xe, id)
+		vram += xe_vram_region_usable_size(tile->mem.vram);
+	if (profile->vf.vram_size > div_u64(vram, profile->num_vfs))
+		return -E2BIG;
+
+	return 0;
+}
+
+static int pf_provision_profile(struct xe_device *xe, const struct xe_vgpu_profile *profile)
+{
+	struct xe_gt *gt;
+	unsigned int id;
+	u64 vram;
+	int result = 0;
+	int err;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+	xe_sriov_dbg(xe, "provisioning %u VF%s using profile %s\n",
+		     profile->num_vfs, str_plural(profile->num_vfs), profile->name);
+
+	err = pf_check_profile_sizes(xe, profile);
+	if (err)
+		return err;
+
+	for_each_gt_with_type(gt, xe, id, BIT(XE_GT_TYPE_MAIN)) {
+		err = xe_gt_sriov_pf_config_bulk_set_ggtt_locked(gt, VFID(1), profile->num_vfs,
+								 profile->vf.ggtt_size);
+		result = result ?: err;
+
+		if (!xe_device_has_lmtt(xe))
+			continue;
+
+		/* the profile VRAM size is the total size, split between tiles */
+		vram = vram_per_tile(gt->tile, profile->vf.vram_size);
+		err = xe_gt_sriov_pf_config_bulk_set_lmem_locked(gt, VFID(1), profile->num_vfs,
+								 vram);
+		result = result ?: err;
+	}
+
+	for_each_gt(gt, xe, id) {
+		err = xe_gt_sriov_pf_config_bulk_set_ctxs_locked(gt, VFID(1), profile->num_vfs,
+								 profile->vf.num_ctxs);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_bulk_set_dbs_locked(gt, VFID(1), profile->num_vfs,
+								profile->vf.num_dbs);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_bulk_set_vfs_exec_quantum_locked(gt, VFID(1),
+									     profile->num_vfs,
+									     profile->vf.eq);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_bulk_set_vfs_preempt_timeout_locked(gt, VFID(1),
+										profile->num_vfs,
+										profile->vf.pt);
+		result = result ?: err;
+	}
+
+	/*
+	 * As of today, this is the only way to change the VFs priority.
+	 * It also impacts the PF priority, but it is set right below.
+	 */
+	err = pf_bulk_apply_priority(xe, profile->vf.priority);
+	result = result ?: err;
+
+	for_each_gt(gt, xe, id) {
+		err = xe_gt_sriov_pf_config_set_sched_priority_locked(gt, PFID,
+								      profile->pf.priority);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_set_exec_quantum_locked(gt, PFID, profile->pf.eq);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_set_preempt_timeout_locked(gt, PFID, profile->pf.pt);
+		result = result ?: err;
+	}
+
+	if (result) {
+		xe_assert(xe, result < 0);
+		return result;
+	}
+
+	return profile->num_vfs;
+}
+
+/**
+ * xe_sriov_pf_provision_profile() - Provision VFs using a VGPU profile.
+ * @xe: the PF &xe_device
+ * @name: name of the VGPU profile to apply
+ *
+ * The VFs must be disabled. Any existing VFs provisioning is released and the
+ * provisioning mode is changed to the profile mode. It is changed back to the
+ * auto mode once VFs are unprovisioned, see xe_sriov_pf_unprovision_vfs(),
+ * or if the provisioning using the profile fails.
+ *
+ * Return: number of the VFs in the profile on success,
+ *         -EBUSY if VFs are enabled, or other negative error code on failure.
+ */
+int xe_sriov_pf_provision_profile(struct xe_device *xe, const char *name)
+{
+	const struct xe_vgpu_profile *profile;
+	int ret;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	profile = xe_sriov_pf_profiles_find_locked(xe, name);
+	if (!profile)
+		return -EINVAL;
+
+	/*
+	 * Start from a clean state, even if we are already in the auto mode,
+	 * as VFs could be provisioned using sysfs.
+	 */
+	ret = pf_reset_provisioning(xe);
+	if (ret)
+		return ret;
+
+	ret = pf_provision_profile(xe, profile);
+	if (ret < 0) {
+		/*
+		 * Don't leave partially applied profile, VFs are still disabled.
+		 * Even if the reset fails, VFs resources are already released,
+		 * so switch to the auto mode anyway.
+		 */
+		pf_reset_provisioning(xe);
+		pf_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, __builtin_return_address(0));
+		return ret;
+	}
+
+	pf_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_PROFILE, __builtin_return_address(0));
+	xe->sriov.pf.provision.profile = profile;
+	return ret;
+}
+
 /**
  * xe_sriov_pf_provision_bulk_apply_vram() - Change VRAM provisioning for all VFs.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
index 19af49798515f..5d59d27404542 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -28,6 +28,7 @@ int xe_sriov_pf_provision_bulk_apply_vram(struct xe_device *xe, u64 size);
 int xe_sriov_pf_provision_apply_vf_vram(struct xe_device *xe, unsigned int vfid, u64 size);
 int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid, u64 *size);
 
+int xe_sriov_pf_provision_profile(struct xe_device *xe, const char *name);
 int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_reprovision_default(struct xe_device *xe);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
index c8882474068bd..6ea36e82fb9f4 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
@@ -8,6 +8,8 @@
 
 #include <linux/build_bug.h>
 
+struct xe_vgpu_profile;
+
 /**
  * enum xe_sriov_provisioning_mode - SR-IOV provisioning mode.
  *
@@ -35,6 +37,8 @@ static_assert(XE_SRIOV_PROVISIONING_MODE_AUTO == 0);
 struct xe_sriov_pf_provision {
 	/** @mode: selected provisioning mode. */
 	enum xe_sriov_provisioning_mode mode;
+	/** @profile: VGPU profile used in the profile mode, NULL otherwise. */
+	const struct xe_vgpu_profile *profile;
 };
 
 #endif
-- 
2.34.1

