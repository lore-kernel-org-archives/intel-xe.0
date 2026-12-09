Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFEF606A320
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 04:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BWrPVkhL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F29910E4F8;
	Wed,  9 Dec 2026 04:37:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0561B10E4F1;
 Wed,  9 Dec 2026 04:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796791022; x=1828327022;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=k4tYuw9XjzLfkLLVMNjtnq7xG65ubTrnqMZnAyuZz20=;
 b=BWrPVkhLhvDzOKz5iYRmwtO1hb/jilvxARWRQEeT1336lhC6lhNsHEwO
 ha9Txi++9WHm5CRp3immB/wjfMU5l72gcJ5STpaKQVomNulkwYYiM0Xw4
 n444rJj09IZHsanBuIOaJTaIHEW75CRNYlQ+aFwq2Y3RBYiGBLP9wD6wr
 P8q8f1S1X0dZyrKiSLBqdHHLCUhlw7kTPX3V7Q5lMm47eJYhlXFTiZbbY
 lxSPP/I1134bAg8FXcmJCaqvM6sjxbJkeV1h6ZDVlv+MDhYVRp9S6AGsD
 fm1ctWlFRd2/8jGAPfBBFK0mZPzdHLPfFRCv0vtMzSAwNGqx4Aku8d4SF w==;
X-CSE-ConnectionGUID: Ll+8wHyHQV2CAWEe2IqtJA==
X-CSE-MsgGUID: lcXQSP59RHWffEg9xkLx9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5656014"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5656014"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 20:37:02 -0800
X-CSE-ConnectionGUID: PcQTk5mySwGqAazh4UlR/w==
X-CSE-MsgGUID: G1ZoxRiwSVeYg6sW8PYjSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15061517"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 20:37:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 20:37:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 20:37:00 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 20:37:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gAig+Gz2fxTh/uPlEr8DEipeINTQ5TH67TqHY+mrF131cIThXrQ8WLXxpRWkoRO9xTCiYJIxvB9tGHKjo0Qqk5ie60Q9hhp0jJTlf2JkA1FGOh27GxagdEOep4TxtDPxpQy+uDfHqy2TFSH0WFGJtaRbc4Kt49fg+sCATIrMFS/jGHQuBXWJvkoFOLcm+z7VrOkxwrUjEE3YuQQtKr9AO2fAOBPugk5bBz8Gqkhqt/KpdRM7aUeCAW2ei++SgNzmGOEGDjdkN8c82q3srIRu+j7cYp4WsRjHnbZ3cK9/yFpZiaRXmBBFbn7+oiKH+gIv57S2AboLrZTuhx8trPeK2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k4tYuw9XjzLfkLLVMNjtnq7xG65ubTrnqMZnAyuZz20=;
 b=T0SitM3Z+axKabJ5Dn9F/y4gZA1yPt18Hw7T3CBD9IsfbhdTQ+dNCKexajU+Ukix2EeTQs6Rx80wCZAsoMx5/g4f7ji/1GaUDX947zOa1X5hBSVwgpDmU0W/UZkwZr+5A4oVFrL80u6NMYmRN9775Wle8QqR8d7WdCwtMlJ4uHbMhm/wYoUF5BpAtEAvVv89I7hMMKCu2ffNp1D9ziNNRc56RM8xvhkX05UIr8I48WCAGdP75x4u3gnIFiIr9SaHyR+A2be/MUUveZ22FVcCpEqtKkobQfvaF4pZDGrYXlm9TAw+K/egNRmUzI6Vtp6rc0/M2Iji4o0fpnj7rnhtMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH0PR11MB7524.namprd11.prod.outlook.com
 (2603:10b6:510:281::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 04:36:58 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:36:58 +0000
Message-ID: <0341a923-9fbf-4857-bc23-6230889a03fc@intel.com>
Date: Wed, 9 Dec 2026 10:06:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/17] drm/i915/display: Read out and verify pipelock
 state
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-8-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261209025429.2998691-8-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0270.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::8) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH0PR11MB7524:EE_
X-MS-Office365-Filtering-Correlation-Id: de513e71-6aa6-441f-cf87-08df55ae0f36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261022105027099003|261021123027099003|261026121527099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|10067099003|261009223027099003|4143699003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: Q7zhUoc3hNG1dN4QeBQ6WNDFwaXUik+8PtNl/W2aTiK228A4ARihSdKNZ3C9TKbtBTQhpmDM9oRZg/KG9lV+194v2NC9JU9eid/MCeO0svMNwVvJe1eHcdkcrQqXLoZeJaMSKbuwm9lOrOMMcWFdUkI0YVFqMh/d477bD0yAJiNK0VcnRzqievyPLVEpOJmpp2IbMbESffy7wqBNzXHiI5H0FUo+DZWY/g0UDWA4qo2vQpmGQxRL47jEXG+WdTmqayk9m9Pz/5sRM2AcLLDdQshRB6FJ+sNkcSeUNU+X895A23/df3pBVE1USp+EqkdzBKsxa8cBDatlQMPkN2E5t3TMN/Xf/3RY2L+Yr7F/BMaMV1sP4WH1erX/cawx5Qjmcax0X+kM19cF0HWqvYoHjtMTrzyLMSh4DVZbg3TaK0xuQmTRuo1WLt8XXZCWq0iaamMkfdLBpw2ptFRapKp/WLXw98K1s3KYzkSWHQfX7buRx5MQ7/wUpCLABph7QphcM0SIgGiP1FEsnuwoiDk7V2BqhRi0CRiV9QDl5P7ROx+6sYiuegluVIdPe8VJWwJCvmn3H8Dq5BnRsq7cgWbTyxRuxM4HEGfKnrHxHr5yUoTcXjNbY8qzi/W/+/p34DK06hiYgzN3HgjZrxKUOBNIAo2w3mNaqikW04SAEJsVQSc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N29qVVRTbkpWU1dObFFRSjQxT1llM3g2UG9Gb2oybnQyeVJjWFBTM0ZzbEkr?=
 =?utf-8?B?OXZYYXBjU0RmSTJxTmx4am9OM0M2bEhteVdWVlhYUkdSUUQ1WVhnc2pNWUNM?=
 =?utf-8?B?NTNnVnZIa09FWFpiV2tLSUl1WFg4LzgwZGFtYmI3ZDNValY1RUZ0bERTU1Zk?=
 =?utf-8?B?WGxzdjlKdlladnVnKzhpb2ExRGhMOVc2OU9kZ1o0NFJOZ0J3SmFqdStpREdC?=
 =?utf-8?B?bG5xMWZBK09wL2J5dnRHeWZnbExJSXNFOUM4b3g1TDFVcWRZd1V5OHVxc0ZK?=
 =?utf-8?B?ZHB6Zi80OTg1bjJiWHp0RTE2RFVLTVpmTzBwQzFaRkNEMXlCaDZuUUZWQTdN?=
 =?utf-8?B?KzVnNlk5Q2ZjSWRvdWZ2Z0I0YURkNnovdWl1aVJBcVhCQ3ZCQ0dHL3YzV3Jh?=
 =?utf-8?B?UG9rQUIyYzZURUEvclN3blBnOG5lYUlEOWNBU1dPeHFBNW04YU9xejRlNWww?=
 =?utf-8?B?a2dRaVdDekFPTEFReEJZQlpLKzVSbzI5cm54WmRZUlhjUTBid0hIRjNVaE0w?=
 =?utf-8?B?SSsrdTlCV3FwcFdmV2FVQVpQNG0vNHNrTnRrbnNMZnN5ak4yTkJwdWpoWDM2?=
 =?utf-8?B?cTA2RjBhRndWVHVCSUU4YjlmUjAzZFlZT1d5RDJZUDZJMnNUNWJqM2g3cGVE?=
 =?utf-8?B?Qjd5SVB6dU9ybWtVSmNaUHoyWWxOTkVJd3drL0FUTG4zN3pZR0JWVXRleG1N?=
 =?utf-8?B?QTdkejdDQzVKVnVvcGYzMEtSRHkwRW9YWU9lUXVPL1JFOFFRQUhjcnpVdDdV?=
 =?utf-8?B?d1gvenNvMC96YVVXTWIzNksvcVZmcEl0SVJwM0RTN241ZCtBY1p6eVp6T0Z1?=
 =?utf-8?B?REF2amNXQUFPa0ZxRkIyT2liR2RtZk5xblBKc2ozNWRDSVpaZlV5MEx6K1Bh?=
 =?utf-8?B?UlZTdTZQWkQvdXNVNWZPZHllZ0M2a2pRc01ZK3lBd1J3RW14N3lBSXdSRzJE?=
 =?utf-8?B?RHBxNHBlMWZkQXZSbUJSYlpSSXpITnBQNDZOSVFkQ3BNRlZ2Nllnem9JWmcr?=
 =?utf-8?B?ZlRCZGV6ZGs3Zkh1T3JkYzdPb2ZHL1NIMW1GMmhDT0JudGVWMVkyYlpycFRs?=
 =?utf-8?B?QjJvT2lXOElmaFZteHVMRFk1WGtNbEpOUkJQeUtmSCtZRDlkWDdWYXR6Mnln?=
 =?utf-8?B?OG5TS09ZbHNTOHZrZlBwcmlvcWNzMGpnWndzbUlWVHJMME1LemFJWHN0Nmk3?=
 =?utf-8?B?eGNqWEJoVGY5ZUhPcUtORjBPVjY3L0YyUHdVUzVyNnZYTXlFbnhhYmFDWGEr?=
 =?utf-8?B?QW0vRi9xVXJPaDFtdG90Y1d1RDBGTEN4dFZoMWMzeTdWd3IvQ3JVRDVmSTFT?=
 =?utf-8?B?RjZLK2xibkJRSmFpenVJZHJudzZnb2ZDcDN6SkZBRUxXWGdHMkloYk9nS0Y0?=
 =?utf-8?B?UzUrV2ZnQjkwQXR5QVorS3pJZCs4ZjV5Tk9UaFIzeG5hRmd3ZlBsKzFnNTBZ?=
 =?utf-8?B?TVNOanVEd1dSbS9NRkV5aUVvazd0cExFUjI3RFJjODZEVmFFSkIwL2V2UWV1?=
 =?utf-8?B?NEhVOWVIeGlLNWtlZDBhNHRLVmhseHN3VEZaeHFMMEx0NTZYK1VOQWh0OENq?=
 =?utf-8?B?Nzg3NkNUMEVSQWwxU29OWXBXQ1ErWlllRFE5MmlwQXRiUmpSOTN3T3RlWDBk?=
 =?utf-8?B?Q293dU51aERsNnllWlZlTzZGZ2FmcnFveThNT2UwUFlUSWVVTGtZa3BoRzJ4?=
 =?utf-8?B?d20rRTBsd3UyZTdDVlNkWU5hN3FyaVh1WnB5Q0ZBaSs5WldocTRqYzM1cHI1?=
 =?utf-8?B?WTViU25BZ2xDYlpJWnE5WXFaZlJnTlZ5ZmhRSnpvaWhBRnFCOHBoTVJSLzJo?=
 =?utf-8?B?dkkvNXByR2RINGwxQmU2emhUQlRUNXVpOXZ2MEQwT1dVeXFCTFB6MlJVRjgx?=
 =?utf-8?B?VUkvbGpZa2ZQWVVPbnJkZXJsblkvalpKZlRyTVRqL3I4a0Eva0xCZzN5QmJ2?=
 =?utf-8?B?SDM0Ritya1MyOXZqZUNwdmFoVG1xRGJVV2FTTXpvamY1SzFHYjBGUi85bmlm?=
 =?utf-8?B?NHNLcUNNMmJjbE9CT2JRa2VDTXRBNGxKcmgyWkhrZU93K3d4bVc5Yzk2M2xs?=
 =?utf-8?B?bEpqR3JLM0svb244UHp2MjhoejNRYzBEMXBWcEdPUUFHcldzVXR0T0YvaVNU?=
 =?utf-8?B?WjRVTHJ6azY5b0RWWE9jMTZRSGtLOTNadmN0akpKV2NQempVbXV3RnlJK2Ja?=
 =?utf-8?B?ZDZMcXE4SGxyODZ6Rnp2UEtlUjY2QzdnTDJyUFZ6VDNEVFlFUXZsMTR2a1B4?=
 =?utf-8?B?SFY0djlWQmFpeGtPSTdvdXhjN2lsaDBWUlhtc0hXQUlNWDNDeDEwZm9LdCtP?=
 =?utf-8?B?WWZOcmxWbDNqeis4eTc1VnJZWGc1US9nQ1IvRU15MUhobit3dzNPS09HMFJU?=
 =?utf-8?Q?Qztz8m9VAiP1W/NE=3D?=
X-Exchange-RoutingPolicyChecked: hWreBY17FrV81mC0o4CYH0o1TGx8tkBtmGrqc4z7qrLeT250KPuJAwyp/LyogWPcrsDO+wsySt51qwScsfL8OJBFNR3ZHqGr/73QOaX2SANNurEyVqNLg4IXewWF6JXLe/JyJJsu0uRoqpNb2AAmbA6tEXCjX5sAX2tLCzUwx7UJb1wp5zjM81tD2WMetMe6MCg932FiKegLEXzJ25Yh5zdTP3XIR0i5QeyL1wPGq8gbcezP11WBeetyrqHlfy6Qh2Q3nVJ6J4H4hPBEStSIAAC5eveUUpbtra9gELcswu1uuYFWFNNppkjLJ086ufZXJbN+xpMWDoGBY5TLFrRjOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: de513e71-6aa6-441f-cf87-08df55ae0f36
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:36:58.1111 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OkUJL0Msdwkniwk3fXRrkWo652xsczypjY19OuM8bck56wYZeijkjZBy7OHrMIG87L+6uJNg0o3IHwoRxBs2OmzsZ0sqrrKveT1D+B2yjKg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7524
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


On 12/9/2026 8:24 AM, Suraj Kandpal wrote:
> Read back the pipelock secondary config from TRANS_DDI_FUNC_CTL2 and
> add it to the state checker and the crtc state dump.
>
> Read the genlock enable bit on its own, whatever the genlock mode is,
> so that genlock left on in any other mode, like primary or remote
> secondary, gets flagged by the state checker instead of reading back as
> not synced.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v2 -> v3:
> - Read back and verify the genlock enable on its own (Ankit)

LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


>
>   .../drm/i915/display/intel_crtc_state_dump.c  |  6 +++++
>   drivers/gpu/drm/i915/display/intel_ddi.c      | 23 ++++++++++++++++++-
>   drivers/gpu/drm/i915/display/intel_display.c  |  3 +++
>   3 files changed, 31 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> index 89103a298bae..fc62b1a93fe7 100644
> --- a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> +++ b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> @@ -217,6 +217,12 @@ void intel_crtc_state_dump(const struct intel_crtc_state *pipe_config,
>   		   transcoder_name(pipe_config->sync_primary_transcoder),
>   		   pipe_config->sync_secondaries_mask);
>   
> +	if (HAS_PIPELOCK(display))
> +		drm_printf(&p, "pipelock: enable: %s, tg start delay: %u, per frame sync: %s\n",
> +			   str_yes_no(pipe_config->pipelock.enable),
> +			   pipe_config->pipelock.tg_start_delay,
> +			   str_yes_no(pipe_config->pipelock.per_frame_sync));
> +
>   	drm_printf(&p, "joiner: %s, pipes: 0x%x\n",
>   		   intel_crtc_is_joiner_secondary(pipe_config) ? "secondary" :
>   		   intel_crtc_is_joiner_primary(pipe_config) ? "primary" : "no",
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index f0412d5cbc83..bdb8a568f9e4 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -3986,7 +3986,16 @@ static enum transcoder bdw_transcoder_master_readout(struct intel_display *displ
>   {
>   	u32 master_select;
>   
> -	if (DISPLAY_VER(display) >= 11) {
> +	if (HAS_PIPELOCK(display)) {
> +		u32 ctl2 = intel_de_read(display,
> +					 TRANS_DDI_FUNC_CTL2(display, cpu_transcoder));
> +
> +		if ((ctl2 & GENLOCK_ENABLE) == 0 ||
> +		    (ctl2 & GENLOCK_MODE_MASK) != GENLOCK_MODE_LOCAL_SECONDARY)
> +			return INVALID_TRANSCODER;
> +
> +		master_select = REG_FIELD_GET(PORT_SYNC_MODE_MASTER_SELECT_MASK, ctl2);
> +	} else if (DISPLAY_VER(display) >= 11) {
>   		u32 ctl2 = intel_de_read(display,
>   					 TRANS_DDI_FUNC_CTL2(display, cpu_transcoder));
>   
> @@ -4020,6 +4029,18 @@ static void bdw_get_trans_port_sync_config(struct intel_crtc_state *crtc_state)
>   	crtc_state->sync_primary_transcoder =
>   		bdw_transcoder_master_readout(display, crtc_state->cpu_transcoder);
>   
> +	if (HAS_PIPELOCK(display)) {
> +		u32 ctl2 = intel_de_read(display,
> +					 TRANS_DDI_FUNC_CTL2(display, crtc_state->cpu_transcoder));
> +
> +		crtc_state->pipelock.enable = ctl2 & GENLOCK_ENABLE;
> +		if (crtc_state->pipelock.enable) {
> +			crtc_state->pipelock.tg_start_delay =
> +				REG_FIELD_GET(TG_START_DELAY_MASK, ctl2);
> +			crtc_state->pipelock.per_frame_sync = ctl2 & PIPELOCK_PER_FRAME_SYNC;
> +		}
> +	}
> +
>   	for_each_cpu_transcoder_masked(display, cpu_transcoder, transcoders) {
>   		enum intel_display_power_domain power_domain;
>   		struct ref_tracker *trans_wakeref;
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index c5d8d1178dd6..30ead7ac459c 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -5627,6 +5627,9 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
>   
>   	PIPE_CONF_CHECK_X(sync_secondaries_mask);
>   	PIPE_CONF_CHECK_I(sync_primary_transcoder);
> +	PIPE_CONF_CHECK_BOOL(pipelock.enable);
> +	PIPE_CONF_CHECK_I(pipelock.tg_start_delay);
> +	PIPE_CONF_CHECK_BOOL(pipelock.per_frame_sync);
>   	PIPE_CONF_CHECK_X(joiner_pipes);
>   
>   	PIPE_CONF_CHECK_BOOL(dsc.config.block_pred_enable);
