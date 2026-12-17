Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73342606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:54:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D6F010E066;
	Thu, 17 Dec 2026 04:54:54 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D2CD10E066;
 Thu, 17 Dec 2026 04:54:52 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============8297888935303486982=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/guc=3A_Test_GuC_v70?=
 =?utf-8?q?=2E86=2E0_for_BMG=2C_NVL-P=2C_CRI?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Julia Filipchuk" <julia.filipchuk@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 04:54:52 -0000
Message-ID: <179748329263.16976.9938227492937506911@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217033026.3889931-2-julia.filipchuk@intel.com>
In-Reply-To: <20261217033026.3889931-2-julia.filipchuk@intel.com>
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

--===============8297888935303486982==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/guc: Test GuC v70.86.0 for BMG, NVL-P, CRI
URL   : https://patchwork.freedesktop.org/series/181917/
State : success

== Summary ==

CI Bug Log - changes from xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e_BAT -> xe-pw-181917v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (0 -> 0)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e -> xe-pw-181917v1

  IGT_9248: 9248
  xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e
  xe-pw-181917v1: 181917v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181917v1/index.html

--===============8297888935303486982==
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
<tr><td><b>Series:</b></td><td>drm/xe/guc: Test GuC v70.86.0 for BMG, NVL-P, CRI</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181917/">https://patchwork.freedesktop.org/series/181917/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181917v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181917v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e_BAT -&gt; xe-pw-181917v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (0 -&gt; 0)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e -&gt; xe-pw-181917v1</li>
</ul>
<p>IGT_9248: 9248<br />
  xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e<br />
  xe-pw-181917v1: 181917v1</p>

</body>
</html>

--===============8297888935303486982==--
