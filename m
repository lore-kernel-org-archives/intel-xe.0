Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB72606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EjyMs9vH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE8D810E432;
	Thu, 17 Dec 2026 04:06:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26A0F10E432
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797480362; x=1829016362;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=fyTIPnS5VQ94Lovn5ymWcQ1CWcn2J97trHuq+hw+GqE=;
 b=EjyMs9vHqSob6oX6rs0B81zCkLq8acjP+z7Z13T1HFQ4r4CDZSRx719g
 mBk6yjcYUU613KbKemrMMSm+JTwlA0SENrHfXYgOqyYOSz0b6fkHUepXj
 8oDx6lCGf/o8GWLJhjDixH4jI9rxT8DBFwGyVVhZiDhhRyU3KcocLllI6
 pVrIh+ZUXol0hIkeItWAMJqnOw3F3bOP/SVH1YjqjBOfEm7Cf2SMf3Ugk
 U9jBPA7OTTZEGh0by8BAM7liCx8oz2b0SMYyJ00gYr45xng+w4+yg9M7k
 RPLMhg7etKDXs1yqjdnZRq7Fn5rKsDFcZa1erkPx8P59BtTxUVZU4io5J Q==;
X-CSE-ConnectionGUID: tnjw5rtbRKSlyhSw4OCuFg==
X-CSE-MsgGUID: 7ENOtERIQpCPEiLmtxvV6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6512042"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6512042"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 20:06:02 -0800
X-CSE-ConnectionGUID: MibBuV8iTuaTknG785B3ig==
X-CSE-MsgGUID: vNxNWeOyQe+wO9S/0chM8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17652877"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 20:06:01 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 20:06:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 20:06:01 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.20) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 20:06:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FhOGirMxMl4feoHmYueUh9ncf17SnuvBFfktON6laqt1/8OYj5VB+ix7tTkuCjMQPW9WP7w9cnZIDrSYKHjA1ABqNhzQiK1jV6XLgNfu04TFJwDcOKf5BI7ZpNov2mri8UT1JhFQghAw8/kCQ02vFtLjog6bY4ZV/6KoEGdoYo9Fy1w5oJMCZaeBnHxiBWAp/I1PXmE/RBFPmqo2ZBEseyd/3fbtPqydm0Qo0rL0rFH3cYq95pKIxaSaHQXr1VpzJ7G+M/LtfWKYXH8t88l5hGAi4OP2zZwtS0Tc8fXIpULUSWaigFdZqVVQvJhObrcHa9Lqg2MHHkzhdoMiL/jyUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fyTIPnS5VQ94Lovn5ymWcQ1CWcn2J97trHuq+hw+GqE=;
 b=v2J0qeS8QXv783PPWcZemX16u+RL4i7w1WI0fOAeRUTD2Ayb1tu1HWY0j3PCgfkQ3Aa0d7cM6E/cOkDxBVS2XZfVie5ARBybj6wYtididCVcRq4+x5LlNbsHzxXyo9b3bV1/KK3jsjXxOP2sfKPCYlANW8NtjX3CA1t9k9kP/6qwx+7DtqlV+9u0RqrWRNw1yEBgBInaWnDEqa520YrJY4kkoiSBEpwPPBCV76QWyqo2e6NSfi26tOBY1+tA0VcWBzZN6aZyDKYryjfHHl2MiimHT9FihhSXaM+uX58M+g0/s38DnNWnRKErlSpewnINCH61Ku4ZxMNxyJvp4VHi7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by DS6PR11MB180335.namprd11.prod.outlook.com (2603:10b6:8:521::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 04:05:59 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 04:05:59 +0000
Date: Wed, 16 Dec 2026 20:05:57 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: <tilak.tirumalesh.tangudu@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <daniele.ceraolospurio@intel.com>
Subject: Re: [PATCH v3] drm/xe/guc: Handle context fatal error G2H notification
Message-ID: <ayNfpcWqojIXMHgB@nvishwa1-desk>
References: <20261216163713.685068-1-tilak.tirumalesh.tangudu@intel.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261216163713.685068-1-tilak.tirumalesh.tangudu@intel.com>
X-ClientProxiedBy: SJ0PR03CA0371.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::16) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|DS6PR11MB180335:EE_
X-MS-Office365-Filtering-Correlation-Id: 0bff3efc-1f08-4289-d82a-08df5bf30e9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|56012099006|261009221227099003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261022075727099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: M9bEZ1Fy+YeiqMCe2vG1kIUdU/OsJLQFran8jByKigEp8ME8dyYXQySop2YzNKZjJMrXYrej/suejP5cN9+mc7xBQIFMccBoE52sCyG4PB9nwhCtfdJoRmYVe4aE4b8Jzgjc8L5S+H+c3Y3VG2SskR0FOkb2SRIrCeXbwOnDRGWdk/OqHS/ONrP7+m0HSHQd8RCI6IfJgPqVTRhXmTM9YeYVvsCy9ecUMrCQW2FoVYKPSaIVlOU+d7Ma7MM/ZuwmBqbqLVmfaPYahUF3WhONv38yFd/fRXaohaoEUtTOWLU2OY6cQhpV9QTkCsNOli0oN2Gmh2pk0Prd+eT3Hrl9nLAJ32GifF/AmtFD2ZhXZToxoUgqmVivZmgQnDSAPeCoVfwaMxjINK4PSyPLr++3ZWbUqmUR9CBZViSPAf5H0iQrWIVKuepY0gPBLKTiJbpSIVxF5yE386JMlI0ck9RdnhZ/ZS7MtVB0O63YUUJ0LYz5oBTpbfX1XHIC0DTkmNwGmduJxQwdCyiq5QvogGCLmmo4JmUmZjk6Yvjp5NE8uOxh4nuOzu+ya2FOx9m9D3J3jSNR9THLbhNC2fMA1g3GHvkeifKgR1LLgj4Vb+y5hg+V2pieHkm2dMl0eTv/jZCiYSNdSQmsBHHnIg1xVo9njznA+JbsYpe2N8z81qyCW9I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rsydKJGdmYgZaNXGssVLjMOhVyQpP5YdON3yKDunjIN1maNegi5xt/m1PMVd?=
 =?us-ascii?Q?DXF+u1eqEbEHuIp5FD5l/SKCnIbWuCPZQ00OxuW1TlX6YEmuN1H08DX4xpIF?=
 =?us-ascii?Q?KyfNmaPxTZ+Mh+y00EAOymEp0Ywj5BlR8sds4ezy9IG5n4LbjPb9BEDqVOud?=
 =?us-ascii?Q?WrTrrW58KPGaRF1CmsRuS5sM4kfd/qEp3Diimz5RFsFBbv3h2GkpX8unC3tB?=
 =?us-ascii?Q?oZrIsj/h7qi6GnKOhyO432kV7VaG8Vi5ZKb3mx4+N6Sp1xJKOxTKopJJmSQW?=
 =?us-ascii?Q?DoJVA6banvBuMr29V32BtHjiTHF1L3n+9AzwOMGmF+mFeq57MIslKb7jMJh7?=
 =?us-ascii?Q?Bgf3rSHWjn0y7XXR38DIXToAwKgRMMAxJJ3f04vieAs+1wWiv90d2COqX0jH?=
 =?us-ascii?Q?Wv1meLd6CaY0xjsqy/wI8EVhDFOEis8dGGkk7Z6PHKZnxRZh/E0vwxztOYJ/?=
 =?us-ascii?Q?ykYRVPD+36+wWYIQ7LnKXwNScgWgawONxXNgtFq/pzQB+X09OpPB5FgVDkad?=
 =?us-ascii?Q?VuPD5G2P2yt5MvpkVKFv/pW0YpoRGB6rvr3zB6GbcKIJIM6VObqmGxPjiZhD?=
 =?us-ascii?Q?Ypw7mzcCa7IIepD5SBfAKUboP8QD0R5c7DUzbzVB7ag45mNAsyfB5nMzYSST?=
 =?us-ascii?Q?PsX8d+rWw6dEiMwR8/eHr3A9c2amscxk+Yn0X/kXghJJjBqqjNmBQI1GmPY2?=
 =?us-ascii?Q?jvZm+GRBVS95eMRJLrxc0JD3RxSJrotxqua7aR/WfV9zc9ZfhUxjXGBfgtGz?=
 =?us-ascii?Q?P6urL0HO2Mt6/X4gPXs2A5n8S8dRe0Jdf8fKbG3c6keNkMv2QtLo+p44wlsp?=
 =?us-ascii?Q?oAuWv4WzprJEfICHiwV/OI9Id+4y8v40WWDMHyDYB6Q28Yj1lc1pe+Pu88si?=
 =?us-ascii?Q?1UZ5WlXDqJPcNXFqVwSDOhhLdle0YM8Qr/LfcYALjrnUVYAuQz2s8DUwZSEC?=
 =?us-ascii?Q?0ReWi5kyItDtEw/EJNQtjYB8AObXl+VN96ymP5urLI0eUf/FDIguyuLCQrL8?=
 =?us-ascii?Q?m29QqnF39Km2+BuOZzgHVIFA9qFODO5wU+dpM5bg5AyXvVpjkwFfHfsMZPvP?=
 =?us-ascii?Q?0qNZw1oEIrNF/AiFtbOtGgSIRomJmZkIcFyFYBt8warGrNtiVlvcNQdtlwL3?=
 =?us-ascii?Q?LYHC4dMrCDgyjwp/xcZ3hJBXiUJYxDQ68cDWIkeQIemmcb1jM2oJXGtyV2iL?=
 =?us-ascii?Q?E2sKLTjtn65Yt5YYIbb8Xiuvo6aoRa7KcnNLcyIsU045MtS/xTZKdVmTCEuI?=
 =?us-ascii?Q?AuzOcMAGXjMMo6IdvP2vBqtbJRE244lefrYMYZszuaEXZrEvQFcgVIqBuhm5?=
 =?us-ascii?Q?g3zLxaUeXIruQiYPzlJPWyVrW5WzrkAnq2v7z1voqcpu6iGAaV9N0+0YD6s2?=
 =?us-ascii?Q?4TsR9/YfHRVPDeWF53JMX25iVr4nCemAlv8QRonSYtxU54D6t9h3yNoWi/W4?=
 =?us-ascii?Q?Tl2joiflf9mJZFOshFci9VI+/vP1H869Q1cyoAI5g1d/QbpCTgUgmQ0wgQ9N?=
 =?us-ascii?Q?V4nZYDjW6GkvTWBDmM3nes61LjVM5vY1LHb6K7v4g5i92myHVqO6vQFkz9Rm?=
 =?us-ascii?Q?G2OdZz67tAGNVT/SysmaOcqWCs9E92/LOh7RvI95PqZeO6uwtdAG8a62wmCv?=
 =?us-ascii?Q?83l/ZboDNt/zP8lrLw6yxP6gMQaRIKK2IVYrqOiyIVMuPdDh+J3UDsUAAWG/?=
 =?us-ascii?Q?O9NpxE8A1pjwXJ8wNAekZrSFBSqupisg1ZUHh5a2aA/L9OfmBw0dLBga9EcS?=
 =?us-ascii?Q?KG/4ykCAmeu/AnLrhJcavBHWtETdmUkmYhAxpwAyh1j/3KmZKXtZ?=
X-Exchange-RoutingPolicyChecked: A38zb5ef4OqidwdFXrnHXlhd8TUaH5lLyqo6/U8ydeEKTzdteUFXzHumTBYcI9Q/UvWyhKMpnCziLqN01OFdVzy8XG+ftQgJIPGw30lBRrVRsFW55PlpNiDKYFBbgmK8GEIThZKQ2eUd/2k/qWtSET3oVJPD6x04BSH290DYIdlqDEjAxD5z4aCo9/8gnjxfSQvt+0ZRhReHxCTxtZurARx32qiBctGShQzo78UgLw+p9uhGxDMmAPcsC8xbAKtFyvGtzQyBOJgB3i54Endv/eTwe1Ipoi4ujZU402vzyGjbXVNjTQNYU5D6wavMdTdSxta6wOa/Rt63MmkRsIpT/A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bff3efc-1f08-4289-d82a-08df5bf30e9d
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:05:59.1942 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vp3KkJyHlvoZ+9jynRZck3HYAYlB9Y/W9k+NZZsOBnLOjWFA/Ib200Vf9i5aeLaztin5RuuQZGitQomltO5H+t13sQoWfLdt8Pjgv47VZXdtUxBXDCWgE+J5LCAWk0yJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB180335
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:07:13PM +0530, tilak.tirumalesh.tangudu@intel.com wrote:
>From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
>
>Add support for the GuC context fatal error notification. When the driver
>opts in, the GuC reports a fatal context error to the KMD with a G2H
>notification instead of resetting the engine itself, leaving the erroring
>context's state untouched. Currently this is used for a watchdog timeout
>on a multi-queue context with more than one queue.
>
>The notification carries the error type and the index of the primary
>(Q0) context of the offending multi-queue group. Handle it as a memory
>CAT error: mark the multi-queue group as reset and kick the timeout
>handler of each of its queues, which takes the group off the hardware
>and fails its jobs.
>
>Unlike for a CAT error, the GuC hasn't reset the engine, so the group is
>still running when it is marked as reset. The preempt fences of its
>queues can then signal before the timeout handler has taken the group off
>the hardware, as they already can for a queue that is killed or banned.
>That is an existing problem of all these paths and will be fixed
>separately.
>
>Only the multi-queue watchdog timeout error type is defined for now;
>other types are reserved and ignored.
>
>v2:
> - Don't mark the multi-queue group as reset from the handler. The GuC
>   leaves the context running, so ban the group and let the TDR disable
>   it before any fences are signalled (Sashiko)
> - Return -EPROTO if the reported context isn't a multi-queue queue
>
>v3:
> - Mark the group as reset and handle the notification like a CAT error
>   (Niranjana). Note that the preempt fences can still signal before the
>   group is off the hardware, as for killed and banned queues, which
>   will be fixed separately (Sashiko)
> - Use the GuC name of the G2H in the KLV doc, note the GuC release that
>   added the opt-in, say multi-queue instead of MultiQ, error out if the
>   reported queue isn't a multi-queue primary and log the error at info
>   level (Niranjana)
>
>Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

The sashiko reported issues are preexisting and goes beyond the scope
of this change. They should be addressed separately.

This change LGTM.
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
>
>The fixes for the earlier Sashiko findings on the timeout handler and
>the preempt fences also cover killed and banned queues, so they will
>follow as a separate series.
>
> drivers/gpu/drm/xe/abi/guc_actions_abi.h | 17 ++++++++
> drivers/gpu/drm/xe/abi/guc_klvs_abi.h    |  9 +++++
> drivers/gpu/drm/xe/xe_guc.c              | 10 +++++
> drivers/gpu/drm/xe/xe_guc_ct.c           |  4 ++
> drivers/gpu/drm/xe/xe_guc_submit.c       | 50 ++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_guc_submit.h       |  2 +
> drivers/gpu/drm/xe/xe_trace.h            |  5 +++
> 7 files changed, 97 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/abi/guc_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
>index 520b771906cd..650cf825b46f 100644
>--- a/drivers/gpu/drm/xe/abi/guc_actions_abi.h
>+++ b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
>@@ -144,6 +144,7 @@ enum xe_guc_action {
> 	XE_GUC_ACTION_NOTIFY_MULTI_QUEUE_CONTEXT_CGP_SYNC_DONE = 0x4604,
> 	XE_GUC_ACTION_NOTIFY_MULTI_QUEUE_CGP_CONTEXT_ERROR = 0x4605,
> 	XE_GUC_ACTION_NOTIFY_CONTEXT_INVALID_SEMAPHORE_INSTRUCTION_FIELD = 0x460B,
>+	XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR = 0x460C,
> 	XE_GUC_ACTION_CLIENT_SOFT_RESET = 0x5507,
> 	XE_GUC_ACTION_SET_ENG_UTIL_BUFF = 0x550A,
> 	XE_GUC_ACTION_SET_DEVICE_ENGINE_ACTIVITY_BUFFER = 0x550C,
>@@ -286,4 +287,20 @@ enum xe_guc_g2g_type {
> /* invalid type for XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR */
> #define XE_GUC_CAT_ERR_TYPE_INVALID 0xdeadbeef
>
>+/*
>+ * XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR message layout:
>+ * msg[0]=ErrorType, msg[1]=ErrorContextIndex
>+ */
>+#define XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR_DATA_LEN 2
>+
>+/* Values for XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR ErrorType */
>+enum xe_guc_ctx_fatal_error_type {
>+	/*
>+	 * Watchdog timeout error in a multi-queue context with more than one
>+	 * active queue. ErrorContextIndex is the primary (Q0) context of the
>+	 * multi-queue group.
>+	 */
>+	XE_GUC_CTX_FATAL_ERR_TYPE_MULTI_QUEUE_WATCHDOG_TIMEOUT = 0x1,
>+};
>+
> #endif
>diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
>index d6fa69f154b3..c3409b50b736 100644
>--- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
>+++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
>@@ -176,6 +176,12 @@ enum  {
>  *      from the CSB. If the check fails, the GuC removes the context, marks it
>  *      as not runnable and notifies the driver via G2H message
>  *      GUC_ACTION_GUC2HOST_CONTEXT_INVALID_SEMAPHORE_INSTRUCTION_FIELD.
>+ *
>+ * _`GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION` : 0x400B
>+ *      Enable the GuC to send a GUC_ACTION_GUC2HOST_CONTEXT_FATAL_ERROR G2H
>+ *      when a context encounters a fatal error and cannot continue to run,
>+ *      instead of resetting the engine on its own. The GuC will not modify the
>+ *      erroring context's state.
>  */
>
> #define GUC_KLV_OPT_IN_FEATURE_EXT_CAT_ERR_TYPE_KEY 0x4001
>@@ -190,6 +196,9 @@ enum  {
> #define GUC_KLV_OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK_KEY 0x400A
> #define GUC_KLV_OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK_LEN 0u
>
>+#define GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION_KEY 0x400B
>+#define GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION_LEN 0u
>+
> /**
>  * DOC: GuC Scheduling Policies KLVs
>  *
>diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
>index 220103877413..753fbf6a2ef2 100644
>--- a/drivers/gpu/drm/xe/xe_guc.c
>+++ b/drivers/gpu/drm/xe/xe_guc.c
>@@ -677,6 +677,16 @@ int xe_guc_opt_in_features_enable(struct xe_guc *guc)
> 	    guc_to_gt(guc)->info.has_sem64)
> 		klvs[count++] = PREP_GUC_KLV_TAG(OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK);
>
>+	/*
>+	 * The context fatal error notification opt-in was added in GuC
>+	 * v70.84.0, which maps to compatibility version v1.47.0. Only
>+	 * multi-queue contexts can report a fatal error, so skip GTs without
>+	 * them.
>+	 */
>+	if (xe_gt_has_multi_queue(guc_to_gt(guc)) &&
>+	    GUC_SUBMIT_VER(guc) >= MAKE_GUC_VER(1, 47, 0))
>+		klvs[count++] = PREP_GUC_KLV_TAG(OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION);
>+
> 	if (count) {
> 		xe_assert(xe, count <= OPT_IN_MAX_DWORDS);
>
>diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
>index 121955ac4abf..5ca1a8c5c213 100644
>--- a/drivers/gpu/drm/xe/xe_guc_ct.c
>+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
>@@ -1913,6 +1913,10 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
> 		ret = xe_guc_context_invalid_semaphore_instruction_field_handler(guc, payload,
> 										 adj_len);
> 		break;
>+	case XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR:
>+		ret = xe_guc_exec_queue_context_fatal_error_handler(guc, payload,
>+								    adj_len);
>+		break;
> 	default:
> 		xe_gt_err(gt, "unexpected G2H action 0x%04x\n", action);
> 	}
>diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>index a92d99026191..6e5e168cfcab 100644
>--- a/drivers/gpu/drm/xe/xe_guc_submit.c
>+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
>@@ -3761,6 +3761,56 @@ int xe_guc_exec_queue_cgp_context_error_handler(struct xe_guc *guc, u32 *msg,
> 	return 0;
> }
>
>+/**
>+ * xe_guc_exec_queue_context_fatal_error_handler - Context fatal error handler
>+ * @guc: guc
>+ * @msg: message from GuC
>+ * @len: length of message
>+ *
>+ * Handle a GuC notification that a context hit a fatal error. Unlike an
>+ * engine reset, the GuC leaves the context running on the hardware.
>+ *
>+ * Return: 0 on success, -EPROTO for malformed messages.
>+ */
>+int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u32 *msg,
>+						  u32 len)
>+{
>+	struct xe_gt *gt = guc_to_gt(guc);
>+	struct xe_exec_queue *q;
>+	u32 type, guc_id;
>+
>+	if (unlikely(len < XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR_DATA_LEN))
>+		return -EPROTO;
>+
>+	type = msg[0];
>+	guc_id = msg[1];
>+
>+	/* Other types are reserved for future use and must be ignored */
>+	if (type != XE_GUC_CTX_FATAL_ERR_TYPE_MULTI_QUEUE_WATCHDOG_TIMEOUT)
>+		return 0;
>+
>+	q = g2h_exec_queue_lookup(guc, guc_id);
>+	if (unlikely(!q))
>+		return -EPROTO;
>+
>+	if (unlikely(!xe_exec_queue_is_multi_queue_primary(q))) {
>+		xe_gt_err(gt, "Context fatal error: guc_id=%d is not a multi-queue primary",
>+			  guc_id);
>+		return -EPROTO;
>+	}
>+
>+	xe_gt_info(gt,
>+		   "Context fatal error: multi-queue watchdog timeout, class=%s, logical_mask=0x%x, guc_id=%d",
>+		   xe_hw_engine_class_to_str(q->class), q->logical_mask, guc_id);
>+
>+	trace_xe_exec_queue_context_fatal_error(q);
>+
>+	/* Still on the HW: the timeout handler takes it off before fences signal */
>+	xe_guc_exec_queue_reset_trigger_cleanup(q);
>+
>+	return 0;
>+}
>+
> /**
>  * xe_guc_exec_queue_cgp_sync_done_handler - CGP synchronization done handler
>  * @guc: guc
>diff --git a/drivers/gpu/drm/xe/xe_guc_submit.h b/drivers/gpu/drm/xe/xe_guc_submit.h
>index 3739215dfb0b..b344a12714db 100644
>--- a/drivers/gpu/drm/xe/xe_guc_submit.h
>+++ b/drivers/gpu/drm/xe/xe_guc_submit.h
>@@ -43,6 +43,8 @@ int xe_guc_exec_queue_cgp_context_error_handler(struct xe_guc *guc, u32 *msg,
> 						u32 len);
> int xe_guc_context_invalid_semaphore_instruction_field_handler(struct xe_guc *guc,
> 							       u32 *msg, u32 len);
>+int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u32 *msg,
>+						  u32 len);
>
> struct xe_guc_submit_exec_queue_snapshot *
> xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q);
>diff --git a/drivers/gpu/drm/xe/xe_trace.h b/drivers/gpu/drm/xe/xe_trace.h
>index e52054eccc8d..6437e36cf7c1 100644
>--- a/drivers/gpu/drm/xe/xe_trace.h
>+++ b/drivers/gpu/drm/xe/xe_trace.h
>@@ -228,6 +228,11 @@ DEFINE_EVENT(xe_exec_queue, xe_guc_invalid_semaphore_instruction_field,
> 	     TP_ARGS(q)
> );
>
>+DEFINE_EVENT(xe_exec_queue, xe_exec_queue_context_fatal_error,
>+	     TP_PROTO(struct xe_exec_queue *q),
>+	     TP_ARGS(q)
>+);
>+
> DEFINE_EVENT(xe_exec_queue, xe_exec_queue_stop,
> 	     TP_PROTO(struct xe_exec_queue *q),
> 	     TP_ARGS(q)
>-- 
>2.46.0
>
