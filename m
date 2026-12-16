Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE0F606A322
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 12:52:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B054410EB99;
	Wed, 16 Dec 2026 12:52:20 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB4B210E943;
 Wed, 16 Dec 2026 12:52:19 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1720560809846796256=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_Allow_overriding_?=
 =?utf-8?q?Ocode_firmware_file_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 12:52:19 -0000
Message-ID: <179742553975.11394.17799162753090445706@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216120817.2585856-2-mallesh.koujalagi@intel.com>
In-Reply-To: <20261216120817.2585856-2-mallesh.koujalagi@intel.com>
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

--===============1720560809846796256==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Allow overriding Ocode firmware file (rev2)
URL   : https://patchwork.freedesktop.org/series/180767/
State : success

== Summary ==

CI Bug Log - changes from xe-6387-c154ccc8e00cff845f8b8e9229505d93dd6ffa9b_BAT -> xe-pw-180767v2_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 14)
------------------------------

  Missing    (1): bat-bmg-vm 


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6387-c154ccc8e00cff845f8b8e9229505d93dd6ffa9b -> xe-pw-180767v2

  IGT_9247: 9247
  xe-6387-c154ccc8e00cff845f8b8e9229505d93dd6ffa9b: c154ccc8e00cff845f8b8e9229505d93dd6ffa9b
  xe-pw-180767v2: 180767v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180767v2/index.html

--===============1720560809846796256==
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
<tr><td><b>Series:</b></td><td>drm/xe: Allow overriding Ocode firmware file (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180767/">https://patchwork.freedesktop.org/series/180767/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180767v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180767v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6387-c154ccc8e00cff845f8b8e9229505d93dd6ffa9b_BAT -&gt; xe-pw-180767v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 14)</h2>
<p>Missing    (1): bat-bmg-vm </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6387-c154ccc8e00cff845f8b8e9229505d93dd6ffa9b -&gt; xe-pw-180767v2</li>
</ul>
<p>IGT_9247: 9247<br />
  xe-6387-c154ccc8e00cff845f8b8e9229505d93dd6ffa9b: c154ccc8e00cff845f8b8e9229505d93dd6ffa9b<br />
  xe-pw-180767v2: 180767v2</p>

</body>
</html>

--===============1720560809846796256==--
