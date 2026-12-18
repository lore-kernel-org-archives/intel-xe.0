Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A4A606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:08:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACCAE10E479;
	Fri, 18 Dec 2026 08:08:52 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D6C210E479;
 Fri, 18 Dec 2026 08:08:52 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7319550300359518142=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/svm=3A_Skip_teardown?=
 =?utf-8?q?_on_xe=5Fpagemap=5Fcreate=28=29_failure?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Varun Gupta" <varun.gupta@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 18 Dec 2026 08:08:52 -0000
Message-ID: <179758133205.26894.699846284653668948@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218065703.2032822-2-varun.gupta@intel.com>
In-Reply-To: <20261218065703.2032822-2-varun.gupta@intel.com>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7319550300359518142==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/svm: Skip teardown on xe_pagemap_create() failure
URL   : https://patchwork.freedesktop.org/series/182113/
State : success

== Summary ==

CI Bug Log - changes from xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e_BAT -> xe-pw-182113v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -> xe-pw-182113v1

  IGT_9250: 9250
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e
  xe-pw-182113v1: 182113v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182113v1/index.html

--===============7319550300359518142==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
  <title>Project List - Patchwork</title>
  <style id="css-table-select" type="text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>drm/xe/svm: Skip teardown on xe_pagemap_create() failure</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182113/">https://patchwork.freedesktop.org/series/182113/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182113v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182113v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e_BAT -&gt; xe-pw-182113v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -&gt; xe-pw-182113v1</li>
</ul>
<p>IGT_9250: 9250<br />
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e<br />
  xe-pw-182113v1: 182113v1</p>

</body>
</html>

--===============7319550300359518142==--
