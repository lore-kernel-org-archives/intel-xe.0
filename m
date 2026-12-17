Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0611C606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 11:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jVwOI4Y+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD3BC112F67;
	Thu, 17 Dec 2026 11:51:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0B86112F67
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 11:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797508272; x=1829044272;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=apr0+Wl+Q3Lrk0QIYFrkXok0rIy+XZZr24ELP6JaotE=;
 b=jVwOI4Y+DW4ucVWVIvFjcrLTG1FUfHuDd8guq5yPrTB85A7vT7gcS/x1
 qaU+WuVAYIUCfp+/ZSza/QvbuyhPuHJHPuySnfVvoJtUuN0/LxmSW+i6n
 mBFO9beJL5hRR7vof6b03XTOFjUVR1RY7m/UU0Olf2dzCItusweYVV0df
 YVSukXYv7hW0YDyPfOMGDcEfNs44AkGhWWeWUHPk4Q/BSIOf4Vd6x7DMT
 4uOpAOLEIkQAmriD/pZkn5wvhZy6wsF4NP4txmC61EjjdqtTP/mEVcmrO
 ozNMI2xs8Hgqwv52QE3/ND4qzzu+rCUv0M3hVNvUzOSBS9m+Q5Zz5doXO g==;
X-CSE-ConnectionGUID: 9yXliGRYQD69q6J5b1l2Yw==
X-CSE-MsgGUID: 9jJyYSNWRgOYgqadYZPB/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="168525"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="168525"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:51:12 -0800
X-CSE-ConnectionGUID: GlQmBijASkSZPWkiD3McMw==
X-CSE-MsgGUID: 6fEeU9BgQ16zcse/Mkm5vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18193250"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:51:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:51:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:51:11 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.13) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:51:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eqOrhaioLaTBHZ71lGWWuQHRcge8vchKm9++6dPAJlpNj6/9ohK4/TRX7w8BeqdQDdIGKV63rVJoZswNTDemNX8p0Z4Rc+CGBlEegkrRi4SLOxIX/8XtnqTGx0+rGy6iDmIr9hS35o4d8gf+igZGGpdhR0Z5FwQMxh5w2pY8QzKeFvUXgAFUNBh/mUlMqb3S7b0BxWc/0S89CW3OmxxssScq39rp8NRiYUprfaWz6d0zZg06PLLauVU+u4i2RP3QW5XqxT1O35XKlbP3rM3WL+Q4iSM6Jhc9kZsHnY58IlFtNIM8stVxf3SHcn6GN82L7qQ090Aljmcj4KN+n3EoKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fqZSCxCg5jAFWJmwtVnkvAMU2S6Kto4xg0sX5z3RS4g=;
 b=oLJLB0BaYZhk8IjxFAlBXFVQ7lNuuJ/ZOMiPZtVwSA80QsnTfPFMUhOHbxQtzGi9MSCaSxcf8pLDRm7T/YkFtS7ZFq1yoTs4/v7Z1Rrv+qYa35sWBj8UJ/5MacHU0eyzKjhKaX/N68OpG7gtX0f/L89/euaMP2sGuU93lgKDBe8HOTASTedYVvvpU2nZMZwPq9PAz/+XfJkFlvHkdkqnpteJhE0DdyMjlH6ktEhIIyuzUfGuremphMngX0OplR22UxEU0iAka74SQe+nwb3QUIEHnanMqKJSWoPGP5hZuG/MwNEIdoiG9XYnwbt1QD9CRxaGKB+bqns0ynOSXE+zlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by SA2PR11MB5018.namprd11.prod.outlook.com
 (2603:10b6:806:11a::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:51:08 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0709.009; Thu, 17 Dec 2026
 11:51:08 +0000
Message-ID: <d338429c-3684-433b-a350-96c3427f47d8@intel.com>
Date: Thu, 17 Dec 2026 17:21:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/guc: Skip unallocated LRCs in exec queue snapshot
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261215114423.821391-2-himal.prasad.ghimiray@intel.com>
 <ayHIzfLc19KVzRYq@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <ayHIzfLc19KVzRYq@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0087.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::16) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|SA2PR11MB5018:EE_
X-MS-Office365-Filtering-Correlation-Id: 8db7c4bf-3a6e-4de2-d135-08df5c340998
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: ha37FqLy6qKEnmWXIa0vILlkxOijjFR6J7GsR7QFaNAY/T2NlfX98KByIWr8AHV2szOcmQhZW2qu3TwUSgZXZ7zblE+kKQ9R3RhMTd2/1BlCyanb3txIaEONzDKKDjK0CWhEeSywcTjP6PU7D0NQ3Ov56UK7A/9Vq3LXFbX2idjkLF5NsS1PGPggJ+ktNH1E0vOS/rj3es8xEFFU2e5tA6DGEULDwtNin2mwWNoj6QvjaEb7u7R+XDgx4wVJLC0I3Q5xv/w3HfxCMAgu3IsMCYztq01BUOUyf+v4JX2oUQbdavB6KdO5D7bcUFQqs4XQidrvaT0mu1e0yLnPHd2esW0cE03/rT+zerVnA+JORrm43ei9VBDy3w49BF5XMs5PUbw38idpbFnQx0QMt3sOkYtpgMnDC4vyjMuo6oxRSPE6ksmFIooru0yCFmovcmvAqzL5OHaxfTuKPDtzEhDRABukBGMAzmowUvSQat2IfIJK466KWtCWh/M7QBx/uJM3MlFCWhumqO3RHzwLPLu7qxgCp/H/J8p27i+kegOkaUzG8DrsBIc+3WRglm6YJ366+0Kxnds5EWICM1O223kLNVu3mtY6XIJg/ebT5LpPDySj8Hil3xGQsUhfpswirfVAwU8los/NtizNmk/jYq5ZvKTf16ablia6EUjZUxszixE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R3RFVS9XckNEd2wvbnh2Mk8zdEFkSXg3aWJ6c1pUSmV2ZUVoL1hnMU1Ob2Zw?=
 =?utf-8?B?dVVzVndEU29xQ082MEl0c1lDS0t3WFFGdzQ5QmdzTGVPanowRkpNdjRZdStF?=
 =?utf-8?B?ZUVDSUxJYTNFS0pIcmlSeTVvVCtFdWpXaDBhKzhsM2VGQ1M0QjV0YzdOZE5n?=
 =?utf-8?B?bVFKMjdEY2JQMUJpeExTN045U1liMG9zMmwxMGJsU2FMaFFWNXl2bENLL3Jq?=
 =?utf-8?B?akRnYWRwVnNITzdsMFREVmI5aWsvM2FZNEs0Y0tTOHlTSzB5R1NtVTdTT0xU?=
 =?utf-8?B?R0Iwci85eUJ3V2RMYkJ3Y2FvVUlDbTZNeVYwOUdkbEtMeUNSendYUjVtazlV?=
 =?utf-8?B?bUl6OVRrZWczbUxWZ2c2dmI4dWx0Tnlldkd0dktydDRlYnM5VnRyaTZENWNO?=
 =?utf-8?B?THdWYlFoVEtvS3poQ0Q1d3BNdHMyTXJTa3ZKaStpMnRxRU1GVWVoL3k4NUZZ?=
 =?utf-8?B?NDVHZzhkbHFJMHJaYmJ1dU1tSG9BZTU1UVgxRUttU1hhVmlnVXRUeHFDZVAy?=
 =?utf-8?B?VDEyT1lpYzdZOGlyNDI5VjQ3M0tiK0FiclI3OEFEMllEa1ljVVVnZWRNVjUy?=
 =?utf-8?B?WnVhc3daWkxyUkd2Y1BLaWVNdEhQeEtpYjVaL0F1aFRlZkIwT0x3RE9LcVRW?=
 =?utf-8?B?UkxIZXdjSkgvOFh3ZTFBRlk4ZUhtWUR5REJuNmVlUFJkRTc0WHVpYlJpT0RD?=
 =?utf-8?B?TURmUzU1UFY0SDVKbHB6YXM3VU9GanlMRkJUOEZvUHM5cXJtZkN5MzAwL3ND?=
 =?utf-8?B?ZFRNa1A2TXQrODJkelI2UjJYMEpzNng1dWtlWGQxWHVVbFJ4cmI4ZUQ0YlAw?=
 =?utf-8?B?RlhFb3g3SzFGaWhYZGZGWFFaSDBYSm5kSjR5TnhFQ21aamVNTXFNWjgySDRY?=
 =?utf-8?B?UzVSSlFuaG9IdTFGMk1OZmpURHJRUkVxUWxWc1ppbDZYTjVNbm41Zkx3ajBW?=
 =?utf-8?B?UHJOUkwvbnVCOTQ3dkNVd3JnUjBoUFh6VEtkTldYVUw3dEdKSGtOTlJ1Nmg4?=
 =?utf-8?B?S3p0M1RRdDEvZHE3MHdRWkE1eHVKb2l5R0IvNVptV0RtejMvOVJMUFplWmNl?=
 =?utf-8?B?b01NRmJPY3RlVVREV0hkbEk1Y09KMmpRbVdSeWhrL3hHcW9mL2pTOXRRL2lo?=
 =?utf-8?B?aXBBbER1TnZpYkpLVjVJdEprV0NOcklCQ01URVJHY25adkFLdVRURmhtcUJY?=
 =?utf-8?B?Zkg2WERNU29FKzJUc0I0Vkd0djJrQ1lldENHWlA4d1dHbTN2TEdidXJpdVNQ?=
 =?utf-8?B?MkRaU3VCUDhKcHJhUXFmWHQ1b3pKS21NTVVaTVZlOXozVkFpYTVsendiRlN3?=
 =?utf-8?B?bnlvTTRKdTBRTEtUZGhTWXlpSXJhZStFTDlEYW0weXVJSDdRTkEzM2pkRjhH?=
 =?utf-8?B?cHRaREJremJlOFNCTW8rU1VpdlpQWllVY0R6K2s2ZHltdkViRy9vNUo2K3kx?=
 =?utf-8?B?UFIzMG1rbE4raVo0UkdQNmhlaWliY0dyWStsc2IwTFI2MkI5OG9jeEFqMC90?=
 =?utf-8?B?UStrVzJ0Qm50cUk2aExKOXZDRkVlQkZEa2FRTGZIVGMvdGVWenFuc0NvU3Rl?=
 =?utf-8?B?WVFGYUIvM2Y0VmRIS2NXeDBqRk96OERJYU04bVRsbm51aUduYkJJS1ZGRkNC?=
 =?utf-8?B?OC9rTVBwZmI1S3VsUGRvR2JlNlNvRkdiVTBmN1ZUNms0RjRQeStiRCszbWcw?=
 =?utf-8?B?bXgyVW8wSGszajZnTldheW9rZnUrdC9PdkRGQVhRV1hXbnpyR1NubWFrRzZy?=
 =?utf-8?B?WWFON0RLNFozZThkQXUrazVxYXdLVmdOeHAyOFBFZksxNEFnWUlkWExzSXl2?=
 =?utf-8?B?MlhmQmpncVlZU05lKzV3cVFZLzc4ZzdRbklyNElYK3hla0xZNnlLR0QwSkto?=
 =?utf-8?B?QXpzdVlmV09DbDFMVHJBNTh1bmF6Y3NEWm1pSkxob3E1TjJLZmpmdS9mRFJL?=
 =?utf-8?B?YkUyMFFBYkxmbHRwOUFORWU0eDFwdExOOVoyYjRMODJoYW8wOW1pTkFGM0la?=
 =?utf-8?B?U2NpYitWVWE0R2NReFEwM1ZhL1BvVEZlQWlVYUVCbGltR3lIL1pWQ0d3T21W?=
 =?utf-8?B?dG1KZ0M1R2xXTUhVSVgwQWtVVmhUVk1iZU9ra0NrSzhZK2U1dEdmZS9uVzBV?=
 =?utf-8?B?YXpPZExLVDNJZmJNOVpQekhBU1hxVk9PMDJMTksvNTJtK2RSZDByOEd6Sk1O?=
 =?utf-8?B?STdGMTk3Tm4rQ3dNNEF2UlBkU2lRMFIrWHB1YjVSWHFUVUhFS3BvMDc0NXc4?=
 =?utf-8?B?YmoySkc2YVZvdlRDd3N3MlgrMXRteWNsNXpGb2Z4MC85TmJvL1JDWWlsTDJV?=
 =?utf-8?B?VmRVNzJvcVE4NTJsYlJUSFFnaUdxanJiYmRjUkRrYkFIRE1jUVY2b0RPZGN3?=
 =?utf-8?Q?nO6B1gXpdB4dWpS0=3D?=
X-Exchange-RoutingPolicyChecked: TjJXsmKh7PY47awPVgPXgbp1jPmfSyctaJNuRUbONpvVIEDhAt4TAVhObPnpzSTXNapJ5LXm3iLl0z2nXVdoo3ICvvcXECe8JZvco6+ROHM9/HdvoH43RLNXPTlt9tjAZ2Mo63EFwWs3QDf8dcIdQNNjcXmp7udoJp7QoUqEEO5E9u2Il+Xy2Kf6W9vU+1l0eTMDiiZsHXBAX1cbpvqI35Itk6cGlpFWuG4qHsz9D8A7Xl+CHlCIoleCrUjAYjvKWdd/gleTByOvzr5MMyawfpkmAEjW/4DTe82k+D4LF583G8nOzoBUEkZldazTy/GtV65IbYuH6c86NaltcARTkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8db7c4bf-3a6e-4de2-d135-08df5c340998
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:51:08.0416 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YmlAKUH8BhELn3xx0Kw/yUSXiNs/d9G4wLwZkQOzuxEgAzm4GJc6jEH81IKz3SZEp4oCpYEk2ZTOp49NQ3I8Y5KstO+wTxPMcWqTEvaiGRI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5018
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16-12-2026 04:40, Matthew Brost wrote:
> On Tue, Dec 15, 2026 at 05:14:24PM +0530, Himal Prasad Ghimiray wrote:
>> Since commit 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation"),
>> a queue is in exec_queue_lookup before its LRCs are created, and on a
>> VF an LRC may be replaced after a migration fixup. Reading guc_info in
>> that window makes xe_guc_submit_print() snapshot a NULL or freed LRC:
>>
>>   BUG: kernel NULL pointer dereference, address: 0000000000000000
>>   RIP: 0010:xe_lrc_snapshot_capture+0x58/0x3b0 [xe]
>>   Call Trace:
>>    xe_guc_exec_queue_snapshot_capture+0x112/0x1d0 [xe]
>>    xe_guc_submit_print+0xb4/0x110 [xe]
>>
>> Capture each LRC under q->lrc_lookup_lock, which xe_exec_queue_set_lrc()
>> publishes it under, and skip LRCs that are not set yet.
>>
>> Fixes: 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation")
>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>


Thanks for the Review.

>
> Sashiko is flagging another access not the lock which is probably right
> too as I suspect to same debugfs race could possibly happen.

Yes looks valid. will raise a patch for it.
 
>
> Matt
>
>> ---
>>  drivers/gpu/drm/xe/xe_guc_submit.c | 7 ++++---
>>  1 file changed, 4 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>> index e68ed3cbbdea..4f0965ccf351 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
>> @@ -3986,9 +3986,10 @@ xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q)
>>  
>>  	if (snapshot->lrc) {
>>  		for (i = 0; i < q->width; ++i) {
>> -			struct xe_lrc *lrc = q->lrc[i];
>> -
>> -			snapshot->lrc[i] = xe_lrc_snapshot_capture(lrc);
>> +			/* LRCs are created and replaced after the queue is in the lookup */
>> +			guard(spinlock)(&q->lrc_lookup_lock);
>> +			snapshot->lrc[i] = q->lrc[i] ?
>> +				xe_lrc_snapshot_capture(q->lrc[i]) : NULL;
>>  		}
>>  	}
>>  
>> -- 
>> 2.43.0
>>

