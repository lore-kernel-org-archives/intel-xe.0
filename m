Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4DB606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:53:29 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33B2C10EED7;
	Mon, 21 Dec 2026 20:53:29 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6ECE310EED7;
 Mon, 21 Dec 2026 20:53:27 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6116236294385952288=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/xe3p=3A_Interpret_re?=
 =?utf-8?q?source_copy_fuse_as_mask_of_sub-copies?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Gustavo Sousa" <gustavo.sousa@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 21 Dec 2026 20:53:27 -0000
Message-ID: <179788640744.45737.18061592304730933149@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261221-xe3p-res-copy-fuse-subcopy-v2-1-37959a03188f@intel.com>
In-Reply-To: <20261221-xe3p-res-copy-fuse-subcopy-v2-1-37959a03188f@intel.com>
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

--===============6116236294385952288==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/xe3p: Interpret resource copy fuse as mask of sub-copies
URL   : https://patchwork.freedesktop.org/series/182389/
State : success

== Summary ==

CI Bug Log - changes from xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a_BAT -> xe-pw-182389v1_BAT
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

  * IGT: IGT_9256 -> IGT_9258
  * Linux: xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a -> xe-pw-182389v1

  IGT_9256: 9256
  IGT_9258: 9258
  xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a: 5225e9c039454a90a54581bbf9964542b4e8423a
  xe-pw-182389v1: 182389v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182389v1/index.html

--===============6116236294385952288==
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
<tr><td><b>Series:</b></td><td>drm/xe/xe3p: Interpret resource copy fuse as mask of sub-copies</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182389/">https://patchwork.freedesktop.org/series/182389/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182389v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182389v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a_BAT -&gt; xe-pw-182389v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9256 -&gt; IGT_9258</li>
<li>Linux: xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a -&gt; xe-pw-182389v1</li>
</ul>
<p>IGT_9256: 9256<br />
  IGT_9258: 9258<br />
  xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a: 5225e9c039454a90a54581bbf9964542b4e8423a<br />
  xe-pw-182389v1: 182389v1</p>

</body>
</html>

--===============6116236294385952288==--
