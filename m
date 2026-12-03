Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B67606A680
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HztJwFaI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2035E10E9F1;
	Thu,  3 Dec 2026 18:14:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E381F10E7D4
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 18:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321681; x=1827857681;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=2P4clupGaXBEiCkEb5EKKA2QawbG4BAcL2USnFADaQM=;
 b=HztJwFaIu6Jj12Yuzc7ha/qwkgiw+IyiafmG30iBCNpyA2dY4xZIrf29
 /S+XADEx9obzJefv4Nk7221Ja9OKg1wUaa8NNKNobrS4BCN5g5mov6kBL
 laNWHup3+ZjKHKEJgTAvusj9HJLsVdlOuchh+7jXRmvcbn1okH9wJnA61
 EADeI2pwAhOyIj+f9gdJqdbWYNYQ2YCMPt33XAyWxOviyNSK2/JZZKPqz
 Ei3bExSpdV42cqZkWbEXvGBia6NlOT6+GZMyQuKl7/YNXFWE4J72EEHB5
 DmqpUEHDPRHOw7rmSRNuRXhpdorRmQVteofdQtJ6ee8BdgnN4ZmUIM6cW A==;
X-CSE-ConnectionGUID: 46mV1KWpSu2mwsHkoufbrA==
X-CSE-MsgGUID: 1uWSCV1BRnKxdTIfbFskmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5148387"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5148387"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:30 -0800
X-CSE-ConnectionGUID: SJxs67QqSQagpG82idhwcg==
X-CSE-MsgGUID: kQTvJ7CWQcmL4l0V8jPnyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13877108"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:30 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:29 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:14:29 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.31)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nnExihfYbckv/2avMTABu5cQYzGHDhnKb4rEUnsiFM5hxZKrhQ3rTIpCjTgKotDmiDbLz9A/JR6r9NDZqkqZwgs3eUz3KMt8pFM7pMCzZ6xciaq6WY8wZHEOWxf7+4frPEMjetrAnWnvm1DmtGBQf2f4GNBTKeyCtlQhQiAwpRVk4NO+10ayzi0HzovIbFpzfS7GdSxUd1wZPaz6JZ7bU1eVrLR65l1FeuxTixf7h8v3D7ofMBKXkM3iY9aqP4XFdW+oeFp9d97NHr3y6yLLP1ihhorT2y6qPBKvOpIDxotvZU7dPHnvS+3Oc6g10B8SMsVpbv4K9szE0QcMwXY7kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2P4clupGaXBEiCkEb5EKKA2QawbG4BAcL2USnFADaQM=;
 b=Dm6ywwnqSgshA2qd42fJNRXTrMJ9duGFs4DnT1gBSNXKm69QRrlBlLYToi6OtKpMM+p6xiK8xvycDYbHn4LL9bfMZjXQYlRTi9i3MM9YWdPxOFL0H2TCVp5XNkSeefOy5y4bHCjrdoLY54GJLXUNkJtEVdnkBvpPf7QTWpeo+c/jewE6+4ZpgzdalpXGkpwNNhr9bh3wMIPq8yU47IwS/uE9d6k8rgXX16XXb3qg4Fcp10YnNoghQicHxz5bVKKUUeiVdwjtdT9hXBglda9rSgHJsXmxD4GeD48JcQPdOtCOscUnAZ0ndz2mhEYDj2LOVvcLLW6BaAlkrSHSemGH/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB6624.namprd11.prod.outlook.com (2603:10b6:a03:47a::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:14:25 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 18:14:24 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v2 2/5] drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
Date: Thu,  3 Dec 2026 19:14:05 +0100
Message-Id: <20261203181408.362175-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203181408.362175-1-piotr.piorkowski@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0003.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB6624:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d4ea129-eb84-4dee-738e-08df516942ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: GU3JwFLNZ/4wPQZufj6UvyYi6N7whtQbVyCNtOd++/cnjNmLS8yvca7wyJE7raaGmwgCmJDM9LnkHTeUb1lJwgQiwZ8o4EKsR8mg0UGHfqgDZYRGlOJIWqVIDrszq4LiKOvla7WSoWCeC2QxTgw/wvt970t8x1q8Os3ZQ44NI3C2PQlDrz+A9kmqxzIUMk5KELVdxqkiSUeH8Q7iMz379OtTCv7hYel9s/Ue9LFIRqsAy/j/uHUmATYAVM2f7gacapm6CXwsw1dUSpj2Qbss5MC9KF3y0+XRCh0lu66XLoBxntSJVHDr8Gg833p2i9DM3Xaa1/wE9uVBcypOFGB8i/Z+sz62NM3RrzRuwjNHyzUjXQs2Dvhcb5d+yEs8u6mWClHHHH4fb0FxvpOYDOjmc8TwxTK/py16BSOsHQ7BCpJBs+Rdw6m7pOxi0VvnOnNYuFvzYNOrVbo0m25Mfhl80ijbVMFr+ucP+I9HzRsfiztwvT9yPHjSp2iseaUJw0M5Qq3uelzyjPwre4M1ZzAbxWoZFZSWVbLhjHWnf4k4dZbvYsX3b2WUA45hMsXZiCgkCv0wntFsacVgoFs5jk9CdYWDTUVgYFjYzDhh14yvxgCSlDXm31TR1XdZ3Gpt0LKW6SokeKNyLfFk1pyJrFEcxFpuNqbeVtA0uIq+MMf0qNo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGQ2UkFOVzBCK0k4SU8rRnA2U00zWlhtY3BSTnV4R1VJNDFiNk8vQTRKOG9m?=
 =?utf-8?B?QzdoVDZzYithVVNwTDNJOEJtWFNQWEVBNmtSdXQzMFpZN2pqOXpXaUVYeEdz?=
 =?utf-8?B?RjR3RXhNY3EwU09MNzVmeGN3S2RXVXc1WkptVzkvQmpHSFhHSjBmU3hmSlpU?=
 =?utf-8?B?ZDZvL1JZS1JiUmZ0SEQ1a0xLOFJKbXhGR0RMdGllVU5SMXBhNVU2Z05STlZv?=
 =?utf-8?B?QWgwYXhFNWkvRmN6Ukl0bmlDWENmVzRQR3NlZktWblhZeXh0UVZHYUNYdHhH?=
 =?utf-8?B?bytpRDlvS0xmQnIyTmVoZ3BaMFhRQ0JCc2w1dEdSckdTTGlYenlXN1c3ZzZn?=
 =?utf-8?B?YWE3VDdzd3ZuVHFVTVo4MnEzRFFFU2Z4TDgzZ0JiTjM5V0ZjSURTTmF1K2J2?=
 =?utf-8?B?WG5hN0lnS2lkeG1QZ3Zna0dQZ3hTLzRJVjdLdG1GcjhXMjBjTStvUjUyVDVY?=
 =?utf-8?B?alhpWEltaVptU0Qya2twOC9XTmpPUFpkRUtuWXUra2ZDbHRPYUpyVytYMzJR?=
 =?utf-8?B?NEZTWU1rdFVoaHVuYkd6OWoraWZ5U2pVZDVyeEJnalIxMkNHcllHMGFkVmw0?=
 =?utf-8?B?d3JmQ3BTYlQzVnlJaUU5aWhEalp0OHgxRUprTlplSjBBZU56d2MvaFRxLzhF?=
 =?utf-8?B?MnFhemZCZ21iQ3N5RXpKSEtRSEkrRVg0MGdpSTRsWko3MVRtbytXNGFlN0gy?=
 =?utf-8?B?aHNHbERlWElMOWkxU2sxYnFvUTl2UDRCUTdxZzdMbnBSc291OUlTNW5tTi9D?=
 =?utf-8?B?N1cwU3RLQVJsWmdVZFFXRGtOSUs5UlhSTW51YUpNaGsvVW4zY3lXaGR6dWlk?=
 =?utf-8?B?TGNmNjVWT3hXSCt2amp4QTc5aTJJb24rWE1NcElYakhSM01yZnNNd0ZoWEFC?=
 =?utf-8?B?dmpKeXY2UTMvV1FFYVFPT3NhMENTVk5wOTd5a1NBTEloak83SmgzZENIQjF0?=
 =?utf-8?B?ZE1EMlpJNit3cGdXdmlWQWFzdG1oTCtodTkyTm9DTFhtcUhTa0FieFJYaU14?=
 =?utf-8?B?ZHJ0bG02dGxaN3dJS1RGL0V5NXFnWnMxOTNMRnA0anhZQlpPQ1dpZ3EyVVFu?=
 =?utf-8?B?a0NPeFF0eDJXdURrMWNtNVYxUDdYcnl0ZHpEcjFFVEVIMmcxR05udkpXNU4w?=
 =?utf-8?B?eXdjeWFDY2l4bG9TSmd3Z3lXbGl4SWlTTGVBdU5KT3ZZV2xSWVFmVEFtNFYz?=
 =?utf-8?B?THQ1S2p3RW4xYjg2Wkd3Q3JJR2lKb1VFNEZvdER5TkliMU82Zm9uWlU4Kyta?=
 =?utf-8?B?VTdpYjBqWitCUmE3ZUtrcmc5VWZqYnpYcmFjNXAzNG1QNWxlMkhJV0lpK043?=
 =?utf-8?B?Wk4rTHFwdWxVZW9VMEE3QW5qSEVJKzNIbmxPRG02b1BlTnZBYU1NUkpTalpm?=
 =?utf-8?B?dzlVMDRmcWdBODBadmF1UVRoVXpIcS9UaFZtcnB5Sk13Z1crYllEVlJjTjhZ?=
 =?utf-8?B?OUMvWnQ5cEMzRXpFUUN4ZGd5U2U0MXV3TFFoSFJiOU1QdE9GcWpVMi9yazg5?=
 =?utf-8?B?YVNicHlaMm1SbXB5cTJ3YzZUeGxJUXlFc2kxSGxUell5YnBYZzlzN1lQbzZU?=
 =?utf-8?B?NnBHajZ2b1dSNjA4SjgrZzRESGx0WXVLUjl5WHlTUEV4NGNITUpOMGQ5MDZM?=
 =?utf-8?B?VnVsMnlKNURXb0tLMXRSUmhtSUlYMmFkUzlBTVM1dldOWVhzREJsK1hUbVov?=
 =?utf-8?B?am9OVCtaQzJJQnEzZHBBY2lKTktNb2ptWjhjYnRYRXZXN21zTjFwVi9uckFE?=
 =?utf-8?B?SVQ4WVhMK2tKNFYvSk5Ua282ak02dWhqSEErTGk1MjV2NkhZa3Aya2t2NXlI?=
 =?utf-8?B?cjdBUnpvSGk4VlRQQjQxTW1qNnhyYXRhR3NESzU5QXNSMXdrNmtub1hFZGRU?=
 =?utf-8?B?TDc4cGNWQnBqSGVROXBMWXJBV2szcUl4NEg1Vmh2Rm0xQkRWTk9Wc2ZLVXps?=
 =?utf-8?B?SDkrU0hRVU9jaEZCd1lneWt5N295VkNURUMzREdabHRGT05ZM0N1Z0J3dnZ1?=
 =?utf-8?B?M3Z0OWdxVjBlVm5PSitLZHNpNE1OR2grcVZHR3F3RHg4WjJPeWk4ZHZRUzJC?=
 =?utf-8?B?UTZJbkJXY2o4WkFORFV5Y3JPVG9ad0U2akJzSzRiWER1ZTRmbnVxcWVNNEhC?=
 =?utf-8?B?cjJEMWNvVGd4THg4Q2ZuRzBFRWk5VEs3bDN6U2xKRHVjQmRzWXJhODNnN051?=
 =?utf-8?B?K2I2cThoZS93bytlZFpUQkhCbFJ0NjhOSXhWaUVubTZ4bXorTEZKbEhsaEhY?=
 =?utf-8?B?bjZIR1R2dEpLcnl1YWpTMXdRSzkzNUdiLytJTWhwTmxRdVJMcjVFL3VsVkdr?=
 =?utf-8?B?UEo4L1RDclN2TnoycEJaRlU1M2NZbFFraGNwaWNLeEtzK2ZldHY5Z3YyZXR3?=
 =?utf-8?Q?YYWaSBR1ovnEtTAk=3D?=
X-Exchange-RoutingPolicyChecked: HMeUQeq2M2oBLVA+poiWZYcLcpiyU0MwCHh19B6XSCnO9uCHH9q/DpMFlJvrrAeck+NidM/GmB3FRcsjS3fBfjCiD4+I3W8qeW61X7e0P3vGhRmuD2FpIPBfI1Ax4FyVeWl4du/dAspNSSbbvGqu5LNdrlelKwkjvBjIukl0vGWhh066jJWlyNfpgYHsfNS7UVtC2T+4oGOFRcQ5Zoy4fm7Zy8+Ms9VNMW4quL/p2lp5TDAm7haekmETQIkmNaLjyWMWlr/Y4SfbE/OqgYCddXBo2gw5WwvqDFejb2O8DTUClKhkNgoT9CefcvgWjdXuo4P7pLIV20BhFpDEPOIw3A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d4ea129-eb84-4dee-738e-08df516942ee
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:14:24.7903 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tRhly/f3u8nYyRSf/dzKUPE6B3s2DjAlm6doBXRtqKq51oMBxltiHRDtS0rg3jfYJ6ltCKGGF3nVh6I1U9RqKy/O+o59zZUeObdBXaiZFE0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6624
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

drm_mm offsets of the GGTT start at ggtt->start (the WOPCM size), so the
alignment passed to drm_mm is applied to the offset from ggtt->start, not
to the GGTT address. The GGTT address is only aligned when ggtt->start
is, which is not guaranteed as the WOPCM size differs between platforms.

The GGTT range provisioned to a VF is programmed in the hardware by its
GGTT address, so any alignment requirement for it applies to the GGTT
address and not to the drm_mm offset.

Make xe_ggtt_insert_node_shareable() align the GGTT address of the node.
If ggtt->start is not aligned to the requested alignment, look for the
highest suitable address in the holes of the shareable range and reserve
the node there.

Also align by GGTT address in xe_ggtt_largest_hole() and
xe_ggtt_print_holes(), so the VF provisioning estimates match what can
actually be allocated. While at it, drop the max() with ggtt->start
there, a leftover from when drm_mm used GGTT addresses, which made both
skip the first ggtt->start bytes of the lowest hole.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c | 96 ++++++++++++++++++++++++++++++------
 1 file changed, 82 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index c24b7814c3ab..f3836a04eefd 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -939,13 +939,66 @@ struct xe_ggtt_node *xe_ggtt_insert_node(struct xe_ggtt *ggtt, u32 size, u32 ali
 }
 
 #ifdef CONFIG_PCI_IOV
+/*
+ * drm_mm aligns offsets from ggtt->start, but the GGTT address of a VF range
+ * is what has to be aligned. If ggtt->start is not aligned to @align, look for
+ * the highest offset with an aligned GGTT address in the holes of the
+ * shareable range directly.
+ */
+static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size,
+					     u64 align)
+{
+	struct xe_ggtt *ggtt = node->ggtt;
+	u64 range_start = ggtt_shareable_offset(ggtt);
+	u64 range_end = ggtt->full_size;
+	u64 hole_start, hole_end, best = U64_MAX;
+	struct drm_mm_node *entry;
+
+	lockdep_assert_held(&ggtt->lock);
+
+	if (align <= 1 || IS_ALIGNED(ggtt->start, align))
+		return ggtt_insert_node_in_range_locked(node, size, align, range_start,
+							ggtt->shareable_size,
+							DRM_MM_INSERT_HIGH);
+
+	xe_tile_assert(ggtt->tile, is_power_of_2(align));
+
+	if (!size)
+		return -EINVAL;
+
+	drm_mm_for_each_hole(entry, &ggtt->mm, hole_start, hole_end) {
+		u64 lo = max(hole_start, range_start);
+		u64 hi = min(hole_end, range_end);
+		u64 addr;
+
+		if (hi <= lo || hi - lo < size)
+			continue;
+
+		addr = ALIGN_DOWN(ggtt->start + hi - size, align);
+		if (addr < ggtt->start + lo)
+			continue;
+
+		if (best == U64_MAX || addr - ggtt->start > best)
+			best = addr - ggtt->start;
+	}
+
+	if (best == U64_MAX)
+		return -ENOSPC;
+
+	node->base.start = best;
+	node->base.size = size;
+
+	return drm_mm_reserve_node(&ggtt->mm, &node->base);
+}
+
 /**
  * xe_ggtt_insert_node_shareable() - Insert a new node in the shareable GGTT range
  * @ggtt: the &xe_ggtt into which the node should be inserted.
  * @size: size of the node
- * @align: alignment constrain of the node
+ * @align: alignment constraint of the node
  *
- * Allocations always start from the top (DRM_MM_INSERT_HIGH).
+ * Allocations always start from the top (DRM_MM_INSERT_HIGH). @align applies
+ * to the GGTT address of the node, not to its offset from the GGTT start.
  *
  * Return: &xe_ggtt_node on success or an ERR_PTR on failure.
  */
@@ -963,10 +1016,7 @@ struct xe_ggtt_node *xe_ggtt_insert_node_shareable(struct xe_ggtt *ggtt, u32 siz
 
 	guard(mutex)(&ggtt->lock);
 
-	ret = ggtt_insert_node_in_range_locked(node, size, align,
-					       ggtt_shareable_offset(ggtt),
-					       ggtt->shareable_size,
-					       DRM_MM_INSERT_HIGH);
+	ret = ggtt_insert_node_shareable_locked(node, size, align);
 	if (ret) {
 		ggtt_node_fini(node);
 		return ERR_PTR(ret);
@@ -1224,6 +1274,30 @@ void xe_ggtt_remove_bo(struct xe_ggtt *ggtt, struct xe_bo *bo)
 			    bo->flags & XE_BO_FLAG_GGTT_INVALIDATE);
 }
 
+/*
+ * Shrink a hole, given as drm_mm offsets, to aligned boundaries. Align the
+ * GGTT addresses rather than the drm_mm offsets.
+ */
+static bool ggtt_align_hole(struct xe_ggtt *ggtt, u64 alignment,
+			    u64 *hole_start, u64 *hole_end)
+{
+	u64 start = ggtt->start + *hole_start;
+	u64 end = ggtt->start + *hole_end;
+
+	if (alignment > 1) {
+		xe_tile_assert(ggtt->tile, is_power_of_2(alignment));
+		start = ALIGN(start, alignment);
+		end = ALIGN_DOWN(end, alignment);
+	}
+
+	if (start >= end)
+		return false;
+
+	*hole_start = start - ggtt->start;
+	*hole_end = end - ggtt->start;
+	return true;
+}
+
 /**
  * xe_ggtt_largest_hole - Largest GGTT hole
  * @ggtt: the &xe_ggtt that will be inspected
@@ -1241,10 +1315,7 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
-		hole_start = max(hole_start, ggtt->start);
-		hole_start = ALIGN(hole_start, alignment);
-		hole_end = ALIGN_DOWN(hole_end, alignment);
-		if (hole_start >= hole_end)
+		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
 		if (spare)
@@ -1416,10 +1487,7 @@ u64 xe_ggtt_print_holes(struct xe_ggtt *ggtt, u64 alignment, struct drm_printer
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
-		hole_start = max(hole_start, ggtt->start);
-		hole_start = ALIGN(hole_start, alignment);
-		hole_end = ALIGN_DOWN(hole_end, alignment);
-		if (hole_start >= hole_end)
+		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
 		total += hole_size;
-- 
2.34.1

