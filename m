Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1674606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 22:06:06 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDA7E10E7AE;
	Tue,  8 Dec 2026 22:06:06 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E097610E581;
 Tue,  8 Dec 2026 22:06:05 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2592870792939401192=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_Work_around_52-bit_limitati?=
 =?utf-8?q?on_in_CRI_media_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 08 Dec 2026 22:06:05 -0000
Message-ID: <179676756591.7535.3273914027930688173@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208203850.236315-4-stuart.summers@intel.com>
In-Reply-To: <20261208203850.236315-4-stuart.summers@intel.com>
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

--===============2592870792939401192==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Work around 52-bit limitation in CRI media (rev3)
URL   : https://patchwork.freedesktop.org/series/180461/
State : success

== Summary ==

CI Bug Log - changes from xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2_BAT -> xe-pw-180461v3_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (14 -> 14)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2 -> xe-pw-180461v3

  IGT_9230: 9230
  xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2: 8619e57e096e7b8a811045e25d7c244d49dfc8a2
  xe-pw-180461v3: 180461v3

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180461v3/index.html

--===============2592870792939401192==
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
<tr><td><b>Series:</b></td><td>Work around 52-bit limitation in CRI media (rev3)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180461/">https://patchwork.freedesktop.org/series/180461/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180461v3/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180461v3/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2_BAT -&gt; xe-pw-180461v3_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (14 -&gt; 14)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2 -&gt; xe-pw-180461v3</li>
</ul>
<p>IGT_9230: 9230<br />
  xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2: 8619e57e096e7b8a811045e25d7c244d49dfc8a2<br />
  xe-pw-180461v3: 180461v3</p>

</body>
</html>

--===============2592870792939401192==--
