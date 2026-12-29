Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FB9606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LUCTQ5l3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23EBB10E072;
	Tue, 29 Dec 2026 11:50:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3212610EBC7;
 Tue, 29 Dec 2026 11:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798544995; x=1830080995;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=ftctcvU3yN09Lckn/yT9SrlqpwtDvYlR0vutB+RlKMI=;
 b=LUCTQ5l3Meg19rmwhSgVedDMDPg3hHoJT2KNcmO+M6yTQQzhFUROUPik
 Hn6Xc0iGPwpjhwK4+h7F1o2MbMZXnkraVLSSHYLOGEE5I/eXE9SXQjnG/
 k5d2R++mknHlEJVO/lH10SVWIHRAepaC9TOdEUIvZUNqSX/PbFqKzVKuq
 I31eq2K77rzWI+vXZh7slDJ0fWO85VZscDivP7z3RypfYrOKvk3cu4YKI
 fphD+5Lpc3LxNy12SM1SngcJjdvp5LfpzGmDGO/1zVupt+ii5PV7dXcq+
 RkVKF+a7p67paVHzIbI4tVBLlXhFWF+JyQtpTNzD7V8yTbJdQD6vDiRLF w==;
X-CSE-ConnectionGUID: 9GVHLacVT4uzHhWRfnczmA==
X-CSE-MsgGUID: srqd7Wu9SqWSN2f8BNXMdA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7347045"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7347045"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:49:55 -0800
X-CSE-ConnectionGUID: czGzZ9U9SjS9zjCZ4MA4/A==
X-CSE-MsgGUID: MkkD6C9MTYSiUFxhH1FT0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20746732"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:49:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 03:49:54 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 03:49:54 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.69) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 03:49:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X0KcGYXcwYZNnc1N5uzjSAfN2A6lgdZUMfvwudj991MBJyvRuPn6ZLcEKVnpM+tl6aSYM/Q0rfTIUSnJHsgOCAw1Z/GgZCglLBHMD1ewRmHy0Yp+a/qmCKbeadPfQnmseQM95dDlNhmBrhBYWrNbBCFc84Dw3TzAkomGZyoiaLesrwhdaTaKjyBBUnYq9JGNl0t9cuqYH4yvSjttVAiDjBin0SyZoNakXqupFlMXBbPwGq29qg/RdSg7LTsTFic8Gccy0RK7AqWGlfuz9eEI2F23pqM0ensKzcTUf2I9uQbyG9BZOx58Qrs2nNxfsBTA1tMPT4Jt+45A19LwAgRR6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ftctcvU3yN09Lckn/yT9SrlqpwtDvYlR0vutB+RlKMI=;
 b=hi5siRVJsy/62G025Zd/CGlZblxPH4z/uYokFZwIoH7S0s46IPB2crLs2GCjm04gjpHGrODCyr4DuhcPhcYOMtzBrZXhCvixGyoMOGrlyawwqq8HlxulELAePjQW3phVRPwXf9riIZsZipXKfl1NRQ0eAFl7JfRYo3n7xaMyTNe3MZ+3GZoOp+a+bev8CDAR82ZqPqSFp9t7kC5H9VFPyVp+SpTB7Jusju4JnxgfQiXF/0oM6TddfhYq/fjYoRmeKJgQHaY5Vti5XaosL94tXy8lmEZJ90WCdbuBK0XRtVAFy8vweCh2Tgze7DjpX4q3IbP6hH/cLm4t4bjVPjDUsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by DSVPR11MB9935.namprd11.prod.outlook.com (2603:10b6:8:3e1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 11:49:46 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 11:49:45 +0000
Date: Tue, 29 Dec 2026 13:49:37 +0200
From: Imre Deak <imre.deak@intel.com>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Nautiyal, 
 Ankit K" <ankit.k.nautiyal@intel.com>, "Shankar, Uma"
 <uma.shankar@intel.com>, "Borah, Chaitanya Kumar"
 <chaitanya.kumar.borah@intel.com>
Subject: Re: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only if
 the sink is gone
Message-ID: <azOeUVKPgvOmKih7@ideak-desk.lan>
References: <20261223054718.1890970-1-suraj.kandpal@intel.com>
 <ayuhiDJUbN_yplKC@ideak-desk.lan>
 <DS4PPFE901A304F11B1759E36DC5E778853E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DS4PPFE901A304F11B1759E36DC5E778853E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV3PEPF0003BF2B.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::637) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|DSVPR11MB9935:EE_
X-MS-Office365-Filtering-Correlation-Id: 35e619fd-aec4-4079-d07b-08df65a1d554
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: T0Fmw7rtOz8tmmAv6T2dH4G7pbZcn8ugP8gotcmuqTP0ZJdD6GmbGoCAyXPnjDkmCEMz667xC2PBBzjq4EOyRHMNCPvY+nYtzjlM9Bf6lGTqc0WFwJiqskyyy+An7Mmj9QFqtlRafd6I9O7h4BcqJHKVZeu0PKP46THSfHwuYiZqOoSwisqJzxN15HCO1U6HYMlqrHq7n47Lq9HD4v5/FJeSyakjSiD5NnmaolA5MvikTUnkpTMOqKeH7FwxMUTS/usd8voN8hJFDMzsw6DoPEOJDBNmPwQfrF7DigNJIlXFSzYGuaZbbtdjgKp/pwSNjcdkSB9PKl+R9XQGR/u1E1s8qzvqPiUA4fMeWEO4b5n+NOUWFDXDnxH+qujm1dN612dPvv1VrHc7hF45Buwp1c888BDIoIjQwgQZSo76jQuUt0GV3b2h++UjMMCcPfG6YI/T/B/N39GdHNm8Ig7EZTr+z5EVxkVEbFByS/q1wNvzfGTccMnC7u0TIZEKGIbJa5HWKBoyzK0RO3EJoLCftj1ctdLinWNIeTtSufII/Id1icDWKGDbMxzcnldbaW8mX/MiSWNUyG9VSzA/TZqgMiDSH6o5WaJZ63G8VyoJHPi1IsAdZAGu/C06QPCTuMqQTt2WI8FMQUkugfHIRYWX2A2V0KnZiuYexb+Nhyqp2UU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?36NpYPP4km9tKoegd0b4p0K7zJzEGy068nCdzXnjXQojjblU1JAHRMAVSLTA?=
 =?us-ascii?Q?aGq+qihe/yEtzWznXGuOHT8HNU5R381q1/fQinDJ0tk6yHHbejApe5B1f5rB?=
 =?us-ascii?Q?XZDSyyqMF7Ye6lHEYBBkyLXQC/8NFKa6LQR5uCsKzAX86HIVK5Mumog/mZY7?=
 =?us-ascii?Q?LKOOCrVnJDr3BcCFURCNq9CJOaOhQwue3GwG019377Egricamq1BGvzQFMKq?=
 =?us-ascii?Q?Y1jsJmSY/ZXCu4NWrRInGNJ74l/ScSaBtv9SJirulNvI7GyLe/c/jqYYjzCz?=
 =?us-ascii?Q?jrb00ECvr2smvNmwQydrxzA6QN3h1sTNzclqVyDKJeXS/O11vvGdsmAqelpv?=
 =?us-ascii?Q?yWtlT8C4W6RV5TIbxlBBjPKUxjbWgPs0p6/rnPvi1vgTopD42OWWEqi+67ID?=
 =?us-ascii?Q?QFOC6AZ1g7rSsn+9dQRf24DEw2n6CBmQNwC4kUU1Q6h43Y/yOWqtW1YcfuZB?=
 =?us-ascii?Q?rXsdEBFrm/KKYn94RWMWjiUgtxWOJoIkw1oYkfcvfX/yJ5ys5O37FyaHo4vk?=
 =?us-ascii?Q?N6kT5eUSaPEEvdeRs2i81RYYLTMP5QzWhcO42joM+9Fils8aqOW6vsbMNXw+?=
 =?us-ascii?Q?fwPs9xRh4zsJqyC1/yN0lnlw1CRs7g7sZE/89vKvhev9By0FwfU4MBElTfXM?=
 =?us-ascii?Q?TpK1CZL18DonFJ8CZIuAh7DIelbTrKwGUIZ0HmT4Y7d7Y7NIL+oB9wwWAkwm?=
 =?us-ascii?Q?h9bevHRp+Cm6n+jwZflssYxklqmKGvcpFEwCD281DrHjAozQKGvTQXWsZByH?=
 =?us-ascii?Q?PnzN8CJ4MdK0E49UUv5sMJArBifQfAcTlkSKb+DBaCAU1aDY0mwtRey9ULA4?=
 =?us-ascii?Q?ijYKi5GhjscMX6kciF57+/dcSexIU12b9M2YOqljnxJmAO6HgE9kHjgzXk1F?=
 =?us-ascii?Q?yvErBqRe8XPtWzqy+GOcNRB2REB2T3f5nb3npT7rCwZYF0tOPAORLm4owast?=
 =?us-ascii?Q?3L/M44ZIt+j8VN41JsZN+aBFGLn/fS3pv0JkkIJ2vfzNzfW4eUDexDGaEGxV?=
 =?us-ascii?Q?EVcyrAL6RRHA0FtgJEwtUVEY/RBL4ieD6xL4wKtH5hQ6S8RlhRyTIoayzGQ5?=
 =?us-ascii?Q?uoxTUiJgL15l13SLtHGObKddvUhIqz0FMIbHRf104wk3Yx+8nD31TW2k2oig?=
 =?us-ascii?Q?vpC0lAaoXhobB5YXy+4DfuxAd6K10fPXrV3hnJZedFHDzdgGJer2yznDAWT7?=
 =?us-ascii?Q?l7aNw7iz7Va4Oj1SCmfuenKTc3uVXHmpJ5lJmDO/mAP76f8uV+LH7l5zYFF+?=
 =?us-ascii?Q?wddk8WGP/IZtDKofc92Yjkf6UJyDpfvYHWdn/DQLzD6vhG7kKBdFnhv49rzE?=
 =?us-ascii?Q?6WefmP+Po3RIkQia8CG8FCw8GkmVxFnYfM2ZyaAqXSJZzSCIgXhswio03GgJ?=
 =?us-ascii?Q?mUX2cIpiAIlK3pIUbNdBP4NNdtkox7wUQT9ccw3X5wl8B6qlEvJHq+1RFejD?=
 =?us-ascii?Q?QrFCSQ425qPfeorYq9Q9df6CF1zvHrJsfHZzZ9869UPibC2yfPJI8xmwdfnr?=
 =?us-ascii?Q?got51RAgAiAxBfO7bTp6PvEGJsHHwQNhep1gYBw6Ml1PKurXoz5CeilOLEAD?=
 =?us-ascii?Q?81N3dMII7j/5J0QvRHaOyf31VogTqFdNYA05J3D1P1sU3JaHfD+mVNZ4bJYM?=
 =?us-ascii?Q?2BfcPdZuUsila0gxHUkWqfB8iz77y2K55SrsmNI5/wNLJl101LDRrtMoS2c0?=
 =?us-ascii?Q?tN/jJ/AyCRUfuatSfGCb950pZ8GYao/AQTRK1Lr+8UNoC+FFgo3zWjHZHeTR?=
 =?us-ascii?Q?0p2QJsjb+Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: jM6/m1GTxD0eeO7RS/1HGnvnX2gUW9p6Qe4Akp/eK9c9A/3xPU7mqhTyc27Fj/jCIMtB3e+yG2/v1tyOz5LCt0HW6JUoQ3Pq/sie+WF7XSVupKINyAUkntDrdVq2nbOPAZt+rWGIuL/1MJgdS6HDeqVKeHwBJqQD2fd5CaDFAN/uYVW0XZQX6dLDoJrbtGJcXyEotCZgs7RX0IB88lpgD81U6OEH1PKDSgi81zgyTNT649GVTVYtvtuuUwkQ5/T07DB3ozF4Stv/oYgcA4AMN62VtqgcPc4/jCB8xHstCk5Uqgx0IrhBUPSp4OzdVtJuiCTUmVitPPnFOV6wQ+z7pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 35e619fd-aec4-4079-d07b-08df65a1d554
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 11:49:45.7262 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: riV304BU+goW61mEV70vn/2vnUyCgl76et91ysj/3q3IPCB4yOZDyk3IjoRtcICxZY8pg08eSgmShbI9EiYlTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9935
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
Reply-To: imre.deak@intel.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 04:48:52AM +0200, Kandpal, Suraj wrote:
> 
> 
> > -----Original Message-----
> > From: Deak, Imre <imre.deak@intel.com>
> > Sent: 23 December 2026 15:55
> > To: Kandpal, Suraj <suraj.kandpal@intel.com>
> > Cc: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org; Nautiyal,
> > Ankit K <ankit.k.nautiyal@intel.com>; Shankar, Uma
> > <uma.shankar@intel.com>; Borah, Chaitanya Kumar
> > <chaitanya.kumar.borah@intel.com>
> > Subject: Re: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only if
> > the sink is gone
> > 
> > On Wed, Dec 23, 2026 at 11:17:19AM +0530, Suraj Kandpal wrote:
> > > Since commit c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled
> > > in DP-alt mode after the sink disconnects"), disabling a TypeC port
> > > disconnects its PHY synchronously. This is so that a port left active
> > > in DP-alt mode with its sink disconnected doesn't keep blocking the
> > > HPD status update of other such ports. However it also happens when
> > > the sink is still connected, including a modeset that enables the port
> > > again right away. The PHY then gets disconnected and reconnected
> > > within a few milliseconds, instead of staying connected as intended by
> > > the delayed disconnect added in commit 3e0abc7661c8 ("drm/i915/tc: Fix
> > > TypeC PHY connect/disconnect logic on ADL-P").
> > >
> > > A port whose sink is still connected doesn't block the HPD status of
> > > other ports. So only disconnect the PHY synchronously if the sink is
> > > gone, i.e. if the port's TypeC mode needs to be reset, and otherwise
> > > leave it to the delayed disconnect, which a modeset enabling the port
> > > again cancels. This is how the PHY was disconnected before the above
> > > commit; the DPLL is still disabled before the PHY gets disconnected,
> > > as required since commit b108bdd0e22a ("drm/i915: Disable DPLLs before
> > > disconnecting the TC PHY").
> > >
> > > If the HPD status of the port itself is stuck in the connected state
> > > because of another such port, its PHY now gets disconnected after one
> > > second instead of right away, still well within the firmware timeout
> > > the above commit guards against.
> > >
> > > Fixes: c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled in
> > > DP-alt mode after the sink disconnects")
> > 
> > I don't see any problem of reconnecting the PHY across modesets. What
> > exactly is this change fixing?
> 
> I added this while debugging a 4K DP monitor behind an LTTPR on a
> DP-alt port on NVL, which ended up at 640x480 after boot. When fbdev's
> first commit modesets the port, the PHY got disconnected and
> reconnected within a few ms between the disable and the enable.  The
> sink then didn't answer AUX for about 1.3 s and NACKed the EDID reads,
> so the connector only got the fallback modes. When the initial commit
> did the same with ~750 ms between the disable and the enable, there
> were no AUX timeouts, so the quick PHY reconnect looked like the
> cause.
> It wasn't though.
>
> So I see your point I will drop the fixes tag from this commit.
>
> As for the commit I feel like not resetting a TC port for which the
> sink is still connected makes sense.

I'd rather not special case this. Disconnecting the PHY after a
disabling modeset and connecting it before an enabling modeset is
exactly what bspec requires; so the change in this patchs seems like an
ad-hoc short-cut for this particular HW resource.

> Regards,
> Suraj Kandpal
> 
> > 
> > > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> > > ---
> > >  drivers/gpu/drm/i915/display/intel_tc.c | 10 +++++++++-
> > >  1 file changed, 9 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/drivers/gpu/drm/i915/display/intel_tc.c
> > > b/drivers/gpu/drm/i915/display/intel_tc.c
> > > index 63191cae6fff..ddedd961a05d 100644
> > > --- a/drivers/gpu/drm/i915/display/intel_tc.c
> > > +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> > > @@ -2024,9 +2024,11 @@ void intel_tc_port_get_link(struct
> > > intel_digital_port *dig_port,  void intel_tc_port_put_link(struct
> > > intel_digital_port *dig_port)  {
> > >  	struct intel_tc_port *tc = to_tc_port(dig_port);
> > > +	bool sink_gone;
> > >
> > >  	intel_tc_port_lock(dig_port);
> > >  	__intel_tc_port_put_link(tc);
> > > +	sink_gone = !tc->link_refcount && intel_tc_port_needs_reset(tc);
> > >  	intel_tc_port_unlock(dig_port);
> > >
> > >  	/*
> > > @@ -2034,8 +2036,14 @@ void intel_tc_port_put_link(struct
> > intel_digital_port *dig_port)
> > >  	 * that are active in DP-alt mode with their sink disconnected, until
> > >  	 * this port is disabled and its PHY gets disconnected. Make sure this
> > >  	 * happens in a timely manner by disconnecting the PHY
> > synchronously.
> > > +	 *
> > > +	 * A port whose sink is still connected doesn't block anything, so
> > > +	 * leave its PHY to the delayed disconnect. A modeset enabling the
> > port
> > > +	 * again right away then keeps the PHY connected, instead of resetting
> > > +	 * the TypeC mode, which some sinks take a long time to recover from.
> > >  	 */
> > > -	intel_tc_port_flush_work(dig_port);
> > > +	if (sink_gone)
> > > +		intel_tc_port_flush_work(dig_port);
> > >  }
> > >
> > >  int intel_tc_port_init(struct intel_digital_port *dig_port, bool
> > > is_legacy)
> > > --
> > > 2.34.1
> > >
