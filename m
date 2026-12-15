Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A763606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 17:58:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2103310E92E;
	Tue, 15 Dec 2026 17:58:01 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B91B610E92E;
 Tue, 15 Dec 2026 17:57:59 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1366043354579866244=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_Fix_dma-buf_impor?=
 =?utf-8?q?t_of_large_system-memory_BOs_behind_an_IOMMU?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Bagus Hanindhito via B4 Relay" <devnull+hanindhito.bagus.my.id@kernel.org>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 15 Dec 2026 17:57:59 -0000
Message-ID: <179735747975.3889.3162443489228971463@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
In-Reply-To: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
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

--===============1366043354579866244==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Fix dma-buf import of large system-memory BOs behind an IOMMU
URL   : https://patchwork.freedesktop.org/series/181696/
State : success

== Summary ==

CI Bug Log - changes from xe-6376-36501da5bce428233429f709d91f50cff1ff2a0e_BAT -> xe-pw-181696v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (12 -> 12)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6376-36501da5bce428233429f709d91f50cff1ff2a0e -> xe-pw-181696v1

  IGT_9245: 9245
  xe-6376-36501da5bce428233429f709d91f50cff1ff2a0e: 36501da5bce428233429f709d91f50cff1ff2a0e
  xe-pw-181696v1: 181696v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181696v1/index.html

--===============1366043354579866244==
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
<tr><td><b>Series:</b></td><td>drm/xe: Fix dma-buf import of large system-memory BOs behind an IOMMU</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181696/">https://patchwork.freedesktop.org/series/181696/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181696v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181696v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6376-36501da5bce428233429f709d91f50cff1ff2a0e_BAT -&gt; xe-pw-181696v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (12 -&gt; 12)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6376-36501da5bce428233429f709d91f50cff1ff2a0e -&gt; xe-pw-181696v1</li>
</ul>
<p>IGT_9245: 9245<br />
  xe-6376-36501da5bce428233429f709d91f50cff1ff2a0e: 36501da5bce428233429f709d91f50cff1ff2a0e<br />
  xe-pw-181696v1: 181696v1</p>

</body>
</html>

--===============1366043354579866244==--
