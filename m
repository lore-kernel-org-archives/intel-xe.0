Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A693606A330
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 18:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hmso/+Yr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 529A710E2AC;
	Fri,  4 Dec 2026 18:30:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E0E410E2AC
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 18:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796409003; x=1827945003;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=whEDBMEggFu/8UJ0dqAvwijQizMmbSJNU0ysMcswRhw=;
 b=hmso/+YrCvzQqnAnYg323NZbn/Lkim9+yjDMXl48yHsYNzKMXdEPijLp
 WGj0WFdZVOcOBKGU7OdZhV0a2LpZ/bk9fmkUKrxxkRjvixDGt2l4UUl67
 WkXBh3hEIBeXIEVqKFWSuMQ9HNF+/1OXxLw+fDoJTcw4S3atc0OwTqlsU
 Q+rhrm9MWgIrGEHnSAp+jUX5c0bW3eiWI7wwK8h5oflCm42s2oKCj33RG
 FZImHxPnHyVuxqXJwvjlcWVJwQpkKFDD8mhGHu39BGpVCPgGbk+k6AWsi
 uqTfIk5/m7Nlb9cvUWpylbwYJCeWSGV/m4P73pJ24VoFP1W6jcWkQ57fH Q==;
X-CSE-ConnectionGUID: GASD3xL9SLCcR/yWgSupcw==
X-CSE-MsgGUID: 6luY1ZXETpqP2wwf8QFt4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5311895"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5311895"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 10:30:03 -0800
X-CSE-ConnectionGUID: 6q9R0ntLQBK0mFZTTlqbsA==
X-CSE-MsgGUID: tHaIQdzuSVGYydbfdJ8hxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14198368"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 10:30:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:30:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:30:01 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.63) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:30:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kG4knJn1F4JG1GcJIcAvZ6UnXxvjU/Cd3u0gRaEfPQWgJRnqfirvYaJIeWKJI8K5RHTsJNzUVWe+xyEVTmjDdgfFjN2uLNPBlnNoNbyK5l3znjfUT2Ch8w0ujuCG6hW7yfDisdeBdCSZcVtHXx8N/xP2dM82XLG6+j8Yw6LlAVTQ7qytcSwK8w+s535DzDKZfqdILZ7kHk1DoL5ICRomQNcfxaElaZ6ipUuYiZ4fNjDf3eooTRZu/LrKj+BbzZPj3qLUryTESQvll0G2VQ8pBVaqwzBMNjN5A/hFksiaqn18V8SMD88tv6L8ck/bo9B0Fzy1/HaOzmMqcAXOMpKDqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oSZ9TUf6532AirdwKH2Rnm589GDnQtgV5nWbwsbB030=;
 b=tUoIi00ZTRKz5b2Bc4NoZYJW3VJnmQBvev8QjZgP27IX2MJGUxrYbdL3/zdJzdTBiCaeXB9uAxhQP1qr5Vd/I80K4099Lsa2dT1WL/yIZqVBBc+zBZQHmX8qE8zVRvMSU5t+BdHM41IUqhWmNZfnANMaH965KTuvRhYSuNB6hjqh+WVAWST6d3jsMGqO2P+c/0wjlWveRlemL8Y3Mud2srhuzW4GDtRW7lapGpqGk4ytdRZSAZ5U3MySjw/uototOOCl2QcCsguGLIr6C+Q3gfQTvaQfZoPw9KvaLk5Ofdw1zHAVFiEB1AAJSoRicfyx8pXNgcBqpyuYl7Fb1V91uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA1PR11MB9493.namprd11.prod.outlook.com (2603:10b6:208:5af::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:30:00 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:30:00 +0000
Date: Fri, 4 Dec 2026 13:29:55 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Atwood, Matthew S" <matthew.s.atwood@intel.com>
Subject: Re: [PATCH] drm/xe/nvlp: add new PCI ID
Message-ID: <axMGo9k3KgEnAcbr@intel.com>
References: <20261204172956.107200-1-matthew.s.atwood@intel.com>
 <6385809f7d8b6068b15800d91d421f4f58f8bbfd.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6385809f7d8b6068b15800d91d421f4f58f8bbfd.camel@intel.com>
X-ClientProxiedBy: SJ0PR13CA0121.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA1PR11MB9493:EE_
X-MS-Office365-Filtering-Correlation-Id: def370c5-fa19-4cb9-fcbf-08df52349aee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261021121427099003|261102123227099003|10067099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: /3p7CSJH5yzbkQq8Oy58+VgVkb9mcYYwMKzkqLsJ5kFh3ib7bTMfu4zRsbcxfMZ7rBva4Hp4wt5oTsKAIzBI65tPcMWPdX7Gejvlo6o1rsqLCqr1dv/Pcu5x4uswkpsKgDfLfUt1LdQc3XmZS7i7l7ZXh9Y29GalXSaWzb5Xq3u5i/o7yqGqmglg6EXGpje9KXxds7KuIQZPf4eYWL0CcwzOs4bo1H22tNSmItKNziqxVm9OEnfkUpD0G45OJUSCbp10LzayBMbxDm6BGmLSatFpXbokY79qfjpeHFtzvnR3TuUmrfT7EYWxnGZYETGXj4KPjItfB4gYx5R7Nimz8r994AOn+Edg/9QZGhdOvzr6LOLdLTGLjFh1U7yBUgm2+pAeP6RoY83pTqhuqfyaP1iwoWvc3AEsljPgizNTEL2EO1Aie1ZhplpGZMCaYVctNmrR4lzXoOj6UhFqgflrVxdL6TZHIUyMBTeIO5QRd1AeBzJAmjjLIU9HvH5XCq3KkNlwf+FujF2yeBIog57WTGrmXHNJSD4xnLK5zWdkzEfcmY0hDeci+1IgV6eSPZj+gwI2IQjoCLtU40y9IEcm8oMUZpspwHfLxoflNcbS7IhgM5d0miWhhMzcHvWrBCh6e+7E8vpAmdb0HDKx3xEDLbxL5E8oWd3Dv1kJk5CFQRw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(10067099003)(261021135927099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?EDKaCy5/z8lrJ9Ydq+NDNYW1qxodEYGlErfZ3FA4mWl7nv7MmJEa+qg1aU?=
 =?iso-8859-1?Q?fi6SEFOilyACl4veR3Ih70qNksu2r9WQ7bqkgSKoFRW+SOJXxcDBez32je?=
 =?iso-8859-1?Q?k6692kS4PISmt9xlcXgZwewpPr+w3YpkbV5K5xp+l7GtxqSgCTUA3dkp2l?=
 =?iso-8859-1?Q?rwXWj/X5+h76Eqe6AP7zlX96uMn/FLhexRWE2aEvNNVBd9pJlT97/KvCaQ?=
 =?iso-8859-1?Q?Ay4eOsmi7yYStCAPq7xM2T5vUWXMDU7hA5rweRJt44AV1FunEvHzCAACoa?=
 =?iso-8859-1?Q?dnuBVEZIgb0HD2edW1S5kHeBfDOaBORsvwwCjLPTD5rh0tFv6shohFCNFP?=
 =?iso-8859-1?Q?0dtB49HzYQGSzAXxhZ1QrJyJRFNX7SyjNGJL4vHZvYP2u031+GRR72ypRI?=
 =?iso-8859-1?Q?xLEtbrO/eY/wv+JYDTRCWtQ1GfHKOqL9GGphFHCIQZBZSBYLgRbYskia1g?=
 =?iso-8859-1?Q?gonczflfZXzPiNAY+im0qdUTBbdLnbV6HNsGsgd26/ZmkqJK9FuFRY5IGW?=
 =?iso-8859-1?Q?umbkjt7tQ5UkAneCK3nFyQAn94cUwF5uFoyfYs/SvVti9KRG0uR8g+/ZZr?=
 =?iso-8859-1?Q?TBgTrCGx3BvWIPF8Zt3aL2PmvFe7mCMhrtdwVbUnzzdDwvD5wh+AIN5Jk6?=
 =?iso-8859-1?Q?Ci7lb62RWll5SAcb39ZD9ixks1u48ACSTfb5Bx/qEoZq4RLyK0Fhj0UQ3B?=
 =?iso-8859-1?Q?LPmL3I6NqHh3tKOTlx/ZUuMRzhjSL4L1YinjfHG5j07+q89uPqJdasibYw?=
 =?iso-8859-1?Q?DsyruNe1w54sKk7DzN2LPoJcmyh+wF/OwsKchYDVfGeNZU3nybvW17kV8b?=
 =?iso-8859-1?Q?a1DzXQ+HP/W10783+RFMRh5NDSNNjeplSPObHeVhYeumdDPakTzFfqvlsp?=
 =?iso-8859-1?Q?Ydk6Op7UKRwAOpvU5m2MOjnlCW6ZlUT5ow0Qgs0Uu5NRofJ0eX7uG3EaJO?=
 =?iso-8859-1?Q?glz+BEvMjxdu2hEWQSzDdN712W47RdQXR+dKCjQ3t15d3gAiy8hOUD0yD/?=
 =?iso-8859-1?Q?PrWYU/T3V6I2L87yUZmUhTEc1M6ghRgce5YGHB9+jDsr0q8WHsinhWPQ5x?=
 =?iso-8859-1?Q?4MPkBVZ6WhRivHMQHjoLFaRrVZwWKiqg5hBqye/pfbn42w54I1zMboUku+?=
 =?iso-8859-1?Q?ygrnnCksL9sbSx0raqgSFuqj49dCvoatdMPQdfmDQsmoPyqqIksoOI2CvF?=
 =?iso-8859-1?Q?RBknCd9vURELiqwCe5yrJ97loN6hPewKCHitVsKWg7ZmWlUjZLUwlUUGqw?=
 =?iso-8859-1?Q?ta1j9YMgJHkJKvE3VRZH0QZ5Z27/K+yEw8vadgPsMHu1NNZ2gJxjyis2Tf?=
 =?iso-8859-1?Q?pzxhZhfaWbyptKkSMDHRgHumIIl0wUE7UXeIEno4tR9UtpY4wIQF1tqwEB?=
 =?iso-8859-1?Q?9AyGinaN+YUOhxFAV2EMFsmOeT13kSuWutculJdvVW/ZyjEQQQ4seguFFR?=
 =?iso-8859-1?Q?o9qRGXh2ePzlSsuwkePxX5y0OgcamTjYT4KkDlnDqMQu2BxVfoC3NMlsye?=
 =?iso-8859-1?Q?DvLSjPeVPEFhH3GYch/YYCbo5grFF1Q+G15g0/eIxk9alxO6D3x5YayhO5?=
 =?iso-8859-1?Q?cRFSbJgLvtjq20bS2FYitAE0fOYrc5OPil6SWEZGWuNF7F41P1MaCJiFnQ?=
 =?iso-8859-1?Q?3rd7ZQ2ca7kZZ2+d5WkPGlydrIUE68ritcggIyUUxRzG9EehwwIPrya+bi?=
 =?iso-8859-1?Q?T1lpwqOnvCU5yYO9pEljt6rEMqyryrl3j1ysOat/Bgqrxr+Zhx1IzjEc5Q?=
 =?iso-8859-1?Q?Zxb5/n0R7OxSvHAfaQi9HeJh4utN2Srj5XudWM/kvmpTi0pkmF4LpRWamV?=
 =?iso-8859-1?Q?DnvpltjBUQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: VtINaYVT23hB1eqgn5Sk+MhbiOc4KPOYEBZNGwjNldXJLNJRJ+1bK/5UrKRya6UjW9LwcQypysrBCsEoPhoKFbYsub1nE3VRbs7Cmhgl8o+poLAtsrHjcks6FyFiiFBZBr9Ot2hQDv5/UFp/F3xkA+r1DT0cG+6rxhBwPCjkYoDcoM/BfZTdjVCvW+L/0Syw4UpC+pYKaXRJ6yUUMl9yUrdXGedXKS8GyahJii25W7yQEEj7qHMeViTvkrYpVu+5Z6kCu+10cV6fEH/cNStYZSds/SpXW30IVLdZU0V93PG2GSQATQsKTwLT1X18hy9GwC7yld6JE6kvhULPeKEZtA==
X-MS-Exchange-CrossTenant-Network-Message-Id: def370c5-fa19-4cb9-fcbf-08df52349aee
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:30:00.3165 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KUkoI8oLaXgR9P+csTzhkiwpLupz2Ev80TGlU8XXNoptrF9gzkITO+nIovMoZ1cgt0z0Jvjpo1yAS1GgvZa3GQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9493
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 05:44:01PM +0000, Summers, Stuart wrote:
> On Fri, 2026-12-04 at 09:29 -0800, Matt Atwood wrote:
> > Enable new NVLP PCI ID.
> > 
> > Signed-off-by: Matt Atwood <matthew.s.atwood@intel.com>
> 
> Nice, should we include the bspec ID?

not needed. it only helps to get faster reviews, but you
already did it ;)

> 
> Reviewed-by: Stuart Summers <stuart.summers@intel.com>

pushed, thanks for the patch and review.

> 
> > ---
> >  include/drm/intel/pciids.h | 1 +
> >  1 file changed, 1 insertion(+)
> > 
> > diff --git a/include/drm/intel/pciids.h b/include/drm/intel/pciids.h
> > index ab02bef262f1..7d6bcba05f9c 100644
> > --- a/include/drm/intel/pciids.h
> > +++ b/include/drm/intel/pciids.h
> > @@ -914,6 +914,7 @@
> >  
> >  /* NVL-P */
> >  #define INTEL_NVLP_IDS(MACRO__, ...) \
> > +       MACRO__(0xD74F, ## __VA_ARGS__), \
> >         MACRO__(0xD750, ## __VA_ARGS__), \
> >         MACRO__(0xD751, ## __VA_ARGS__), \
> >         MACRO__(0xD752, ## __VA_ARGS__), \
> 
