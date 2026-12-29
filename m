Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4284B606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 09:48:14 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A06A10F2F9;
	Tue, 29 Dec 2026 09:48:14 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BFF710F2F9;
 Tue, 29 Dec 2026 09:48:13 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7143753462584910191=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/guc=3A_Stale_notific?=
 =?utf-8?q?ation_for_stop/reset_queue?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Dnyaneshwar Bhadane" <dnyaneshwar.bhadane@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 29 Dec 2026 09:48:13 -0000
Message-ID: <179853769317.66405.53511011839904997@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261229090333.282481-1-dnyaneshwar.bhadane@intel.com>
In-Reply-To: <20261229090333.282481-1-dnyaneshwar.bhadane@intel.com>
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

--===============7143753462584910191==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/guc: Stale notification for stop/reset queue
URL   : https://patchwork.freedesktop.org/series/182876/
State : success

== Summary ==

CI Bug Log - changes from xe-6453-78c966a2e7f0bd843a462099370be13a308bee17_BAT -> xe-pw-182876v1_BAT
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

  * IGT: IGT_9262 -> IGT_9263
  * Linux: xe-6453-78c966a2e7f0bd843a462099370be13a308bee17 -> xe-pw-182876v1

  IGT_9262: 9262
  IGT_9263: 9263
  xe-6453-78c966a2e7f0bd843a462099370be13a308bee17: 78c966a2e7f0bd843a462099370be13a308bee17
  xe-pw-182876v1: 182876v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182876v1/index.html

--===============7143753462584910191==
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
<tr><td><b>Series:</b></td><td>drm/xe/guc: Stale notification for stop/reset queue</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182876/">https://patchwork.freedesktop.org/series/182876/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182876v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182876v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6453-78c966a2e7f0bd843a462099370be13a308bee17_BAT -&gt; xe-pw-182876v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9262 -&gt; IGT_9263</li>
<li>Linux: xe-6453-78c966a2e7f0bd843a462099370be13a308bee17 -&gt; xe-pw-182876v1</li>
</ul>
<p>IGT_9262: 9262<br />
  IGT_9263: 9263<br />
  xe-6453-78c966a2e7f0bd843a462099370be13a308bee17: 78c966a2e7f0bd843a462099370be13a308bee17<br />
  xe-pw-182876v1: 182876v1</p>

</body>
</html>

--===============7143753462584910191==--
