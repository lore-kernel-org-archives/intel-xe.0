Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB75606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KjJXSdlU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57384112897;
	Thu, 10 Dec 2026 12:02:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A658112897;
 Thu, 10 Dec 2026 12:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796904137; x=1828440137;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=p0+SXUo6zGK86b8+UNFG0HZequHOG6IbaL8WoqgwZoE=;
 b=KjJXSdlUFWaddF1vp6C9UR+a4JzpK/wc1U39DTSSdOugdDTVpwePVkHQ
 kY+TAT0bPNA1BzJ35nl3fpsuQCW+pBAXc0G/uJsgC5xd2aqWngyivWQoR
 dN1oOH1J2CsPahG6it5F0DfVKCeNtg+B5RE5lm+YIzEWx9J5Z33vRFhIX
 b+GXsdB/MUez4uAfxjdfk5zNcbdbAGQD15qfv/vl6dzjlvdASYOjf8M2N
 Z9SgYKBtI9hs8GaJyQxFPGHdewlU07XanYZUuN865PAiFyXWGlLmsOltA
 tEGitJ36mchyDHlvJVNPSAXSdb+q8iUpmJZtbEnJi+88dmLZNEgpnrinR Q==;
X-CSE-ConnectionGUID: FhSZ2YPyTICdhtyF60gZUg==
X-CSE-MsgGUID: ZPo/Pf+lQamAn4wqA/qvyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5924354"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5924354"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:02:16 -0800
X-CSE-ConnectionGUID: Wl/Nd4uOQZm/3OG4vUCwtQ==
X-CSE-MsgGUID: RXQ9mZwwToC1Zqm0quG1Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15364999"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:02:16 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:02:14 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:02:14 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.49) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:02:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZFM2PtxzSCq58SdrH7xnVGWZlcDv9JN0NF59PF+iQG0C6nHfC5Odh/jQYJEjFXwpZbsvyyLwoeNTM1sq+pXcqhSXHF4+LpaeccaFW3bMYgzpv29wFeYOC37mq7e+M93KjVSlr3MBZntyh3El2eRdZOTPS7IXrFOIuMgoo6NKq1tSIpM1Qw61R++57EaWQacP4/XauSs/ic2SK18wsFKdwABl62YvEztV/tWmIW5UfY6rcuRTUOKlm4f+Vj8yDwT6/6EoijMGyBi/or3+u4hQ+PjLl/JyQyLl9gSyGO8dxlcoMBTUMGnwfX7RvNdn/uIT7w2yNMxiagDD3lBsD4b/KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p0+SXUo6zGK86b8+UNFG0HZequHOG6IbaL8WoqgwZoE=;
 b=pa3dtueCO9awuEyUtLY6VP/QrYNrTq2bOoIL8P7hBbjnNBcEKRl64EJsZ9LBfyZNOPwO9gmmr4jrOztZnd8eO27/qJGtis499Q5v3dw82lxIyLKhdCnK5wEJujsc8czkexGYK0ax03D3WyCzld1zgpa1s+ddUmU1fXwpaG1fzeHmiWmJ1wzBbPqvpXn9GcCZV286B41rg8XbPVTUzviUx2Q/Esmo+I6g8NHmbXbG5TnObvoZ4KyfV7mO2b9RSWVherLpZQs1N9qi/zZM5lt8bP9aiKkfIkOjQwR2Vl2+Ecg+OVhU8+c7MBqIjGZoaorpN5t8pW6TCIkI0/zjO3nA6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SA1PR11MB9615.namprd11.prod.outlook.com
 (2603:10b6:806:4c4::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 12:02:12 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 12:02:12 +0000
Message-ID: <a2ba734a-6ad5-4dd4-8588-cea54cefa2bb@intel.com>
Date: Thu, 10 Dec 2026 17:32:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-18-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261210064158.3725998-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0126.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d5::7) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SA1PR11MB9615:EE_
X-MS-Office365-Filtering-Correlation-Id: f29a773a-7e5f-49e6-8426-08df56b56cc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|10067099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: difUIF0gMXD5JKLhfkIOf6kUjVBdzWItN0LiZMCgRZ0fY/up73Smhs6XmFHr17ugCv3O71Y+4mpNe9o/p7GnIGQWCggomIwEsRACJ43qJLza61/70eOyqBewzE1WT5PQ33euLaI/re6+ABaFQ2ljxwzMPTjSq1wiXXLNpie986BLUn+1RUWlDRYy1UiwOVPF455Io+Lf+Gr7ILsFhhEAQpe1FLmlESdzPSC4vNU06pdlNH++g+Isf29oe5TcguYgojo569kBsk0HfVpMIRwzLYKTgSEnqFWCnfM1Va7CEoUlw4Y8KtDwxRJaOpIeZ9zH9iaipsA/JoOd48SBMYGI9U3rQ0OJUNFndbPlSNHUOCsu5nedLzmsh5T+cgahJH00IP87RsI8t8iG2k4kHHUWLs/L1C+iVjTVF6QlbyO0IIKJeml6yyMck5A5Cz73uVY4DFItT+CpkdeFSUgH48LhIIChUSPlcfJPqyttTkNhO4TcDcIZ/W3an0b/PCz5Isd0uiyFFptKbQe7vWqagEmIH4x1V3iwzr/Ve+QJlI09xlcvyxYxnxmtiLGnLQnkXlkK8EKr1DrhaLSmF5ENTalZL+cWbXNJ5NcRmlCpIOqjuFJCg4MyGqtorTtltGXBRSco+mpHqzISb4bZxS5oemQEgbnh+bbFLquK5tVHY2NEOpA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(10067099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MnlYMGxwb2JQRG93Z1dvWCtaQXQ1NitORlRiMUNWWXI5R1dSNlpqb2RVcHRS?=
 =?utf-8?B?K1k1K3FLRGlrR1hXNTJaQTB6elR2a2VGazJscHRGMHJUVUZZWWZpSm9UMWdS?=
 =?utf-8?B?YmFtQlYxd2xvWEVqaHFPak1GQjJ3c3NzOW1nM0dMcXhmMmNWQnJHdTNRaFR1?=
 =?utf-8?B?WExQNld4Mm1QcW1TQWJ4dmg5U2llT1VBbFB0Q0cvUytNTXJ0aGdCSUU4ZlAv?=
 =?utf-8?B?bWkvNmo2cTg5dEN4alM0MkdSOXhVV1hlak9uZHdrSVlZZHo1dlh0d1JSckhY?=
 =?utf-8?B?T1BpVmhkc0lGTHhPOWJXaHlhY1dNTHJ3NWgramJITmZEUFRncit4MW44VEc2?=
 =?utf-8?B?WEYvd05jRU05RXhld3BQdnUxcERGOU92WFpwNjNvQkltZnlWdHk3WkxqK281?=
 =?utf-8?B?RlVlRHhuUW0wZFJLcUw5cFZhOUVieW9mQ1FEbzB2cnNaaGNVMXR1QVhUejVs?=
 =?utf-8?B?a21VV0h0TEkyYW5nbm1vRlhGRVdxRzlyd29JV1h0Yzd3OHhYRHBHRzZLeExG?=
 =?utf-8?B?amVnajhEQWk3Rk9zdVhzSGpqNnREdTNMM1JPdTN5UlMyTUtxVkh1WkVub0VO?=
 =?utf-8?B?QzBXa0F4djNFelg3VjR4dG51cjc0ZWpDN2tyNlRESEhyZUNlUWMyT0ErUzMz?=
 =?utf-8?B?Vi90T3g4cFZVbXVRREIyZGcrVTZVWGNEWmoxU2o1MUh5K05JNmVZeXhBTTJl?=
 =?utf-8?B?VE12bXk1QXU5dFE1Vlo2R29XdFEvVnYxR3kva2JnaE02TWp2QThDRHZPM1pM?=
 =?utf-8?B?NW45MnFCZllDOENrdmtoSlZGNWk0NWE2TzBvYTlaVklmWGlna1dWUVNqcHpx?=
 =?utf-8?B?TkJIUFduOG9BMUlKSjIrSFhXWHpUUzR4YUNmUzFvVzQvQzRSU0grbVg1cVJK?=
 =?utf-8?B?R3o5MTRjQmVCRjYxNURUNzE5WnVJdnB6ekFWam1PME1xQ081VXlSVStQblMx?=
 =?utf-8?B?Mk51MmlIRGFoUXUvTlhNc0NaZEhmV1lkSW5SS2FzcUprd0o3WDY2eEVvRnVE?=
 =?utf-8?B?S0RsZmxLSFBKYXE0SEFtU2dXNGdmZUpkYW8yVWJ3UVozNEFjVmJHL2JnVVIz?=
 =?utf-8?B?ZmhFSXdXT1N1ejlrazZZZHY0R1RlQ2U1YlcyT3VYMFBrNlovRHh0cm5JZ1Vu?=
 =?utf-8?B?UmlncnloYlFwSTZtN2RLU2htNE5ZMXNRM1lzcm4yTHZRVkpFM2kwdjh5OVRS?=
 =?utf-8?B?Y291MVF1eUlZeUhmVk9PaTZxTytITjFTU1pON3o5NTUvVnl2TzkvSkhUdC9C?=
 =?utf-8?B?WjdYc05kd0hMSCswd1lmSGdwTG9XN01LeU9WRVMyYndaUklURWhRYXFaNmc4?=
 =?utf-8?B?Q1FiR2JoZWJoVy9PVTJSUlpQUjU0SFNVNXVuQVFNZkc4RUlYOHh3TWNNRm1x?=
 =?utf-8?B?NGhyVnAzWU9qTDV5enk5TFpQWUtFTXU4NUJEREp0Z3lDT1hvOVRqSk5EYldJ?=
 =?utf-8?B?QkFuTTVKWjlBOVJiYnVxaElUTkNuR3g3d2tzaTc4MzJ3dmdOUjBTczJWUzll?=
 =?utf-8?B?NEYrS3lwWktDMkM1enlVUEEzVUtEZXozMEszS1pFSmVKaDNJL1UwRHJDaitJ?=
 =?utf-8?B?OWVXc2F0dVREcm0zdWRFS0lHV0JxZlRLSlh2ZUh4cldlUnlUUVh5OFBlTG5F?=
 =?utf-8?B?b2FHSjFTV3ZzTElvdzhlN2tQWkVpMjRYekM1QzZOME9YZlUrTkM2T2hRQk9T?=
 =?utf-8?B?VWtGVW5PRmdpcktRMXRINy9zUmpEK2szUGo1SlhEanpTeTcrUE42LzF5cTFx?=
 =?utf-8?B?NTdJWGFVS1RpbUZselo3a0REQ2ZmMTYvdWkxV0YvaXBtakYwY1ZyV2Y1Mk50?=
 =?utf-8?B?aE5XcXhUbTFpVlh4M01wcDJCRTZZUi9pTkNaQnBLbjJZbEpLSXpmZnJjL0R3?=
 =?utf-8?B?ZXJ2clFweDg5c1VvYnAwRnBHTlZxOTdQcmhsUnF3MjBvVTZrSGtsOER5N1Fl?=
 =?utf-8?B?cXpidUxNbTZqelBlV2p4b1Axb3cvTjZKKzk0Z3hVc21yZ1RGOVhlYTdnOUN4?=
 =?utf-8?B?RllJVVZvV0Rxc2hLYk1wNFY5cmRiVmFDelcvTWtnZlJ3dXUrUXhxNTFwRG9r?=
 =?utf-8?B?Y1NveDg2ZnJhK3dkU29manM2NERkd1dNbENtWUFxMHZrQW5GWnZ3L1d6WlFw?=
 =?utf-8?B?WFN1cmgyTGJENWJHL0JBaUJocUlNeW5ncmt1RzBpYkNxZWhiWlFMUjVnNnBa?=
 =?utf-8?B?V3plMko0OXM3SENkWmV0MW1IVFVKZ2RqNDZLTmZSUUhYZHRkbW43ekdNb0Rr?=
 =?utf-8?B?Z1VmSDgwWkJBMEhLbnI2djQySTVYbk14Z1FMZUY2b3Y0NHIyeXYvZ1E0NlZC?=
 =?utf-8?B?M3FFYVlpSVdaOE8vYjFFQnJtTlFkS1VZY2lQOFJESDBIZDF0bWFDTlZlcFF6?=
 =?utf-8?Q?aLSbb7EschAYLnSY=3D?=
X-Exchange-RoutingPolicyChecked: ddGIus91YLLvI9Xk/E7+Pn9Jh4Wt2rYaOOi8v9scAmefTd55K8TONGhQdN7FffD5pOKricTil+Br+h2m4fd6f3+MXda2XBhLulYbKMyLfwg8PrlLzuo8MNn3NXzoZ5okmltLmJWL81OhyChAwluktznEcmKGELfVg0jnEpzZB1lw9n7z5NgaPBTUF6z0f0S7NhBf6+aC/W6GYZfwjZ2e1bAWABnGHLnm7+b2UKMyOsjRKXT9dpeJcl6QjgybMC6t4cHKOweB0dHakzpWXtd3mtzL0rcpzB3gwqsnY131IlcXO6+Vvw8nzI+yIJAocTZ1yvp9/ZM6HOyvDZtb7vny/A==
X-MS-Exchange-CrossTenant-Network-Message-Id: f29a773a-7e5f-49e6-8426-08df56b56cc6
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:02:12.6883 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6AAceo+JO0/OfDz/7LHbSW1oHqZt+7WQT0NN8+h2FiCCqpAj8CoWX/IIArmPItns70l7zGg+l5I48DYyzuJgQAOUbqiW8+GZEHQJB0F7sPk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9615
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


On 12/10/2026 12:11 PM, Suraj Kandpal wrote:
> The pipelock fields of TRANS_DDI_FUNC_CTL2 are there since Xe3, so PTL
> can sync the tiles of a tiled display with pipelock, the same way as
> NVL. Enable it on PTL as well, which replaces port sync there.
> PTL uses the C10/C20 PHYs, so also keep SSC off for pipelock tiles in
> the CX0 PLL code.
> Now that Pipelock is present on PTL we can go ahead and disable
> Port Sync on PTL.

I think we should drop this patch for now and keep port sync on PTL.

As per Bspec, the port sync logic is only removed from NVL onwards, so 
PTL still has it, and it was re-enabled there by:

7b308d9d496d ("drm/i915/display: Allow port sync on PTL").

We can move PTL to pipelock later, if VRR with tiled displays is really 
needed there.

Regards,

Ankit


>
> Bspec: 69965, 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v3 -> v4:
> - Skip the pipelock check for MST encoders (Sashiko)
>
> v2 -> v3:
> - Squash using pipelock and disabling port sync on PTL into one commit (Ankit)
>
> v1 -> v2:
> - Check for a DP connector before the pipelock check (Sashiko)
> - Narrow HAS_PORT_SYNC() instead of the version check (Jani)
>
>   drivers/gpu/drm/i915/display/intel_cx0_phy.c        | 6 ++++++
>   drivers/gpu/drm/i915/display/intel_display_device.h | 4 ++--
>   2 files changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_cx0_phy.c b/drivers/gpu/drm/i915/display/intel_cx0_phy.c
> index d13bb3b2750a..c47b264928b9 100644
> --- a/drivers/gpu/drm/i915/display/intel_cx0_phy.c
> +++ b/drivers/gpu/drm/i915/display/intel_cx0_phy.c
> @@ -25,6 +25,7 @@
>   #include "intel_hdmi.h"
>   #include "intel_lt_phy.h"
>   #include "intel_panel.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_snps_hdmi_pll.h"
>   #include "intel_tc.h"
> @@ -1992,6 +1993,11 @@ static void intel_cx0pll_update_ssc(struct intel_encoder *encoder,
>   	if (is_dp) {
>   		if (intel_panel_use_ssc(display)) {
>   			struct intel_dp *intel_dp = enc_to_intel_dp(encoder);
> +
> +			if (!intel_encoder_is_mst(encoder) && intel_dp->attached_connector &&
> +			    intel_pipelock_connector_possible(intel_dp->attached_connector))
> +				return;
> +
>   			pll_state->ssc_enabled =
>   				(intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
>   		}
> diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
> index 769a634f5a7e..34aee9a77910 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_device.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_device.h
> @@ -193,10 +193,10 @@ struct intel_display_platforms {
>   #define HAS_OVERLAY(__display)		(DISPLAY_INFO(__display)->has_overlay)
>   #define HAS_PEAK_BW_THRESHOLD(__display)	(DISPLAY_VER(__display) >= 30)
>   #define HAS_PIPEDMC(__display)		(DISPLAY_VER(__display) >= 12)
> -#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 35)
> +#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 30)
>   #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >= 35)
>   #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >= 14)
> -#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))
>   #define HAS_PSR(__display)		(DISPLAY_INFO(__display)->has_psr)
>   #define HAS_PSR_HW_TRACKING(__display)	(DISPLAY_INFO(__display)->has_psr_hw_tracking)
>   #define HAS_PSR2_SEL_FETCH(__display)	(DISPLAY_VER(__display) >= 12)
