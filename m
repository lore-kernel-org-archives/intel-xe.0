Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30E5606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JIrkJ/bk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97BCA10EB48;
	Thu,  3 Dec 2026 20:14:20 +0000 (UTC)
X-Greylist: delayed 426 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 20:14:15 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23E5810EB48
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328855; x=1827864855;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=5v4yuTE5kqtaFk6o/QQ3ahK56Va5rWSXvuFOTQLrfOw=;
 b=JIrkJ/bkBBAV8b33aigwJbLjLnqe5ovkXMb0SzXCo4H3bK0XX7mpy6Iz
 XSw68Yq0s4ucE90MlxFiHRCHLIvPOkEK8y3qbZPq0S/o/2rIV3NyuO5yg
 hPuclu8+hi3RPI4aXHMFXiMhDRegd5gYjSlZecwar6Fvh78tHsuv8IVIb
 ZK+Gp5ZXYwUfLl7HL0OMxn2NS7Y7dep6oOY2i+UeBYVx2XQEe2ZH2KAHj
 wsuElFieHXq34uz+kgh5Sp1pQLMaAKvfXC/LfCiUHbAUBU9Q0iY8c45+4
 ucE7IDSOsYqx4n950nOTMRjHjNuJHwX1nGS/CzPh7ZARRYnVLcPQulF8A Q==;
X-CSE-ConnectionGUID: oENW/DJwTp6UljZsz4wdSA==
X-CSE-MsgGUID: M0yuXtXqSiSexEzWlRduOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="6715"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="6715"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:07:08 -0800
X-CSE-ConnectionGUID: SWf3k49jRHm/XB0s7o6TYw==
X-CSE-MsgGUID: lravL5KDTICmw/z+HMPhNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15657926"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:07:09 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:07:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:07:08 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:07:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fd/2pANaLfRkIzizXOdsP8h2qdK6ZUdj6QqP7SYG/yEYZqZ9UzXL72dmHPlPNvV3SjO64CS/927sYZuE42tmSyqpX5wc/DbUEArCtaJ4rkrmg59wmtJ2r75cqodxn3ZtopGwh8VHCgBuzCnba/xqvu4x06FwcMk+cABT7ZKnr6ehuan8PI64qC24LcDWJxpCxWdtlHQMG9BUSF8HFINOWxdGTIhQecddxog054Dh0zNgOriYSgbogWJn6nM6cXkwU09EKn5UXdKK5Xscqxkz2mXkWq0rzDdZNm5DCMzMOALp0kpY1nS+gKmbDg7goOMSiJc++vQnKQIxGLvCrIhsKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PXgMoHcn1Yaw2IeBv67RqOhCo545hGjZChhtGEhXoqE=;
 b=JuZqWgo8zQeyEihSB1cvtleo95ygP61xeLgp6z10OTmebqOQLqGCCx5EdXvkNQdFPblKCbMe39s/5U8m+j0A5+ljog7DX9+XxLScQCVLXUtVVci0RZSGmUxXA70wU0C5trKV/ZPuyKFvfPHqRnHb/ByxwV3JWdm/46u+Sh026irF1PH46XAIGfcVX/yaD2jPcsch7h53aSJ65u4HiaVDeNW62Yev1t/wr9bcoHpUw4RJAruv0Tcu2Mjx/BOJO0x6CAzQI4uPLvahdTibDPKEbOcDg/urU7lh8TaFP5n1aBO8g5i/Gh+LgVqPaG+cJQjfn4E+oXsMXs1vevjJEKk6zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB6975.namprd11.prod.outlook.com (2603:10b6:510:224::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:07:05 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:07:05 +0000
Date: Thu, 3 Dec 2026 15:07:02 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: =?iso-8859-1?Q?Pi=F3rkowski=2C?= Piotr <piotr.piorkowski@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Matt Atwood
 <matthew.s.atwood@intel.com>, Satyanarayana K V P
 <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: Re: [PATCH v2 3/5] drm/xe/tests: Test shareable GGTT alignment by
 GGTT address
Message-ID: <axHL5sB2x72uH7_J@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
 <20261203181408.362175-4-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203181408.362175-4-piotr.piorkowski@intel.com>
X-ClientProxiedBy: SJ0P220CA0010.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d08b44b-7216-46db-6dde-08df5179008c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|11063799006|261102123227099003|261022075727099003|261009223027099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: weoE7BODCrZjmOtEluOtzudDqXnKfThmppz4sGq9QK4OXiH6XmxRaGZXvu+TlgBm+/c3ukJfYI0gCXYbMzxc9WXqYrh64/XdAw2wXr4qn1trKOThnPzD/DlhfbhKWR4KMOl3C77HiXSOX5EItVH9c7uBUiosK6vMk0EfrOpHzFny2NlEZ9u0ZpEMJBty7KRaQciT/lCqNKUUtUBhvGsEjpw0BpJnRRhAH5BI8AXLA6goHglpGha9ng2xrbqA+IL6ShGHdiVDArWT9LWavKDZBUhQ4mCAR/sCIj2Db0Fu5Mn1qPhb5DlclsMk4WxdaaIH7FIItQAIdMUhRV9jmb/wZOWH1yuu6M3TrQdm3YRY38n2UGnOukiE/MHr018Hhy/1AlBXCmfoT37LZxJH5VnYRFmlJYfEdc70AYzbGp3YDbMwEp869RfNHrtpHlNtmewVUS34DTP/zgW3CDJDEvgUauGNq21vYvGH2J8L+SSjdCdo4H7oAhVcxgKec54abpwzH+zXsq7DAXzPlBw5+wfxy814w/tdpTnZOabk567935/k1Q7TW0bTTf71jL79v5EsZ1rpE7oz1uStwG7uXlPl8Y5b/rzPlox8CMvevDRN7Zxg6cm0xZiWZw+brOruNz0+4WwMZdZ459ouy0/Qx9yhsJHRZ5SJKk45facAe7i2mV4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(11063799006)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?W0GoZdlT51pMtU/fNYV3B81aYRGoeKqsTE9jQpawgwnhT+10AHuuVKyFTz?=
 =?iso-8859-1?Q?kEqsoTj5ysuX/GdhbRnecdFlrqht4/sBSrLOTPtO4lVycwYlb25dERRkIk?=
 =?iso-8859-1?Q?ESQm/lvacE7VH4z5YzwPYFgECHIbh3ETo5E302WY+ieOwplEb2t31rgIIh?=
 =?iso-8859-1?Q?Wu0GGX/+Kd31UCsBOaG1LyZ4mDYxeT/iyzjc4JjyV3ew+csXSR4WHWJepH?=
 =?iso-8859-1?Q?HaWnVCtUqF34qNjyBglULOCfj3w5Re16uyaVhcY7ahvoNs2qVJ4NAyqOkZ?=
 =?iso-8859-1?Q?7U1BDbF7LsFKqoAiIDEFTutjkrHsC6GwLI2GG2TxRgk9llqpdz1e/f5My+?=
 =?iso-8859-1?Q?ODDU7p4MdGCx+C1J3odgVyLq3DrbVRXDsh0+HzWuRx59udItk6ZfsKKBNi?=
 =?iso-8859-1?Q?x+DwgJhqmHJJ7Z38Fi752t4NFvw1rZrViQn1Mw4I7APbjES96RPkmBT0gR?=
 =?iso-8859-1?Q?isLMjOJHzilyYCGqFA3BOihfuDl8pjuaWZylQC62C5jsZo0hw0/m6qB/kJ?=
 =?iso-8859-1?Q?dBjuY+OEII7rbbcUnUWJQrt8EuCT4Yps3deL6OSwqGj5p/uOzoIcoKh9Er?=
 =?iso-8859-1?Q?y98bOaOPVGEd3dCiDJU/3VRAXvfwIhvbMzhUJV7sWGfuxPXH3xDeBHgMuH?=
 =?iso-8859-1?Q?9SMlbVhnEVi4MWrb8W1vEIEBIxV8hHvn+w+52zX7Mvry5mNQamJyczmHeX?=
 =?iso-8859-1?Q?PvfCA2kNgpbi5YTUUme0vV6lFmYYOKFblFw6FIiDN705b3alogvQGujcEJ?=
 =?iso-8859-1?Q?MUXmjy6f6nsWz0IhhR3XjvT2iirZ491nnHBPvcA4OZCxU4eHAnqtL6pmkF?=
 =?iso-8859-1?Q?Go6iSD+GxJR43Fe8c9a7IiBvyEQBBSvML8fpcW3bSEnGigH4lHeWVdSa9h?=
 =?iso-8859-1?Q?GCVCMe4ycIZQOaz/nKqCW8nfgQ64qYqKFe4+6sxVSByCu5rp5otMI1XHhz?=
 =?iso-8859-1?Q?v0eSgcxQxl6vnS0HXT6kxnoIK9li8vlc64FfpqFTmwyZA5GhCOfibS7sCp?=
 =?iso-8859-1?Q?nQin3JEdiwZW7uSaSLhnCxDwc0t8QnCk/a15JFqevEuUd0urT6lQbEHUH6?=
 =?iso-8859-1?Q?vw4lr8oQp1c5E4tUc0WYAUzrM23kBT8eg7VVnDR0iNvtXr0m4VeyMUyoss?=
 =?iso-8859-1?Q?xhiND/VmuLVPSvJ67kSGcY5rAayqxhJ1BMQbYULLJu/It6W9sgwsg6bz0n?=
 =?iso-8859-1?Q?D/Uy6wLW1pSpYojP+NYZxGmdooTbg9w2OUYH14cRumn/lXQ0jEM2cOQVZa?=
 =?iso-8859-1?Q?DMDfGg8N1XvO0g0qfSaFW9Xzl8N74EyQaCLsHn5r1q1hTl34S2z4e1ydpY?=
 =?iso-8859-1?Q?7yI2W6a0KYjVYA1Nt5CuX0qrlEsxsD3rBlLhOcg17zqgFGVF4bwXeAQsNa?=
 =?iso-8859-1?Q?fVhja7Q+QYTWtAmhe1eqFRzAeuoWS4T/l//JASK8iwx0MVycLeJGjFGefJ?=
 =?iso-8859-1?Q?L6FHQYPReGh46v1AUv0OfkqBRYqItnDWhkVpMUZV0Xagqc0cQPxcj/FoNp?=
 =?iso-8859-1?Q?1cqQWQ1Dd6cZpkOV1xuOYDFDnkIqhoCIsefcP5/CiFtzASd782l80S+0Nj?=
 =?iso-8859-1?Q?3lflcBKRLqCwRGSmL93BIaHMgYGpXv+6QtPCVa1D7z/CBrpH5MC5fqgxze?=
 =?iso-8859-1?Q?+4HfzCirYwN1ycFouLnQNE/7/8P6EZOzcvYGmljv6bgwy8VH14tQ0poFnC?=
 =?iso-8859-1?Q?i5uwjqxP/ktmU2dJEiFrOpOKJpkq1rOxHm7w0BBK7GxyzB7ErNaRnH1pgx?=
 =?iso-8859-1?Q?1rqtzIbPR/HTT66tZuHGaipvozxuy/kgPA5iabmZ1HOwyyo7BZY5bx3vS5?=
 =?iso-8859-1?Q?SJ7p+GP6pg=3D=3D?=
X-Exchange-RoutingPolicyChecked: CTwl9iqqJ7YijdsIyn5NymqyqoJ/qKqhYcj1o7PtmH1Auuk1w5w50hi1SS5Ggrj5YesbhGX6im10cGSik5a24jjCv2xL2pLzIbGVAmuoSFlinQffkKpDbSHh7HvUG+dLKZM1BWewKglnrsF3srHqpoUCat96/8JYjHoVoClkg3GFWADOBMEuPKbcN/TOsBZNhF/YvgHLeeOXIn7fQJkHkKI6iGCs8CRAOcasQgjXQpbm9QfHWsjDlpzdwExf2/E5F2YXvu8CTUPtTIOQGPZI30Kl45MitcD62GB+qS5QXV7Gj0+hWlOmiOa/PbOAwrwkLucHlkwZxOjLMOTvf2YL3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d08b44b-7216-46db-6dde-08df5179008c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:07:05.3947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T/xBruu0TUrceN3JjwXl+a+yelu12LLujpD3eQl1ugSYHIVs47dIqo4z8/jIdR8badr1Dx20hBRpCdGeN32AyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6975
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:14:06PM +0100, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> Add a test for a shareable GGTT node and the largest GGTT hole with a
> 4M alignment, which the 1M GGTT start used by the tests does not
> satisfy. Check that the GGTT address of the node is aligned and that
> the node is placed at the top of the GGTT. Also check the largest hole
> before and after the node is inserted.
> 
> Cc: Matt Atwood <matthew.s.atwood@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> Cc: Varun Gupta <varun.gupta@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> ---
>  drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
> index 202b48b0c984..090b7dd88888 100644
> --- a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
> +++ b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
> @@ -306,6 +306,29 @@ static void alloc_shareable_pool_oversized(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, PTR_ERR(node), -ENOSPC);
>  }
>  
> +static void alloc_shareable_aligned_addr(struct kunit *test)
> +{
> +	u64 accessible = ggtt_test_accessible_size(test);
> +	u64 top = ALIGN_DOWN(GGTT_TEST_START + accessible, SZ_4M);
> +	struct xe_ggtt_node *node;
> +	struct xe_ggtt *ggtt;
> +
> +	ggtt = ggtt_test_create(test, accessible, accessible, accessible);
> +	KUNIT_ASSERT_NOT_NULL(test, ggtt);
> +	/* Force the path for a GGTT start that is not aligned */
> +	KUNIT_ASSERT_FALSE(test, IS_ALIGNED(GGTT_TEST_START, SZ_4M));
> +
> +	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
> +			top - ALIGN(GGTT_TEST_START, SZ_4M));
> +
> +	node = ggtt_test_track_node(test, xe_ggtt_insert_node_shareable(ggtt, SZ_8M, SZ_4M));
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, node);
> +	KUNIT_EXPECT_TRUE(test, IS_ALIGNED(xe_ggtt_node_addr(node), SZ_4M));
> +	KUNIT_EXPECT_EQ(test, xe_ggtt_node_addr(node) + SZ_8M, top);
> +	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
> +			top - SZ_8M - ALIGN(GGTT_TEST_START, SZ_4M));
> +}
> +
>  static struct kunit_case ggtt_iov_test_cases[] = {
>  	KUNIT_CASE(init_shared_pf),
>  	KUNIT_CASE(init_partial_overlap),
> @@ -316,6 +339,7 @@ static struct kunit_case ggtt_iov_test_cases[] = {
>  	KUNIT_CASE(alloc_partial_overlap_shareable_full),
>  	KUNIT_CASE(alloc_shareable_pool_unavailable),
>  	KUNIT_CASE(alloc_shareable_pool_oversized),
> +	KUNIT_CASE(alloc_shareable_aligned_addr),
>  	{}
>  };
>  
> -- 
> 2.34.1
> 
