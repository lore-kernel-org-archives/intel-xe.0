Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E552E606A329
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OgcYd6YN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A81EF10E994;
	Fri, 11 Dec 2026 12:23:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AA4810E3A7
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 12:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796991818; x=1828527818;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=UnTZe0asnjfJta9hMAgBrMj83qQaELwR6PBfSPkFLeM=;
 b=OgcYd6YNalt7UFwXet2Lcv3fIKlieYvbqfB1TkOj34l+2katCUU/Zm42
 p13qqwsDnqWmXpzizHoXBTPtQZXV+CDO1IUKAxqvGe8z0gJ/mfEd87Jyq
 73Gmre2Kg+8QLUEORDTn0d1SoTJDxtihp9/TdMpMjT1SbpheER+GKCfgi
 3Ooez27aR6O5fm7epNOWkO9qKm99LWP29+nU8odBh9Hlk2p0EZopeLxEt
 poXKrf44d0sY9RZsTgbTH/4VHJA//jupABLE4h5uHpz3kiHotNnVKQyCf
 AMmgeuWRHkDnpers4g6Mi41eqz56xCei4d8FqUODGRAr0anIW2fF5LCLT w==;
X-CSE-ConnectionGUID: NoUYd3PxSbCQwlI7NehGzA==
X-CSE-MsgGUID: RITSW9cSSB+D8z9zz67nog==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6037554"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6037554"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:23:37 -0800
X-CSE-ConnectionGUID: IiT1HUVxTDCLPf1MFGMLsQ==
X-CSE-MsgGUID: C3m9bqO0RE+uVLldHaJvWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15892273"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:23:37 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:23:36 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:23:36 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.35) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:23:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EQjgircz3Ounv8KcBKvg/l/cO2s6QSBc5SSWT37Ri61Z7zuGc94sayDd3QTqN4zMxIetIqGs7LmlqYNNC5nhdoHkKJrz54Lbq2aUz6DIAjYf0QuQ+OEmBxVrNhGJmweSOAdAeznkAf4RB7HgMPotlSOI1VAPUjEHyBWx5ek1Wwtahj864HehKwJTCXphziRaye5BHxn3nxFY1Ihh/E1k5nNs+XcjzKdAFWMa5UZKaJdHvjPllxwjQn25+7/+Aq3Yu6d1U7ZMF51Jz2xY3p5k4Dgy2kXfb2g3ZmodQgH2fXkPO9r5EEDS+BZTOq/Mpawxq39YCzHKjBeo86QWPJolHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UnTZe0asnjfJta9hMAgBrMj83qQaELwR6PBfSPkFLeM=;
 b=JFN7q0Bm2mzml5zEjbRP0fQmCUcG2OQG77vo/E0MJOx+E0yaPttUZqJPUug4wy3kDoOPAgMblTLeGaTjh9SffAEC3QzhSFekAcp0ipc1i7BhRo2IxpgVy+MR9StGtf/4cGUKOUi90SY9luOY5W3w3bIRBMyvMkck+WARmuBDrSHKAikqjq9JjW64wZZ5XmHpDWd/jLKEvbYTNb3/wf//IuWY/fHHKrEBFu8ogIXwRz9G0u91vPMEAYHamPfnNyqvCySWaRzlaRVx43p/US28OWgjdZTZf67Okso9aLr741trJblqMEYRuj+m/b3akfe5VLBmtNAE1JK/e9RC5YHmgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LVUPR11MB9788.namprd11.prod.outlook.com (2603:10b6:408:39b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 12:23:29 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:23:29 +0000
Date: Fri, 11 Dec 2026 13:23:24 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: "K V P, Satyanarayana" <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v1 2/4] drm/xe/kunit: Extend GuC doorbells manager
 split-pool coverage
Message-ID: <20261211122324.y2wcgj3wiwy5umrh@intel.com>
References: <20261026104224.1018993-1-piotr.piorkowski@intel.com>
 <20261026104224.1018993-3-piotr.piorkowski@intel.com>
 <14665620-c410-43c4-bcab-a44a8a49e418@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <14665620-c410-43c4-bcab-a44a8a49e418@intel.com>
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LVUPR11MB9788:EE_
X-MS-Office365-Filtering-Correlation-Id: dc848ae8-5a9b-4797-89c2-08df57819038
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: sLq+3w4f30IkmU7upalBwkHlPe1z8glYM9Sh9rUU4wTlQexd2zNkbMPsvlsv02Ml/K1nkYGKoaqDXrwNphzWybd0GNI5MxdTfSIoON5XChnGPShpd/JQdrkbsAxwgOnWGBebezNnbpIEVhEnn7nEKeQHMYjZUybbCzRcFhjq4w5JCZ755xegJ7gqPsYv8uw8wFMNDBnEjexQYKR3NuEHtaF+k6LeFM1UO8ac4nr7nqQoGilEgxlD8Yaikska/01bEo2oThs1P1r0T3sivQTo3GU3sCslD+HiW8QKYNHQze+sn5PZqcYuLLWBbczZ69gzIKWrbkZ2/QuFdUu73rLPEuDIj/Y36vOAXqjcNazIt11vi7n7udCgqcooadhT+mGqXHxazw+rrCqkSUyMctzV887F6ImxaJ62GE/4/taKqbcN+x26tqS549SPfdBrQRzltUZDfBCIkMdS7nJFCfevED8hNuoOE0pMeUHoQUsFtKRu7FFcdpvo1CVk3rl2cqMVnojSgwrsIgdBnBYTW9q6orN+NWjW7+lZrwUlSefBJSy6NaRY57APM6geuMfHxKrVaQq2VtfNzbMf36WKGulraMJBOvJ//0kGNarrMlRabU802nehnolfvhDiyfOlSfpkRHYCEF2Lz2C4heQHrsHUmCD7yifSa91aNL8mxCxpbU8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czFiK3BuNWxXQzZqRVhTMTZPUENDcHNaVmVTRjIzaWtpTnZSTlhrZUZOaXJB?=
 =?utf-8?B?NlBvbDFGeUFDWjVlZSt2VGh2eDNDTytabVZtY3VLY05lT0kwK2lRZklkS0Q0?=
 =?utf-8?B?Sms4dnZ4clZVZG8zbFk4WG9sNnorK1dPSHFNSnRsN1pNZmpNcFBEK2hBOTNX?=
 =?utf-8?B?TWJOSjNUZ0JpTXhTTFRYMko4S3hQZ1lYNnZwVkFNL2JTaTRLVWtBRUVteCtj?=
 =?utf-8?B?QnJSQzByeHVESnBka2tIRDZIRzQ1OXp2U2VTeldDUVZZbDBUaDRHS1BvNEoy?=
 =?utf-8?B?V2l4MUhNeEdiU3lrVDBQOS9GYWcvLzgvN2t1dU1aNlpBdHgrUWh2TjhqUHR2?=
 =?utf-8?B?SXRsZ0lHVWd4aFZSQ0xreDE0c3FIV2ZFRXp0MHBpYVcydFl2dHo4RGgrdzlM?=
 =?utf-8?B?V01Nc3htQzI0UHd6UGp0UHY0dndmSHJ3REE0d2RSYzFFSjBMVTRZZlNqekZn?=
 =?utf-8?B?REN3eHM1SVFmNnY4QkkrckNQeUNZR3p5dXJ0a090d1cxVnQ3WnpHRlRCSk0w?=
 =?utf-8?B?ckpxOUpnUzBsWDR2RmplRTZwd3BPeU5wQlYwY0xTSHArRjZzSGNleUNhQUhI?=
 =?utf-8?B?RlNaOFdCTS9lL0pXNmZ1UVRINU1BenYwMi82bU15UExNYkdhVGp4OFR0dEk2?=
 =?utf-8?B?c0tWd2gzNGREcmxUTXF0bFJxYnJIRm9wZ0ZpbXNLaXVUUVpLaVVab3NjUGdH?=
 =?utf-8?B?S0RxQmFVZ0htQzFRUFNTQ3ZUci9vdkpWZXdYUEQvaC8xMTlpUktxN1RxMDNY?=
 =?utf-8?B?OWM0RnNrVStrMS9Hamx6RVFsSWdBY002VTN2SDN3Mkd1VG52Mzk0djl1L0dW?=
 =?utf-8?B?RGpIYWdoZzZOV2ppaUl1M2hGYnV3aDdtTllnS3ZGbWVhaFo4UjlzTSszOGVH?=
 =?utf-8?B?TWdidCs3MWpjcmFKOVFkVG9VRytITElLcUV1MzdRbmdhaEFTMEEvcTdyWTBs?=
 =?utf-8?B?N3FwR1FoTnFycHhubzE4WFpNeFVNelVVVHhiK1Y4MXQxZ3h0QzRjL2J5Wjd3?=
 =?utf-8?B?QWltYmNLU0dRYUFPKzJMMEwwWngvTG9sR1BNeXg5V1d5SUkza1RmaUwxLzlU?=
 =?utf-8?B?WHI4byswV05aVm1JNUQ5ZWRMR2hRcHdiSVVFdnFvQzEwWEcxWDB2MjlYSnN5?=
 =?utf-8?B?VHlUNUs5VllxMExWWEs2WHJTbzVmdVV1c2plb0d3YXpEUC9Dc0NScDZwaS84?=
 =?utf-8?B?TFUvV1J1UXplYkJOaW5ISVBWcmZwVGQ0YnI2dmdWaStXaHllNCtjdTRHdlhk?=
 =?utf-8?B?OXVnZkh3NGVFem9DOTlscTZLenUyem4xSkpvT3p4UWlGQ2t5Q3VHdERLUlhy?=
 =?utf-8?B?b1RKRUErc2ZrbVczU3RLR1M2RHVpcEhtbjRNaVordHZCZUgwdjllWHgrclEx?=
 =?utf-8?B?S2c0WHJJT0FKNWhlMVZUa0d0UXJwc1VmaVhlN0ZHblZ5QkFtNHFxTWFzVSti?=
 =?utf-8?B?YW5Ld0lUcWFvWG1LbnhGV3NsTzlvUGIwMUJYMUNMTU9md2VsM0R3NlZoQ0Zj?=
 =?utf-8?B?NkFEbFlGQXNrRUYwZk16WjZUdkdNTGtzM1dmdUhrMENOekhwT1QrZUFBSmJx?=
 =?utf-8?B?V1dsT2lXSHVyWndzVkQzdnRzaTZMak0yb3ovZ2UrcFJwNGcyRm9ZWkczQUJL?=
 =?utf-8?B?VVZnT0Q3YWFKaWdqYzUyUXpiN0Y3N0gxYnp4alFyTmtvbjg0OXhRQmFZTDFj?=
 =?utf-8?B?Qk1hZWxtdXJydGhWYXdITm1qRk44aDdSYVJkWlg0YWNJaUJqVXNBZk9UNWtp?=
 =?utf-8?B?NmROcUd1VU9HNW83QTM4OTExeEVzRmFpSjZxT2JtNkprNGVJZWFoQ3I0WnJF?=
 =?utf-8?B?TGl2c2xJOXFwTFVocGNzVkxtUkpwUHVlQk1YRkhHc3EwV0g1STJPeDlSWGlv?=
 =?utf-8?B?Tlp2YzZKMkcwZG1iVW5WOVFodk9WLzF1UjBwS3g4dVh6SDFvTkZWaFlEc2Js?=
 =?utf-8?B?WUtET3QraVpLb1JFVU83VHF5RFVxWkhXOE1nL3pmaU1VbWduU1psekVZemJ3?=
 =?utf-8?B?U0RSdy9HWTdmTW5pREtFbC9NOE1ZZ0xGdXdoU1A2STF2c3paSEdZVmYrM0xq?=
 =?utf-8?B?akdUNzd5bXdja0JQdThSUy84eThydnl0eklDeTBxU3JjSlZMU2QrRG1pV1BT?=
 =?utf-8?B?THFZQjh2UHRoYVIrdWhiRHJ1RDRpaStza0NLVmN0Z1JLOHVjdHZRRld4UzNM?=
 =?utf-8?B?WkdmZHdVRk1nTkVGVUE0RWxCTTdKN2NQQms4VGFUM1dKQXBrZUxtSUJEVlRz?=
 =?utf-8?B?TWFCQlFveTdkb2ZPUXRYaGtGbTI3ZHFJRndzbDhJUCtPNGNVeVpaa3NOTTll?=
 =?utf-8?B?T0Fkbk1sWUFzTHpnZ2ZhUDN5ZXFMNVY0OHd5Mmt6ZERGT1NOOG9idGN1MVhR?=
 =?utf-8?Q?/n7ar/76Sy1GC0Yw=3D?=
X-Exchange-RoutingPolicyChecked: SFPjodRbKD35bN3/lzGYW9LwfNZR2KGO+J/FCp+rSpgKuyRjcM2JRy3t/r8ZB6JiZOn2nqxv5KLCXvqnDB7qbxkJC6qJ2yqKgl2Yf97pJ3lUebuGydHI7jSYHgranpXt9DOoG9DLdC/OpaG3L09R4QZbZrqI/dQ0NMm+AD4aZaU5SoIHjTpmZzx8lSBxMdE/Ix+H+s3efbtLj5ReRFxSGx5FUS5jR46qmMafRudR39nj1P6lAL7jguBnA7BIS7OrprQVdOl8rCr1iV3z7S/oyrLOXUzKKVGR6lfpL8bZMdWpMbvIx9uJ0SfQ1JPCWTTTM6Fm+0broG2wVuj0i5v51g==
X-MS-Exchange-CrossTenant-Network-Message-Id: dc848ae8-5a9b-4797-89c2-08df57819038
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:23:29.3976 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cMZ5fmbQu7H04iDw0XpagHgZR6gdZbjZX6uK2Lt+EgIbbzBO3y75I/Vwrm1H7i5qdD06eIRORP829GCrY9OEJnEIFb9dNj7wtxR+QDAmgfc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9788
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K V P, Satyanarayana <satyanarayana.k.v.p@intel.com> wrote on pon [2026-gru-07 16:45:23 +0530]:
> 
> On 26-Oct-26 4:12 PM, Piórkowski, Piotr wrote:
> > From: Piotr Piórkowski<piotr.piorkowski@intel.com>
> > 
> > Expand the GuC doorbells manager KUnit coverage to exercise the new
> > usable/shareable pool model.
> > 
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Piotr Piórkowski<piotr.piorkowski@intel.com>
> > ---
> >   drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 773 ++++++++++++++++--
> >   1 file changed, 720 insertions(+), 53 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> > index 014f2dd6f3cc3..df882c5b4e698 100644
> > --- a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> > +++ b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> > @@ -7,31 +7,116 @@
> >   #include "xe_device.h"
> >   #include "xe_kunit_helpers.h"
> > +#include "xe_pci_test.h"
> > +
> > +#define DBM_TEST_POOL_SIZE		8
> > +#define DBM_TEST_PARTIAL_POOL_SIZE	((GUC_NUM_DOORBELLS / 4) * 3)
> 
> When DBM_TEST_POOL_SIZE = 8, then why DBM_TEST_PARTIAL_POOL_SIZE is based on
> DBs?
> 
> We may need to rename these macros if these are used for different purposes.
> 

Yes, they are for two different setups: 8 gives two small pools that
don't overlap, and 3/4 of GUC_NUM_DOORBELLS makes the pools overlap.
I'll rename them to DBM_TEST_DISJOINT_POOL_SIZE and
DBM_TEST_OVERLAP_POOL_SIZE.

> >   static int guc_dbm_test_init(struct kunit *test)
> >   {
> > +	struct xe_pci_fake_data *fake;
> >   	struct xe_guc_db_mgr *dbm;
> > +	/* Use PF fixture, so the shareable pool can be tested. */
> > +	fake = kunit_kzalloc(test, sizeof(*fake), GFP_KERNEL);
> > +	if (!fake)
> > +		return -ENOMEM;
> > +
> > +	*fake = (struct xe_pci_fake_data) {
> > +		.sriov_mode = XE_SRIOV_MODE_PF,
> > +		.platform = XE_TIGERLAKE, /* some random platform */
> > +		.subplatform = XE_SUBPLATFORM_NONE,
> > +	};
> > +	test->priv = fake;
> > +
> >   	xe_kunit_helper_xe_device_test_init(test);
> > -	dbm = &xe_device_get_gt(test->priv, 0)->uc.guc.dbm;
> > +	dbm = &xe_root_mmio_gt(test->priv)->uc.guc.dbm;
> >   	mutex_init(dbm_mutex(dbm));
> >   	test->priv = dbm;
> >   	return 0;
> >   }
> > +static void require_iov_config_or_skip(struct kunit *test)
> > +{
> > +	if (!IS_ENABLED(CONFIG_PCI_IOV))
> > +		kunit_skip(test, "requires CONFIG_PCI_IOV");
> > +}
> > +
> > +static unsigned int test_dbm_used_total(struct xe_guc_db_mgr *dbm)
> > +{
> > +	lockdep_assert_held(dbm_mutex(dbm));
> > +
> > +	return bitmap_weight(dbm->bitmap, dbm_total(dbm));
> > +}
> > +
> > +/* There is no allocator for usable doorbells yet, simulate PF use of them. */
> > +static int test_dbm_reserve_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int count)
> > +{
> > +	int id;
> > +
> > +	lockdep_assert_held(dbm_mutex(dbm));
> > +
> > +	if (!dbm->usable)
> > +		return -ENODATA;
> > +
> > +	id = bitmap_find_next_zero_area(dbm->bitmap, dbm->usable, 0, count, 0);
> > +	if (id >= dbm->usable)
> > +		return -ENOSPC;
> > +
> > +	bitmap_set(dbm->bitmap, id, count);
> > +
> > +	return id;
> > +}
> > +
> > +static int test_dbm_reserve_usable(struct xe_guc_db_mgr *dbm, unsigned int count)
> > +{
> > +	guard(mutex)(dbm_mutex(dbm));
> > +
> > +	return test_dbm_reserve_usable_locked(dbm, count);
> > +}
> > +
> > +static int test_dbm_release_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
> > +					  unsigned int count)
> > +{
> > +	return dbm_release_chunk_in_range_locked(dbm, id, count, 0, dbm->usable);
> > +}
> > +
> > +static int test_dbm_release_usable(struct xe_guc_db_mgr *dbm, unsigned int id,
> > +				   unsigned int count)
> > +{
> > +	guard(mutex)(dbm_mutex(dbm));
> > +
> > +	return test_dbm_release_usable_locked(dbm, id, count);
> > +}
> > +
> > +static int test_dbm_release_shareable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
> > +					     unsigned int count)
> > +{
> > +	return dbm_release_chunk_in_range_locked(dbm, id, count,
> > +						 dbm_shareable_start(dbm), dbm_total(dbm));
> > +}
> > +
> > +static void test_bad_init(struct kunit *test)
> Instead of test_bad_init, can we have some meaningful name like
> test_dbs_overflow or something else?

Sure, I'll rename it to test_init_out_of_range.


> > +{
> > +	struct xe_guc_db_mgr *dbm = test->priv;
> > +
> > +	KUNIT_EXPECT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS + 1, 0), -ERANGE);
> > +	KUNIT_EXPECT_EQ(test, dbm_init(dbm, 0, GUC_NUM_DOORBELLS + 1), -ERANGE);
> > +	KUNIT_EXPECT_NULL(test, dbm->bitmap);
> > +}
> > +
> >   static void test_empty(struct kunit *test)
> >   {
> >   	struct xe_guc_db_mgr *dbm = test->priv;
> > -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, 0), 0);
> > +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, 0, 0), 0);
> >   	KUNIT_ASSERT_EQ(test, dbm_total(dbm), 0);
> > -	mutex_lock(dbm_mutex(dbm));
> > -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> > -	mutex_unlock(dbm_mutex(dbm));
> > +	scoped_guard(mutex, dbm_mutex(dbm))
> > +		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENODATA);
> > -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> > +	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_shareable(dbm, 1, 0), -ENODATA);
> >   }
> >   static void test_default(struct kunit *test)
> > @@ -39,7 +124,9 @@ static void test_default(struct kunit *test)
> >   	struct xe_guc_db_mgr *dbm = test->priv;
> >   	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> > -	KUNIT_ASSERT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
> > +	KUNIT_EXPECT_EQ(test, dbm->usable, GUC_NUM_DOORBELLS);
> > +	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), 0);
> > +	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
> >   }
> >   static const unsigned int guc_dbm_params[] = {
> > @@ -63,21 +150,23 @@ static void test_size(struct kunit *test)
> >   	unsigned int n;
> >   	int id;
> > -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
> > +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
> >   	KUNIT_ASSERT_EQ(test, dbm_total(dbm), *p);
> > -	mutex_lock(dbm_mutex(dbm));
> > +	guard(mutex)(dbm_mutex(dbm));
> > +
> >   	for (n = 0; n < *p; n++) {
> > -		KUNIT_EXPECT_GE(test, id = xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> > +		id = test_dbm_reserve_usable_locked(dbm, 1);
> > +		KUNIT_EXPECT_GE(test, id, 0);
> > +		if (id < 0)
> > +			break;
> >   		KUNIT_EXPECT_LT(test, id, dbm_total(dbm));
> >   	}
> > -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> > -	mutex_unlock(dbm_mutex(dbm));
> > +	if (n == *p)
> > +		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
> > -	mutex_lock(dbm_mutex(dbm));
> > -	for (n = 0; n < *p; n++)
> > -		xe_guc_db_mgr_release_id_locked(dbm, n);
> > -	mutex_unlock(dbm_mutex(dbm));
> > +	if (n)
> > +		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, n), 0);
> >   }
> >   static void test_reuse(struct kunit *test)
> > @@ -85,27 +174,40 @@ static void test_reuse(struct kunit *test)
> >   	const unsigned int *p = test->param_value;
> >   	struct xe_guc_db_mgr *dbm = test->priv;
> >   	unsigned int n;
> > +	int id;
> > -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
> > +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
> > -	mutex_lock(dbm_mutex(dbm));
> > -	for (n = 0; n < *p; n++)
> > -		KUNIT_EXPECT_GE(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> > -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> > -	mutex_unlock(dbm_mutex(dbm));
> > +	guard(mutex)(dbm_mutex(dbm));
> > -	mutex_lock(dbm_mutex(dbm));
> >   	for (n = 0; n < *p; n++) {
> > -		xe_guc_db_mgr_release_id_locked(dbm, n);
> > -		KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_id_locked(dbm), n);
> > +		id = test_dbm_reserve_usable_locked(dbm, 1);
> > +		KUNIT_EXPECT_EQ(test, id, n);
> > +		if (id < 0)
> > +			break;
> > +	}
> > +	if (n < *p) {
> > +		if (n)
> > +			dbm_release_chunk_locked(dbm, 0, n);
> > +		return;
> >   	}
> > -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> > -	mutex_unlock(dbm_mutex(dbm));
> > +	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
> > -	mutex_lock(dbm_mutex(dbm));
> > -	for (n = 0; n < *p; n++)
> > -		xe_guc_db_mgr_release_id_locked(dbm, n);
> > -	mutex_unlock(dbm_mutex(dbm));
> > +	for (n = 0; n < *p; n++) {
> > +		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, n, 1), 0);
> > +		id = test_dbm_reserve_usable_locked(dbm, 1);
> > +		KUNIT_EXPECT_EQ(test, id, n);
> > +		if (id < 0) {
> > +			if (n)
> > +				dbm_release_chunk_locked(dbm, 0, n);
> > +			if (n + 1 < *p)
> > +				dbm_release_chunk_locked(dbm, n + 1, *p - n - 1);
> > +			return;
> > +		}
> > +	}
> > +	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
> > +
> > +	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, *p), 0);
> >   }
> >   static void test_range_overlap(struct kunit *test)
> > @@ -115,34 +217,34 @@ static void test_range_overlap(struct kunit *test)
> >   	int id1, id2, id3;
> >   	unsigned int n;
> > -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> > +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
> >   	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
> > -	KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
> > +	KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, *p), 0);
> >   	for (n = 0; n < dbm_total(dbm) - *p; n++) {
> > -		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> > +		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, 1), 0);
> >   		KUNIT_ASSERT_NE(test, id2, id1);
> >   		KUNIT_ASSERT_NE_MSG(test, id2 < id1, id2 > id1 + *p - 1,
> >   				    "id1=%d id2=%d", id1, id2);
> >   	}
> > -	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> > -	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
> > +	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
> > +	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
> >   	if (*p >= 1) {
> > -		KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> > -		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, *p - 1, 0), 0);
> > +		KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, 1), 0);
> > +		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, *p - 1), 0);
> >   		KUNIT_ASSERT_NE(test, id2, id1);
> >   		KUNIT_ASSERT_NE_MSG(test, id1 < id2, id1 > id2 + *p - 2,
> >   				    "id1=%d id2=%d", id1, id2);
> >   		for (n = 0; n < dbm_total(dbm) - *p; n++) {
> > -			KUNIT_ASSERT_GE(test, id3 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> > +			KUNIT_ASSERT_GE(test, id3 = test_dbm_reserve_usable(dbm, 1), 0);
> >   			KUNIT_ASSERT_NE(test, id3, id1);
> >   			KUNIT_ASSERT_NE(test, id3, id2);
> >   			KUNIT_ASSERT_NE_MSG(test, id3 < id2, id3 > id2 + *p - 2,
> >   					    "id3=%d id2=%d", id3, id2);
> >   		}
> > -		KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> > -		xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
> > +		KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
> > +		KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
> >   	}
> >   }
> > @@ -152,36 +254,586 @@ static void test_range_compact(struct kunit *test)
> >   	struct xe_guc_db_mgr *dbm = test->priv;
> >   	unsigned int n;
> > -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> > +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
> >   	KUNIT_ASSERT_NE(test, *p, 0);
> >   	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
> >   	if (dbm_total(dbm) % *p)
> >   		kunit_skip(test, "must be divisible");
> > -	KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
> > +	KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
> >   	for (n = 1; n < dbm_total(dbm) / *p; n++)
> > -		KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
> > -	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> > -	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
> > +		KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
> > +	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
> > +	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
> >   }
> >   static void test_range_spare(struct kunit *test)
> >   {
> >   	const unsigned int *p = test->param_value;
> >   	struct xe_guc_db_mgr *dbm = test->priv;
> > +	unsigned int total;
> >   	int id;
> > -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> > -	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
> > +	require_iov_config_or_skip(test);
> Can we add this as part of test_init instead of adding part of every test?

That would also skip the tests that don't need IOV. Instead, I'll split
the tests into two suites and do the IOV check only in the init of the
PF suite.

> > -Satya.

-- 
