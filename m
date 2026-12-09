Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9001606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 14:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MFgoNtLF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5728411232C;
	Wed,  9 Dec 2026 14:51:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85F8910EBDF;
 Wed,  9 Dec 2026 14:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796827865; x=1828363865;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=NohGv3SE20p/sFO2JUjfjPacTWOSwrbnm5q5nE17CSE=;
 b=MFgoNtLFy7mlwA87xcC5KPktcfUhi0AYim8mJnZ0w8YV9riTr0iykfys
 CuzYqGJ7CAFrV4DURBoxHkt+mzBM773kkEyMsy4o0IxwnjLDJZ4NZ7tG6
 6Zkf6XpGHeUXHbRRegSR9K5QeTSwSBgAXd8i+rJxpjwpx+K3ea2aISAGr
 tajjw9zYTFbXkN2O7JXOKf9YuMKIz/96FGh47se3phn+nvByP3MjbCXQ3
 JQvpW/Wra6qjK9j8xHfZzVOtB+7XOXvczT+CrGTuIhsCsc8FrtZ1DS0jN
 ALWVHJ/SdIfmDAbINycWLbZrWfd/Fsg2oNwzYAXSc0ebFxWo6aeQQhHO7 g==;
X-CSE-ConnectionGUID: gSsjspXsTGam0UYdbiwUGw==
X-CSE-MsgGUID: eNazm3fiSzal88QclW0jbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5783573"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5783573"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:51:04 -0800
X-CSE-ConnectionGUID: m9UjR8xOTZetOCf1lthF/g==
X-CSE-MsgGUID: aV6g3sx+QOmuDZXzQxFX/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15677664"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:26:52 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:26:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 06:26:51 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.47) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:26:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P3Bg5mhP52X8/UOlIbUmxskp9tnXemljhMqzD13NthxUq3F5jmHGa28CZr74jKkktuEg/ASYLVumxRJgJgHIUO/jP/UW2HKhof4llLjisQoFmJEjs1+y8katnln0/JIANS6IcPK/BqiULm9EfuIyhtpcioe+QkFQjxLRQHmePZ2xUtz5L+aJCueJDvGwfSV3mTUxvctVr6cAI3mykUMrcMU3NzDtjJKEC39nosB2uhxJqD+ExHG4fkk/i2ZiG15386JtXjLJqsu+REp1biw1D1EdQTTycIw5i2S6xVCA6SuX+dkTOSN5ynG1nnH2wZmlykg+Zyo5S/9ojQ7siDkNiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eDp8dsy5WoM9k+1Q69CumKyn8TXWK219Fk1AS2X8YwY=;
 b=Ps4YtTRiQpR08OBau87ZUWBJ2b0/LTT4G5ze04JOp3TN2KTUTW/ogwlMh2lEjZR9YOt/QEHWTXCZn9VQKUhcLvZwsODnaRHbahT0890mIN+JwrwTl0rlcdFTTbqmdk3Th9YBzV8hVUVAw/uErhXckTIAMYEebcVQFuqstc4VZLBR6DRyGPKtZa7qv/1n2bwzAozi3jF7ot4qul3t3GG0n2Cgd5ykjTeiwKosJ55NaDHOqiFU5n5L946SaRzX8eMrC0ghXHeZYBT3N5dHq1FgIeZCIpKtorrQxyP3Y5GV6IZhSUlcfdm4zaT8BhhANr48L5hG8dw0LBzUwjaEVGcU9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by IA1PR11MB8830.namprd11.prod.outlook.com (2603:10b6:208:599::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 14:26:47 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 14:26:47 +0000
Date: Wed, 9 Dec 2026 16:26:41 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 07/13] drm/i915/hdmi: Add a proxy DDC/I2C adapter for
 DDI pool connectors
Message-ID: <axllIdHz4tZBTzLq@ideak-desk.lan>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-8-imre.deak@intel.com>
 <sashiko-outbox-255214@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255214@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVZP280CA0018.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:272::10) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|IA1PR11MB8830:EE_
X-MS-Office365-Filtering-Correlation-Id: 26332dfd-41b6-4af0-013b-08df560074cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261021121427099003|261026140227099003|261022075727099003|261102123227099003|261022105027099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 7Z3hr8DWevnTjYSthhBkvqOLQ8xMDK7ZzGgUOjcmc/EiE3qQxa7V+/NWk9xAIXZPk2TY5odu+CnTCKeoiOHXNd0GUUqg+yFsuMXaSJkWaVsNt8S2P3ZRlCiA31Y7r0f+Hnvq7ms+kiSxNMxGHdLssJ8SRjworLn5wGc+xYW9BiyYJqks43KD/SlhFQ5XP98nb7DDdDRvo+ppTEZSaIvnWGrvv56hSkxqWGuMDSdRAoQFP1PT3ZttKTNszdW3MCMay8e+d1BDgOXO6wTSX6XoJmf8uiZJVT6Lten1dzKZeXkKvdmnt7pU6GER1gHUeFt8qACJG233DuPw7g1IuVDtKf7/ICgDwOZ+nn2C1drjhcIAR1zV9hhlOdU3DqDSvxyenjvdxhtSVKuAu/BIKwu8/41SUS+5KBaLsOgcMxCD5aN25xB82EykcTm5UfU7sScL7WJwa3BGXjluFxSrIgnmn9nNIUkPrN+umn+YDHK/3MhfA6VmAAN7HObsAjQ3KXza/ht2MjGwXYIF04A0EQLFwVJeM+NvJ2hoEsdzXWo+zxtFVj0LxZWCOUqikmFdFYGE9ClmHyua+QliEF5V/Oq8HxdpKah2pj6k353PBtCwy6I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261021121427099003)(261026140227099003)(261022075727099003)(261102123227099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?XR5HfiJuZJjSQKtrnjIywqoEfZJs0e71K6/qyWkH+/kYFoU/ICymgH8Oyx?=
 =?iso-8859-1?Q?E/pq80KO1t9pWAs0f8O5+oZUXx3xAcFnj0sfkHsm+ZRBxAiFBB9JRQoMYx?=
 =?iso-8859-1?Q?V4GnkXbG/00vHFUi/tK0cDVrRBFPzHqZYnEjkgfqCBtoBOoRVTxCOIA8qI?=
 =?iso-8859-1?Q?KTsIAE2ZV+mBX0DdtaajZNOMzPgv3sU6+b6b5v0LNKCBYrolQehS6EG6jr?=
 =?iso-8859-1?Q?+9Aeph67na4ZjScIuqP+03lQxTb3pY3Qm6ACK1idIft0ZuixDfBXsX9iaf?=
 =?iso-8859-1?Q?wrjPjG8I4A48CNNJnCz5YXi0DuJJBVUJmuN1TvhdTl4COfJYpOXTRPTT7F?=
 =?iso-8859-1?Q?Rf5JwnOGjxelGiSHBgQN1svXfk2eR0KoCiaYiY4WzCNc4qjgwmw6W4/7Pe?=
 =?iso-8859-1?Q?SV0WwozaKpBsMsX6chQkU/EvmMT0+4KfTTHxsu0UfY4NhVoSzbk+60xESi?=
 =?iso-8859-1?Q?YQXE1URCYpAqAzIH3sQ9m0YmFxgMjEY5C7P4PvpecBrZm4dtDFWMdIjP01?=
 =?iso-8859-1?Q?5nLn85LZJKFPCSUIeAQOfK2L92M2kHgA4SPtuC7MxiaJc86Vxg9dXQKBRw?=
 =?iso-8859-1?Q?tamO2c3hdnyPR15bfnHr8VzK2SChCJBatFFjYbdOJc17O2QZpENPfOleT0?=
 =?iso-8859-1?Q?l0LCelAFc3wA+KDQSvs17CyGUz65HVYtiYGMMy0vv+kXUNx8pJ76h/4bVA?=
 =?iso-8859-1?Q?jc7pJ2KGivqaZLAKvWdHVjROhCV9YJLo4Iwz/c7QAQQiAokF6G6rDG6J+C?=
 =?iso-8859-1?Q?H1xzcGqyjjP7r4XbZQrPcg1i8wlQ2pMjupp3qPX/vC7iefg9C8ehOLkmum?=
 =?iso-8859-1?Q?6iY/K16MpcRn1HuWlbPGosc8BqdFbLerOK6igS9OHlNgz3zGvj/JwT9i7u?=
 =?iso-8859-1?Q?JpO+1wF7IVS1aG7wEo+3GbISiUB/suoko1YtqTNX8G9B+ulL0rGoJa1ieJ?=
 =?iso-8859-1?Q?hlJMT1yWaYvYBbDcLToULgmdOVVShLgcNb5NXCac8LKPp1UxTjS2uM2WgB?=
 =?iso-8859-1?Q?N2MY9S94v+3B/RQX9YvFFXW/x9+Vg567DuhVKG0X0xIq+WUX3nZY7KgfRd?=
 =?iso-8859-1?Q?YBtMtiTRIrXeOms7LlUZKdargsaBGyd+kjPtTGZDgKSYKYgllaQ5ifmxlD?=
 =?iso-8859-1?Q?1PGtV3RwMYI/fXMVwyen/pyw+yo0mTvUKZFSIEDJUNS+Ki+6Bt0/fJKVKb?=
 =?iso-8859-1?Q?VsE03uRXUMoEd6o7y6RJ4qeFyjLgltdveX5dVh54aBFkMtj2xHKJASXi2p?=
 =?iso-8859-1?Q?P5RLnNJE2ULz2mYDxOHvqI9JGpDGizPT+JeKKzymHFU6YYxcY8Eb7seSAT?=
 =?iso-8859-1?Q?HDsRz4AKQ4nYDjQef3Ake/Qq1ezKBnaTeV8DeXxdWOeg1bxBo5rQvKcs6+?=
 =?iso-8859-1?Q?giVfHH4a8f8m3cwaAXBJs7HPvb25dTDl2jp3/h5kbSqyuCnHp3T6vagxZX?=
 =?iso-8859-1?Q?eQp73OVnv2t9geb4UBQ1Mvy64iPyHDPQNLX/dI4sCAQQPJQrewxhNMyqy/?=
 =?iso-8859-1?Q?XdAjO1z52iytthayjd2VWVXy36FXSTSX3DqFo7aaDNF3DWFdOTw627ldIr?=
 =?iso-8859-1?Q?Tr2G8kQCgVP1JIKe9k0FVvdxW1wTvCYHOLZGriDZKLwdSz80xcwf/sFhMl?=
 =?iso-8859-1?Q?4v903w8oTvJDtOZ4brYXL9z0ypBRMlHPA2QBcXcqre0JnhrpJXT4dK0sG7?=
 =?iso-8859-1?Q?xtT8eRgJtqggsMcvCiCeg7C+Qm+uC+coPPkWH6WLHcAQYJIs9OiqxtNkel?=
 =?iso-8859-1?Q?4ZJZ5Ne8tQCekH6QDwkhy5aXTmKmQUPXTq8stB3yq+g+tTsLBDPRIR2NpM?=
 =?iso-8859-1?Q?t5lvi4Xrvg=3D=3D?=
X-Exchange-RoutingPolicyChecked: aOsy7V2F2/Qz6V3jVRiJlQ/ftc8ZPz7yTcJVcWC/x5FbZGmdftNXG2msYz9OztBBOxb7RW2JRO6rSo6U/qPzR6jqn44yd3Mo6iQffd3rmfljFDsULrpxN+LANE4Fo6FbbKKIDIHoxHOOBU0CmL0leocM/4uaqhKUYOCKpi1RhAbQf/QOaskay2zmpEBHYR2eIK3VmCVDVNjG0dM34vBORjRAs2345VvQAxz0RDvpUUcRUXfUnvPYHN5xpbgs/juGypMBxQyOqZR4pty2WI8qmMw9gT/TWVbBA5ExNP5yzB4BgtxpnEI0dk21Jhm28YZ9Sq94Oqq2dS5BsusHx09FKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 26332dfd-41b6-4af0-013b-08df560074cf
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:26:47.0903 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 96apN59GRjLzZSADGmQ1vyME/TrILh+RnZWuXVFFtWhtQsVl5y14GCG9AtKoOI/HkfOupfpL6c+yax/I7mP+gg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8830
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:54:32PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/i915/hdmi: hdmi_gmbus_ddc() unlocks proxy bus before AKSV
>   transfer
> --
> 
> commit 7b2e0a489666a03b86aa9000329343a8c36fdc70
> Author: Imre Deak <imre.deak@intel.com>
> 
> drm/i915/hdmi: Add a proxy DDC/I2C adapter for DDI pool connectors
> 
> This patch registers a proxy I2C adapter for DDI pool HDMI connectors so
> their DDC adapter stays stable across legacy PHY route changes, using
> the proxy's I2C segment lock to serialize route updates and transfers.
> 
> > diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
> > index 977dba7073adf..d922987433747 100644
> > --- a/drivers/gpu/drm/i915/display/intel_hdmi.c
> > +++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
> 
> [ ... ]
> 
> > +static struct i2c_adapter *hdmi_gmbus_ddc(struct i2c_adapter *ddc)
> > +{
> > +	struct i2c_adapter *gmbus;
> > +
> > +	if (!intel_hdmi_ddc_is_proxy(ddc))
> > +		return ddc;
> > +
> > +	i2c_lock_bus(ddc, I2C_LOCK_SEGMENT);
> > +	gmbus = i2c_to_proxy(ddc)->gmbus_ddc;
> > +	i2c_unlock_bus(ddc, I2C_LOCK_SEGMENT);
> > +
> > +	return gmbus;
> > +}
> 
> [ ... ]
> 
> > @@ -1395,6 +1497,10 @@ int intel_hdmi_hdcp_write_an_aksv(struct intel_digital_port *dig_port,
> >  		return ret;
> >  	}
> >  
> > +	ddc = hdmi_gmbus_ddc(hdmi->attached_connector->base.ddc);
> > +	if (!ddc)
> > +		return -ENXIO;
> > +
> >  	ret = intel_gmbus_output_aksv(ddc);
> >  	if (ret < 0) {
> >  		drm_dbg_kms(display->drm, "Failed to output aksv (%d)\n", ret);
> 
> [Severity: Medium]
> Can intel_hdmi_hdcp_write_an_aksv() race with intel_hdmi_set_ddc_pin() and
> write AKSV to a detached or reassigned GMBUS pin?
> 
> hdmi_gmbus_ddc() drops I2C_LOCK_SEGMENT before returning proxy->gmbus_ddc,
> so intel_gmbus_output_aksv() runs without holding the proxy lock that
> intel_hdmi_set_ddc_pin() relies on to quiesce in-flight transfers.
> 
> In commit "drm/i915/ddi_mgr: Handle DDI pool system suspend and resume",
> intel_ddi_mgr_suspend() and intel_ddi_mgr_resume() update routes via
> intel_hdmi_set_ddc_pin().
> 
> If drm_atomic_helper_suspend() fails in __intel_display_driver_pm_suspend(),
> active CRTCs are not disabled and hdcp->check_work keeps running on the
> non-freezable display->wq.unordered workqueue while suspend proceeds:
> 
> CPU0                                CPU1
> intel_hdcp_check_work()             intel_ddi_mgr_suspend()
>   ...
>   intel_hdmi_hdcp_write_an_aksv()
>     intel_hdmi_hdcp_write(...)
>     hdmi_gmbus_ddc()
>       i2c_lock_bus(...)
>       gmbus = proxy->gmbus_ddc
>       i2c_unlock_bus(...)
>                                       ...
>                                       intel_hdmi_set_ddc_pin(hdmi, 0)
>                                         i2c_lock_bus(...)
>                                         proxy->gmbus_ddc = NULL
>                                         i2c_unlock_bus(...)
>     intel_gmbus_output_aksv(gmbus)  <-- writes to detached GMBUS pin
> 
> Across a route update during intel_ddi_mgr_resume(), An and AKSV can also
> target different PHYs or send AKSV to a pin reassigned to another connector.
> 
> Holding I2C_LOCK_SEGMENT across reading proxy->gmbus_ddc and calling
> intel_gmbus_output_aksv() (or across both An and AKSV writes) follows the
> proxy lock -> display->gmbus.mutex ordering already used by hdmi_ddc_xfer().

On successful output disable, intel_hdcp_disable() flushes the HDCP
link-check work before the DDC route is disabled. The race requires the
suspend modeset to fail before output disable for reasons unrelated to
this patchset. Continuing suspend with HDCP work still running is a
generic suspend error-handling issue and falls outside the scope of this
series.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=7
