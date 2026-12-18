Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026A8606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 14:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VabVJvVf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC4CE113723;
	Fri, 18 Dec 2026 14:06:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A46F8113720
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 14:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602791; x=1829138791;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=fEBTynmiJByjvqQqWZcsgMn7rO4Of60o2mDew/zrmCA=;
 b=VabVJvVfZ+Drj3Yrs8s7I95PDck93+NLxy4Li6nGOPZmEX1oxP9lGQkL
 OGUkt7fR70QQCcVAn02ouMUsaT19phivtTA2Z1i055gP3QAzExItG3nxd
 TL+JsFoz0B66cv8ALQ2cVxBWAh2xos2ENqWoJ4WupGU953eDla0zcBlDL
 wOp7l50evwU1B8xFerJzevupTxFqvKbsfxsqLbOfYeR9XxUBmHBIca+9Q
 rXOhWTeOW8ig0JJlmUOwn2PjH/w35csgQ/YRYY3X8loAQfFh0P2bFuiOt
 /nVjP2dQ48YARZ+ok+Ve5EDgQx66BZmKUKrUMUh43cQM8B7wV0aUSDVK4 w==;
X-CSE-ConnectionGUID: VKjIILJwS7OX4HIoUWoegQ==
X-CSE-MsgGUID: 02m7hxKoTICdTu2AGHV1EA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6682457"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6682457"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:06:31 -0800
X-CSE-ConnectionGUID: EZACSOPpT4qJlae0IskWOg==
X-CSE-MsgGUID: EPBhVZwCQ6Cc6aZ52EeyNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18033533"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:06:30 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:06:29 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 06:06:28 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.64) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:06:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AtkGjQi0GQ0nT/tXLfXH1OsQyRg/71HIDD2VnuwJyY3gqdtFgbsgCWEVpw7+WTo5eoYEQNGrCwrkrBeCtMTM2L6PSXxoUR9xBiGMmzrp0UQt5SeMK1X37xKhqdiEmRGXd/4++4xVJ/3WEJ7ZC9O3b1YxgmUekX5lkterVFAM5h8aFB7/WjZ8RP5uic0KPvVBiMn7T93ob+c2as7oY/eTuOkEbITA2IHTRpOs5CG3Rf8QZHRjoxQ/2lfTUQ549DRMDAacP9myuEVqMy7X3Ct5TPuVN+KS19NUfOfO8jO8Zza44EZECOQIN1/jQRe+DdTBheBWuNpcEujiDmg0vt0MmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fEBTynmiJByjvqQqWZcsgMn7rO4Of60o2mDew/zrmCA=;
 b=T/hj7i+zTi7W6s/VSpYVHp3aDvBKZCcf8+/pykIUw7HTORoBzDnuIVNabN3o2XzXkobw5aq7CxMCUeG0DnuLwo0+p209S3A5Df6CUn0Q3pVfBE2IN+VZxqalA0rLoohbjwj8gsJeSpmaZIwjNEKpaz4+eK+70Z27YPF4O6KnE92a0hm27xkxB1ovuWHjGR8yQBzNEsw1kshFpP9e0C/t/u7ZONfD/wUkHBJJcdtflNUPlGtKFBDM+ntumK301uOZc2nB3gGf1KJIKg1BDpBj0fXuUIBx+uQ1vxyh6/5GV3uj5wDR91r6zPznROEgNkgvA9rjvBjMKrbnDBBBZRaesA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV3PR11MB8531.namprd11.prod.outlook.com (2603:10b6:408:1b6::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:06:26 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:06:26 +0000
Date: Fri, 18 Dec 2026 15:06:22 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 8/9] drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE relay
 action definitions
Message-ID: <20261218140622.3gy5rqrvrlscovua@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-9-lukasz.laguna@intel.com>
 <20261218140323.myj3bclcub4bs6gy@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218140323.myj3bclcub4bs6gy@intel.com>
X-ClientProxiedBy: DU7PR01CA0018.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::12) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV3PR11MB8531:EE_
X-MS-Office365-Filtering-Correlation-Id: 16776c29-6ee6-42b0-8d82-08df5d101abb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|4143699003|11063799006|56012099006|6133799003|18002099003|22082099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4t4T35570eAsepciVgKWAXXzbsoAJPrDDi6VyVzGOCYZUo22vE7DhoUPlCXYbeGIvMdU3s0oHt8vi1+18hB5VcRL9Sz63Y4cr1RP8MxkJb2KuqUOOkzFwbHSgthAOaNFUzR0C1CV44t4rlyL3BPvCdZhdFUYjPCHog4vS8NuUueLr9NfGkQLbC1p7oyOb6XM/rZ1BO13p4ZGPsfRWIdl1RgvS9vNHPZ+ix/K4f7dzndQst+jMYxbW9VWo66yRVjg7lTBmQAIV+rCZ022HXjbZDX4HhzEL0VDG11H/ZvF31pSSPazu9p21lLDrO9OAO9Zwq3qErBK/mZdcY5SGBX5uR8NV8F6kRNBgvXtjkEM7En+uFpiKUuRPZtrU+0dg65BQSb0df5DpZK5E98A74YDPwE5JufJpkeRTRWATxM+jEJSkUJfeQpcEIlukh35ZLz/ZvfRUj2BQZdwttN/Vl0+snxIyVCm6VjOujRc+wk1ZxZSMsOwbwr9Ghe5U2FRPuSL9zU6PSE01KVqejM0JEITeqpV6KW6tnpY7H26eIq2qWi5aehwcGAhbXKV8YKFl2x4ck6a75kxbQqI32/hqhBD0a5ysDhmzg10w6J8n+Zp4o/h/Ee+K3GuNyyBa4GTUtNje0jQdZh73EJhu8BnSB6yIdlj2QVZBg9jKHli1a2kWUQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVV4WmQ5UTRvQzd3YTRHREJSUFNNMU9aa3orcVg3Q1RIZUg0ZUVyYlJUWTFL?=
 =?utf-8?B?N3Q1cnF5TDhqdjdySDQ4VTkyblhQdFRqc0hZdEtSOHdoaENYWExPckdWN1hU?=
 =?utf-8?B?TnpaRUJocW00dThiZWgrZ0d4NkoxNnlaV3ZlN3FsZytXbWpFME5VQlNEdGFP?=
 =?utf-8?B?cUFQamwwRjhhcTJZSmpyZ1NpTUtyV3FZaDQzZHdNVDlxaGJrQTU2ZFNvK0xI?=
 =?utf-8?B?cmE5K1BqNTNqRU03ZmdRVVpmRjVtNlFtNEZFdm5nVWFrTnM5UEFzQkNsMHRE?=
 =?utf-8?B?ZFUvM2FVSDBpcWhTRWc3UHIxMmU2MkN3cEtxMS9lUTZqYmVFdm11N0lsWDc3?=
 =?utf-8?B?cnJkVll4dnZkQU43OHFaQ291RW9Bd3hSUlBRVzJZd2dIaThYeTdSSC90elFq?=
 =?utf-8?B?RFh2VitMR1JPV0lqTjE4cm9FNXVneVNXOGtnbnNra3VVaEE3NEYrZDNyQ2F5?=
 =?utf-8?B?Y1d0cDVDWXZMb3djc25lSXk4YlpCT0RKcnFHaW1mT0pnY0JUa0srT0lBbUlx?=
 =?utf-8?B?akhUMmFVYkMvM2FTSFFZbk5ERDRwMndoMTg1TUpBNGRrWmNlMjdkUkVHdTRo?=
 =?utf-8?B?M1RLWlhVdC9WQ0lFcElmT1hEbTZNQjBURnQwcmR0SE9XRUx3SDN5MGEyRDJ2?=
 =?utf-8?B?MEdvZE8vRnljekFwRk00TjRxb1FoOWhiTjVsSzFocWE3djVWQmgzYlp3Nnpo?=
 =?utf-8?B?K1drczJBVDI3NDZYVWVrMWxEMGx2dmEzZi9NeC8ybElYZkZLZHZsd1NDRmRY?=
 =?utf-8?B?T0J1M0pFNEZ2dDcxbDlxWDE5YUVjYlY0QjRJS0dCR1hJZmhmaURNWTI1VzN2?=
 =?utf-8?B?TkhvTzRVaWdyM0c1UWJkendyMGZpM2RodVMvaXBQNXlEaVRSbFZMczVxVVNK?=
 =?utf-8?B?cVdvUkFsRk45Q1Z6dGg1dWpQaHJZRWRyVmFXS0Z5V2NKcjl1NytHVCtZMnUv?=
 =?utf-8?B?ZEVSZVlvMEdPSVdiS1o1VElMeGtvSG5Zc0tsL3JTL2VTVkhxTlJicFByUG9U?=
 =?utf-8?B?K09mMTdxVGxsNUxMSzNXbDZzS0JqcGJDVHQwcTUzOHdOTDZKUkVJUUJtd3pL?=
 =?utf-8?B?M3F1N2IzaFk4WGFQdUNISkxiREwxT0tHZkUxK0NMaTl3Uk0zMkhrOHRQYkMr?=
 =?utf-8?B?bHFHK2lHZ0FQRU16YWh2YTI2QW1ZWGFiby9YSUs3aE5Ia3VWN1VEaS9SQWtp?=
 =?utf-8?B?RWdnY3FucGtqbjgwVlFuTTYyVmtOcmRFM2Z5UXdhVXlsTXpIUVpPZWh6dndr?=
 =?utf-8?B?T1BNcVlQbnhybnJtcXlTZ083VENjUThTMytWVGxaVDMxenNHTnIvRXFDK01F?=
 =?utf-8?B?Y20ySHdZSUV6N2lRTmxPeXpYeDQzS04zMWlUTnlEbjM0YXJUVEhtYmx6M3Z5?=
 =?utf-8?B?bkhxN0hXVXcxakxNbUtnSXFQZHlHSVl0eEtIYmZxNnJ4TVE1T1dKWDQxRnJ3?=
 =?utf-8?B?Y3BzSmhUQXBuMkh2bGhieEc0bXBaSUsxWWxZRzU5RXFsZ3hhUS9uQ2hQdXRF?=
 =?utf-8?B?K2JOSGRDS2J1SWd5ZDlydlA2bUJzQTl6amZjcFNVSmNWWjZQREVZa2x1TzVv?=
 =?utf-8?B?cTNYN2U0cEg4cHFzQTlSTkt4Qmt5YlZrSWFmY00wbFdhU2lxQ0dHczRyd012?=
 =?utf-8?B?OFFsMjNMUWRqMEVMOXQ1aTN1dVFjQ0QybkN1UDVzeWwvMTZidi9UYlpzOEdm?=
 =?utf-8?B?a1BTUjZDNEJ4TUdQMjZseGhqOEVmNXZLL21aeGkvVjJxZjdqVWRuS3lpeHBw?=
 =?utf-8?B?NkFSaEdSUk96d1FkR3ZXV1dtVVNPbFVEOFhzNTloTnJOK0N6NnlOcWtvYkRr?=
 =?utf-8?B?MmcvMkJ3R1lzTmQ4UlhUNWFXWUxKTGd0ejkwRTZqRjNXVVRnRXI5dWZyZnlk?=
 =?utf-8?B?R2piSlRuN3l4VUo3RW5DaGFEVU12S09aSUZhUEltYnJIK3JhdmxKdXpVUlF5?=
 =?utf-8?B?amRpTE10UTh6WGxrL0lSZmo1RThQQzAvUXkwazg4b2hJWDJWOENkOElNR2My?=
 =?utf-8?B?VXRTSVpNdWx3Y0lodi80bGxIUW5keENTODlQdnhmMVBWaHRESFdYdU40bXZV?=
 =?utf-8?B?Z2JYL0FvdWQrSXFWdXc1WFBUT1JhZ0FMZTJMN0VRMWQzektmSlpWMGFTckc0?=
 =?utf-8?B?RjJaeUNLMExCY2pTMFRSOEJHLzRsS1NRdllGb0tValJJM0hxRm1XaTAwNUgv?=
 =?utf-8?B?RVZTMmRyMFJrYjMzSTE0S1l0NlU1ZGY2ZVlyS0t2TmFyZ0FINDhsa0xmdVBD?=
 =?utf-8?B?dlJPR1lUK0sxRHp4dmMwRy9VOXVxdWlET1BnVEs5aW9MQjhwK3pjNGlqQmdQ?=
 =?utf-8?B?emJuSit2MUNWSENIY0FMc2dhNG5PYjZ2WGpZR2lJRUhTcHRvV25MQ0FpeFFr?=
 =?utf-8?Q?4Xgcq4UX5fiCqrU4=3D?=
X-Exchange-RoutingPolicyChecked: Fq/sK865meDf+M7wSOE+jzSvyb1e6ulO0k5S/7BswtWXZg44uRaYdlK8fGft0Li3HqhJMb7PKGi0wM6xBjIuebq9gcpY0KWhMipgTfLeC0vcRkrnSbh38qNdxRN4wKUVJHXVRMk2ETvKr1VNptvOR2PfTDB7Jlycka0M0Od6LghHXthMlrJmCwawiu3X372zzT0q+bqilrRrEAY6TWWPo7zCCg9CKpI37841lDd/JJvjdpAigmAlFRdw9y2JlNXWzA7r+MUg+R4hhfg7hCflVaaHECnhjiP+mbwIlvEsopd0mDaoJtgv41h2p7x8UNV+Ii6X1LUcHEVHgX7szGE0RQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 16776c29-6ee6-42b0-8d82-08df5d101abb
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:06:26.1034 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cDDKoU8Hu3fMsZWP6QEcoHbLwsWBfoH+6Da/qVzgdKMkblHT6UfbhMPrYAxq3bGvsO0LMETxDRMX7LwYBblbSOn9C7Pew5ewBntZ6XJndHw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8531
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Piotr Piórkowski <piotr.piorkowski@intel.com> wrote on pią [2026-gru-18 15:03:23 +0100]:
> Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:11 +0100]:
> > Add the VF2PF_PAGE_OFFLINE_DONE relay event, available from VF/PF ABI
> > version 1.1, which allows the VF to notify the PF about the final status
> > of the page retirement, either when a pending retirement completes or
> > when retirement of a page obtained at initialization fails.
> > 
> > Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> > ---
> > v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
> > ---
> >  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 47 ++++++++++++++++++-
> >  1 file changed, 46 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> > index fad1c652b475..d3a9026896c4 100644
> > --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> > +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> > @@ -39,6 +39,7 @@
> >   *
> >   *  * `VF2PF_QUERY_BAD_PAGES`_
> >   *  * `PF2VF_OFFLINE_PAGE`_
> > + *  * `VF2PF_PAGE_OFFLINE_DONE`_
> >   */
> >  
> >  /**
> > @@ -310,11 +311,55 @@
> >  #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
> >  #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
> >  
> > +/**
> > + * DOC: VF2PF_PAGE_OFFLINE_DONE
> > + *
> > + * This `Relay Message`_ is used by the VF to notify the PF about the final
> > + * @STATUS of the page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
> > + *
> > + * The VF driver shall send this message:
> > + *
> > + *   - when retirement of a pending page is retried later and finalizes to
> > + *     either `GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED`_ or
> > + *     `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_,
> > + *   - during VF driver initialization, only when retirement of the page
> > + *     obtained with `VF2PF_QUERY_BAD_PAGES`_ fails.
> > + *
> > + * The VF driver shall use @VF_PFN field to identify the page, using the same
> > + * value as was used in the `PF2VF_OFFLINE_PAGE`_ or returned by the
> > + * `VF2PF_QUERY_BAD_PAGES`_, and shall send this message using the same GuC
> > + * that relayed the original message. The @VF_PFN is always in 4K page units.
> > + * The PF driver shall drop the message if the page is not known to it.
> > + *
> > + * This message definition is supported from ABI version 1.1.
> > + *
> > + *  +---+-------+--------------------------------------------------------------+
> > + *  |   | Bits  | Description                                                  |
> > + *  +===+=======+==============================================================+
> > + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   | 27:16 | DATA0 = **STATUS** - final page retirement status            |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE`         |
> > + *  |   |       | = 0x0202                                                     |
> > + *  +---+-------+--------------------------------------------------------------+
> > + *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the bad page (0-based offset     |
> > + *  |   |       | within the LMEM range assigned to the VF)                    |
> > + *  +---+-------+--------------------------------------------------------------+
> > + */
> > +#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0202u
> > +
> > +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN		2u
> > +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS	GUC_HXG_EVENT_MSG_0_DATA0
> > +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn
> > +
> >  /**
> >   * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
> >   *
> >   * The page retirement status, as reported by the VF driver in
> > - * `PF2VF_OFFLINE_PAGE`_:
> > + * `PF2VF_OFFLINE_PAGE`_ and `VF2PF_PAGE_OFFLINE_DONE`_:
> >   *
> >   *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
> >   *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
> 
> 
> Before sending GUC_HXG_TYPE_EVENT over the relay, we need a small fix in
> relay_process_incoming_action() in xe_guc_relay.c. Currently, when
> relay_action_handler() returns ret < 0, it unconditionally sends back a
> GUC_HXG_TYPE_RESPONSE_FAILURE message — even if type == GUC_HXG_TYPE_EVENT
> (which per HXG spec must never get a response).
> 
> For example:
>  - VF sends VF2PF_PAGE_OFFLINE_DONE (EVENT, rid = 5). Because it is an EVENT,
>    relay_send_to() does not add it to relay->pending_relays and frees txn
>    immediately.
>  - PF fails to handle the event (e.g. returns -EOPNOTSUPP or -EPROTO) and
>    relay_process_incoming_action() sends RESPONSE_FAILURE (rid = 5) back to VF.
>  - VF receives RESPONSE_FAILURE (rid = 5), looks it up in pending_relays, fails
>    with -ESRCH in relay_handle_reply(), and process_g2h_msg() calls CT_DEAD()
>    on the VF.
> 
> Skipping prepare_error_reply() / relay_send_transaction() when
> type == GUC_HXG_TYPE_EVENT (in a preparatory patch) will prevent this.

Actually, it doesn't block the ABI description, so for this patch:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


> 
> 
> Thanks,
> Piotr
> 
> > -- 
> > 2.43.0
> > 
> 
> -- 

-- 
