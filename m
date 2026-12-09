Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F37606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 21:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nmnqr8pm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3F5610E186;
	Wed,  9 Dec 2026 21:20:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5741A10E186
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 21:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796851231; x=1828387231;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=eGv+YAGti5c5Sp9ZtOYCFVgAnp34rVy3S86GvDtMguE=;
 b=Nmnqr8pms763t0HcIPuQE38er0FU3qMZ4mfKmfaly7PjIfZlI7Ha2aen
 LLXi+rx+oaWz29V57puAXa4APFxbZZlo+6a1XDHT8QeoMaoR8TVCYvR/K
 D98B2i/Mmwo2rM5obCAxpS9O1PoRq2BQenUoPet9pErgjK1E7TdDfX78Q
 xrwY2UmvX/59aS1+lavYI8fmeDebOREjBu/t9mgIzClAKXJ2onrMqi/4z
 HIR4TCeT4DOo6QPPj8oNWzqNDbTi5/4EzHX+ADhl2PyfxLt5byHkAVS3k
 5CX9xvirl2ugfn+GzZxoglGWLyZ5P7uw7Jtl5g22Z5+m/O9klqOpyHwph g==;
X-CSE-ConnectionGUID: 8a4b6/2/SxWOiJ4PZCwrLw==
X-CSE-MsgGUID: vm39BNUlSqqAYGFcrcFDcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="87919"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="87919"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:20:31 -0800
X-CSE-ConnectionGUID: qYqNSjgFQK6RePJg5Byi+w==
X-CSE-MsgGUID: 9MVnan4MRn67PQ/Oux21gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15422704"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:20:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:20:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:20:30 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.71) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:20:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXeWtzdHruOVnBcouShSnIFsDSWwzarRLdZx478tD+dpN3F2m+U6SbwgpwvVuwOX632Urd89VLgS46Rt8c4/hJQhoxElZ+I9CU8Gtb/x4wPzHmEMLrqShFy2qxyL5JpfMBCVN8Uw7cRYvAirC5WVO8kha3cC4vxqEa44cUzLSTrydblpHi6N8U6VLAmg063p4RL7iEdP/tcBSyIRZqV95j1zlxDrUsEhS39GKZDC4bM2wAvuOUaxEk4qexRJfwB7Plx0KqRhsDL3ANAAnlYhX6Mgdpbdz+b1KGvr/fyqwQpoyAu7vOQte8wC7+TKA6BPNnOsYAGXXx0/cLAyK8s5xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ks11r/NH+snMi5WTaQuk93ijPvyTB0CIb5CTzSmm+I0=;
 b=jTnqlkLS7lD4B1Tt4piw8FcrpqQnaBUqii6BV+k4k7a9P01fR6T0zhrLrxgKPSFCFpqgSZcKnzASAgHllHSOfTMPzJyMBe5DKb5s9TOQ2mPzCOq2MKEN+Eu3dQ7or10xy40StTTEnhDpjHF2kUAq7huwGloxpzxKAiffauGhRBpONaSJ6cGukIrK7wbiB6iMT34OLl3k6iQu8dKOs9cZZ9ge3Doyr1KTE+fw6TGgmFG1zpBJ31elrcAbW7QMw6GXWEXskBGU7nXAp09aXFjwXJKws4ubPUx8YDGECUDb4eRIGQYEbCP0ZPf2ElotiYC7XCeQg0Y5ijA4XIBWKOV++Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB5917.namprd11.prod.outlook.com (2603:10b6:a03:42b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:20:26 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:20:26 +0000
Date: Wed, 9 Dec 2026 13:20:24 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Niranjana Vishwanathapura
 <niranjana.vishwanathapura@intel.com>
Subject: Re: [PATCH v7] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
Message-ID: <axnGGC+ZbZc3qM5/@gsse-cloud1.jf.intel.com>
References: <20261208092705.530717-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208092705.530717-1-krishnaiah.bommu@intel.com>
X-ClientProxiedBy: MW4PR04CA0162.namprd04.prod.outlook.com
 (2603:10b6:303:85::17) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB5917:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e1fb1f8-e097-4d3b-21fb-08df563a3e66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|56012099006|10067099003|261022075727099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: RU7mTjn5qVhWtYwakeRQ24bChw7+B+O/CRTYKpiBEFQeBApZJ3jy5W45qjAv8BA65N6PuBNb6BPEcWSM7RZaxa9RWgmV3duFqJC1BAMhg96LRK5VH0XvSTq9oen0v9TqngouCSElXdDugxJXxT5FN9JFloMS6ktMVuH0WxOfu1X1X7DR0fDqQgzFkWiAK53LjbGhljygPwuboOkyv9+lo/3DUjR7Fkz0/uCM/OytbGEv9nHKTeCQ0q24AH6uXfLPsP17t5Xgk2WUJulh9GJ55pGVS0shktCVOf0ideyMbFhYfYZSU3o1B9ZuuGPM+ZvqijMXj3d0z+xoyBGK0XcRPkVR2QdY0qagIO8EitQUKmbU2SqSSiGIsHpQ1EiJzH14ONws4r2H/6UhEukbovFUy+sQl3sFWt9sHeU7lL68qcSFAVbAYMBnaX6LIJgriK5Q1y9Ua4bw0RsfPoQFVtgZhCN71Jeh5aiElRODxSs5xlYafZgEg4kRAG9tCVCtKiP3XTTmezZk4Ac6K4exJ71/R4f/lX0fhs8+7BV0CeZmfqZjGLQ2+/DDqw9sEwAMx+lKX/eFBqDoKZbqN+Me7zRgHTnMxK3TVTz0Szv5PtZbKlFk8o5V6MFyDfdCR+wgNC+7Oms5PUZ1VBv1sgvo/Tx79/IZZ5XWtGxONXSr5MgiWkg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jSVQpqRU6uFXsEltKbg+h2AcXQLGV4U/XL5nBynUFUJw2x9FRlLzk7l8FKzR?=
 =?us-ascii?Q?58g36uQF38kUkpF4AivHA11kz0Ph8O51QkBUg8kl+xTamcFcSw7PG084ph7j?=
 =?us-ascii?Q?OFBmDfIZjd0FyPsG9ysFu0LrnwQAR05jMeu9ES4u7qu0qQ3XHVY6MIgszJMn?=
 =?us-ascii?Q?6ugXyYj7x85z/NsLiD4uM1TG4ABRrgJ6V01BTYe/7n34KDKUa4nxgjB3Oy1u?=
 =?us-ascii?Q?7qBjEo6L6JxHAndU4uK/uXksasTme6OvqVXdQxnFQi86sZqF7DoY2G5F0cV8?=
 =?us-ascii?Q?V6YsUo8ZPIBgLpYHFghfjeuECL5xQXx8cYD91/1N5dUMjmx/T7AbAZkRi3VL?=
 =?us-ascii?Q?R/OG/pvhq4zXNDBsxF7vSzy/0yT4ZRwznSHLpUKeCkoz2LS1Jczgc5eb67il?=
 =?us-ascii?Q?xsKNC2bsqep1T3i7biRsxVgajdGPkKI3H5ZOtgCjGkbJ0wYXeCBPYrXI2XK+?=
 =?us-ascii?Q?IP++Vy8w9+c2hcOreQrH2/zqJSOcpCPLIa1c9ZSEz+OetdWQ5yWtPSxh7F4Q?=
 =?us-ascii?Q?/Ph42o3R/CfzMpuYh3HhTBOL3IudJmYkNNWyW+65v432jnuAjHLSjGRCOfva?=
 =?us-ascii?Q?L+6wz+chOuDdzS5uGCd59ZcH8EoXSSegsdz/aFboAOowm4C4kudFR/zypzcV?=
 =?us-ascii?Q?1QyjT7wXgB37YE41p44VhndUFWc5iMVHA9HrIKlwqw2Ti4bbp7V2snZ2ssTh?=
 =?us-ascii?Q?7UzSIVvp+YJNmhghDdB0bJyAqQvxtHyuIehEvd83x4OkzuY/JUpqhH5i9/xZ?=
 =?us-ascii?Q?rbiSKRtRZd7LaDRBvFBXcZI0ANqgnWIS+AyTOxMQwSREtkbU5Oau3rPdMKrr?=
 =?us-ascii?Q?XY6HJ3eEFeRwaTPGm29Cypj5OLu/AyJq0cH4zKhcwi0z2eC69VZGFOiD18iT?=
 =?us-ascii?Q?4NkZcPbrCkN/UlIRaTqj1FGevhS+ESlZjOjRV6a7NHiki5qK5NMQ3aHotHH0?=
 =?us-ascii?Q?uBeBq9S4GjXt8XQ2sVHe/XnRyaQtc4ik1h5fXcCjkpOOsSFKBH9HfyQVp86+?=
 =?us-ascii?Q?dJNgCiburq/o7yTaHDfbu2hDpDP0le+0D7ZZBhrY3Zu5/qh8fNLME5QjbOmT?=
 =?us-ascii?Q?oXOaPrcbvXsun45OzhkOeai9JU7vG9wmxhnVTvBKXJjER96l/A/8NTbJm1+1?=
 =?us-ascii?Q?icnldVVuI4hCCRZJ/gwLpCF4tlplachASXmJz7uWo36JCt5sYES2SzgwojRA?=
 =?us-ascii?Q?aOx48ldVls4HVb+VS8q2LVwdBTMfIEn0tpJPy9rLNxm0Cz8DQD5gRIUw+nQt?=
 =?us-ascii?Q?ttHreVkBik0xohQMcIXdOC7PVGAQZADvTtjdYUyqU9ix3qWANu5FuFlRnbjG?=
 =?us-ascii?Q?c/Hr+aO5hQkY1u5EMdOZT6CYp0OUdlZOHU9s189pq8MvVOeC36aayoWKmxY/?=
 =?us-ascii?Q?2jtCIoBkjt7pHZ6tKlzJUQesg1LTg5RIqS55q1ttNncbgr4NOzQsjeWE9b1b?=
 =?us-ascii?Q?qWZRtDFxFJgqwkgnL3oMGBfuW1lKuL245ApRNIZEemTrLhHP68Dao0ntb9V5?=
 =?us-ascii?Q?uRpKqAH48KiIO36TWEs9cOC6+YTXaGYIg3GlhRX5cHpUItvFzPbGUaiYfhyr?=
 =?us-ascii?Q?Wi0V5yLU9KMnPkHnGOfsWtrLPk7qdIUQJ8hRCafE72GPT9GWAgsks6/Ru2jh?=
 =?us-ascii?Q?F8XSYBQnhWROIBJkFdef+1HUvpHRb+ghSivJG2ys21dLkRQjGfqUalM7LA+9?=
 =?us-ascii?Q?wMzBk6vHcv/eb6pb3dcPj2TujwdCxmZD4r76L+De9mwBvXMgVzG1AHKlPas1?=
 =?us-ascii?Q?i2d+ifuxjA=3D=3D?=
X-Exchange-RoutingPolicyChecked: CyjoqMFG30eQhQd8Moy8S7jBGiX7OQMIVtafEtNdTQlBGG1ndUMP5rLtUj19uXucV8T07uqR7jzUzxq4bytHnQdxWT29AJZPbcrrAJMEtua3fNV9nlYzDxqi5xfC821seu0oMmb+LPwI3EzmwyQzP+Ha9eD2XjWQJGljKpS7bY9XIQLDxaVd0YuJnetb23ENzgKHf2HyoIYT+YroIlja2F81SctR7Tac7ed/GLKwJAQiVqkI/qIjSCAZTSJdfwM8/KzP6hfj62Tr1wdl28n6dw8kN8HUuLu10iWzEFLXwc5TlMKNsAdMk3g3GwwblvaHmNSUX92FZfBbeHFvbriTZA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e1fb1f8-e097-4d3b-21fb-08df563a3e66
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:20:26.7192 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KnbnsJ+NOofzrvOL0XTbPkvq2jH7V7Abi+9aPQxztF83ukXv0KB8mcplXecibYL14oWEuYRIfIKTu7nzJQ+ARQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5917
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

On Tue, Dec 08, 2026 at 02:57:05PM +0530, Bommu Krishnaiah wrote:
> hw_engine_group_resume_lr_jobs_func() calls resume() on every queue with
> lr.suspended set without checking that the queue's suspend has
> completed. resume() requires the suspend to be done and asserts that
> suspend_pending is clear unless the queue is killed, banned or wedged,
> so a queue that still has a suspend in flight when the worker runs trips
> it:
> 
>   Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!
>   WARNING: drivers/gpu/drm/xe/xe_guc_submit.c at __guc_exec_queue_resume
>   Workqueue: xe-resume-lr-jobs-wq hw_engine_group_resume_lr_jobs_func
> 
> This is hit around a GT reset: a SUSPEND queued while GuC submission is
> stopped cannot run, yet the wait for it returns early.

I do seee the problem but I don't think 100+ lines is the right fix. How
about this?

This should make the 'suspend_wait_*' calls wait for the GT reset to
stop the queue + remove pending suspend message.

Can you give this a try?

Matt

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 179e1657a0fe..a45230516e83 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2549,8 +2549,7 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
         * case and the queue is torn down asynchronously.
         */
 #define WAIT_COND \
-       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
-        xe_guc_read_stopped(guc))
+       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))

 retry:
        if (blocking) {
@@ -2745,6 +2744,7 @@ static const struct xe_exec_queue_ops guc_exec_queue_ops = {
 static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 {
        struct xe_gpu_scheduler *sched = &q->guc->sched;
+       struct xe_sched_msg *msg = q->guc->static_msgs + STATIC_MSG_SUSPEND;
        bool do_destroy = false;

        /* Stop scheduling + flush any DRM scheduler operations */
@@ -2756,6 +2756,11 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
                        do_destroy = true;
        }
        xe_sched_msg_lock(sched);
+       if (!list_empty(&msg->link)) {
+               list_del_init(&msg->link);
+               if (msg->opcode & MSG_PM_REF)
+                       xe_pm_runtime_put(guc_to_xe(guc));
+       }
        if (q->guc->suspend_pending) {
                set_exec_queue_suspended(q);
                suspend_fence_signal(q);


> 
> Make the worker wait for the suspend, sitting out the reset with a
> bounded wait, then always resume. If a reset left an earlier RESUME
> queued, cancel the SUSPEND that never ran instead of queueing a second
> RESUME.
> 
> Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
> Assisted-by: LLM
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
> Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_exec_queue_types.h |   4 +
>  drivers/gpu/drm/xe/xe_guc_submit.c       | 136 ++++++++++++++++++-----
>  drivers/gpu/drm/xe/xe_guc_types.h        |   7 ++
>  drivers/gpu/drm/xe/xe_hw_engine_group.c  |  11 +-
>  4 files changed, 131 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> index 44a41ddc7a05..601b11617510 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
> +++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> @@ -337,6 +337,10 @@ struct xe_exec_queue_ops {
>  	 * different process than the caller: a signal to the caller must not
>  	 * abandon the wait, which would leave the other process's queue
>  	 * suspended forever (cross-process DoS). A timeout bans like suspend_wait.
> +	 * Unlike @suspend_wait it does not return early while the GuC is stopped
> +	 * for a GT reset, as the suspend has not run yet in that case. The wait
> +	 * gives up, banning the queue, if the device is wedged or the GuC stays
> +	 * stopped for too long, and returns once the queue is banned or wedged.
>  	 */
>  	int (*suspend_wait_blocking)(struct xe_exec_queue *q);
>  	/**
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index 2eb2e9ca3464..86eccc9f46c5 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -319,6 +319,8 @@ int xe_guc_submit_init(struct xe_guc *guc)
>  	if (err)
>  		return err;
>  
> +	spin_lock_init(&guc->submission_state.stopped_lock);
> +
>  	err = guc_id_mgr_init(guc);
>  	if (err)
>  		return err;
> @@ -2473,10 +2475,26 @@ static bool __guc_exec_queue_resume(struct xe_exec_queue *q)
>  	xe_gt_assert(guc_to_gt(guc), ge->suspend_count > 0);
>  	last = (--ge->suspend_count == 0);
>  	if (last) {
> -		bool added = guc_exec_queue_try_add_msg(q, msg, RESUME);
> +		struct xe_sched_msg *smsg = ge->static_msgs + STATIC_MSG_SUSPEND;
> +		bool cancelled = false;
> +
> +		/* A SUSPEND trapped by a GT reset stop never ran, so cancel it. */
> +		if (!list_empty(&smsg->link)) {
> +			list_del_init(&smsg->link);
> +			if (smsg->opcode & MSG_PM_REF)
> +				xe_pm_runtime_put(guc_to_xe(guc));
> +			WRITE_ONCE(ge->suspend_pending, false);
> +			suspend_wait_wake(q);
> +			cancelled = true;
> +		}
> +
> +		/* The stop left the queue suspended, so a RESUME must still run. */
> +		if (!cancelled || list_empty(&msg->link)) {
> +			bool added = guc_exec_queue_try_add_msg(q, msg, RESUME);
>  
> -		/* slot must be free at 1->0 */
> -		xe_gt_assert(guc_to_gt(guc), added);
> +			/* slot must be free at 1->0 */
> +			xe_gt_assert(guc_to_gt(guc), added);
> +		}
>  	}
>  	xe_sched_msg_unlock(sched);
>  
> @@ -2544,12 +2562,13 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
>  	 * so suspend_pending stays set until teardown. The waiter that timed
>  	 * out is the caller, so no wake up is needed either.
>  	 *
> -	 * @q is the primary here; it owns the group's GuC context, so a failure
> -	 * to suspend it wedges the whole group. Ban and tear down the entire
> -	 * group in the multi-queue case.
> +	 * A failure to suspend a multi-queue queue wedges the whole group, so
> +	 * ban and tear down the entire group.
>  	 */
>  	if (xe_exec_queue_is_multi_queue(q)) {
>  		set_exec_queue_group_banned(q);
> +		/* @q may be off the group list while TDR stops its scheduler. */
> +		set_exec_queue_banned(q);
>  		xe_guc_exec_queue_group_trigger_cleanup(q);
>  	} else {
>  		set_exec_queue_banned(q);
> @@ -2557,11 +2576,81 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
>  	}
>  }
>  
> +/*
> + * A kill does not clear suspend_pending, the queue may still be running on the
> + * hardware, so exec_queue_killed() is what ends the wait in that case and the
> + * queue is torn down asynchronously.
> + */
> +#define WAIT_DONE \
> +	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
> +#define WAIT_COND (WAIT_DONE || xe_guc_read_stopped(guc))
> +
> +/*
> + * A banned or wedged queue is being torn down and resume() tolerates it with a
> + * pending suspend, so the blocking wait need not sit on it either.
> + */
> +#define WAIT_DONE_BLOCKING \
> +	(WAIT_DONE || exec_queue_banned(q) || exec_queue_wedged(q))
> +
> +/* Longest a blocking suspend wait sits out a GuC stopped for a reset. */
> +#define GUC_SUSPEND_STOPPED_MAX	(HZ * 30)
> +
> +/*
> + * Blocking wait that rides out GT resets. A SUSPEND queued while GuC submission
> + * is stopped cannot run, so a stop must not count as completion, and the time
> + * spent stopped is not charged against @timeout. Returns 0, so that the caller
> + * bans @q, if the device is wedged or the GuC has been stopped for
> + * GUC_SUSPEND_STOPPED_MAX since the reset began; that limit is per reset, not
> + * per queue.
> + */
> +static long guc_exec_queue_wait_suspend_unstopped(struct xe_exec_queue *q,
> +						  long timeout)
> +{
> +	struct xe_guc *guc = exec_queue_to_guc(q);
> +	struct xe_device *xe = guc_to_xe(guc);
> +	wait_queue_head_t *wq = IS_SRIOV_VF(xe) ? &guc->ct.wq : &q->guc->suspend_wait;
> +	long slice, ret;
> +
> +	while (timeout > 0) {
> +		unsigned long flags, since = 0;
> +		long left = 0;
> +		bool stopped;
> +
> +		/* Don't ban a queue that is already done or being torn down. */
> +		if (WAIT_DONE_BLOCKING)
> +			return 1;
> +
> +		spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
> +		stopped = xe_guc_read_stopped(guc);
> +		if (stopped)
> +			since = guc->submission_state.stopped_since;
> +		spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
> +
> +		slice = min_t(long, timeout, HZ / 4);
> +		if (stopped) {
> +			left = (long)(since + GUC_SUSPEND_STOPPED_MAX - jiffies);
> +			if (xe_wedged(xe) || left <= 0)
> +				return 0;
> +			slice = min_t(long, slice, left);
> +		}
> +
> +		ret = wait_event_timeout(*wq, WAIT_DONE_BLOCKING, slice);
> +		if (ret)
> +			return ret;
> +
> +		if (!stopped)
> +			timeout -= slice;
> +	}
> +
> +	return 0;
> +}
> +
>  /*
>   * Wait for @q's own suspend to complete: suspend_pending cleared, or the queue
> - * killed / GuC stopped. With @blocking, wait uninterruptibly and do not handle
> - * VF recovery (for callers that must complete on behalf of a possibly
> - * cross-process queue); otherwise wait interruptibly.
> + * killed / GuC stopped. With @blocking, wait uninterruptibly, do not handle VF
> + * recovery (for callers that must complete on behalf of a possibly
> + * cross-process queue) and do not treat a GuC stop as completion, see
> + * guc_exec_queue_wait_suspend_unstopped(). Otherwise wait interruptibly.
>   *
>   * Returns 0 on completion or -ETIME on timeout. Interruptible waits may also
>   * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS (aborted by a
> @@ -2587,22 +2676,9 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
>  	if (q->vm)
>  		timeout += msecs_to_jiffies(q->vm->preempt.min_run_period_ms);
>  
> -	/*
> -	 * A kill does not clear suspend_pending, the queue may still be running
> -	 * on the hardware, so exec_queue_killed() is what ends the wait in that
> -	 * case and the queue is torn down asynchronously.
> -	 */
> -#define WAIT_COND \
> -	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
> -	 xe_guc_read_stopped(guc))
> -
>  retry:
>  	if (blocking) {
> -		if (IS_SRIOV_VF(xe))
> -			ret = wait_event_timeout(guc->ct.wq, WAIT_COND, timeout);
> -		else
> -			ret = wait_event_timeout(q->guc->suspend_wait, WAIT_COND,
> -						 timeout);
> +		ret = guc_exec_queue_wait_suspend_unstopped(q, timeout);
>  	} else if (IS_SRIOV_VF(xe)) {
>  		ret = wait_event_interruptible_timeout(guc->ct.wq, WAIT_COND ||
>  						       vf_recovery(guc), timeout);
> @@ -2621,6 +2697,8 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
>  		goto retry;
>  
>  #undef WAIT_COND
> +#undef WAIT_DONE
> +#undef WAIT_DONE_BLOCKING
>  
>  	return ret < 0 ? ret : 0;
>  }
> @@ -2675,7 +2753,8 @@ static int guc_exec_queue_suspend_wait(struct xe_exec_queue *q)
>   * process (e.g. cleanup/undo paths). An interruptible wait could return
>   * -ERESTARTSYS if the calling task is signalled, leaving that queue suspended
>   * forever (cross-process DoS). VF recovery is deliberately not handled (no
> - * -EAGAIN) since a blocking caller cannot retry.
> + * -EAGAIN) since a blocking caller cannot retry. It also keeps waiting while
> + * the GuC is stopped, as the suspend has not run yet.
>   */
>  static int guc_exec_queue_suspend_wait_blocking(struct xe_exec_queue *q)
>  {
> @@ -2843,6 +2922,7 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
>  
>  static int guc_submit_reset_prepare(struct xe_guc *guc)
>  {
> +	unsigned long flags;
>  	int ret;
>  
>  	/*
> @@ -2852,7 +2932,11 @@ static int guc_submit_reset_prepare(struct xe_guc *guc)
>  	 * Atomic is not ideal, but it works to prevent against concurrent reset
>  	 * and releasing any TDRs waiting on guc->submission_state.stopped.
>  	 */
> +	spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
>  	ret = atomic_fetch_or(1, &guc->submission_state.stopped);
> +	if (!ret)
> +		guc->submission_state.stopped_since = jiffies;
> +	spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
>  	smp_wmb();
>  	wake_up_all(&guc->ct.wq);
>  
> @@ -3167,12 +3251,14 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
>  int xe_guc_submit_start(struct xe_guc *guc)
>  {
>  	struct xe_exec_queue *q;
> -	unsigned long index;
> +	unsigned long index, flags;
>  
>  	xe_gt_assert(guc_to_gt(guc), xe_guc_read_stopped(guc) == 1);
>  
>  	mutex_lock(&guc->submission_state.lock);
> +	spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
>  	atomic_dec(&guc->submission_state.stopped);
> +	spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
>  	xa_for_each(&guc->submission_state.exec_queue_lookup, index, q) {
>  		/* Prevent redundant attempts to start parallel queues */
>  		if (q->guc->id != index)
> diff --git a/drivers/gpu/drm/xe/xe_guc_types.h b/drivers/gpu/drm/xe/xe_guc_types.h
> index 6da43691e54c..9e179f8a4598 100644
> --- a/drivers/gpu/drm/xe/xe_guc_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_types.h
> @@ -85,6 +85,13 @@ struct xe_guc {
>  		struct xarray exec_queue_lookup;
>  		/** @submission_state.stopped: submissions are stopped */
>  		atomic_t stopped;
> +		/**
> +		 * @submission_state.stopped_lock: serializes changes of @stopped with
> +		 * @stopped_since, so that readers see a matching pair
> +		 */
> +		spinlock_t stopped_lock;
> +		/** @submission_state.stopped_since: jiffies when @stopped was set */
> +		unsigned long stopped_since;
>  		/**
>  		 * @submission_state.reset_blocked: reset attempts are blocked;
>  		 * blocking reset in order to delay it may be required if running
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe/xe_hw_engine_group.c
> index 418ff427ae30..fdbbd80a16e0 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
> @@ -44,6 +44,13 @@ hw_engine_group_resume_lr_jobs_func(struct work_struct *w)
>  		if (!READ_ONCE(q->lr.suspended))
>  			continue;
>  
> +		/*
> +		 * resume() needs the suspend to have completed. A failed wait
> +		 * bans the queue, which resume() tolerates, so ignore the result
> +		 * and always resume to keep the suspend counts balanced.
> +		 */
> +		q->ops->suspend_wait_blocking(q);
> +
>  		WRITE_ONCE(q->lr.suspended, false);
>  		q->ops->resume(q);
>  	}
> @@ -293,8 +300,8 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
>  	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
>  	 *    and triggers cleanup, so the queue is being torn down; or
>  	 *  - reset_status() is true: the queue was reset/killed/banned/wedged.
> -	 *    suspend_wait() can return success in this case via its killed/
> -	 *    stopped wait condition while suspend_pending is still set, and the
> +	 *    suspend_wait_blocking() can return success in this case via its
> +	 *    killed wait condition while suspend_pending is still set, and the
>  	 *    queue is being torn down anyway, so its state is resolved by
>  	 *    teardown rather than by a resume here.
>  	 * In either case leave the queue marked suspended.
> -- 
> 2.43.0
> 
