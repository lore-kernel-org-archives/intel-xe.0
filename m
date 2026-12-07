Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C97606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XE30VkI5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 428ED10F1F6;
	Mon,  7 Dec 2026 10:47:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D5E810F1E7
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640423; x=1828176423;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=gmAmgasnN1PeLqS3qyDzmybcBFV/uY39I7WjuYmeiPc=;
 b=XE30VkI5A30/lf8uolGjyY3jYdoemM79zPJJ5CofsTM8Dzuh5+61dQIt
 Pv4555CgcfeoC4wOAgTZNzaDo1EqKKmTLkg2XBQ2Sqo/TwMhFqeWb4V/Y
 dpNeLNoxjb91+uNtXEhMD+EuCHYnpAgaA3Aqa3z2Tfn1hkweVIqXR4jus
 UvUSd9ABz0q72QwoxsVzJdoaVZpisE4HERWBgu82KXWV1B2j7h+oBST0Y
 Gpi9aVWR33rSU5LOH/yVsDQjSwIZe9r7s+TXJ6LZdmvP/XhduFr/xcXXY
 13fRb3S2LEw/UXGTq+pW0R4W6riTR3Ap4fDMqbCvi0uQcJkhvz85aeZ3B Q==;
X-CSE-ConnectionGUID: Z1KNdeJ9TVCGax42iRUYvQ==
X-CSE-MsgGUID: 6SL18ppVSpe3wulT9sZU2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5470444"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5470444"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:03 -0800
X-CSE-ConnectionGUID: 2WCrp9vuSpedFcvcW0XD/w==
X-CSE-MsgGUID: 1Pk1h7zjS4SXj+UsNufbgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14479053"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:03 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:02 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xEdBMvUCFZBOr2zNJiuQ0wtIQixTWtVKj6pxC+sodF0tgbTk3rtzo2zIxbc77+z2V8reBDLaOkavSDO2000qrdBlFPIfVx1NDxfiKZVQdBsmN+2mGeW2mGRQzsxUZceJN55lxZNQNMt0GDUOVMc8bU894Kp+KPyxY/js9uz2vpEeXx6LF3RNLbJsPKUI8O9x9Kx0otZh1fcZqmsedz8ySu6cHFim4qRfqnmyiosSWtE8LeWDBj2O0Dylyj2QuqbObzldOqufS78oNhH9hFe0cfcZqhXykNKKe//VoPXPXj3c3azEsInM/PlWpvNWtWx9QqxRNURVFUfwS8ETDdhpTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmAmgasnN1PeLqS3qyDzmybcBFV/uY39I7WjuYmeiPc=;
 b=c9ovnlEE52QGU2EA/+soF+L0Jj5iYTxoVI0a3GBsW1khwKg0ZoFfxodiZPHarV+kVJB8C65O8G9sfD26OKgkmzPySLItE5cRpfCRIuZYkpLYmXszixNtFMHgmKLf+ANrxIoISjuQq9XfK7ejyt4/nC67B1+iV3IFV4XzvWiI3HE9N3mvv/63JdgP5Z21BFhK8+0WHzBpR9LO5n0aNcpe/nDMHGW8tpUy4z1Y1krtyAPX5aRcJu3bG4tUaa5uV0hUmQ8ztwHzit54O+6kc4Q0MhEUnYDb2rUOM496Evq3KvxmFJ9tJkIry+kIjPXTqdQOP7CfEkQUnEoToqTs0Ke4uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:47:00 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:00 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 04/12] drm/xe/pf: Enumerate provisioning modes
Date: Mon,  7 Dec 2026 11:46:18 +0100
Message-Id: <20261207104626.649886-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: e0e3d5fb-a5b4-4ca3-424e-08df544f6bee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: YpmDHzhJUsBGODoTYUUFWvxiEAStcq+WqecxoRJttVGm7hKzeIuaMlhociHc0CfYLHBjfnFPTs0kU1R0l6C8UPk20rH9WxvYHUdUPwnC7TBY/cGAw3BRnoum/gTyp0epkH4TtgOb0yMY6vja8JEYx3EtOdUacO7pZRX3o+q25+1YGbWx6amVpljDvUQOGHOfFZCt7Kb/jascJDg4uLnkBRKakok3gEbKKQ9ZcmwM3jiDopX4oJ6L2iijRASu+YgZkVRV5wpiyUqSnyQxZTlFOZyZfr1V/n0QBmU+6oKBTWylxLlaBPv0bJhoCWmO9xpuNYsg01sIYomI5txaiQAARHcnKx0kijLptG3XRDTxPe3iINKV08GbQmVBGNPf3OqxYnlK9eyQzpWIom0qvipUGeFPe3QJPQB742RViv2QVPp4MYKzJ2kN9+E7f4ZCrCzcTLLdllF8J4KjomeYwF+ovBZtVlpgBTgQSFZAfWm3q7bnmln8P2gx7qYGNS1A68NAtY5sbaxGiImdxz6A+9pLZ+OPM6gsLbWgRtnJNHkrtmEBDe/1CFKlfNjJHtmolCNTB+1NtrZ1PamwNIN5WJ3XZv8tgh6nDERV5ZdeV54wATe34kQLMWG+upfDAYVCRMn1jHJK24bQH7x+uQDZHlqeKFNxQQ6npzbk2bdwZQsieG8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFJTK0xNU3g0QXVxS0lTbHEzVXl2SHJLcVJhQnpNR2R4TzRaREtjU05aeVU5?=
 =?utf-8?B?SlFlcUpodjRCL0dTeStkdnAybWNsNFh6aURZUi9qY2VDWFAyOUQxbld2MW9R?=
 =?utf-8?B?SE5kQWRYMjZBdFFJSzA0c1FXY0RGRlpKWlgrZWJUbldyMlhpMDdERkF6T2wv?=
 =?utf-8?B?QVQyQ3NwQ2RqaThHVWYxVWdiR05MY3F3ZXBIQ1lYcVMyK3JYcUNOZFVDZ3di?=
 =?utf-8?B?MWpHQndZL2J4bFpsYzlYSjB2Vm8zNUNma0hCcUhzRGkvVkIxSU1qS2dnR0hr?=
 =?utf-8?B?MDlSdlMyaW1vNWJPTXRSMTFEbS9qYThVaWtaeWpsWWJ5NDEvNkVBRGNjN0J6?=
 =?utf-8?B?Um83QkFuR3daTi91d2M4eXdRMWxqZG5uN0JQMFh4VzZjL1NIeXZkdzZkbnUw?=
 =?utf-8?B?RHBEMDB4bHRIWEgwTmpsblBWVU9sYVo4RitDRlkrY0JoZW80MWN0dkRUQXRp?=
 =?utf-8?B?VUl4bEVuVDVGUDNDRGpuYkNiNFQ2S3FWSEZqQzFrQ0dTMFM1eERHLzhPNzY3?=
 =?utf-8?B?Mm5tajkvTmNtRHVtNXdyd1ZWL1A3cSt1RStOSEMxNjAyQU9IOHJqVFpBUmVO?=
 =?utf-8?B?RktIYWVLc0lnTGU3S2lUc1FYMGJab1ZrYjBmVU95RVY3NTJDNlQ3WHZyc2dk?=
 =?utf-8?B?eVh1cXJGOEhUckFmaDUzdlAzSXlrTU16eUxLTDd1WTZPc0NqSW9lbERpcmpO?=
 =?utf-8?B?cFVWckQ4YWdUM1pBWWVCRFF5a2kwb2JjelFscHRGV2habFJUMURyaUZNcTZW?=
 =?utf-8?B?eVA5eGlycHUwNVR5MXA1a0NISUVLN3lZSVJ4ZmZWbG5WYmRXaVpUSlMyZVph?=
 =?utf-8?B?MWZNVWtTYXFSc2c3cmZqZ1ZkY0NVM2RKRWxpaG9pWWlyeXdWZUk3dmNKb3h2?=
 =?utf-8?B?NEdHSkpIWWxGTi9jWjhJY0lwNmVTRkovbVhyR3VMK3F4aGdFVlZnNEJuWHJW?=
 =?utf-8?B?Q2gxL3FmTW1oN04zZVJoZ1M0QUZPdWVXeGg3SmlnZEdNbmREeW5TVExVN1k5?=
 =?utf-8?B?c1laV3BqOStNOUgxNFVwdWFFL0FtWWR1N2tVaDVCZ0VxR3dQNjNxUUltYVpx?=
 =?utf-8?B?S2JpUVBoaVVJa3hYQzZsRElHRHFzeC9SekNsVS9Db1pzSXdlRmg4eUVNeGVQ?=
 =?utf-8?B?blQ3RCtoSXFxWlBvWmZVNVFjVGdrd2kyZmFWVnlWUldQbDN5NEc0SUpsdjlZ?=
 =?utf-8?B?WDFncEsvOU5Nbm1iWnBSTTIxcjZlMTlHL201bmRYU1pGeW50ZjBENG41K2po?=
 =?utf-8?B?clcrdU43S3g2QVd1WkdOU054alFzeEdSRUd4clp6Ym1Yd0lpdHU5UnJDY3pi?=
 =?utf-8?B?VzJydld1c2hXdzFrTk43YXJCS0VzNXo2Z3FUYzJ1em1zR2tZSGFIWk4rSjBH?=
 =?utf-8?B?eTVnVHY0Qnd5czhaZ3YrbDlJUGRWQk9NQkRMZzdFMXN5OXVaRTkrL1oybDMr?=
 =?utf-8?B?RzRsaGtMVWpTZ2dZY1l2UHdXS25IcmxQb0lRak1ZUnNNclJWQ04raGltNFQ2?=
 =?utf-8?B?WWVqZzFZbURQYk5PcnJnS1lTQjdPQllPTUk2REkvQ1FyVGUzTXhzNEdHRm9i?=
 =?utf-8?B?YkxDcFM3TSthRjRmQ0R0ckRjTW5JL0JER056V0Q3MHRLWVFHaTgyUlVFTVpY?=
 =?utf-8?B?eWRrWkErRHhERmVwcFJuTTQyNWlocEhTV25IWFRVT3ZlZ3RWajI2eWUrM0pr?=
 =?utf-8?B?bjhjeXR5RUtUbm5JNjhMRmRKaFFnRTNSTlgzZlZ2Nm1zZkFSbEphU3pIYy83?=
 =?utf-8?B?Ny9lQjRyeGdiVS9SRi84K2RFZGx2ZVFCU04xZzFBeFdUQzl0UFpTdU81YU05?=
 =?utf-8?B?ckpFVnlNRXNQcVhTRWxjZzVwRUFxbzdkTC9vY0VMdnp4eS9FTWNKMDYwUmFo?=
 =?utf-8?B?VmNxR1pmaDZ2cjJ2ZDdmdURVRXgxVlFucE1SY2R0T1h0dXNwUk1lMjFudmNo?=
 =?utf-8?B?K053Q1BleHFzV29sUWZVcUNrVVNTRlhMbmtaVTk0ZlpDb0NxeVRDUDBDTHY0?=
 =?utf-8?B?UUJqSUtaMmpQaHo1c25SWGRyamlwVUZmSXF2NHRHL0o5TDQzR1NOZmdaRlBa?=
 =?utf-8?B?UTFYTE4xZDJPR0xpOWNaSkl2UGIzeTJvR280SGRuWmxYdXQyM1BDeGpMQXkz?=
 =?utf-8?B?enhMcjFQbUMvZDhUNVNpNTdUeHR1VzhBR1FkSnFZZ1J2RHk1bG5CMElUU1Ft?=
 =?utf-8?B?WTdUYkdRYnRNL1A1bU56VHdqdDhwUXl4QWJtU0ZsbFkySU1VNEx4UUZVcXZZ?=
 =?utf-8?B?S0MySGJGZVhKK3NxNk51eUNwUXJodFhhTVp4b3JtbUEwSUpTNWFDbUI2U2FO?=
 =?utf-8?B?R3BaMklCZnFsVnpzcU1QT1l1UHV2M2U0R3NzbWVKWWwzSTkyL1k2OTlVK1NV?=
 =?utf-8?Q?NiGyHwZVSSGXYAN8=3D?=
X-Exchange-RoutingPolicyChecked: n/2OLPdB+f87GZFRbfrpAMnuPjvzey8NvEJ9A6fDyhSdYufhuQjxVDOwODnrxaBhwxEsm3wntzRzAKwUSwmp1pplg66TXIMIXGDZsiJvxF4MNw8nBLQ5GEd1c3ccJatEpuT+CDic1NNUlsYzeWPpgjGYzbfA/BU98Lz9WiuicndTT5GlcQL7w8jLqDhn0gFKobXd4XmvPzu6W1kVcA2CAVpxicR93mfUpIX8NP4lA2OabzRK2s81lUcLkv/MbfzxVtQj432mBb+h9xGH59oKSKPVZB2AvHecDEYB2dauNJj5NQ2aGRFVVkHFFpoo8G9JPmZTR1PzJFY4G2aS9vmI+Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: e0e3d5fb-a5b4-4ca3-424e-08df544f6bee
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:00.0836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4TjQdZG80NkM2Dp5JrGh9EhtbL9DOZo3QNkal7rRcy2ckFleOxcIIgRpobDCaERrk70NBRNXUxVKeuoy5hVgeM4nzNE9vcwtJM/MhfW8r4I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8698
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

We will want to expose the list of provisioning modes to the user,
together with the currently active mode. Add component level function
to avoid cross-component data access.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 59 ++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h |  1 +
 2 files changed, 60 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 1d03b2c89694c..69292fa032f75 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -10,6 +10,7 @@
 #include "xe_lmtt.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf_helpers.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_provision_types.h"
 #include "xe_sriov_printk.h"
@@ -224,6 +225,64 @@ int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provision
 	return pf_change_mode(xe, mode, __builtin_return_address(0));
 }
 
+static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t size)
+{
+	size_t count = 0;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	/* auto is always available */
+	if (count < size)
+		names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_AUTO);
+	count++;
+
+	/* custom is always available, as it can be selected explicitly */
+	if (count < size)
+		names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_CUSTOM);
+	count++;
+
+	count += xe_sriov_pf_profiles_enum_locked(xe, names ? names + count : NULL,
+						  size > count ? size - count : 0);
+
+	return count;
+}
+
+/**
+ * xe_sriov_pf_provision_query_modes() - Query available and active provisioning modes.
+ * @xe: the PF &xe_device
+ * @names: where to store the allocated array with the provisioning mode names
+ * @active: where to store the index of the active mode in the @names array
+ *
+ * The provisioning mode names include the names of the available VGPU profiles,
+ * which remain valid as long as the device is alive.
+ * The caller must release the @names array using kfree().
+ * This function can only be called on PF.
+ *
+ * Return: number of the provisioning modes in @names or a negative error code.
+ */
+int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active)
+{
+	const char *active_name;
+	const char **array;
+	size_t count;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	count = pf_enum_modes(xe, NULL, 0);
+	array = kcalloc(count, sizeof(*array), GFP_KERNEL);
+	if (!array)
+		return -ENOMEM;
+	pf_enum_modes(xe, array, count);
+
+	active_name = mode_to_string(xe->sriov.pf.provision.mode);
+
+	*active = match_string(array, count, active_name);
+	*names = array;
+	return count;
+}
+
 /**
  * xe_sriov_pf_provision_bulk_apply_eq() - Change execution quantum for all VFs and PF.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
index b15e4d7ad9404..19af49798515f 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -33,6 +33,7 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_reprovision_default(struct xe_device *xe);
 
 int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode);
+int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active);
 
 /**
  * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
-- 
2.34.1

