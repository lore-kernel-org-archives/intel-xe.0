Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD23606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 21:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XxDo2lt8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B72F910E15D;
	Wed,  9 Dec 2026 21:52:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 604A210E15D
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 21:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796853136; x=1828389136;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=eubDyuK8Gq2ZhtSIe5j9YQmK4JnMFw51yr5SnL0HZWg=;
 b=XxDo2lt8sPQ5wg3bAwBqFElcXFKpxbLuDs/OtOCDaLWwX31iQ02nu6QK
 pOMnXWcgIu9Izkhjtl/IaXVCuBkbVdtFkXACjCxoyxCVv5JzM4phu4nU6
 IAYJS1f+7DULc0vo5jsOD1kV9wr14+Dr1KdqCA/B3J29jfzdW+zg5nICZ
 Wvmc3M4LphD9v6XB2E/5BXthQrYTBLfpJFQowvVKP9A680NFRXDM1OCUw
 cnyJq8EDaz12kaS7Og+6PMISoUmckR3oo/oylce1HZsLVo6NGjLznmR6w
 5PZ7VrntpwOAkQggwKKtjGnVGIeMWosmcOOhQCS+qHrR+DeOfjnoDVkFW Q==;
X-CSE-ConnectionGUID: p3xZDI5wQdqE6DEZQrv2kw==
X-CSE-MsgGUID: T5ezbxiJRiOlyHwNt1R2fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5865427"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5865427"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:52:15 -0800
X-CSE-ConnectionGUID: 3dl9nAlfRyKF+DCCgznosg==
X-CSE-MsgGUID: QAeWFC9LTt6hjHmThoe9lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15360176"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:52:15 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:52:14 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:52:14 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.17) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:52:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K2JWmCB9Xj1Uh2JIGQl4TS3YYxOpT6kz9nXu8UmpKopHHHlt9fn//TSZhFCNCWwhaDjEtfNpxjD+awiYQA+d20YlFUngfgm1USQABQiA/DS+RjqMuzCyMIh+TfEJtNbdPOucC8+aYJg/h6+cCeHTIlBYhCMHuvuXHsd15/PH7Pfw/VXUmZtfJm10kptKEklYtoXk1KSdh7lYmGm7L1m0/6YtHoJtnlrmNFL3Wgud/FChgo/d/9afv9RY4VeRU6YmkuQkSnn+gQ5jilER5SXJ2xN0IyYY2SY3mVgCdA5c5Y8nJUKEcHG0KTliLUsjlIt39ULrr+RfQGsG5LGSC0LNVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CWMyOMtr3bfZJQiRNbh0eEBHL2mXQvz9qqOw7DyXZz0=;
 b=w4qXjFXUpmnoJGr6bVc/7X7rYN317GeuAeYmPVWjx+UlSzVVGAopYnM6/8rBU0aEP5pWs+EsRNNW3VybPyLQXAPYFWmCPEUfdTfBEZf78MLj6vwgDAoWRN0oPRg0pi1W8nINBL+fu8dSoQphA1qscZDs/xuETFCfT6CpPBfOuuRFLji+YoCj6m7AK9pMDb2Zwt/MvR6Pf+SZcW9qcLsN0cjUAEhfp0urnlcB2eC8NT+Rc9wVM7WLA5kyrpnHsFqBRZsMFY9v3t/m3MosoQxjvhbbdfEziFqUHefX9tSPptOWskpvmJLZcIfSrkuT2HdYjyE/vZKpmUfYxuyqwwfjcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 by PH7PR11MB7987.namprd11.prod.outlook.com (2603:10b6:510:242::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:52:07 +0000
Received: from LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390]) by LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 21:52:07 +0000
Date: Wed, 9 Dec 2026 16:52:03 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Poosa, Karthik" <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <michael.j.ruhl@intel.com>
Subject: Re: [PATCH 07/15] drm/xe/vsec: Add the PMT telemetry samples per GUID
Message-ID: <axnNg8ApC2L71tnK@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-24-rodrigo.vivi@intel.com>
 <4180b062-ac2f-4e93-9a18-ea616b01c7ba@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4180b062-ac2f-4e93-9a18-ea616b01c7ba@intel.com>
X-ClientProxiedBy: BY5PR03CA0028.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::38) To LV2PR11MB6000.namprd11.prod.outlook.com
 (2603:10b6:408:17c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB6000:EE_|PH7PR11MB7987:EE_
X-MS-Office365-Filtering-Correlation-Id: cea814a0-dccc-4f65-fb40-08df563eab13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261022115727099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: IMk1SRCZMLeE6dTln8BXsYepLwNcf8UVbuBsESVX3Hc58Nytv9wJxR21nb9nPH0gkZNHXS7IT439QSh6c8h1EhwyVB2qsozIxDibTioO+d1kg1abzQzU7ZKUHkYlF+lRTAH4gi7ykG4/Knu+6tAW8cgWCRXMdJ0qK38aam/JXUj+TfSyIdNnCi6Yc4uPciLhY0wKpacAEj7vW1dL4ZXNW7ybRDIQFQfl4gvYdGFwoqrwXV5K7Ciqz7MUTmurYbPWfGrKep9yaZAlEXXDp9/Tlo90NV3UBfxRMKn/0j1sWuXxHPMyeDojuHLk09OmihYaIYheLvf74NmVBQwB/ptBI3HIazx1AThGIOBs2/huh4yELJpLshoRndHm0kC5ufBmMFWqDD5MOqJBrOandjYbtKwuXDlDInYs1L8bRasDrUnkCFCf8MdviSclHzbRNhiNos48m+F9yOrmnM4O6zwZ9e7oaeSCzgRZWVvIm1aFMTWSFvhH2bWK7V8IFhtYjKpUhKJjp0b1k48s1wWNesw0VQT7k2FeG4xfibf7mKpfsWKuaFWnYcBPJQt4jsmT+DStkDcfL3TE5rGAp0L5V1numhw73mUVPMWIx8e+Xk/byP9/mdCxlL3kRqNqMA/tT74q
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6000.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ajOW/w/+G1H7u4JoH8HqzfvLuFsATVL37iM9QhKoShFNqUoALM2Lli1Xuq?=
 =?iso-8859-1?Q?TNj85q8iLU/uaOO8oUyp122KCAbT9n6/C/3X23jaQyZNiHTk4t2Lap1qyE?=
 =?iso-8859-1?Q?lBxyFKOJ9jGJRWFR4kvZplaCc/PTN0VfJ4xaqWO7M4Ee4hze6sGj9nRtNl?=
 =?iso-8859-1?Q?YkjPiXdWFzW9JufF4rf94sCeJVdQUY0rdbYfG9NM02N/j+WGvvs7GmNXqb?=
 =?iso-8859-1?Q?lyeXqSQpQFUaLRbiJdYNF+ruIn8gLfhRBGxoc3czYOXhIpBsPSPt6D7RY6?=
 =?iso-8859-1?Q?sFxx4FYw/MBaGCaGF1EpFyD+WSKAffB2GIcIrf3GKxUUWlHdw94znyS7PJ?=
 =?iso-8859-1?Q?SZT8ebMaBBVCfuQZagr8U9F8Bfc9zHijfm353+/qMXP2bR7CDflDGBeLJt?=
 =?iso-8859-1?Q?NcNFPsyZUln/TJdp0gXk80WN+Fnf7KrYMwjo/BJMDp07xH6DBHyoIYFVnu?=
 =?iso-8859-1?Q?To496Odri4uMjTKtHuScXb0N9/LbqexgV2X0IpQpQ4ZXAw/8RKy+3pCvRT?=
 =?iso-8859-1?Q?xd/jP+8jgRFvt2uAxE+2fMrMuzJjSUcTUYMQxKRNJqbE9WfaYdWGkBtG6s?=
 =?iso-8859-1?Q?7bs1DkFFrus1CFlch9ZcETIjhCScNKbuO58SJVdd1V0d5bGP4fj0BRR01r?=
 =?iso-8859-1?Q?AC8o+vap0squyew4QDRzEfJBeNgxrjTGNWChePH/f0DNQW6hwwl/x1kX7P?=
 =?iso-8859-1?Q?MvxL5MbT5dLzgYziNaC2Uk3F3ZFgEVP8p0l2j0KoACvrg4WQicIFvCQVX6?=
 =?iso-8859-1?Q?jIoDHFoAxhnnYjBZriKbCl8QEhSj/WsJ1q3Wx/N8x7Mha9qVCSYOout9cU?=
 =?iso-8859-1?Q?ovpvKTWUwq1wvrQMS0wJK4dlN3ZbuBpUkX0BTCQYL3FOG4iQwvIyi8c5Sn?=
 =?iso-8859-1?Q?DG8n4fsDYwzKFPRH2UPb0z9H+x9dr0X0d4aGxJQlXQrQDoF2k1G6lH1AEE?=
 =?iso-8859-1?Q?4CeNMGY1vjJ1qjl5Kf3Ch4gQpnuh2fF5JLnX5nLohngQHTI/tpabmwNk2s?=
 =?iso-8859-1?Q?4UTupn7PL6iJkunBvXa+/HBjgS/DlsgdHuAa3qWCwhMdjU4+mRW5bLDMZy?=
 =?iso-8859-1?Q?x4bnPU4zVjf/5OHJjHKlJ3Jk/gSZ64lAOUWOz1xs7DiUik8i4Qk9rTwX0+?=
 =?iso-8859-1?Q?ajN14/mUiTlPzoxEJnUrw0L8Oy8JQmgkL66hdTxYGVSb86fYvSkZ8nmphi?=
 =?iso-8859-1?Q?roQvszAr/IEv0N4F2HbcZx7cHLoga1SltABDqDrYlM2qLyXxXnP1zICzxJ?=
 =?iso-8859-1?Q?8R6rZJyr8K4Cx8Un+/KEKhjow5AmXQKhFZG8d0TpN/YY46GHzX/XUWoJlE?=
 =?iso-8859-1?Q?ueIo5XFMeGzImiWwIzzKFWHhAIEsr+ETBSYIVrj+aAYl/LZwA6QZReHgay?=
 =?iso-8859-1?Q?/a1JnDTS437j245AaTa12YsG59LGHi9/MQZ486NtJdnFqipCLVKxB3OyPF?=
 =?iso-8859-1?Q?4B5/8kUrmwiMm2BUFudl79ASKIbmRoIZ6vwK2Rhb8iynD53DznBboTUOpk?=
 =?iso-8859-1?Q?Dw+J4VfQ6iY9Vbi6K/z8f4JY0RfuY/1vKXYjtoQAoe2kZQAAx10bwtrej8?=
 =?iso-8859-1?Q?3jWrrJIr/kKYvMsQURHWmd1ANrisevk/wIxlF4wnfWziEXoNOWKQ4r1C+A?=
 =?iso-8859-1?Q?uIrKNFIwhlLBllKkLp3xBAVO+me+MhPNByBP3LG8CGqtDIpaBSZx1N3oxB?=
 =?iso-8859-1?Q?agOog9MVOOmZCmZ6HAZVEWJXcyAmkC2jMMAntviDdrYUnBSrt6ZFHjWMcF?=
 =?iso-8859-1?Q?g9VdpQ8OgOcB4dSiMS35VoAb7ozQQtuz2zhrTbs2t8uddWUwP9dJUDIY7t?=
 =?iso-8859-1?Q?X7uGLUEWgQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: f5MlSyPeEeVqk5eoo7FnVnyxrFT4CNd9E5nT1q1UPGphXHsQyakHYS+qWvuQX0tsxTfWgsCzLYWWv3Ko1lzvuT4DWAfm5XRJq9LOKWeg4SUf2hQpNavO9AyXW0+9ytkd5UQEpsICi1zINOrYm0xMu4SRaUnvDThJiLzCpWIti+4vP4lq/f7gEdRK3dxNQGGGyyCntLGil5WJy6LfAvVtO4xZ9uBbdrI+NZ5H72YmxzToY/COn7dEomYT9zOLhxf3M7L3Q7huwRpiK6HPTKQ9TjW5nv1a/kB2Ff5ARgOJjtCA4Qgmqp24nRbP8zQaJRr8Ju0pBxJsuRCLLgroFqoYOg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cea814a0-dccc-4f65-fb40-08df563eab13
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6000.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:52:07.0946 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UT+NChfpGALUR+GQ4ZoRlyk4Xch3d6mTRGUSFYXlzAeT6kTyPa+wYEH1jEHHzJXjn+e0L14zhymb+4XKbLuq8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7987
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:15:15PM +0530, Poosa, Karthik wrote:
> 
> On 04-12-2026 01:40, Rodrigo Vivi wrote:
> > The definition of a PMT telemetry sample depends on the GUID of the
> 
> should this be offset ?
> 
> i.e. The offset of a PMT telemetry sample

It's a bit more than the offset: the bits can change too, and a sample
can be missing in a revision, like the energy in BMG rev1. So in v2 it
says: "The offset of a PMT telemetry sample, its bits, and whether it is
there at all depend on the GUID of the telemetry".

> 
> > telemetry, like the Level Zero sysman keeps it, but xe reads its samples
> > at fixed offsets on any GUID.
> > 
> > Add a table of the PUNIT GUIDs, grouped by the revision of their PMT
> > definition, each with the samples xe reads from it, written as in the PMT
> > definition: the sampleID of the SampleGroup, and the size, lsb and msb of
> > the sample in it. For instance, the definition of the BMG PUNIT telemetry,
> > GUID 0x1e2f8200, is in:
> > https://github.com/intel/Intel-PMT/blob/main/xml/BMG/PUNIT/bmg_punit_aggregator.xml
> > 
> > A sample like FAN1_PWM, defined there as:
> > 
> > 	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
> > 		<TELC:sample name="FAN1_PWM" ...>
> > 			<TELC:size>16</TELC:size>
> > 			<TELC:lsb>0</TELC:lsb>
> > 			<TELC:msb>15</TELC:msb>
> > 
> > is added as XE_PMT_FAN1_PWM in enum xe_pmt_sample, and to the table of
> > each GUID that has it as:
> > 
> > 	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
> > 
> > The size must match the lsb and msb, or the build fails.
> > 
> > Add xe_pmt_read_sample() to read a sample as defined for the GUID of the
> > device. A GUID that is not listed uses the latest table of its platform.
> > The samples are added with their users, at the offsets xe reads them
> > today, and with a note where the PMT definition of a GUID has another
> > sample there, so this does not change what is read.
> > 
> > Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> > Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > ---
> >   drivers/gpu/drm/xe/xe_vsec.c | 134 +++++++++++++++++++++++++++++++++++
> >   drivers/gpu/drm/xe/xe_vsec.h |  13 ++++
> >   2 files changed, 147 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> > index cb62179e48c9..136622c2501d 100644
> > --- a/drivers/gpu/drm/xe/xe_vsec.c
> > +++ b/drivers/gpu/drm/xe/xe_vsec.c
> > @@ -753,6 +753,140 @@ int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> >   	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
> >   }
> > +/*
> > + * PMT telemetry samples, as in the PMT definition of each GUID: the sampleID
> > + * of the SampleGroup, and the size, lsb and msb of the sample in it. For
> > + * instance, FAN1_PWM in the definition of the BMG PUNIT telemetry:
> > + *
> > + *	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
> > + *		...
> > + *		<TELC:sample name="FAN1_PWM" ...>
> > + *			...
> > + *			<TELC:size>16</TELC:size>
> > + *			<TELC:lsb>0</TELC:lsb>
> > + *			<TELC:msb>15</TELC:msb>
> > + *
> > + * is XE_PMT_FAN1_PWM in enum xe_pmt_sample, and in the table of each GUID
> > + * that has it:
> > + *
> > + *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
> > + *
> > + * A sample that a GUID does not have is left out, with size 0. A sample that
> > + * is read where the definition of a GUID has another one notes it.
> > + */
> > +struct xe_pmt_sample_def {
> > +	u16 sample_id;
> > +	u8 size;
> > +	u8 lsb;
> > +};
> > +
> > +#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
> > +	.sample_id = (_id),							\
> > +	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)),	\
> > +	.lsb = (_lsb),								\
> > +}
> Can you add the check if msb > 64 ?
> 
> BUILD_BUG_ON_ZERO((_msb) >= 64)
> > +
> > +/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G2{1,3}/rev1/bmg_punit_aggregator.xml */
> > +static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
> > +};
> > +
> > +/* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
> > +static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
> > +};
> > +
> > +/* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
> > +static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
> > +};
> > +
> > +/* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
> > +static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
> > +};
> > +
> > +static const struct {
> > +	u32 guid;
> > +	const struct xe_pmt_sample_def *samples;
> > +} xe_pmt_guids[] = {
> > +	{ 0x1e2f8200, bmg_punit_rev1 },	/* BMG G21 PUNIT rev1 */
> > +	{ 0x1e2f8201, bmg_punit_rev2 },	/* BMG G21 PUNIT rev2 */
> > +	{ 0x1e2f8202, bmg_punit_rev3 },	/* BMG G21 PUNIT rev3 */
> > +	{ 0x1e2f8300, bmg_punit_rev1 },	/* BMG G31 PUNIT rev1 */
> > +	{ 0x1e2f8301, bmg_punit_rev2 },	/* BMG G31 PUNIT rev2 */
> > +	{ 0x1e2f8302, bmg_punit_rev3 },	/* BMG G31 PUNIT rev3 */
> > +	{ 0x1e2fa030, cri_punit },	/* CRI PUNIT rev0 */
> > +	{ 0x1e2fa031, cri_punit },	/* CRI PUNIT rev1 */
> > +};
> > +
> > +static const struct xe_pmt_sample_def *
> > +xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample sample)
> > +{
> > +	const struct xe_pmt_sample_def *samples = NULL;
> > +	int i;
> > +
> > +	for (i = 0; i < ARRAY_SIZE(xe_pmt_guids); i++) {
> > +		if (xe_pmt_guids[i].guid == guid) {
> > +			samples = xe_pmt_guids[i].samples;
> > +			break;
> > +		}
> > +	}
> > +
> > +	/* A GUID that is not listed uses the latest table of its platform */
> > +	if (!samples) {
> > +		switch (xe->info.platform) {
> > +		case XE_BATTLEMAGE:
> > +			samples = bmg_punit_rev3;
> > +			break;
> > +		case XE_CRESCENTISLAND:
> > +			samples = cri_punit;
> > +			break;
> > +		default:
> > +			return NULL;
> Add a warn be added there, indicating unlisted GUID is using latest table.
> > +		}
> > +	}
> > +
> > +	return samples[sample].size ? &samples[sample] : NULL;
> Add validation of enum xe_pmt_sample sample
> > +}
> > +
> > +/**
> > + * xe_pmt_read_sample - Read a PMT telemetry sample
> > + * @xe: valid xe device
> > + * @sample: sample to read
> > + * @val: returned value of the sample
> > + *
> > + * Read @sample from the PUNIT telemetry, as defined for the GUID of the
> > + * device.
> > + *
> > + * Return:
> > + * * -ENODATA device is not active
> > + * * -EINVAL unsupported platform
> > + * * -ENOENT the telemetry of the device does not have @sample
> 
> please update kgdoc that, -ENOENT is also returnedadd unsupported platforms also

On an unsupported platform it returns -EINVAL, from the GUID lookup,
before the tables. In v2 the doc lists both:

 * * -EINVAL unsupported platform, or invalid @sample
 * * -ENOENT the device has no PUNIT telemetry, or its telemetry does not
 *   have @sample

The other comments on this patch are in v2 as you suggested.

> 
> > + * * 0 success
> > + * * or any error from xe_pmt_read()
> > + */
> > +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val)
> > +{
> > +	const struct xe_pmt_sample_def *def;
> > +	u64 data;
> > +	u32 guid;
> > +	int ret;
> > +
> > +	ret = xe_pmt_get_telem_guid(xe, XE_PMT_PUNIT, 0, &guid);
> > +	if (ret)
> > +		return ret;
> > +
> > +	def = xe_pmt_sample_def(xe, guid, sample);
> > +	if (!def)
> > +		return -ENOENT;
> > +
> > +	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, def->sample_id * sizeof(u64), &data,
> > +			  sizeof(data));
> > +	if (ret != sizeof(data))
> > +		return ret < 0 ? ret : -EIO;
> > +
> > +	*val = (data >> def->lsb) & GENMASK_ULL(def->size - 1, 0);
> > +
> > +	return 0;
> > +}
> > +
> >   /**
> >    * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
> >    * interface
> > diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> > index 14d57374678f..82f1ccacc89f 100644
> > --- a/drivers/gpu/drm/xe/xe_vsec.h
> > +++ b/drivers/gpu/drm/xe/xe_vsec.h
> > @@ -9,6 +9,18 @@
> >   struct device;
> >   struct xe_device;
> > +/**
> > + * enum xe_pmt_sample - PMT telemetry samples read by xe
> > + * @XE_PMT_SAMPLE_COUNT: number of samples
> > + *
> > + * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> > + * telemetry, in upper case, like XE_PMT_FAN1_PWM for FAN1_PWM. The samples are
> > + * read with xe_pmt_read_sample().
> > + */
> > +enum xe_pmt_sample {
> > +	XE_PMT_SAMPLE_COUNT,
> > +};
> > +
> >   /**
> >    * enum xe_pmt_record - PMT record a region belongs to
> >    * @XE_PMT_PUNIT: PUNIT
> > @@ -28,5 +40,6 @@ void xe_vsec_remove(struct xe_device *xe);
> >   int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
> >   int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> >   		u32 offset, u64 *data, u32 count);
> > +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
> >   #endif
