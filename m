Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F7C606A6A1
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 18:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BmllcDGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B52910E3A2;
	Mon, 21 Dec 2026 18:33:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2722D10E3A2
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 18:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797877992; x=1829413992;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=NNHndTaGhnqd5iY9qnUJ9DEerLzVgyMllWnQb3+/v5g=;
 b=BmllcDGyQEK17NRha1BvMFZ11fPSWSA1NFarevzPUZPBjwaxZatazdLq
 bHv4qxL2Jh9TKMplzVzc5+B/W7W4aWzmjwctjYOYCvwYEf/Kl72oxwv9b
 ea/Wb3TfpFXDoVhbNuvCSph4K9CgvPKOTl65OocqN1wr1H4iU/IT6JzGd
 dJQ7UlPtH55beeYpP9tuD2sghseQ2HVN60Fr6BNeu+YZ5U0ZZJpGANu1S
 tEaz+umdvkr/1Wxoxs4cim2oeM+n6D5AX+pXvychIzlQXWbxCKmqCMQH8
 JujIiEVTp/+IdIda85Af7xPcYahwJnmdlNd04CI+OCVs9/wmyFWA3sj7n g==;
X-CSE-ConnectionGUID: a0vDRn05R5aQtM8y7jC1Cg==
X-CSE-MsgGUID: EFgeCNIoSUCwFULvfutWRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1730654"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1730654"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 10:33:12 -0800
X-CSE-ConnectionGUID: OkJan3ujQC+RwdpbUqw2lQ==
X-CSE-MsgGUID: mMbFquTuQTuATR5vzPdpkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19533521"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 10:33:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 10:33:11 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 10:33:11 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 10:33:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OS/aCQVtshA7+SWQ+i/XIvKsf4jVct2ymq7ZEDt34kgqupAvwsu7hIJvG5w1fIL0Q3NBqq2cdego7FZkz2YWpzHuZmUsaFXz6zwInhR8dxn9cZBuRS1+SY0JCEqI+8ygpUfs0X9RmkzRYMNjL51XB1Jr9LNR15JmP1oTHF91+Dc8ftJ0bTDxuxaUrR958aSiYM+/8zqy2buVQTmCBkqH+ZbnmtI1wbIlL018l8jt+JYeWiOQd6rqleeJsv4MHQMHJgvs7B/Y1EUq5Rf5SRbmmtNA9iNZcAkPZ0pCLVTOp3DJ1QVQAgYA7sI/tOHGmw1V5ysjTe/BzbRRfQxIjBw9dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qnp/rQIuBvPYtBtG0GNeE6J62zOO+SsqdkQTlwddNtw=;
 b=qJJDfY9Ai7FOjQBnkGrQVVHEXw0Shv97soR0SMmrO5xtHlzZwsn0/bnO2bqSFQ7yko1dzQ343glaSuhpQyYlGVm2cNJL9nfFqSIAZYe95yVcJWVIGwRs/alhIg9C2SIlbsF0uqR+82NMtQLvtmspqc6reru7MPrEuI4OJ+0qGy8vld2rF1niJra3n6bb0XfisD/OUt4nHkJzi1vS83jzCyW8hYK42UFJRG1kprlCnz/JioIWukDlu/73CHngZ43jgNgSOpAf+ZgYqIm3NWOLpCHdbHm3JPSn4yR/cwllagreTd4keF15MCDfrhg6fKe1YjBR6rHkhHYxGpUzjDY7Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by IA3PR11MB8937.namprd11.prod.outlook.com (2603:10b6:208:57c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:33:08 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 18:33:08 +0000
Date: Mon, 21 Dec 2026 10:33:05 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <sujaritha.sundaresan@intel.com>
Subject: Re: [PATCH v2 2/4] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
Message-ID: <aylw4S2XMmHFkrZT@soc-5CG1426VCC.clients.intel.com>
References: <cover.1797839857.git.harish.chegondi@intel.com>
 <9f14ede855f5b8c4266df777d8b3b7a4490473d6.1797839857.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <9f14ede855f5b8c4266df777d8b3b7a4490473d6.1797839857.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR03CA0112.namprd03.prod.outlook.com
 (2603:10b6:303:b7::27) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|IA3PR11MB8937:EE_
X-MS-Office365-Filtering-Correlation-Id: 57f8f5e7-a42f-4be8-60a5-08df5f90dbc2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|22082099003|18002099003|10067099003|260925022911599003|261009220027099003|261009221727099003|261009223027099003|261009221227099003|261009223327099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|11063799006|4143699003|56012099006|260925021911599003|260925021311599003;
X-Microsoft-Antispam-Message-Info: gfihlmXIUE76cZ6pXJEAKDMrrisSS9u8cDXD51ob3DCxV/4mQi0gpp2ZFRUZFSXwudopv6/I9mC7uQSwea+3O9AIQJ8GzZPPefttq+63MkhMJvLpDTupA0jtr2iBCz6PL1ZguMrD88G3ASck/ZAqpTAWEOeWKd0g+iOHfttHbCxb6r8/d5x7My1diXUMW59DTctTpVGE5v/Vq13OYbQert6agBopDCRLHnbKBEY2aCrhir1/c0fZ3cN9VgeqTULWwhTS7axICpp9dshEMVyvSjUFFh9rVJWjOBPCDRnhjXvaRFDh6ak4CDMC+yCtdA5NCejq7vy++0QoTGQXag8kN2k4KSeuEk6QBeYMFvyxglXsiz8+PigLdyga4DI898IhqUdOCsFLMMdQgyBv/lKbtQJyyBrcAsXQz/SoG90KxRj7HcpWoHlDJWuuUXBanEqUwa26hHx8Uy53cbUnbAT+3mM757C+6cYNLPvTNdwQjSNR7eG3p3aQc9JhplNf98Rjb00NoE6eJxP0wE1OYeLRk62zZ63G5wdS5BJXJSHz2X9WIwmF03zX+w7FqufZSjaAj4vT3G2D3TM7pN7K844m16ui8vUJyhd43BsPW10DDwc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(260925022911599003)(261009220027099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009223327099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(11063799006)(4143699003)(56012099006)(260925021911599003)(260925021311599003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RDVUaklJTjIxY25xcDlTWXI3VU5ZVkpQd3UybXBrbE1SY0VMd2ZUQjR4Y0ow?=
 =?utf-8?B?RjEybWZMaUN0RXlxUzBLSExPbGdRRTJoUHJSUUU2WC93Ly9Nck5pbko5Rk9w?=
 =?utf-8?B?Q28ybS9rbTR3OTVPRjBvMkVyNDgrdjdBY2h1V25nNzZqWjZmNXUwbHlBQ2Vh?=
 =?utf-8?B?SjBVdlpqMnpheG9EWWdNNXJGVkZCM0UxTXEyZTRwYWZybUZmMTNtSWNkUkF0?=
 =?utf-8?B?OStYdEN6SjlVZG15Q1JHSEQyRWV1N3JtVjdmK1l6eDZWZ0N5NjFrUlE3ajc0?=
 =?utf-8?B?SDZDTmxWcjEwaC9JY2lzOXU3eDQ2N3dPbWd4UVhSbld0amxZendBdW1rdml2?=
 =?utf-8?B?dGdvei95SThoZndOYXhQWUJWN0hjSWhHS1N0eDRxVEZWUDBXaXBlWHlUWHo1?=
 =?utf-8?B?R2VhVmdWODdDcVhIdUJJL2YwekJ1cFV6Ym1ZWi92SkpvVjVEUGw3bytvM0k0?=
 =?utf-8?B?V01OYXVWVWp0R0U2aWJHNkM4M3gyOXkrRjE2dVpSeVlPWnJBd0dWZVRxV2Zh?=
 =?utf-8?B?OS80dGcxNkJMVWc0bzYxSkl2cjJEOG9HdXdzUC82U2tmVVFnZ1RIREd2ckI1?=
 =?utf-8?B?Tm1sbEtndVVFZWZjc3hxSlYxcjZKU2tFTFZtUHVySUxTM3VjZlcxZWVFcFFM?=
 =?utf-8?B?NGVyeWRkbGZ1SmZXTWNTRnNHT2RaZ2I3Sm0vUGdHcVpmanZPZEJrVG1WTlFZ?=
 =?utf-8?B?VFNZcFJQK1U5Rk95cHFML2dXSUtNMmVDaGVSTFJ1TVhaVHMyN252MEQxYmFU?=
 =?utf-8?B?Vmt4TUZEZ3F2WGJ4RUhLQmtKTW5nR1Ivc3RNMy9Gc1BKT0J5dE1jak5HRktL?=
 =?utf-8?B?L201UnJSTjE4L3IyNEVVbGMyTmQvUFpUK0htdllSZjByTjJHcDlLSTBRZU5D?=
 =?utf-8?B?eitnTUt2dXNmU2RxRmpNZVpMTytTczJGSW4yZ1BZa1c4djBmdzFYbjdTQ1U3?=
 =?utf-8?B?SWhKamRabUtma2VRZklxbm0ydlY4WGx5L0NRd0tUSFZESlFwbDlIWlVyT3pF?=
 =?utf-8?B?UlRCS1FyZHVZUmN5dnUzQzhZRzhWM1N1RE52MmVlSlY1QkplYTRjdk5NZWdM?=
 =?utf-8?B?bkZFUjJSWG56ZlR1bXVvVjVFMkN6NnlsZnp5MzJocWFXWWw4aUJ6cDlVRE51?=
 =?utf-8?B?dzRmaGM2ZXJmN01rYXV0WFY2TlhIdWIybUNld015ZjZ1MkNrTGNmbUlta0FZ?=
 =?utf-8?B?TGJwSkJGYy9xTm0xZHhuOFZQZ3BPYVUvYXptUFVqNTVDRkFuVkJBOG83VlJr?=
 =?utf-8?B?aFpJdHUzb3ArejBZTjhGTlNrYVdIaXpqSDZGSklqaXgxUng0a0ppeWlZOWxQ?=
 =?utf-8?B?Kzd3SDA5M0lDQUVKejJrQkhreHJoelhDR1dJQ0djTzNCeXVtZ0EvaVNXYlFz?=
 =?utf-8?B?NjBGU2hlNjc1WG9NcUhSVUtUY01Zb1REU3dmSWh1eDU2bVZDa3BuQTJYWi9Q?=
 =?utf-8?B?bEFWb0FVVzdESmtlN3NtbURHL012dklTeXNXdnhucW9sUjcwL3BtZ2J6ZUgw?=
 =?utf-8?B?aFVJcGpZNzcxenkrUnZmejFhR29RUmc1UnhwTnF5eW9hcW90NUdXTEFOOEZm?=
 =?utf-8?B?OUhEUGU4RUdNWGpPYmE3M1gwaUg1TWNMY3orQjRKaWh0d2duUHc1UGU4M0V5?=
 =?utf-8?B?cFZVTG1hY2psUUlqTGkwazdGMkdiZWhqeWxhbXp2QXZQYkxsN0ZLR3hZVEJr?=
 =?utf-8?B?clM0NzkzdXQ2L1FNYUJaaWlkZHZJeUFJVFZ4R3dPbm5wSlN3dXFTSjNMOVRj?=
 =?utf-8?B?M0xtQXhZWG5mb3l4QWh3eFJrcXZzUjB3dG1JTkkxNkNUeDZlR01tN0Q4aXI4?=
 =?utf-8?B?SHdkRHNRMHd0MGpuRUNrR1VMQ1ZKRmY5SjRXb1VPWXQ1Mml6T1NKb3NaWEx5?=
 =?utf-8?B?eGluSldGNFBSb05qTVhSVjRkTGhUWFlxSTlZOS92TFh5OHRudllsMDhYaEZn?=
 =?utf-8?B?dXF4eGtVK01GbDdIbkZMeGo4WU1iTXRaVWx5Vkd2OXNIR2xyMXA2cXBPQ0My?=
 =?utf-8?B?VFlpTk9sYlpXV21pbWxKOTJzS0NYR2tYV0ZWckVabUZhd0FwMk84QTVPOU81?=
 =?utf-8?B?M0tENmFTTE8rcmI1NzdVZHZYdkRXc0wzMHZGTk1Wb3Nxa1dFR1F0ODltOUhU?=
 =?utf-8?B?aWxQem1DQzNTMkgwRndEOSs1dmN4U3B2SFNNZlBpU2pkK1FKMkh0aUlJR0NQ?=
 =?utf-8?B?MXU1Ull2andydzVMVXJReWR5a2dWQmtIL0grZEdEY0VCZUM2QzRsdUgweU02?=
 =?utf-8?B?NXhNQTFOVzBuN2wweE9SZ1lPczIyMlVxV2txZzVzWHpmcWR3ek83TTVNWHBX?=
 =?utf-8?B?MGErWEVKY0RxaExnQU11cElJcmFiMSt3UDA3WUFLMzd5TmhNcmI1M3Q2aHE1?=
 =?utf-8?Q?nqm/uF9HcxWRxQNZIGRJz+aHuDScFTdqF1pJz?=
X-Exchange-RoutingPolicyChecked: CWEjUwbH92lgUL5iAZpOXUiit5RbnlFSSFZXNtQMEyrSKjzfwUhDsM/y2bs+zF7Cqevsuqdl0bZAeh4GcAh0heiJstRgeJsQdvFE8Gy6VPRF01Z5Mk3EAdO3HMcGtbzU2H43lvAhyugilrHQiQeTQfIO84v7KsJGocQprMOaDnlh8Ed5PgwZG16tbdtMv7gZm1AdybJbQ836FpjPzhu5JSPNu9444BrYakmfXHdmwIUHSGxXi0gIZ+tf5GjkYDbnNV56AalOK9RHNHcfk+skFeImMCt5rA8h66ZCj8AF+/CMzKLGNwXCxLH+0ssMACrSEnoAls+OhmsLVos3JVRt1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57f8f5e7-a42f-4be8-60a5-08df5f90dbc2
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:33:07.9387 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cuACugEr/YjiBQM7DIbpgl3WkJ2OKUS6MPkmK4EiZXG3vRh5TjqmwvcUTgQ85qzRtP5ex4zx+05RPmjE80QXyFqs7jLdq5BwtldlQYIwkIM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8937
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:19:36AM -0800, Harish Chegondi wrote:
>Do not clear the EU stall data buffer base address when disabling
>EU stall sampling. There can be memory writes to the EU stall buffer
>in progress when EU stall is disabled. Clearing the buffer address in
>the register can cause any in progress memory writes to error.
>
>Instead clear the buffer address and size during close(). This would
>require forcewake and PM runtime to be released after the base address
>is cleared in close(). Similarly, acquire the forcewake and PM runtime
>in open() instead of when enabling EU stall sampling.
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and disable EU stall sampling")
>---
>v2: Address review feedback from Umesh and issues reported by Sashiko bot:
>    https://sashiko.dev/#/patchset/cover.1797621892.git.harish.chegondi@intel.com?part=2

Rev history should briefly list what changed, something like this:

v2:
- Return void from xe_eu_stall_stream_cleanup() (Umesh)
- Add Fixes tag (Sashiko)
- Remove duplicate forcewake and runtime put (Sashiko)

rest of it LGTM, 

Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Thanks,
Umesh

>
> drivers/gpu/drm/xe/xe_eu_stall.c | 47 +++++++++++++++++++++-----------
> 1 file changed, 31 insertions(+), 16 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>index c918fe3851c4..b687d0168e96 100644
>--- a/drivers/gpu/drm/xe/xe_eu_stall.c
>+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>@@ -694,15 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> 	u16 group, instance;
> 	int xecore, ret = 0;
>
>-	/* Take runtime pm ref and forcewake to disable RC6 */
>-	xe_pm_runtime_get(gt_to_xe(gt));
>-	stream->fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
>-	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
>-		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
>-		xe_pm_runtime_put(gt_to_xe(gt));
>-		return -ETIMEDOUT;
>-	}
>-
> 	if (XE_GT_WA(gt, 14027054324)) {
> 		/* Request the firmware to apply the workaround and wait for an ACK */
> 		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
>@@ -710,8 +701,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> 				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
> 		if (ret) {
> 			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
>-			xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>-			xe_pm_runtime_put(gt_to_xe(gt));
> 			return ret;
> 		}
> 	}
>@@ -812,7 +801,22 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 		vaddr_offset = xecore * stream->per_xecore_buf_size;
> 		xecore_buf->vaddr = stream->bo->vmap.vaddr + vaddr_offset;
> 	}
>+
>+	/* Take runtime pm ref and forcewake to disable RC6 */
>+	xe_pm_runtime_get(gt_to_xe(gt));
>+	stream->fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
>+	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
>+		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
>+		ret = -ETIMEDOUT;
>+		goto err_fw;
>+	}
> 	return 0;
>+err_fw:
>+	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>+	xe_pm_runtime_put(gt_to_xe(gt));
>+	xe_eu_stall_data_buf_destroy(stream);
>+
>+	return ret;
> }
>
> static __poll_t xe_eu_stall_stream_poll_locked(struct xe_eu_stall_data_stream *stream,
>@@ -871,7 +875,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>
> 	stream->enabled = false;
>
>-	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>+	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
>
> 	cancel_delayed_work_sync(&stream->buf_poll_work);
>
>@@ -887,10 +891,21 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
> 	}
>
>+	return ret;
>+}
>+
>+static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
>+{
>+	struct xe_gt *gt = stream->gt;
>+
>+	xe_eu_stall_disable_locked(stream);
>+	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>+
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> 	xe_pm_runtime_put(gt_to_xe(gt));
>
>-	return ret;
>+	xe_eu_stall_data_buf_destroy(stream);
>+	xe_eu_stall_stream_free(stream);
> }
>
> static long xe_eu_stall_stream_ioctl_locked(struct xe_eu_stall_data_stream *stream,
>@@ -925,9 +940,7 @@ static int xe_eu_stall_stream_close(struct inode *inode, struct file *file)
> 	struct xe_gt *gt = stream->gt;
>
> 	mutex_lock(&gt->eu_stall->stream_lock);
>-	xe_eu_stall_disable_locked(stream);
>-	xe_eu_stall_data_buf_destroy(stream);
>-	xe_eu_stall_stream_free(stream);
>+	xe_eu_stall_stream_cleanup(stream);
> 	mutex_unlock(&gt->eu_stall->stream_lock);
>
> 	drm_dev_put(&gt->tile->xe->drm);
>@@ -988,6 +1001,8 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
> 	return stream_fd;
>
> err_destroy:
>+	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>+	xe_pm_runtime_put(gt_to_xe(gt));
> 	xe_eu_stall_data_buf_destroy(stream);
> err_free:
> 	xe_eu_stall_stream_free(stream);
>-- 
>2.43.0
>
