Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C30606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 21:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQRAe6aY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E00910E5CA;
	Wed,  9 Dec 2026 21:53:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B77310EC97
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 21:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796853179; x=1828389179;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=OE4yyVKh4lMJKR+2byzoVJmCOmExshYqkcRFlTAEeWU=;
 b=iQRAe6aY3x1G8/SLNJQWiWTQhHXA/79rw167MSVUoM8V0P8n3LuCMPOl
 gj1JDKJHQiiIveqFwTbd+3Pw709PeFYHJxLCPGarlKvb5cXK8H4iW5pg+
 xEwcuhF8KCxprzqoCoLufx02hxsJ5j8KxDB7MF2iaS6iFC+rQcm5zIx5A
 ziaPuwRnmLVSG4QQLTQJhMX9bMM+onxLwaWZakM6SBapBjUS5IeCyPqKe
 P9J6y5tBDHMKl4v4SCnjeOlRFz2C6zTKPV+Mx+SpTO10XiUP1ZoVFModx
 SrVIv548f+7w1RCZ5Y+mbWoiSvYpex2re0iB4otcdkxOEQJ/RkSlhmf3y g==;
X-CSE-ConnectionGUID: 3jhAg/7qTi+rDg5FLarN1A==
X-CSE-MsgGUID: vM/wXtpRQTa7omhO+JWt4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5689554"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5689554"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:52:57 -0800
X-CSE-ConnectionGUID: R/HctfmFQS2Wn0m1p5cp6w==
X-CSE-MsgGUID: c4Fao5CdQ+2mRWqC4XzHkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15577258"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:52:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:52:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:52:57 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.39) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:52:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lI10L8M2VCKD+YRNAlADkgEbLq/MawK08p+I5cIeB+ZFNIEh+t54VjQ98OlyY9qH1LK7BjbSgYKKpqQoKq+7x/FJnZdmMt4k+F82ddT4ZsnXKtKHp8YYe3Gv6d5v79JpZ79N8pkBW+OKj8SiAgZCWeBeH2V3NN2gCVjov5+220ot2UalUXqCClJeJRuQJTw3oukzAdvC1xEuB01P0iZwNmwNYNrAj12ZQ7f4IBzVXlwe/Vt9AmwiCyb6d5pKm2/s1GxuedpmbZVTr6AQn5mpwerm73hokUzzgzWQkrwcd31BHjpybMjoQGRRUFbM5MAGLAc2wczPyvt2JbMQ6iDL0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OE4yyVKh4lMJKR+2byzoVJmCOmExshYqkcRFlTAEeWU=;
 b=rFKI2vc9VkoGT+Rde+OhXXXOS+GWlxXeG3XBp+YmFKfsbemhsvsxix+ZVsTYxVjhS5GAQvsaskhInXAESavDY5zxAQjV8DtxBzPkuobgqkipQSgbUwsbs9mdHDTnYr+1Eih/zpnr/2xldrKMMlmNkeDD0PAToZXmZoiqmDbNl/ssGTQTrIipckGFWnUP+BJVCoRkLzZduBLU6NrUVuHNqT/Qi6EtY23DidsLu8HeSyoqMt/RymPDwvWhTmlWAcP4j6lLzAHYCxSPAt1Pdihm3coAOdS4pnYkxIxuG0mQWd7ri7Vm/tHOYworcGyhBDo3LMFEI1qzXpIvPR7g/23sYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 by PH7PR11MB7987.namprd11.prod.outlook.com (2603:10b6:510:242::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:52:54 +0000
Received: from LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390]) by LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 21:52:54 +0000
Date: Wed, 9 Dec 2026 16:52:50 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Poosa, Karthik" <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <michael.j.ruhl@intel.com>
Subject: Re: [PATCH 11/15] drm/xe/vsec: Make xe_pmt_read() static
Message-ID: <axnNsud83PkiastR@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-28-rodrigo.vivi@intel.com>
 <942ac0e2-f5cd-40de-8726-d187eacff4df@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <942ac0e2-f5cd-40de-8726-d187eacff4df@intel.com>
X-ClientProxiedBy: SJ0PR03CA0352.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::27) To LV2PR11MB6000.namprd11.prod.outlook.com
 (2603:10b6:408:17c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB6000:EE_|PH7PR11MB7987:EE_
X-MS-Office365-Filtering-Correlation-Id: e2ba196b-8dce-4a27-b190-08df563ec72e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: EFvCzUS2AtEnRYZljNtwUijhqS6yAXiHNoM52tHVxsNcMwvM+gP5rU1h/qrstXjxfDZoBDscQ5Fb4n4ASHwBdKUEcZo4SKThnVfNY4LhBhnWwBDIRnW8GVMBW1AoVbVfL9+wGvtZ8DNJ2RJzQ7+ACzgHPj6bsoteoQ2pbZ9JZe7tIXqMPYbV+UXFEsxAbopsyAwGXILRZtU7aX190F3GC8QxxiywqPP0c/30mGiG2P9zYavinPIl/r46BabseiVdZUaGHLETJbv5Xn3lZzvBO4J7i7fjjF6aZKuJKoxe1kAZcJjhvXHxy2YMwHeAFDYLjB5Uih6SL7l7athOCqUpV6c37RQQaHd7cnf/2RV9255jXPTvo6Y8qFsWe/5EjXPEjvau9bMoP60ZZrw/Aa7j8TLc7Ibqeq58vJHnMvA0aYz+/Z3+hrXsKlzyGso44G4afL5KgsWzzZAp2nm3g+jX7ZCRDZ0B3e9315nmxERMZuJQkGc0WlT0hNumpPSRhpSFR1z7A0XW3jpmbf6eGCEIuzm22SVmrcNttbJHPhOYNUn6XGzSoH03QTkxlRCFKe2GgjP04+mt0kbRTbjZKUWabiQ8UFKIg/DKmkeOdzrzCycpQrXlONLpubT7RnOxZF+oiEo6YMB0YkuV5B1X1/AgKK9VwOgmorro+MgSmYcktX8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6000.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ClAQM+0zoqH/MjN75lqyAWdi8dT8pblcO7XrEsYP5YDZ1U9zsNyMvtEmb2VN?=
 =?us-ascii?Q?2mEW7Jyz4w9Dn5mrjPj+gqsljlaBS70fHzj+s1fIBe3b4UJLmUpSre+f6Eb8?=
 =?us-ascii?Q?jcQXPPC2/uPAHUKFC36oxSqRmLH9Zc6LpaRKek7WQowfu+7ZXTGoCD3nNFWL?=
 =?us-ascii?Q?Wi9MoG1pCCxJdroxJ00X40F2lYETnvXCfPi1yiZqyLmPtS6+pxNtIkg5k4Us?=
 =?us-ascii?Q?n0Sfe6QjaiO8A6yn8kdm3OuVYSl27UJCmDtEYVE0dtF6A4eMdZBYv65meSOo?=
 =?us-ascii?Q?5bqZsb56AaTv+qTlrZAiktVQDFLtGhMhv/5wbbrEdBRAEHxMA5UB+z3ylvYC?=
 =?us-ascii?Q?FoNtyyl4Y61cMsEAurUoe7ICH0706/zHptvSJEeJTjOwI3yvGVZUys7+LdoM?=
 =?us-ascii?Q?n4KKtunchfCIFCF6JsJE5UO4dGr3VYkfGV1uiW4A1D3szG0aSh32l9AC5DcA?=
 =?us-ascii?Q?EqykKgNjkepE02YqTxvtQf5j1xVBn/xhzVPzbl9wj9InWq0yRVuL06BD3nC5?=
 =?us-ascii?Q?vMTNy/Qstm+uwxPHd2CLe9AsUPWDIoEl4zScFFMSzg8F3zoY7rD7tpLssbcv?=
 =?us-ascii?Q?wADdU8KXIGGL/MhukHwbP9ggE1BjUup8QDo6MVN0qGvbkZ5kX7HO7TpyHd0Q?=
 =?us-ascii?Q?bOEXKaaZKgU3PGKh10N1nwD1qQSOANGDnPpXBIukBg4jBNtYKDEyyDB+jxi6?=
 =?us-ascii?Q?UbTMPZywp1kp6G1F8aDBGV/HfsGKxsB9OEcr8k0uYtx91xxbjiqm2ACQ6Gp6?=
 =?us-ascii?Q?dMflDPaS3GQTjYogt+/FglgGsAZnIH9jzInKcNdqvb2d8sdA1bV+GHO8SlAH?=
 =?us-ascii?Q?FPqXf8eByvGzKCEUZFyU1K3J8QR5PIl3/2RgnXF/d3bvAWbeO7+3rIPUEFmP?=
 =?us-ascii?Q?YIAo8LxwsAoqLL6RGNK3JSWx92aFvERqr3iRfwBhxMRUTvN6X8yaQGEjwBkd?=
 =?us-ascii?Q?zgPjUDGYNRR4yDTcTMd1VZwk4JHMUSz8TYy62RMXixcXBI6AudwpsOQWAe/p?=
 =?us-ascii?Q?TL65LddVkoWAjd2m9/Ay7uj5b7cJh3++IdvuVd1O95tSDKq2qZ/vsOYfFj+w?=
 =?us-ascii?Q?Mip4RzUnfW0XvcLAj8XFf+T4oVTVhgoSHS2m3tUc8bXd+BFlu3Xhkf9i7Wll?=
 =?us-ascii?Q?9NNuI08yWo+dPZFnRy1EoPj6KhH1axzzFRnoqb2avtO5Gz90NOdeJOD1fhmz?=
 =?us-ascii?Q?MQCgzL7yhAhCbu/pd5PZBoRFfTmQ2FRG7cGjhGIRNFnZlluBEUkjQC6TS9du?=
 =?us-ascii?Q?I7qR0lsdBNhjKVbmAinnJ/mZKg/riMHDJtrcRxCzHuPEjrtqyNVto5JlDDoC?=
 =?us-ascii?Q?mnqPwGMuuU5EsKYKxSAgcyapNlvvccNK3JiRTlblB6iqqm7VFPaLf73/BF+c?=
 =?us-ascii?Q?QyAegLb341/9cqApm6HJDo7qpgm5Hhf9sm//yLBvEnYNxkwaE+ULW4NScWWF?=
 =?us-ascii?Q?yT1ff7TKGYdMZFw9KlSMf/HqCHD1SSM22gQG6k6/ks+MpKReYBvv0Bk3maBB?=
 =?us-ascii?Q?wVfFbmT80SQ7hHdM3E3njG+g85r28w0t7CCMyDvzSM/pEeZAfWCQ2iRJXryD?=
 =?us-ascii?Q?dX40WBAG/iYAWwBjTpr3X4aLSuVkoI1lcGtvRKqptgsVQU1BBCjkrN5Y/f28?=
 =?us-ascii?Q?QNPLMPG0OAyDKK8xD9NOg0jsCAzbS1QrcHoi1jLuAenare+gXoWB4lRZNd1J?=
 =?us-ascii?Q?Nd0TldQ7f4B6V0SAe0WnrxQ9UGs0ywumzoRa0gDfoO4eg48DmkIJ6nTv91Jx?=
 =?us-ascii?Q?N02jO5rIFA=3D=3D?=
X-Exchange-RoutingPolicyChecked: n0bWGflsxKi/uosJ+QQ3z2MN4ocH+BS2SOK+lu9k/J5gEEXkjZGEs+VTZ03KynFzdh28sIs2EMQVqQQ7jLNbYk6jGiLCQg8SUUlQn/zvOHLjBEofzYxClxAfN0tF6Dfnj5Y14AKk7HEBkleSjHy4Cj54Eiyj2fyEuEid3TSMkvwZ/tqjFnkNuX+y/8UyWBg4XVcKqFLq8CVu5G6U7jUXT2Iti+3OgEM9DjY1StBWj83TQoHC+RwpTLN7VzUqQ5aq16gI+WPzg4vVzlK+FYQu6LGy8y3O/fpHB+by8paLy7iXtzD+Q1d5xPBAl3UXjOygBuXILlotWyuY1E3fvHTU/Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: e2ba196b-8dce-4a27-b190-08df563ec72e
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6000.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:52:54.2623 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HEVwk/WdQLKDFUNSgf+OzdNm6kDxEwe+7hS+p0JgCXyOgCRrI1/DQ4gUaZc2N0el6SwvAHkv9nZGdb9HvsWOtg==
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:38:26PM +0530, Poosa, Karthik wrote:
> 
> On 04-12-2026 01:40, Rodrigo Vivi wrote:
> > xe_pmt_read_sample() is now the only user of xe_pmt_read(), so make it
> > static.
> > 
> > Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> > Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > ---
> >   drivers/gpu/drm/xe/xe_vsec.c | 4 ++--
> >   drivers/gpu/drm/xe/xe_vsec.h | 2 --
> >   2 files changed, 2 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> > index 82b9f356bd7d..2d3e05527f30 100644
> > --- a/drivers/gpu/drm/xe/xe_vsec.c
> > +++ b/drivers/gpu/drm/xe/xe_vsec.c
> > @@ -740,8 +740,8 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, enum xe_pmt_record record
> >    * * count   number of bytes read on success
> >    * * or any error from xe_pmt_telem_read()
> >    */
> > -int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> > -		u32 offset, u64 *data, u32 count)
> > +static int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> > +		       u32 offset, u64 *data, u32 count)
> >   {
> >   	u32 guid;
> >   	int ret;
> > diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> > index 1b595646f3bb..dea53a646bfd 100644
> > --- a/drivers/gpu/drm/xe/xe_vsec.h
> > +++ b/drivers/gpu/drm/xe/xe_vsec.h
> > @@ -68,8 +68,6 @@ enum xe_pmt_record {
> >   void xe_vsec_init(struct xe_device *xe);
> >   void xe_vsec_remove(struct xe_device *xe);
> >   int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
> > -int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> > -		u32 offset, u64 *data, u32 count);
> >   int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
> >   #endif
> you can do in patch 02 itself, in v2

not in patch 2: hwmon, pcode and debugfs still call xe_pmt_read() in
patches 3 to 5, and only move to xe_pmt_read_sample() in patches 8 to 10.
It loses its last caller outside xe_vsec in patch 10, so patch 11 is the
first place it can be static. Thanks for the review.

> 
> Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
