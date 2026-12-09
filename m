Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111E5606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 05:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TEpEZTwg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0DF510E04C;
	Wed,  9 Dec 2026 05:18:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9A3B10E04C
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 05:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796793513; x=1828329513;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Gwkem/7lRJSw4Ye+2zG1x/aT2oI6BKl5xsgG/ARQ4xc=;
 b=TEpEZTwg7Hfr2uPyAl4bST2Yc4wLC59UHY4GqMjMeGYWhzQhJoR4Gi6Z
 JIE7B0Qx2VvEekLGKUshi2hrkT3FpmBmtdNCEYnYg2tfnr1JJ33BsETKf
 MtE0OgVzi4wa/NqIl8WgaR1lHA9BQESvwk0Lpp1Kzd6IrRpfjzC677bUy
 5eSgPyN28C53v5mbBtIHJSSTx3im+8K3RjqjiZpo8nP0DNBpMrDozTRWf
 S109ZVQH2orsPmNjebNRCxzWbFZeTTb6kD3ycHTUYiNffr75Kqv/PFjSQ
 iUJ9kwaHKzPTe2o0qJ8g4/8SSom5eT69JC9D8Oam70Dx1Qe2yeUIMyMzH w==;
X-CSE-ConnectionGUID: 7FjrzXsHShugt41HTQpj6Q==
X-CSE-MsgGUID: hBjXdnVCT9CR4sLbawWr3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5654037"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5654037"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 21:18:28 -0800
X-CSE-ConnectionGUID: BcWdamJCTXyCTZwqVdcFUw==
X-CSE-MsgGUID: O8U7Pw+7StCzWEcCoaMQ3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15291674"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 21:18:26 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:18:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 21:18:25 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.23) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:18:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hL4Nzn+Gd3tZNlCmNe2Qz+AIxe2bNLJ4hceNdcBOqisreCBw73sYHUjREHp6KocrP7JEdmsqzwGbZ67RG5VHLcCH0MZbRG3JUapyJff9qagitw4CtjLTTDU1QheH+X231IBln/AL4Z4ird5dw2W2miqD0UNldiVlXjrYbXY1vjeoeNgd0dmLkZVpidA19pqcS+p5NZrK1R2af/pkgszv4kxij466Nhkz60oRfCPcyyGjPkJ1tDbl9VECamqo8IX2hMeOedhD+pVCZUDTp+6b6ne+aw4q66NzVfhMMsTJDW3Gzen+yuczciCpbZtvc41rHUGWKgUodSd25XQZ71bopQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gwkem/7lRJSw4Ye+2zG1x/aT2oI6BKl5xsgG/ARQ4xc=;
 b=ruOBkNTssjaYKdCgnoCh7UboUj9/7896zBH1XBx41U+c+8G3X+igNIGncNV28K708RhZI8MURp8MbtfYmRoqm1injgbObMuezdnsMnHfqB8DqYx5QmUM4TcOdcWJ+w8CpP+9SxNcmFnYcXWdTSZVuTgNSA8Vr9a67lm2eOhS7NkcPlydSEimWo0A2cbpmcUF76BMVdX/JLo/Vfm9IkI5GZO9niigVCNYdCSRZBNY4AObT+ESpetGy2cgYjIu5VZnCy+HvDuMGCvIfwloEys1za9gq2vBXI7xH889Uu406C3ydVF936hj26Ojvabx8Fqv1r+T2lVhlA67ens/YwjTlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DS0PR11MB7482.namprd11.prod.outlook.com (2603:10b6:8:14a::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Wed, 9 Dec 2026 05:18:22 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 05:18:22 +0000
Message-ID: <36faaa53-159f-4708-94b0-403bd4831898@intel.com>
Date: Wed, 9 Dec 2026 10:48:13 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/xe/ras: Add RAS config command to downgrade AER
 uncorrectable internal error
To: Bjorn Helgaas <helgaas@kernel.org>, Soham Purkait <soham.purkait@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <badal.nilawar@intel.com>,
 <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261208181821.GA1574150@bhelgaas>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261208181821.GA1574150@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0112.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d1::17) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DS0PR11MB7482:EE_
X-MS-Office365-Filtering-Correlation-Id: c1324403-64c5-4b4b-1bfe-08df55b3d7f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|6133799003|56012099006|11063799006|261009223027099003|10067099003|261022113327099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: TUoypb3fn6n9dnPLY2aA317wbYvC9rMx9Y7ag2OPGSS2woF2jC6f6TbzVYm5pzvItKL+Mkp2Ua6efzKQEsOQdoACqtN1gRweNUttkZbD32at0A40FbN5sOtgFRals9Dll+5jZV72T6uqSDzcZPDELmLYm7hjjCoSngAhtbI4jGEYSzv1rI7EFq0Ivrkt4mkaaBihk+1t9jncNohygb1TIb+Um5ByEkqFZTkLQDwAxM+JFBJ5GpKUkKQ+JTtNXluGd09LJ64L4WeSfbcExqnb9kjMSE81VBnaYbzOUqPsOLBgq898uSmbiEMgWdiSRil4QT+o/EqchmUUahPvTUX/YP8hIaTLrxLcJHg0K+lbJHfiIBWuRYwnxQ0iGlJgNam7lV3skSsch3a+4tP3N+w6AAPqWz1h/+1GC9HB1/Ss0rd13UyJXFAWuYBmGGuC4ncCeRgnWiwQJ8DRWEg9OputlPEf2thLTkM+wMs/8gyoHCnBnzSdfGYKIgJ08Y0G5q6yEHoBMFV/FlKu91t2K8SPiV6RO42lzwJRiwYB/gwh/AyBXHPY5SR10uYLLkYqwiKBUFAxvW0QAR+imiJ3pb5pArUNUqcmN/7kzjIZWoBGHCm0wJMj8P2O+fiZ+2jHSrlVPxPPP0uiyccZyEMweN2jtBqYIWR5dLtpPSPDxdnj25M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(6133799003)(56012099006)(11063799006)(261009223027099003)(10067099003)(261022113327099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFFRczlUTjBFRUd1VjFRVUlsRjYveVIySWxYNlZTTkdLRGU0T1NXVHVZNS9L?=
 =?utf-8?B?cUxmcFMxVU5rRmx3eVpNQnhpUUk0OVUySjFwd3dDSnJ3V2ZTckNZdDMzdTJO?=
 =?utf-8?B?Rm80SWlHeXlLbGxVQ1Y2N29MVTJnc3ZNN2xMY1pZVWUvc2pKQVFHbkpSSk9B?=
 =?utf-8?B?cnpXV0xsaU5HekR6WElJVFNySmVnOWJJcS9SM3hNWTE1ck1JN3lrSW9uWE1F?=
 =?utf-8?B?WUdEaU5DbjJYVUhydHlIQzlOMUdMa0N0OVRrdWVqL3V0M3JhaUZpYWY0ai9T?=
 =?utf-8?B?T1M1MVFYZk1UUjdpc05qc3pBTUZUYVdYUlA1MWFQYVlMK2hLWE1JNFFEUUVJ?=
 =?utf-8?B?VEl3MTdDVWw2Nk44bTdoc3o0ZjVyaVR1VnFxQklWNmVhMFIwbzVxdmI1NnpZ?=
 =?utf-8?B?UlI0cW4rVUxuMlNmQXBlUDhxcGpsRDJzRWhkbDBhUzUwV3NzVmhBL3FRUmlE?=
 =?utf-8?B?cGJGaGNLNlBlRGJLRkd2UnN2YWc0TWZHbUZ1Sy9LY3BQMGJlWDBscDdVTUNS?=
 =?utf-8?B?U05NaHdWZEI1R0M4VjZOUmJpVGk3NW5sNFJxVHcrUTUrbWF6cUZGODczZ2h2?=
 =?utf-8?B?cG5BWnJQbXBreURUQzd2cUh3VWxzN2U5OHYvZmlJRjZuU3BnVW82Njh2V1NR?=
 =?utf-8?B?dUc2ckR0ZmFOY3NHd0R2N0grS3ZtL0lsR0dkdURzOHNsT0VXKzhQQ29XcGxV?=
 =?utf-8?B?VlJiZndoYVlEOWFTYTY1MlllcmFMdHFrQXdmL0h6Y25IdUQ2NzJReFdpOTc3?=
 =?utf-8?B?VTlmMVUxbmttbURqR0FlVHVXWWhESU14N1E0dzZnazZic3pBWk9FVURENnlJ?=
 =?utf-8?B?L1hiNC8rUU9wMTZvdmpBLzd3YU5uNy9QS3YyZCtaRDhwaENoaUZRdi9LVllk?=
 =?utf-8?B?SUhVeGI4V1NSZ3dSNVd0ejQvRXFFcjlpNDNyMDJGbkZrZXdiZjdHT2F6QXJT?=
 =?utf-8?B?MnVUWFRCSmtJSVZSYWVvbXRoOU1sS0xmb2NtV0tZOVdIZUFGdmZ6RW9WK0hY?=
 =?utf-8?B?VDBhRmdJcHhoRFBBNkZWZWgvbTk5UThIb3FJVnhLTTYwMnpWQi9sc1lUNU5v?=
 =?utf-8?B?dWFwQ1pXWHdnT21rdk9qcTZMTXBuTEtaSk9abXBoam40RHNhQkFkTFB5dVk0?=
 =?utf-8?B?Uk5uVThRSGV0UGIxeUFQZHBmeWUxcUtSTUt5a3RvZWdLWHlleEsrN3FBZGV0?=
 =?utf-8?B?MFpJMlhqbXNQUEpqbGtLNUVsaVNWMExHWlkrOVVNVXV4elE5a1FSamhYU25V?=
 =?utf-8?B?elZDNGpQdHJQS0cwc1NXVDhEaCtKUnM5RVJqMkcwVG1BSVRWRnNmVGNNb0dU?=
 =?utf-8?B?b05FT2JqejN1bWpxN2RDbWZDZlU3cmNWZEU4ZVhNU0pDN3BUUUczVkx2Yjlx?=
 =?utf-8?B?MzQzZzFDRUVLanJ2NjFNcFcvSGZxblZ5M25xMnU4QjAzWEtMNnRrY0J4bTQ2?=
 =?utf-8?B?Q21RTW0xU2NKaWFDSVViL1FvK2Vtcnd3czNLK3M1cm1ReU9CcFNXY0Zhdm43?=
 =?utf-8?B?RFpwMEZqbG9TNlVWcnB0aURNNkV0NCtHL0VXRG1Zc1pnUmdsOW1RRnlnTE42?=
 =?utf-8?B?cEJmb1BOdHFjd2dIRFd2YS9PYkZXTDNzMi9lZEFudlFrTThsRjllTW9XVC9S?=
 =?utf-8?B?TDBxZVZ0NENwWW1aaE1XMGVBeUNYa1BESm9MOUUzNjdRaENTNzJmZ1IvbWU4?=
 =?utf-8?B?ZXc2dEliZWRma0xMOHNkaUk0Yjc3U1BVTUJESGV5TUR4dkdQZlpXYW1pY3VM?=
 =?utf-8?B?SGtoaEhtMmNVVStMaXZYQXRVZmUwMmRTK1daeUZaWHQvRUUvdUtGemIxRU1W?=
 =?utf-8?B?WVB2WnEzeTFhQzdBdlN0L1c1bFFiSHZRR0dWdVJLUmdZQm10ZTFYbDlTVVY0?=
 =?utf-8?B?SU5wdVM5MENHbFk5YWl1aEJTanptOUVoQ2Z6V1BFT1l1WFdmVlZ2eURid2d5?=
 =?utf-8?B?TE1HYmhmRjdYZHdFL2VERnRJUW1OeDNrSyt4YkU2anBmU01iVkx1N3dORVJk?=
 =?utf-8?B?ejBRSkp3azQycGNSZVpwUVQ0MWt2dDVaamYvNDVaS0U0OWN5bUVaYkZqQk4x?=
 =?utf-8?B?OXFSeDBhdTB5TXRhNjkwV0xNZTh2dUhzUHlZTnBDUlRoSnNwZGxKRjE1bnht?=
 =?utf-8?B?QjR1TEZNNG9BRFhFcGc3MDU2RGs1b2ZtV3lNZXZuT1l0MkxUdjZPb0YwZi9u?=
 =?utf-8?B?Ty95VjRFQ2hwc1RDaUowZDlHUjk3RVRROGlsSjd4czk2UUJBMFhVWXRrbVVi?=
 =?utf-8?B?WERiWDNHS0syM3dKKzdSTzJuVC9DTzBSOVVWcm9IV0hFL2hjSDVheTM4clRK?=
 =?utf-8?B?MGM5RisyTGI0VGFpOHFrWEpnMk02b1NKbkw3WS9NQUpQVkJuN0VuQT09?=
X-Exchange-RoutingPolicyChecked: jY3Ek7bJJwz2CXaAEuL6lyL69xYFy7GXvPnYaKPV6FVulL1ggA7IGMxNSABRUQfNeWONMyqNF9BSf4yuZYOKMMQPvb8p6OnRUHt/3bOykohGgC2OPVe5nSK/QKsMYvYG/3dqGu04yp0Doi4CzqtZCGXWVbBVSqwCNfTmMOoeC5xRp9XVsKEv+cdPZl5UeWol/gf+xN4+IIEDHk94/WbMgVe8q4Zs5Sv74wnQqevGqJRagE6VB3ASpOCy618K1zeHErkDx4J160doCenAhoX8L0b6zjbUOtcqAw9i8YRiZx8udCB+dKQzoXyhBAcCCMpH4zqy0sq62Ww9pWQQxaqgHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c1324403-64c5-4b4b-1bfe-08df55b3d7f1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:18:22.5190 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vd5jHegBh+YkX2x953lkmG3SOc9F0A8RJ/6vLjLJZ1DUBQX8tRmAFqFHadYEmW+H6Y6M8+f7XNSTmEO9kudy+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7482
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


On 08-12-2026 23:48, Bjorn Helgaas wrote:
> On Thu, Dec 03, 2026 at 11:14:51PM +0530, Soham Purkait wrote:
>> From: Riana Tauro <riana.tauro@intel.com>
>>
>> The driver downgrades the AER uncorrectable internal error severity of the
>> upstream switch port (USP) to non-fatal, so that errors can be handled
>> by the driver. This is done by writing the AER registers of the USP
>> directly, which is only allowed when the OS has native control of AER.
>>
>> The OS does not have native control of AER when the platform uses firmware
>> first error handling or when native AER is disabled (pcie_ports=compat).
>> In these cases the driver cannot program the USP AER registers, so request
>> the firmware to downgrade the error instead.
> IIUC the first "firmware" refers to platform firmware (doing
> firmware-first error handling), while the second "firmware" refers to
> something on the GPU itself, which is a little bit confusing.
>
>> The firmware provides a generic configuration command to get or set
>> firmware owned RAS configuration settings. Add support for this
>> configuration command and use it to request the firmware to downgrade the
>> severity when the OS does not have native control of AER.
> I guess the *GPU* firmware provides the configuration command
> (XE_SYSCTRL_CMD_RAS_CONFIG) and does the downgrade?

yes, the gpu firmware provides this command

>
> In "firmware owned RAS settings", I don't know if that's platform
> firmware like BIOS or the GPU firmware.
>
> In the "!pcie_aer_is_native()" case (e.g., firmware-first handling),
> does XE_SYSCTRL_CMD_RAS_CONFIG change the architected AER
> PCI_ERR_UNCOR_SEVER and PCI_ERR_UNCOR_MASK registers internally?

It does unmask and downgrade the severity of uncorrectable internal error.
According to pcie spec the default is unmasked and fatal for this error.

> If
> we read them later with lspci, do we see them changed?  If so, it
> sounds like this breaks the _OSC-based BIOS expectation that it should
> be able to see and log all errors.

Thank you for the inputs. Will check the _OSC implications with the 
firmware,
and will rework or drop this patch if it breaks the expectation.

Riana

>
> If XE_SYSCTRL_CMD_RAS_CONFIG *doesn't* change the AER registers but
> instead prevents internal errors from ever being reported as AER
> errors and generating ERR_FATAL or ERR_NONFATAL Messages, I don't
> understand why you would need to check pcie_aer_is_native().  It seems
> like you would just do that unconditionally.
>
>> Signed-off-by: Riana Tauro <riana.tauro@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c                   | 65 +++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_ras_types.h             | 58 +++++++++++++++++
>>   drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  2 +
>>   3 files changed, 125 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 9415e4f45b80..a4bdd6f8125f 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -3,6 +3,7 @@
>>    * Copyright © 2026 Intel Corporation
>>    */
>>   
>> +#include <linux/aer.h>
>>   #include <linux/bitfield.h>
>>   
>>   #include <generated/xe_device_wa_oob.h>
>> @@ -496,17 +497,80 @@ static void get_offline_list(struct xe_device *xe)
>>   			      &response, sizeof(response), &response.common, false);
>>   }
>>   
>> +static inline const char *action_to_str(enum xe_ras_config_action action)
>> +{
>> +	return action == XE_RAS_CONFIG_ACTION_GET ? "get" : "set";
>> +}
>> +
>> +static int ras_config(struct xe_device *xe, enum xe_ras_config config,
>> +		      enum xe_ras_config_action action)
>> +{
>> +	struct xe_sysctrl_mailbox_command command = {0};
>> +	struct xe_ras_config_response response = {0};
>> +	struct xe_ras_config_request request = {0};
>> +	size_t len;
>> +	int ret;
>> +
>> +	request.config = config;
>> +	request.action = action;
>> +
>> +	xe_sysctrl_create_command(&command, XE_SYSCTRL_GROUP_GFSP, XE_SYSCTRL_CMD_RAS_CONFIG,
>> +				  &request, sizeof(request), &response, sizeof(response));
>> +
>> +	guard(xe_pm_runtime)(xe);
>> +	ret = xe_sysctrl_send_command(&xe->sc, &command, &len);
>> +	if (ret) {
>> +		xe_err(xe, "sysctrl: failed to %s config %u: %d\n", action_to_str(action), config,
>> +		       ret);
>> +		return ret;
>> +	}
>> +
>> +	if (len != sizeof(response)) {
>> +		xe_err(xe, "sysctrl: unexpected %s config response length %zu (expected %zu)\n",
>> +		       action_to_str(action), len, sizeof(response));
>> +		return -EIO;
>> +	}
>> +
>> +	ret = ras_status_to_errno(response.status);
>> +	if (ret) {
>> +		xe_err(xe, "sysctrl: %s config command failed with status %#x\n",
>> +		       action_to_str(action), response.status);
>> +		return ret;
>> +	}
>> +
>> +	if (response.size)
>> +		xe_dbg(xe, "[RAS]: %s config %u, data (%u bytes): %*ph\n",
>> +		       action_to_str(response.action), response.config, response.size,
>> +		       (int)min(response.size, sizeof(response.data)), response.data);
>> +
>> +	return 0;
>> +}
>> +
>>   static void ras_usp_aer_init(struct xe_device *xe)
>>   {
>>   	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>> +	enum xe_ras_config config;
>>   	struct pci_dev *usp;
>>   	u16 aer_cap;
>>   	u32 status;
>> +	int ret;
>>   
>>   	usp = xe_pci_get_usp_dev(pdev);
>>   	if (!usp)
>>   		return;
>>   
>> +	if (!pcie_aer_is_native(usp)) {
>> +		config = XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL;
>> +
>> +		ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_SET);
>> +		if (ret)
>> +			return;
>> +
>> +		/* Read the configuration */
>> +		ras_config(xe, config, XE_RAS_CONFIG_ACTION_GET);
>> +		return;
>> +	}
>> +
>>   	aer_cap = pci_find_ext_capability(usp, PCI_EXT_CAP_ID_ERR);
>>   	if (!aer_cap) {
>>   		dev_warn(&usp->dev, "AER capability unavailable\n");
>> @@ -541,6 +605,7 @@ static void ras_usp_aer_init(struct xe_device *xe)
>>   	pci_save_state(usp);
>>   	dev_dbg(&usp->dev, "Uncorrectable Internal Errors downgraded and unmasked\n");
>>   }
>> +MODULE_IMPORT_NS("CXL");
>>   
>>   static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component)
>>   {
>> diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
>> index 02d5a15f8c16..d8bd6592e19a 100644
>> --- a/drivers/gpu/drm/xe/xe_ras_types.h
>> +++ b/drivers/gpu/drm/xe/xe_ras_types.h
>> @@ -60,6 +60,30 @@ enum xe_ras_recovery_action {
>>   	XE_RAS_RECOVERY_ACTION_MAX
>>   };
>>   
>> +/**
>> + * enum xe_ras_config_action - Action requested for a config
>> + *
>> + * @XE_RAS_CONFIG_ACTION_GET: Get the current state of the config
>> + * @XE_RAS_CONFIG_ACTION_SET: Set the config
>> + * @XE_RAS_CONFIG_ACTION_MAX: Max action value
>> + */
>> +enum xe_ras_config_action {
>> +	XE_RAS_CONFIG_ACTION_GET = 0,
>> +	XE_RAS_CONFIG_ACTION_SET,
>> +	XE_RAS_CONFIG_ACTION_MAX
>> +};
>> +
>> +/**
>> + * enum xe_ras_config - RAS configuration options
>> + *
>> + * @XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL: Downgrade USP AER Uncorrectable Internal Error
>> + * @XE_RAS_CONFIG_MAX: Max config value
>> + */
>> +enum xe_ras_config {
>> +	XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL = 0x01,
>> +	XE_RAS_CONFIG_MAX
>> +};
>> +
>>   /**
>>    * struct xe_ras_error_common - Error fields that are common across all products
>>    */
>> @@ -526,6 +550,40 @@ struct xe_ras_set_health_response {
>>   	u32 reserved1[2];
>>   } __packed;
>>   
>> +/**
>> + * struct xe_ras_config_request - Request structure for RAS configuration
>> + */
>> +struct xe_ras_config_request {
>> +	/** @config: Config id, see &enum xe_ras_config */
>> +	u16 config;
>> +	/** @action: Action to perform, see &enum xe_ras_config_action */
>> +	u8 action;
>> +	/** @reserved: Reserved for future use */
>> +	u8 reserved;
>> +	/** @size: Bytes valid in the payload */
>> +	u32 size;
>> +	/** @data: Payload */
>> +	u32 data[16];
>> +} __packed;
>> +
>> +/**
>> + * struct xe_ras_config_response - Response structure for RAS configuration
>> + */
>> +struct xe_ras_config_response {
>> +	/** @status: Status of config operation */
>> +	u32 status;
>> +	/** @config: Config id from request, see &enum xe_ras_config */
>> +	u16 config;
>> +	/** @action: Action that was performed, see &enum xe_ras_config_action */
>> +	u8 action;
>> +	/** @reserved: Reserved for future use */
>> +	u8 reserved;
>> +	/** @size: Bytes valid in the payload */
>> +	u32 size;
>> +	/** @data: Payload */
>> +	u32 data[16];
>> +} __packed;
>> +
>>   /* Device structures */
>>   
>>   /**
>> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
>> index 50b1d9abaf1f..cf75c21fffa1 100644
>> --- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
>> +++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
>> @@ -38,6 +38,7 @@ enum xe_sysctrl_group {
>>    * @XE_SYSCTRL_CMD_GET_HEALTH: Retrieve gpu health
>>    * @XE_SYSCTRL_CMD_SET_HEALTH: Set gpu health
>>    * @XE_SYSCTRL_CMD_GET_INFO_QUEUE: Retrieve a chunk of info queue data
>> + * @XE_SYSCTRL_CMD_RAS_CONFIG: Get or set FW RAS configuration
>>    */
>>   enum xe_sysctrl_gfsp_cmd {
>>   	XE_SYSCTRL_CMD_GET_SOC_ERROR		= 0x01,
>> @@ -52,6 +53,7 @@ enum xe_sysctrl_gfsp_cmd {
>>   	XE_SYSCTRL_CMD_GET_HEALTH		= 0x0B,
>>   	XE_SYSCTRL_CMD_SET_HEALTH		= 0x0C,
>>   	XE_SYSCTRL_CMD_GET_INFO_QUEUE		= 0x0D,
>> +	XE_SYSCTRL_CMD_RAS_CONFIG		= 0x0E,
>>   };
>>   
>>   /**
>> -- 
>> 2.43.0
>>
