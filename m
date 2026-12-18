Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801C4606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4523010EFE9;
	Fri, 18 Dec 2026 11:04:01 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B606710EFE9;
 Fri, 18 Dec 2026 11:03:59 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3772004402735331542=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_series_starting_with_=5B1/2?=
 =?utf-8?q?=5D_drm/xe/svm=3A_Use_drm=5Fdbg_for_get=5Fpages_retry_exhaustion?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 18 Dec 2026 11:03:59 -0000
Message-ID: <179759183973.28736.11755362916776629350@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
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

--===============3772004402735331542==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: series starting with [1/2] drm/xe/svm: Use drm_dbg for get_pages retry exhaustion
URL   : https://patchwork.freedesktop.org/series/182151/
State : success

== Summary ==

CI Bug Log - changes from xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e_BAT -> xe-pw-182151v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 14)
------------------------------

  Missing    (1): bat-bmg-1 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9250 -> IGT_9251
  * Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -> xe-pw-182151v1

  IGT_9250: 9250
  IGT_9251: 9251
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e
  xe-pw-182151v1: 182151v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182151v1/index.html

--===============3772004402735331542==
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
<tr><td><b>Series:</b></td><td>series starting with [1/2] drm/xe/svm: Use drm_dbg for get_pages retry exhaustion</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182151/">https://patchwork.freedesktop.org/series/182151/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182151v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182151v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e_BAT -&gt; xe-pw-182151v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 14)</h2>
<p>Missing    (1): bat-bmg-1 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9250 -&gt; IGT_9251</li>
<li>Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -&gt; xe-pw-182151v1</li>
</ul>
<p>IGT_9250: 9250<br />
  IGT_9251: 9251<br />
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e<br />
  xe-pw-182151v1: 182151v1</p>

</body>
</html>

--===============3772004402735331542==--
