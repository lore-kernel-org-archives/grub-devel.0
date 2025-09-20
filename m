Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 91DEECAC5A7
	for <grub-devel@archiver.kernel.org>; Sat, 20 Sep 2025 13:17:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uzxSY-0003bK-GQ; Sat, 20 Sep 2025 09:17:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1uzmBT-0007pq-3b
 for grub-devel@gnu.org; Fri, 19 Sep 2025 21:14:39 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1uzmBQ-0001cj-39
 for grub-devel@gnu.org; Fri, 19 Sep 2025 21:14:38 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-45dd5e24d16so25695175e9.3
 for <grub-devel@gnu.org>; Fri, 19 Sep 2025 18:14:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758330872; x=1758935672; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=d09wxSpMR8D4e27YuNOKKHQGNQkGVfKgvge23Vcv3M8=;
 b=mr2sXeIEjJiXkrE5qz/Ebxv/OL2gWOM/KNf/4VE2+LdA54pxNkb76P/g/20Zdjy4+m
 W7Kiasnsv6cA8PiZILGjjqj8hWtt8UMn3C3PLQgS9ued8zVzpNEt2dQVr1thMncE5Wx2
 IjGSySVK0L4s2WJg+QHwcEZH6ZmylN0IHgERlQdYiPWWPnUhpD/RJAdgILSVXWJ6Qhkd
 lRWTR7fk0CjTQ4TFuFqBrOYgJlmp0//iRxc+WEDhbIkpfwj9aA/7LpVVgTHlZg9U+4MH
 h36haci6mpf4GQXv9k0DpQJtSTxd502Bk333p7LtTKPilEEAP5V97Z1r0NjSme96Gyfr
 E7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758330872; x=1758935672;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=d09wxSpMR8D4e27YuNOKKHQGNQkGVfKgvge23Vcv3M8=;
 b=n+OpMMsca34fbWNpTgkmuEfLNZRRH61d8mJtF6RzxETR3mBP1E4LAo5sWJjluupf57
 //hBw3cK2nwPu/F8ZoaNcglyPmtpZ8O4itvN32bwXTplSjPt9vUKmnE5b/usrsEYVpq/
 GvbHj/KNxmt+CCndSeLX4O5ndAkUdvUgDabeDskiTrjHjdxfXs7vlncFzm3UmTjnUprC
 Kbzwbea7FuTAENm/H8XzMqCG+7vz+MzilUIn5yaSBoVWCJcuL5g5HSiAqDPl8yqigmqq
 CRg2KkeG8kOwIKeD6brERJ9WrH76Y5tl0FgbwCVoIa9uOMtCWkOV1jriT2cTglC60IRA
 g/Ig==
X-Gm-Message-State: AOJu0Yx9eXolgAfIIshzI4nvr0FLQtiMflY/ZKe9RPleR1f6AZoeQWtr
 BmVu3AnxmxzyWt4Qya9ntn0WN+Ge4AWWV0rs+uxnnHISPy0oMexe39ppUzjbFqgz
X-Gm-Gg: ASbGncs7ombHGnmgxWBwbsXS4A652W7t2NoI/wve4Ib0E2bYiXKplakwDPOsAvMylXH
 tg5F0iPoidX2pu2FoStySAg6/AJlc1jioFyxI0NNPjWCIHuWi/bMfSetaZ9Ckcnc+lAfBtcZ2To
 8xA/ok5VB1uZ8x9UqXawvV318VSi0r0Pc+UCuWqtvPD6TH5fmWkNWjOyy/SnBk7gcObUjKNRMJL
 vJkvnK63zKj56Rfs9YutwMtsA9gm51Y5BInrKG2jE+0pK2vcSPN5a2AbKtLumX09JLlUEjoeqO3
 Cm8hYecIy+KNMp5uVjGepR+nQ/zNavk6M6pdfESLbEvF9SNevnDKtvrDZbXLvqKODro9QcAfuJ+
 dI77c7fsYXqnFvrjUxgy4VyFnMNkO
X-Google-Smtp-Source: AGHT+IFRYEAWlekALCQoJkBNd03Nt5cA1k+1/Go+EnqjrHoxEqZPt4bOlTc2B74/a4fL4NJVvPkfrw==
X-Received: by 2002:a05:600c:3b05:b0:45f:2cd5:507c with SMTP id
 5b1f17b1804b1-467ebda8e6emr46967785e9.36.1758330872292; 
 Fri, 19 Sep 2025 18:14:32 -0700 (PDT)
Received: from localhost ([2a01:4b00:d036:ae00:674c:7e71:4d30:cf86])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-3ee0fbf1d35sm10769860f8f.55.2025.09.19.18.14.30
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Sep 2025 18:14:30 -0700 (PDT)
From: luca.boccassi@gmail.com
To: grub-devel@gnu.org
Subject: [PATCH] efi/tpm: call get_active_pcr_banks() only with TCG2 1.1 or
 newer
Date: Sat, 20 Sep 2025 02:12:32 +0100
Message-ID: <20250920011426.3476812-1-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=luca.boccassi@gmail.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 20 Sep 2025 09:17:00 -0400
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTHVjYSBCb2NjYXNzaSA8bHVjYS5ib2NjYXNzaUBnbWFpbC5jb20+CgpUaGUgY2FsbCB3
YXMgYWRkZWQgaW4gdGhlIDEuMSByZXZpc2lvbiBvZiB0aGUgc3BlYywgMS4wIGRvZXMKbm90IGhh
dmUgaXQsIGFuZCB0aGVyZSBhcmUgc29tZSBtYWNoaW5lcyBvdXQgdGhlcmUgd2l0aCBhIFRQTTIK
YW5kIGEgVUVGSSBmaXJtd2FyZSB0aGF0IG9ubHkgc3VwcG9ydHMgdmVyc2lvbiAxLjAsIHNvIHRo
ZQpjYWxsIGZhaWxzIGluIHRob3NlIGNhc2VzLgpDaGVjayB0aGUgcmVwb3J0ZWQgdmVyc2lvbiBi
ZWZvcmUgY2FsbGluZyBnZXRfYWN0aXZlX3Bjcl9iYW5rcygpLgoKU2VlIFRhYmxlIDQgaW4gc2Vj
dGlvbiA2LjIgb2YgdGhlIFRDRyBFRkkgUHJvdG9jb2wgU3BlY2lmaWNhdGlvbjoKCmh0dHBzOi8v
dHJ1c3RlZGNvbXB1dGluZ2dyb3VwLm9yZy93cC1jb250ZW50L3VwbG9hZHMvRUZJLVByb3RvY29s
LVNwZWNpZmljYXRpb24tcmV2MTMtMTYwMzMwZmluYWwucGRmCgpGb2xsb3ctdXAgZm9yIGYzMjZj
NWM0NzUzYzM2YTkwNjhiYTY2MDM2NTY2MjI5YTA5NzU5MDgKClNpZ25lZC1vZmYtYnk6IEx1Y2Eg
Qm9jY2Fzc2kgPGx1Y2EuYm9jY2Fzc2lAZ21haWwuY29tPgotLS0KRm91bmQgb3V0IHRoZSBoYXJk
IHdheTogaHR0cHM6Ly9naXRodWIuY29tL3N5c3RlbWQvc3lzdGVtZC9pc3N1ZXMvMzg5MzIKCiBn
cnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jIHwgMzEgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDMwIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2VmaS90cG0uYwppbmRleCA1OWQwYjY3MDguLjdiNDkzYzg5MCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvZWZp
L3RwbS5jCkBAIC0zOSw2ICszOSw3IEBAIHN0YXRpYyBncnViX3VpbnQ4X3QgZ3J1Yl90cG1fdmVy
c2lvbjsKIAogc3RhdGljIGdydWJfaW50OF90IHRwbTFfcHJlc2VudCA9IC0xOwogc3RhdGljIGdy
dWJfaW50OF90IHRwbTJfcHJlc2VudCA9IC0xOworc3RhdGljIGdydWJfaW50OF90IHRwbTJfcGNy
X2JhbmtzX3JlcG9ydGluZ19wcmVzZW50ID0gLTE7CiAKIHN0YXRpYyBncnViX2VmaV9ib29sZWFu
X3QKIGdydWJfdHBtMV9wcmVzZW50IChncnViX2VmaV90cG1fcHJvdG9jb2xfdCAqdHBtKQpAQCAt
ODksNiArOTAsMzQgQEAgZ3J1Yl90cG0yX3ByZXNlbnQgKGdydWJfZWZpX3RwbTJfcHJvdG9jb2xf
dCAqdHBtKQogICByZXR1cm4gKGdydWJfZWZpX2Jvb2xlYW5fdCkgdHBtMl9wcmVzZW50OwogfQog
CitzdGF0aWMgZ3J1Yl9lZmlfYm9vbGVhbl90CitncnViX3RwbTJfcGNyX2JhbmtzX3JlcG9ydGlu
Z19wcmVzZW50IChncnViX2VmaV90cG0yX3Byb3RvY29sX3QgKnRwbSkKK3sKKyAgZ3J1Yl9lZmlf
c3RhdHVzX3Qgc3RhdHVzOworICBFRklfVENHMl9CT09UX1NFUlZJQ0VfQ0FQQUJJTElUWSBjYXBz
OworCisgIGNhcHMuU2l6ZSA9IChncnViX3VpbnQ4X3QpIHNpemVvZiAoY2Fwcyk7CisKKyAgaWYg
KHRwbTJfcGNyX2JhbmtzX3JlcG9ydGluZ19wcmVzZW50ICE9IC0xKQorICAgIHJldHVybiAoZ3J1
Yl9lZmlfYm9vbGVhbl90KSB0cG0yX3Bjcl9iYW5rc19yZXBvcnRpbmdfcHJlc2VudDsKKworICBp
ZiAoIWdydWJfdHBtMl9wcmVzZW50ICh0cG0pKQorICAgIHJldHVybiAoZ3J1Yl9lZmlfYm9vbGVh
bl90KSAodHBtMl9wY3JfYmFua3NfcmVwb3J0aW5nX3ByZXNlbnQgPSAwKTsKKworICBzdGF0dXMg
PSB0cG0tPmdldF9jYXBhYmlsaXR5ICh0cG0sICZjYXBzKTsKKworICBpZiAoc3RhdHVzICE9IEdS
VUJfRUZJX1NVQ0NFU1MgfHwgY2Fwcy5TdHJ1Y3R1cmVWZXJzaW9uLk1ham9yIDwgMQorICAgICAg
fHwgKGNhcHMuU3RydWN0dXJlVmVyc2lvbi5NYWpvciA9PSAxICYmIGNhcHMuU3RydWN0dXJlVmVy
c2lvbi5NaW5vciA8IDEpKQorICAgIHRwbTJfcGNyX2JhbmtzX3JlcG9ydGluZ19wcmVzZW50ID0g
MDsKKyAgZWxzZQorICAgIHRwbTJfcGNyX2JhbmtzX3JlcG9ydGluZ19wcmVzZW50ID0gMTsKKwor
ICBncnViX2RwcmludGYgKCJ0cG0iLCAidHBtMiBQQ1IgYmFua3MgcmVwb3J0aW5nJXMgcHJlc2Vu
dFxuIiwKKwkJdHBtMl9wY3JfYmFua3NfcmVwb3J0aW5nX3ByZXNlbnQgPyAiIiA6ICIgTk9UIik7
CisKKyAgcmV0dXJuIChncnViX2VmaV9ib29sZWFuX3QpIHRwbTJfcGNyX2JhbmtzX3JlcG9ydGlu
Z19wcmVzZW50OworfQorCiBzdGF0aWMgZ3J1Yl9lZmlfYm9vbGVhbl90CiBncnViX3RwbV9oYW5k
bGVfZmluZCAoZ3J1Yl9lZmlfaGFuZGxlX3QgKnRwbV9oYW5kbGUsCiAJCSAgICAgIGdydWJfZWZp
X3VpbnQ4X3QgKnByb3RvY29sX3ZlcnNpb24pCkBAIC0zNTUsNyArMzg0LDcgQEAgZ3J1Yl90cG0y
X2FjdGl2ZV9wY3JfYmFua3MgKHZvaWQpCiAgICAgICByZXR1cm4gMDsKICAgICB9CiAKLSAgaWYg
KGdydWJfdHBtMl9wcmVzZW50ICh0cG0pKQorICBpZiAoZ3J1Yl90cG0yX3Bjcl9iYW5rc19yZXBv
cnRpbmdfcHJlc2VudCAodHBtKSkKICAgICB7CiAgICAgICBncnViX2VmaV9zdGF0dXNfdCBzdGF0
dXMgPSB0cG0tPmdldF9hY3RpdmVfcGNyX2JhbmtzICh0cG0sICZhY3RpdmVfcGNyX2JhbmtzKTsK
IAotLSAKMi40Ny4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
