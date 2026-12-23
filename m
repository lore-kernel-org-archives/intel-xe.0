Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A243606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 12:51:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 425F210E6A0;
	Wed, 23 Dec 2026 12:51:44 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC05710E6A0;
 Wed, 23 Dec 2026 12:51:42 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6532326549373604980=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/pf=3A_Add_support_fo?=
 =?utf-8?q?r_VF_LMEM_page_offlining_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 23 Dec 2026 12:51:42 -0000
Message-ID: <179803030276.54604.7948570108642673866@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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

--===============6532326549373604980==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/pf: Add support for VF LMEM page offlining (rev2)
URL   : https://patchwork.freedesktop.org/series/182337/
State : success

== Summary ==

CI Bug Log - changes from xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68_BAT -> xe-pw-182337v2_BAT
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

  * Linux: xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68 -> xe-pw-182337v2

  IGT_9261: 9261
  xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68: 0b89fc9f83f8fadce1bf8f4211239ef280d39a68
  xe-pw-182337v2: 182337v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182337v2/index.html

--===============6532326549373604980==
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
<tr><td><b>Series:</b></td><td>drm/xe/pf: Add support for VF LMEM page offlining (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182337/">https://patchwork.freedesktop.org/series/182337/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182337v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182337v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68_BAT -&gt; xe-pw-182337v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68 -&gt; xe-pw-182337v2</li>
</ul>
<p>IGT_9261: 9261<br />
  xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68: 0b89fc9f83f8fadce1bf8f4211239ef280d39a68<br />
  xe-pw-182337v2: 182337v2</p>

</body>
</html>

--===============6532326549373604980==--
