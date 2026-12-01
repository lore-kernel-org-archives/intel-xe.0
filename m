Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E48606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 18:43:00 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F27A10E903;
	Tue,  1 Dec 2026 18:43:00 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E6BB10E903;
 Tue,  1 Dec 2026 18:42:59 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4013202658565584867=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/guc=3A_Restore_TDR_t?=
 =?utf-8?q?imeout_when_resubmitting_jobs_after_GT_reset?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 01 Dec 2026 18:42:59 -0000
Message-ID: <179615057963.20021.15902997852279627117@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201180419.3211018-2-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261201180419.3211018-2-himal.prasad.ghimiray@intel.com>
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

--===============4013202658565584867==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset
URL   : https://patchwork.freedesktop.org/series/180198/
State : success

== Summary ==

CI Bug Log - changes from xe-6273-84c2801ba68c91f613802f666010676d07847116_BAT -> xe-pw-180198v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (14 -> 12)
------------------------------

  Missing    (2): bat-bmg-vm bat-ptl-vm 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9220 -> IGT_9221
  * Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -> xe-pw-180198v1

  IGT_9220: 9220
  IGT_9221: 9221
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116
  xe-pw-180198v1: 180198v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180198v1/index.html

--===============4013202658565584867==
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
<tr><td><b>Series:</b></td><td>drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180198/">https://patchwork.freedesktop.org/series/180198/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180198v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180198v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6273-84c2801ba68c91f613802f666010676d07847116_BAT -&gt; xe-pw-180198v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (14 -&gt; 12)</h2>
<p>Missing    (2): bat-bmg-vm bat-ptl-vm </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9220 -&gt; IGT_9221</li>
<li>Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -&gt; xe-pw-180198v1</li>
</ul>
<p>IGT_9220: 9220<br />
  IGT_9221: 9221<br />
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116<br />
  xe-pw-180198v1: 180198v1</p>

</body>
</html>

--===============4013202658565584867==--
