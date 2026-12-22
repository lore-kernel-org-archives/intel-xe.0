Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B47606A6AA
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 11:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JNlpLCjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFB9610EE81;
	Tue, 22 Dec 2026 11:50:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A660E10EEB9;
 Tue, 22 Dec 2026 11:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797940234; x=1829476234;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=CLF/S1D0kougUbLEZ43E6Vu60h7JopxBP4y7FWQqieY=;
 b=JNlpLCjXAENExhx4NIdYvc4LGInHCv6H6JzW9DxJvjkyt70AkHEtFCYL
 AIiAnFmayBST8VCgpxB2P9pOxxFXtgBmXvFQNirEgjP3o7RDFzm4WaN6Y
 TcXczrlH0ho4UWl/kXr6SquMGurqa4PYtrGiNjAVowrPvLN8nPhFodgJ8
 PkMEQxr9viE1vrb+DLusaibiPS/8Pi4uLYkoVosq0rD4kr34rUMlD8cPi
 oNBGJvgAMBXkGuXwhOM0i7WXXd7wVO2FvDneHWxI+FhLidD0/nSgMhGrn
 GlbDecEvG+nqaSS5KToVow/ldAcVb2PNaDWbkn/fVGsKterJfvTXdWodL A==;
X-CSE-ConnectionGUID: AMMjQqikSx+F8nnWHfHOeQ==
X-CSE-MsgGUID: 4MWV9gr1RaSPRKVlUfC9vg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6961552"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6961552"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:50:33 -0800
X-CSE-ConnectionGUID: 7kTHbTDlQUOI672FGET3Uw==
X-CSE-MsgGUID: s9wzuT6+TTWN5qXRoJMMkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19311777"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:46:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:46:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 03:46:06 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:46:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qb7pEiQqHCNr0H4++qdhSMA22Zu1m78I8O8phbnrdrfirxgyk+C43pV4my/maN01S/dR7XXQ9EVi8falwHt2boYcoQ5ZHJEDBNg13hvh/LV/QduUavm8FgM4OL3ajW0NldvkbhckVu/e/9nwup7SNXgtxqz/y/57TtrbjuQBNmdS2iKFNGCeuO+4DfGHYSausiQql1mwYuriJXWlfDgSJe38/I9a4jh9Lg3Q5vvSo7kRRILD3qWP3z9GBJO0wsqxFnuvZlvzHSEjU5CtlEQQZl2nDDmjdakYK8/5UO10xjCUcxp6L8dxFXKRlRZs5cGfejsQnyeKdwcjgm2X0lPiCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CLF/S1D0kougUbLEZ43E6Vu60h7JopxBP4y7FWQqieY=;
 b=fQ6DznIzkELRY7XaWmAHV6BZPmxq4y9MRRV0aZIsoCdEFdfe6VZvP6x9XjExR2URMdhUJrFSXZiBC7uqWNvfu0aYa45gBr5QzrjUtNeUkE5Jt316UWdMxpwqhg2JEbr6GXnTKDUck6Va5949dW1Ha6f1ZYMf9NiwO/VNnRQMTXkJ1XcJMnhCnF9nY2b+KkAoDPkgcilTMFQD0IpxJSHbiu6Ii+1Yh8/dvHvk7zEYqZjBsYgcwphom0+WcLUbPwTgZPKtzEC1KdEoXbLf/L227pcBSw5BNvO0/GX50+90JITlZSZkAPbcqSP4snNvbrKanAZ5wjKM2IbhWXkKnhT6kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB5095.namprd11.prod.outlook.com (2603:10b6:510:3b::14)
 by MW6PR11MB8440.namprd11.prod.outlook.com (2603:10b6:303:242::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 11:45:58 +0000
Received: from PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded]) by PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:45:58 +0000
From: Gustavo Sousa <gustavo.sousa@intel.com>
To: <I915-ci-infra@lists.freedesktop.org>, Pallavi Mishra
 <pallavi.mishra@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: =?utf-8?Q?=E2=9C=97?= Xe.CI.FULL: failure for drm/xe: Store
 GMD_ID subunit during GT init (rev5)
In-Reply-To: <179775698721.37685.684767483880633269@4e37c511c3a2>
References: <20261208201619.168159-1-pallavi.mishra@intel.com>
 <179775698721.37685.684767483880633269@4e37c511c3a2>
Date: Tue, 22 Dec 2026 08:45:54 -0300
Message-ID: <871p79r11p.fsf@intel.com>
Content-Type: text/plain
X-ClientProxiedBy: SJ2P221CA0007.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::18) To PH0PR11MB5095.namprd11.prod.outlook.com
 (2603:10b6:510:3b::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB5095:EE_|MW6PR11MB8440:EE_
X-MS-Office365-Filtering-Correlation-Id: c3d01269-c0ae-4ae8-f269-08df602124fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|5023799004|18002099003|22082099003|261102123227099003|261021133027099003|261022075727099003|261026121527099003|261026130827099003|261022115727099003|261022113327099003|261022105027099003|261026140227099003|261026135527099003|261009223027099003|261028144727099003|261021135927099003|261021121427099003|261021130227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: w32eWdMbz466xxHeGgli9lhHil7sZ5Qy+V9mdM4wobyzAjh4rmKSuvhszsDUlEpEzviNwL33JUSR9ruIR9x/aOwPFKOPokpPgDjdp+Qj+D/HmOnUZqlFXEEXgfVpY7Ag6NAw1Ba6Ztm16CNQdXDDoRnV2uwTFeTdX51wTHWEoQUpbtsWUthdpktLAtZcXJ2i1N00B2FEzAgYx4lkS1mRAixYZ8jsXD7EGF3YDyNOZBsh/KQWAWSSAH4wBGvFx8ArGxal+yFxW5DuD0JmF94AP1/EngN9lcWpwMv6S08kZTRFy0pQ6tCoRjtmJ7kABbpTUsfENPp3VRu8exGDAO+d+PWb+s4EYYkcf9pew1L5jAGCMSBGv5SmsyK3vKiO5nLURB+nciGhdqYpJ3C/2JZIAFZI9IfLY/UN2EAgk/2apF1aXWxk8LITTwdaKodrq7OU/NolEG1pmcTSvtc3apjzvt+PKswVJblX+0zRd4Fl7t2DnkOuq+D7CsBcEegeaqb+08IZHTjfDqCLkKVxfoAw2oV1u1FYJbd7CDNnnXEKeTnycIv/TRryCJRD65F9LDacz4WVg0yMcdvZc1NISFymJjq8C+F9U1yi/oQo4/ykKug=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5095.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(5023799004)(18002099003)(22082099003)(261102123227099003)(261021133027099003)(261022075727099003)(261026121527099003)(261026130827099003)(261022115727099003)(261022113327099003)(261022105027099003)(261026140227099003)(261026135527099003)(261009223027099003)(261028144727099003)(261021135927099003)(261021121427099003)(261021130227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EUK09X3HOA7506T105rVFSemu8vqwA3wW4fpeHy94w4pZIcbHtuB7defuGM1?=
 =?us-ascii?Q?CWGx2cY3WWff9CWtWMWtVv4CNPkAhygMhHMauGoSfmkw3zy68NFNWOnNjUNl?=
 =?us-ascii?Q?BCMekOQxerEulARQocQnIX861fALuTd5a8z7ou7SFY4b0V6xg7okXVaRC8QO?=
 =?us-ascii?Q?+iXTTXvms+5zfJd3CUd7UcCvhNMcO4wrZHKFVR0QYdjQb4OoqlqU7nFKjiI7?=
 =?us-ascii?Q?WSu2DEVut3JJhuJAf1OBJ47BFnnYsqjO0i9taV3NJ58g7iqN2MAtjBQb6+s5?=
 =?us-ascii?Q?5va9EtkXrSWzYnC693rg72wHKhATY0ZSBxMbr8TVTmlj5jy4xCSeBgXwfnTt?=
 =?us-ascii?Q?JsfRetTwn2wNaZk+9lLkHzBrEdoRiVQshAXIdtMjZ7JptPlxCVIHctJzoVXf?=
 =?us-ascii?Q?ubO0Hg9+x9rPNQf/MOHCEtMAChwH0whGF9NJYUyT8Nx51bETbA4LXs/OQNG5?=
 =?us-ascii?Q?O9FGk4JuXhs8nAfEcwwZpcmxsBFkqeb9Rn+kxzoiobXLPUxUFVuJyI1IkLk7?=
 =?us-ascii?Q?b68eapbQ0sW7G6f1yb78N7+3xnqvQCaTnVV6z6um3vR2F7pgRCytYfipNtA9?=
 =?us-ascii?Q?vAPKz5JnTiTfdkIBPUQUliym6cF+/Wb9EtOWvt1hMnEoBsFAnuhHn2Z4mCCy?=
 =?us-ascii?Q?LP9MvY+zYwvPZZou97Xtb+irh2V7dNS1LgOu0Yd5vDIsEY3piOjY4TcOmYoH?=
 =?us-ascii?Q?T+RwqExN2i+4G3rdWsuCRKce0ewa17PR3yh7d3D4Ub3mFBNxvMRNi1cTfilS?=
 =?us-ascii?Q?YHylutbANdSrHNw6M9043qSlCSkj8LqLP0LDJQfJAYo9F+wQ+rwLr6ZDtl/F?=
 =?us-ascii?Q?og24FGDB7jJAZLCacEyi2l7U2JHWVONEwCiq/I+J9CB9Dxx9jzuIKPbNWt8b?=
 =?us-ascii?Q?er32NCFSeiAdps0kP44EPBEON8QEGTOjpPvD1Vmcpfvub7azLcLsaH+7IkEZ?=
 =?us-ascii?Q?vzy36Ljr0XCUBuN/HRNUjbEBlo91jZs+2ECy0a07yKSOeEQ9Ru3IXiHtJIh4?=
 =?us-ascii?Q?li3A0E043l6A7E/nYApZk3n3P1SqWMxcP5/xvlFKthYry6CtlLTwzRCKDTw9?=
 =?us-ascii?Q?2yy/OHV2wQ619KH8BDxxdAY021so3FEqm17pRUyCVKMMsG2pzrt6aRh913tD?=
 =?us-ascii?Q?7yw19IqYkDLoWBr7XtejnY2oNpwV+6Dygti+XKAMkCOs25rXPX0qusEVK7Q3?=
 =?us-ascii?Q?D/ITYpc2aeYKBe1PmL8itUHRBmFHDVuaxbuOqA+X09bOchCnIhjMe2W8V/Xz?=
 =?us-ascii?Q?yQxUR8d1tm3lm45mPH4y2gTZnQJ4rEQuuUO609jI6EhHiThR2bn9/uIqOQtD?=
 =?us-ascii?Q?7BXn0eoKUGdLEpdIOHFrUpBtF4aNipthUci96KhAPo1h4nKUqgz+1ru4TdFM?=
 =?us-ascii?Q?T1bApoUxrRhvOY8aSx2ewRyFoGqgYRdON5A2HCzf/ad+Ys2euGojJVrUzUdm?=
 =?us-ascii?Q?dxLvB8ze51dH55lRqfuX+ap9YdNTXAop76lKRplES44/lnA7XYvMlTqck2qB?=
 =?us-ascii?Q?83EHV2aRGmePdxqQrkia/7y2FbThHrshlqJFiXastkeDpFy7Lc4nWvg4K8Ou?=
 =?us-ascii?Q?84sUfsfIIaUQJbjrv/S/fIER5oJ1eDheVxiW1DbUmO5S78FX+9ZS04ktdO2b?=
 =?us-ascii?Q?wm3/VE7kYJzPGxANKC6b2+NPzg5DhY01YdhzvVftysBo7rUuwq9JOuSxKIDI?=
 =?us-ascii?Q?AL5sGazJa+Aiq4ZlQKGvO0wZXwAscZPuWmPkE/MV9Zwxm7WTTGWci0U78ZWJ?=
 =?us-ascii?Q?1DSAMO6DBw=3D=3D?=
X-Exchange-RoutingPolicyChecked: n6+ME9PUI9XHvBYqGXAZC3Ly92u33quz5GRjMthIai/Lk8JMGBhZ0XxalO5VYNR2cdKS+YiZQCWWWmInTQWNbvHbAB3SMd5WvadgQfdtagsP/dnW3QCp9ZXnATvM+ilUFNHbe1NhhRX+ykJfBN9lIrfOg5l2xD5MfUy9qPa7F+XwUfRy/I54n9aq8g9/mr7km42kEhvfLuSvgM+jdmfs8EWJP1yJd2mtTBVh4MPyYOja7VmDlWijZfY4SynDgV+UPcg7YS9SXSZuPQFd8El0oQOD6kR4TCTJMEHDEUmOeVAZT2XLuTR0J1LUlyR/CW4l9KhhhBvrT4SsMYpCqPTJHw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c3d01269-c0ae-4ae8-f269-08df602124fa
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5095.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:45:58.2983 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nCAm8MC8yH3V8q6mKSpUeCl01REYTdZTBCzMFg6ZVFI6RFVkGOPkZMta3Thm1XeOOGyqiyFiQ/Xt4Oj53MblUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8440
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patchwork <patchwork@emeril.freedesktop.org> writes:

> == Series Details ==
>
> Series: drm/xe: Store GMD_ID subunit during GT init (rev5)
> URL   : https://patchwork.freedesktop.org/series/176997/
> State : failure
>
> == Summary ==
>
> CI Bug Log - changes from xe-6410-ae46fdec204ce81db4b9900f782c320dbf833162_FULL -> xe-pw-176997v5_FULL
> ====================================================
>
> Summary
> -------
>
>   **FAILURE**
>
>   Serious unknown changes coming with xe-pw-176997v5_FULL absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-176997v5_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
>
>   
>
> Participating hosts (3 -> 3)
> ------------------------------
>
>   No changes in participating hosts
>
> Possible new issues
> -------------------
>
>   Here are the unknown changes that may have been introduced in xe-pw-176997v5_FULL:
>
> ### IGT changes ###
>
> #### Possible regressions ####
>
>   * igt@xe_exec_system_allocator@threads-many-stride-free:
>     - shard-lnl:          [PASS][1] -> [DMESG-FAIL][2] +1 other test dmesg-fail
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6410-ae46fdec204ce81db4b9900f782c320dbf833162/shard-lnl-5/igt@xe_exec_system_allocator@threads-many-stride-free.html
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176997v5/shard-lnl-4/igt@xe_exec_system_allocator@threads-many-stride-free.html
>
>   * igt@xe_exec_system_allocator@threads-many-stride-new-prefetch:
>     - shard-bmg:          NOTRUN -> [DMESG-FAIL][3]
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176997v5/shard-bmg-5/igt@xe_exec_system_allocator@threads-many-stride-new-prefetch.html

This is a pre-existing issue and unrelated to the patch:

https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/10000

--
Gustavo Sousa
