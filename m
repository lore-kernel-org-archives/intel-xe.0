Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6B0606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 16:25:45 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10D3610ECE3;
	Tue, 15 Dec 2026 16:25:45 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F21610ECE3;
 Tue, 15 Dec 2026 16:25:44 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============8968744791232392080=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_series_starting_with_=5Bv2?=
 =?utf-8?q?=2C1/4=5D_drm/i915=3A_Call_intel=5Fdisplay=5Fdriver=5Fmmio=5Fsusp?=
 =?utf-8?q?end=5Flate=28=29_during_system_suspend?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?b?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 15 Dec 2026 16:25:44 -0000
Message-ID: <179735194418.2798.9968584368610874801@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
In-Reply-To: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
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

--===============8968744791232392080==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: series starting with [v2,1/4] drm/i915: Call intel_display_driver_mmio_suspend_late() during system suspend
URL   : https://patchwork.freedesktop.org/series/181685/
State : success

== Summary ==

CI Bug Log - changes from xe-6371-2adb902e67553993bad547b974bdb8c868554055_BAT -> xe-pw-181685v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (13 -> 13)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9244 -> IGT_9245
  * Linux: xe-6371-2adb902e67553993bad547b974bdb8c868554055 -> xe-pw-181685v1

  IGT_9244: 9244
  IGT_9245: 9245
  xe-6371-2adb902e67553993bad547b974bdb8c868554055: 2adb902e67553993bad547b974bdb8c868554055
  xe-pw-181685v1: 181685v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181685v1/index.html

--===============8968744791232392080==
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
<tr><td><b>Series:</b></td><td>series starting with [v2,1/4] drm/i915: Call intel_display_driver_mmio_suspend_late() during system suspend</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181685/">https://patchwork.freedesktop.org/series/181685/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181685v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181685v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6371-2adb902e67553993bad547b974bdb8c868554055_BAT -&gt; xe-pw-181685v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9244 -&gt; IGT_9245</li>
<li>Linux: xe-6371-2adb902e67553993bad547b974bdb8c868554055 -&gt; xe-pw-181685v1</li>
</ul>
<p>IGT_9244: 9244<br />
  IGT_9245: 9245<br />
  xe-6371-2adb902e67553993bad547b974bdb8c868554055: 2adb902e67553993bad547b974bdb8c868554055<br />
  xe-pw-181685v1: 181685v1</p>

</body>
</html>

--===============8968744791232392080==--
