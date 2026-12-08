Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4B5606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 08:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U9abvaYm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA64410E5D8;
	Tue,  8 Dec 2026 08:55:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1382210E5D8
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 08:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796720154; x=1828256154;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=JOV7neWgF61Sh59isx0f26pYhbLcJpNGVPYMnfalTLk=;
 b=U9abvaYmcNLjH1yLVUj8iRoeM6FhrKA0kj+kEhVM8C8ab2vf5JdzRVkd
 B+5b0A+yc5DAsXkB7Rk6Hc6YXK+1NrmAfFTIrzLHMMZOEnp7JtWnKStif
 6A1/Wbfdd5FpLevO/y59N6zj4xwYgbjn1+4gNpZazGBN45hUN7tRnpmPx
 HzlJkQ09L8gpKueR1LXcGyfBqlGC5tu0Ny2ogYwbH8uPg4BJkrlNJRpI/
 vgmGzXZt7NUlIUDzrsHbM2b6qQBiiEs1bzP3GtUq3sZE+JWxQtTVlQYXk
 OeRoAm8bAoU8Uk0IqsMU6xY1732LTLf5gbyV12xFdKRm1cgy/0Va6LXtY A==;
X-CSE-ConnectionGUID: EQ0RGljFQp+/aq+skcS+Cw==
X-CSE-MsgGUID: +8HankGVR3aeQscc1uYPDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5763400"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5763400"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:55:51 -0800
X-CSE-ConnectionGUID: fVS1rSreR5Kj+MHHjYGWGQ==
X-CSE-MsgGUID: DPDhWrCRQkimWhuHzRzsJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15226292"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:55:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 00:55:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 00:55:49 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.69) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 00:55:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G5rkO8l+8gp0HWh7yljQffJ0lkOa7YHt1usPIml/4vzCrpsmlYyq0QHQL4gUDQYltUQ+HgynhouqnZU10Kip043fO8RDrcFXR421hxGvW/Fc2A48yuOGZzMcQDKWpXF5XsqqMTAuVC8dIjDr+AbyqEnk0oAhhZyl32hGfvcK00175xrTl9fNNDutciGNfJfBXP92BiT7nYATjXcedZzEJMlINodyYVhsYc6f0olL0ItkjZ1QnUp8k78bnfs1uLaiM7q7BLPh1jun+ays56VeaGErLtYq7R8HvXOIMeGLdh5KaUmEQ3WNOyyoYz4pmc1m7VM6HBOWWD6P3U8yR4B43w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JOV7neWgF61Sh59isx0f26pYhbLcJpNGVPYMnfalTLk=;
 b=N2yByw3dRQF73hqcMBRuVBc+OlFTQjyOFZ8wHhGTsfWcyM9x6PE10Wba6QwBF29ckPavJMnZGQBvxpmQTtCPPDzgnUInZN2Haac2n9q6mjK9+01eGaUre7OXCySRekzYOG1OKw21wwxXfCBib+ewAeyTx4iTSY+1CsRYjSOCKQhwwmRTmffHe2q5zglYxcQVi7VlUfnoUFdDoNthX6+ZBPY5tk0n0ddtZbCJ5ZRnbzIBuhuOQ5JbTIfHYlMRNiNKfCqGuHHa5V4bOoJwJ8Cwlqt7lS1YH8bNmIJFIZZoKJc+RAoJR6nRR2Y/PLjYEAitwuF+tvQuIHKs5Fu/XZs48Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 CH3PR11MB8591.namprd11.prod.outlook.com (2603:10b6:610:1af::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 08:55:37 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:55:37 +0000
Message-ID: <430c194c-a509-4470-8b36-22b701ef47f6@intel.com>
Date: Tue, 8 Dec 2026 14:25:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] drm/xe/ras: Wedge device if page offline list is full
 during offlining
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261208082208.2312206-2-soham.purkait@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261208082208.2312206-2-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0247.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::14) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|CH3PR11MB8591:EE_
X-MS-Office365-Filtering-Correlation-Id: d3fd8df3-8e18-4295-b98c-08df550906bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Zjtt5+ura+ddHUlTq/NucAxDMVaS8HNboo2J07mQOA/D0KwdE6x2XcAlh1MlVwYWlsTuBxGXRLJifVImb9rBBijrKj+UT7BmVHz6n9hqmhnm4RPCfEZnMB5S3otc8KUpa3hvR4fVtlGGo0WHUiZhNpqM5NlKqYq5nzZOeVvLwesjYWZWOTKyIIKPPlheTzVzjpD308Or9TPUeO+jqdtdrhbwilA55VYeRvnECu9PGs5hPiQw0WycOT3m3CAK/no7R5pvRrjvFEPuafD9qwQCZTBMYmaVfC5XQ/FxlTNxMumK+izLY4X+XUasmt287/U4B8E3SzPUjSfeSWOL7CPBEFSbcNpepDano8S8rMVPIU4UUu2xjg0AHZI7JhkRPmM28QBtLdpIu1JCenG5iGS45V8szz5DtvI2cZE4eGGcIbUDtpVYJP1QldRT+1S//SH/44u44Tl9fR8TjZyQ80VRv1edmJoQE79sQx4ArudtBhMhkrHMTcvMzCptJM1SW3XMELvkJ+5E1qrjuDSiAdOTzqisfMS0A3fd78sx6gVQwlukW0l5b+Klx6euSxlGYf+6+Q9iNwzfT+npjZ3S5Gejh0c/3RZOCT1Rj/uCvbucvBB6llFOsQ1ugj0CpqxvoDXjOoxsGwkeKSCxWLGfw3C7qsGEwEdE5PAOqn0GXj8SVZ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzA1eWdwbkhtRFJUZU41OXBCNjBRejlqaFFzdDVIOXMvd1hrMVhnQWJ6OHJP?=
 =?utf-8?B?Nnlpb2hNQUU3UFZocjlJV3p0UTdTQzg3TldIUU0wbW1TeTVZeStHZ0ZVemNv?=
 =?utf-8?B?L2dwVm5lbDdCM1QyRTV4YWNxa09XT3NkWkFKR1Q4Y0RrdmpSSkRpYXF5a09K?=
 =?utf-8?B?WXlXR2FZTTcrZVFpalIxS2cwc2RnbHZocUlyVUZvdmNhSTA1T2F3YWFvQ1Bh?=
 =?utf-8?B?MElDSTVnWW9PWU9UdFk2SGFxdTZKazBIa3hDbU1KNkFaVW56VkhqdWJqWk41?=
 =?utf-8?B?QnNNRDhNdmliU2JkTlVDc0lSL1B3UFRhc3JVNmFQaDhrTk10VGhqdUdrRkNW?=
 =?utf-8?B?Y2t3d0xPbkhTbDkybzAvT1RHcU5keHdPVi9WNlN5MUd1YU5CcWUzWWlGL3RW?=
 =?utf-8?B?ODgrZCtQMlBjV1BjSitaNmZGWTVqUmpDUEtvVkhnMngvQjVpbFdmcFpxNlg1?=
 =?utf-8?B?eEp1OXVHYVozWDQ3dkNCbUdYckdXLzF2Z2hyY1N2QkVYVTczOVdUL21ncWVS?=
 =?utf-8?B?SURxNmM0bE42VmFrRnJNM0wrb3RrYXdHcENBZmxTT29MV0FoRnZvaHhIOE9m?=
 =?utf-8?B?UkttVWRBazBtcUlqdDlCMXExeTl1akdpV0MvK3V2c0pBYXpnL1puN1ZLK1B1?=
 =?utf-8?B?RjBxZWk3bGhpN2I2aXVzdVlXMjBPMlR1TzI3alhtTW5Ob3A3cGhCSjRHdDhJ?=
 =?utf-8?B?SER6N2Y1R0R5WjJaWUs1RmtYcU5TeEZuM3NxcW5TTmhQbGhDdzFqVzEydnpN?=
 =?utf-8?B?ZnF6ZGZOQUpuWHJXTkxibGdsY1FBbm9sN0dnUTU1T1hraE91STdBa0R5LzM0?=
 =?utf-8?B?UVhMY21hKzdBbkg5a1BMYkVjTTRIdTZvVHBKY3ArWmRMamRwOTEvOUFmQ0kv?=
 =?utf-8?B?ekVkSVE2cmxKZTFSKzJpUHRQc2pMREV6S0dNemdJVDRNWTJzNjZ3ekNQcjNO?=
 =?utf-8?B?VnQ4ZTcxRmhEcUpzdjVwNWk3OU1KMzRRbVFTRjBQbVN3V3YyZE1SVkdvZVhz?=
 =?utf-8?B?VnBzZitFNU0yTVVRMUFzc0E5QWQraDMzMUdhU2FWZGFnQU1OVHJFTFh1UjBG?=
 =?utf-8?B?VUxCVlV1M2swN3ZTaXJHLzl4aGdKT2w0TU9pb0lMZ2h2dDRyUkl5ZEZmTjdm?=
 =?utf-8?B?WURuaENIaFBzS0ZkSE5Bc1RKdDNQRExNWEVaT2pkNExmOGJ0SFZkUVN1YVpz?=
 =?utf-8?B?THVPeENtMERoWSs0em1FWG9wNWEwbnpSbXJVN2xXTnpseWh3ZGFNekhhbTR1?=
 =?utf-8?B?eXFhK2xDUGxTeGRZMHQ4T1hJektwS3pKT1VXNEhITWhLUFBOUWtiSXlpNEdQ?=
 =?utf-8?B?OTlQeHN1bkV1ejdnWXV4cXJPU01JdCtzUWhUdWpnVlNwRk42aU1NSnZjaFdi?=
 =?utf-8?B?ZFJEaUdxd3VWUW5iN1A1d2pJcThhS2ZqNlpxeDJHMktsZ0gzQWRFSThVTDEy?=
 =?utf-8?B?SVpNMTVIQ2kyRUphaC9XcnluUm53MHNzQU5OeDNlSVpaUCtLeFFWcVBWNGV4?=
 =?utf-8?B?ZzZLM1BBdzk5RjY3L3o2cktzV3lERzQzQUVmeU13OFF6VGJGZ2RJa011cVRr?=
 =?utf-8?B?QXpCc1VUVFRmRTIvSVpSVjJHTWRUa0JxKzM5TmFRbTVQZ0JUK3dFRTVWd2lM?=
 =?utf-8?B?UVVibEV3K2YvZ2xDcDYraUhvcE1FL29mclJONVBuc0dkVzlmejBtLzFpbGlY?=
 =?utf-8?B?SHMySTk2bTUrei9JeGxHMXNTV2o4TVA0RUhFMDFRNCtURllIakZUbjNxd3dy?=
 =?utf-8?B?OTN2U0pXZHVKTTMwRnp6Sy9oUzQxL0U3eVdBZWlMckZOSDMxa0hGNjlNNWtR?=
 =?utf-8?B?RDl0anljYThmbDMyUitTcUZsODJYTDJLY0JFSWRUUGY0V1N1UDN6Y0sySTZX?=
 =?utf-8?B?dmhUV1A4VE1QN0EvQklWeGZJZmtIN2JCdHhWTk01dHBKRmhiWGFsSnVMSDhW?=
 =?utf-8?B?T2VIck5iZzZ6bHUwVS9HMkRad0xiZ2RvQlEzZmRWb3UyUTFteHQ4d2t1Tmly?=
 =?utf-8?B?dlNVbjNybWZOMy9sYk90alZyOFAzQTBLMHVKUFNaa3dsSXFZdmoyOWpTU1U1?=
 =?utf-8?B?Yy9MQ29wNHpVb29VWHA2d0RORXB0UTcxRG9CUStSUXRwZ3lKZjdXWHBtMUNE?=
 =?utf-8?B?YUVnUHZxRkJZaWJlSjNBWHZkQ2tGeUVlTko2Nmdxd0JIdldkYnRybWFBT3o2?=
 =?utf-8?B?TWRhaFhEU2JwbjV0MmsrM3o0Y2tia0l2cXIzeHNtSzZ3RWhGV2hPM1hNN0RP?=
 =?utf-8?B?SnVwMk1Mc2Z3TXRlV0FodG4yLzEzRW9vS2lPUVV0RWtFZkpaWkJqVnIyUUV1?=
 =?utf-8?B?YXlKNGxaOVEvdEJ4ZEMzc2RMVzNlZUYzejJBcDlLZHY4K0tPeUY3dz09?=
X-Exchange-RoutingPolicyChecked: TkXIWwxOxoOYqvOU+MpDRhiSXZ0z6HU1gQwk0DYVevGj+CTbFtG+S5P38zF7vgv0LF2LeBQIFyklCGmbdemC5JcKk0Ioqjti1SjzCoK6ylz09Wsrwq0lKRChbllSbgNFLLzdccPGwbAccfuwpOnyPNNeBVlT1GUMsbWvQvUtM0qY5mMuDuOaXKWZjCj6+LZz+4mqvcjRKRh85yb68BamW8ENb68jzbRs1K5d2lLpVnzPXRQLo+216yz7CRaEeeSlGWc5DRb358beWXVkKr1HZZFBLG82ohvF255R+DaCeRgqXaoVHl2KINdW/zWC9xwexcDCAmRn6x7OCcyGgVH1WA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d3fd8df3-8e18-4295-b98c-08df550906bb
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:55:37.0793 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TNupJxnSBwhhAp467iE7XzffoQ9lYtGWiO0qKkQghpEagJqoX+8hZEnWOpC2mw5+y8KLHuD2uf8DUBCx4OppqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8591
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 08-12-2026 13:52, Soham Purkait wrote:
> When a page offline request is sent to the firmware, it response with
> INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
> any more pages.
>
> Wedge the device with an unknown recovery method incase of
> INSUFFICIENT_RESOURCES in runtime, as manual intervention is
> required and report page offline list is full if total pages
> is equal to max pages at probe.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Only report if page offline list
>     is full at probe. (Rodrigo)
>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
> v3:
>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
> v4:
>   - Add CPER logs. (Riana)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index dfe6ff34126c..04b54f88c8a7 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -469,6 +469,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   			return;
>   		}

There is no return code handling for status code in send_page_offline_cmd .
That would also return -ENOSPC.

That is the reason i asked in v3 to check total pages before processing 
and breaking out.

Riana


>   	} while (common->additional_data);
> +
> +	if (list_req && state->max_pages && total_pages >= state->max_pages)
> +		xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
>   }
>   
>   /*
> @@ -692,6 +695,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>   			    "Double-bit ECC error detected at sw address 0x%llx\n",
>   			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list full.
> +		 */
> +		if (ret == -ENOSPC) {
> +			xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
