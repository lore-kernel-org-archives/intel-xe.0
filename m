Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6300D606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 13:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOfr4FxW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BC9110F339;
	Mon,  7 Dec 2026 13:52:22 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96A0810F165
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:33 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-387504e3f72so322275eec.2
 for <intel-xe@lists.freedesktop.org>; Mon, 07 Dec 2026 02:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796638773; x=1797243573; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
 b=TOfr4FxW4bXrOSMe04xu0FwgAM4/e3cNGFIiHk9VIO1SXntJ61R8ycy5+H7hvpgDsz
 8sit0lMiZRCO6JgGR3tVbNNgCGVQ8AY0ho6Y3YGgkwzShyoQDco5sWFsOFQFv07SrY74
 +CqvI0E+b/NshMr45OH+J3/6rgLq6d47Z1rdXut8hCsGoLgr9JB/JACZ0VIziHZi4DZY
 GuYHL4RA9tZMtt9MBcLt551bbVHsKmRKv7gJvR1M33xpM2+DEqx+eREYhEgMNA2U2WFJ
 S5AellwdNka1XVzqCKl4tQGyyMsQO6v9KsNz2e+uyLItGNfnQObNSYn/fZ1yNwKou4zb
 YGfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796638773; x=1797243573;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
 b=qeEH+lfLatpauXn3WvMOl1NkoqmEZjSQDJJOUaa7XVj8Y29FxwScKnmjhtZiNhMshg
 fBRaaLGszX70JTfeGx2R5XDF6CJdJ5u9jkxhvaOU5tLdQf2qlBh1ynvtaDrljMq/M50h
 5UbpKFp0z1xzBVLK7hDb0q9R0lDNPTSe4wUOyVVAxkaFGCniALgfLNKi4AUcC8/zSvXC
 FKVNBQiYVNa3TwX8M5rCJuagryEtKEr3yusHv251um5HzHaoJ+p5BN5zJ9VNFKYrY50T
 y95ilZwncbglZL6IiZCGtF1CNFGUlye4J6jD4QicEvyf9t34GT6ARgUzgs+AfeCkrgTM
 i7qQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHMKExSedO4dJHbQjpoSlY/aYNH3LHNP3XHS6D/gsY1INQDRqKeISGAAgQViUgIfZn9TQ2wZeBbxg==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8ejacbwPIOiZIbQ2KbEndbZn5D/IbIKch7sTBhVO30gPLea2Ju
 N4MPm+rIukXmR4VdB/zMPzVqMdGq9tePNat9f/9Xdw1sX0tcNGahpEsG
X-Gm-Gg: AZFdTZfl/RVg8dx7RcpHBR6kjx4loXIJsKrWgP3mtP2fCG+jW6UOF+hHyGuUB5UMMSg
 TZOl0QCnpS9OTg/FwXfMYDyHmNUPOQwPHIUItgYsYwAvLihYsVqcjngwSLZz5dQXFudoK8WsXHh
 7DTNH7hn6Muna/6Q6MgDQVs0bdd/bFSXXe8fxYhXKfsYw5hp5QCB4iKuGOaXgVSwOrj2UYdI1IZ
 FsbON0gw4CNLuLkzq4oUsJL9GiMga2x6yicY12OtHrDlQwwHn49Knhw/AI4BzNwwE6Svp0DiUCI
 3CE/SlBTWF8MCh145YBuq5sufUe3EUIE73MtZSLXH0wbprQqEIU0s7/gSLHyIBW+77ZtGfljMMH
 81zZRnwrVQwGLKEDTZq9jqpZxHNsMggGbMjtnNbmCzKp3nMw1lo6ObdgBguX7iqQZMm7oCRi1KJ
 WxIUXFq2RLZQ2LbXowmSO3wHkcBfcv8e5hxYiHB+/zRQ3NeXIeTQT7qTuHppPOxqcjsV9th/WWe
 U9syhJSuBxVnq7nE18TfjFCM53qkP+Ocmdijny7J7Sq66fPiJdBltK8eryF7P+UZTSPdyJ01Q6y
 Trp0l1rAiy0gOy6HndM0zhdkcafJydPQMJ7G9MTH+7+s0VDvrLfZpLbT7Tc80lCZ5JB6Ot2SNVa
 fIjMV2mNKD+yGsW8CNb66URLmXbCVzM9jIulsucY4tdrtINKIjMSNA7FizricQpyjSfAEqsoN3v
 DD1/nkTcYzGn0GLhCNrbjX3SHDK/UGAB8d7U0Nbt9cmNke/bx3CPIS0tfkPBUQCDXCI7an9d0Cp
 MqL60vlWHqL3FqWPszSvYJ6
X-Received: by 2002:a05:7300:4718:b0:36d:5fbc:8c8d with SMTP id
 5a478bee46e88-38760710baamr11040160eec.2.1796638772691; 
 Mon, 07 Dec 2026 02:19:32 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1440:6287:3548:2f5:38c6:3cfb])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bb842sm39615587eec.15.2026.12.07.02.19.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:19:32 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: ukw2d <kromerx@gmail.com>,
 =?UTF-8?q?Tales=20A=2E=20Mendon=C3=A7a?= <talesam@gmail.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 jani.nikula@intel.com, julia.filipchuk@intel.com, stuart.summers@intel.com,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
Date: Mon,  7 Dec 2026 15:49:20 +0530
Message-ID: <20261207101920.1266774-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
References: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:52:16 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vlad,

That variant is already posted as a follow-up to d5b0bf3f37f1:

https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/

It adds XE_BO_FLAG_FORCE_WC next to NEEDS_UC for the workaround buffers,
so the CPU mapping is write-combined while the GGTT side stays uncached.
On Tales's 7d51 it took resume from 2.43-2.97 s to 0.39-0.40 s, and he
gave it his Reviewed-by and Tested-by. No maintainer has replied yet and
Intel CI has not run on it.

It applies to 7.3.y (I carry it on 7.3.5). If it brings your resume back
to ~0.3 s, a Tested-by on that thread would help.

#regzbot monitor: https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/
#regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side

Thanks,
Navon
