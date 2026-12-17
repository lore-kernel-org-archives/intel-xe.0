Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C2C606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=STiKUsHk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F3B8113409;
	Thu, 17 Dec 2026 22:00:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D29A113409
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797544835; x=1829080835;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TMLM6clMmK1BEPWqhlZy10WkFlDvVkAAjlIXoEI9gKE=;
 b=STiKUsHk5VyyptRRlTlCsvRRdV8IOYT9L+7hL20QEEYH5qiinmWBiVdM
 OBlbuNx4tdYVM+TC996kW4ROu4Xnqw0WgVKgdoiNjcCNgn3/cSnMK4jlY
 7HYE4nZM8x/ZF8z5c9q3mlhcGGTE6cMzVW3CyZsdfpJonJfp52U6ZfYOB
 OGJclJH4VySvEgpAE8LRy7ktDB9i+xb6QBVfIZudL6OIAPfExqxFhM/rP
 y4dQudkfbhilHVIp9GaPo2E9G6RCKIpKxdYVCEay0BVYLOV8P7SGblJEJ
 OjvLbnqOgkV12lUjbNioO0ibv00nDJHjbH4UpcCbnkIcHDVmFKadDlh8X Q==;
X-CSE-ConnectionGUID: hoIVCMEoR1SsBAldITiJjA==
X-CSE-MsgGUID: awh4SZm4QqCWguvIEQRZiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6607527"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6607527"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:00:35 -0800
X-CSE-ConnectionGUID: LdDA3LjdRQqrgUXkgAiysg==
X-CSE-MsgGUID: yNlevu5OQ4WFOXoqLyyTtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17711786"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:00:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:00:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:00:34 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.69) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:00:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yBtzlRwc0ZLjm/lGUgJSxypkeGYBdFdq8VMAqPnBz/OsgBxO98lwzXhs6q8yib3Nlf8yKDxysU4g5R4KjHYRAOEM2KDsyCSm1KuOuqoVVcv/SHD8VtTgZGzBoKiExpJ5p4EZxeV7RI1QF4C263qZGXtu34lvLCwy9gKMOSE5iX2JyRqJr1r0+wZ3LG15uVnj68HVI1BYsvKtUdKlxBce7ws1MT8lQZjMTwQI9UWZ69/WaNbg/+8pdhfs0itQc7g2uXw2e4smX5AzqR882UxzEugXPqQU1Usj11nJxBF30z2ErMqUwtQOxyNRBjne4OvemV1Zr87VvAqeV/DdHTvA8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TMLM6clMmK1BEPWqhlZy10WkFlDvVkAAjlIXoEI9gKE=;
 b=KfX1iFaYoXaIB7nwDZxDvedz2qeu5WFYbivJU00VH3RMBJYcPRm3rASI3UKnUznnebg6tsE3ppStob26NZAFwp2E6VyWPk4BB5ygv50nNZ+J7+SGwT2Pa2oa/L21zCMRWZfI9MpTykyhyf5+rshpiW4s614Yvjrprft3QhaeY2De5iglV1Ex27gW77iZLo8VLSnMIIAI8LMK7G+2fwriNNt7sh/qW9fvWxiXpgcm1vpeayLC4nYFzD2YwExPTdyfCwHTJPBYoda2BuT2R/gOOBrhQ9jc5trwmMF7vySYssFBR/0UVcdiQYi6tVs8MTCc0OTfM4dOfkRvZCZWzhziig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SJ5PPF01FB7113C.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::804) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 22:00:21 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 22:00:21 +0000
Message-ID: <57861bf6-7d02-49a2-8442-02ad1e452768@intel.com>
Date: Thu, 17 Dec 2026 14:00:19 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 02/15] drm/xe/vf: Enable VF debug logging only on supported
 GUC versions
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-19-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-19-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0064.namprd03.prod.outlook.com
 (2603:10b6:a03:331::9) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SJ5PPF01FB7113C:EE_
X-MS-Office365-Filtering-Correlation-Id: 082038c1-4d5e-441c-ebc2-08df5c8924ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: s49SKhV0f47zm/fSzuSPBpxrez6hlPMlHSrl5krOo3yc9ArP34/0IO47TOcoymuCrpDXVrrRgdK5r1nJrTDf3c+JKi/iyy/0CkUs6eLm8kUHvHUoDGxlMnJO2mU6Fm9brELFxfyfiISjytMIuMzRwHOfez6Z7L4iuCiifcEwR4DUqyvZn5V0vlv43FQ5El0ClbrMNGD6Wuq36IuQa7JTWB1d+/rfw+5pul7V+MQyK3aKUO1pYzV7ncbwvTAnYT0QCUW18ntOvSospQOQ4/3oYcIVWNGy2+rrqEL0kpBoROR+xwDedMNPO3d+TFx1gvfaJRpFGX3Pj/Hom02ZpTmw/WMGFvhLiSDEA1lBhAddGcWcJbaPCIEN15LKNyiiETCGvA3jgJ3tRqnik5UsPppFqkdB8xH7qKV54FNPUywYYSokudYJ6rmuA20EXuas39bCBu/XP80aAUqQCucWN5sRYr/Yzu100w+S0w9P+oTYzKOVrSxqSbNlIR7LRbhOK6kPwxHE98Jz2MMxTFcAYFg6nqDRm4+Nng+3kAEhj8iofdKrqlDCQ2miDksrSvI5aP1nwo9+X9rEPhq1HqVGfmMblrTKce0zVVTWxzFLmcrGFCIh2L+BWPKQ7sx5Vau2VYxswGHIA4C1j6Zxg2UPkkjTUSs3Bv6zx874ZJRNOlm5dR8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2pRcDd5b20rbmswL1NhNWNka1ZrQTJwQWRIOWFwdkFaT0ExWGRsNnRESFVQ?=
 =?utf-8?B?OW0yT2YwU1BIc2JYTklaMkY3MHllVm5ITFNuK016RjJmZWNPYTkrU1p5Nkhr?=
 =?utf-8?B?VTVHTmk1YXc0WUJUbnRuYlN1cXc2a0F0NzdlQUtFNVZnU0dWVmdTNUtITnpH?=
 =?utf-8?B?Qk5CR1RYOHYxOUo5dGhjdElMaGF4RW9ocjRGTWxqdlpDdUY1OEpXSzE4NUEx?=
 =?utf-8?B?ajdBWE1TcCt1L2FpMTJxZm1RUUpkTTlzeGIyVUFleHNOQzVzUytMODUycGRH?=
 =?utf-8?B?Vk44TE50VVB2aHM0MHZnZDAvb0cwRGhsaXd1NndMN2NZTk9LOXpFb1R1QXhr?=
 =?utf-8?B?SDJjVGhhajVnemNUcDl1WHBnK0lwZXF4WFVIUWNXOFJ1ZU9pZjJQcVVpNFc5?=
 =?utf-8?B?c0ZYQmF2N3MzUFZYVkhBcnpnaEVyMkdHWlNuSkFXUjVlNDhJamw3RTNxaGo1?=
 =?utf-8?B?Y2JjdWd4bkplRWhQZCtrVVFDcVpVaXNpN3VWcW5CS1d4N1YxbTJZV2NrTzM3?=
 =?utf-8?B?VUpSY2UwbmhaQ1hZZWJCdzJPZXEzMHora3lEbUlGZkM1SEVqU0FITTNHUkg1?=
 =?utf-8?B?WW0vaExhRFFPM1RKbFRYZG52eXR6MklqZUFEekZFbkk0UEhqYTFaZUs1NG1L?=
 =?utf-8?B?dHdOK1BJRDhVK0l0R3pBTHpMYkJ6ZUFwRFJKeGovZW90d0NPVEE0WlplQ2h1?=
 =?utf-8?B?VmZ4WThKWVFVR0dWL2krcWE0SjlRcFJ0M2JrSWpSTkh6MUVvcVprVWIxMWli?=
 =?utf-8?B?OStTZ0xtWmliNnYrN01OR0R3eHJNU2pLWjlhV0NrZXhzQjdiaUVPSVNSSE1J?=
 =?utf-8?B?ZXFWL2pRMTZJVzdud0M3d1FabzdMQWlCekhwaXFJVXR5SUxYcUg0THEwa1ox?=
 =?utf-8?B?RmtobUtyYjVUaElYTTZ4UHFqd3RRdTFRRGhhd0RZQXRRZ25odEdNY0dOaDhI?=
 =?utf-8?B?NGlGVm5GUDNSRWtTbDh4MjBHd2JGcnZEcXY0RTVqK2xoN3dJUllRak5BbS9p?=
 =?utf-8?B?Tlk5Y0pxRGVVemZVcVVtMjg1OWd5dG56QTJmcWF0WGt5Y3BzQndCdXh2R1lW?=
 =?utf-8?B?K250NGFLL01rY1NSSTczZTlPbUlDdUdjVFhHS0R6eHdVVjc5YURrYVhWN2VU?=
 =?utf-8?B?UzJMbnJrUGJydFRUTGlDS1RKdDIzekNza2FKTndjOGVhVGgrZS9raURPLzcx?=
 =?utf-8?B?T1M0MjNzWnNWeDhnVGpYRVpGOEhEeWd0dC9MUVZ0Qll5eGRKMWhZSHBvbWly?=
 =?utf-8?B?d3hLVVczcWFybC9UMTRvdlJEemlHKy9aS3ZCaEtIbUpYcDVUQ3ZoTGZIZUVN?=
 =?utf-8?B?Nk41MWpRRXNSVnJVV1czbWIveXdORWhITkRZK2VFalUrNVNQUTBHY09wdkRN?=
 =?utf-8?B?UzQ3ajB4YjI0QVdrOUs1STFBaStIaXBXbG52SllEME1qODVQR1c5akFkTUpt?=
 =?utf-8?B?WllBam5jRm02a2pmYkxYbVJoam5OSThCVVBSeE1PaFQ4TkdUeWU4WkM1TkJq?=
 =?utf-8?B?clBKcUF5eXhkbEd1VVNOM3hSazdhczV0RzcrWFpaK3FKSU1JZlVGVTUwamU1?=
 =?utf-8?B?dW9mbjZ1b2hVRXBVZGFkS0YzQVF1T1NtZFV1MzYveGNXUjVWbDNrOWxUaWxN?=
 =?utf-8?B?UmhocUovbis1dG1qN3E4RTRhT09EekVraWFHU0ROY3ZiTy9YUlB1anltNUw1?=
 =?utf-8?B?MUo1TVZtMXRyQ1VUeDlkbFVxblFvdkxPalM4NEMvcktBYTRPbURWUGRoS3Jm?=
 =?utf-8?B?WXVzOVN4L1BlOVhIdDFtNmtzalVvNFRJaUJGUEM0YzZaU0xlM0pSMmRwY2lx?=
 =?utf-8?B?VlI1N25PVWRMK29NWlJwb2lTVnl3dy8yYW9mUVltemZxN3lsSXJlZUpZN2Y4?=
 =?utf-8?B?UzAxTDF5Yy9SYVhXYUNlTStnNER6czM0TG5rZWxJT0l2YkwyMXZUYnhlejdD?=
 =?utf-8?B?Zm53YnArdlZDcFF4VjBoWXN3Tk8xdmhRcENJS1YyYnRzZWYzOHh4NjBZN0Yw?=
 =?utf-8?B?WTdjQkZPYzJtYTlEbWFiRlVLOW5HcU0rUDl6V2RGWmJkdlpIWkQ1Tk1pa2Fr?=
 =?utf-8?B?bjNxVFlaTWZXMkpVRTQ1czN4ODFtQU9Fb1ROQ2h4dUxXb3AySm40bVhYOGo5?=
 =?utf-8?B?L3FhR2UrSUx5RFNFMDV3YkFUZnZsYmlEVkNXSGNNYlFydjZQV2U2R0dIRDh4?=
 =?utf-8?B?dmVHQTBVZVlYWG9ZcFFMdmYrVnplMzRydnhjTUdGS21mMzJzSkhTaEtSTzlI?=
 =?utf-8?B?RDF5bHc2T3cwMXcxa1R0bkZwKzZaSElwWGIrN2ZyaTVxZlJKRXlYTCtydkRw?=
 =?utf-8?B?RDJudHRPUE5uVytSZTVEbGtZNW1GdVVPZUZWOEt1QmpZN213SG1rS0tUTlpK?=
 =?utf-8?Q?cwp+6GN4ohdFJVbQ=3D?=
X-Exchange-RoutingPolicyChecked: S7ahM07SMQcf9uW5nQwt9Ai5Urd+PiXfClj6OWjWWmJUeCIzE7PD12JG0ibPrOjqEvIlqoS2dSd6bxmO2yyxH8qcfaf7eGK7iBaXpdZudbOMspUuVHKlbjIYCjk8r3U+9TUgE+9tHkvzI7St5gzOsuXK6VsEKnktfBreRH1QY+4gQHebHGLK4XD9ggHqmRQzzVPckf2lsoXzSitenRsGVlDJCzEZeIVSVIpzj2Ji1yNFsgf9Th6ppeN/PC3PcShUMSwrX0M0GvXoL6u2fqlSkOPJeuSlTCfuWGbyCBj/9B34CMfso3vlRZo31mUnyhbiWbwE0M+l7Unun6MINhNCBw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 082038c1-4d5e-441c-ebc2-08df5c8924ca
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:00:20.8611 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yuzfcz7kzGf5LACNMJb1WZ70dTIZwYnMc5l2CPNoSS8loNqZizMt+nmkPjGvqPvLcvrPNJYIIFtGeocIChDbeQkLkEG5aIUNf+xnOHTY95s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF01FB7113C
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

On 12/16/2026 5:34 AM, Satyanarayana K V P wrote:
> VF debug logging is supported starting with GuC 70.85.0 (compatibility
> version 1.48.0). Gate the feature on the GuC firmware version and keep it
> disabled on older or unsupported versions.

The title and commit message are confusing, because you're not actually 
enabling/disabling anything here, just adding a function to check that. 
Given how small this function is, I'd just squash this patch with the 
first one to use the check.

>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> ---
> V1 -> V2:
> - Moved xe_sriov_vf_debug_log_supported() to gt level from device level
> (Daniele).
> - Updated xe_gt_sriov_vf_debug_log_supported() function (Daniele).
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 18 ++++++++++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  2 ++
>   drivers/gpu/drm/xe/xe_guc.c         |  4 ++++
>   3 files changed, 24 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index f28af714e784..1f816e33ac14 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -1694,3 +1694,21 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt)
>   
>   	return atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
>   }
> +
> +/**
> + * xe_gt_sriov_vf_debug_log_supported - Check if debug logging is supported for VF
> + * @gt: the &xe_gt instance to check
> + *
> + * VF debug log support is available starting from GuC compatible version 1.48.0.
> + *
> + * Return: true if debug logging is supported, false otherwise.
> + */
> +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
> +{
> +	struct xe_uc_fw_version guc_version;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
> +	return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index 89226420884a..1f4518858678 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -44,4 +44,6 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, struct drm_printer *p);
>   int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
>   int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
>   
> +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 220103877413..43076e9c5f89 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -835,6 +835,10 @@ int xe_guc_init(struct xe_guc *guc)
>   		ret = xe_guc_ct_init(&guc->ct);
>   		if (ret)
>   			goto out;
> +
> +		if (!xe_gt_sriov_vf_debug_log_supported(gt))
> +			xe_gt_warn(gt, "VF debug logging is only supported >= 1.48.0 compatibility version\n");

This is not an error, so it shouldn't be printed at warn level.

Daniele

> +
>   		return 0;
>   	}
>   

