Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659D9606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kTL/FCln
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C01710F69F;
	Mon, 21 Dec 2026 14:16:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2141210F69D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797862596; x=1829398596;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Fi2jxgBOB4/hpeYNznebBo3KBL+0cHwEA8d0RMkfmjk=;
 b=kTL/FClnf1ZlAFS2ojVwjW8MfxXXW76RwOyKNHnegqb6lV+UvTjNBwOR
 qpw1G9ASqmjBzsvjmJ1CEBLTYy8yRC1T0lwE2tTyCJBrpaYAEGP14ZiAO
 t5rTS8Ux51YqX/kaF/Sm2VhKtepR24zJcYCU6XmB7J0N1L2/FMCs5d8bL
 l8pNpu3bmM4sKUQ6oArsD6c2HAhDv+L85teWnt+Ty52CWJOczuIH8Ndz1
 Yn8gqKlh/vCClrUhOvMuqsmikVbev7soOGVRlgq3/TmVNmj1UbDuiO9do
 NXmUJXv8zyNjrisCyRmpktq+VMz466mcop9VDy7vIeFur/bwOTDLf2iLw g==;
X-CSE-ConnectionGUID: PhaxMANVQ5mjKHRN+XIupA==
X-CSE-MsgGUID: cR0jl4N0RXW2KaxQEPIgwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6994672"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6994672"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:16:35 -0800
X-CSE-ConnectionGUID: YtuKQopQRZKyBrzKeJL9Tw==
X-CSE-MsgGUID: ZaicmXh3SiCYupyX2wh/iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10307438"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:16:36 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:16:35 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:16:35 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.56) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:16:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F1bLtHWDLPrLMEbBv0Zpv8BPMmsdO7aWnFDm76CKu4Fu1nT7bTzXl3SSX/sR0bfbk84vw/lYHlKNVb4vfPFBSzRfJ8P7Y8KJ7i/To5lvLjWFGtXiHutfMu4Uu3KC9n22QCFGABW89kVjjKmn7iFSy9HGPA1S10si0VscUVM7l+wHzpxgwl/Sx0FqrKNqbMME7MJMT3GqrkvOiXE3fc5ThrN9B49j5KbjEJA06/vQO6qYGfeANGKOfPXpWUfaBA7T58cPfpj1lCfGE6orMlTW/DHiJEykEYtx+0ZUPfjG+lNa195Ve5T/JKeFdkRpq0A4H3lld+6KSQTAmMxqWjFidw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fi2jxgBOB4/hpeYNznebBo3KBL+0cHwEA8d0RMkfmjk=;
 b=KS7u8z7ZH0RRL1OULfEoLNKrLDtRXAhGpl9wWspeB1SlUl+pRh+UW7Tg/A3m0eqYZ9CO/qlKMUXj+18c99KhwrrSTBjq5gLbRu8Qat9yMRvtNt2WR8FdvQV+RcNIdsXLi/ZShead2X2c2uBvyMLqlt5jYW2HHP5N3Ngn7Um8jmTHOCwCkAsBonn/6wm+QcXdqCXX5DzSixdhxWV/tG/Asr+aQqIPWJkcOvEVKfAXL50tKm3kHyeJcVebGOBj1b9UgYJf1hkYM4y1wq9dfRU4/R5Qk5iphQCPHaFZu6IG7pBJks7xKpto8IkrVAzycIW6CKRB4Hmh5cHa13nnp3UHPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH0PR11MB5029.namprd11.prod.outlook.com (2603:10b6:510:30::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 14:16:31 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:16:31 +0000
Message-ID: <f99be783-eb7f-4e85-ae1e-a42e00c1855a@intel.com>
Date: Mon, 21 Dec 2026 19:46:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/ras: Drop duplicate retired pages registration
To: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
References: <20261217103158.2591360-2-mallesh.koujalagi@intel.com>
 <6f84ddcd-ea07-4abc-a629-92a94a4cde22@intel.com>
 <d2aaa269-f471-4d5d-b766-192deb3a095e@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <d2aaa269-f471-4d5d-b766-192deb3a095e@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0041.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::15) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH0PR11MB5029:EE_
X-MS-Office365-Filtering-Correlation-Id: 64e9af0d-a990-4384-2083-08df5f6d0281
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|11063799006|56012099006|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info: TXVkeib7Bs1kpBZ++EcW2I0TcZbr7Va4ODmCDXV7mkjHdr1bJORb6CqY459y9iM2hBYMpVQR2B5AkgW5L5ncZ69Ac6ktJZtJi5TD3iZtG5Y5BZ1AmAEOR8RC0F8k881TMcXy6Y404g1RGaMtDMjd0hLkE/zeuPVEZ5E1AXD9/PoNpGzE0PfvTMiZRpqNmqy7CL/3XU6fEWRvYQqGal8hY2+kBCj04DIwpKcsx9nylZffNHjaeaC/XqNt06MXU56Jks4EisE6bd+IbmDeYq8fCcArrlskIWUTQrNM0nFxffPIwxPRHQ7lV6pi3M6S8Liu/A3rgiXG3TSgvGbYxFbnZLU3EdHh7p6aIexPwqnC7QspAYf9KSJCg57NnMGPJzK2qBqzJfrtyNpEMdckegTyqsX2kCxASgTkc0zYiuSnUeReV5SfX73EyKLC3aFFtoqPIZGOQKFSZJvFCYutcAnrsGRjJJXoXqB3YEaltKg7UwI1RZEbZldRxn4zK8N0k57LpN0GwEdUlYaRVtleNYn/yTSpqPeoppk2rakxsJupEIJJo7hpVLMkoyEA5mwaf9xMSEivgJTaVINjluOruGxhinEzTAWOz+rYkHq4p2ueeR323b2bSj3CtRAiVJAN2LxG
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(4143699003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1pxVGZDWTZ3YXFYa1F4RWlaU3hCVFlZMFJmd0RWTEhpd0NLeDdzWC9OdzZt?=
 =?utf-8?B?aStmZlJkZlRjaWJONnpHcDdFTkxjeWxtejZPVXlQdlFNSmluMExMTzMwUHND?=
 =?utf-8?B?ODhkQ25TNm9DNVdjNG9pUEZxek9FQlF2RzdpVS9hSFRBRGJpSTBrUHVERmk4?=
 =?utf-8?B?bUZ0MnRWYktwaURib0d6dkVFbFhWV3V5M1g0YnA4VmtmaGI3N0dBcnlRNGNY?=
 =?utf-8?B?bEFkYkhCNVFYQ1Y4YnFrSzRiQ0NSa2JCZTQzNmRuKzVnckZJSGViSnBYNi9t?=
 =?utf-8?B?aW8zdUpib0hMNytGQ003ZWUyZzBoS3JyeThCWEsxZ1czSktpK0ZnOG5yZEdv?=
 =?utf-8?B?N3U2V2pROVRQeFNrcERlY29TNkRZckYybWZFbnR0R2JkRUxUNlArTm9Nb2FV?=
 =?utf-8?B?UVFZdUdNRTBwWnhNelhCTEV4cFhwVzJhUWVZdUdRNHFnRDg0OUJHRlUwdFJs?=
 =?utf-8?B?RXFkaXZDZ2pubUhuNmJUTTBnVktuU1JPcWY0T2JZbGFRRWJqMFJ1VGYrV2lv?=
 =?utf-8?B?UjBKbDlqNGhTL3hiMHd3ZWhGbWlQdFVFc3JFVVpvZmUvVDRIa0NOYTAxVUtn?=
 =?utf-8?B?Y0tmQnJHSkF0TjZrRWFYbE9Fc1NBcUFzOS8rTGVEWnFhZlRHVDlKVkRwVXhU?=
 =?utf-8?B?c1MvczVLcjlla080UmQ4U3Blb2ViU295dzQ2N3l1MGNnWUNua0JwdzZXOGRk?=
 =?utf-8?B?OTZXRCsrMlZVam1nWTBnSE5PUWlHdnRSa2M2RmZVU2lrci8zQURzT2wyM1dI?=
 =?utf-8?B?YTViWDh6UmwzdG5zMG40S1FPREhQbXpOUUgzUWlxQWc4aTJwVE5DbVlLMjZF?=
 =?utf-8?B?YlJtK0VyTDV0b2ZGUmVTczQvWWlFTTBFeFF0b3p5bERDUzh4a1FydjN1dk54?=
 =?utf-8?B?OGVZWmlDckZhNExzRmlaY1B2YlZuanYvdGJ3ZVM3TjVlSUhHZ3pTcUNoMTRh?=
 =?utf-8?B?TlJwb1BEM3M2eDlITG1vZ1h1ZUpxUmtWUndqVFNMbEVETHF5L0pvTzd0NXk3?=
 =?utf-8?B?TjhVQStud3dJMXpBbkRsQ0d1amtFOEEyTDhLdEt1OVhKb3RQMnp3QUdzSUIy?=
 =?utf-8?B?L0NqUEEyNFZGSXRKQkhJOVpXVjBpbm15ZjdIbUw0ZjJJd3lySytVRGRGVWpz?=
 =?utf-8?B?cUZrVzl2MVBraUF3bDVlcDlCOW5kb053blE0bjVibHhLRVJBaWlKVXJuNkpP?=
 =?utf-8?B?WFFQdG44WXZDcGNTcGpIWVM4QkZYT2FHSVIwbmQwV0pyN3NyMVBGQytCZGdI?=
 =?utf-8?B?VHBYUlVzVDhDMkVsVkpYejdpSENGZVd2a1R1ZkxvbDdrMXRrdFFGSFNjcTZp?=
 =?utf-8?B?WW5JR3JrL0V4M2J5RVl5eFRLdFRaWU1PN2xYUkg1emZ4Z0pwRmJla09qdjJS?=
 =?utf-8?B?eEFMN0swaWNtN0hQWDgvWDIzR1F1ZTFHdmJaRmI1MHpQYTcvTnFLZlhxY1VM?=
 =?utf-8?B?bUhNK2dmRENKQ2NwTUUrRUlYeFlQQ2ptYjNzTENWRXhCMVpzSXNwY0F1bzdJ?=
 =?utf-8?B?TVBmaDZpV3VqZUhTZ25DR0tjY0lQeUhVc3V2aFF3THRLWCsya1VhbGlrUFlZ?=
 =?utf-8?B?aFhjLytnREs2RWVhTWVybFNTWjdESnhVS2dvOWZxNjF3KzNXcVBIYW9RU1lN?=
 =?utf-8?B?YXlFd3FPTjU0M0c0cmtoaW5FSDlqR0YzdmFTREJyQkRlWGp2OG1TVG9PQU9i?=
 =?utf-8?B?QldXZHhnRENiKzdEODFFWGQ4SVJqRDQvOWVreEpHVXV4bUFqMGhoOGc0ZVRT?=
 =?utf-8?B?aWYwKzJtaS9NelhFREJZdDVSellZWmIvQStEUVJ1U3FDOHdZSkZNclZpcGUw?=
 =?utf-8?B?bTVpUzZKM3F3b0JWdURnbGhBMnpqVHAyOGZ4OTVic2tySVN4MXBCNHJ3UVNK?=
 =?utf-8?B?S1paQU9qa2dvY3VZZThTa2QxS1FRR2hKVVpGRm1PanIrZ0l1ajNUU1dtYnl2?=
 =?utf-8?B?MmNmZ3BQVFBsZFZzM3NZQmVjUWFHQUFMMGVFZ0xGZTZDYmdKb1pyb1FYNlNZ?=
 =?utf-8?B?Mk53aEhCUnd6clVITXBNUlNyTGt0SFUvTFF5K3hlbXpZd2FseHhPRHNKT1RV?=
 =?utf-8?B?ZG9xSzlwbmNjTVppSUtINktrdkg0L2hxOUFKdTJjQ2xUY3k1bG9HQ2ViR2hi?=
 =?utf-8?B?enRwOXBPbHRoYkwxYU43dkVPZ292cnNqTFhzV2JudmlQeXM2Tm1hUDljaGl5?=
 =?utf-8?B?T3NPUXBVNjZVRGg0dzN5d3dZbGdWN25xTDUvWEFEQ0hKUVNQWHR5OXZXaDRm?=
 =?utf-8?B?b0U5QVlLODBNYlVUcVlnRXhOaFdBT1pLOG9POEdTS093Tno3N25mOWVyL2gr?=
 =?utf-8?B?UEZQM2xFNTZRQnk1UDhKTXBIY0g2eXhPN2h4RGhCS1FBTFFERDhqZz09?=
X-Exchange-RoutingPolicyChecked: Oe/faxxZhr0CDEHSMltU/mgoRSt1bhDZArBiwK+tlzCatGa9dQOEXeD0kuxQhMNPTfZ/+6ZSjefpa78ZEP0vMJFWCrGaPDbq16tJOQUvcMEfjhyDcHGnd++YsF7c7LyDJMed5JHGNJi3k3SP9FBeFsbHCsg5VwbXZ+bquqb4y7pUmjM2uOj9wgYfiIYGqdAUkWcTZvzxpzXxY6fr9UVDDwAlVt/qBXSgFW+fkF3XsAJjR72zMQXili+MgHB0Va9TunTqQq2VGTZsxokDnkGPxg8SgoOClHEzwz6H8NILwJVa4zepNCPYEkalWLcRbBHm0/4dgQvEGHSuOSh+3qdEXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 64e9af0d-a990-4384-2083-08df5f6d0281
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:16:31.0566 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wlI1RP8psuN70FjhPxR7G4agBZEocBeFgH6et3/UVWSpxWg4+4VWk836ImQ+CashPPcd/QnZKfTUE7Xc+iTzlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5029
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 15:39, Mallesh, Koujalagi wrote:
>
>
> On 18-12-2026 11:19 am, Tauro, Riana wrote:
>>
>> On 17-12-2026 16:01, Mallesh Koujalagi wrote:
>>> xe_ras_init() calls xe_drm_ras_register_retired_pages() twice in a row.
>>> The second call is redundant, so remove it.
>>>
>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>> ---
>>>   drivers/gpu/drm/xe/xe_ras.c | 2 --
>>>   1 file changed, 2 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>>> index bfbe351bd8dc..b759fb11de6d 100644
>>> --- a/drivers/gpu/drm/xe/xe_ras.c
>>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>>> @@ -1604,8 +1604,6 @@ int xe_ras_init(struct xe_device *xe)
>>>         xe_drm_ras_register_retired_pages(xe);
>>>   -    xe_drm_ras_register_retired_pages(xe);
>>
>> Hmm, I see it only once
>> drivers/gpu/drm/xe/xe_ras.c · drm-xe-next · drm / xe / xe kernel 
>> driver · GitLab
>> <https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c>drivers/gpu/drm/xe/xe_ras.c 
>> · drm-tip · drm / tip · GitLab
>> <https://gitlab.freedesktop.org/drm/tip/-/blob/drm-tip/drivers/gpu/drm/xe/xe_ras.c> 
>>
>> Riana 
>
> Hmm, two SHA1 add duplicate xe_drm_ras_register_retired_pages(xe) 
> function as below:
>
> 1. git show f2fe19ac95bce
>
> 2. git show 8eec608fd1f04
>
> *f2fe19ac95bce *(Aravind Iddamsetty       2026-12-07 19:48:21 -0500 
> 1605)  xe_drm_ras_register_retired_pages(xe);
> 6d8ad0217f9d5 (Riana Tauro              2026-10-13 11:30:02 +0530 1606)
> *8eec608fd1f04* (Aravind Iddamsetty       2026-12-07 19:48:21 -0500 
> 1607)  xe_drm_ras_register_retired_pages(xe);
> 8eec608fd1f04 (Aravind Iddamsetty       2026-12-07 19:48:21 -0500 1608)
>
> in the local pull request. may be merge issue.
>
>

Please check the drm-xe-next branch before sending the patch. Could be a 
drm-tip integration issue

> Thanks,
>
> -/Mallesh
>
>>
>> <https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c> 
>>
>>> -
>>>       /*
>>>        * During probe, process and log any errors detected by 
>>> firmware while the driver was not
>>>        * loaded. Critical errors such as Punit and CSC are reported 
>>> through Pcode init failure,
