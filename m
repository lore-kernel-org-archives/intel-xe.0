Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA55606A337
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 12:11:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D91B310F207;
	Wed, 23 Dec 2026 12:11:19 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DC6610F200;
 Wed, 23 Dec 2026 12:11:18 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============8257807537034248694=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/pagefault=3A_Wake_a_?=
 =?utf-8?q?worker_which_is_asleep_for_a_new_page_fault?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rahul Kumar Rai via B4 Relay"
 <devnull+learn.rahul.rai.gmail.com@kernel.org>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 23 Dec 2026 12:11:18 -0000
Message-ID: <179802787824.54229.11435439373600970451@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
In-Reply-To: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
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

--===============8257807537034248694==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/pagefault: Wake a worker which is asleep for a new page fault
URL   : https://patchwork.freedesktop.org/series/182572/
State : success

== Summary ==

CI Bug Log - changes from xe-6442-e01fa3523da0eecd03ae028b0ad9f5114de8580a_BAT -> xe-pw-182572v1_BAT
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

  * Linux: xe-6442-e01fa3523da0eecd03ae028b0ad9f5114de8580a -> xe-pw-182572v1

  IGT_9261: 9261
  xe-6442-e01fa3523da0eecd03ae028b0ad9f5114de8580a: e01fa3523da0eecd03ae028b0ad9f5114de8580a
  xe-pw-182572v1: 182572v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182572v1/index.html

--===============8257807537034248694==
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
<tr><td><b>Series:</b></td><td>drm/xe/pagefault: Wake a worker which is asleep for a new page fault</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182572/">https://patchwork.freedesktop.org/series/182572/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182572v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182572v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6442-e01fa3523da0eecd03ae028b0ad9f5114de8580a_BAT -&gt; xe-pw-182572v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6442-e01fa3523da0eecd03ae028b0ad9f5114de8580a -&gt; xe-pw-182572v1</li>
</ul>
<p>IGT_9261: 9261<br />
  xe-6442-e01fa3523da0eecd03ae028b0ad9f5114de8580a: e01fa3523da0eecd03ae028b0ad9f5114de8580a<br />
  xe-pw-182572v1: 182572v1</p>

</body>
</html>

--===============8257807537034248694==--
