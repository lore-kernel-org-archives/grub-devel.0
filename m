Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ECC1ECE7AF5
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV1X-00071l-LM; Fri, 06 Sep 2024 05:12:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1W-0006zd-OR
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:58 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1V-0002ph-1m
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:58 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-42bb7298bdeso18363635e9.1
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:12:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613975; x=1726218775; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wlYmelvDsTPogrWfgtsIuE2IKR6tTkW7axhcWErk2t0=;
 b=R03x5tTlKv61XKaQm5ynDIjIfgAhQw80DE5w1yZBSw2SZcOdNcVA2tqLEf3Mh5Oe5U
 JeKc0NTH7dsv4DO+dwfFje4pyBp3w7JEhwtOOH9o8kvlQXPIlY/mIWbYbKpO6efxHeQw
 enTM/Ex3TnxsvJi8VKU+SvsQTcqF/jku0S/JrumQSGFta0xtc3kP/ic5T579S2asz8fC
 3rMEa1ZLAcRorcvN/XYnUvUFZfz9OxUECb8Z4J2zdSL09k5zh0LF9+bwosn5TC4Ffk+S
 nigavWJ9LXg+Nox42YWodaSoSHvqMVbPG2YyC85NdQ5NJZMmORGcDPobzapV2wEtgyYr
 x0lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613975; x=1726218775;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wlYmelvDsTPogrWfgtsIuE2IKR6tTkW7axhcWErk2t0=;
 b=VS4AanaJcHRibpxCHDn5LftQn8/ifRKpdtC4vwFLBoIq4nrcog+1t2RTBAR735y9of
 LrnaHzJt4dhTmoX4a5DM2o1Gw7MF8pDt/3k0ZyHn3Ywe8utliXJecmv6jz85bo+gsEtN
 Yhgbc9Pi8+GlZ/PhUE6/O2rwbXXoRyjMv+xWCj+WWo6F85TM9J8KbZ6na1rOcisomexm
 rrBgJoH/TdEGdu24wnHB9sfw8Loep/30WKaAKNbpdtZC4kefOcjMtvlMxE2itQTyWUsa
 YUDQpxuUuA+qsZk71qtYPBREMta2EtB6E3kvG1f22shXVjf0h7qZDy6CtkQp/myMzMOX
 WmTQ==
X-Gm-Message-State: AOJu0YyZscn6p5TrEHHGDznoj7ORuNodtAhjmG0ed/jaqesUi1PXDjPr
 ebmzk6TmTFziWrc4WPUDGyYPWG7XUhNYmHESN/LyEtBAJJKUSXpBmxzkmg2qVPlXky+uFQDF+if
 Z4oY=
X-Google-Smtp-Source: AGHT+IFHq88nH41cd9X1YcWH9ro/GVSR1uwadYluPgWBSBo8bNVa+ama/VyKRBPeJr+XTxs19eonhA==
X-Received: by 2002:a05:6000:4402:b0:374:c429:b066 with SMTP id
 ffacd0b85a97d-374c429b877mr11930558f8f.63.1725613975390; 
 Fri, 06 Sep 2024 02:12:55 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2dadbff2c8bsm1037486a91.1.2024.09.06.02.12.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:12:54 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 29/33] diskfilter: look up cryptodisk devices first
Date: Fri,  6 Sep 2024 17:11:21 +0800
Message-Id: <20240906091125.11570-30-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=glin@suse.com; helo=mail-wm1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwg
Z3J1Yi5jZmcgbWF5Cmxvb2sgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAt
LXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC50cG0KICBjcnlwdG9tb3VudCAt
dSA8UEFSVC1VVUlEPiAtUCB0cG0yCiAgc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IDxGUy1V
VUlEPgoKU2luY2UgdGhlIGRpc2sgc2VhcmNoIG9yZGVyIGlzIGJhc2VkIG9uIHRoZSBvcmRlciBv
ZiBtb2R1bGUgbG9hZGluZywgdGhlCmF0dGFja2VyIGNvdWxkIGluc2VydCBhIG1hbGljaW91cyBk
aXNrIHdpdGggdGhlIHNhbWUgRlMtVVVJRCByb290IHRvCnRyaWNrIGdydWIyIHRvIGJvb3QgaW50
byB0aGUgbWFsaWNpb3VzIHJvb3QgYW5kIGZ1cnRoZXIgZHVtcCBtZW1vcnkgdG8Kc3RlYWwgdGhl
IHVuc2VhbGVkIGtleS4KCkRvIGRlZmVuZCBhZ2FpbnN0IHN1Y2ggYW4gYXR0YWNrLCB3ZSBjYW4g
c3BlY2lmeSB0aGUgaGludCBwcm92aWRlZCBieQonZ3J1Yi1wcm9iZScgdG8gc2VhcmNoIHRoZSBl
bmNyeXB0ZWQgcGFydGl0aW9uIGZpcnN0OgoKc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IC0t
aGludD0nY3J5cHRvdXVpZC88UEFSVC1VVUlEPicgPEZTLVVVSUQ+CgpIb3dldmVyLCBmb3IgTFZN
IG9uIGFuIGVuY3J5cHRlZCBwYXJ0aXRpb24sIHRoZSBzZWFyY2ggaGludCBwcm92aWRlZCBieQon
Z3J1Yi1wcm9iZScgaXM6CgogIC0taGludD0nbHZtaWQvPFZHLVVVSUQ+LzxMVi1VVUlEPicKCkl0
IGRvZXNuJ3QgZ3VhcmFudGVlIHRvIGxvb2sgdXAgdGhlIGxvZ2ljYWwgdm9sdW1lIGZyb20gdGhl
IGVuY3J5cHRlZApwYXJ0aXRpb24sIHNvIHRoZSBhdHRhY2tlciBtYXkgaGF2ZSB0aGUgY2hhbmNl
IHRvIGZvb2wgZ3J1YjIgdG8gYm9vdAppbnRvIHRoZSBtYWxpY2lvdXMgZGlzay4KClRvIG1pbmlt
aXplIHRoZSBhdHRhY2sgc3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBkaXNrIGRldmlj
ZSBzZWFyY2gKaW4gZGlza2ZpbHRlciB0byBsb29rIHVwIGNyeXB0b2Rpc2sgZGV2aWNlcyBmaXJz
dCBhbmQgdGhlbiBvdGhlcnMsIHNvCnRoYXQgdGhlIGF1dG8tdW5sb2NrZWQgZGlzayB3aWxsIGJl
IGZvdW5kIGZpcnN0LCBub3QgdGhlIGF0dGFja2VyJ3MgZGlzay4KCkNjOiBGYWJpYW4gVm9ndCA8
ZnZvZ3RAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpS
ZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyB8IDMxICsrKysrKysrKysrKysrKysrKysrKystLS0t
LS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyMiBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyBiL2dydWItY29yZS9kaXNr
L2Rpc2tmaWx0ZXIuYwppbmRleCAyMWUyMzk1MTEuLjYwNjE5NWMyNiAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCisrKyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIu
YwpAQCAtMjI2LDE1ICsyMjYsMjggQEAgc2Nhbl9kZXZpY2VzIChjb25zdCBjaGFyICphcm5hbWUp
CiAgIGludCBuZWVkX3Jlc2NhbjsKIAogICBmb3IgKHB1bGwgPSAwOyBwdWxsIDwgR1JVQl9ESVNL
X1BVTExfTUFYOyBwdWxsKyspCi0gICAgZm9yIChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBw
ID0gcC0+bmV4dCkKLSAgICAgIGlmIChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJU0tGSUxU
RVJfSUQKLQkgICYmIHAtPmRpc2tfaXRlcmF0ZSkKLQl7Ci0JICBpZiAoKHAtPmRpc2tfaXRlcmF0
ZSkgKHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKLQkgICAgcmV0dXJuOwotCSAgaWYgKGFy
bmFtZSAmJiBpc19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCi0JICAgIHJldHVy
bjsKLQl9CisgICAgeworICAgICAgLyogbG9vayB1cCB0aGUgY3J5dG9kaXNrIGRldmljZXMgZmly
c3QgKi8KKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5leHQp
CisJaWYgKHAtPmlkID09IEdSVUJfRElTS19ERVZJQ0VfQ1JZUFRPRElTS19JRCAmJiBwLT5kaXNr
X2l0ZXJhdGUpCisJICB7CisJICAgIGlmICgocC0+ZGlza19pdGVyYXRlKSAoc2Nhbl9kaXNrX2hv
b2ssIE5VTEwsIHB1bGwpKQorCSAgICAgIHJldHVybjsKKwkgICAgaWYgKGFybmFtZSAmJiBpc19s
dl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCisJICAgICAgcmV0dXJuOworCSAgICBi
cmVhazsKKwkgIH0KKworICAgICAgLyogY2hlY2sgdGhlIGRldmljZXMgb3RoZXIgdGhhbiBjcnl0
b2Rpc2sgKi8KKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5l
eHQpCisJaWYgKHAtPmlkICE9IEdSVUJfRElTS19ERVZJQ0VfRElTS0ZJTFRFUl9JRCAmJiBwLT5k
aXNrX2l0ZXJhdGUpCisJICB7CisJICAgIGlmICgocC0+ZGlza19pdGVyYXRlKSAoc2Nhbl9kaXNr
X2hvb2ssIE5VTEwsIHB1bGwpKQorCSAgICAgIHJldHVybjsKKwkgICAgaWYgKGFybmFtZSAmJiBp
c19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCisJICAgICAgcmV0dXJuOworCSAg
fQorICAgIH0KIAogICBzY2FuX2RlcHRoID0gMDsKICAgbmVlZF9yZXNjYW4gPSAxOwotLSAKMi4z
NS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
