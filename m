Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A29606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JGih4hTa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D68210E12B;
	Wed,  2 Dec 2026 22:46:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89F5D10E12B
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 22:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796251564; x=1827787564;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=QRb2WfH+kBHQXwebfW8CVxmjQKZNEKOjLNFnUgBHdls=;
 b=JGih4hTatW+zPSH6ICjU/bCDi84Y/qSA+fc45vWn1a6dOCP6X5fgMD3h
 OBAwxp36RxIDQ+W/Ai5BP/t6GEF5FvHO98B0cBN8iXokYh1gnUyQ39fmX
 Ch0BXA+4JYDYLhoMh+Y50xhO0LjoR2d6o9aOYmTzTIEFPWwFeB1/0d39v
 9FSnDzWJuQJSjO2fzkgDAq6bj4rCcgC1QjSaC7RmaEhnAgRC5CR2D/2eR
 MlfaeDBcoKNGBtdYs4W6qZTMC/Ecvswb9a2v0g+EZeYHoy2osvxBp6SuO
 mmHHYIWlU1xnU1r0QyiM9MDuoi309F5erAhXxt16aD7V2rNN3hM/RH/35 g==;
X-CSE-ConnectionGUID: MG70JcHNRlqKiijVZWz1Vg==
X-CSE-MsgGUID: ocCaIoF8RhWAnvCBj0/A2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5238281"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5238281"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:46:03 -0800
X-CSE-ConnectionGUID: xF/Y2K+XQAOpP74D9hvugg==
X-CSE-MsgGUID: gywbPzG/RQOSlzahPyX+Xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14168654"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:46:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:46:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:46:03 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.25) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:46:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k+g9ud7xzWdIraWJY0tEEGTN5y/x+MkP3LSwbKspfOR6hKc60oZe7jxYSmXqKDfL+gooPduPf19CbbOzEYylWWUskls3yZM4yxgOtr6FcNQSmLfKK1sDxD+vKH7IlG3cN7KK4ulmoXJueXIF5q6gmQ3MXsQU+qRWYsYeLiZFsQUPKBZXfsgHGnIYYwCEn5r7HLTLvtPRo8qXxLgGmUwg/kEgKClN+k2b8dNvVwRhLppyRfggdcTMkniYWn4gVZAoB21mncFX6hXLH+a1/a8+9ojxfmUjOcqTTi+vYDTSZl6+Nc4qYVl9wIdjpxQ2nNFXoY+PSqz68bPLIcuSZoSyNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QRb2WfH+kBHQXwebfW8CVxmjQKZNEKOjLNFnUgBHdls=;
 b=BqNDIySK61ku8A+WmbWH/+oKV4SYfPppY6qhjZNUH8Ai5Uz4s30xtbp9Yjxwzh7mBh4ShElgfNHoW2j65wULLwmOfGucRpmqK7A3o+oWb0EV5O2JfT/xWYTm3b11OCMVgak59PrQFEo+Gy36W5sPa+G0mve6HKfUufIUE+4paxKH40sgUH1iEzfFKCDainq8lP7Fr6DCozsMEvLEqki0ptObItHVfOl8sKlW8Rh30LZAG5C2WX/VU/c+5tQXoy3zwZcvD6AtWlUf4QJqwE9bXO0eFXP3JDpkjcjW+VNQOvGx2CVPbovxeJWiNSCS6IKx4oCCbB1l6i84A4CaIusfIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:46:00 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:46:00 +0000
Date: Wed, 2 Dec 2026 17:45:56 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Gustavo Sousa <gustavo.sousa@intel.com>
CC: <tilak.tirumalesh.tangudu@intel.com>, <satyanarayana.k.v.p@intel.com>,
 <piotr.piorkowski@intel.com>, <jesus.narvaez@intel.com>,
 <daniele.ceraolospurio@intel.com>, <stuart.summers@intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 0/2] drm/xe: Use MI_SEMAPHORE_WAIT_64 (Wa_16029281913)
Message-ID: <axCfpGe4ro1gGPmU@intel.com>
References: <20261126090445.1220148-1-tilak.tirumalesh.tangudu@intel.com>
 <87zeuv8ofg.fsf@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87zeuv8ofg.fsf@intel.com>
X-ClientProxiedBy: BY1P220CA0045.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB8393:EE_
X-MS-Office365-Filtering-Correlation-Id: 9613bf33-9fe1-4e53-3d47-08df50c60930
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|261022075727099003|260925021911599003|10067099003|56012099006|260925021311599003|260925022911599003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: F8/+rzhlZDNh7KBJkuc6VKDjPQz64etQm6V2z/i4tQqNLSZ58Aeqgf2gj9W06oIY0JDdfxvLAATApw6DSZvGekj4CfC0KncNL/XCMWaJ2q42MhxwqlOCLUT8WPQm9MNXf8y7qA+dT0PuNd8kJenRP0fh5X5RwjpOUYEc4ofl5U8/bWsFHSBkeP0e7we9GhZXqeYjPVGa7Qvf2R4Ant9bOjML7W+WiJoc6TsLGGbb+BWxSGxCC7mzjO/yCdtP7V/Kadv0CuB4/SxUgYG3I+eGFnBfJyiebuqWdDaWf1/ZIGTufdJFoP8jnElMhmvrYV7S26Da+kSn8V/fr37PqsTnprXORPDgg/VVTQFiPfOAcvRC/MaUnZdSP4UOIXGd9AhurR76UdLW6AP/mYhCaJdmGrGHd1BQGBVy2j7jbryTQKs4lvopQhVLeay/e4rDdT+mh1KpGWT5B7M8lH6lT7gRAmN2poViAGn9uV+zQvccZXJfDNpKYn2bc/m0XBryttp/txJr6X20G4RwUusFSZ22cXV5OTHUy1To/TCe/JPqu9BYJ0ztZlodel17yhVj8wi3anmeKg8NE81a/PgCvxautbGcd8zBHKaqT/S6VQrTejQWs5esCXUJP0Tbaj/o4fOH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261022075727099003)(260925021911599003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?b1oG5fduRyUqf+RHwSF0pO0V9eBHFoGFlKXgbShc2KNxudUwYYWJpfXmvqps?=
 =?us-ascii?Q?Tjt5SNWahY31368sxxjwIBdKUu4WTkQ7ccXCa+zEyTFBbHNkg1PiQtuW5EWp?=
 =?us-ascii?Q?psq9bpXx3mxe4Reud1BepCc1KzypNuV/HZC3D/Bu/uVOwdM7FNIg7e8WvLUJ?=
 =?us-ascii?Q?HG3STqlD2h62cbrpZOO6yOz9rebWeLw+PO/qaERlWUq7+XhPl633CJTgAyUx?=
 =?us-ascii?Q?qzotWPxCGS/tqmP+0xyX7Mn2fEjNtGPlXMcZeUESo1cXVlpsWmCRieVqKDPX?=
 =?us-ascii?Q?KdgVCARAFm9iN0/yfqv3wkXCxXVBaGBSSnEVzmM1kM1atGtLOhSVQ3LAlj7v?=
 =?us-ascii?Q?wIW988P4bBgesYvFnAWImBnedmVHNuJSf3Bn3ITkQ3ACY0XtJEIZiLDKpeVt?=
 =?us-ascii?Q?USbKxMAG6UAJHImM/hwJh/67GpROo3vkrccCglnCDxiU5bM2vcoim0Fmaq8D?=
 =?us-ascii?Q?Flb/+Z9QAbt33Uf+SJBvLXL4vukLuxsRxONlJKLDRIvC/fhx+5GPnVfTD3At?=
 =?us-ascii?Q?ef9O9uhCQ3teX9/rsTNOaDdxgRxeN9gWFy55w8JU96gz44Bb8jCIYrJcmKzx?=
 =?us-ascii?Q?nlj6POQvbHsb//fi5d3kG6HhQJDOYp25BoSRNL/2J9aMKe0QLjurXYl2Vj82?=
 =?us-ascii?Q?sChDtjFQmtYqYf2yh/N6gkFpZNzBjteCGzibSMkSJ6R1xtf+9i4yuWpC37bn?=
 =?us-ascii?Q?/dV616Pg1XXghWb2Qo4+QleYJsSx0L0UMKnED6VCsPz/8eGFjhxnfablYxiP?=
 =?us-ascii?Q?5UHbcV5OGoh2FkiCKo7et/LlIZfX8kp2v8UTxXuCgwsBmPAVlMVHIqeL+HpY?=
 =?us-ascii?Q?NaiRmGSqB6Wzo1Qf8hyok2CEsNN0Sre9DZIuDTFzCDeyuzrNTJ40M79/ThkJ?=
 =?us-ascii?Q?nG85Sk5sI+z46TicM+KoF1NmrD6V9AdO24KTYi91cWXIK9KUP/wdDK3pf3xN?=
 =?us-ascii?Q?obsxHmVEKvho5N+MkTEIMtDMWRE0D3GOKmlD6sF/sS0VrUOeQ3t/lrNSMLj5?=
 =?us-ascii?Q?4DZLBO0I8j64ef+8YcrJHazL9DPYJ6r2YURxqLmTDY26UR8cq+zEfHAdS/i2?=
 =?us-ascii?Q?lSqMUsgihHY+8cD6W//ENhhO/6SL6tDmXtwfqc2eA1Parl7DjpEdv/HuYcCR?=
 =?us-ascii?Q?6wRRdrQxBWAXlF/QsMl1cwyLO1UvTBLyjCee1c/W/OzaMfRnKgnNU3etq6pj?=
 =?us-ascii?Q?7sqs3FfcBp+TkSmd5WqZQYYbRFREX30QCm+tWeW5pJXotCgsIsqLxf1lnIVg?=
 =?us-ascii?Q?pTHiSz+OivQelEzu+voNeGiMyvME4sda8lXAB09wX+VojyuCFawand7RQ6Yn?=
 =?us-ascii?Q?albIOpgukqiIgzmLJ0Ah0qS2pTYWeS/4qldVGQMFAsqk3UrbRowxQIJFOhrf?=
 =?us-ascii?Q?iYuKT1xRHg+RCv6mPi+lkhFq9br5C6l4Go4UJuAbHoObdyUrPxPCn/uzRGhq?=
 =?us-ascii?Q?CYquqD1v4r49yHL66hks10R8LAoYES8fNB1DQ86Oun3kuZ0DB03m08Lt7yIK?=
 =?us-ascii?Q?3exU8B2GGDsQwaIvK+OsmE3QtehQD45EfLesFUTZ3hxdIphlPbA/wHhAGLKg?=
 =?us-ascii?Q?EM20nDROR7e2vs2WsktfEnDaTFo/fDcoak7cmV9i7I/1Rsw4ICD0JGpASXKG?=
 =?us-ascii?Q?4H3R1Y30e0gyJ2z5fHXoNm5dB21UtpWRWy7z7k17ZgiVAE135OAKCgzsDxtA?=
 =?us-ascii?Q?YueX5zf6Rs/CWuR3/JdhK8KTv69MTBJgIkDNH6QUEtqwVLPiJLYNxxL0Fhu/?=
 =?us-ascii?Q?lOmb9fm3dA=3D=3D?=
X-Exchange-RoutingPolicyChecked: gZ/bD60J6Fq9YXogymRojxVw4/fcNliZzVVlxRtJ5myX4cBqtlo+6XJUy6Nc2Szh0XbBMTQAh7XGP+aZphfpDVtUr+tNiXkVjlk0zXDwDCORjRNmmnJikD4qsYpi60K+nF/c0ps7JYcOiPK5x7rTWg2/vDEuaVc/9lcOV2p1dfVBaY1TnEuvPsuVlh3T5FjG8xap+hO6f2vOX8jTUtkcuIYfLWgTkOcn6CL33R9RFp4NnQ99nCRceV4qSX3jv5LDzJWPV69aTqTG+eHMkx17aey9RXS1Ywiwc0VPN9+QI+RLYW31ib54qISPclm2PnplhjjeBfDLAgxMzVVGXFy+Zw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9613bf33-9fe1-4e53-3d47-08df50c60930
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:46:00.0507 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kGj6ySIEesjoVvnz7XNIkkLm9trSt2rW7k+S6FN5twExmF1TamWzY7QpF/vP8+rP60QaifTAOzAAWRUtZp2Jgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 02:58:43PM -0300, Gustavo Sousa wrote:
> tilak.tirumalesh.tangudu@intel.com writes:
> 
> > From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> >
> > Wa_16029281913: MI_SEMAPHORE_WAIT has an issue on some Xe3p platforms.
> > The recommendation is to use the 64-bit MI_SEMAPHORE_WAIT_64 instruction
> > instead wherever the GT supports it.
> >
> > The has_sem64 capability bit this relies on has already been merged, so
> > this series now carries the instruction definition and its first user.
> >
> > Patch 1 adds the MI_SEMAPHORE_WAIT_64 instruction definition.
> >
> > Patch 2 switches emit_fake_watchdog() over to MI_SEMAPHORE_WAIT_64 on
> > platforms that support it, falling back to the existing 32-bit
> > MI_SEMAPHORE_WAIT otherwise.
> >
> > The ULLS postamble conversion, which only applies to dGFX platforms
> > with USM support, moves to a separate series, together with a debug
> > assert that catches MI_SEMAPHORE_WAIT being used on a GT with
> > has_sem64.
> >
> > Testing status: patch 2 (fake watchdog) has been tested.
> 
> Considering that the legacy and new instructions can't be mixed, before
> we apply this, do we have ack from UMDs that this change is good to go?

Yes, we got ack from Mesa. Their PR is ready only waiting for us:

https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46015

We were missing IGT:

https://lore.kernel.org/igt-dev/20261202223856.1032200-5-rodrigo.vivi@intel.com/T/#u

When that gets reviewed we merge this one here, then we merge IGT and
ask Mesa to merge their side.

Compute is not using this and Media acked as well...

> 
> --
> Gustavo Sousa
> 
> >
> > v2:
> > - Patch 1: Only compare has_sem64 when both GTs are present (Daniele)
> > - Patch 2: Rename to MI_SEMW64_32BIT_COMPARE to fix alignment (Satya)
> > - Patches 3 and 4: Drop the WA comment, document the zero upper SDD
> >   dword (Satya)
> >
> > v3:
> > - Drop the has_sem64 patch, it has been merged
> > - Patch 1 (was 2): Drop the WA comment (Satya)
> > - Move the ULLS postamble patch to a separate series, together with a
> >   new assert for MI_SEMAPHORE_WAIT users
> >
> > Tangudu Tilak Tirumalesh (2):
> >   drm/xe: Add MI_SEMAPHORE_WAIT_64 instruction definition
> >   drm/xe: Use MI_SEMAPHORE_WAIT_64 for fake watchdog where supported
> >
> >  .../gpu/drm/xe/instructions/xe_mi_commands.h  |  5 ++++
> >  drivers/gpu/drm/xe/xe_ring_ops.c              | 23 +++++++++++++++----
> >  2 files changed, 23 insertions(+), 5 deletions(-)
> >
> > -- 
> > 2.46.0
