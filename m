Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30AC606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4xJC7+P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 639CC10E741;
	Thu,  3 Dec 2026 13:23:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 238991122CB
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 15:10:41 +0000 (UTC)
X-CSE-ConnectionGUID: 0ok+V7rCST2ej1eDOIsOfw==
X-CSE-MsgGUID: fr0zlcSqR5OFJNkAxWcXvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5055882"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5055882"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:10:41 -0800
X-CSE-ConnectionGUID: SQsR3KCARY2GmjdcknfqCw==
X-CSE-MsgGUID: udPe/RRPRg24/VSlWkJ0LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13503544"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:10:39 -0800
Resent-Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business
 Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Resent-To: intel-xe@lists.freedesktop.org
Resent-From: Jani Nikula <jani.nikula@intel.com>
Resent-Date: Wed, 02 Dec 2026 17:10:36 +0200
Resent-Message-ID: <406c31c21c32baa05f3e909fd1b69ec3f069fac7@intel.com>
Received: from SA0PR11MB4541.namprd11.prod.outlook.com (2603:10b6:806:94::7)
 by IA4PR11MB9299.namprd11.prod.outlook.com with HTTPS; Wed, 2 Dec 2026
 10:16:08 +0000
Received: from PH3PEPF0000409D.namprd05.prod.outlook.com (2603:10b6:518:1::50)
 by SA0PR11MB4541.namprd11.prod.outlook.com (2603:10b6:806:94::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 10:16:05 +0000
Received: from SJ5PEPF000001CD.namprd05.prod.outlook.com
 (2a01:111:f403:c902::e) by PH3PEPF0000409D.outlook.office365.com
 (2603:1036:903:49::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 10:16:05 +0000
Authentication-Results: mx.microsoft.com 1; spf=softfail (sender IP is
 134.134.137.111) smtp.mailfrom=kernel.org; dkim=pass (signature was verified)
 header.d=kernel.org;dmarc=pass action=none header.from=kernel.org;
Received: from edgegateway.intel.com (134.134.137.111) by
 SJ5PEPF000001CD.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 10:16:05 +0000
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 edgegateway.intel.com (10.7.248.11) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:15:18 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:15:17 -0800
Received: from fmviesa007.fm.intel.com (10.60.135.147) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:15:17 -0800
X-CSE-ConnectionGUID: AFO4Im1cSRu0LG8DPCOrvQ==
X-CSE-MsgGUID: Bi1onDWhTRGI/P85XVp+7g==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13769217"
Received: from fmvoesa112.fm.intel.com ([10.64.2.22])
 by smtp.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026
 02:15:17 -0800
X-CSE-ConnectionGUID: kLBzn5EOQDyXdeptL4CyeA==
X-CSE-MsgGUID: +wJ3bBQ2S8+YgFeVYQB+Cg==
Authentication-Results-Original: mgamail.intel.com; spf=None
 smtp.pra=devnull+aiyengar1990.gmail.com@kernel.org; spf=Pass
 smtp.mailfrom=devnull+aiyengar1990.gmail.com@kernel.org; spf=None
 smtp.helo=postmaster@sea.source.kernel.org; dkim=pass (signature verified)
 header.i=@kernel.org; dmarc=pass (p=quarantine dis=none) d=kernel.org
IronPort-SDR: 6b0fefb5_S0UX+jP2BIluK/0rTKj6jVai+V371x8nPc7JmwUz4cLeBKs
 wFOGOUvR4iddzD5FXN333oAu/iWi+J4ly9/i+8A==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0EyADNq7g9rhR/86qxaHQEBAQEJARIBBQUBTIEwCAELA?=
 =?us-ascii?q?YFtUxZ1YzEEC0mEWoNPhExfhlkzgW6DOYgwiAOCNIY4gVWBfAIJBgEBAQEBA?=
 =?us-ascii?q?QEBAQlECwIEAQEDAQM3AQaEQFEVjUACHgcBBDAJDQEBAgECAQMCAQIBAQEBA?=
 =?us-ascii?q?QEBAQEBAQEKAQEBAgIBAQECAQECBAMBAQEBAhABAQFBSYZPDYFagSCDLoEyh?=
 =?us-ascii?q?Dk7cYElAQEBAQEBAQEBAQEBAR0CDYEADxgEBBUBATcBJQoFAiYCIg4BDgEIF?=
 =?us-ascii?q?gESgwIBgiIHEAEBAjcDAQQMBQG3XH8zDXSCDAEBBgcEfoFJ2BkKGQQKGg2CW?=
 =?us-ascii?q?gECAwYUAYEKLgGBFYQPHUCCQCABgXGECTuDSYEhEnGBJYR/gh+CPYNDgmqBE?=
 =?us-ascii?q?oIgjCiCPYpYBwIFIBonWxwDWSwBVRMNCgsHBWADUjMDIAoLEhIYFQIUHRIPB?=
 =?us-ascii?q?BYyHTc5DCcSKRcvWBsGBSd1cxQEExoCDAJogQNbaEMmXQEBIHsLToEoAgaCS?=
 =?us-ascii?q?4IAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyO?=
 =?us-ascii?q?RAwHCQvBRcbCzwbB4EMJx0bFw4CKAYVIQuBChgNSBEsNwYDDBkEPQEHQh0IB?=
 =?us-ascii?q?wOURYJ+GQYBASxhLFCBRB4LllJKjV2hC3EHAYQkjCWPP4YWATKXVIRBEgEng?=
 =?us-ascii?q?WOMQZMrhV0ji26BeoQLhhiMMYRrYYEHOoFcMxojDXQGgRWBG1ADGQ+OIgwNC?=
 =?us-ascii?q?RyHFoFBiioBvnxHMwI9BwIHDwKFUYEAi1aBTgEB?=
IronPort-PHdr: A9a23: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
 uV8Z6Q=
IronPort-Data: A9a23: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
 bql04EBGso+DlQPeRw=
IronPort-HdrOrdr: A9a23:XkpQz6m+LqPI/T+aaspPx4csPpHpDfKR3DAbv31ZSRFFG/FwyP
 rAoB1L73PJYWgqNU3I+errBEBPewKnyXcT2/hjAV7CZniAhILMFuBfBOTZsl/d8kHFh41gPM
 RbAsxD4aPLfD5HZK/BiWHSfbYdKb+8gdCVbIzlvhJQpG9RGtpdxjY8IVveL1Z/TgtHApRRLu
 vk2uN34xCgcXMYYoCaKxA+LpD+juyOuZ74bRsBHhI9rCuDnVqTmcHHOind8xsAXzZI2Ls4tV
 LEnQvw+7m5v5iAu2Ph/l6Ww5Nagd3gzcYGP8CHhsgLJjiEsHfXWG0YYcz+gNjiy9vfmWoXrA
 ==
X-Talos-CUID: =?us-ascii?q?9a23=3AS8SsV2ib5wnqlzbwJ6WBRV/i6zJucVn33nGNDmi?=
 =?us-ascii?q?BJXdZRLCNVXvM07Jpup87?=
X-Talos-MUID: 9a23:ueqbqQpwVhypR+XO4r8ez3J9FpxiyZ30MxBOoJootve1DAYzEDjI2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5128337"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5128337"
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from sea.source.kernel.org ([172.234.252.31])
 by mgamail.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec
 2026 02:15:17 -0800
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 938BC4074E;
 Wed,  2 Dec 2026 10:15:16 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796206516;
 b=lGXZo0e5kF9EX19j4yh7bQpBC/3KOXMrtiuDPQOP0gOhzVwV3HMRBDcJPCfu23Y6MifE
 qYzhHi9yzNd99BCV8OnwtrTkQo5mpQIbk/lgoX4nFJNiEZx6KmtmQZg9EbCnGoRx/2jks
 TCV1T+yvZ0vc8ZWzBoR1Uzh3/U0KzpZ6AQdCOclay7kSOTyQv9wC5RGDTqEGzwOv/WgSf
 ZO7bQU1UxzC839BA+itp7BtSINkTs4M/FuHkDrSqxUPGPH/Z9BcgaBw79XW3q4Q45GWaW
 Kz/7Ja+YIdqnOthVr4HltC6b28KwPcnTbr/Yaymb636XigPUMAw4cYgTWujpni6zdRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796206516;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qN38/tfbERZI7bGLQmYoykoqooEVLYPHYuqrQzjbju8=;
 b=PAzBljIrrXHmgXLnmcgwWNNTb9eCKdx3xdGxIleO5LCh7KTdLtzJt7nuNvMykCqTSbLd
 FRwPRDqWDnliDloWrnSSvpSbsrqHvJlt2X5JVX0aFshctfYeq6BnmZjJCPq/TQomru620
 KJe9Bn6QhNL4bL8o5MRsfl4gPI62dvACMwu5xOYPF8Ii95SBszz4HMAoLVUpx+Gxmul5g
 LGebsg5HImiW6Z1Vku5WUq17Cg0DVsQ4/Dr3Y50TiAcn5PqKh/wj67Urg6GtNHfzve4Y9
 +u8DPx1Nax+9ukjcC/eysFxndgaR/0icfqWS+Z7HSI1V+l6242o0/QHHRK5kaZnmjcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 205501F0092F;
 Wed,  2 Dec 2026 10:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796206516;
 bh=qN38/tfbERZI7bGLQmYoykoqooEVLYPHYuqrQzjbju8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=P4xJC7+PqTcZ/aV421ONIKfO4YekxdXy8qiYerF550PqeZob9AX0QnLPvbbVJF4ZI
 eTWEDLsRfnRq7WjjiKXBZyXIt2wSH6EcREosLd5j6x9Qy0uVOqsplNHPKYqKTmuC1a
 u/bLkJyv9wHfQavjnytvpdD7hyLwKqxysLe10JDCLPZ6GRActQw5lQslDZXLF7qzPr
 S18SFVuvI6oxXubC7AbiY2ZJqF42bZlfaP776nhN7jofXn9EaUI1SJlJSwUfiv75Ki
 OBhM5qRXXkCIaGG9AjgUF/G2sld7KTrrPNavrKoqJRN1ENLuy+zPffQzI5nm2zeh4b
 JxSBon6jDWKGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6ECE74F380;
 Wed,  2 Dec 2026 10:15:05 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:15:05 +0000
Subject: [PATCH v2] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0
 timings preferred
Content-Type: text/plain; charset="utf-8"
Message-ID: <20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NzQ6CMBCEX4Xs2ZrdAmo88R6GQykLrOEvLRIJ4
 d0tcPX4TWa+WcGzE/bwjFZwPIuXoQ+gLxHYxvQ1KykDg0Z9I4pRleLH1ixSqumulkSjwvRhEVO
 kqkAIu9FxJd/D+cpP9p/izXbaRXujET8NbjlOZ9p7p18j/fHPpEJsEtaWUrZxldWdkfZqhw7yb
 dt+fp8Xd8QAAAA=
X-Change-ID: 20261130-displayid-t7-y420-058c00501fb0
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Yaroslav Bolyukin <iam@lach.pw>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796206505; l=2821;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=dV2zBzlrwIYVsrEcW/96Wl0Gn4EtXwDelyH+vezDAFA=;
 b=lmEha81BG0VyogoUdthfW2WK6on2AxZOJfnNmcWFCMFJn/wP3dIkcgT0eIJCcUY4954yx1C7i
 LQRPmBETwQqARGBCk6sIy6Cm1pfNMFXywpCq1iuK1k4pfL8122gJSKH
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-OrganizationHeadersPreserved: ORSMSX903.amr.corp.intel.com
X-MS-Exchange-Organization-ExpirationStartTime: 02 Dec 2026 10:16:05.3811 (UTC)
X-MS-Exchange-Organization-ExpirationStartTimeReason: OriginalSubmit
X-MS-Exchange-Organization-ExpirationInterval: 1:00:00:00.0000000
X-MS-Exchange-Organization-ExpirationIntervalReason: OriginalSubmit
X-MS-Exchange-Organization-Network-Message-Id: 912997c8-22dd-4b99-c9ac-08df505d466f
X-EOPAttributedMessage: 0
X-MS-Exchange-Organization-MessageDirectionality: Originating
X-CrossPremisesHeadersPromoted: SJ5PEPF000001CD.namprd05.prod.outlook.com
X-CrossPremisesHeadersFiltered: SJ5PEPF000001CD.namprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CD:EE_|SA0PR11MB4541:EE_|IA4PR11MB9299:EE_
X-MS-Exchange-Organization-AuthSource: ORSMSX903.amr.corp.intel.com
X-MS-Exchange-Organization-AuthAs: Anonymous
X-OriginatorOrg: intel.onmicrosoft.com
X-MS-Office365-Filtering-Correlation-Id: 912997c8-22dd-4b99-c9ac-08df505d466f
X-MS-Exchange-Organization-SCL: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|3092899012|3072899012|2092899012|82310400026|5062899012|260918224100599003|260918215300599003|12012899012|11063799006|19002099009|261009223027099003|261009223327099003|261009221227099003|261009220027099003|261009221727099003|18002099003|16102099003|56012099006|10067099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003;
X-Forefront-Antispam-Report: CIP:134.134.137.111; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:edgegateway.intel.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(3092899012)(3072899012)(2092899012)(82310400026)(5062899012)(260918224100599003)(260918215300599003)(12012899012)(11063799006)(19002099009)(261009223027099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009221727099003)(18002099003)(16102099003)(56012099006)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003);
 DIR:INB; 
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:16:05.2695 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 912997c8-22dd-4b99-c9ac-08df505d466f
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=46c98d88-e344-4ed4-8496-4ed7712e255d; Ip=[134.134.137.111];
 Helo=[edgegateway.intel.com]
X-MS-Exchange-CrossTenant-AuthSource: ORSMSX903.amr.corp.intel.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4541
X-MS-Exchange-Transport-EndToEndLatency: 00:00:02.9252777
X-MS-Exchange-Processed-By-BccFoldering: 15.21.0688.009
X-Microsoft-Antispam-Mailbox-Delivery: ucf:0; jmr:0; auth:0; dest:I;
 ENG:(910005)(944506478)(944626604)(920097)(930201)(20251009284)(140003); 
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Nm14NndyUDFnTWI2TDdXcmJxSDY2UVg3VSt6cEVlcVgwQm9zcUxkcEtoamZk?=
 =?utf-8?B?Tk9JRENWZXY0U25ndjdxQ1dMQ0tObHJHNkJmZ2RMa1pIT1BtQm5yZEZyRS95?=
 =?utf-8?B?RGRadWVTOEhXQy9RNmxoKzNrUEpGVmdoSURrQk1FZTNJSjhJSElGZEFzM2FW?=
 =?utf-8?B?eXVqYUUxb240Vm5zK1pQek5pZ1QyOTJpL2xMWUZMZ1J3M1BrM1RBR3NHdWp5?=
 =?utf-8?B?NkprLzFwOXZsMmFQM1d1ZmVkdWtsUWNDdG5ITmVzYmtXdkV6Q2M3SjZjWDB6?=
 =?utf-8?B?bmMreGdEMkpFb3ZqTVQ4QmJ3SWZlSzFLUmVKNjgrVEFzWjJaNHNqTW5YVnN4?=
 =?utf-8?B?QU9HMCtkemVvZHZjOUFVNnlZWlA4Nm1Bc3JzRjlKQ3FGTWRlN2k5T2U1VHZ1?=
 =?utf-8?B?UGh1UjVSTFh5cktFZmgxTUo5d0EvdnA5THVFYTg2VHpXWXVBZ0VHZERwZU1W?=
 =?utf-8?B?RS9mSnBoUHo3QzZPakU3TURkL1JaS1k1SkdlSmpWNjZZMnJXcUY3aUhIZXVG?=
 =?utf-8?B?MEROUkYxdzEzVkoycldPMHRWcXAyNEJCbkJlWU1IMGV3Tmo2TEttNDJrTkdn?=
 =?utf-8?B?S0NNS2M0bHFjNHpKRzNuL0VVRmVaTmQ0bkp5Z2Nzc1J3cUprWnl5U1pBQ3No?=
 =?utf-8?B?WUcrNmxWL1VmdXZ0eFE2bFQ0bExVbWEzYkFXbDhKV2pldXBBOVV4R3FrZU1N?=
 =?utf-8?B?R0lHdGVmOUFTTTJzenVzZFB6TXI0cmNOTDJiajNlWndxOC9NcnZ6YjRmRFcr?=
 =?utf-8?B?SlZhT0EwYmFSTHlRWlVnSTdsaFRWWk9lWU5ha3R0dEMvME5tbitBQnRnbjJn?=
 =?utf-8?B?YnhTMmZTd0ViK1FtUjI1em9zN0xrZG1lSmJ2NUt1THVGTHl3azZMZ0VOZE9Y?=
 =?utf-8?B?dmE2L0VRZ3krSVUvRHB6QmpRYklTYSttN0l2WHZUK0t0YTdwYUIzNHpBV1lw?=
 =?utf-8?B?MVRVa0JsQitrNGFGYUNIMjNKeTY2M3FlLzBEL2J3ZFNCengvUTh6Tk9UZTlQ?=
 =?utf-8?B?bTBwVDlNZ1Z2czV1bnB6d2dIRmZ1WGhWbDFQSkZhRm0vMkQ3WGdlN2M4WWJY?=
 =?utf-8?B?U3I4OXVWSW9nMkxuZjZsblY4ckEvM1pteHljUG9lMTFZWjlGMTRscUwxL1hy?=
 =?utf-8?B?Q2tIcjVIaVowVHNzZWZFVW1pOFY1UDg5N05yZFhvbjMyZXczOFhucCt5TW83?=
 =?utf-8?B?RUpQQ2ZLaHJFcWRFbkNtc1FVZlJqRVg2dWluaC9ySnNjYU9udHdhUkxSMW1N?=
 =?utf-8?B?dklkdXdvZHhiUXc5K3NlaTFiWGlDRGJ1TG9NSnozMTJtNWIxd29NSk96ZWdr?=
 =?utf-8?B?K0NiWUM5VVQyVHlHNnZyZ2ZaMm5EaXBYOHBJNmhuUVVIK25zdnRFMGd2MHFu?=
 =?utf-8?B?UGw1YTBxUGlCbmw3eVBpN1NlQXJsVVB4aHFZYlZhbHE2bDF3b3BpT2hqNlZ0?=
 =?utf-8?B?OTdja1VucVRnMG5iRXZXa2wzK25KVnRZY09CUkNxcXZ1aTBFSUpzTmJwTmZx?=
 =?utf-8?B?NnRtT3pVZVBKUVo2b09STXJkajhFVnFqWjkxd1B2Q0I1RFRRMjdDd2xuMUp0?=
 =?utf-8?B?WGlTdGIvWlFpREtqVEtaSnJpazBaZmJjeDZ6TU1RZmdJYmx5SHFVckd3SWU4?=
 =?utf-8?B?REw5WTM3Zk5hWElXZFlkWjRIejRFVFVYcmpmTUVSemFuUlVZVWlxcXpLVGpU?=
 =?utf-8?B?NWtpK1cremVFeDRheDJxUVRubU96T0N2d3hRa1RIekE2Q2JidDU2bUQwUlhT?=
 =?utf-8?B?NTZlM3JjQnFkZHgweHdDZG5Gd3B4OS9nMzNLd0dpZDZ1cS9mclgyc3JZbFFT?=
 =?utf-8?B?ODcwdlRzbzlMVmk4dEtPOHhQREhhZ3RMOXROeGdWblUxMzAwWUlZMlAwRWI2?=
 =?utf-8?B?Qzd4R0dLK0E2LytWbVZrdlFnWVdDSlZINDAwL2RYSGVBa0ZEZmxXQlJUWWt1?=
 =?utf-8?B?aWR0a2xTKzFoKzVPYTlyWS9XUUI0b2RCNHZoRUE1WU5kVjJtY0Z0S2JKQk5t?=
 =?utf-8?B?VGd5QmpUUERHeXV5Q1NiUFU2SXlDY2xoSXVJR0t0TnJjU2E1VkZnOXdEM0R2?=
 =?utf-8?B?OTBZMXMwck1IVmlIVEt2dys2VVd0cSs3WVlpeVBDbzdnQUhPUkJRM2hvY1dh?=
 =?utf-8?B?U2VHRTVvanBjcTN3RERDVXRPenpoemdLL1BxR3RVZkRwQ0ExcGRtK0ZmZ2lF?=
 =?utf-8?B?bHNCVjRySy9xS0tCaXlLL3BITW1mTjBkWXFIK2xmUjVKeGM0eW9FNW1xZTJ3?=
 =?utf-8?B?NVIxbGRlRDVIanUzYzdpVUJjSFpIU0tUdU9NYmxrcFhqYUxzU01TUmlCN0x6?=
 =?utf-8?B?Nm0rd3FvbWhnMjNPakFjamU3b1JLR2ZpRnFoRnBibS9UOUZVczNiT2dLaXMw?=
 =?utf-8?B?dDVWR2VHRWkzbThsVVdFTlFyM1RtVWk2ZzU0MkU1RUxJbGx1THpVeWYrTi9F?=
 =?utf-8?B?SnJpUzJCcmlCeWFFYnNiamdtOTBjWEdTUnNHVjdaVTlrd3p4aFNtUnJRMTR6?=
 =?utf-8?B?Y3dDVVpnQTBoM2dqZDVHQWcxWmVDRFNNS3pzQWcyM28vS3pLYU5vZlE2MUJ1?=
 =?utf-8?B?SmI1U3FnWW5LanllcWduSkZsV3p0am1DLy9pL25SeTdHeTFjTW9OZUFTbGlx?=
 =?utf-8?B?ZWdGdUhoZmZldCtqc1orVVhKUTdVRXhqaDhQUHR4UzRRTjgyMklVeVFTbSt3?=
 =?utf-8?B?SXR6U2RoRTl0YUJEbjVvWFpnKzVEeWpsMVJjRjZ5MjlDK1ExUkJSMC9vZ3R3?=
 =?utf-8?B?L3BmNldyVS9Ud3ovTkN2eUI0TkNhYnFXN2p3ZndGWmJTeThpWDd5NWZwZk5T?=
 =?utf-8?B?YStiSTVFNTRxTG5JcUNEU3E1aUlmQWF2TWdURmVVQTQ2cDhaVGRUdTRpV1d5?=
 =?utf-8?B?ckhyWDBZVExEblFWN1lxRSszZz09?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-TUID: 3Gkk7RPUphMT
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:23:13 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

In a DisplayID Type VII timing data block of revision 2 or later, bit 7
of the timing options means YCbCr 4:2:0 support, not preferred timing.
Only treat it as preferred in Type I and older Type VII blocks.

Fixes: 80ecb5d7c0f2 ("drm/edid: Support type 7 timings")
Cc: stable@vger.kernel.org # v5.18+
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
edid-decode reads bit 7 the same way. Local KUnit case: a Type VII
revision 2 timing with bit 7 set was preferred before and is not after;
Type I and Type VII revisions 0 and 1 are unchanged. No such display tested.

If "drm/edid: Add the modes of CTA Type VII video timing data blocks"
lands first, I will send a new version that passes the revision there too.

Developed with Claude (Anthropic), which wrote the code and commit message; I reviewed it.
---
Changes in v2:
- int block_rev, check the revision before the flag, Cc stable (Jani)
- Link to v1: https://patch.msgid.link/20261201-displayid-t7-y420-v1-1-da4e2c15ec3f@gmail.com
---
 drivers/gpu/drm/drm_edid.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..93e7b1fb8e46 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -7053,7 +7053,7 @@ static void update_display_info(struct drm_connector *connector,
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -7091,7 +7091,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -7115,7 +7116,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 

---
base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
change-id: 20261130-displayid-t7-y420-058c00501fb0

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


