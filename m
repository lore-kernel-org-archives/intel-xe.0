Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684E9606A322
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 21:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6OYN8BY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F6BF10FD35;
	Tue,  1 Dec 2026 21:11:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 354ED10FD98
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 21:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796159466; x=1827695466;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=wMt5s1VEDSlCBCL1TbG5YRZTp3ECp+ndxkRtPThdXP4=;
 b=m6OYN8BYwdY78Uk/53QhxEHLMkNP7kNFfiQ1dpMPwiZQkoQ1J4/7H6En
 Ygbh3nsHAetTHS14HLWNvZreLB2gD10egVe3fccQugyQOJUMh8eO+Yl8w
 rLIG1lUUYgWkPfKqvmn6DaRnaDZH8aRdrQl09RRTMkIog25JkCw2NjR/1
 smDw2MvA26cYg9UO2BRiXgWVWsUh3/E/RYvpg4F9rZ3+HNDj2Rdg/KZka
 2tcOeWrphmHIsmklo/WdSI2wQYK+1zw8hLDBOdqz9FbzQaZCNn5iCrh+7
 wII+rBcIHagEUjSVA+9T8HxP0HLARa3GdrgbHeQqbtvOIKjSEsunZMLz3 g==;
X-CSE-ConnectionGUID: 6+64iz5QSL6hXOQVrLt9vQ==
X-CSE-MsgGUID: 35bU5KWrQBqtA/ACQgriaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5061919"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5061919"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:11:06 -0800
X-CSE-ConnectionGUID: oSDJ/kOxSNef6z65Gswv9A==
X-CSE-MsgGUID: KeT7C6LrSFS6IGUBaTqWUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13587975"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:11:06 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:11:05 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 13:11:05 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:11:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uiVkzwXXLSZK/aWdnpZjW5nISsD9z6NhBbhlVDpnA2sknS8mTlqeZBKTXMgGuSfHYmP/eWIsPDUxvs+zIe9UUIu+lH9lCp7JfOSnCqWaO0Nev36lwmZbTFR0aMMXg6mDa1hiWtNIZ1oHDN7zvDg38P7NCZLxUFhN1Hw47qgtAot1AfFFbPT1OQQOtcvd2vVtWTonGSFR3Tw79io7PAK5fS34FMWSPa3xOr6kHqj2uctqaKCV6wfY/g2Emna7Pq4CxkStfLeH+G6h7JN5ncP4qUkp+2jGDRHjyUKN79ycVVY0PAs6MpV6ykEGeQZ4eVni9NIXpYivDzf3Qf+iOCnGiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wMt5s1VEDSlCBCL1TbG5YRZTp3ECp+ndxkRtPThdXP4=;
 b=zRjtq23uv4arp/iz8Ejqw3CYga5IdDwTzHiLLYwQfXI6TAuFfJosLZEaOP8Ly2p5jEeN22S3WVjQ+TU/jjTvoe8E1A8sHsPtUcBdPgKoHHr54bgSuW+Js/VuZD5nxuy3k+dJCr965SfSP7+vJsb4E+ZQoUFbXw2W4H5HyE/kf3yv+0hMrEbjgYw9fxJHaCpEwMIinGvYSllQcY+vjDNG/Q4sIdMkFCa9GtY+Z14u62Pi/lWRnNCbpkgK2f0WmSnSVX9+sz/GJ63ls91JPWDINd/yrmya0ajwV/b6jhCUJE6R4XSDBqik+JTQELDbaVzlbVjUHNcX4rTbdoXADoYe4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA0PR11MB7911.namprd11.prod.outlook.com (2603:10b6:208:40e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 21:11:02 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:11:02 +0000
Date: Tue, 1 Dec 2026 16:10:58 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Badal Nilawar <badal.nilawar@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <mallesh.koujalagi@intel.com>, <aravind.iddamsetty@intel.com>,
 <heikki.krogerus@linux.intel.com>, <himal.prasad.ghimiray@intel.com>
Subject: Re: [PATCH v2 4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
Message-ID: <aw834lch5EssVuyq@intel.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-11-badal.nilawar@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201091109.1343470-11-badal.nilawar@intel.com>
X-ClientProxiedBy: BY1P220CA0041.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA0PR11MB7911:EE_
X-MS-Office365-Filtering-Correlation-Id: 2043d798-e241-476b-a852-08df4fef9a7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022113327099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: glUlegZK6k11drN0O3ukWvmzo7Ms8ZilqhDyVtDOdK8uU/rg8QmY/MKmPHlEk7Vp+SnqJAGOjXWMN0TykUcFecYn34PgXkEoTSHDry24p7lrVgQC6rVN2e7FOon6byW3eiYmakAT98V5Lz2Z2HNVS+LDUBjae0vCUcqCpg6758bVnktif3NHB7paaaHvV6QxK48Zuex2sd0Pn+UNShbyUc0RMgJEKyj5f2om0ud8ThYxo5nN1HKS1ZlwyKelFhIQx6BxkUWiybKUDm9c8V4xKiJ/RFuSwvZ4T3MjkFIrSs6fM3A51Yf/NiXInTDtiSLrqec8XBTeSWGMVUJePJrSjhsv4B3w+AqDE3Fx4ZeKYhQaN8Dea0kMUrc7ppTtyp8GqTAgAwN4buuBEc2djlQx2gzsak4sfz8oWg5Gv471ttnJd9q+cw29+ABB/tGKW/AlAUKXVXbFTm1pJ6Mgsk/MCdJvBCptDlrqO10yxW3Wtuu8R2wf/pYdafJMRfzWBcpSoovODj7VEJlHLoLaOamBnBiEliSRhIVAgSP+j5zmBjGDUjr9QTUijC1z0IqG2BHCLOgYzy6Dr8vTuLsOCzP8KKpbQZZpvi1og+pDDoabWXqI6P/Fxu5f87v69a7nRdO6SGJAgZrhWYSiHlwWiK9SeyovfZjaNi7uM8mQYJi5pTA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CzRd8sHjhIKajEentx++n92mmT1KwyceprTm6Z0ArrnR5J9G1Nb4byyDMoSl?=
 =?us-ascii?Q?v0EQ44Lf2Gf1iIQJZIBrNG7R06JtRX9fn7KAhjN1O7BixQzYCYcVTqXNz6uC?=
 =?us-ascii?Q?323pzYOISlK7SmvXWN1RxPNPxhLktbh5xgYM+lGuJ0pWoiZvNvr8I4L3sTSl?=
 =?us-ascii?Q?5B8l9H0frAk4WLKlUtv9bzjih2gShg+WptnOl1Vv8BNsQ+Hus6KfLTMH2C8P?=
 =?us-ascii?Q?RnRwzU+S+m5V8RERvZxU/PPKNbCgN6YgSJ9f4ySxS6t/V0E2uoWy+5qD0E+g?=
 =?us-ascii?Q?s5c6LcpDyWyNcMJ93mn+uJqaLetA3T71/NlhK40q2c+Fuq0+/ZxsS+4WDlVy?=
 =?us-ascii?Q?JaJlh9KZU8s+Q3uTXCN8/uSGgwPEfgFDs/SxDSw+T2yZ2osH0PRmexXwpex8?=
 =?us-ascii?Q?couDkMb3l43a7MFc67Q5ZmxNtSEkt/ZfmOn3gzjJdUDAZa4+RV8TU453M87h?=
 =?us-ascii?Q?GqGmcgEU2BNTxcIBsgo7AXk8oUIYbbHqaxT4gLR7PnC8ElLviY3EIwJUin/D?=
 =?us-ascii?Q?i1cjyQZGpe0EivfBzPcZCjJk2tfmrIp11wZ1TfSveC2Z0/Hi7euzZfCdTTEs?=
 =?us-ascii?Q?6sc1/+gslMNPNDUZCThVLdZHPwLKVrrX7TgNdy0XIuj+VnwPYNKmce4b4+aP?=
 =?us-ascii?Q?yaB4mv+n+8FTyTpknewFkMAm2Am3oqHTorxUB4rOkjSeot8nPPp1DsWmgqWK?=
 =?us-ascii?Q?amhk86AEiy5YsbORw5PsnifOl3p9EYsRqregffxxN9hJM4EO/p2gWeoEE0Os?=
 =?us-ascii?Q?qhaI9/KOVV85XnpiWwvhgFKaJy16qfedgd2T6Fz73SJLhR3+Wp7uJBYlCpDg?=
 =?us-ascii?Q?7rhMyCYS3yMbexRrOfpdn4zSiu100/eB9g6oqxX7hD88ZWtsGRTLtNhfk+LH?=
 =?us-ascii?Q?00GX7WqBRhxxW336M4gBLIjYL2kMShRP+0bzbPvHAALaU1fc/m4RrN5KWdrq?=
 =?us-ascii?Q?clfv7nxQH/DL1lTi0fP0wrNk0mcBSha93UTeQo/TBl8XPBeRbA6ByTLuruXm?=
 =?us-ascii?Q?j4LtE3cjxVRedOwteRG3Y7WeCFSC+mSbm96TLUMCDudjX1ZJ4+07i3c5tv22?=
 =?us-ascii?Q?kAU2aYBuKIv4N2GXVg5sal6XWm5d1Z1h1ZCsTEdK/sWEuxcu38P36OR3HGeo?=
 =?us-ascii?Q?cxgadN9oEjqwtJ77YhP9NnqAhsHnK4Wygx30ZrdPrAXO0mKEuF9n8xIhyb7r?=
 =?us-ascii?Q?xDCjsVe4bsT6q3N3PFlew3phmqwndSaGzEPFyTFol43HF5+V+dtuOg0yKljI?=
 =?us-ascii?Q?1eZN7l7qiiNoSIBfAj6u9jkddXF85VEQdWSsdCW0bcLjxAKJIn6dv/+OG72b?=
 =?us-ascii?Q?+EJStjP30B4Ory1xIxLR8oPZW3HxAS3FwF/SEKHhgwShtw+SvhdBYqBvMm9W?=
 =?us-ascii?Q?HomDtAc5agWKAw+Drx+pRh4aZ1XXoE3rTrL2V7szLnjVCyKuvoreJaUvUuON?=
 =?us-ascii?Q?w/WP0M2UAWZ76rgjk1lQ0zI/uqZD7r+jvtI50GPf69jKwgVD9wI9ejca72Uy?=
 =?us-ascii?Q?gi9aGZO84EOA5TFQ2H5OXAj9ezzsrIgL4axi4kPIcdqmoiWXVkI7P5GK14EC?=
 =?us-ascii?Q?g7LyHMvoKpeHkBuLgsrIm2GKLbI2pqp6gIiJFvDDi78ZxISBPhZCSyRWE4+5?=
 =?us-ascii?Q?vpFx01+FqkqwCU1ba6Veniwse3I6Q6WadzR/dZQPO2OcpfKyYYmkEARYNNKl?=
 =?us-ascii?Q?j/nZBHo57Z5rBn0w4jNKvhvp8QnaHyCvmVeRzzGwoRUrD4ITwKIS+noMe688?=
 =?us-ascii?Q?9XtaqjMcRA=3D=3D?=
X-Exchange-RoutingPolicyChecked: NmIUMjMnfrwrxyEUKiLW031gXkJf+cldN+JsfTiUFuIc3MDIImnA4PF7FVYJpK2try9YWNTwvXPI3dhZ9PMDPsiFyS6s0symOPSkfNWbOCZ1OV5DilfJRckVT3ri69eyQDZSv53Jw8MVOXtuppkQ2ow5a+FWoCcXmaR7RP35LOm/h/9r2vjoCBNbOggGxc6zJTQdwwlp3Z2sUzZnI3nOAUmpBboZ2G5L0jmZBu389u3iLL4zVy6UnatuMqolMk3nmK/kpzKF74mijZsMENSMdcpztKOmbmeU4h2UefStfhY90XPH1eMXPn2ehZ4Doy8ew/10DPoTum4H7MupZXS2tw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2043d798-e241-476b-a852-08df4fef9a7c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:11:01.9266 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rgh1wFlP9BQT5mRpJniMTcRTl8MOTKpWvnILgl9CxkHDdGrNgQb9S49HmR1mrJ9CQu0XDLuKPDJEOL5wttRr+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7911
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

On Tue, Dec 01, 2026 at 02:41:14PM +0530, Badal Nilawar wrote:
> AMC raises an SMBus alert before a power-removal or power-cycle
> operation. The xe driver uses the alert reason to select a recovery
> method.
> 
> Expose the reason in a read-only sysfs attribute so userspace can
> identify the appropriate recovery action.
> 
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
> v2:
>   - Correct the documented sysfs attribute name (Sashiko)
>   - Ensure the alert reason is visible before publishing the
>     alert-seen state (Sashiko)

Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> ---
>  .../ABI/testing/sysfs-driver-intel-xe-amc     | 24 +++++++
>  drivers/gpu/drm/xe/xe_amc.c                   | 67 ++++++++++++++++++-
>  2 files changed, 89 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> 
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-amc b/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> new file mode 100644
> index 000000000000..385b6519a1ca
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> @@ -0,0 +1,24 @@
> +What:		/sys/bus/pci/drivers/xe/.../amc_alert_reason
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		This file exposes the reason for the most recent Add-In
> +		Management Controller (AMC) alert on supported Intel Xe platforms.
> +
> +		An AMC alert is delivered via an SMBus interrupt. The device may
> +		be wedged; the required recovery method depends on the alert.
> +		The attribute is read-only and available to all users.
> +
> +		Read returns a single line containing one of the following
> +		alert reasons:
> +
> +			"none"
> +				No AMC alert has been received
> +			"unknown"
> +				AMC alert received but with unknown reason
> +			"Firmware Download"
> +			"Thermal Trip"
> +			"OOB Request"
> +			"OOB Reset"
> +			"Catastrophic"
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index 613f5434d7d8..f23abee5eb5c 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -50,6 +50,7 @@ enum xe_amc_alert {
>  };
>  
>  static const char * const amc_alert[] = {
> +	[AMC_ALERT_UNKNOWN]		= "unknown",
>  	[AMC_ALERT_FW_DOWNLOAD]		= "Firmware Download",
>  	[AMC_ALERT_THERMAL_TRIP]	= "Thermal Trip",
>  	[AMC_ALERT_OOB_REQUEST]		= "OOB Request",
> @@ -60,6 +61,8 @@ static const char * const amc_alert[] = {
>  struct xe_amc {
>  	struct xe_i2c *i2c;
>  	struct work_struct work;
> +	enum xe_amc_alert alert_reason;
> +	bool alert_seen;
>  };
>  
>  struct amc_header {
> @@ -108,6 +111,51 @@ static const struct amc_request amc_get_alert_reason = {
>  	},
>  };
>  
> +/**
> + * DOC: AMC Alert Reason
> + *
> + * Expose the most recent AMC alert reason through device sysfs.
> + *
> + * See Documentation/ABI/testing/sysfs-driver-intel-xe-amc for the ABI
> + * specification.
> + */
> +
> +static enum xe_amc_alert amc_alert_reason(struct xe_amc *amc)
> +{
> +	return READ_ONCE(amc->alert_reason);
> +}
> +
> +static ssize_t amc_alert_reason_show(struct device *dev,
> +				     struct device_attribute *attr, char *buf)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	struct xe_amc *amc = xe->i2c->amc;
> +	enum xe_amc_alert alert_reason;
> +
> +	/* Pairs with smp_store_release() to make alert_reason visible. */
> +	if (!smp_load_acquire(&amc->alert_seen))
> +		return sysfs_emit(buf, "none\n");
> +
> +	alert_reason = amc_alert_reason(amc);
> +
> +	return sysfs_emit(buf, "%s\n", amc_alert[alert_reason]);
> +}
> +static DEVICE_ATTR_RO(amc_alert_reason);
> +
> +static void amc_remove_alert_sysfs(struct xe_i2c *i2c)
> +{
> +	struct device *dev = i2c->drm_dev;
> +
> +	device_remove_file(dev, &dev_attr_amc_alert_reason);
> +}
> +
> +static int amc_create_alert_sysfs(struct xe_i2c *i2c)
> +{
> +	struct device *dev = i2c->drm_dev;
> +
> +	return device_create_file(dev, &dev_attr_amc_alert_reason);
> +}
> +
>  static void xe_amc_work(struct work_struct *work)
>  {
>  	const struct amc_request *request = &amc_get_alert_reason;
> @@ -162,6 +210,11 @@ static void xe_amc_work(struct work_struct *work)
>  out_reassert_interrupt:
>  	xe_mmio_rmw32(amc->i2c->mmio, I2C_CONFIG_CMD, PCI_COMMAND_INTX_DISABLE, 0);
>  
> +	WRITE_ONCE(amc->alert_reason, alert_reason < ARRAY_SIZE(amc_alert) ?
> +		   alert_reason : AMC_ALERT_UNKNOWN);
> +	/* Publish alert_reason to readers using smp_load_acquire(). */
> +	smp_store_release(&amc->alert_seen, true);
> +
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
>  	case AMC_ALERT_OOB_RESET:
> @@ -175,11 +228,12 @@ static void xe_amc_work(struct work_struct *work)
>  		recovery = DRM_WEDGE_RECOVERY_COLD_RESET;
>  		break;
>  	default:
> -		alert_str = "unknown";
> +		alert_str = amc_alert[AMC_ALERT_UNKNOWN];
>  		break;
>  	}
>  
>  	drm_warn(&xe->drm, "AMC Alert: %s (%u)\n", alert_str, alert_reason);
> +
>  	if (recovery)
>  		xe_wedge_declare(xe, recovery);
>  
> @@ -194,6 +248,7 @@ void xe_amc_handle_alert(struct xe_i2c *i2c)
>  int xe_amc_init(struct xe_i2c *i2c)
>  {
>  	struct xe_amc *amc;
> +	int ret;
>  
>  	amc = kzalloc_obj(*amc);
>  	if (!amc)
> @@ -203,13 +258,21 @@ int xe_amc_init(struct xe_i2c *i2c)
>  	i2c->amc = amc;
>  	amc->i2c = i2c;
>  
> -	return 0;
> +	ret = amc_create_alert_sysfs(i2c);
> +	if (ret) {
> +		kfree(i2c->amc);
> +		i2c->amc = NULL;
> +	}
> +
> +	return ret;
>  }
>  
>  void xe_amc_exit(struct xe_i2c *i2c)
>  {
>  	if (i2c->amc) {
> +		amc_remove_alert_sysfs(i2c);
>  		cancel_work_sync(&i2c->amc->work);
>  		kfree(i2c->amc);
> +		i2c->amc = NULL;
>  	}
>  }
> -- 
> 2.56.0
> 
