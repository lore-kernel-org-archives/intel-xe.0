Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1FD606A330
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 17:14:28 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3222710E04D;
	Thu, 10 Dec 2026 17:14:28 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32F1610E04D;
 Thu, 10 Dec 2026 17:14:26 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7524024425823995608=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_Generic_compute_p?=
 =?utf-8?q?reempt_timeout_with_robust_TDR_handling_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 10 Dec 2026 17:14:26 -0000
Message-ID: <179692286620.1807.1067532926601253480@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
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

--===============7524024425823995608==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Generic compute preempt timeout with robust TDR handling (rev2)
URL   : https://patchwork.freedesktop.org/series/180973/
State : success

== Summary ==

CI Bug Log - changes from xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7_BAT -> xe-pw-180973v2_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 13)
------------------------------

  Missing    (2): bat-bmg-vm bat-adlp-7 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9232 -> IGT_9234
  * Linux: xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7 -> xe-pw-180973v2

  IGT_9232: 9232
  IGT_9234: 9234
  xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7: d283e0ec022a6dc9456e77b3319ff6d2bd1121b7
  xe-pw-180973v2: 180973v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v2/index.html

--===============7524024425823995608==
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
<tr><td><b>Series:</b></td><td>drm/xe: Generic compute preempt timeout with robust TDR handling (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180973/">https://patchwork.freedesktop.org/series/180973/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7_BAT -&gt; xe-pw-180973v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 13)</h2>
<p>Missing    (2): bat-bmg-vm bat-adlp-7 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9232 -&gt; IGT_9234</li>
<li>Linux: xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7 -&gt; xe-pw-180973v2</li>
</ul>
<p>IGT_9232: 9232<br />
  IGT_9234: 9234<br />
  xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7: d283e0ec022a6dc9456e77b3319ff6d2bd1121b7<br />
  xe-pw-180973v2: 180973v2</p>

</body>
</html>

--===============7524024425823995608==--
