Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504F9606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 12:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9CKMEC4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0990810E97F;
	Wed, 16 Dec 2026 12:42:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4803D10E117;
 Wed, 16 Dec 2026 12:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797424930; x=1828960930;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=bzztKNMLEE7Z++voUX6DoS8r2f2NTF4fW29tYdKyUGE=;
 b=P9CKMEC40sRcGYbYzT0yyJUS5WmMR1+NM2K70T8QB701xl67DBbep8lP
 L77tWWL/7qcqueWr3o57xgAw0qt/fDQYdEQawLac0RARPZJHMFN3N+83F
 UTwJg9z4hH/OSLyPnw0jVWY9vgTlEyFZgq3uZG6XnQG5/KGTsPQ7G9/As
 iamPRShxeRJwB0VMgqt+IIjgwTXsRVlVKX+6fQiI7AH9YcO6AtZKVld2c
 MuDJwqVs+6rFvDUE5QSgA9nLOQh1KrBg5I6P3DogEdlL/UdkeUCihHCSc
 cZnoSpuesMgpTwdcMov9YSpeh0QFor+v/Gy9yfB5p1qa4q0jvWRSyMOuz Q==;
X-CSE-ConnectionGUID: AQzyZiZ6S3SqLKX1D3gfvw==
X-CSE-MsgGUID: wFSdTln8S1O8rVlk26yc7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="153484"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="153484"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:42:09 -0800
X-CSE-ConnectionGUID: LPr1rqkfSjSWD5vHmuX9kQ==
X-CSE-MsgGUID: JKcShJnmQkymdRt9TKPy2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17257051"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:42:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:42:08 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:42:08 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.19)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:42:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vp/wkgsKYopEwfBnpy26zcB4YH/IxhuxoJuSamKzm/xwXZjhLBj4/6EISzwks+zqtWs6G5zcZWkAR9skmboi3l2yGJ1s1LLrPNThnTWv+n54LVX+pSunJcwJRTvg+LBiksjnM9Ms+sDfW2mJE9FKuoNlGd2AxdmYB7Bg5VMx86Z1n9QZ7oV5sT+FzZQBTwC0vxpM7Df7J3knfGe0IUS5qy0acJKDiaIRV7ZI6GV4qKANllvINsNdQmckYV7jF8QwgVaoPJKETm0F+4ne9mxeYNwU8GI3u6R1mSLmjvKqTFX6wW48ELpJH3+dZmki4QvHnBheRLczPohTth+75WVKuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1ZxnosBwQXXTfbSsGdwekv1KcZ5Fnx2kh3ieh+89WN0=;
 b=sNBtRLbLIdtLn/7PTXA71QP4UOXUeJs/BvYops4jG+4YtHOxCOJwHsuQU0VvJInGZUSmhqhrF5wWrirX2EKxbQNpbhKTeiNiBb6uhFYVFNcOj8mrtOpCifqmNyAsixaH/3BxMPXXgBdg2qlwKY1hqCh+d8fSSbQ3Uh/EdQW+z572Itcs9wjRHpzfdtmu1pdTZGZcMfLzQ+25Sj3yHXjfYtjVjnuelmRLVEck3f/bipSvapQtqy/5iccQFWkPZh99InbvFKpp+ehdOB1jEXIFh3RUwoCgh4r4GsOz8+JMGNbGkTrRNYPqn7O09yoP55k2I6mxlg/Bac55J5p19b/7yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by CH3PR11MB8563.namprd11.prod.outlook.com (2603:10b6:610:1af::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 12:42:00 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 12:41:59 +0000
Date: Wed, 16 Dec 2026 14:40:57 +0200
From: Imre Deak <imre.deak@intel.com>
To: "Kahola, Mika" <mika.kahola@intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Nikula,
 Jani" <jani.nikula@intel.com>
Subject: Re: [PATCH v2 06/13] drm/i915/ddi_mgr: Add support for dynamic DDI
 allocation
Message-ID: <ayKG2S1kOpqFn9bT@ideak-desk.lan>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-7-imre.deak@intel.com>
 <MW4PR11MB6570AC9A0F92C99DEDBDB114EF5E2@MW4PR11MB6570.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <MW4PR11MB6570AC9A0F92C99DEDBDB114EF5E2@MW4PR11MB6570.namprd11.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV3PEPF0001DD98.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6d6) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|CH3PR11MB8563:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f09b5a1-d6e2-4a44-1708-08df5b71fa24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261026130827099003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261028144727099003|261021133027099003|261022075727099003|261021135927099003|261022105027099003|261021121427099003|261022115727099003|261021123027099003|261026135527099003|261009223027099003|261009221227099003|261021130227099003|6133799003|5023799004|4143699003|11063799006|261026121527099003|261026140227099003|261022113327099003|3023799007;
X-Microsoft-Antispam-Message-Info: +klZS3EmZqtJ0V8O7xdw0T5PKKU+lFNovSUNA+jU5K/3UVh+TVhd55CfhwtpS41UMu8a8DTp5etaQXf/09ziUdmpuhlbbHVl4bPm5wSS26C4+CK9QCoqGS5T5spuMFAQL7EdCPmxg9eXQB8A/7NfgsrA5jLmQqB0NdXgNLS0YFuUPlfWNW/A9R/hbVzQLynVZpuvYKUFxFv3ZHGchhs+3mZ+GUYeQcuA3zjiXU207SANAil6XvlkhXjLOwaHgHAGg8I4UjCslrynRKT+4jxauo8H2g+PRvx+i7xF/YziitUGew6P02zOAzhWQOQah2c1Gt8FuUj/MwLWOuDGrpWUcaUNXPeHLeiLZuUDXsuMmcjOseSu3qGs1ljGrriItFXEKlNlt9I/SNdsyJCazBVbkkR6tNTEo7YeW/rTzMHNUhdvJpbhVn3UD67nQRC+ua8xEBzsUpVGt+ewCJJkHOEHROmJIi1VI6nmZBPibpVSFrvisEXaLBIRnNWo6AgPrWT4P1FphfD23I5RpE6j26sD7WY8FN4SKrDhCOkFjlcndjspasx2mKEK39zjs7tR9whUQxy4EI36qu8IqxiY4+WtfnZ+SJ1VaTMNCsZJHtK930aHlNRMo7H4m5kGed2rriyyiJY347XIFc83ZNJnY/ktwhIi3o7WtMDncOSmjUmuqKU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261026130827099003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261021133027099003)(261022075727099003)(261021135927099003)(261022105027099003)(261021121427099003)(261022115727099003)(261021123027099003)(261026135527099003)(261009223027099003)(261009221227099003)(261021130227099003)(6133799003)(5023799004)(4143699003)(11063799006)(261026121527099003)(261026140227099003)(261022113327099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?KaObHhEiSWsssvDOA+jqcoVcZwaZweGUjcwj4SJGQbnWobLHl3I3p8WYCg?=
 =?iso-8859-1?Q?CmbBMsmIHrxBpCvnzaynC9zUadMmBEmfZMr1p1+OcHcXZIXDtH9sEIvpao?=
 =?iso-8859-1?Q?w+2QnO3A22/TnmgPczC7ONZ0tsYrshPS6Qm9Fz0ZufwYLpXZ16VZFXC6GL?=
 =?iso-8859-1?Q?7tjt/37ea9Fb7HyVoculoWD7CDnvHvofki5wi1Ir8qs8AJLQS6xtTP7sdP?=
 =?iso-8859-1?Q?I6fnU4oG8uyYB9ifJGwo03t3HvB6lnzyKDjwrX+b8I9pcVWg4Dr3+cj7Q1?=
 =?iso-8859-1?Q?uXoXGJvZpxPocUoXslafWNQfKPiUVron7/8XE7rE2Z4RyC/V1Qra8HIOky?=
 =?iso-8859-1?Q?PVUex9uZNiKtxMi68sU2oEhf1XgHgwz+7hWMcqZstPWP9lNcOWFv86gvx/?=
 =?iso-8859-1?Q?0e7yWYLRR17G63tyHO2eQ6HyMTM3nB5lcyGfRVvYDNrZe0kJsNKrVAQ3jx?=
 =?iso-8859-1?Q?h4/KvhhY6gFiFNgnXiiKVRcaCHQ8HUf5+pFlZtqLYnJnReHg4Bp5Q/mdFw?=
 =?iso-8859-1?Q?VXzp8K21mUJlFz70Si+X7a60Vbw7KlbLHXw64UuIf6XD0RTzyKUn4b0SXZ?=
 =?iso-8859-1?Q?+Di9+wldT2BYJdU+qUt8ej/CeN2uSfiV2n+/lAjYtoCJ7lbBHbsHhUqQuy?=
 =?iso-8859-1?Q?ghFl+KpMwdOppl7AFreg6trCS7JiJede4/HlbVmEck3McDDie3ym2U/Mva?=
 =?iso-8859-1?Q?77vZBmCQx/chG8fJqEdtilKlNcKAYKGVYyMkMRLwhjr4hhacnSJo47Ym50?=
 =?iso-8859-1?Q?uySZE9CRjPMh7QTN5ljx47Zc7hyM5PPxTCZdlg5Omc5HrtYn19cUfNSpC7?=
 =?iso-8859-1?Q?yVjjDsBTxJv4dSz5wW5DVpGm8v2kITd6IwuhIR4oSe6mVQas4f+hStTrr4?=
 =?iso-8859-1?Q?SENEl9Ns8+I5P91NRglqeMqyE5k+NQvlL9IQ4QLPZ0eqmpXIssrSqHo9nK?=
 =?iso-8859-1?Q?MH693M99arZlK7x8dyDe7YA4+9E1gHDd7HgrhrjmtJo0FDntbHLM0Qqir3?=
 =?iso-8859-1?Q?2oEt8BAEapQRnZu3+SBMCXN1CwWSJHlwbXENBO+Od/kRBIafZSX+plH8am?=
 =?iso-8859-1?Q?fuXLjwBOXpFUYymvxJqKYFI5MnbpSzHDxE3FqOZatjYkxhrxOIiLVCX4Pu?=
 =?iso-8859-1?Q?C/sexFSCWS9hF94GsUSyFY8vg8Kll/b9oO2/edmUErtAmGYrqyWn/mqGZI?=
 =?iso-8859-1?Q?aiCTIlCdB1UATZPifCZwbyO/t3XUQWZYdf+jI2+ouNKgO8TLT6jceR7xZq?=
 =?iso-8859-1?Q?R6E1UnX+WmHb6tDQ2NVQys9HoqZLv910OJVGiXO2aGEPQftCTYq10oIu9l?=
 =?iso-8859-1?Q?XvPFRnHkC4TDf/vz6kHGNcYJ36WwgM//qku1MxufxDFG2j49W7FiZG2Y/X?=
 =?iso-8859-1?Q?Ur1VUBYXm6yIGPaWzu5wsgBv3H3YoRS0Mpo6TxZMny7hE9WhMf4luA5G4q?=
 =?iso-8859-1?Q?Hux0AAkZftGZKIUM3MCskP45dQl9JsGi4KmCwxiSESEyZrGEvDPLIEYj0i?=
 =?iso-8859-1?Q?t0HJcdu6+KWNrq0q4EaMhD0+F1Nz/lRh85FzPkbu1Wk9lkH0CTrHQl+eAe?=
 =?iso-8859-1?Q?/jt5y9i84bgh/YPBL1Khm8WLiF2bKkZDdBg+yXJX+oi5sXL1azH5BKdPV4?=
 =?iso-8859-1?Q?7UWG7O42puAa7LgdxBOd2dr0OLCvFcApN7QllGSv7/efkDcchfoeyXo0xX?=
 =?iso-8859-1?Q?qW9IsTeykoxuukxRMw/vfbu3k9v3OA3eExiKR+JojyuSVR9AxeVotkJv+e?=
 =?iso-8859-1?Q?jL9gK6qgJ1di5FA9axjkMa5AqbeXFPPAawfflbURzehPJ/tn5U/zTlW6k5?=
 =?iso-8859-1?Q?7hgXcvzFNg=3D=3D?=
X-Exchange-RoutingPolicyChecked: En2BUtNf2DVxLCpj2uNUuKnj9kKiVLD/v9XVqGDnMI2x0bf3G88WN916EKliUxLGt0LqhscH3mL3OfwVKdlhUU07Fyr06BiIVTEjqsdpHwJv+SkZZDd8AZC/wHDYLHhiQ4azyK3oOtdgGWBDqGtxnXdmDACeghbTyQ2z3hfN9E/lPD35x5dgGr9JxamyN2OYpsRvbdINIgXdBJKCWj9dNbVipsShLVl/wMVDEPwvlgUc0jJw8iETDuQthGYz5cqYJknYqy/W7SwnAFvnJGpe7cltZPaiB11RQybD62s/RsGuxjrLTmDvkUEs8tRIY5AI8G7djr+X64dfJzJms0PMbw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f09b5a1-d6e2-4a44-1708-08df5b71fa24
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:41:59.9084 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NmEUMytOz1KheWbGOLwhw/pbcZw/xh8JOzF2PJCSTIEBoeA1e0f4dQzjqBS2N+nO47RbBlnFoPAi/PQONPnykw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8563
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:54:14PM +0200, Kahola, Mika wrote:
> 
> 
> > -----Original Message-----
> > From: Intel-gfx <intel-gfx-bounces@lists.freedesktop.org> On Behalf Of Imre Deak
> > Sent: Monday, 7 December 2026 21.24
> > To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> > Cc: Nikula, Jani <jani.nikula@intel.com>
> > Subject: [PATCH v2 06/13] drm/i915/ddi_mgr: Add support for dynamic DDI allocation
> > 
> > Type-C ports described in VBT need a DDI assignment to drive a legacy or
> > DP-alt PHY, or a TBT DP-in adapter. eDP panels on Type-C PHYs and
> > dedicated external ports have preallocated, fixed DDIs; the latter are
> > not controlled by the Type-C subsystem.
> > 
> > The driver allocates DDIs for dynamic legacy ports; IOM and TBT firmware
> > handle DP-alt and TBT-alt allocations, respectively. IOM_DP_RESOURCE_MNG
> > exposes the shared pool for VBT ports with dynamic-DDI support and
> > eligible alt-mode ports. A free DDI can be assigned to a PHY or DP-in
> > adapter on demand.
> > 
> > Firmware allocates and releases DDIs as alt-mode sinks connect and
> > disconnect, regardless of whether userspace enables them. Connected but
> > unused alt-mode sinks can therefore occupy DDIs needed by a legacy sink
> > the user wants to enable. Driver control over all allocations would let
> > assignments follow the requested display configuration. Alas, the
> > hardware design on current generations does not allow this and instead
> > imposes a complex allocation scheme involving both the OS and firmware.
> > 
> > Add a manager to read VBT and IOM state before GMBUS and output setup,
> > inherit existing legacy DDI assignments from BIOS and allocate free
> > supported DDIs, preferring DDI-to-PHY identity mappings. Each DRM
> > encoder keeps a fixed DDI in encoder->port. The DDI assigned to a legacy
> > PHY determines which encoder handles it, whether inherited from BIOS/GOP
> > for an active or inactive port or newly allocated by the driver.
> > 
> > For now, this enables only static legacy DDI allocation. Legacy DDIs are
> > inherited from BIOS or allocated only during driver loading and system
> > resume, and these assignments remain unchanged during runtime. Runtime
> > reallocation support will be added in a follow-up series.
> > 
> > AUX and DDI/PHY/PLL register accesses use the allocated DDI instance.
> > Legacy HPD and GMBUS DDC pins identify the PHY, while DP-alt/TBT-alt HPD
> > sources identify the DDI. An encoder selected for a legacy PHY must use
> > that PHY's HPD source, DDC pin and VBT capabilities, including link
> > limits, and switch to legacy Type-C mode. Its logical HPD pin stays
> > fixed; the HPD mapping selects the HW source. Other pool encoders remain
> > non-legacy, including those whose DDI is unallocated. PHY-specific VBT
> > data follows the selected PHY through encoder->devdata; AUX channel
> > selection stays tied to the fixed DDI.
> > 
> > DDC adapters for pool encoders must be separate from the ordinary
> > per-pin adapters:
> > a pool encoder's original VBT entry may specify no DDC pin, and its
> > default pin may already be used by a non-pool port. Each pool encoder
> > keeps the same DDC adapter while only the physical pin driven by that
> > adapter changes, so its HDMI connector's userspace DDC symlink remains
> > unchanged. Ordinary adapters retain their fixed physical pins.
> > 
> > If allocation fails after successfully reading and verifying the pool,
> > keep its encoders available for alt-mode sinks and disable legacy
> > operation. Earlier initialization failures retain the original port
> > configuration.
> > 
> > Follow-up patches will add the connector and DDC adapter support,
> > suspend/resume handling and activation of the pool.
> > 
> > v2:
> > - Add a DOC: overview of DDI allocation to the Intel display
> >   documentation (Jani).
> > - Use a common helper to check whether a DDI belongs to the pool.
> > 
> > Cc: Jani Nikula <jani.nikula@intel.com>
> > Signed-off-by: Imre Deak <imre.deak@intel.com>
> > ---
> >  .../gpu/intel-display/dynamic-ddi.rst         |   8 +
> >  Documentation/gpu/intel-display/index.rst     |   1 +
> >  drivers/gpu/drm/i915/Makefile                 |   1 +
> >  drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 860 ++++++++++++++++++
> >  drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |  18 +
> >  .../gpu/drm/i915/display/intel_ddi_mgr_regs.h |  40 +
> >  .../gpu/drm/i915/display/intel_display_core.h |   3 +
> >  drivers/gpu/drm/xe/Makefile                   |   1 +
> >  8 files changed, 932 insertions(+)
> >  create mode 100644 Documentation/gpu/intel-display/dynamic-ddi.rst
> >  create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> >  create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> >  create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h
> > 
> > diff --git a/Documentation/gpu/intel-display/dynamic-ddi.rst b/Documentation/gpu/intel-display/dynamic-ddi.rst
> > new file mode 100644
> > index 0000000000000..ac7d5e4d5c18b
> > --- /dev/null
> > +++ b/Documentation/gpu/intel-display/dynamic-ddi.rst
> > @@ -0,0 +1,8 @@
> > +.. SPDX-License-Identifier: MIT
> > +.. Copyright © 2026 Intel Corporation
> > +
> > +Dynamic DDI Allocation
> > +======================
> > +
> > +.. kernel-doc:: drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > +   :doc: Dynamic DDI allocation
> > diff --git a/Documentation/gpu/intel-display/index.rst b/Documentation/gpu/intel-display/index.rst
> > index e81f49bf20df6..bfbb7845cd266 100644
> > --- a/Documentation/gpu/intel-display/index.rst
> > +++ b/Documentation/gpu/intel-display/index.rst
> > @@ -40,6 +40,7 @@ driver. The display driver isn't an independent driver in that sense.
> >     hotplug
> >     dp-link-training
> >     dp-link-capabilities
> > +   dynamic-ddi
> >     plane
> >     psr
> >     snps-phy
> > diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
> > index ba7eecfffdca1..3357d84ca56aa 100644
> > --- a/drivers/gpu/drm/i915/Makefile
> > +++ b/drivers/gpu/drm/i915/Makefile
> > @@ -349,6 +349,7 @@ i915-y += \
> >  	display/intel_cx0_phy.o \
> >  	display/intel_ddi.o \
> >  	display/intel_ddi_buf_trans.o \
> > +	display/intel_ddi_mgr.o \
> >  	display/intel_dip.o \
> >  	display/intel_display_device.o \
> >  	display/intel_display_trace.o \
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > new file mode 100644
> > index 0000000000000..ed9d27fbadb4d
> > --- /dev/null
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > @@ -0,0 +1,860 @@
> > +// SPDX-License-Identifier: MIT
> > +/* Copyright © 2026 Intel Corporation */
> > +
> > +/**
> > + * DOC: Dynamic DDI allocation
> > + *
> > + * Hardware and firmware
> > + * ---------------------
> > + *
> > + * Type-C ports can share a pool of DDIs. For legacy DP, HDMI, or DP Alt
> > + * Mode, assigning a DDI routes its output to the PHY that drives the
> > + * physical connector. For Thunderbolt, the DDI feeds a DP IN adapter
> > + * that tunnels the DP stream to the sink.
> > + *
> > + * The OS display driver can assign a DDI to a legacy DP or HDMI PHY.
> > + * Firmware assigns and releases DDIs for DP Alt Mode and Thunderbolt as
> > + * sinks connect and disconnect. Ports with a dedicated DDI, including
> > + * eDP panels on Type-C PHYs, keep their fixed assignments.
> > + *
> > + * Connected DP Alt Mode and Thunderbolt sinks can occupy every
> > + * DDI in the pool even if userspace has enabled none of their displays.
> > + * A newly connected monitor then has no DDI to drive it. What the driver
> > + * can detect depends on the connection type:
> > + *
> > + * - DP Alt Mode and Thunderbolt need a DDI for HPD and AUX. The driver
> > + *   receives no hotplug indication and cannot discover the monitor.
> > + * - Legacy DP has PHY-based HPD, so the driver can receive a hotplug
> > + *   indication, but it needs a DDI for AUX transactions such as reading
> > + *   EDID.
> > + * - Legacy HDMI has PHY-based HPD and can use the PHY's DDC pin to read
> > + *   EDID without a DDI, so the monitor can still be discovered.
> > + *
> > + * In all three cases the driver needs an assigned DDI to enable the
> > + * output.
> > + *
> > + * Driver allocation
> > + * -----------------
> > + *
> > + * The manager uses VBT and IOM state to discover the pool, inherits legacy
> > + * assignments from the BIOS, and allocates available DDIs to the remaining
> > + * legacy PHYs. The driver currently assigns legacy DDIs at load and
> > + * restores or re-establishes those assignments on system resume. The
> > + * assignments stay fixed during runtime.
> > + *
> > + * Each encoder keeps a fixed DDI and AUX channel. When a DDI is assigned
> > + * to a legacy PHY, the encoder uses that PHY's HPD source, DDC pin, and
> > + * VBT capabilities. For alt-mode connections the HPD source follows the
> > + * DDI.
> > + *
> > + * Planned runtime allocation will let the driver assign and release legacy
> > + * DDIs while the system is running. Firmware will still control DP Alt
> > + * Mode and Thunderbolt assignments, so connected sinks can still exhaust
> > + * the pool.
> > + */
> > +
> > +#include <linux/iopoll.h>
> > +#include <linux/minmax.h>
> > +#include <linux/seq_buf.h>
> > +#include <linux/string.h>
> > +#include <drm/drm_managed.h>
> > +#include <drm/drm_print.h>
> > +
> > +#include "intel_bios.h"
> > +#include "intel_ddi_mgr.h"
> > +#include "intel_ddi_mgr_regs.h"
> > +#include "intel_de.h"
> > +#include "intel_display.h"
> > +#include "intel_display_core.h"
> > +#include "intel_display_regs.h"
> > +#include "intel_display_rpm.h"
> > +#include "intel_display_types.h"
> > +#include "intel_display_utils.h"
> > +#include "intel_dp.h"
> > +#include "intel_gmbus.h"
> > +#include "intel_hotplug_irq.h"
> > +#include "intel_tc.h"
> > +
> > +#define INTEL_DDI_MGR_NUM_PORTS 4
> > +
> > +enum intel_ddi_route_mode {
> > +	/* DP-alt/TBT-alt, with allocations managed by firmware. */
> > +	INTEL_DDI_ROUTE_ALT,
> > +	/* Legacy DP/HDMI, with allocations managed by the driver. */
> > +	INTEL_DDI_ROUTE_LEGACY,
> > +};
> > +
> > +struct intel_ddi_route {
> > +	/*
> > +	 * Physical legacy PHY, or TC_PORT_NONE in ALT mode.
> > +	 * TODO: Use a PHY enum instead of enum tc_port.
> > +	 */
> > +	enum tc_port phy;
> > +	enum intel_ddi_route_mode mode;
> > +};
> > +
> > +struct intel_ddi_mgr {
> > +	/* Only route entries with a bit set in pool_ddi_mask are used. */
> > +	struct intel_ddi_route route[INTEL_DDI_MGR_NUM_PORTS];
> > +	u8 ddc_pin[INTEL_DDI_MGR_NUM_PORTS];
> > +	u8 pool_ddi_mask;
> > +	u8 legacy_phy_mask;
> > +	u16 ddc_pins;
> > +	bool has_hdmi;
> > +	bool enabled;
> > +};
> > +
> > +struct intel_ddi_hw_state {
> > +	struct intel_ddi_route route[INTEL_DDI_MGR_NUM_PORTS];
> > +	u32 inherited_resources;
> > +	u32 current_resources;
> > +	u8 pool_ddi_mask;
> > +	u8 busy_ddi_mask;
> > +	u8 assigned_phy_mask;
> > +	u8 allocated_ddi_mask;
> > +};
> > +
> > +static enum port ddi_to_port(int ddi)
> > +{
> > +	return PORT_TC1 + ddi;
> > +}
> > +
> > +static enum tc_port ddi_to_tc(int ddi)
> > +{
> > +	return TC_PORT_1 + ddi;
> > +}
> > +
> > +static enum hpd_pin tc_to_hpd_pin(enum tc_port tc_port)
> > +{
> > +	return HPD_PORT_TC1 + tc_port - TC_PORT_1;
> > +}
> > +
> > +static bool ddi_mask_has_port(u8 mask, enum port port)
> > +{
> > +	return in_range(port, PORT_TC1, INTEL_DDI_MGR_NUM_PORTS) &&
> > +		(mask & BIT(port - PORT_TC1));
> > +}
> > +
> > +static bool intel_ddi_mgr_is_enabled(const struct intel_ddi_mgr *mgr)
> > +{
> > +	return mgr && mgr->enabled;
> > +}
> > +
> > +bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +
> > +	return mgr && ddi_mask_has_port(mgr->pool_ddi_mask, ddi);
> > +}
> > +
> > +bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +
> > +	return mgr && mgr->pool_ddi_mask && mgr->has_hdmi;
> > +}
> > +
> > +static const char *iom_lock_owner(u32 semaphore)
> > +{
> > +	switch (semaphore & IOM_REQUESTOR_ID_MASK) {
> > +	case IOM_REQUESTOR_ID_IOM:
> > +		return "IOM";
> > +	case IOM_REQUESTOR_ID_TBT0:
> > +		return "TBT0";
> > +	case IOM_REQUESTOR_ID_TBT1:
> > +		return "TBT1";
> > +	case IOM_REQUESTOR_ID_DISPLAY_ENGINE:
> > +		return "Display Engine";
> > +	default:
> > +		return "unknown";
> > +	}
> > +}
> > +
> > +static bool iom_trylock(struct intel_display *display, u32 *semaphore)
> > +{
> > +	u32 request = IOM_DP_HW_SEMLOCK | IOM_REQUESTOR_ID_DISPLAY_ENGINE;
> > +	u32 mask = IOM_DP_HW_SEMLOCK | IOM_REQUESTOR_ID_MASK;
> > +
> > +	intel_de_rmw(display, IOM_DP_HW_RESOURCE_SEMAPHORE, mask, request);
> > +	*semaphore = intel_de_read(display, IOM_DP_HW_RESOURCE_SEMAPHORE);
> > +
> > +	return (*semaphore & mask) == request;
> > +}
> > +
> > +static int iom_lock(struct intel_display *display)
> > +{
> > +	u32 semaphore;
> > +	bool acquired;
> > +	int err;
> > +
> > +	assert_display_rpm_held(display);
> > +
> > +	intel_de_rmw(display, IOM_HIP_INDEX, IOM_HIP_INDEX_MASK,
> > +		     IOM_HIP_INDEX_RESOURCE_MGMT);
> > +
> > +	err = poll_timeout_us(acquired = iom_trylock(display, &semaphore),
> > +			      acquired, 10, 100000, false);
> > +	if (!err)
> > +		return 0;
> > +
> > +	drm_warn(display->drm,
> > +		 "DDIMGR: IOM DDI lock timeout: owner %s, register %#x\n",
> > +		 iom_lock_owner(semaphore), semaphore);
> > +
> > +	return err;
> > +}
> > +
> > +static void iom_unlock(struct intel_display *display)
> > +{
> > +	intel_de_rmw(display, IOM_DP_HW_RESOURCE_SEMAPHORE,
> > +		     IOM_DP_HW_SEMLOCK | IOM_REQUESTOR_ID_MASK, IOM_REQUESTOR_ID_DISPLAY_ENGINE);
> > +	intel_de_posting_read(display, IOM_DP_HW_RESOURCE_SEMAPHORE);
> > +}
> > +
> > +static int resource_to_available_ddi_count(struct intel_display *display, u32 semaphore)
> > +{
> > +	u32 gray = REG_FIELD_GET(IOM_DDI_AVAILABLE_MASK, semaphore);
> > +
> > +	switch (gray) {
> > +	case 0x0:
> > +		return 0;
> > +	case 0x1:
> > +		return 1;
> > +	case 0x2:
> > +		return 3;
> > +	case 0x3:
> > +		return 2;
> > +	case 0x6:
> > +		return IOM_DDI_REPORTED_MAX_FREE; /* At least four resources are available. */
> > +	default:
> > +		drm_WARN(display->drm, 1, "DDIMGR: Invalid DDI availability %#x (semaphore %#x)\n",
> > +			 gray, semaphore);
> > +
> > +		return -EINVAL;
> > +	}
> > +}
> > +
> > +static u8 resource_to_pool_ddi_mask(u32 resources)
> > +{
> > +	u8 pool_ddi_mask = 0;
> > +	int ddi;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++)
> > +		if (IOM_DDI_CONSUMER_GET(resources, ddi) != IOM_DDI_CONSUMER_RESERVED)
> > +			pool_ddi_mask |= BIT(ddi);
> > +
> > +	return pool_ddi_mask;
> > +}
> > +
> > +static void verify_ddi_counts(struct intel_display *display, u32 resources)
> > +{
> > +	u32 semaphore;
> > +	int available_ddis, free_ddis = 0;
> > +	int ddi;
> > +
> > +	semaphore = intel_de_read(display, IOM_DP_HW_RESOURCE_SEMAPHORE);
> > +	available_ddis = resource_to_available_ddi_count(display, semaphore);
> > +
> > +	/* The hardware count covers all eight slots, not just our four TC DDIs. */
> > +	for (ddi = 0; ddi < IOM_DDI_NUM_SLOTS; ddi++)
> > +		if (IOM_DDI_CONSUMER_GET(resources, ddi) == IOM_DDI_CONSUMER_FREE)
> > +			free_ddis++;
> > +
> > +	drm_WARN(display->drm, free_ddis > INTEL_DDI_MGR_NUM_PORTS,
> > +		 "DDIMGR: Free DDI count %d exceeds supported count %d\n",
> > +		 free_ddis, INTEL_DDI_MGR_NUM_PORTS);
> > +
> > +	if (available_ddis < 0 || available_ddis == min(free_ddis, IOM_DDI_REPORTED_MAX_FREE))
> > +		return;
> > +
> > +	drm_dbg_kms(display->drm,
> > +		    "DDIMGR: DDI count mismatch: available %d%s, free %d (semaphore %#x, table 0x%08x)\n",
> > +		    available_ddis, available_ddis == IOM_DDI_REPORTED_MAX_FREE ? "+" : "",
> > +		    free_ddis, semaphore, resources);
> > +}
> > +
> > +/* TC PHY consumer (legacy or DP-alt), rather than a TBT DP adapter. */
> > +static bool consumer_is_dpalt_legacy(u32 consumer)
> > +{
> > +	return consumer & IOM_DDI_CONSUMER_DPALT_LEGACY &&
> > +		REG_FIELD_GET(IOM_DDI_CONSUMER_PHY_MASK, consumer) < INTEL_DDI_MGR_NUM_PORTS;
> > +}
> > +
> > +/* Caller must first check consumer_is_dpalt_legacy(). */
> > +static enum tc_port consumer_to_phy(u32 consumer)
> > +{
> > +	return TC_PORT_1 + REG_FIELD_GET(IOM_DDI_CONSUMER_PHY_MASK, consumer);
> > +}
> > +
> > +static void format_ddi_consumer(struct seq_buf *s, const struct intel_ddi_mgr *mgr,
> > +				u32 consumer, const char *origin)
> > +{
> > +	if (consumer == IOM_DDI_CONSUMER_FREE) {
> > +		seq_buf_puts(s, "free");
> > +
> > +		return;
> > +	}
> > +
> > +	if (consumer == IOM_DDI_CONSUMER_RESERVED) {
> > +		seq_buf_puts(s, "reserved");
> > +
> > +		return;
> > +	}
> > +
> > +	if (consumer_is_dpalt_legacy(consumer)) {
> > +		enum tc_port phy = consumer_to_phy(consumer);
> > +		bool legacy = mgr->legacy_phy_mask & BIT(phy);
> > +
> > +		if (!legacy)
> > +			origin = NULL;
> > +
> > +		seq_buf_printf(s, "PHY TC#%d (%s%s%s)", phy - TC_PORT_1 + 1,
> > +			       legacy ? "legacy" : "dp-alt", origin ? ", " : "", origin ?: "");
> > +
> > +		return;
> > +	}
> > +
> > +	if (!(consumer & IOM_DDI_CONSUMER_DPALT_LEGACY) &&
> > +	    REG_FIELD_GET(IOM_DDI_CONSUMER_TBT_DPIN_MASK, consumer)) {
> > +		seq_buf_printf(s, "TBT%u DPIN%u",
> > +			       REG_FIELD_GET(IOM_DDI_CONSUMER_TBT_DOMAIN_MASK, consumer),
> > +			       REG_FIELD_GET(IOM_DDI_CONSUMER_TBT_DPIN_MASK, consumer) - 1);
> > +
> > +		return;
> > +	}
> > +
> > +	seq_buf_printf(s, "unknown(0x%x)", consumer);
> > +}
> > +
> > +static void print_ddi_allocations(struct drm_printer *p, const struct intel_ddi_mgr *mgr,
> > +				  const struct intel_ddi_hw_state *hw_state, int err)
> > +{
> > +	bool printed = false;
> > +	int ddi;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		u32 consumer = IOM_DDI_CONSUMER_GET(hw_state->current_resources, ddi);
> > +		DECLARE_SEQ_BUF(name, 64);
> > +		const char *origin = NULL;
> > +
> > +		if (consumer == IOM_DDI_CONSUMER_FREE || consumer == IOM_DDI_CONSUMER_RESERVED)
> > +			continue;
> > +
> > +		if (consumer == IOM_DDI_CONSUMER_GET(hw_state->inherited_resources, ddi))
> > +			origin = "inherited";
> > +		else if (!err && hw_state->allocated_ddi_mask & BIT(ddi))
> > +			origin = "allocated";
> > +
> > +		format_ddi_consumer(&name, mgr, consumer, origin);
> > +		drm_printf_indent(p, 1, "DDI TC#%d: %s\n", ddi + 1, seq_buf_str(&name));
> > +		printed = true;
> > +	}
> > +
> > +	if (!printed)
> > +		drm_printf_indent(p, 1, "none\n");
> > +}
> > +
> > +static void print_ddi_resources(struct intel_display *display,
> > +				const struct intel_ddi_hw_state *hw_state, int err)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	struct drm_printer p = drm_dbg_printer(display->drm, DRM_UT_KMS, "DDIMGR:");
> > +	unsigned long pool_ddi_mask = resource_to_pool_ddi_mask(hw_state->current_resources) << 1;
> > +	unsigned long unassigned_phy_mask =
> > +		(mgr->legacy_phy_mask & ~hw_state->assigned_phy_mask) << 1;
> > +
> > +	drm_printf(&p, "Resources=0x%08x, Pool DDIs=DDI TC#{%*pbl}\n",
> > +		   hw_state->current_resources, INTEL_DDI_MGR_NUM_PORTS + 1, &pool_ddi_mask);
> > +	if (err)
> > +		drm_printf(&p, "Configuration failed: %d\n", err);
> > +
> > +	/* ALT allocations are only a snapshot of firmware assignments. */
> > +	drm_printf(&p, "Assigned DDIs:\n");
> > +	print_ddi_allocations(&p, mgr, hw_state, err);
> > +
> > +	if (!err && unassigned_phy_mask)
> > +		drm_printf(&p, "Unassigned legacy PHYs=PHY TC#{%*pbl}\n",
> > +			   INTEL_DDI_MGR_NUM_PORTS + 1, &unassigned_phy_mask);
> > +}
> > +
> > +static int verify_ddi_pool(struct intel_display *display, u8 pool_ddi_mask)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	int ddi;
> > +
> > +	if (mgr->pool_ddi_mask && pool_ddi_mask != mgr->pool_ddi_mask) {
> > +		drm_dbg_kms(display->drm, "DDIMGR: DDI pool changed: expected %#x, read %#x\n",
> > +			    mgr->pool_ddi_mask, pool_ddi_mask);
> > +
> > +		return -EINVAL;
> > +	}
> > +
> > +	if (mgr->legacy_phy_mask & ~pool_ddi_mask) {
> > +		drm_err(display->drm,
> > +			"DDIMGR: Legacy PHYs missing from DDI pool: legacy=0x%02x pool=0x%02x\n",
> > +			mgr->legacy_phy_mask, pool_ddi_mask);
> > +
> > +		return -EINVAL;
> > +	}
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		const struct intel_bios_encoder_data *vbt;
> > +		bool alt_mode;
> > +
> > +		if (!(pool_ddi_mask & BIT(ddi)))
> > +			continue;
> > +
> > +		vbt = intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
> > +		if (!vbt) {
> > +			drm_err(display->drm, "DDIMGR: Missing VBT data for pool DDI%d\n", ddi);
> > +
> > +			return -EINVAL;
> > +		}
> > +
> > +		if (intel_bios_encoder_is_dedicated_external(vbt) ||
> > +		    intel_bios_encoder_supports_edp(vbt) ||
> > +		    intel_bios_encoder_supports_dsi(vbt) || intel_bios_encoder_is_lspcon(vbt)) {
> > +			drm_err(display->drm,
> > +				"DDIMGR: Unsupported pool DDI%d: dedicated=%d eDP=%d DSI=%d LSPCON=%d\n",
> > +				ddi, intel_bios_encoder_is_dedicated_external(vbt),
> > +				intel_bios_encoder_supports_edp(vbt),
> > +				intel_bios_encoder_supports_dsi(vbt),
> > +				intel_bios_encoder_is_lspcon(vbt));
> > +
> > +			return -EINVAL;
> > +		}
> > +
> > +		alt_mode = intel_bios_encoder_supports_typec_usb(vbt) ||
> > +			intel_bios_encoder_supports_tbt(vbt);
> > +		if (alt_mode == !!(mgr->legacy_phy_mask & BIT(ddi))) {
> > +			drm_err(display->drm,
> > +				"DDIMGR: Invalid VBT modes for pool DDI%d: alt=%d dyn-legacy=%d\n",
> > +				ddi, alt_mode, !!(mgr->legacy_phy_mask & BIT(ddi)));
> > +
> > +			return -EINVAL;
> > +		}
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static int verify_ddc_pins(struct intel_display *display, u8 pool_ddi_mask)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	enum port port;
> > +	int err = 0;
> > +
> > +	for (port = PORT_A; port < I915_MAX_PORTS; port++) {
> > +		const struct intel_bios_encoder_data *vbt;
> > +		int pin;
> > +
> > +		if (ddi_mask_has_port(pool_ddi_mask, port))
> > +			continue;
> > +
> > +		vbt = intel_bios_encoder_data_lookup(display, port);
> > +		if (!vbt || (!intel_bios_encoder_supports_hdmi(vbt) &&
> > +			     !intel_bios_encoder_supports_dvi(vbt)))
> > +			continue;
> > +
> > +		pin = intel_bios_hdmi_ddc_pin(vbt);
> > +		/* Match intel_hdmi_default_ddc_pin() for non-pool encoders. */
> > +		if (!pin)
> > +			pin = intel_port_to_phy(display, port) + 1;
> > +
> > +		if (pin >= GMBUS_NUM_PINS)
> > +			continue;
> > +
> > +		if (!(mgr->ddc_pins & BIT(pin)))
> > +			continue;
> > +
> > +		drm_err(display->drm, "DDIMGR: DDI pool DDC pin %d also used by port %c\n",
> > +			pin, port_name(port));
> > +
> > +		err = -EINVAL;
> > +	}
> > +
> > +	return err;
> > +}
> > +
> > +/* Record the DDI's mode and legacy PHY in software. */
> > +static void record_ddi_route(struct intel_ddi_route *route, enum tc_port legacy_phy)
> > +{
> > +	route->phy = legacy_phy;
> > +	route->mode = legacy_phy == TC_PORT_NONE ?
> > +		INTEL_DDI_ROUTE_ALT : INTEL_DDI_ROUTE_LEGACY;
> > +}
> > +
> > +static void fallback_to_alt(struct intel_ddi_mgr *mgr)
> > +{
> > +	int ddi;
> > +
> > +	mgr->enabled = false;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		if (!(mgr->pool_ddi_mask & BIT(ddi)))
> > +			continue;
> > +
> > +		record_ddi_route(&mgr->route[ddi], TC_PORT_NONE);
> > +	}
> > +}
> > +
> > +static int readout_ddi_resource(struct intel_display *display, int ddi,
> > +				struct intel_ddi_hw_state *hw_state)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	u32 consumer = IOM_DDI_CONSUMER_GET(hw_state->current_resources, ddi);
> > +	enum tc_port phy;
> > +
> > +	if (ddi < INTEL_DDI_MGR_NUM_PORTS)
> > +		record_ddi_route(&hw_state->route[ddi], TC_PORT_NONE);
> > +
> > +	if (hw_state->pool_ddi_mask & BIT(ddi) &&
> > +	    intel_de_read(display, DDI_BUF_CTL(ddi_to_port(ddi))) & DDI_BUF_CTL_ENABLE)
> > +		hw_state->busy_ddi_mask |= BIT(ddi);
> > +
> > +	if (!consumer_is_dpalt_legacy(consumer))
> > +		return 0;
> > +
> > +	phy = consumer_to_phy(consumer);
> > +
> > +	/* The IOM also assigns PHY consumers for DP-alt ports. */
> > +	if (!(mgr->legacy_phy_mask & BIT(phy)))
> > +		return 0;
> > +
> > +	/* Reject legacy PHY assignments outside the supported DDI range. */
> > +	if (ddi >= INTEL_DDI_MGR_NUM_PORTS) {
> > +		drm_err(display->drm,
> > +			"DDIMGR: Legacy PHY%d assigned to unsupported DDI%d (resources 0x%08x)\n",
> > +			phy, ddi, hw_state->current_resources);
> > +
> > +		return -EOPNOTSUPP;
> > +	}
> > +
> > +	/* Reject duplicate legacy PHY assignments. */
> > +	if (hw_state->assigned_phy_mask & BIT(phy)) {
> > +		drm_err(display->drm,
> > +			"DDIMGR: Duplicate legacy PHY%d assignment at DDI%d (resources 0x%08x)\n",
> > +			phy, ddi, hw_state->current_resources);
> > +
> > +		return -EINVAL;
> > +	}
> > +
> > +	record_ddi_route(&hw_state->route[ddi], phy);
> > +	hw_state->assigned_phy_mask |= BIT(phy);
> > +
> > +	return 0;
> > +}
> > +
> > +static int ddi_mgr_readout_hw_state(struct intel_display *display,
> > +				    struct intel_ddi_hw_state *hw_state)
> > +{
> > +	int ddi, err;
> > +
> > +	hw_state->current_resources = intel_de_read(display, IOM_DP_RESOURCE_MNG);
> > +	hw_state->inherited_resources = hw_state->current_resources;
> > +	hw_state->pool_ddi_mask = resource_to_pool_ddi_mask(hw_state->current_resources);
> > +	hw_state->busy_ddi_mask = 0;
> > +	hw_state->assigned_phy_mask = 0;
> > +	hw_state->allocated_ddi_mask = 0;
> > +
> > +	for (ddi = 0; ddi < IOM_DDI_NUM_SLOTS; ddi++) {
> > +		err = readout_ddi_resource(display, ddi, hw_state);
> > +		if (err)
> > +			return err;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static int ddi_mgr_verify_hw_state(struct intel_display *display,
> > +				   const struct intel_ddi_hw_state *hw_state)
> > +{
> > +	int err;
> > +
> > +	verify_ddi_counts(display, hw_state->current_resources);
> > +
> > +	err = verify_ddi_pool(display, hw_state->pool_ddi_mask);
> > +	if (err)
> > +		return err;
> > +
> > +	return verify_ddc_pins(display, hw_state->pool_ddi_mask);
> > +}
> > +
> > +static void ddi_mgr_store_hw_state(struct intel_ddi_mgr *mgr,
> > +				   const struct intel_ddi_hw_state *hw_state)
> > +{
> > +	memcpy(mgr->route, hw_state->route, sizeof(mgr->route));
> > +	mgr->pool_ddi_mask = hw_state->pool_ddi_mask;
> > +}
> > +
> > +static int find_free_ddi(u8 ddi_mask, u32 resources)
> > +{
> > +	int ddi;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		if (!(ddi_mask & BIT(ddi)))
> > +			continue;
> > +
> > +		if (IOM_DDI_CONSUMER_GET(resources, ddi) != IOM_DDI_CONSUMER_FREE)
> > +			continue;
> > +
> > +		return ddi;
> > +	}
> > +
> > +	return -ENOSPC;
> > +}
> > +
> > +static int legacy_phy_to_ddi(const struct intel_ddi_route *routes, enum tc_port phy)
> > +{
> > +	int ddi;
> > +
> > +	if (!routes)
> > +		return -ENOENT;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		if (routes[ddi].mode != INTEL_DDI_ROUTE_LEGACY)
> > +			continue;
> > +
> > +		if (routes[ddi].phy == phy)
> > +			return ddi;
> > +	}
> > +
> > +	return -ENOENT;
> > +}
> > +
> > +static void allocate_ddi_for_phy(struct intel_ddi_hw_state *hw_state,
> > +				 u8 ddi_mask, enum tc_port phy)
> > +{
> > +	int ddi;
> > +
> > +	ddi = find_free_ddi(ddi_mask, hw_state->current_resources);
> > +	if (ddi < 0)
> > +		return;
> > +
> > +	hw_state->current_resources |= IOM_DDI_CONSUMER(ddi, IOM_DDI_CONSUMER_PHY(phy));
> > +	hw_state->allocated_ddi_mask |= BIT(ddi);
> > +	hw_state->assigned_phy_mask |= BIT(phy);
> > +	record_ddi_route(&hw_state->route[ddi], phy);
> > +}
> > +
> > +enum ddi_alloc_policy {
> > +	ALLOC_PREVIOUS_DDI,
> > +	ALLOC_IDENTITY_DDI,
> > +	ALLOC_ANY_FREE_DDI,
> > +
> > +	ALLOC_POLICY_NUM,
> > +};
> > +
> > +static u8 ddi_mask_for_policy(const struct intel_ddi_hw_state *hw_state,
> > +			      enum ddi_alloc_policy policy,
> > +			      const struct intel_ddi_route *old_routes, enum tc_port phy)
> > +{
> > +	u8 ddi_mask = hw_state->pool_ddi_mask & ~hw_state->busy_ddi_mask;
> > +	int old_ddi;
> > +
> > +	switch (policy) {
> > +	case ALLOC_PREVIOUS_DDI:
> > +		old_ddi = legacy_phy_to_ddi(old_routes, phy);
> > +		if (old_ddi < 0)
> > +			return 0;
> > +
> > +		ddi_mask &= BIT(old_ddi);
> > +
> > +		break;
> > +	case ALLOC_IDENTITY_DDI:
> > +		ddi_mask &= BIT(phy);
> > +
> > +		break;
> > +	case ALLOC_ANY_FREE_DDI:
> > +		break;
> > +	default:
> > +		MISSING_CASE(policy);
> > +
> > +		return 0;
> > +	}
> > +
> > +	return ddi_mask;
> > +}
> > +
> > +static int allocate_legacy_ddis(struct intel_display *display,
> > +				struct intel_ddi_hw_state *hw_state,
> > +				const struct intel_ddi_route *old_routes)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	u32 old_resources = hw_state->current_resources;
> > +	u32 new_resources;
> > +	enum ddi_alloc_policy policy;
> > +	enum tc_port phy;
> > +	u32 readback;
> > +
> > +	/* Prefer previous DDIs, then identity mappings, then any remaining DDI. */
> > +	for (policy = ALLOC_PREVIOUS_DDI; policy < ALLOC_POLICY_NUM; policy++) {
> > +		for (phy = TC_PORT_1; phy < INTEL_DDI_MGR_NUM_PORTS; phy++) {
> > +			u8 ddi_mask;
> > +
> > +			if (!(mgr->legacy_phy_mask & BIT(phy)))
> > +				continue;
> > +
> > +			if (hw_state->assigned_phy_mask & BIT(phy))
> > +				continue;
> > +
> > +			ddi_mask = ddi_mask_for_policy(hw_state, policy, old_routes, phy);
> > +			allocate_ddi_for_phy(hw_state, ddi_mask, phy);
> 
> Should we check the error status here so we don't end up having phy without a route?

There is nothing the driver can do if a legacy PHY remains without a
DDI. That is a possible scenario, in case the firmware allocated all the
DDIs for DP-alt PHYs and TBT DP-in adapters. In that scenario the driver
still doesn't fail the whole DDI allocation sequence, i.e. it still
allocates DDIs to all other legacy PHYs whenever this is possible.

> > +		}
> > +	}
> > +
> > +	new_resources = hw_state->current_resources;
> > +	if (new_resources == old_resources)
> > +		return 0;
> > +
> > +	intel_de_write(display, IOM_DP_RESOURCE_MNG, new_resources);
> > +	readback = intel_de_read(display, IOM_DP_RESOURCE_MNG);
> > +	hw_state->current_resources = readback;
> > +	if (readback != new_resources) {
> > +		drm_err(display->drm, "DDIMGR: DDI write mismatch: requested 0x%08x, read 0x%08x\n",
> > +			new_resources, readback);
> > +
> > +		return -EIO;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static int configure_ddi_resources(struct intel_display *display,
> > +				   const struct intel_ddi_route *old_routes)
> > +{
> > +	struct intel_ddi_hw_state hw_state;
> > +	int err;
> > +
> > +	err = iom_lock(display);
> > +	if (err)
> > +		return err;
> > +
> > +	err = ddi_mgr_readout_hw_state(display, &hw_state);
> > +	if (err)
> > +		goto out;
> > +
> > +	err = ddi_mgr_verify_hw_state(display, &hw_state);
> > +	if (err)
> > +		goto out;
> > +
> > +	err = allocate_legacy_ddis(display, &hw_state, old_routes);
> > +
> > +	ddi_mgr_store_hw_state(display->ddi_mgr, &hw_state);
> > +
> > +out:
> > +	iom_unlock(display);
> > +
> > +	print_ddi_resources(display, &hw_state, err);
> > +
> > +	return err;
> > +}
> > +
> > +/* Update HPD sources before TC initialization or HPD IRQ enable. */
> > +static void update_hpd_sources(struct intel_display *display)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	int ddi;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		const struct intel_ddi_route *route = &mgr->route[ddi];
> > +		enum hpd_pin logical_pin = tc_to_hpd_pin(ddi_to_tc(ddi));
> > +		enum hpd_pin pch_hw_pin = HPD_NONE;
> > +		enum hpd_pin hw_pin = HPD_NONE;
> > +
> > +		if (!(mgr->pool_ddi_mask & BIT(ddi)))
> > +			continue;
> > +
> > +		if (intel_ddi_mgr_is_enabled(mgr) && route->mode == INTEL_DDI_ROUTE_LEGACY)
> > +			pch_hw_pin = tc_to_hpd_pin(route->phy);
> > +		else
> > +			hw_pin = logical_pin;
> > +
> > +		intel_hpd_set_pin_sources(display, logical_pin, hw_pin, pch_hw_pin);
> > +	}
> > +}
> > +
> > +static int init_ddi_resource(struct intel_display *display, int ddi)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	const struct intel_bios_encoder_data *vbt;
> > +	int pin;
> > +
> > +	record_ddi_route(&mgr->route[ddi], TC_PORT_NONE);
> > +
> > +	vbt = intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
> > +	if (!vbt || !intel_bios_encoder_supports_dyn_port_over_tc(vbt))
> > +		return 0;
> > +
> > +	mgr->legacy_phy_mask |= BIT(ddi);
> > +
> > +	if (!intel_bios_encoder_supports_hdmi(vbt) &&
> > +	    !intel_bios_encoder_supports_dvi(vbt))
> > +		return 0;
> > +
> > +	mgr->has_hdmi = true;
> > +	pin = intel_bios_hdmi_ddc_pin(vbt);
> > +	/* TODO: Fix the regular HDMI default selection on NVL+ and reuse it here. */
> > +	if (!pin)
> > +		pin = intel_gmbus_tc_port_to_pin(ddi_to_tc(ddi));
> > +
> > +	if (!intel_gmbus_is_valid_pin(display, pin) || mgr->ddc_pins & BIT(pin)) {
> > +		drm_err(display->drm, "DDIMGR: Invalid/duplicate legacy DDC pin %d\n", pin);
> > +
> > +		return -EINVAL;
> > +	}
> > +
> > +	mgr->ddc_pin[ddi] = pin;
> > +	mgr->ddc_pins |= BIT(pin);
> > +
> > +	return 0;
> > +}
> > +
> > +void intel_ddi_mgr_init(struct intel_display *display)
> > +{
> > +	struct intel_ddi_mgr *mgr;
> > +	int ddi, err;
> > +
> > +	if (DISPLAY_VER(display) < 35)
> > +		return;
> > +
> > +	mgr = drmm_kzalloc(display->drm, sizeof(*mgr), GFP_KERNEL);
> > +	if (!mgr)
> > +		return;
> > +
> > +	display->ddi_mgr = mgr;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		err = init_ddi_resource(display, ddi);
> > +		if (err)
> > +			goto err;
> > +	}
> > +
> > +	if (!mgr->legacy_phy_mask)
> > +		goto out_free;
> > +
> > +	err = configure_ddi_resources(display, NULL);
> > +	if (err)
> > +		goto err;
> > +
> > +	mgr->enabled = true;
> > +	update_hpd_sources(display);
> > +
> > +	return;
> > +
> > +err:
> > +	if (mgr->pool_ddi_mask) {
> > +		fallback_to_alt(mgr);
> > +		drm_err(display->drm,
> > +			"DDIMGR: Cannot initialize DDI pool: %d; using ALT mode\n", err);
> > +		update_hpd_sources(display);
> > +
> > +		return;
> > +	}
> > +
> > +	drm_err(display->drm,
> > +		"DDIMGR: Cannot initialize DDI pool: %d; using default port configuration\n", err);
> > +out_free:
> > +	drmm_kfree(display->drm, mgr);
> > +	display->ddi_mgr = NULL;
> > +}
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > new file mode 100644
> > index 0000000000000..b1793b848c238
> > --- /dev/null
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > @@ -0,0 +1,18 @@
> > +/* SPDX-License-Identifier: MIT */
> > +/* Copyright © 2026 Intel Corporation */
> > +
> > +#ifndef __INTEL_DDI_MGR_H__
> > +#define __INTEL_DDI_MGR_H__
> > +
> > +#include <linux/types.h>
> > +
> > +enum port;
> > +
> > +struct intel_display;
> > +
> > +void intel_ddi_mgr_init(struct intel_display *display);
> > +
> > +bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
> > +bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
> > +
> > +#endif
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h
> > new file mode 100644
> > index 0000000000000..2a65c27a1f099
> > --- /dev/null
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h
> > @@ -0,0 +1,40 @@
> > +/* SPDX-License-Identifier: MIT */
> > +/*
> > + * Copyright © 2026 Intel Corporation
> > + */
> > +
> > +#ifndef __INTEL_DDI_MGR_REGS_H__
> > +#define __INTEL_DDI_MGR_REGS_H__
> > +
> > +#include "intel_display_reg_defs.h"
> > +
> > +#define IOM_HIP_INDEX				_MMIO(0x1010a0)
> > +#define  IOM_HIP_INDEX_MASK			REG_GENMASK(3, 0)
> > +#define  IOM_HIP_INDEX_RESOURCE_MGMT		REG_FIELD_PREP(IOM_HIP_INDEX_MASK, 1)
> > +
> > +#define IOM_DP_HW_RESOURCE_SEMAPHORE		_MMIO(0x168038)
> > +#define  IOM_DDI_AVAILABLE_MASK			REG_GENMASK(30, 28)
> > +#define  IOM_DP_HW_SEMLOCK			REG_BIT(31)
> > +#define  IOM_REQUESTOR_ID_MASK			REG_GENMASK(3, 0)
> > +#define  IOM_REQUESTOR_ID_IOM			REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 0)
> > +#define  IOM_REQUESTOR_ID_TBT0			REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 1)
> > +#define  IOM_REQUESTOR_ID_TBT1			REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 2)
> > +#define  IOM_REQUESTOR_ID_DISPLAY_ENGINE		REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 4)
> > +
> > +#define IOM_DDI_REPORTED_MAX_FREE		4
> > +
> > +#define IOM_DDI_NUM_SLOTS			8
> > +
> > +#define IOM_DP_RESOURCE_MNG			_MMIO(0x16802c)
> > +#define  IOM_DDI_CONSUMER_MASK(ddi)		(0xfu << ((ddi) * 4))
> > +#define  IOM_DDI_CONSUMER(ddi, consumer)		((u32)(consumer) << ((ddi) * 4))
> > +#define  IOM_DDI_CONSUMER_GET(val, ddi)		(((val) >> ((ddi) * 4)) & 0xf)
> > +#define  IOM_DDI_CONSUMER_FREE			0x0
> > +#define  IOM_DDI_CONSUMER_TBT_DOMAIN_MASK	REG_BIT(2)
> > +#define  IOM_DDI_CONSUMER_TBT_DPIN_MASK	REG_GENMASK(1, 0)
> > +#define  IOM_DDI_CONSUMER_DPALT_LEGACY	REG_BIT(3)
> > +#define  IOM_DDI_CONSUMER_PHY_MASK		REG_GENMASK(2, 0)
> > +#define  IOM_DDI_CONSUMER_PHY(phy)		(IOM_DDI_CONSUMER_DPALT_LEGACY | (phy))
> > +#define  IOM_DDI_CONSUMER_RESERVED		0xf
> > +
> > +#endif /* __INTEL_DDI_MGR_REGS_H__ */
> > diff --git a/drivers/gpu/drm/i915/display/intel_display_core.h b/drivers/gpu/drm/i915/display/intel_display_core.h
> > index f654349b18c37..fe7e8baa3c0fb 100644
> > --- a/drivers/gpu/drm/i915/display/intel_display_core.h
> > +++ b/drivers/gpu/drm/i915/display/intel_display_core.h
> > @@ -41,6 +41,7 @@ struct intel_cdclk_vals;
> >  struct intel_color_funcs;
> >  struct intel_crtc;
> >  struct intel_crtc_state;
> > +struct intel_ddi_mgr;
> >  struct intel_display_parent_interface;
> >  struct intel_dmc;
> >  struct intel_dpll_global_funcs;
> > @@ -312,6 +313,8 @@ struct intel_display {
> >  	/* drm device backpointer */
> >  	struct drm_device *drm;
> > 
> > +	struct intel_ddi_mgr *ddi_mgr;
> > +
> >  	/* Platform (and subplatform, if any) identification */
> >  	struct intel_display_platforms platform;
> > 
> > diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> > index acd32476356cc..e3dfb17da8eed 100644
> > --- a/drivers/gpu/drm/xe/Makefile
> > +++ b/drivers/gpu/drm/xe/Makefile
> > @@ -264,6 +264,7 @@ xe-$(CONFIG_DRM_XE_DISPLAY) += \
> >  	i915-display/intel_dbuf_bw.o \
> >  	i915-display/intel_ddi.o \
> >  	i915-display/intel_ddi_buf_trans.o \
> > +	i915-display/intel_ddi_mgr.o \
> >  	i915-display/intel_de.o \
> >  	i915-display/intel_dip.o \
> >  	i915-display/intel_display.o \
> > --
> > 2.49.1
> 
