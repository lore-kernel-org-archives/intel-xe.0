Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EA2606A32A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 18:13:03 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 474DB10E934;
	Mon, 30 Nov 2026 18:13:03 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71DA610E934;
 Mon, 30 Nov 2026 18:13:02 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4786296286320533811=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/pf=3A_Support_PCIe_F?=
 =?utf-8?q?LR_when_VFs_are_enabled?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Lukasz Laguna" <lukasz.laguna@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 18:13:02 -0000
Message-ID: <179606238245.12775.15527158304235612581@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
In-Reply-To: <20261130150315.1954064-1-lukasz.laguna@intel.com>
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

--===============4786296286320533811==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/pf: Support PCIe FLR when VFs are enabled
URL   : https://patchwork.freedesktop.org/series/180041/
State : success

== Summary ==

CI Bug Log - changes from xe-6263-d7def2993d10ef6072c642ec354d264bb44a9cdc_BAT -> xe-pw-180041v1_BAT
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

  * Linux: xe-6263-d7def2993d10ef6072c642ec354d264bb44a9cdc -> xe-pw-180041v1

  IGT_9218: 9218
  xe-6263-d7def2993d10ef6072c642ec354d264bb44a9cdc: d7def2993d10ef6072c642ec354d264bb44a9cdc
  xe-pw-180041v1: 180041v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180041v1/index.html

--===============4786296286320533811==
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
<tr><td><b>Series:</b></td><td>drm/xe/pf: Support PCIe FLR when VFs are enabled</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180041/">https://patchwork.freedesktop.org/series/180041/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180041v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180041v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6263-d7def2993d10ef6072c642ec354d264bb44a9cdc_BAT -&gt; xe-pw-180041v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6263-d7def2993d10ef6072c642ec354d264bb44a9cdc -&gt; xe-pw-180041v1</li>
</ul>
<p>IGT_9218: 9218<br />
  xe-6263-d7def2993d10ef6072c642ec354d264bb44a9cdc: d7def2993d10ef6072c642ec354d264bb44a9cdc<br />
  xe-pw-180041v1: 180041v1</p>

</body>
</html>

--===============4786296286320533811==--
