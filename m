Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474DE606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b2R0gMoO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CF5C10F747;
	Mon, 21 Dec 2026 15:40:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 924D910E126
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797867635; x=1829403635;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=b4EBmA6TmPLt0Gh0dmmRoroJiB/8BVh30Udk3Cc2joA=;
 b=b2R0gMoOWaaEw72IJjpZsKsPu8RDRJv6QIBHnxv/ZFdFuoeJq51X1XoA
 gRcXEUKpermXGhGU70qxMnoDapC2736zqDcRevT4NyueP+x5e00OaVff7
 gGFsBgIw3aN6BZ2a7qfFN0QJwZeaTLJW17ggz0wnKVDDCglwjoWO8vZb0
 plMVPI0P/fw0ftfCyiiK8jRkWEm/IQyO7CTaRKw5DgqyELLx4yvxJPeqJ
 RKuYyKr0EtmMbdDVu8gr4z3OSCLmM4U9vyoTAbo+H7e8aylfJkLNR22GT
 jt9cT0/ii36Q2RZQ8CeZBWusobKSjexGRAZJ7JAapTHsK4oDaZv8J5wUj A==;
X-CSE-ConnectionGUID: NcxzByFATV2z99Ug3KJFUA==
X-CSE-MsgGUID: VI+3CKknSiCDjCyw3NAr8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6841641"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6841641"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:40:34 -0800
X-CSE-ConnectionGUID: lV4lPmPGQMiECleqCbavog==
X-CSE-MsgGUID: gti91JN4ShCP8auvsshP5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19031171"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:40:34 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:40:33 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 07:40:33 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.38) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:40:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ko/MAc+bi1RvHmOW4x2foILlmqbX1q7O61kAlTkEUbSNw9YmM7ui7TYdObM0N4kX8SYE7gE+kr5cmKfMdh+st5YbLMUXyjNWYTDWi2+YQXwBVbxGQLVejXpA+Lq3XjnIvA2Z1kjdi83cfaGH5rbD8Jz1KPLUl7NxkspEuhW0wLJSqUdYZFYV7UokMmNSIVtI6mkvCS6sJferJkB/XDi32ke4LdexA13a8QsYvwkDBCZ69I9Puj2XyuSYKNk+k19r3vbrqi+xkQ1QgWnhZNysC/6DkoAHnuY8qc0qE5TLDiBeZJOvattwovHTqHHs+Rq+PvK8M0PJ816GoQeH260ScA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b4EBmA6TmPLt0Gh0dmmRoroJiB/8BVh30Udk3Cc2joA=;
 b=Lj4GPp8i/+bKx7crHRLu//Oo2xsdvFJK/SUPaTLEwFayXPixm7bpfQPwJZLk3dOgltuvO94VA64z+LFavXilt/li7cSbiJmViATjHzQ2tYJ+eC6gvawGizZ7QflAI0e16ZdVKCw92lau+EmTUmSt6PD8RbngHPeGdms4uu/f1odIPKUnvuDVwKE0gg6fved21qxXz3A9gyxOnzNmNipmVJSoXrWlRDmuJab5bxaiiwT2xA536guMmEPUuhMIhZpjhg2bmm3lWARj1wBVyorzj6LIftj2bxZ1X6GPZG/1TO73JtomXrNO519cAuG65tdfD4woDwMSLzHLErDlMPus0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by SN7PR11MB7041.namprd11.prod.outlook.com (2603:10b6:806:298::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:40:29 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:40:28 +0000
Message-ID: <5412401f-cd28-4b63-a106-e516baf1ebf4@intel.com>
Date: Mon, 21 Dec 2026 16:40:23 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-11-lukasz.laguna@intel.com>
 <20261221144853.onqflaaklvbxaska@intel.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <20261221144853.onqflaaklvbxaska@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0030.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34d::7) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|SN7PR11MB7041:EE_
X-MS-Office365-Filtering-Correlation-Id: dfd502b3-9a44-4129-5ef6-08df5f78bd0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261009221227099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: CoDHZN9AVdJeKzRt/6c/KcsyLv9smbLz6KbjgaK0TA8wPAIJ0vnLsS5YoCtbvVftmC0F89SNId+gcyAek+twAjlcL5r9/zvhr66sbLEKqAsrG1vGP0aaKbxSizSa9glTZNhuIpdS+B5IRUbTdDSG600Gz7OOrPYdOU3pACP2vRMj6osGvRmVetajLAsFmDOZu4inULvPnjC9/wp1RTgFPdzQKIAkW7tBE/ATJtirShsNz5INQDP3V+jCFGLbTJy1T9scLiVR42z+LKs2H7jC69WSOM6HCcgc4YoYBgsiH78p0rYqWiRBKB5TKAX+BCtH770ENmbJJM7b6FABRts6iyo4sdb0lguURzX78NmNDBv5uHX7Q4bg368sry8VPsUa8ArtwMfhklLUZElRR+Qlpkx+0dYsCAmi7Mc8lCJ0HNaI95WC+EEVebqTbMhSbQ+vt0ugF7YM2HF3oDDKoVYz6VJbBzLaydOTYj2w5DvdXe1E3jmITmYmZryt0JwMoGHICHP8MuhUp3JV+G4C5BRdH5nD41NoQ2Dbg7TdTB1VB71YdqTS8rYf9IVRckgMA0QdUlCgKnOZpVIIk08hpbIvvdI/B8qeZqJwCKVT235SIut1VSiAZoP+Qq0WU7DqZZys/xvmqq1t1UcroRYc0ok3KMao3L/jVRqV5QGQaVbjXSs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261009221227099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZUxjZWY4cytVZmhJcnUyS0xHZ2tMdWVCb1UzNDJIdUhPcnU2ZmJLdk0rY0Zn?=
 =?utf-8?B?NVJyRDJjWHdBUC81MFdsb2dBazJweFBmZUpmNlRycVI2VkEzeUdscEZ2MzNC?=
 =?utf-8?B?SGlvc1k2NWRpaHVId2twSVZURTU1UHJGajh4ZlBycUF0cFdWdFFnZGJsTHRK?=
 =?utf-8?B?UU1LTWQvckU1OE5OWTc4ckNZTVlyZGN1bEYrWjdmZjViY1doQzhrREllYlVB?=
 =?utf-8?B?QlEyTmZya0s2ZnBHQzBFbWYySXRsMHVuZXQwNzlvRG5PeDhqQWJiaHFPVEVi?=
 =?utf-8?B?cUx3dzAvWlRQYkNaazlZL1NUQVpFMFhud0tBRVI1U0dSVEFrdldITDQyL0FQ?=
 =?utf-8?B?YmtqUzVScy9Dc0JId29KOFFYZUZoTnpuL2Fvd1hPbGZ3Y3haR2RoK3BiTGtE?=
 =?utf-8?B?aWIrN1FHWFZpdW9YUFdMemsvR3BDYzVySDc2MENYWXAyaERUcmZzN2lXRENI?=
 =?utf-8?B?N2JUU2h5cjdVQzZxRDFCS0poRkVwdnRlUlhpQmV6eFVsUTROemJiWGVyWW11?=
 =?utf-8?B?Q1Z6b3FYY3cyL1VsUW1IVmwrKzlWelNnS3JLdXpVOVlnSnhVd05YbDRMcUZK?=
 =?utf-8?B?TERRZkhmc2YxM1Z0UTBQTUtGNDlTOG9RU3RkdFBMYm02OW1SaHNkVVFKVUh4?=
 =?utf-8?B?dEtKb1FhUnlRbkozOWpzT3M0UExFMUpkWHNZd1pLTHgrZ0lZdGpVUDlwaFl5?=
 =?utf-8?B?QjBkcUZXTkhMSjdWWGtscnJMd1VZNzhzRy9aYVRnQTdjVVZNWTJlTUVVYnVy?=
 =?utf-8?B?MERpQ3ByUWllKzh5TTNjYTFtQ1NDQWpsYkxPVHVkaWVScmI1Y0VoSHNmdFpH?=
 =?utf-8?B?N0hyOGw1dFc3MnlnZDR5ek5OTGc2aHdsUk9GbmdnZi9DNTRwUFB3Z0hmenBq?=
 =?utf-8?B?RTJRMGNYdlUrZmsrR2xvWXJjMzQvbThoYi9kM0ZBSzArZ1MydzM0MXBkTVpC?=
 =?utf-8?B?NzNYZEpVcXA5QUxEUlZLSzhhQVBpV05LU1JtWlhuNC9ycjhOMCt1WUZMUk9S?=
 =?utf-8?B?QitRY0ZobTdnYlhja3NhZEV5eGJKd0phTVIzUUcwSEpnMFE1ZERpV25jQmxQ?=
 =?utf-8?B?K3M2Mkg0L2tyamsvWGh1WC9VTDhHZnNkZ3dRRU9Ocm0xRmZUa3Njd2JzMGpw?=
 =?utf-8?B?T2g5UFlkTjJGL2VrZTNzekNiVGVhT0lROUNjMVdBakRXU1c0MFVGSE1QcGw2?=
 =?utf-8?B?dGxnWUZRbjNocndNM1E0L09BL1dYUXYzWVVwTGE3TDdYQlpLVnBsSU03WW56?=
 =?utf-8?B?SG0rejl0d0hENmNNc1RwcDV5amF0TjVuL1p0bi9NWnlmZDZULy9CLzcrN3I3?=
 =?utf-8?B?L2JLaEVUeUNpT21nTFFlYVNMckw2ZTF6RWx2a29nV3FBZkt1R2phWk13Yk00?=
 =?utf-8?B?VWRNM0hvbjVQbG1pUDFLVGxQblpLL09ReXdsMlUzbVpOM0pTU29DQ0pWMVFX?=
 =?utf-8?B?azMrMHAxQURSdWxnV3RTNHRpamdIUGRhQW5pbHU3ZEIwblI2cTRtcUxzL0p4?=
 =?utf-8?B?SHZmL1dlZ0swcjY5NG1IZG9lN2hLR2RKcmJxWVpoVVUvMlVydHlNTzIvOURk?=
 =?utf-8?B?QnFUeVFEK2cyK3V6Q0Z6UzV5bVplVkI3OUVkc1Q4ZVkxaWRYaktGUmgrbXJk?=
 =?utf-8?B?MVBGL2dncnFObkNRQ3JBSjlqYk1iL0xZQ25rWEc0K2IzNzRnTU1Ma3ZWaHRC?=
 =?utf-8?B?a3FDWlV4TGRKVTBSL1l2LzRzc1h0OWIvWFgxZmdzVHVBNVVsc0c5TEp3TStU?=
 =?utf-8?B?OTliOXhQUmh1OXBBSWE5QlpKVzM4S3dGenhqWkVjUzkwd0xTUEt0OU1aV0hW?=
 =?utf-8?B?SUdBTVVuVmVjbXZ3a01xazBIY2JTN3dzTzRrWlpDWTU0M3RuODhZd0xDTFk1?=
 =?utf-8?B?RFZ4UWNSanFZaUVmRHFaTHpNWWVPQXZiNXNZN1JKYi9EOW03L1NSSDN1RFl1?=
 =?utf-8?B?azQ4U1FLaXdlMkU1eFpKR0hIT3dEekROd2J0QW9HOU05UjNOeDI4NEN4cklm?=
 =?utf-8?B?RWlTZTFnbUV3bnNSdkNkTFFsOS96QnE5SXk2bGJjcmpleHZaVHdjZ2tWUjd0?=
 =?utf-8?B?TzJwNWVpSXlXeEhaQzBBQ2JuT0NsRDdVNEk4ZjhmNmFjSUNldy9kcWpwNkhC?=
 =?utf-8?B?VnVPR1p3NmhLL21mNm9NMENLZ1hBV0xFa3ZkRzg1LzZlcXlWcStySHdxRHVx?=
 =?utf-8?B?YVBVNGdGcnlmR0dBckhLL2RIZDJ5dkZhc0M2NW1VV1lJSzZoYVZMSDVsSUpw?=
 =?utf-8?B?Ukp2bUJxYXdCTWtZbmRHclFORkp4Y09rTTQwTlNjdkZxTUxSeFdialJNcWhp?=
 =?utf-8?B?cE9SaUgydWJ4cE1mSDZYL3VoYmUyeHc2WlFCWE5aVFNkNndiN3QyQT09?=
X-Exchange-RoutingPolicyChecked: lVmyoMwp/ozeR0Om6TrFih1soVzkN3lNTpb93WJR2gM6txKAyUZUcy9axjnkcUt+gulO1MDHsOuCowLJ7MhxhnMET9QH+JYxYypyElxU+3PLQSyqRRuIoYPDLQUPo3UNuC8JEd1NSosIOT2pjLBaC/PXBpNdeWLnCyRSavvoUCl8JANtmrmD4tiJ/i8ULh+dEC2pm5ePa6CcNSMLSYwQVGmYoDx/BFtntAwpraNmc+Qs5Hf2OKDJ2KNq73E0KIotJX2eYsC5d/ydXXeihUYclg7PzgBcUxLjn0blOKuyzBzu8hEQYye1BN1AwYoyux7yfgQKaPape0AA1UeHffpIag==
X-MS-Exchange-CrossTenant-Network-Message-Id: dfd502b3-9a44-4129-5ef6-08df5f78bd0d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:40:28.3827 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Npaq6ktrAnau37n+QKUl11v/KJv3Bd9B4p+LvXb8k+4VRMDm9eKUnVWzBqZ66JTThCMU6tBIXZHe3MJwn/AHyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7041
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


On 12/21/2026 15:48, Piotr Piórkowski wrote:
> Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:38:57 +0100]:
>> So far the VF rejected all relay requests sent by the PF. Add a VF
>> service that processes them, and use it to handle PF2VF_OFFLINE_PAGE.
>>
>> On PF2VF_OFFLINE_PAGE with the RESERVE flag, reserve the reported page
>> and reply with the retirement status: RETIRED if the page was reserved,
>> FAILED otherwise.
>>
>> Reporting PENDING is not supported. The page reservation helper returns
>> success both when the page is reserved immediately and when its
>> reservation is deferred, so the caller has no way to identify the
>> deferred case and the existing flow treats both as retired. Follow the
>> same approach on the VF.
>>
>> On PF2VF_OFFLINE_PAGE with the RESTORE flag, release the page reserved
>> in the VRAM manager, or cancel its reservation if it's still pending.
>> Reply with RESTORED, also if the page was not reserved, FAILED
>> otherwise.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> ---
>> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>>      Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
>> v3: Handle restoring pages
>>      Reject requests sent to the non-primary GT (Piotr)
>>      Treat wrong PFN as a malformed requests (Piotr)
>> ---
>>   drivers/gpu/drm/xe/Makefile                   |  1 +
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 89 +++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4 +
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 ++++++++++++
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 ++++
>>   drivers/gpu/drm/xe/xe_guc_relay.c             |  7 +-
>>   6 files changed, 171 insertions(+), 2 deletions(-)
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>>
>> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
>> index b669cdb4c976..a0533d1c4583 100644
>> --- a/drivers/gpu/drm/xe/Makefile
>> +++ b/drivers/gpu/drm/xe/Makefile
>> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>>   xe-y += \
>>   	xe_gt_sriov_vf.o \
>>   	xe_gt_sriov_vf_bad_pages.o \
>> +	xe_gt_sriov_vf_service.o \
>>   	xe_guc_relay.o \
>>   	xe_memirq.o \
>>   	xe_sriov.o \
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> index fadde0fa1eca..f5ea5b4e42d4 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> @@ -50,6 +50,24 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
>>   	return err;
>>   }
>>   
>> +/* Return: 0 on success, also if the page was not reserved, or a negative error code. */
>> +static int vf_restore_bad_page(struct xe_tile *tile, u32 pfn)
>> +{
>> +	struct xe_vram_region *vram = tile->mem.vram;
>> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
>> +	int err;
>> +
>> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
>> +	xe_tile_sriov_dbg_verbose(tile, "Restoring bad page %#x\n", pfn);
>> +
>> +	err = xe_ttm_vram_restore_page(tile_to_xe(tile),
>> +				       vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE));
>> +	if (unlikely(err))
>> +		xe_tile_sriov_notice(tile, "Failed to restore bad page %#x (%pe)\n",
>> +				     pfn, ERR_PTR(err));
>> +	return err;
>> +}
>> +
>>   /* Return: 0 on success or a negative error code on failure. */
>>   static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>>   {
>> @@ -143,3 +161,74 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>>   		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
>>   				ERR_PTR(err));
>>   }
>> +
>> +/**
>> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle PF2VF_OFFLINE_PAGE.
>> + * @gt: the &xe_gt that received the request
>> + * @msg: the PF2VF_OFFLINE_PAGE request message
>> + * @msg_len: length of the request message (in dwords)
>> + * @response: placeholder for the response message
>> + * @resp_size: length of the response message buffer (in dwords)
>> + *
>> + * Depending on the request flags, either reserve the bad page reported by the
>> + * PF and reply with the page retirement status, or release the page and reply
>> + * with the page restore status.
>> + *
>> + * This function is for VF use only.
>> + *
>> + * Return: length of the response message or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
>> +					     u32 *response, u32 resp_size)
>> +{
>> +	struct xe_device *xe = gt_to_xe(gt);
>> +	u32 status;
>> +	u32 flags;
>> +	u32 pfn;
>> +	int err;
>> +
>> +	/* this action is available from ABI 1.1 */
>> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
>> +		return -EACCES;
>> +
>> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
>> +		return -EMSGSIZE;
>> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
>> +		return -EPROTO;
>> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
>> +		return -EINVAL;
>> +
>> +	flags = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, msg[0]);
>> +	if (unlikely(flags & ~(PF2VF_OFFLINE_PAGE_FLAG_RESERVE |
>> +			       PF2VF_OFFLINE_PAGE_FLAG_RESTORE)))
>> +		return -EPFNOSUPPORT;
>> +	if (unlikely(flags != PF2VF_OFFLINE_PAGE_FLAG_RESERVE &&
>> +		     flags != PF2VF_OFFLINE_PAGE_FLAG_RESTORE))
>> +		return -EPROTO;
>> +
>> +	if (unlikely(!xe_gt_is_main_type(gt)))
>> +		return -EPROTO;
>> +
>> +	if (unlikely(!IS_DGFX(xe)))
>> +		return -EOPNOTSUPP;
> Nit: please check IS_DGFX(xe) and xe_gt_is_main_type(gt) before flags, so we
> always return -EOPNOTSUPP / -EPROTO on unsupported platforms or media GT.

OK, makes sense.

>> +
>> +	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, msg[1]);
>> +	if (unlikely(!vf_is_valid_pfn(gt_to_tile(gt), pfn)))
>> +		return -ERANGE;
>> +
>> +	if (flags == PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
>> +		err = vf_reserve_bad_page(gt_to_tile(gt), pfn);
>> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
>> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
>> +	} else {
>> +		err = vf_restore_bad_page(gt_to_tile(gt), pfn);
>> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
>> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
>> +	}
>> +
> At VF init, PF can send RESTORE for page X right after replying to the
> initial bad-pages query. If the relay worker handles RESTORE before the
> init thread reserves X, VF replies RESTORED and then reserves X forever.
> Maybe we should we protect both paths with a lock?

Do you think it's worth introducing a lock for such an unlikely scenario 
that doesn't lead to any severe issue?

1. We leak the page only until the next query, not forever.
2. In the worst case, the VF won't use one healthy page. It never ends 
up using a bad page.

> Piotr
>
>
>> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
>> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
>> +		      FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
>> +
>> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> index c62ab3e880ad..b854970a1e54 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> @@ -6,8 +6,12 @@
>>   #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>>   #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>>   
>> +#include <linux/types.h>
>> +
>>   struct xe_gt;
>>   
>>   void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
>> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
>> +					     u32 *response, u32 resp_size);
>>   
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> new file mode 100644
>> index 000000000000..3a10bf4e061f
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> @@ -0,0 +1,56 @@
>> +// SPDX-License-Identifier: MIT
>> +/*
>> + * Copyright © 2026 Intel Corporation
>> + */
>> +
>> +#include <linux/bitfield.h>
>> +
>> +#include "abi/guc_relay_actions_abi.h"
>> +
>> +#include "xe_assert.h"
>> +#include "xe_device.h"
>> +#include "xe_gt_sriov_printk.h"
>> +#include "xe_gt_sriov_vf_bad_pages.h"
>> +#include "xe_gt_sriov_vf_service.h"
>> +#include "xe_sriov.h"
>> +
>> +/**
>> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV request message from the PF.
>> + * @gt: the &xe_gt that received the request
>> + * @msg: request message
>> + * @msg_len: length of the request message (in dwords)
>> + * @response: placeholder for the response message
>> + * @resp_size: length of the response message buffer (in dwords)
>> + *
>> + * This function processes `Relay Message`_ request from the PF.
>> + *
>> + * This function is for VF use only.
>> + *
>> + * Return: length of the response message or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
>> +					   u32 *response, u32 resp_size)
>> +{
>> +	u32 action, data __maybe_unused;
>> +	int ret;
>> +
>> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
>> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_REQUEST);
>> +
>> +	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
>> +	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
>> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n", action, data);
>> +
>> +	switch (action) {
>> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
>> +		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg, msg_len,
>> +							       response, resp_size);
>> +		break;
>> +	default:
>> +		ret = -EOPNOTSUPP;
>> +		break;
>> +	}
>> +
>> +	return ret;
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> new file mode 100644
>> index 000000000000..d2a0864c234e
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> @@ -0,0 +1,16 @@
>> +/* SPDX-License-Identifier: MIT */
>> +/*
>> + * Copyright © 2026 Intel Corporation
>> + */
>> +
>> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
>> +#define _XE_GT_SRIOV_VF_SERVICE_H_
>> +
>> +#include <linux/types.h>
>> +
>> +struct xe_gt;
>> +
>> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
>> +					   u32 *response, u32 resp_size);
>> +
>> +#endif
>> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
>> index 6a1be6f8dd57..3bc051d0d655 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
>> @@ -21,6 +21,7 @@
>>   #include "xe_device_types.h"
>>   #include "xe_gt_sriov_printk.h"
>>   #include "xe_gt_sriov_pf_service.h"
>> +#include "xe_gt_sriov_vf_service.h"
>>   #include "xe_guc.h"
>>   #include "xe_guc_ct.h"
>>   #include "xe_guc_hxg_helpers.h"
>> @@ -698,10 +699,12 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
>>   	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>>   	relay_assert(relay, guc_hxg_type_is_action(type));
>>   
>> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
>> -		if (type == GUC_HXG_TYPE_REQUEST)
>> +	if (type == GUC_HXG_TYPE_REQUEST) {
>> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>>   			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
>>   								     response, size);
>> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
>> +			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);
>>   		else
>>   			ret = -EOPNOTSUPP;
>>   	} else {
>> -- 
>> 2.43.0
>>
