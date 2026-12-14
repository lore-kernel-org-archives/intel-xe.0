Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A7B606A329
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 13:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Iwr5z+Va
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D5DD10F58C;
	Mon, 14 Dec 2026 13:07:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7775910F458
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 13:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797253644; x=1828789644;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=ZaoCgHlP+vndaLtYxOWFzQj1SlRlxI0GjBOECdO0Q5k=;
 b=Iwr5z+VamXPgn6zDXCcPD/9Ai9mb+zCSjW1nidrnqr/xc2DXuYNvt1k/
 XDzLi3Bj2uGKnsBGDTCrx2cs1QOaoT2nP5gebb13AhC+TNQwkpanbHlbu
 eVu85bQYChHC/f5GkGQSxFzWv2G0qaOJuY+v1aWvkkclrocFNeQt4nZBv
 YaaUK5fH8hyN770ztMJOvGTD5ki+LetbiMJ8Vdt57NBLoMvtIkgcdtAZW
 sr2iCDdej0qSqVVAmz/6Y+i5oVtJU2ZrufLCm2m7qZHeVwEmhCWumiesB
 mGkZTvld50zdHGjJfAW5KRmpGxx6jtNIyOqX6FPniYu3m7tHwK4sFLVdR A==;
X-CSE-ConnectionGUID: 2Zg9NU0fROuC6ISLZ0OeDg==
X-CSE-MsgGUID: A6v2heSAQM2U9BTMvHfOJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6210724"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6210724"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:07:24 -0800
X-CSE-ConnectionGUID: 6vHE5/xWRoyXnCi7ZsGqwg==
X-CSE-MsgGUID: dlDHCpV0SD2x4gntP+R6OA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16828339"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:07:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:07:22 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 05:07:22 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.18) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:07:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SRE0gdPAfhdkZUUanWlBbKfmUTqaCnfFjTrF0+mCeDL6Agx4H0WpkUyUUE7DFhL/ulwaUhkDxtB8ET/hza+5bwLplQhDFd+ZAjeygeoQv2h6l8sVbWOAaTJ2mmOToNaf0iRRU9dvbMq8sE0TeVxE6BFaZLmBRd/j/6E4lui8DiNJUc8Lv7ZJsF+wOvggdmNHBbc9X5OVV9REOXcmVKxIujk4durEfT9toEd9p/36ovqFYL/QvzIVcJkHNHlk+SZPZgJ514Mtu7D2wzRWUMgLRWzB9wbhDL5vN2w01DdD0oj4JdO6OjLpVIwJTA7pqT3dWF5XXseEohhMsFyqiZJVXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZaoCgHlP+vndaLtYxOWFzQj1SlRlxI0GjBOECdO0Q5k=;
 b=ndspx/0XL4WOrNE7m2KsiZDUkqoUfzUO4mC9TfkGIQ24/1lylAuyw0FCP8epN7kaobcS4s5Ojoma8Bylcj3KNpvEg6o9yL6hAAL66mScp2lKYoRLdVMOoca6PtLGWtOJDZs0i5QMHKeEeWATAiVoOjfL5sSvVxkL9yx5zsXp7nVNgt67OQ2+00V3Wz6GXrhJ1CAkcuB6sZX9/eX/lDYxkhTKd+tUIGpat8SRtbge+/2d2GmlqFzlp8pFHhRlZx19lq2qRZVQ2ktiGW+fZclTnw+xI6GwjjlSO7QiVJkaoXT+fyDsaMRmRg8ci9Ar5lLV33mnItmRLGWJlDaoCiVJwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4905.namprd11.prod.outlook.com (2603:10b6:806:117::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 13:07:16 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 13:07:16 +0000
Date: Mon, 14 Dec 2026 14:07:07 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 4/7] drm/xe/abi: Add PF2VF_OFFLINE_PAGE relay action
 definitions
Message-ID: <20261214130707.6ips4k4ruvtbnywc@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-5-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211101318.3556727-5-lukasz.laguna@intel.com>
X-ClientProxiedBy: DU2PR04CA0218.eurprd04.prod.outlook.com
 (2603:10a6:10:2b1::13) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4905:EE_
X-MS-Office365-Filtering-Correlation-Id: 304c0864-68b3-4154-e84e-08df59e32d20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|6133799003|261022105027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: b8GkT3BrF4JDAbSpqGjlcSZYj5Q0MAwetLf1Hu1sfksU9/K0gZmd0bvH7YR2r7o8BcRzYT/NcZntTNidaAAsTlZqcHs+deYxOhwM/3j8OFEhj5/M7VKRiNzXItq9Q1dqZXPPQunoLb1p8xkvmAbgK5Q4EaXf8h507tfiJf9LdIS/MkAbMgWpoPQ1K3s39+J9n7XXTj2OZKMsekM1+R4g5kHv5PtEeUMtEWzCnOL1XPvilxDUwhGKZV1HiiTcxhSdWa+e/wXqvR50pNHqKIhN8xZ0kd+E40FcOz3tDRx7uBB5hl6yVLyKwMwGkd5OI4OmknmTSu2bHZkI2VQ4I5z/kE4NbOe5w4yqMESSe/vL/XDMToFGp1S9qYnc7YzSPQI8UotE0WZoqBV3RVfurbIzUhLDcSV6TPT1eQglXc2kNqHlW9FGOdBS/lwew/WoNUxSR6GUb8drXojvIYSG7eJoIdi7rh1KfwODb6NcM/buvAyt277g7qWt9TFt7yCGSuh2q6ZgsFvOFkaCMnehqmOyN/1TlqayFnJODmHPVGRWoghCZU40+sbrCmUzJ/ZoLNXUAHaNuI4AalwEgyGee/5Do4BfBjM5ahFRMLNBTJz0QMz/fW7dY+jupLo3zXqxR8mSCIRTGfeVVJJmBsU/UncoyuGIhsAHzIbFgluSiCuWSpU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(261022105027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SURMdnNLZjdGbENBeTQya1FoMG9wUTJqeTRXVEthNjJGai80eXplMEE1USs5?=
 =?utf-8?B?eG1Qdjd3QlpxUnB2MFIzbEN3R1pXcFJqWlVHYXk0TzNjRFhVT3c1YjBlMHdt?=
 =?utf-8?B?dUt4VFg4OEhxY241Vm1ObUZHbWpYN1VGRGlmOEYrNDYyckRpVnlaaVQ1aXdY?=
 =?utf-8?B?bFpZV3NKY1JYN2VJSzhSS0ZDaUdvSE9kdk5KWlRMR2ZKNjhVUDMxdk9Ca3N2?=
 =?utf-8?B?dmw5RmVXRG1oZ0VxL1hFNjRSd1ZUcEo1bnpmYzlLejlORmJYaFdrVm1mdUdJ?=
 =?utf-8?B?ekYrbFFNeUJ2S2NTMkgySnNpYmVwTjltYmVMeWE5NlFJSXpleVFaS0dtZjdK?=
 =?utf-8?B?L0R2RTRrR1NCR0N2REk3SjVLV0ZYZkRYSkVMV2YvOG1uTTJHLy85NCtNUURZ?=
 =?utf-8?B?a2trYkIvcnNXQnU4UmdPVkZvQ3hzWGhRYzBER1ZyamVvdGMxR0JmMkFwYTJv?=
 =?utf-8?B?VnYyOEpYdmpkZG51ZHh4NE83YnBZd1ZXWjhrKzhua21wMlAvdlR4dys5MFpz?=
 =?utf-8?B?N2JzY0hiUzdHc05YbTI4QzZuZ1BFRHlzcXd2VVJpU2xCbGJ3NndYRWxiWGcv?=
 =?utf-8?B?a2t1anR4M3h2Q2VscGRUdGtOam1GQkNIWlBMRTI5VWFkUGxWTU5Ha0FMOFlR?=
 =?utf-8?B?OG41TkE2bk1ITE1YNHdzY1dYRkxZSWlLbmg1ZXJhRjBqbTdPYXY4R1hTaTU2?=
 =?utf-8?B?dG5FR1dsV2VjQzJQVlRseDVuV1p4Zmh3ZnZrMlRYM0lqejl1c2FmY0xja0d5?=
 =?utf-8?B?UHhRUzBCem41REVrblMrdVJ1dnJtckhmVXlxMTVGUTFWQVIvaU9xS2R4MXlU?=
 =?utf-8?B?ckl1V3J3K0VqK0JCNWdWUEtKbVRJY2lFVEVoOTE4OW50ZFV0Y2ZrdEtLall6?=
 =?utf-8?B?aGVWYlBYQmJtZlVPSzhzeTd2ank2TXFaai9OVGhwRzFMZGJMT1FrT1pGMEpq?=
 =?utf-8?B?WUxCR2lQa3RjVDBxSW5IYUM2UGo0K3NEd3EzcjZ6RUdLSjR6a0FWMk1KMis0?=
 =?utf-8?B?dDlMdFZFWlJCeDlxUEVyYkUxbThQRnJuUldVdjNKYVV6Rmx5cW42QXliR3gv?=
 =?utf-8?B?OVJnVU1MdXREdGdPVUZpdCs4UThFaEdFRmJmaTBLVkNNQzZBVnJqSVZnTXcr?=
 =?utf-8?B?V1NaY2xYOWViengyMG5selBxRjJIUkVYbHYrdjlrU1ZUdE9wZ0lsa1V3WHcy?=
 =?utf-8?B?RTlqSUkvd2dNUVNVRzN1SG1DbzdUNUVsV0hrTWVCdDhZR2JDbXdKN20xVm45?=
 =?utf-8?B?YURtcW9aQ2lwRnVnSllMOUcvVGNEK0VRTllaWGYrTGkwUWM3a0FiTEFSc2M3?=
 =?utf-8?B?OUM2MWptZm42aU16aVJHbTBIZnpBVEtVajRtRml5dkpFRHl6OEQ2WS91QlhX?=
 =?utf-8?B?Uk9wNHpNSFdXY3UvY0lYWEppdk5QOFRIWXFGUWJTYmpRaEZ2N0JQRDljTzUw?=
 =?utf-8?B?c1VsbXg4eUVlcHpMMmg0dmo3S2dSa2pQWTB5STBjNXY2M0V2QWpxKy9lbmo2?=
 =?utf-8?B?S25EWU9YMWo0YzNGcHdyMEJNTDYyRVZCMkgrTjF6eGFvMmRaWHRPbm4wUTZD?=
 =?utf-8?B?SHlHcGZTSWRxL0FFR0xUc005OFdGR05za3g5MVVwcTB5UzFwODFLSFJtdFhy?=
 =?utf-8?B?eHJwVW45UWhtUXBKWkJ2TXgramFCampmRW9hWk02TzlBQWdRZ0RkMkhjNUZn?=
 =?utf-8?B?WEdkc3hZbmdLREtrdEFTQmZQUE5ZMW9KWXQ5cFkvN00yNWkvVWdvelhXMFlx?=
 =?utf-8?B?eTE3L1A0L0NyaGI4TGhSYjkyaGJ0N3cyNkdBcjFYSVN5ZmdzWHJJd3Bvb2Vv?=
 =?utf-8?B?R3dWRVI0SjEvYWRPTytOTGVjcml5UjVKSnBLYXRldFB3SEhoa1VWVFVXbnV5?=
 =?utf-8?B?ajVzUVZqNE1qaHlmdThyMTRwYnkvTE9mM2N0cjRFYmpIa2pKVk94cUwxZFlx?=
 =?utf-8?B?cFFuNWR2NTBPSHoyZXdFM1IrVnJxM0lTWlpZTVNNa0hIeTFSRlM3WFpMUGdn?=
 =?utf-8?B?RXdlK1YvejB4cnBRRWl4bXdORHZNWUZqWTBkbEtBbjd3Ync2c05XTjR6NjdD?=
 =?utf-8?B?REdxV3lKR1J3MGFGcmJtVmpsdW9kZHhaQWswdUJhMHdYOEF1ZUNGbC93Rzkz?=
 =?utf-8?B?WEZtdzRQcmRNeHVRT0NITmIwY3NXSStaUzNxcGw3VUkvUDB3S25VUTBuOCsz?=
 =?utf-8?B?QWtNSUVzZVJXdms0YkQ2V25pbE0wU2s2ZXhnSXVLNHpoNU1nMlBwbEUvWDhX?=
 =?utf-8?B?WENEZURZUnBwSWlCcHdHT2lZUGd5ODBiUWRWSUFJRlplaWlmaDVwNkdWRnVK?=
 =?utf-8?B?WmpqMW1TOHFDQVhMclk3L2p5eG5ua3NGWDNNdkpnanlZWUcwcEpZSU82cGpW?=
 =?utf-8?Q?7fcYz5PbN/eYEj2c=3D?=
X-Exchange-RoutingPolicyChecked: luXP/Zg7O9hv4ePbLJ1Q8Dg1ACd4aY993wrd9eFZBD+AzvCsqAi4lzhrLNgprrZ03iqEjupIiLK9nJbYNRwFCmizWmTMvi2rx1Xh5NF/7ymawUvDv7a5TOCRwQi3kdsR8SglO5qTyMAoxlFzLrEMwowH6ANwlx8krSVW6LkpJY06vuEBloGVdGHCn/AGOlPRaAMuIVlYt9jSDI+yssFDh8mh8C3rqZ6ejzfsR+3eMgD5pDOQE5yzr1Ir/OWkTRH14VJYXHalkXsEDDqXtR93ddc/5F8vCALSZEJybObxv91f+X6/lyyScote1jUArDZ8HQvNkBOZHa8Aivu1346p8Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 304c0864-68b3-4154-e84e-08df59e32d20
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:07:16.0470 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XKREGg5WJTm63OJPrCy26/p4nLkjRP5YdoEy3Di/NZX9I3iNRgGf86BSp6YfaJaQKSOc4TKYpY1U8JtvzISXeHUrwqG1lt4QqhbE+G4oQRw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4905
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:35 +0100]:
> Add the PF2VF_OFFLINE_PAGE relay request, available from VF/PF ABI
> version 1.1, which allows the PF to notify the VF about a newly
> discovered bad page within its provisioned LMEM range. The VF replies
> with the page retirement status.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 80 +++++++++++++++++++
>  1 file changed, 80 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index 52a5357ff2fe..7cb4682e4dec 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -38,6 +38,7 @@
>   * The following actions are supported from VF/PF ABI version 1.1:
>   *
>   *  * `VF2PF_QUERY_BAD_PAGES`_
> + *  * `PF2VF_OFFLINE_PAGE`_
>   */
>  
>  /**
> @@ -260,6 +261,85 @@
>  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
>  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  
> +/**
> + * DOC: PF2VF_OFFLINE_PAGE
> + *
> + * This `Relay Message`_ is used by the PF to notify the VF about a newly
> + * discovered bad page within the LMEM range assigned to the VF.
> + *
> + * The PF driver shall use @TILE field to indicate which tile the bad page
> + * belongs to, and @VF_PFN field to indicate the bad page as a 0-based page
> + * offset within the LMEM range assigned to the VF on that tile. The @VF_PFN is
> + * always in 4K page units.
> + *
> + * The @FLAGS field is reserved for potential future use and shall be zero.
> + *
> + * In the response, the VF driver shall report the immediate @STATUS of the
> + * page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **FLAGS** - reserved (MBZ)                           |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE` = 0x0201     |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile                         |

Once again, as in the previous patch, I believe that the tile ID in this ABI definition doesn't make sense for the reasons I've already described.

> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA1 = MBZ                                                  |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the bad page (0-based offset     |
> + *  |   |       | within the LMEM range assigned to the VF)                    |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = **STATUS** - page retirement status                  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE		0x0201u
> +
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN		3u
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS		GUC_HXG_REQUEST_MSG_0_DATA0
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE		(0xfu << 28)
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_MBZ		(0xfffffffu << 0)
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn
> +
> +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
> +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
> +
> +/**
> + * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
> + *
> + * The page retirement status, as reported by the VF driver in
> + * `PF2VF_OFFLINE_PAGE`_:
> + *
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
> + *     retirement will be retried later
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED` = 2 - page retirement failed
> + *
> + * The status is only used by the PF driver for RAS statistics. Since the VF
> + * is not trusted, the PF driver shall not use it to drive any recovery
> + * decisions.
> + */
> +enum guc_relay_offline_page_status {
> +	GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED = 0,
> +	GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING = 1,
> +	GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED = 2,
> +};
> +
>  /**
>   * DOC: GuC Relay Debug Actions
>   *
> -- 
> 2.43.0
> 

-- 
