Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183AE606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:03 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2F1310ED41;
	Thu, 10 Dec 2026 18:01:02 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D28010E9F3;
 Thu, 10 Dec 2026 18:01:01 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5818845727767016357=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/i2c=3A_Fix_teardown_?=
 =?utf-8?q?race?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Heikki Krogerus" <heikki.krogerus@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 10 Dec 2026 18:01:01 -0000
Message-ID: <179692566163.1992.15952261485352117948@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
In-Reply-To: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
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

--===============5818845727767016357==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/i2c: Fix teardown race
URL   : https://patchwork.freedesktop.org/series/181129/
State : success

== Summary ==

CI Bug Log - changes from xe-6338-7267c0e6c5547a8b12fa565adbdf422fe0a0b42a_BAT -> xe-pw-181129v1_BAT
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

  * Linux: xe-6338-7267c0e6c5547a8b12fa565adbdf422fe0a0b42a -> xe-pw-181129v1

  IGT_9234: 9234
  xe-6338-7267c0e6c5547a8b12fa565adbdf422fe0a0b42a: 7267c0e6c5547a8b12fa565adbdf422fe0a0b42a
  xe-pw-181129v1: 181129v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181129v1/index.html

--===============5818845727767016357==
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
<tr><td><b>Series:</b></td><td>drm/xe/i2c: Fix teardown race</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181129/">https://patchwork.freedesktop.org/series/181129/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181129v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181129v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6338-7267c0e6c5547a8b12fa565adbdf422fe0a0b42a_BAT -&gt; xe-pw-181129v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6338-7267c0e6c5547a8b12fa565adbdf422fe0a0b42a -&gt; xe-pw-181129v1</li>
</ul>
<p>IGT_9234: 9234<br />
  xe-6338-7267c0e6c5547a8b12fa565adbdf422fe0a0b42a: 7267c0e6c5547a8b12fa565adbdf422fe0a0b42a<br />
  xe-pw-181129v1: 181129v1</p>

</body>
</html>

--===============5818845727767016357==--
