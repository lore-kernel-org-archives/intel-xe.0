Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C721F606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OhMdnxul
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E39910E1AA;
	Thu,  3 Dec 2026 23:19:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C858310EB95
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796339953; x=1827875953;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=8KuBkB1OrUOiVBPuRsGzKgPA7LcghC3p6y7cgR7reGE=;
 b=OhMdnxuld4ayQzJcdGEtSfzd1Zv1HkXAVr2GxnuuqCshKv/6ECujDmNW
 QV0yRfCKZofd06aePm+estyAZitFlIQgAPkMu8Pj5vaUC7HYwnOHyQo/D
 ZqVyvcxolSQpg93bSyuENORorXrNe3bFSPq7OKaOd6gO94Pe59pLRKeU+
 6Ffq3N1J56NK0fR08LaXbeC7bIOMSEdwMVC0tgVP4yPDlOPdnt4Ab+0ZZ
 rjGvu6vBMQHyjHcWTA+eLZnqUuLqPJahsNsP/I00pJWkn8DrQeFzB5J07
 Qt424kJIKSUBT6vRrFGzJnmnh6B0aCTrPhATA9ddI3GeEuikXCXnxFCmb Q==;
X-CSE-ConnectionGUID: Zd5LVC6LSxGLYHk09w/dKQ==
X-CSE-MsgGUID: 6CvnxbLnTKiZJTaqMesVBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5312924"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5312924"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:13 -0800
X-CSE-ConnectionGUID: E5pL2ewbQU+tr4F6zO25Lg==
X-CSE-MsgGUID: 4kz4i8bXTnOzxhmmkA7fLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13930746"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:12 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:19:12 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.40) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SUUI6sahOY6y1WVMxkPDe1Nv99ljNe0vGywIYRgrjakqpV467MzQg9gFpsTIaZNRDUE9KVhrr2DZUka+ybl3aYyhn5DeqzsnXRyqXysD+7eKBbd17bdBdYIO7WMMWuT3VzmEqL0ZznRJqWy2VygaoWu6ocReWFEdIKs8rPyktys1YbxOmg4w3Qt8gaYqM9fhQorqRw4Tai9LmyRiY4LeNEUk+ISWgDm65+UBBRqTHv7thtS/8hV+3G6GZ5lViKqF66jaBUIJ2EKqtZKUkp1n5yDrzKfpvsCtCyg7P7xX+uwOzGR5NEsLK2a08i+SI2vq0ek5VwNQotzOHREHPDGcEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8KuBkB1OrUOiVBPuRsGzKgPA7LcghC3p6y7cgR7reGE=;
 b=cxTQzzE7vNcvGUZhhYx0VEmd9hzxB9GQls4YUqvoSeBYOwZQLINY2JeJSNcYUkSrbFfbzLy1zPZ+OdT2ILWezmT/eGH0zeEPKUtxRjxPta3zUEnZKXRCdKc4ZAxG9UfXot63wR9fobgtN08Ol7TXXuLz8jFS/TdsislH9mpbBYmT71yCokhFAEK3pViXOMerwGdQnvmZYRFfkCQNZKEJLtwuKHGtI5vZsCtzfJK/qCPcEI2z5StCt9w6haIphhf165evXhrL3oos8o/gul3IlMBYd9dkFAaU2PxD+RcUno7HEdPTu0Sxeve9yLWgfSKB99eAsx4CSe/Qg7/O7/DLfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB5117.namprd11.prod.outlook.com (2603:10b6:a03:2d0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:19:04 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:19:03 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v3 2/5] drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
Date: Fri,  4 Dec 2026 00:18:32 +0100
Message-Id: <20261203231835.437637-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203231835.437637-1-piotr.piorkowski@intel.com>
References: <20261203231835.437637-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIVP296CA0025.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:354::8) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB5117:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e939179-eb9c-40dc-ca8e-08df5193d1e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: AhqxEnDKTsCMhs7DdlEU7w+zG0l5+mfViGM77xQVFJFUtUxhJuH2JmnLIK6oerJJfxw11V9WzjOhvYjPhLHqf3dsPYBAWs9iATH24cLjVCDSbcc6wSGtcgGB9FIHraZvPMfengxqsr1X0qIqEvKfwWldMTC2Yyd8DmnbTKYMcysSa6JGl/MZegReK8yVWmkYoicuCwrj/5wxWpV9ZoEiwGtCTW68Y9Wtm1lvkGRamrpB7zu9OmmOHP4fIgIupymi4ZOesEaM/9I2/3WGbro57P2AYukdWomqZsk0kEC+w3Z19dyJrx/RczX0NMDHjDx0emYof/VxSxtMweu9vqvMdz1zqkkyUBByQJe85fhuyFKYUv7Ooz1vqEsPb84eyUZJ/NaXeMZcY0b0LV89vg8H1BZ4d483OrZ+L0ePkMPnvyPjhGiKMvUjf3Junib2TxKJiLpp4k2dReWBP/l2MVH2dsdnRsfgPHh0W3oq9NoB/0CJ5BDxPLKTlc1IyZaO4RLGfgSgBVedHXzXEROOuj93+nWj1whJUMxWRJxSXh+h6+MDcb5TE+TBzgiAQNPE3Drsog158dvBCf2uZMwqU52r9DHmaVA4bAf3VkC3nticCsdiIQQHZw9Jwq5O6q9s5cyEwY2II1zDM3XWZgBlNchVuB8UbzaP7dRzpzCloDjQAS0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzJkN0crYk10cE5Rd0JCU1A1UU9MR1EwWmFmSE4yVUo5VHVKTUZuY0o2Y3pj?=
 =?utf-8?B?NXpNa2pWMS9nWjdHVktpSG9VTnhNWjJMTmYyS2ZOclhjeTh6VzVSa1VLQ3Fy?=
 =?utf-8?B?d2pwaTA4eUlpNnZhMnNzeE1JS0wxc0xUd3UyZUh0UU0zMlF3TjhuMkZmdDdT?=
 =?utf-8?B?N3NrbmcxU0FEbDBnRVpuS3FKeDVEem5WR1BpdlVKZEVnRExPSUJadmk1NFVX?=
 =?utf-8?B?UlhFT0dZVWxMd0RjSGZHZnVWdDBMNHFCY0ltQnJzakpaT0VaVW9BUkZQT0Q2?=
 =?utf-8?B?OWQwY3R1SWs3SXVUSkFYRjNDOU8wdDJyb2RaZTFvYXozRHpSbFBDV1N4M1BE?=
 =?utf-8?B?YWFYaGdmaWVVSXlTczlwRWh2YTR6K2haWjZUWllJdW0vaCs3STZtNGVFcita?=
 =?utf-8?B?UTNzeGI5akFhQVY2dGJuc1BEbXNRV3RTdWpGQ2ZKbGhCVzJuV3QyejNNRHpJ?=
 =?utf-8?B?bEtESEJSNmJqRXlucDJiZ3o5dCtPaGhsSGp4UnRRRFdrL01sUzIvNFdRSG5m?=
 =?utf-8?B?ZVhDamJVV0FRdjhSM21WejM3M2d3bDJ2OHNjWGdRZUt3L2dKVFgrQWJrSmNT?=
 =?utf-8?B?eWZqOXlDczNiTFYyUG1vWVlqblJib0dERS9GSnRzaUtiaXJ0bUdSaFQ5Wmwz?=
 =?utf-8?B?c1NnU1ZPYWdESlNZNytpQVVkZHhhemRIWjdWY0JMTEZyOVVrYTVYTStOeFFr?=
 =?utf-8?B?TlM5Mk9HTGdLVFZDaVEwZmkxZlhJTlQydnVGSSsyNFRYNXk2OVRaZS9IeGdo?=
 =?utf-8?B?Z3lDQUlQKzBWNFFxeG40a2RaYkRCY01mREt4Y1VWQzhTSlVIeWFxUXBUTEg2?=
 =?utf-8?B?MTVkbFE4SHlzRFk0V1JJVllyRVBYWlE5MGZTWmR1dyt0MFNmM2doWXl6Z05u?=
 =?utf-8?B?YnRqb2lxdVBlMDZnakFnSGl6WWg1Vk5STVVqdDZVbVZ5UUMzUjlKczN3VDNw?=
 =?utf-8?B?UjhabHQzYVhwVzFLRlBDTXZJK0tRcHpYU1E1dktudUhPUldGT016djljbG5t?=
 =?utf-8?B?N0dyVjdiSURjV1BnMS9DMUtLSm5DY0pXdSt4R1lJQU10cmhnOUNyd1M2NkhR?=
 =?utf-8?B?K05zM1FCV2RSK0ZDNHYzTWN3aCsxeXcwYm1lVkl4cW9MeDNDNk1rSDlCT2Ey?=
 =?utf-8?B?eHlGK3lDVUlHaFE0OFB2V2pyUzRrcWFrWUFBdVlDQ0x6TUpKRkFJazNEeitG?=
 =?utf-8?B?Um1YY283aDAvR01aQWR1WWJwSE5SWGxjZ3BhSXNnMFV1MDI5TUplZjJ3TUtz?=
 =?utf-8?B?a0ZZZlNzZWNsQloveHJReTBIc2p2b1ppMDc4TzhzMHNFUG44eFpYcnh3M2JF?=
 =?utf-8?B?NENKQ1NsTDNPaDcyRExNci82THBrYmtDUjRLdFFrUFk2Y2lrcmExNXhaYito?=
 =?utf-8?B?aU02VkdDZ3JTTVdseWpQSzJkSWk4blBvOW1wOWVRK0pOUGxKSGRpQ2xYY05O?=
 =?utf-8?B?dnMwNnFiS2JwWDE1aExIQ1VwY0lSZXpTSzdlaGZZNWZITERZK3FtLzBZNFpU?=
 =?utf-8?B?RDZrREpweDY5eHBZUUFINHRwbC9zVHM3a2R1bE9zK1Q1YWpDWGc2MkdpQzZ6?=
 =?utf-8?B?OFg5cTVBSWhvLy8yWHdtMFZRZTdOeEE2Q3Bta1FiVFFGWHRscEdwalQxUXVS?=
 =?utf-8?B?cks2OFV5RTV5eFh1d1hQNGRYY3JZTUFoZWtkcS9tSnZWdFdNbEhJVENMZ0Vz?=
 =?utf-8?B?SDlDRTJQVnpOWXhVNEsvaFd5aDUwc09ZbG15TGpEQ216UVpMdUkyeUlrTG5a?=
 =?utf-8?B?OThpVFJwRk9FVWZhMmFaNENZdVNFREtqaU1heE43SEsvWG41YSs0eDJtRER2?=
 =?utf-8?B?UW5iNDRYeTIxSGhJYm10Z3QxNEdxeW9VNjM1MnlSRkR1NnNJZERQb3lKMTRh?=
 =?utf-8?B?NHY1L0ZVUE1UcGRmZmp0bVJBM0tyV0tyaUtPWW1OMWViUGk5NG9sd1lnRXV0?=
 =?utf-8?B?Y256M3JmbWJiTzVaQ1o1R3dnL2xmcEN1MFpNbHhQc0hCODVrbWF1SGZPZEdK?=
 =?utf-8?B?OVBHbWR6aUZtNGdpTE9hK0h5dWQvM2xiOUd0d2Y3OUR3UzV0UW5jNVBuNGl4?=
 =?utf-8?B?dHRScVphbkM0WXBMeCtaeE5WN2I2VTVCcFdFVFRUQzB3dW11RHV5bWoxa21I?=
 =?utf-8?B?YkM3ejdTRWRZM2pWcDNyZmlwc1UxNWk2OERtNU5PM1ZsQXNBZHZjN3l0RWh3?=
 =?utf-8?B?dUx5K0FPSXJlOVZ3YUduTTVjQUpLN1ZISWl6VHNCTmJhWXc3WWF3VlMvSEFD?=
 =?utf-8?B?L3dSY0RURElzemN0SFEwR25CREw3MnBOTzQ3aHZZUWpXUDlRN0cxTUx5cWlH?=
 =?utf-8?B?dXVSNmYzelNVUGYvd1g0aC8rQ2QxZTdaUFhRNHdDYVgwdVN0NjZPanpER2Jm?=
 =?utf-8?Q?VJJfWhXSzDS9Dc9w=3D?=
X-Exchange-RoutingPolicyChecked: N7lyKAuuIJTF8NwDwjAbanyDxEYV9NzvrDM8YRjkaEsgY8JLuWLgn/ULt29+e84ex4BhIDFHif0W+XevWDqApt91XK8o8l2JPcW8uhsomq70Ue5Nz02/aFvsvo981yAxhxycRCEfcdI/KROFLHOUbJEEHHRwapvF94yLEqm07f3GVVu17V424bYcarneazXW7kcufjRpv2NtjAoWmsof83jOckOrQaloz4UDen/L4oGnIWXnvuRPb/ganVIuiunzIE44RiSsBDV3n20Hm3s2thT4Hjm/+DpxCDVl7ri0tbX1XxmGc2blldMHkQ4gCO4d3H3YEocwKDOKZ2EvPhkpEg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e939179-eb9c-40dc-ca8e-08df5193d1e7
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:19:03.7182 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A2/i/QlhvIl5Q5KseYVr9bw+kUrb0Xa/EeLhtMz4TSY9A2go9CyQipbkXegN4/95EJfbOCebVo8sqvBf+UcHFMtL6K85CGl68zfnYPI4lBY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5117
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
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c | 96 ++++++++++++++++++++++++++++++------
 1 file changed, 82 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index c24b7814c3abb..f3836a04eefd1 100644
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

