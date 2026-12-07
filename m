Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A45F606A32D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ItSUNjvp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3275910EAEA;
	Mon,  7 Dec 2026 22:17:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1170410EAEA
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796681840; x=1828217840;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=c+EZpsJNwoAGZdp66s97IYNiIkqnUdxrXYySNoinq9s=;
 b=ItSUNjvp8+TlHGfuRMG5dl7RCsQr9ZmWJMrpoZSwkZn8RYYvpdazZmqq
 PLX+nSFbpOFd/W8IvKX8M0LuV+7obdX9QEn2YkuKo5iPZ5Ae/Iz6upcot
 XVI5gn698gnCt90+Cp3ksnaJ2+mRlIAo7EmcaGzUel46xFv3TAxPu7gIT
 yo/kOlS7zuJi6NYhTvZ1oDebK0Wv+KhPJ1NSgfISgkQOa10xdRmb8Q+ul
 I+KWW61J6/qawzBQSmro4E9Da9Ih2qf2BO4zLunoA5ozVcnDdQ5SJQSei
 uV17gK4VS71+apw4GEwHQqkTxL8pV95d5RvGRReC640vLlvyso9qubbSV Q==;
X-CSE-ConnectionGUID: azc1IMbLTIu4oB+lo9dzyQ==
X-CSE-MsgGUID: w+uRQQ18SVK8hYRvB8RYPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5630304"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5630304"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:17:17 -0800
X-CSE-ConnectionGUID: CyoYIJi3R/u5phDRZMUNPQ==
X-CSE-MsgGUID: 2SN8ZWN7QounFHgUwizHYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14950480"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:17:17 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:17:16 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:17:16 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:17:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LxjnrGd6gg0J2UEOaW2VUgalY7XA15IP4XR77V6h3Y9OIWrZXVXQdc8Swd+qdo4AT1HqgbLSWxCNuzGFyJrWjSCl+3zTi96sh26HJAw9RKmX+Sl+tM5KcH5ZygCpG9ahLtGOEh9aquIYW1am7M26tnuJsPauhf3ER/xOKkEivA7Li8HoCTggLVH74f0RhdKm24pZae6dPrdA1CKnxY3HIEBlWyapTSvzfv6exB6TV7iWOOLKmNeCGN4KdemPinD3UzEAEWcWH+5UcPHdkkT2Fb8n7rNAkPRaxsAPGGBdBuRqLDpS1vjUsZYVc9CvoqLHua2+dk+fpfLNf498yuiUPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c+EZpsJNwoAGZdp66s97IYNiIkqnUdxrXYySNoinq9s=;
 b=Ckyu9c5G28FgZHcjfiOwPlEndLIonXLqyxNRe5Utw+GfRFpDwh+lazbdVA/0sYeAmTiHGuLXeBs1lflxaMi41KGYgbU/NSwctW+hFp1EQ7b56anZYdti6SYOymtT4gDmBQTHNB1TskKES4Z/h7zZ2/HkJcGM2yvK+3Lkpl06M7fKHS6Z5l2GP/UndayM/WkCpvBL77Nd8D98iSkXd4+AIgqengzs2ea5EcOjdmxAC+TvxFTQq458957fzsovykeN7N4tSx5NwSvKAtsjPtG+24RuESMQiqTkHPGDiSy7BF7VwD3qd8YjEW7819pUA4mT3MptPkwRogPLePSgj0rtdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by BL3PR11MB6410.namprd11.prod.outlook.com (2603:10b6:208:3b9::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:17:10 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:17:07 +0000
Message-ID: <168abd21-4e62-4d7f-bc39-e53e0d25402c@intel.com>
Date: Mon, 7 Dec 2026 23:17:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 4/6] drm/xe/pf: Track bad pages in VF LMEM
To: Tejas Upadhyay <tejas.upadhyay@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <himal.prasad.ghimiray@intel.com>, <matthew.brost@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-12-tejas.upadhyay@intel.com>
Content-Language: en-US
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
In-Reply-To: <20261206102648.274371-12-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI5PEPF0000090B.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::929) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|BL3PR11MB6410:EE_
X-MS-Office365-Filtering-Correlation-Id: e10e5c4b-c75a-4db4-8091-08df54afd49b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261022105027099003|261028144727099003|261022113327099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|10067099003|261102123227099003|261009223027099003|261009221227099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: BwpG+/g9i61mmWrwoAQsXy2i3fad2HWWAY049oadm/7rr/n+t9Dqyrl4x9qB1crlafqRo+LQgvMk/oEy/evzpDupyg+N2DSCsMv0PEk4w8O6UQsWZB8MQwMEfNMF6apN7LBk+hmVbfh+TrsUSKc/kIRmEm5Ls1EBSEeJX5sLpKpvnPP9laMnv0AGgPs10WnmDzpaBscbUydHEutrZg10qq2bmG5XwXeEGuDldOUA8pMUAb9eg7gvvTKcm1BGDRf1jntJBpLEEtQlcPYpS/zjqI8Vnas0EsmowU+p4mBDa+HF/6WnuZWITEOUk5p+WqGN+d0FR+9HFBO4cvgH3KOS/K96k09xxJC0+EFgV5yX0c6/uX6ffBVwNzbeEV/k2kAvbIEPmqS5plL8NrvJQbbrSeOwbr8lt2drSWHFaD1xA/v/xfjLArWC2soYj742vVI0NCtMGkcASE+C606Gfg96D6SFuB2Q9aAm4/jB4h4c9qZIy3Kx6RwEOWver201vTHZx/XNwZ+wFHaOwqI47Uqnbq8gVm4M/yYHLsjPQjUcdYRF2+ZkTogQp1Eu8WbBSon9tqhNWgM6LMTrx554N8I+iDWUg8sevPifDLkSTlk03TkgvPMmLLgtLr9rGU2rjeoJCRlFJ+eP5DRD9wdtn93dVANQBedAxzDB5hlvyKKzV/0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(261028144727099003)(261022113327099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TmFtRUhUL2tYWGRnOW1VQVhyL3hXUDdwVzZQU2lKdmxGQlZOMHIxSHRUbEU4?=
 =?utf-8?B?YmRQTmpzd3Y3Vm9lUUkwdllXdVJRMldMb2QzTG1wWnJUNDVWL0xWQ3VLeXZT?=
 =?utf-8?B?eTY4WnVncnVyQVVLODdkMWtGdXFkMVJ3eXlYbW5FQjltTGhvdHkvYlFNclBs?=
 =?utf-8?B?TUpRRzNOOUgzYmxsTHJ0dlVkcHV2aWZXRlVqZWI5RDRWUlJ5YnZCRVhvaW9Q?=
 =?utf-8?B?RG11MnpmL2QzT1k2QzhtQkhmbTIxV0x4TkY3eDBHVStqS3cwZ0ZNTHQ5TGlq?=
 =?utf-8?B?TUlQZGRCaHRlOGNhNk1ENTFiWSszLzR3NjBVakgyYnFkWTdQMEExUVQvSWZa?=
 =?utf-8?B?OHZEMWU0ZjJlVHBtcnZGcnI2eVgrSkhBdkZwSlVSNndIdHpFcjAyQjU3ZHd3?=
 =?utf-8?B?SmRtaHh4NTIrUEFmNlNmbndBWlE2cVVOVXJ1azRUbzJZTG1CS1RzT1dXbjYv?=
 =?utf-8?B?U0txb2N1VTNMM3NUc0E4dFd6QzRDeHpXQm9tUTU0Y1lWMkNQdGxsTktLRzM0?=
 =?utf-8?B?MHpXQ2sxc3IvcGpMYkdBRVJZb1dJRmVhN2hZVCtEL1BFcmNzTlhzYno2OVFE?=
 =?utf-8?B?QzhHWnhDdDZvS0FnUTNvcEJVV3VxOUNXTHZlZFIxWnNsM0ltRFVCQkhQTzJH?=
 =?utf-8?B?SVNIZ0srbVgzM1hLYzRuYjNBdjgrN2lVVnUzbGtBL3FmU015VFF6ZHB1NVBR?=
 =?utf-8?B?K0dDSVN6Ly9jVGhqZXpMZWEzVlB2MFV1Wk9ENUUvUlpXSG9rTk1XS2ExemtB?=
 =?utf-8?B?N29mSXNxUm40a3hVSmpTNWF4K3VDM1RPZkI1QnE0TWo3ek9kbjdPeVNGc0E2?=
 =?utf-8?B?M0t6NzhEd0VlNm14d282RGZlQWdzaUVNUmw0TWxuY3FtWU5wS3h1WUlVUXRZ?=
 =?utf-8?B?cnliQ2xQdDZha2E5ZjZmSzltS2FOd1VjSWpzLzNxbmZqaWNhaGtqa2xjU2JV?=
 =?utf-8?B?dThMMjZxTm1Sd0JMUWlLd1Zka05HQkNwVCtGcTlqazFPRzZob0ZqdFhzZDVh?=
 =?utf-8?B?S3VTNFdGcHNjYjBIUjdUZGl1VkpFaktrcnJYL1dZM0tNTm8zUlhLZGtzYnlZ?=
 =?utf-8?B?MW1mQkFaTE9FNTRPbldSUVBtM0IzNEVndWk0aVJGSnpab3ZPNVNYVW9EMFZk?=
 =?utf-8?B?a00vZ0YzOE5ML1p3anpNQVdEQ3I1ZUNHNlkyRGEvU3pvYjdmc1pzYlg1Q3VG?=
 =?utf-8?B?ZlByV3hMZURlS05vL296MHNmckw2ejVVS0dyUmZ3YlFjN2ZMenhScEVjQ09F?=
 =?utf-8?B?S3JtSllVd2p5YVdBVFlWQ3BoWTBCbWhxVlZOaWUrN2w4cXZOZW1scTRNdHVT?=
 =?utf-8?B?c1V6NE5tU2VJL0ZhcGtnVDBPckpyUXp1cTF3TDZIWDd4dEJsbmR6eXQxS0JE?=
 =?utf-8?B?QmFTeklyTWlFdFhweW5Vb3luaEtLQjJSZlUwbDdDZG4ydlBnRlV0dHZEMFcr?=
 =?utf-8?B?OVo5QlZQWm9ieU5yZ1JlR3FEdWZhUnNxVVVuUU1FNnV4Y2lhR2lqSUNYY0tl?=
 =?utf-8?B?d0pUUERBUS8yYXRPems4VVZQbDBlc0NSVzAwaFV3VElacFNMcUh1Y2J2S210?=
 =?utf-8?B?VGtrQjFLV2tJb21vMkh5MG5ZVHQzMWtKbnY5ZGl2Y0hXSjhuNzhxNDIwSVo5?=
 =?utf-8?B?U25YRnpVdGFVRVpxNzdoM3BUcjhYRGF3SzYreUFJOGhYL2lZcWhWeGQxSThB?=
 =?utf-8?B?Z29RbU11Y1ZVYW1JdEZ5NjIwdWtFZWQ5Zm1ZNXRTa3V1dC9KUUJReXdkbE9s?=
 =?utf-8?B?NEE2ZE1relFvQ1diQjR4Q0FsMkdaTlQzOGFmS1VFUG1WYXFWS2xqeHdIUDlN?=
 =?utf-8?B?VlR2ZFhVak9qQ0ZJZnIrZmxzK1dIcTl2bnhpRFpSM3JBdFcyekpNZm9reE95?=
 =?utf-8?B?RmlhRXBjT3g1eTRoL24vL3ZWb2s1b0tqVndiN2pEaEFnTTdlcmtRVGF2SWRj?=
 =?utf-8?B?MExDUEI4L3BwKzZHaFlydDhKbmd6TlM2RktsNEFBRXVhdHA1YXBNUkE4bzRW?=
 =?utf-8?B?aU1GM0NtUjFDTXVFalJnZGxCL1BHTFcrcDNCTXdUSTM5MnBQOTFYa2c4bDZy?=
 =?utf-8?B?YU9zMGdvWjJXVTZxUWZYTXFIV08wUlhPNnlnWlQwQkJabjkwakREL3FObEFF?=
 =?utf-8?B?VEEyMC9YYmRicEZ4d0FhNU13aTVNMmlTSUVuZm5BQnJaV3ZoZG5iRU0zVEt1?=
 =?utf-8?B?amFjQWJwUzRITGlheVcvWGVjbkVJckZWbGVkNzFVOXBubGtOT3FLWlJzWGlB?=
 =?utf-8?B?VHhnaU5raDcrUm8zUi9oZ1EyRnREN3lpQStRdWg4NWtvMHJnT3ZidS9NUmV6?=
 =?utf-8?B?RFRxTGNxK1JZdmxlczIycG01V2pkekJMWDl5UXE2T1g2bVNIT1cvQT09?=
X-Exchange-RoutingPolicyChecked: BOIv6nx6ivakp3ipIL44cpK0C6a8IrsfiYqodczKWf6DPEUxqdN1xPGzyyUZJx1KMT+lSaqPzE2PeVgblkIYr0dg4NmYoKdZ6Es5KPJ/RQ92D0ZFlLELX8WJxNjRjk1AzxhYvWjAduot6iQqfU4YKEDd8aKF1nCDTWPzOg1VaGu5E6ZghKACtkTLJzV02HVQrd5VHmZ/tV5mDAgqmjrpCgPYc88jDc98hfpKaxufN4GlYo1LqbOSOgfvG54uci2p+HI9t+DBIg5SxUudCtBjXNF8n5w0tUevHfLezWg+ooAgjNGQZCkc7wXo2ZsN/8YagVcBI1XvvPnXpcXxqyEOMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e10e5c4b-c75a-4db4-8091-08df54afd49b
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:17:07.7808 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HTZyPXGMj9J+L9CQVXo5EmkinJokQApo5QZfc9EXN/+kBdR0hANZK/ztCkioQ1VuQZagQRaJCgun3lZQmPDmgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6410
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


On 12/6/2026 11:26, Tejas Upadhyay wrote:
> When a bad VRAM page belongs to the LMEM object provisioned to a VF, the
> PF must not purge that object nor reserve the page in its own VRAM
> manager: the range is no longer PF-managed memory and the VF is the one
> that has to retire the page in its own VRAM manager.
>
> Detect such pages in the reservation path and, instead of purging, keep
> a per-tile record of {VF, VF-relative PFN} for them. The VF PFN is the
> 0-based page offset within the VF's LMEM on that tile, which is what the
> VF needs to compute its own address of the page.
>
> A repeated report of an already recorded page is reported back as
> -EEXIST, so the existing RAS flow promotes it to a permanent offline in
> firmware, like for PF-owned pages.
>
> Expose the recorded pages through xe_gt_sriov_pf_config_query_lmem_bad_pages()
> so they can be returned to the VF on VF2PF_QUERY_BAD_PAGES.
>
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>   drivers/gpu/drm/xe/Makefile                   |   1 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   5 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 215 ++++++++++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |  36 +++
>   .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |  44 ++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |  23 ++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   2 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   3 +
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  15 ++
>   9 files changed, 344 insertions(+)
>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
>
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index acd32476356c..acd90d5d4016 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -184,6 +184,7 @@ xe-y += \
>   
>   xe-$(CONFIG_PCI_IOV) += \
>   	xe_gt_sriov_pf.o \
> +	xe_gt_sriov_pf_bad_pages.o \
>   	xe_gt_sriov_pf_config.o \
>   	xe_gt_sriov_pf_control.o \
>   	xe_gt_sriov_pf_migration.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> index 7868056841b3..4652cb51d8df 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> @@ -10,6 +10,7 @@
>   
>   #include "xe_gt.h"
>   #include "xe_gt_sriov_pf.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
>   #include "xe_gt_sriov_pf_config.h"
>   #include "xe_gt_sriov_pf_control.h"
>   #include "xe_gt_sriov_pf_helpers.h"
> @@ -88,6 +89,10 @@ int xe_gt_sriov_pf_init_early(struct xe_gt *gt)
>   	if (err)
>   		return err;
>   
> +	err = xe_gt_sriov_pf_bad_pages_init(gt);
> +	if (err)
> +		return err;
> +
>   	pf_init_workers(gt);
>   
>   	return 0;
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> new file mode 100644
> index 000000000000..df915fbb6d83
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> @@ -0,0 +1,215 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/slab.h>
> +
> +#include <drm/drm_managed.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_bo.h"
> +#include "xe_device.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_res_cursor.h"
> +#include "xe_sriov_pf_helpers.h"
> +
> +/* Lockless: @bo is a referenced BO, only its identity is compared. */
> +static struct xe_gt *pf_lmem_owner(struct xe_device *xe, struct xe_bo *bo,

A function called "pf_lmem_owner" that returns a GT and passes the VF 
number through an out-parameter is hard to follow.

> +				   unsigned int *vfid)
> +{
> +	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
> +	struct xe_tile *tile;
> +	unsigned int n;
> +	u8 id;
> +
> +	for_each_tile(tile, xe, id) {
> +		struct xe_gt *gt = tile->primary_gt;
> +
> +		if (!gt || !gt->sriov.pf.vfs)
> +			continue;
> +
> +		for (n = 1; n <= totalvfs; n++) {
> +			if (READ_ONCE(gt->sriov.pf.vfs[n].config.lmem_obj) == bo) {
> +				*vfid = n;
> +				return gt;
> +			}
> +		}
> +	}
> +
> +	return NULL;
> +}
> +
> +/* @addr is relative to the tile's VRAM region, like the BO's buddy blocks. */
> +static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)

maybe something like vram_addr_to_bo_offset()?
or add shifting and use vram_addr_to_vf_pfn()?

> +{
> +	struct xe_res_cursor cur;
> +	u64 base = 0;
> +
> +	xe_res_first(bo->ttm.resource, 0, xe_bo_size(bo), &cur);
> +	while (cur.remaining) {
> +		u64 start = xe_res_dma(&cur);
> +
> +		if (addr >= start && addr < start + cur.size) {
> +			*offset = base + addr - start;
> +			return 0;
> +		}
> +
> +		base += cur.size;
> +		xe_res_next(&cur, cur.size);
> +	}
> +
> +	return -ENXIO;
> +}
> +
> +/**
> + * xe_sriov_pf_bo_is_vf_lmem() - Check if BO is a VF LMEM object.
> + * @xe: the PF &xe_device
> + * @bo: the referenced &xe_bo to check
> + *
> + * Return: true if @bo backs the LMEM of any VF.
> + */
> +bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo)

This is about VF provisioning rather than bad pages, so it fits 
xe_gt_sriov_pf_config.c better.

> +{
> +	unsigned int vfid;
> +
> +	if (!IS_SRIOV_PF(xe))
> +		return false;
> +
> +	return !!pf_lmem_owner(xe, bo, &vfid);
> +}
> +
> +/**
> + * xe_sriov_pf_handle_vf_bad_page() - Track a bad page owned by a VF.

Common practice in the SR-IOV code is to prefix public functions with 
the filename. Let's follow it here too.

> + * @xe: the PF &xe_device
> + * @bo: the referenced VF LMEM &xe_bo containing the bad page
> + * @addr: bad page address, relative to the tile's VRAM region
> + *
> + * The PF never purges or reserves VF LMEM, it only records the page and
> + * reports it to the owning VF, which retires the page on its own.
> + *
> + * Return: 0 if the page was recorded for the first time, -EEXIST if the page
> + * was already recorded (it's now permanently bad), or a negative error code.
> + */
> +int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 addr)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page, *new;
> +	struct xe_gt_sriov_pf_bad_pages *bp;
> +	unsigned int vfid;
> +	struct xe_gt *gt;
> +	u64 offset;
> +	int err;
> +
> +	gt = pf_lmem_owner(xe, bo, &vfid);
> +	if (!gt)
> +		return -ENOENT;
> +
> +	err = pf_lmem_offset(bo, addr, &offset);
> +	if (err)
> +		return err;
> +
> +	new = kzalloc_obj(*new);
> +	if (!new)
> +		return -ENOMEM;
> +
> +	new->addr = addr;
> +	new->vfid = vfid;
> +	new->vf_pfn = offset >> PAGE_SHIFT;

PAGE_SHIFT depends on the kernel config, so it can differ on host and 
guest. I think we should use XE_PTE_SHIFT instead.

> +	new->status = VFPF_PAGE_STATUS_PENDING;

Per the ABI, after VF2PF_QUERY_BAD_PAGES the VF sends PAGE_OFFLINE_DONE 
only on failure; no message means the page was retired.
With PENDING as the initial value, pages delivered through the query 
stay PENDING forever.

> +
> +	bp = &gt->sriov.pf.bad_pages;
> +	scoped_guard(mutex, &bp->lock) {
> +		list_for_each_entry(page, &bp->list, link) {
> +			if (page->addr != addr)
> +				continue;
> +
> +			page->permanent = true;
> +			kfree(new);
> +			xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n",
> +					   page->vfid, page->vf_pfn);
> +			return -EEXIST;
> +		}
> +		list_add_tail(&new->link, &bp->list);
> +	}
> +
> +	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_query() - Get bad pages in the VF's LMEM.
> + * @gt: the primary &xe_gt of the tile
> + * @vfid: the VF identifier
> + * @start: index of the first requested entry
> + * @limit: maximum number of entries to copy
> + * @pfns: placeholder for VF-relative PFNs
> + * @remaining: placeholder for the number of entries left after this batch
> + *
> + * This function can only be called on PF.
> + *
> + * Return: number of copied entries or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
> +				   u32 start, u32 limit, u32 *pfns, u32 *remaining)
> +{
> +	struct xe_gt_sriov_pf_bad_pages *bp = &gt->sriov.pf.bad_pages;
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	u32 count = 0, index = 0, left = 0;
> +
> +	scoped_guard(mutex, &bp->lock) {
> +		list_for_each_entry(page, &bp->list, link) {
> +			if (page->vfid != vfid)
> +				continue;
> +			if (index++ < start)
> +				continue;
> +			if (count < limit)
> +				pfns[count++] = page->vf_pfn;
> +			else
> +				left++;
> +		}
> +	}
> +
> +	if (start > index)
> +		return -ERANGE;
> +
> +	*remaining = left;
> +	return count;
> +}
> +
> +static void pf_bad_pages_fini(struct drm_device *drm, void *arg)
> +{
> +	struct xe_gt_sriov_pf_bad_pages *bp = arg;
> +	struct xe_gt_sriov_pf_bad_page *page, *next;
> +
> +	list_for_each_entry_safe(page, next, &bp->list, link) {
> +		list_del(&page->link);
> +		kfree(page);
> +	}
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_init() - Initialize PF data for VF-owned bad pages.
> + * @gt: the &xe_gt
> + *
> + * This function can only be called on PF.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
> +{
> +	struct xe_gt_sriov_pf_bad_pages *bp = &gt->sriov.pf.bad_pages;
> +	struct xe_device *xe = gt_to_xe(gt);
> +	int err;
> +
> +	err = drmm_mutex_init(&xe->drm, &bp->lock);
> +	if (err)
> +		return err;
> +
> +	INIT_LIST_HEAD(&bp->list);
> +
> +	return drmm_add_action_or_reset(&xe->drm, pf_bad_pages_fini, bp);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> new file mode 100644
> index 000000000000..28166553e981
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> @@ -0,0 +1,36 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_PF_BAD_PAGES_H_
> +#define _XE_GT_SRIOV_PF_BAD_PAGES_H_
> +
> +#include <linux/errno.h>
> +#include <linux/types.h>
> +
> +struct xe_bo;
> +struct xe_device;
> +struct xe_gt;
> +
> +#ifdef CONFIG_PCI_IOV
> +int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
> +int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
> +				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
> +
> +bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo);
> +int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 addr);
> +#else
> +static inline bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo)
> +{
> +	return false;
> +}
> +
> +static inline int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo,
> +						 u64 addr)
> +{
> +	return -ENODEV;
> +}
> +#endif
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> new file mode 100644
> index 000000000000..466c46205ee9
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> @@ -0,0 +1,44 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
> +#define _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
> +
> +#include <linux/list.h>
> +#include <linux/mutex.h>
> +#include <linux/types.h>
> +
> +/**
> + * struct xe_gt_sriov_pf_bad_page - VF-owned bad page tracked by the PF.
> + *
> + * The PF only does accounting for these pages, it never reserves them in
> + * its own VRAM manager. Retirement is done by the VF owning the page.
> + */
> +struct xe_gt_sriov_pf_bad_page {
> +	/** @link: link into &xe_gt_sriov_pf_bad_pages.list */
> +	struct list_head link;
> +	/** @addr: host VRAM offset of the page, relative to the tile's region */
> +	u64 addr;
> +	/** @vfid: VF that owns the page */
> +	u32 vfid;

Shouldn't the list be per-VF, in xe_gt_sriov_metadata? Then vfid 
wouldn't be needed.

> +	/** @vf_pfn: VF-relative page frame number within the VF's tile LMEM */
> +	u32 vf_pfn;

Do we need both vf_pfn and addr?

> +	/** @status: last status reported by the VF (VFPF_PAGE_STATUS_*) */
> +	u32 status;
> +	/** @permanent: page was reported again and is permanently offlined */
> +	bool permanent;

Is it needed? It's never read, and RAS already tracks firmware-offlined 
pages in xe->ras.state.offlined_pages.

> +};
> +
> +/**
> + * struct xe_gt_sriov_pf_bad_pages - PF data for VF-owned bad pages.
> + */
> +struct xe_gt_sriov_pf_bad_pages {
> +	/** @lock: protects @list and the entries */
> +	struct mutex lock;

Do we need a new lock for this? Shouldn't the PF master mutex be reused?

> +	/** @list: list of &xe_gt_sriov_pf_bad_page */
> +	struct list_head list;
> +};
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index 926f1e83bd79..22c9be084057 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -16,6 +16,7 @@
>   #include "xe_device.h"
>   #include "xe_ggtt.h"
>   #include "xe_gt.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
>   #include "xe_gt_sriov_pf_config.h"
>   #include "xe_gt_sriov_pf_helpers.h"
>   #include "xe_gt_sriov_pf_policy.h"
> @@ -1931,6 +1932,28 @@ struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int
>   	return xe_bo_get(pf_get_vf_config_lmem_obj(gt, vfid));
>   }
>   
> +/**
> + * xe_gt_sriov_pf_config_query_lmem_bad_pages() - Get bad pages in VF's LMEM.
> + * @gt: the primary &xe_gt of the tile
> + * @vfid: the VF identifier (can't be PF)
> + * @start: index of the first requested entry
> + * @limit: maximum number of entries to copy
> + * @pfns: placeholder for VF-relative PFNs (0-based within the VF's LMEM)
> + * @remaining: placeholder for the number of entries left after this batch
> + *
> + * This function can only be called on PF.
> + *
> + * Return: number of copied entries or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
> +					       u32 start, u32 limit, u32 *pfns, u32 *remaining)
> +{
> +	xe_gt_assert(gt, vfid);
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	return xe_gt_sriov_pf_bad_pages_query(gt, vfid, start, limit, pfns, remaining);
> +}
> +
>   static u64 pf_query_free_lmem(struct xe_gt *gt)
>   {
>   	struct xe_tile *tile = gt->tile;
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index 0d45dc9672e7..3d455d6230aa 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -50,6 +50,8 @@ int xe_gt_sriov_pf_config_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u
>   int xe_gt_sriov_pf_config_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
>   					       unsigned int num_vfs, u64 size);
>   struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int vfid);
> +int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
> +					       u32 start, u32 limit, u32 *pfns, u32 *remaining);
>   
>   u32 xe_gt_sriov_pf_config_get_exec_quantum(struct xe_gt *gt, unsigned int vfid);
>   int xe_gt_sriov_pf_config_set_exec_quantum(struct xe_gt *gt, unsigned int vfid, u32 exec_quantum);
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> index 6296483c44ec..23586a5938ef 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> @@ -8,6 +8,7 @@
>   
>   #include <linux/types.h>
>   
> +#include "xe_gt_sriov_pf_bad_pages_types.h"
>   #include "xe_gt_sriov_pf_config_types.h"
>   #include "xe_gt_sriov_pf_control_types.h"
>   #include "xe_gt_sriov_pf_migration_types.h"
> @@ -50,6 +51,7 @@ struct xe_gt_sriov_pf_workers {
>    * @control: control data.
>    * @policy: policy data.
>    * @spare: PF-only provisioning configuration.
> + * @bad_pages: bad pages in VF LMEM tracked by the PF.
>    * @vfs: metadata for all VFs.
>    */
>   struct xe_gt_sriov_pf {
> @@ -58,6 +60,7 @@ struct xe_gt_sriov_pf {
>   	struct xe_gt_sriov_pf_control control;
>   	struct xe_gt_sriov_pf_policy policy;
>   	struct xe_gt_sriov_spare_config spare;
> +	struct xe_gt_sriov_pf_bad_pages bad_pages;
>   	struct xe_gt_sriov_metadata *vfs;
>   };
>   
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index c3d2bccaa695..c186a4438783 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -20,6 +20,7 @@
>   #include "xe_configfs.h"
>   #include "xe_device.h"
>   #include "xe_exec_queue.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
>   #include "xe_lrc.h"
>   #include "xe_mmio.h"
>   #include "xe_pm.h"
> @@ -863,6 +864,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>   {
>   	struct xe_ttm_vram_offline_resource *nentry;
>   	struct xe_bo *pbo_to_put = NULL;
> +	struct xe_bo *vf_pbo = NULL;
>   	struct xe_bo *pbo = NULL;
>   	struct gpu_buddy_block *block;
>   	u64 size = PAGE_SIZE;
> @@ -891,6 +893,13 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>   		if (block) {
>   			pbo = xe_ttm_vram_block_owner_get(xe, block);
>   
> +			/* VF LMEM is retired by the VF, PF never purges or reserves it */
> +			if (pbo && xe_sriov_pf_bo_is_vf_lmem(xe, pbo)) {
> +				kfree(nentry);
> +				vf_pbo = pbo;
> +				break;
> +			}
> +
>   			/*
>   			 * Critical kernel BO? Best-effort check without resv lock;
>   			 * worst case a concurrent pin causes reset path unnecessarily.
> @@ -936,6 +945,12 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>   	}
>   
>   	/* Deferred put outside lock to avoid recursive deadlock */
> +	if (vf_pbo) {
> +		ret = xe_sriov_pf_handle_vf_bad_page(xe, vf_pbo, addr);
> +		xe_bo_put(vf_pbo);
> +		return ret;
> +	}
> +
>   	if (pbo_to_put) {
>   		xe_bo_put(pbo_to_put);
>   		/* Hint System controller driver for reset with -EIO  */
