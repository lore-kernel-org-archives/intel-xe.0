Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72863606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 20:26:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33BF610E87C;
	Fri,  4 Dec 2026 20:26:54 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A086C10E87A;
 Fri,  4 Dec 2026 20:26:52 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1481195059790639365=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_Add_support_for_WCL_GSC_FW?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 04 Dec 2026 20:26:52 -0000
Message-ID: <179641601264.44157.6634089773710467559@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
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

--===============1481195059790639365==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Add support for WCL GSC FW
URL   : https://patchwork.freedesktop.org/series/180559/
State : success

== Summary ==

CI Bug Log - changes from xe-6298-a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb_BAT -> xe-pw-180559v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (13 -> 12)
------------------------------

  Missing    (1): bat-lnl-1 


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6298-a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb -> xe-pw-180559v1

  IGT_9227: 9227
  xe-6298-a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb: a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb
  xe-pw-180559v1: 180559v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180559v1/index.html

--===============1481195059790639365==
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
<tr><td><b>Series:</b></td><td>Add support for WCL GSC FW</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180559/">https://patchwork.freedesktop.org/series/180559/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180559v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180559v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6298-a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb_BAT -&gt; xe-pw-180559v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 12)</h2>
<p>Missing    (1): bat-lnl-1 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6298-a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb -&gt; xe-pw-180559v1</li>
</ul>
<p>IGT_9227: 9227<br />
  xe-6298-a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb: a7caba16ffc6bcdbc5dea34b2a6ccddbc6fc98eb<br />
  xe-pw-180559v1: 180559v1</p>

</body>
</html>

--===============1481195059790639365==--
