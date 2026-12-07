Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770F8606A31C
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 21:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AKHnyaUU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39DD610F693;
	Mon,  7 Dec 2026 21:20:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79B0210F693
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 21:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796678397; x=1828214397;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=otiZ+7MhAZkvh36jpl9fRpoX1zRsYF5N0/tFnvV+bh0=;
 b=AKHnyaUU2fG5GLJUncEDkzBRE7nINR6X5uvOe5KNgUdUsO8ZNupI32p0
 EiEKKyYjwmyKKal7PoxcgM9zsnBhHwAFQVtDwssMN4i9aYhllk7vJcmtn
 Zg8Tu3vZEgAmlGGX6a4orIwB9YGIhLpcLLw/Ik5lNyOnqzS5mLtgaB9Hn
 StP7TuVSAK3t9L038jyfKstsp3kjRV7rLX8hNpz/nLw+xbkEUebiqeKZ5
 SSAMS9fIMOvC9LstjxQVpoEnizmMkCwtaJuwvGDXNECTFw1WBJJjaBAhf
 IcUA7e00zOX8DTz98G1rgM8lTIgJ7sxAQmyrsJP14B8+WKzXE4rtRScV/ Q==;
X-CSE-ConnectionGUID: zeMi37PYTaOMjrphw1R8Hw==
X-CSE-MsgGUID: QR+5nnu4S7CCZ+F5DHA/Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516048"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5516048"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 13:19:57 -0800
X-CSE-ConnectionGUID: MekLWOqSTe2h4QCUeYKiKg==
X-CSE-MsgGUID: 55mPHFQNQWiFV10LyKwlVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14591070"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 13:19:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 13:19:56 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 13:19:56 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 13:19:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jNqVgvbKgXxdLS0Uf7cfw6ZgLWY0sP1NPyRhR4nbYE8FbLM8QXx7/W1TqVy06/RqtxDB8DWQyGnvDgot/OMZpr5bHofraFRWZvXJD6AqYemiwgM/07w9Vl0yifJoGsWzSPOmtkGoSxMUV8Qz7lxt149/S/4jqrESqjl7UZfeEsFJ5FrcOlBLWuMj8xynIUSnX5MnQKuaUEtp0XIveWY/CsAXAYT6XQPhrjSNZ2p+5Xf5utXDzH7u8JDDl5MV5N03rcuHtkebusBZCe3a92F6/B8OlmOoQHai+q2sBMLGJyCCxU2paIiZo199kS6lzoHTylOkcqNJAUBZf3jw6GkcqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zqFkpo+8HAqQRP78UjUphcdBVV7GcmB/XXM3o7ozTbk=;
 b=D5pX7uFxDiY2uP3WK5od2uiWCIeCp8d9g5Mye3EX8KBrerKTIVocKzyL9ZVi1E3+CuIFjfhU/Erhqq0Jfab879Qu1eo+E5KhAnBbYeEiwBfzTbWYYtNamC1oPrPIuctjjjbkvkPdKeV10E8Dtc8HynSuXy+SD6rvGJzheQQopInNoI6a6cf//pva4j4x5cnJ2Gu7YmVFwMarIimrsQbUhaoPQT0p5Ffjp6zODV1EPA/6khg52srSmjSJrivV0QWuBZW0SsCg9tXtxawL+cYQBCBNt2qenaSLQkyM+dfmLcuXcQq4IRoXRFJrfRNT9JHkrEtLBqShq4hu6fnKnG5WbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by PH3PPF55C5E51F2.namprd11.prod.outlook.com (2603:10b6:518:1::d20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:19:53 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:19:53 +0000
Date: Mon, 7 Dec 2026 13:19:50 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>, "Tauro, Riana" <riana.tauro@intel.com>, 
 "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>, "Yang,
 Fei" <fei.yang@intel.com>, "thomas.hellstrom@linux.intel.com"
 <thomas.hellstrom@linux.intel.com>, "Vijay, Anoop C"
 <anoop.c.vijay@intel.com>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
Message-ID: <20261207211950.GS6134@mdroper-desk1>
References: <20261203190926.249488-4-stuart.summers@intel.com>
 <20261203190926.249488-5-stuart.summers@intel.com>
 <20261203205221.GN6134@mdroper-desk1> <axHeEVTBMbue1bWG@intel.com>
 <20261203215023.GO6134@mdroper-desk1>
 <cef7dd2d2d7e809234eeb601cdd9d9ce481946b0.camel@intel.com>
 <cadaf18a3eab6aa17773458b1268b81b7fd85042.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cadaf18a3eab6aa17773458b1268b81b7fd85042.camel@intel.com>
X-ClientProxiedBy: BY3PR10CA0001.namprd10.prod.outlook.com
 (2603:10b6:a03:255::6) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|PH3PPF55C5E51F2:EE_
X-MS-Office365-Filtering-Correlation-Id: a3703994-ca64-488c-941f-08df54a7d59c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|5023799004|6133799003|18002099003|22082099003|3023799007|260925021911599003|260925021311599003|56012099006|260925022911599003|261022113327099003|261022075727099003|261022105027099003|261021135927099003|261028144727099003|261026121527099003|261026140227099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: s2MyTJTDlCcAgjr/vIpwrpFrFXlGCdv9eD2y4neJzRghCYddbrQ1Js4RpGtK6jtiGaQsmVAiC+GArIALfy6YinUVAMpwNG3JQt25YlRAFYUCTnJOpV5lZZZabDSo7ln2kqfY8d029R9p2TvuwS+kDUgwGndZH8HVN2Fc3t1+Ag7KwF529wZ2TVDE/sliLZg1fvXwB38Yvr6J/fVYBGP6cBJ1h9Jx92E+n55Jv3Ue6CYbrM7X22t0wThhYgrfC4aA38fQAjCMha+Plk0ABXchNXHX2dSlny9Jg+WDMuLffAyXcApGOy5jOSkrOgo05KPWgonA8h3tuiXR094s7SVCjUiCrFBu2PpOSapjxjxh5h1vJeYTp6frEDlQAbqAfaK5Ee16uYAXLQ/eG1l3GryBuUA2Xsambe/+fId2MOS4j/SGM/FwiX4xMez2+o7ab5Q9GmCd7BVRH2TCwwuTApLU5T83qB79qhupzelLTZTzLKmE1Yaru1duUi7r+p6LIIkJFlP4++GhEjgW9KV2G+C8VBetPRNStyBKoJlBsoGckLgUo4JuRPpZRFQnWkzheQWokaevs/4AJRcX0S82/BO0jkRad90OD0zceIqHmnr0MP7BglOgmsuCKYGUBqXsw4nq
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(5023799004)(6133799003)(18002099003)(22082099003)(3023799007)(260925021911599003)(260925021311599003)(56012099006)(260925022911599003)(261022113327099003)(261022075727099003)(261022105027099003)(261021135927099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?bSX/ENh/l32b7CpJEmQ+9rTF4YrT1/fQz+QMDD7DbrImFaKmqtaYxo+4dT?=
 =?iso-8859-1?Q?9YhWIEfJzMGtJkCLBEltvvFYXu34+Wo6hFtszvXPqBkxJatIbhVb71j4jU?=
 =?iso-8859-1?Q?ndW6echdqFUqZkR/R2G0jYX9Djq7SCrkVspAoYzDrEYucam65ohYCVIHsC?=
 =?iso-8859-1?Q?+2XL4JRDz7Ryhv4MQhir8/otSmxahMgFUDSMLAjSeWaV9YdoWDYT26gHeo?=
 =?iso-8859-1?Q?qIUOuM8QkTRkDPg1sl0VBHudu4Hk04Yt/jAyRFCn41tg+/rr4HuRhtDrr6?=
 =?iso-8859-1?Q?RyTgkfi6Sl3mUCOLlqoBVz7BWNTvcXLwY7n01ovlcOaDNPp3UPKLA+ltG7?=
 =?iso-8859-1?Q?OV+NW/O39H4mqPE/fAE4CXkVQ5l+QSxHDWzEu9SWwuC7QI4F+eUOYF33AM?=
 =?iso-8859-1?Q?kjgteNMIYDmKj4mbQ5c/f01PzTDIuhJxdiqj+ckVP3gnPj8qeW74Y/E8Wt?=
 =?iso-8859-1?Q?Hn+Ss1LqlnM0ewW3LSRvvRnVlBIakvByerjp2EuKPcd2eDgebyTeRnHt4G?=
 =?iso-8859-1?Q?1rvmI3o2pbGgIfatjX7HCr1gswnS3mx60VMB7HwlcsaKHgATnfGxk9QJ2D?=
 =?iso-8859-1?Q?X6DLMOHznH0LlgZQjMpF6xLZ21QLS+FH0RF7p5FAKU3AACwv72DGmsNkmB?=
 =?iso-8859-1?Q?gQGDbk3WYo5DgPMQWIFZge/O3fTbzLQhvzb/w8xwRiimTCUymnGtL8081v?=
 =?iso-8859-1?Q?E/fUsEr+sBCAB4C9YQVTyi+xt1EKjUg5PkWfSgq2bxzRbTe3Y3UWwekSmX?=
 =?iso-8859-1?Q?M7hPZQO/UDsMvB7vpGgr2bo6ehjg7+9kdmzt4JysI0AKqCvAPGTnsZ1PlH?=
 =?iso-8859-1?Q?h3A7x3bcTdN44/8ZC5l444js7EQ3uPYZcJ9kNnP2cIRjgMHZ0S8kV19Y8y?=
 =?iso-8859-1?Q?sOLT0Za8uj4EQX6g2QOqoMQCWa1p/My5ijv/c85qzIz2bBgLXMRUV8p/2V?=
 =?iso-8859-1?Q?tpcUkSPxTmxCZBKHcVKO9Oi47ThzeIYLBZporUFuxGkeJVEk+mUTvnifTB?=
 =?iso-8859-1?Q?QmqXAn+NmVltPRuOW092NxQx6pLxfMkVSWfe58bSjVaMrPmd75+0ORE/Vm?=
 =?iso-8859-1?Q?zv5JMHuExErXq9tAz80+A/xBsateU8X56c/yebYTe9B6ey2HFzD3dFrgDr?=
 =?iso-8859-1?Q?Y9a57hxVqZ2oeBhkLgOgX2DGV0saybp10EOYKBkYA3jVSDcdn8XEbLeXXv?=
 =?iso-8859-1?Q?1lwKDYj3QZIrGfjZP/0hRzw4W4+9rfQ4C1CBMmSp90V7OlVGCaje6KWE8K?=
 =?iso-8859-1?Q?OE1DbnANn5FKGizONKLVs03/NuOuR0iMNdtK5GdNihp6/s+Fm8+euFiQU+?=
 =?iso-8859-1?Q?VtWxgbevil5/MYP2mNNEvaAJAFUc0Svp5QcfROFoD3zM1vji55fdJEpUtW?=
 =?iso-8859-1?Q?F1oo/c2gexcEZt/cvCmXHlwhVjS/+Tb2so4NceHbifUnbDOkVm3O9+Q7vD?=
 =?iso-8859-1?Q?CnOhxPEbecoeU1aC0IYG1iz/XkxyglNn23jiNPf1u8RLl2GpMD6Lu24+TE?=
 =?iso-8859-1?Q?ZV8P0UwiDSnshm9yRXniVV23hT/CiinwkyULacmovzZ3qvgVxfBPy6MhLO?=
 =?iso-8859-1?Q?fokMGESz1iU2fqtDWybsC63MGKspQt3Z9IuubP3l8gA98XrAQcKJsJo5NW?=
 =?iso-8859-1?Q?J5H7LquXfKK30BNVJMabt53tyVr9q54xcU+wJkEGfd6SG25ixuiiGrCndh?=
 =?iso-8859-1?Q?tf+QQyHB5XstgSzuBWb2V4FZcRg8JTA1l4WK+oNlFylJwjZxmqebnZHWjG?=
 =?iso-8859-1?Q?kLYsppSiZZGfoUSGy46/0cctZkbmwzqk/VpVqqnmiLV3gbw9AzW/KmzjLB?=
 =?iso-8859-1?Q?DZwr8CrrhQTTpZCsI5GGmue61OJyLNo=3D?=
X-Exchange-RoutingPolicyChecked: PiNsbXRACD83eaLrAmJOdQ3rPpoXajY+Pob7A/yhYAYc9TJdKVsiZCq5ZiBdMajhxmO1U8hZGCbHtbogKZHP/Gvp0miu6MkK7vwhpjruv9BqEuJGYtFIzhjqxAeUHYHhYcHa9MVNzSI8a2nMexJsyfzOjSy+y+Ci1LvgUkaxZNh+K0ZXgJuPCwacW9n3SXnORlKCcOk3YqUKwYjVtir5bD1QjKus8kZVp+RJ37aME8MqMcHu3vco3jUXoUR4Fkvm04ID1rqV1To41leIB5uzE4uy/kE83bCZsbu9ljF4qmLo+ZMNME3KMh9Z+sTHhzdqFJlbmLSEasYzwvRAd5yhAg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a3703994-ca64-488c-941f-08df54a7d59c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:19:53.2799 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i6s3sC9XEFW3AWE4P8lUEbxGMRLCdQcxlf9gF1TVa5az5HIGBdotymEEwvrOTdEC3Ej2NS/1DSBOQ9KMylGcuJPY+4O+5dtra43Zyu6L34Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF55C5E51F2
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

On Mon, Dec 07, 2026 at 12:13:10PM -0800, Summers, Stuart wrote:
> On Mon, 2026-12-07 at 19:12 +0000, Summers, Stuart wrote:
> > On Thu, 2026-12-03 at 13:50 -0800, Matt Roper wrote:
> > > On Thu, Dec 03, 2026 at 04:24:33PM -0500, Rodrigo Vivi wrote:
> > > > On Thu, Dec 03, 2026 at 12:52:21PM -0800, Matt Roper wrote:
> > > > > On Thu, Dec 03, 2026 at 07:09:26PM +0000, Stuart Summers wrote:
> > > > > > The gt_types_allowed configfs attribute is intended for debug
> > > > > > only,
> > > > > > so provide a supported way to disable the media GT in
> > > > > > production.
> > > > > > The modparam takes precedence over configfs so a single knob
> > > > > > is
> > > > > > enough
> > > > > > to guarantee the media GT is left alone.
> > > > > 
> > > > > It's been mentioned before, but new module parameters like this
> > > > > simply
> > > > > aren't allowed anymore.  Upstream maintainers like Greg KH have
> > > > > been
> > > > > posting increasingly frustrated messages for years that drivers
> > > > > need to
> > > > > stop doing stuff like this.
> > > > 
> > > > The only written rule I could find is in
> > > > Documentation/process/debugging/driver_development_debugging_guid
> > > > e.
> > > > rst:
> > > > "Module parameters are not recommended anymore", pointing to
> > > > Greg's
> > > > mail [1]. So not recommended, but not forbidden.
> > > 
> > > I've seen a number of mailing list messages from him over the years
> > > saying no to things like this.  And I feel like the tone of his
> > > messages
> > > are getting more and more frustrated as time goes on and people
> > > keep
> > > doing this anyway.  Personally I don't think we should disregard
> > > that,
> > > but if our Xe maintainers feel comfortable defending this move to
> > > Greg
> > > or other general maintainers who may object, that's your call to
> > > make.
> > > 
> > > > 
> > > > And Greg's reason there is that they "will not work properly for
> > > > multiple devices", since one value applies to all of them. Here
> > > > that's
> > > > exactly what we want: on a node with many GPUs, all of them
> > > > should
> > > > follow the same media rule. So in this case it is a plus, not a
> > > > reason
> > > 
> > > I disagree; that's not what we want in general.  It might be true
> > > for
> > > some specific subset of datacenter users with multi-CRI systems who
> > > want
> > > them all configured the same way due to a platform-specific
> > > hardware
> > > workaround, but this module parameter isn't a CRI module parameter,
> > > but
> > > rather a general knob that changes driver behavior for all current
> > > and
> > > future devices of any type.  And we're advertising it as an
> > > "official"
> > > (non-debug) knob intended for end users, so it's very likely that
> > > people
> > > will wind up trying to use this on heterogenous environments like
> > > PTL.igpu + BMG.dgpu too.  There's no reason why disabling media on
> > > one
> > > GPU should be expected to automatically disable it on the other GPU
> > > in
> > > an environment like that too.  We're really doing this because it's
> > > easy
> > > to deal with a specific hardware workaround, not because it's
> > > globally
> > > correct in other contexts.
> > 
> > One of the main reasons I want to push this through as a modparam is
> > because the configfs entry is planned to be debug only. It really
> > isn't
> > intended to be used by a normal user to force certain configurations
> > like some of the other configfs entries.

There's nothing that says that configfs setting needs to be debug-only.
It's only very recently that we stopped including it in non-debug
builds, so we could promote it back to a regular non-debug knob.

> > 
> > The customer ask to have a way to configure all the cards on a system
> > at once is a secondary reason of course.
> > 
> > What if we made this more restrictive to CRI only? So a value other
> > than -1 isn't supported on anything but CRI?
> 
> I might also wrap this into the main workaround patch if that's the
> case and you're on board here Matt so we can apply just a single Fixes:
> tag...

If we're doing something CRI/workaround-specific, then I think it should
just be a build-time kconfig option rather than configfs or modparam.
The default behavior on CRI would be to have media disabled, but the
subset of users who specifically want to make different tradeoffs can
select at build time that they want to enable media support at the cost
of losing system allocator and such.  The kconfig description would be
very clear that it's an alternative solution to a specific hardware
defect and give the standard disclaimer about not touching it if not
familiar with the implications.


Matt

> 
> -Stuart
> 
> > 
> > Thanks,
> > Stuart
> > 
> > > 
> > > > to block.
> > > > 
> > > > [1]
> > > > https://lore.kernel.org/all/2024032757-surcharge-grime-d3dd@gregkh/
> > > > 
> > > > > We have various module parameters in Xe
> > > > > today that mostly just snuck in because the Xe driver was a
> > > > > massive code
> > > > > drop and nobody really paid much attention at the time they
> > > > > were
> > > > > going
> > > > > in with everything else, but I don't think we can continue
> > > > > ignoring the
> > > > > "don't add new module parameters" guidance that we've been
> > > > > hearing for
> > > > > many years now.
> > > > > 
> > > > > Honestly I don't see a good reason for the module parameter
> > > > > here
> > > > > anyway.
> > > > > Disabling media really should be a per-device decision, not a
> > > > > driver-global one.  "Some customers are too lazy to configure
> > > > > the
> > > > > setting on each PCI device individually in a multi-GPU system"
> > > > > seems
> > > > > like a pretty weak justification too.  If we really want to
> > > > > eliminate
> > > > > the need for a simple bash loop or something, we could always
> > > > > add
> > > > > a
> > > > > "global" folder in configfs with settings that apply to all
> > > > > devices
> > > > > probed thereafter so give the same kind of "set only once"
> > > > > behavior.
> > > > 
> > > > It's not only laziness. Configfs only exists after xe is loaded,
> > > > and by
> > > > then the devices are already probed, unless we block autoprobe
> > > > and
> > > > bind
> > > > each device by hand. A global configfs folder has the same
> > > > problem.
> > > > A
> > > > modprobe.d line is the simple way to have it set before the first
> > > > probe
> > > > on every node.
> > > 
> > > Yeah, but again that's the intended way to do configuration that
> > > impacts
> > > devices at probe time.  We already have all the functionality we
> > > need
> > > without the module parameter so this winds up just being a shortcut
> > > to
> > > get the same result in a specific kind of setting.  And if we start
> > > allowing this one, people will start expecting us to duplicate a
> > > bunch
> > > of our other configfs knobs with module parameters in the future.
> > > 
> > > 
> > > Matt
> > > 
> > > > 
> > > > Well, in general, I agree that we should really try our best to
> > > > avoid
> > > > new params in general. Not only because of the overall
> > > > recommendation,
> > > > but also because of the exponential validation.
> > > > 
> > > > But this is a true case where we absolutely need a knob and the
> > > > module param is the best alternative of all.
> > > > 
> > > > Thanks,
> > > > Rodrigo.
> > > > 
> > > > > 
> > > > > 
> > > > > Matt
> > > > > 
> > > > > > 
> > > > > > The parameter is tri-state so that -1 can leave the decision
> > > > > > to
> > > > > > the
> > > > > > driver, which currently enables media wherever it is present.
> > > > > > 
> > > > > > Both inputs are writable while the driver runs, so latch the
> > > > > > result into
> > > > > > xe->info.media_allowed during early probe and read it back
> > > > > > through
> > > > > > xe_device_media_allowed(). That keeps the decision fixed for
> > > > > > the
> > > > > > lifetime of the device and makes it available outside
> > > > > > xe_pci.c.
> > > > > > 
> > > > > > Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> > > > > > ---
> > > > > >  drivers/gpu/drm/xe/xe_configfs.c     |  3 +++
> > > > > >  drivers/gpu/drm/xe/xe_defaults.h     |  1 +
> > > > > >  drivers/gpu/drm/xe/xe_device.c       | 14 ++++++++++++++
> > > > > >  drivers/gpu/drm/xe/xe_device.h       |  1 +
> > > > > >  drivers/gpu/drm/xe/xe_device_types.h |  2 ++
> > > > > >  drivers/gpu/drm/xe/xe_module.c       |  7 +++++++
> > > > > >  drivers/gpu/drm/xe/xe_module.h       |  1 +
> > > > > >  drivers/gpu/drm/xe/xe_pci.c          | 21
> > > > > > ++++++++++++++++++--
> > > > > > -
> > > > > >  8 files changed, 47 insertions(+), 3 deletions(-)
> > > > > > 
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > b/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > index 3a05e1cd9dda..7f1a809b0999 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > +++ b/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > @@ -220,6 +220,9 @@
> > > > > >   * will always return one GT type per line. "primary" and
> > > > > > "media" are the
> > > > > >   * GT type names supported by this interface.
> > > > > >   *
> > > > > > + * Note that the ``enable_media=0`` module parameter takes
> > > > > > precedence over
> > > > > > + * this attribute: it disables the media GT even if "media"
> > > > > > is
> > > > > > listed here.
> > > > > > + *
> > > > > >   * This attribute can only be set before binding to the
> > > > > > device.
> > > > > >   *
> > > > > >   * Examples:
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > b/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > index 0884224ef7c7..8d69df72fe4e 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > +++ b/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > @@ -13,6 +13,7 @@
> > > > > >  #define XE_DEFAULT_GUC_LOG_LEVEL               1
> > > > > >  #endif
> > > > > >  
> > > > > > +#define XE_DEFAULT_ENABLE_MEDIA                        -1
> > > > > >  #define
> > > > > > XE_DEFAULT_PROBE_DISPLAY               IS_ENABLED(CONFIG_DRM_
> > > > > > XE
> > > > > > _DISPLAY)
> > > > > >  #define XE_DEFAULT_VRAM_BAR_SIZE               0
> > > > > >  #define
> > > > > > XE_DEFAULT_FORCE_PROBE                 CONFIG_DRM_XE_FORCE_PR
> > > > > > OB
> > > > > > E
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_device.c
> > > > > > b/drivers/gpu/drm/xe/xe_device.c
> > > > > > index 30710e3aff2a..1d9a2655a57b 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_device.c
> > > > > > +++ b/drivers/gpu/drm/xe/xe_device.c
> > > > > > @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const
> > > > > > struct
> > > > > > xe_device *xe)
> > > > > >  }
> > > > > >  #endif
> > > > > >  
> > > > > > +/**
> > > > > > + * xe_device_media_allowed() - Check whether the media IP
> > > > > > may
> > > > > > be used.
> > > > > > + * @xe: the &xe_device to check
> > > > > > + *
> > > > > > + * Returns the decision latched during early probe, see
> > > > > > + * @xe_device.info.media_allowed.
> > > > > > + *
> > > > > > + * Return: true if media may be used, false otherwise.
> > > > > > + */
> > > > > > +bool xe_device_media_allowed(struct xe_device *xe)
> > > > > > +{
> > > > > > +       return xe->info.media_allowed;
> > > > > > +}
> > > > > > +
> > > > > >  /* Number of allocated struct xe_device */
> > > > > >  static atomic_t xe_device_count;
> > > > > >  
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_device.h
> > > > > > b/drivers/gpu/drm/xe/xe_device.h
> > > > > > index 6b1e48369bdd..9f890e692784 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_device.h
> > > > > > +++ b/drivers/gpu/drm/xe/xe_device.h
> > > > > > @@ -282,6 +282,7 @@ static inline bool
> > > > > > xe_device_is_admin_only(const struct xe_device *xe)
> > > > > >  }
> > > > > >  #endif
> > > > > >  
> > > > > > +bool xe_device_media_allowed(struct xe_device *xe);
> > > > > >  void xe_device_exit(void);
> > > > > >  
> > > > > >  /*
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > b/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > index 62ca5c645179..19d235ae32e8 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > +++ b/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > @@ -231,6 +231,8 @@ struct xe_device {
> > > > > >                 u8 has_pt_mirror:1;
> > > > > >                 /** @info.is_dgfx: is discrete device */
> > > > > >                 u8 is_dgfx:1;
> > > > > > +               /** @info.media_allowed: Media IP may be used
> > > > > > */
> > > > > > +               u8 media_allowed:1;
> > > > > >                 /** @info.needs_scratch: needs scratch page
> > > > > > for
> > > > > > oob prefetch to work */
> > > > > >                 u8 needs_scratch:1;
> > > > > >                 /**
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_module.c
> > > > > > b/drivers/gpu/drm/xe/xe_module.c
> > > > > > index 897724cb5cfb..d6f3dd54613e 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_module.c
> > > > > > +++ b/drivers/gpu/drm/xe/xe_module.c
> > > > > > @@ -22,6 +22,7 @@
> > > > > >  #include "xe_sched_job.h"
> > > > > >  
> > > > > >  struct xe_modparam xe_modparam = {
> > > > > > +       .enable_media =         XE_DEFAULT_ENABLE_MEDIA,
> > > > > >         .probe_display =        XE_DEFAULT_PROBE_DISPLAY,
> > > > > >         .guc_log_level =        XE_DEFAULT_GUC_LOG_LEVEL,
> > > > > >         .force_probe =          XE_DEFAULT_FORCE_PROBE,
> > > > > > @@ -38,6 +39,12 @@ module_param_named(svm_notifier_size,
> > > > > > xe_modparam.svm_notifier_size, uint, 0600)
> > > > > >  MODULE_PARM_DESC(svm_notifier_size, "Set the svm notifier
> > > > > > size
> > > > > > in MiB, must be power of 2 "
> > > > > >                  "[default="
> > > > > > __stringify(XE_DEFAULT_SVM_NOTIFIER_SIZE) "]");
> > > > > >  
> > > > > > +module_param_named(enable_media, xe_modparam.enable_media,
> > > > > > int, 0444);
> > > > > > +MODULE_PARM_DESC(enable_media, "Enable the media GT, when
> > > > > > present (-1=auto, 0=disable, 1=enable). "
> > > > > > +                "Disabling overrides any media GT selected
> > > > > > via
> > > > > > the gt_types_allowed "
> > > > > > +                "configfs attribute "
> > > > > > +                "[default="
> > > > > > __stringify(XE_DEFAULT_ENABLE_MEDIA) "])");
> > > > > > +
> > > > > >  #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
> > > > > >  module_param_named(probe_display, xe_modparam.probe_display,
> > > > > > bool, 0444);
> > > > > >  MODULE_PARM_DESC(probe_display, "Probe display HW, otherwise
> > > > > > it's left untouched "
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_module.h
> > > > > > b/drivers/gpu/drm/xe/xe_module.h
> > > > > > index 6272d9e41207..ffa5ca462207 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_module.h
> > > > > > +++ b/drivers/gpu/drm/xe/xe_module.h
> > > > > > @@ -12,6 +12,7 @@ struct work_struct;
> > > > > >  
> > > > > >  /* Module modprobe variables */
> > > > > >  struct xe_modparam {
> > > > > > +       int enable_media;
> > > > > >         bool probe_display;
> > > > > >         int force_vram_bar_size;
> > > > > >         int guc_log_level;
> > > > > > diff --git a/drivers/gpu/drm/xe/xe_pci.c
> > > > > > b/drivers/gpu/drm/xe/xe_pci.c
> > > > > > index 9a88520aae3c..e1c31c96327d 100644
> > > > > > --- a/drivers/gpu/drm/xe/xe_pci.c
> > > > > > +++ b/drivers/gpu/drm/xe/xe_pci.c
> > > > > > @@ -654,7 +654,7 @@ static int read_gmdid(struct xe_device
> > > > > > *xe,
> > > > > > enum xe_gmdid_type type, u32 *ver, u
> > > > > >                 int err;
> > > > > >  
> > > > > >                 /* Don't try to read media ver if media GT is
> > > > > > not allowed */
> > > > > > -               if (type == GMDID_MEDIA &&
> > > > > > !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> > > > > > +               if (type == GMDID_MEDIA &&
> > > > > > !xe_device_media_allowed(xe)) {
> > > > > >                         *ver = *revid = 0;
> > > > > >                         return 0;
> > > > > >                 }
> > > > > > @@ -791,6 +791,18 @@ static int xe_probe_info_early(struct
> > > > > > xe_device *xe,
> > > > > >         return 0;
> > > > > >  }
> > > > > >  
> > > > > > +/*
> > > > > > + * Whether the user wants media at all.  The default (-1)
> > > > > > leaves the decision
> > > > > > + * to the driver.
> > > > > > + */
> > > > > > +static bool media_wanted(struct xe_device *xe)
> > > > > > +{
> > > > > > +       if (xe_modparam.enable_media < 0)
> > > > > > +               return true;
> > > > > > +
> > > > > > +       return xe_modparam.enable_media;
> > > > > > +}
> > > > > > +
> > > > > >  /*
> > > > > >   * Initialize device info content that only depends on
> > > > > > static
> > > > > > driver_data
> > > > > >   * passed to the driver at probe time from PCI ID table.
> > > > > > @@ -817,6 +829,9 @@ static int xe_info_init_early(struct
> > > > > > xe_device *xe,
> > > > > >  
> > > > > >         xe_wa_process_device_oob(xe);
> > > > > >  
> > > > > > +       xe->info.media_allowed = media_wanted(xe) &&
> > > > > > +               xe_configfs_media_gt_allowed(to_pci_dev(xe-
> > > > > > > drm.dev));
> > > > > > +
> > > > > >         xe->info.dma_mask_size = desc->dma_mask_size;
> > > > > >         xe->info.va_bits = desc->va_bits;
> > > > > >         xe->info.vm_max_level = desc->vm_max_level;
> > > > > > @@ -965,8 +980,8 @@ static struct xe_gt
> > > > > > *alloc_media_gt(struct
> > > > > > xe_tile *tile,
> > > > > >         struct xe_device *xe = tile_to_xe(tile);
> > > > > >         struct xe_gt *gt;
> > > > > >  
> > > > > > -       if (!xe_configfs_media_gt_allowed(to_pci_dev(xe-
> > > > > > > drm.dev))) {
> > > > > > -               xe_tile_info(tile, "Media GT disabled via
> > > > > > configfs\n");
> > > > > > +       if (!xe_device_media_allowed(xe)) {
> > > > > > +               xe_tile_info(tile, "Media GT disabled\n");
> > > > > >                 return NULL;
> > > > > >         }
> > > > > >  
> > > > > > -- 
> > > > > > 2.43.0
> > > > > > 
> > > > > 
> > > > > -- 
> > > > > Matt Roper
> > > > > Graphics Software Engineer
> > > > > Linux GPU Platform Enablement
> > > > > Intel Corporation
> > > 
> > 
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
