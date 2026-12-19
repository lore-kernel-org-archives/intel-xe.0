Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE71606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 08:14:37 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFCBC10E086;
	Sat, 19 Dec 2026 08:14:36 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BCBB10E086;
 Sat, 19 Dec 2026 08:14:35 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6439477781796525691=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_Ignore_errors_in_reserved_s?=
 =?utf-8?q?tolen_memory?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Riana Tauro" <riana.tauro@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Sat, 19 Dec 2026 08:14:35 -0000
Message-ID: <179766807556.36128.9293976399240191035@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261219073053.3005934-4-riana.tauro@intel.com>
In-Reply-To: <20261219073053.3005934-4-riana.tauro@intel.com>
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

--===============6439477781796525691==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Ignore errors in reserved stolen memory
URL   : https://patchwork.freedesktop.org/series/182240/
State : success

== Summary ==

CI Bug Log - changes from xe-6413-f848bcad7d0863f401b436cbe657f3ce7daeb93d_BAT -> xe-pw-182240v1_BAT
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

  * Linux: xe-6413-f848bcad7d0863f401b436cbe657f3ce7daeb93d -> xe-pw-182240v1

  IGT_9252: 9252
  xe-6413-f848bcad7d0863f401b436cbe657f3ce7daeb93d: f848bcad7d0863f401b436cbe657f3ce7daeb93d
  xe-pw-182240v1: 182240v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182240v1/index.html

--===============6439477781796525691==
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
<tr><td><b>Series:</b></td><td>Ignore errors in reserved stolen memory</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182240/">https://patchwork.freedesktop.org/series/182240/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182240v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182240v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6413-f848bcad7d0863f401b436cbe657f3ce7daeb93d_BAT -&gt; xe-pw-182240v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6413-f848bcad7d0863f401b436cbe657f3ce7daeb93d -&gt; xe-pw-182240v1</li>
</ul>
<p>IGT_9252: 9252<br />
  xe-6413-f848bcad7d0863f401b436cbe657f3ce7daeb93d: f848bcad7d0863f401b436cbe657f3ce7daeb93d<br />
  xe-pw-182240v1: 182240v1</p>

</body>
</html>

--===============6439477781796525691==--
