Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F5B606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O6OtYeu1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52FCB10E736;
	Thu,  3 Dec 2026 13:28:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84DD110E736
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 13:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796304481; x=1827840481;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=UW/yulVRLjVoF2QogtbvgS8Lh1VS1T/zAJkJyrG6PUY=;
 b=O6OtYeu1szMt8bMg4X+J6Aid9wxAtRFyduafbVBxXuIU/drHH/B324Au
 vskIQrXeZH0g8ApGIwYKyCjDLS0PfcGR5otHqtAYJkBTFifNBgEcwlphI
 v2dMB8AVY+/SiGc7HZ1haDiimOUMbkLt4yi3AeXkNBsCDPKgb8+hXMtIi
 RnNAZJOnv7J0//79e6hB6OE+TDHShzNifyRbVKg7mfMFg8frlCGafL+t3
 xMu6425bPL271rP17MVqxe4mJwpeIcAWf3U5A63VeJ0XQ4muSkqiZHumc
 L2kupIycyPpS/2eDEwPtjOBU+26AjBZmHs5sXoPILTRedW3quhg11ZT0O w==;
X-CSE-ConnectionGUID: iwe55z2bQ3augrvT8cS63Q==
X-CSE-MsgGUID: jMLSDdP4RsacBvpqQgi9UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5145254"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5145254"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:27:28 -0800
X-CSE-ConnectionGUID: Oa/e0FLHQDyC4BDd3jQOKA==
X-CSE-MsgGUID: d4vf7GZTTm6cZcZ0m2SIMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13883965"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:27:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:27:26 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:27:26 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:27:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GF0cO4ftqjxorjWrECD4MU+XZd22ncleaduFtGzIveH+Z/7mZY+iuqk4/BGHBCAQWtiwj/c5vE8y/OzBXNWC/2kp4nKyLd0FMbfJ6Qe8orZ9BFsnV2kdEo/HM3gOduglhy6HnxOcNy9G/s1AFhCLIRcJkLpkhmEiwnz7iQNG5IFMVVMm3A/m1ziiVFzSK3MKefafIPUf0hhwLAqekngOIlLzPqIi2gfEpVSovr/AMIZa5xMqMKUs/P0YHroKKsYOyLuhRM0Xf/zzMNc751rG2RD3BPuDlZMDytZtUyBFaPSMCCxkJQYIkb3kT+7HgWjZZFzP9oPrgGud4iCuuH6IJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UW/yulVRLjVoF2QogtbvgS8Lh1VS1T/zAJkJyrG6PUY=;
 b=pJu/KAPtG13WSeCxTm38c+V8j5LzoYDldc1lQjL5QhgXDB8KlWvJQgvcfWK1O4CSTFAVGQ+6EdyvVF1kqITbqMIKgk0YO4YVH0hziBFP0JnvG1yAARZSh6XJcQO/fZ6lwCXtqz+L9FiyTTFnY1pQLqO4s2SxeOwp2D7gUv3mJyPh65xWX6zk1Sq6aV9DQmOzS7AiaytaBn0pWjZL75idvShNDOESpWBY7S7aRhuzCsUeeRxtFEdjGguR+e3i+f+3q9Gny0ELMq5pBwdH0VDGOLLxNqvvm+P4MtWRCED6g52YU9+TlSu4/mCWspS+3Vfwrbdl/PYUARaCh5N5qN8YvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 CO1PR11MB4866.namprd11.prod.outlook.com (2603:10b6:303:91::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Thu, 3 Dec 2026 13:27:25 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 13:27:24 +0000
Message-ID: <073be648-0779-40d3-8f69-518bcbf9e9d5@intel.com>
Date: Thu, 3 Dec 2026 18:57:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/xe/ras: Suppress reports for repeated DB-ECC
 errors
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261203103632.2379654-5-mallesh.koujalagi@intel.com>
 <20261203103632.2379654-8-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261203103632.2379654-8-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0001.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::14) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|CO1PR11MB4866:EE_
X-MS-Office365-Filtering-Correlation-Id: 857df7d4-02b9-482d-3f60-08df51412aea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|261009221227099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 82za/1nVxBqE5oduRYStKm/tKRfZLrbRwF01ejsf1aQX50dx80zvRxl7Gud0pkFJa20HU9sp/jYH8xg4e1TQpByAPH4U5YSD8sRciVTHSkbYhCVUOn23QkB2JCiCwoKmwK4UEx2BPpW5UX78DoaNt+TNE+d9jH0lcTXHh9E89oX02hSjtgiLmi+UGv43y8Q3Fi4hXaAeQdG3KuVtB+cB1mZ9cHWlyNdBPkEyGkmPAbYKVEo6yTJcb0TRS4Ei6UvTfF4Vbr3tWoI8w/QlHXqSSHdd/gu00vGAtlQ3mclhznWJLIo30lAn1dxKprTm5rXwKsMOGt26bvVvH0f6RbmxUt7/GSvjh8Sy27a4H9EsxZ7yWwCXkuPSduGgYEupa7KEN5IQeM63Irtk0UvoCqxJpkrHfQCozNZr5ntUm0LtUe2kfPL9ZkxZFnX/zk+cZ9P/J/KSCcbwbezCiukWacoHU9+2IzQtqMpt/q9VrogChLdyGKEIVbaNsPdNc03jg1i7wFGI/fJepm74OSJO910QNMEdUSc7CmAPbPnSrY57DXNiCXeCNF/i2MbhzR/yBRwSwTpPH7F0p7Q/7+XN9L2uSDvmo3xrfn3i6N8NR6YiezynkdDtgADfETN5Ic+38wNQMedJoxCm1kQwvZg851yjlpAay3KXxlBd+Z1nON8ZRfc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0IvWGZkWmpXOUI3MmNrRTB6di9NYlVuMjhseDhoZG0yZTFsVWZ5aVRlNTR0?=
 =?utf-8?B?WGdSaWhMNlhLd1htbnhvclVzSGpTSXFGNit1aFJnYkJYR3RxY0pVUmtXMk1k?=
 =?utf-8?B?RFU1TXpzT01seW4veVk1eDRJckhYQ0RzeTJpbU84eTgyRVNpSXkvKzYydmdM?=
 =?utf-8?B?bmo5akpjcjd3c0VqS2tlUFc2clVGSjdqR1M3ZUJpcm5mYm1ESTc3MTdsZC9F?=
 =?utf-8?B?NXVjZ1NuRmVwazlHQjM4UHBIWWVLU0FPTmcrR3FkMXFmaTl3bnIwVXdVaWxq?=
 =?utf-8?B?eWhWK2VrZmYwK0VZbmZveHFKQWpURmpuNDJpMkxXRzFQZE44MHp2Yk1uaUtY?=
 =?utf-8?B?RC9POTBuMmhhWVY0VUNSakx5cG1ZdVBtT0FQSE5XRGtRNkQ0ZC9adVk4WEdr?=
 =?utf-8?B?QXFoMzVnK0ZRQ1dnVFZCSnBrczhMYnBrMVVSUmhmb1JubHk3bEg3dFN2Ty96?=
 =?utf-8?B?QlBjTVprWHRHTnZTeFRZdnZVV2RwTElwY1k2YXJiak5oQUhidmt1MUprQkZF?=
 =?utf-8?B?dS9BTkY2cytHUERMME5wTjAzQ0xtRm1KWHNGRkR6RWt6OGNCU2JIWXpCTlVw?=
 =?utf-8?B?eTgxbnJjZldQdmJEbzQ0cDV0N2JXYTRnd05EZUpJcFBHZEsyazhiN1phekVm?=
 =?utf-8?B?andQV2tLcmlVRW9lQU9xSzl0aEY2YVNtSXBnWS9BRnQ3UFlLOWlaZFp6RVdo?=
 =?utf-8?B?RnJ2S2FGV0JxajFGaUNmOTlIN2lRWkExVnZNL0cyc3ZYcDNVR1FYU0V3US9x?=
 =?utf-8?B?dUxwOXBGNm14dWpFWnF2ZjhvRlZFVG1SVWdET2FCMHU1ZGlJN25lLzRWLzBt?=
 =?utf-8?B?ai9obks0aE1ydU5QaENEQjlEODhkL2UrSlp2NWV2SjZkRENwZ3czcXVQWWkw?=
 =?utf-8?B?WERNRStLN3M3bUdFQ3JqclZLaGpMTXV3clEvR2M1YlZwMXhLcnNxQThUdFJJ?=
 =?utf-8?B?Sk9lcDFZUmc2eFZQTCs1VUdnUW5zdXEwK2VDalMzZ1pFL3FIYlorbFlsbzBS?=
 =?utf-8?B?enNzbGVQQUpYMmVmZVhQUFkxbzhxcStNV3hWaHBlMmIrcndITTFNSm92Wm9l?=
 =?utf-8?B?aU5qckhDdW5oNjIzVUt0Y0E1RUpnL2hOWDB4NmNRakQxcnhrOWFBZUVscFVh?=
 =?utf-8?B?eHpyOC9nUlpDK2lYMEU2L29meVVYYmh6SVdpQXFrWE5xOHJ1Um92TmgzQnpG?=
 =?utf-8?B?SllBeTdKSlVTdlMxbFZhVFV1aUUveUhLS1pNWE5RZzhRamhhVmlSTFRhVXpW?=
 =?utf-8?B?RzNUMFJ5MytuSDRkUHo3enQrZ3k4MU02a1R5aDBPQ2QvNDNHTUZaOThXN2dS?=
 =?utf-8?B?RnBRNEoydzdpbXRGQ0V1bXNuUkZSNGt3Q1BYZmRJNy96SWhJOHV2T0VSS1dX?=
 =?utf-8?B?bWgwNFdxWlU3V1p0UU44MVRXa25jNjJqbys2bVZ6NG85TklJQzZBZ0ExUldy?=
 =?utf-8?B?bnp2U1ZQd0xWelhMM3lPWHY5RmxqcjNyeHZKdjAxQzdySm1LRHpsblJmYkR3?=
 =?utf-8?B?d0VEZnRHaXRGTkREdHUrd3h5U1ZHTllQYVRmdFVyaEl1M3pGR1dQWnFjdFdy?=
 =?utf-8?B?cG5DaXppd3duR2YvTEFzdm1sRHlDUTBadVlvK2dsaVdBV3FvcXBQcUdnYTlG?=
 =?utf-8?B?ditXb2NKd2pJQkt0allvWnpPM2ZBQmNPeDc0cTEyWml5YWN3UlJSVS8rK0Nq?=
 =?utf-8?B?MmRyaW41TE42bER5b1loOHlkNERKeWNFN3A4ODRMOGszNitMV0FaYVlkb2Z1?=
 =?utf-8?B?TkpyalNuWTBodDFxK3BsT1Z5WFh2Zy83QmVkcXlMMXg2c2hSMHVWWmVmZzV4?=
 =?utf-8?B?TXBQTEZoYlNlWXV0RTUrZHNCRHk4RExNdFF0Y0QwV21wWjF5bnRQK2tsZzJZ?=
 =?utf-8?B?UDhYM1AzdUYvVXNCR2VwMExXS1h1WWw1a3luWmhyQ0ZWYTR5d3ZDSHRTWFYz?=
 =?utf-8?B?YTg1YWVLSk45RVhSalJVTTdjWnMwVzdPTkNpNVZwcjExc2d4M2FBQlpmS3BE?=
 =?utf-8?B?Y3VmcmdPSnVwZ1FWT0hWTjRVVnlaQmtJNHJuT3ZIYXpzQWdmY2tUclNVb3hG?=
 =?utf-8?B?TktZUWlkUmIvRjgwNlc0dnBSei9KOTl5TmY2U0V4aGVUYndZYmU0Zk41QjAw?=
 =?utf-8?B?SmJvVWxrUDFsZGxmOGdSVW95RnovckVYZTIrMmtnckpXTHVkNDZOd0lHSkZx?=
 =?utf-8?B?dy9tSHJPSExsclNydlFTajM0M2swVjJIRUtmeVQ4YTdGKzdiaEZ1UjBnUHQ5?=
 =?utf-8?B?blFkRWdVelNMbWtuVVJsYlJZbExydVNvWW41akRkYmh6d3RjdG1udkNyNFh2?=
 =?utf-8?B?QTBMVUdZdGc3bGZweWJjMWFCL0R0allQS0tyemd1NWxkS1dpZlk3QT09?=
X-Exchange-RoutingPolicyChecked: AzYBW6TFS1j9NHAqszQXp1XTNAH8bhbHPGVxWR8jlgmCSMwvK0EbHrNuuKlCQgZQ3CR7jMXaOO5gRagAdkgTXtwwzI0q6EiiZzcb1X21p5tWsikieHZnhw1iBWt5h+jFN+Vince1UYxwd7yY6h62y9i1SiFfFZ0wamy0I3b433AhJBkhdBenDtIDIItJ/mExlIA93cmyZrH+QpFj2D5CLopFKlDxYW5Z5s/OD94dah6muab1yUU817fo8QpyTGz7N4yirF+oTvIRk8OQ7KhpseZMrbZrPkPJ1qhy/klcw4Ii2glPkeRhDckBWUIH8O7QV+wx87JzkgBMlOws7beVPQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 857df7d4-02b9-482d-3f60-08df51412aea
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:27:24.6330 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7ZfQ8ARtnD/qG4A88Li58sVyBg0uPpuoxzikFpIldHtObv3zkfx6l3npZ6ju2WLrGmEnp+0LgSPuqBttZznKSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4866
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03-12-2026 16:06, Mallesh Koujalagi wrote:
> Repeated DB-ECC errors can be reported for pages that have already been
> hard-offlined. Such errors are not actionable, but they still generate
> log messages, error events, and CPER records.
>
> Skip reporting when a repeated error on a hard-offlined page is handled
> successfully. Continue reporting when page offlining is disabled or
> error handling fails.
>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
> v2:
> - Remove info log from xe_ras_process_errors(). (Riana)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 39 +++++++++++++++++++++++--------------
>   1 file changed, 24 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index df1e3901b4e0..645ff6363444 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -654,12 +654,16 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
>   	return XE_RAS_RECOVERY_ACTION_RESET;
>   }
>   
> -static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
> +static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr,
> +				      bool *quiet)
>   {
>   	struct xe_ras_memory_error *info = (void *)arr->details;
>   	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> +	bool recurrent;
>   	int ret;
>   
> +	*quiet = false;

you are already setting quiet to false in caller.

> +
>   	/*
>   	 * For memory errors, the recovery action depends on the error category
>   	 *
> @@ -694,11 +698,18 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			break;
>   		}
>   
> +		/* Check if the page was already hard-offlined */
> +		recurrent = xe_ras_get_enable_vram_page_offline(xe) &&
> +			    page_is_hard_offlined(xe, info->sw_address);

Afaiu, address will be added to the list only if page offlining is enabled.
First check is unnecessary

>   		ret = handle_page_offline(xe, info->sw_address, true);
> -		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> -			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> -			    "Double-bit ECC error detected at sw address 0x%llx\n",
> -			    info->sw_address);

Please move this log to handle_page offline as mentioned in previous rev

> +
> +		/* Suppress reporting for repeated errors on hard-offlined pages */
> +		*quiet = recurrent && !ret;
> +		if (!*quiet)
> +			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> +				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> +				    "Double-bit ECC error detected at sw address 0x%llx\n",
> +				    info->sw_address);
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
> @@ -892,6 +903,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   			struct xe_ras_error_array *arr = &response.arr[i];
>   			enum xe_ras_recovery_action action;
>   			u8 component, severity;
> +			bool quiet = false;
>   
>   			component = arr->counter.common.component;
>   			severity = arr->counter.common.severity;
> @@ -899,15 +911,6 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   			if (!ras_counter_is_valid(xe, &arr->counter))
>   				continue;
>   
> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> -				sev_to_str(severity));
> -
> -			/* Send event once per component */
> -			if (!(sent & BIT(component))) {
> -				sent |= BIT(component);
> -				ras_send_error_event(xe, severity, component);
> -			}
> -
>   			switch (component) {
>   			case XE_RAS_COMP_CORE_COMPUTE:
>   				action = handle_core_compute_errors(xe, arr);
> @@ -916,7 +919,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   				action = handle_soc_internal_errors(xe, arr);
>   				break;
>   			case XE_RAS_COMP_DEVICE_MEMORY:
> -				action = handle_device_memory_errors(xe, arr);
> +				action = handle_device_memory_errors(xe, arr, &quiet);
>   				break;
>   			case XE_RAS_COMP_FABRIC:
>   				xe_log_comp(xe, ras_sev_to_cper_sev(severity), FABRIC,
> @@ -929,6 +932,12 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   				break;
>   			}
>   
> +			/* Send event once per component, except for quiet repeats */
> +			if (!quiet && !(sent & BIT(component))) {
> +				sent |= BIT(component);
> +				ras_send_error_event(xe, severity, component);
> +			}

As mentioned in previous revision and offline discussion. This is not 
right. It will skip event for other errors
like Punit or CSC since error_event has wedge check.

Maybe you should move the error event to per-class handlers like cper

Thanks
Riana

> +
>   			/* Process and log all errors and then trigger highest recovery action */
>   			if (action > final_action)
>   				final_action = action;
