Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62672606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+l5uiwd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28D6210E077;
	Mon,  7 Dec 2026 14:37:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0805610EDF1
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654230; x=1828190230;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=kP+RrwnNx2KQLkH415+LMNh09k07nz1IkUoitED8IYQ=;
 b=P+l5uiwdts10vsSbutGW98v/StDIHd8UUp4q46M6XQ7Qjc0FHvYhnUXM
 Jxl9xojkW2+lSIVTA2+FwEtH1JKDoNh6p5SLjzPRt23yZglAXe/IEOGWX
 nrlr0VY9nC7bx+6UdRzMB+/3pzamdF5Orw6VRjJsssNGM3qf1JCVGhmvf
 7x8Ad10YcYv9OddBBjewZLpqAboW4YLzExQzd4hd539HQLGEEbKDkgDWg
 pJgR5q7xPxTMHn9ttdYVdg8Bq+EnfeDnVn+4qNSAnjoxUPNOvsXiHiRM8
 VAsUpekq5DgGglj9E1gY8TqdtB+aCXLwhD0/u3jZw7I2hSDqF/VvJoGSa g==;
X-CSE-ConnectionGUID: WdLIIhczTsuXZ+18V6lWzg==
X-CSE-MsgGUID: ruGolpARTgiGsxmxrdD73Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5588739"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5588739"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:09 -0800
X-CSE-ConnectionGUID: zw1+BTJ/SWKVRpqIsl4sew==
X-CSE-MsgGUID: 1Eqk6FH8Q0qG3JgBgO0Ghw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14727256"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:10 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:08 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:08 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.21) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vohTITIRQFx7iyueeXiFANsB5HhTrFf2jaeDeN8NmwH+NiUEgTiCvtLq/T++Df1Hj3uPWsWgLUUanqxnOMVgpEWptTgvnZLfzSTqixLRQE8n/0Nfccqd0gjccBfdFFWrUWFTEeOEXCTnumelO+iL6SN5Lpg3uLDOyS/Ipp1I1mffnzQ01/suWzRNtdlZ8KLuS/KuU8kpvgMah3lspYj7wTtzwpfST1os+aQHAiGPJv1X0g1QzUsgNFeXnpi36sCaYoMqgrhA6v0dQcxJS60JaHBU/cqojwxgL8lu1VK80ppBqhQHUYlDifjyIG2jsPqWOJGNXo2VxCVXX2xdNA8NRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kP+RrwnNx2KQLkH415+LMNh09k07nz1IkUoitED8IYQ=;
 b=KMh9Q3/IJndnc8rMfy+RIsilX0GpHbrYqMl/SnsWfULXv8binuWYgdRYN5r17TtQzAl623AUBYh2HoaAYih9+RnE6YAouNB9UkujZ5ElOgobMi23ljZD7vFxDWFFH3Kj+qzcQHrNSNd+49GqAhO4Gw91/GkYQpc3HA84QZSCZ0OHZS3wTHujKkTa4EQi2uZdNFPfzEtmMxRug9H9EAWzup0zw4tESdvcflSg/kmk0nnVxqV4F441QC925Fe8sq15a4GIw7PqsKsPiT8Mo+QizpOQqfRU8zUMiX1CgsEgIQsDDhHzBs2J4CWHfi0IiDIVUFhC+Y27pfCk7saulx+P+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4890.namprd11.prod.outlook.com (2603:10b6:806:117::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:06 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:06 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v5 0/8] Introduce purpose-specific VRAM pools
Date: Mon,  7 Dec 2026 15:36:52 +0100
Message-Id: <20261207143700.833625-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0190.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::8) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4890:EE_
X-MS-Office365-Filtering-Correlation-Id: bd7bf9e4-0573-4744-6745-08df546f9124
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|261102123227099003|10067099003|56012099006|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ODJWGgi/eRJPLjGejyyvCMWBOLM4sueeeCNpjRgcdvceFWjWCwlNjTJOWoKnRmggrFqvIn4XNXnYiKKUJNzZv/vRs/PBdf+UMbPUGqrrLUFecjpLWZh1BsSbKcX8mT5GA52vca0IrtMcI0/3w9bLMGhEkAPzGAbVSXvIbuIc6AeorQlh/s10DvqHIxnLGmn3l7TXR959UEbSbwBnQd/EidjAEK7Jh/6uE9zO2S+sKWYO4xoZdV2j59y9lXdodut8/Pe9eWj2NJyREfs1+CIJ4nWWQsziTK8DFr4N9URXcCtW4fv+kgz/aZTPr6oQsbK2MLNvzng485xIJNFKkLMtg3N12f1QW1bA2f0qg2VKxt22Rx1FQpeu6Fzjqc9UGrCPN1is9Ezo94J00vpkJey3OpFmjYiLi/zr7i4S1efVFgxIUNTcv4l8ORJ0U20yJpsFYWHu3WvxYuaPz6AK80StEA4ujL1f0LpPf02Ckhr/n0tyjeFcf4W/txMdwouZjvNw4uxSjJqmuxb4RmeWDGWKQnXRsxPRrvd+zTKPmeEzc8utfs7SnPTVWxUelmdfuT0WystUU5KKRaBud8q2Ci3dEgnVqX9waoeH53Vr/GhoQKpvxF+HwnmgyFZpfrFMde3OKMnyew8/i1B0zQJFrHbhTAE9g/N8NcMrh4kfKSYG+Jk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NHRRWmFWN1E3eG1HRUZhYlI4bGJEUHExQ0hiU0R2dWV4ZDBmRSs0aWU4cGNU?=
 =?utf-8?B?ZXdzQlhJYWVBTmw5UkJsdUpUV2x4UjlkTkQ2TEFrVnFjQnFTZjVDQ1Z6K3VS?=
 =?utf-8?B?VGNFeGJPRGVuYjFFK1c5emR0OThEOWpLTlBSSmhpUE93TWQ5RWd4TGtCQjlT?=
 =?utf-8?B?K2lvcWgzUUF0ejQ1TDExa2Z1UGxWa0F1VFAvY1ovdDBSVkNTQ0NJQUNianVy?=
 =?utf-8?B?MVRYMGpMNTROd3lKcU8veU5zYXNYdldrWkdYTU9tTFdMMy9yRkt3SXhmeEl4?=
 =?utf-8?B?U1FKNmdUek9Ta2pxR2VuU1I4NkJ0T1lEMEttMjZwRnFYR3dEbkFDZjdUYVpQ?=
 =?utf-8?B?QmxDUUlFYmtPMjJRM1FFVHpFRmsxWEFLTHVqSzg5V2RzS1FoS3lyL0tCVFIz?=
 =?utf-8?B?bW1YQlVOTGdHQS9FZkIwNkFvOUdmTnNPRjNZNVVuTGg0b2F6WTZFaU9OVUor?=
 =?utf-8?B?OEhhOWt6YmJBV01pcHpST0IzbDNnZkNQYlJ1OUlaSG82ZERvcVUxNmpHU2FH?=
 =?utf-8?B?WmpqdWZDTHJBejZ5OWgzYmtqbUlzcXUzemt5UE05TlIwM1NvZ2dNZDlaZkI4?=
 =?utf-8?B?T1lyR1NyeVVWMWFyVGFhNTJCZGpHdmsrazBab1hramRCT0NLaGtjbEQ1bklz?=
 =?utf-8?B?SFJwWENZOXMyQmdsY1ZzRjBCUmFFb0lIOE1sYlFXUVJ1aVlKb0VKR2phMGNo?=
 =?utf-8?B?ZmNJL3Y1VWp0QUNuTTNHMlVjWWk5YTFTR1ljNzgrU25WWHVGZ2VLOGd0ZEEx?=
 =?utf-8?B?N21TZVNWanBucDVEN2ZTaHpDSzdWMm41Rlp3bmQzVnE0WFhrVnlSNlJ3WVpC?=
 =?utf-8?B?OStGTDQvazJwWEVkNjBrZHlHZk91ZC9QVGFSdjY4R2FEbmFCQjF5bXNGbDN4?=
 =?utf-8?B?RWN0YUJzS3F4Z3paZ2hHbHBtdWtrTG56ZzBKU0dickVLVXZhWXMzem5VM0pL?=
 =?utf-8?B?aWcydUpQVU9MNXpqVjVTYXRrWUFDMVErRm1yeXU2WjJIUHY1UHA1OGZ6YmJl?=
 =?utf-8?B?eWRERG1uRHN5YWh6MU9EaTJiQkt5MGE2c3c4YUQwT0hya2JxRHpuK2kyK0hh?=
 =?utf-8?B?bXprRTd6bTY3Q0RkZkI2UGU0OUMzZVhOdmdNWlBEcW1lOXErTWR5UTk5TTdG?=
 =?utf-8?B?YnMreVdnWHNrMzNXOWlWL01qOE5zY3VFV1Z4RzJ4UHlFSGFjSVh4Ym1lV0hP?=
 =?utf-8?B?SlRvcHhwKzRZNXJtN2p5blRuZGw2bmM0ekxqL3RDMEVZbW5WZ0Y0ekk5dVho?=
 =?utf-8?B?UDRQdHg0ZHUrbjRQNnljdSs3OGd5dmZmQWpSenl6bmFveU9oR1A3cmdSQi9k?=
 =?utf-8?B?TWowQThJalpPOE5mNTFyTVR1WVJzYVRIR1BmOTZKTmYzb2pIV0JuTzZFZGw4?=
 =?utf-8?B?TzEwSVc3UTRNL29UR3Y4NC9wcjhwRUcyeUlTK2YrUXBQbVVJY1RFSTRON1Mw?=
 =?utf-8?B?MVZycmRJcHNJUWJhSXRPTDBLOUk3WVMzUWZYVURYRUNPV2tmMS9IVkNxd1RN?=
 =?utf-8?B?ZkJscHZzcXFmeGV2amhRdVFzV3ZBendhemw5dGhIRWp2dWhEVmhxOTV1M1do?=
 =?utf-8?B?RjJXVGZGUnp3QmZFdFdubVJUenJCOG1veXVUaGhyOVpSNWZNbXdlb2xJRkZi?=
 =?utf-8?B?ZTFtS21KU3kxcVM1dG45K0xGeWdhdE5tR1lTRzBHWFJtSjBjRy9NZjVoNEZB?=
 =?utf-8?B?WGpuUUg4Ym83MWs3SVlJaWE3c3NPSDJZSzNYQW55cHROOWhnbHp1MW5lZVFF?=
 =?utf-8?B?U3d4dW1PN2RYbWFmN21qczVKSE8rL3Avc0RWYXV6NXN6c08wZFpKaGlaN1lG?=
 =?utf-8?B?SkhJR1d3eUxwM25HTU40MldTSXFKY08zZ2JZRjVhUWlua05SeUpXbUFmMmZ5?=
 =?utf-8?B?NkdYYXFwLzR1aFlTdm5MY3JURE9aZDk5SnkveXF1emhMMlNsT1g3K2xFQzgw?=
 =?utf-8?B?a055M1dVV1F2azhUNllicEI5RVRxcU9xME1SZWZ0cDF4c1pYM0lvVE9zcndM?=
 =?utf-8?B?eFVJRzFZWHdXRVN0Q09YcjA1MkRqWXBNK1pqdnFJVlB1S1dibUtzYUx2eDBN?=
 =?utf-8?B?RGRXVEhuZ2lqSXVYOWRtMzdoK05kcVdpWkwvRjFwNTJTODNwM0NYZUVwbzdH?=
 =?utf-8?B?Q2d2UUJoN081K1oxdmVxYi9qdlB6ek0yQkprWjBtdDdSSzhOY0liWWpQbzh2?=
 =?utf-8?B?ZEllTDAyRStxK25MV2pCYUdkRGU2MUQ0NHl0WStWQ1Ryc1E4aWt1L2UxYnor?=
 =?utf-8?B?RWJ1Skl3ejcwdjFveXhBOHQvb0NUZUN3c3VlbXl5bTR0UnlaNEJPMkNvTWtT?=
 =?utf-8?B?eWRtelhqRERsQXhSNTZWN1BsaElDOHNIZjNucy9XWmNveHB2L1Q0NWNVakYx?=
 =?utf-8?Q?/ISfEzEVDSWUQd9g=3D?=
X-Exchange-RoutingPolicyChecked: ibXbsHHsooxCox/mEPMvFDJ4MuGyEJ4vWLRDQy2oxhwF4RCfsUx9X//hwShZgnx2LjaeTOPaJ5d2NBfj+d8a6JKXu7UO6761dbVyzGNba6CsD87RrS8pKy3OTmk9zJnx5lp4UPlV1ZycVEHNZWfEWh8641C/KNE4GBWL7mTbA/RBdWziRBR/wJYag5gEm1GONB2zMMfQREpnnNErMI2iPcmKlU/x/41n6mtyIDaFQpRvCIJAUIQuWyMeAVhY0V+8pKWkY1UYLpyzXK6q6a6oyYCfCfaG84q7SvuzK3sz2cLZY/wnLGQwNY2xYjdzuevG90M7RxRWP+TGL4u56ZQraA==
X-MS-Exchange-CrossTenant-Network-Message-Id: bd7bf9e4-0573-4744-6745-08df546f9124
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:06.5118 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8nusCtKRLTKWscJOR7bHifjiN19tkH5Wa49BmDU9xLFsJSJzIacK6m6bO86tqvMZHMHgKwPYTOXgB6BLgp+GyE48qkCdLxZ3H45ErPmpVsE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4890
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

This series separates VRAM regions, which own the physical memory, from
VRAM pools, which are the allocation handles used by BO placement.
A region can then be split into fixed parts for different purposes,
without each allocation path having to manage the physical range itself.

The layout of a region is kept in its VRAM manager as zones. Each zone
has its own buddy allocator, so an allocation always comes from a single
zone and never crosses a zone boundary. A pool is a small handle that
points to one zone. zones[0] always backs the general pool, and the
tile kernel pool aliases it until a dedicated zone is carved out.

BO creation and migration resolve the pool for an allocation the same
way, and the placement is narrowed to the zone of that pool. A fixed
placement at an exact address, such as the BIOS framebuffer, uses the
zone containing that address. A fixed range is narrowed to the zone of
the pool. VRAM usage and CPU visible usage are reported per pool.
DRM_XE_DEVICE_QUERY_MEM_REGIONS and the PF free LMEM accounting use the
general pool.

xe_vram_pool_create() can carve a kernel pool out of the bottom of a
tile region before its manager is initialized. On small BAR the BAR maps
VRAM from offset 0, so the new zone has to fit in the CPU visible range
and leave some of it to the general pool. Only the general pool can
cross the end of the CPU visible range.

Nothing calls xe_vram_pool_create() yet. A follow-up series will use it
to reserve kernel-only VRAM. Without that, every tile still has a single
zone spanning its usable range, so no functional change is expected.

The series also makes xe_ttm_vram_mgr_intersects() and
xe_ttm_vram_mgr_compatible() treat lpfn == 0 as unbounded, as TTM
defines it. It adds KUnit coverage for zone setup, zone lookup,
intersects/compatible, per-pool accounting, pool creation and pool
placement.

v4 -> v5:
 - Keep the zone layout in the VRAM manager and make the pool a small
   handle pointing to a zone. Drop the pool array from the region
   and the copy of the range in the pool (Matthew Auld).
 - Rename partitions to zones (Matthew Auld).
 - Reword the documentation and the commit messages (Matthew Auld).
 - Split the lpfn == 0 fix in intersects/compatible into its own patch.
 - In intersects/compatible, compare the place with the zone of the resource
   before walking its blocks.
 - Fail an allocation early when its zone does not have enough free space, or
  enough free CPU visible space.
 - Look up the zone by address only for an exact fixed placement, and narrow
   a fixed range to the zone of the pool. Reject a range that does not fit in that zone,
   or that ends before it starts, with -EINVAL.
 - Drop the assert on kernel BOs with a fixed address outside the kernel pool, it could never fail.
 - Drop xe_vram_region_addr_to_pool(), the zone of an address is now found through
   the VRAM manager.
 - Only allow creating a kernel pool, and require a new zone to fit in the CPU visible range.
 - Log a new pool with xe_log_info().
 - Include the VRAM DOC section in xe_mm.rst.
 - Rename the KUnit test files to tests/xe_ttm_vram_mgr_kunit.c and tests/xe_vram_kunit.c.
   Release KUnit resources with KUnit actions, and add tests for intersects/compatible and
   small BAR.
v3 -> v4:
 - Guard the KUnit test includes with IS_BUILTIN() instead of
   IS_ENABLED(), so that the test suites are not built into xe.ko when
   the KUnit tests are built as a module (Sashiko).
 - Rebase on current drm-tip
v2 -> v3:
 - Place fixed placements in the pool covering their address instead of
   the pool serving their purpose, so that e.g. the BIOS framebuffer
   takeover keeps working once a kernel pool is carved out (Sashiko).
 - Assert that a kernel BO with a fixed address does not land outside
   the kernel pool on a PF without LMTT, where VFs could reach it.
 - Add xe_vram_region_addr_to_pool() and KUnit coverage for it.
 - Rebase on current drm-tip
v1 -> v2:
 - Fix NULL pointer dereferences of the tile VRAM pool on integrated
   GPUs in the page fault path, tile asserts and debugfs (Sashiko).


Piotr Piórkowski (8):
  drm/xe/ttm: Treat zero lpfn as unbounded in intersects/compatible
  drm/xe: Define zoned VRAM manager types
  drm/xe: Define VRAM regions and pools
  drm/xe/vram: Make VRAM pools the allocation handle
  drm/xe/ttm: Back each VRAM zone with its own buddy allocator
  drm/xe/vram: Allow splitting a region into pools
  drm/xe/kunit: Test zoned VRAM manager
  drm/xe/kunit: Test VRAM pool allocation

 Documentation/gpu/xe/xe_mm.rst                |   6 +
 drivers/gpu/drm/xe/display/xe_fb_pin.c        |   2 +-
 drivers/gpu/drm/xe/display/xe_initial_plane.c |   2 +-
 drivers/gpu/drm/xe/display/xe_panic.c         |   4 +-
 .../xe/tests/xe_gt_sriov_pf_config_kunit.c    |  13 +-
 .../gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c  | 315 ++++++++++++
 drivers/gpu/drm/xe/tests/xe_vram_kunit.c      | 201 ++++++++
 drivers/gpu/drm/xe/xe_assert.h                |   3 +-
 drivers/gpu/drm/xe/xe_bo.c                    | 113 +++--
 drivers/gpu/drm/xe/xe_bo.h                    |   2 +-
 drivers/gpu/drm/xe/xe_debugfs.c               |   3 +-
 drivers/gpu/drm/xe/xe_device.c                |   2 +-
 drivers/gpu/drm/xe/xe_device_types.h          |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |   7 +-
 drivers/gpu/drm/xe/xe_migrate.c               |   2 +-
 drivers/gpu/drm/xe/xe_pagefault.c             |   3 +-
 drivers/gpu/drm/xe/xe_query.c                 |  30 +-
 drivers/gpu/drm/xe/xe_res_cursor.h            |  44 +-
 drivers/gpu/drm/xe/xe_svm.c                   |  18 +-
 drivers/gpu/drm/xe/xe_tile.c                  |  24 +-
 drivers/gpu/drm/xe/xe_tile.h                  |   6 +-
 drivers/gpu/drm/xe/xe_tile_debugfs.c          |   4 +-
 drivers/gpu/drm/xe/xe_tile_types.h            |   8 +-
 drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c        |   2 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 458 ++++++++++++++----
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |  57 ++-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h    |  47 +-
 drivers/gpu/drm/xe/xe_vram.c                  | 278 ++++++++++-
 drivers/gpu/drm/xe/xe_vram.h                  |  15 +-
 drivers/gpu/drm/xe/xe_vram_types.h            | 139 +++++-
 30 files changed, 1573 insertions(+), 237 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
 create mode 100644 drivers/gpu/drm/xe/tests/xe_vram_kunit.c

-- 
2.34.1

