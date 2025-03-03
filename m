Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A93F3C282C6
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:13:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0uu-0006cf-JP; Mon, 03 Mar 2025 03:12:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uc-0006Kq-7m
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:30 -0500
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uZ-0006Ov-9o
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:29 -0500
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-7c081915cf3so565914385a.1
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989545;
 x=1741594345; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=6XKuuznulxSqBGVqhGg9IHGqWAgqV7by8Z1QN18AyyY=;
 b=ENzmKOr/7YBS5C7uyLv4rIUKXjB/PqnTYmQj7lZh1P0i667Pv9cuVSiiNVoTjVIczy
 Ukjc+oxZ5Bgfrsw8NVC19TBOm7Xs98tbdrzYPE4R1L5luyuoId6C4PesFHzi7rHpS4KU
 DN5s80DbUu3qKTGGNxzxUkN7nr+06xW7gh1qnQIvuhm430jkRZvlRl5CgXyCrLRmmitk
 YCswQG26p5ZvNa0YU2DMLhh+6ORvji22gEsHyJndqIjMPxhpX49uvPG5jv4wQXboVwWG
 +DWZYVE5Ucqh7u5UvnZB5w9aTZyjnOoRZqAjxm40Uh0G7W1BhcoH/v/j3mloCh9wK/+w
 4xvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989545; x=1741594345;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=6XKuuznulxSqBGVqhGg9IHGqWAgqV7by8Z1QN18AyyY=;
 b=HHft8CfGtZGAXMCOnFGbwkic0figD8r0lFDCzJ0DagFMpCkMHB4t1zyGowZvhc/To3
 jP+Cao8HqlUQr3dha2AK61YKAFd6eCfnJpvFtPjI2GrNrfMBU/uTV6FIE11VzA6uWj82
 8XDY9/joo+ojmy6EKrGqtG/YrYNBSNT1wE5UFV9FQLXcLcnmynADJJGEhdaD2PzrnIuR
 WaJRzA2smx1KZAmr4+uKaflzB0Qm+4knEZ1gamyRY7leDxZ7b8H8CIsFt+J2hevOazNc
 Cj08N4eDw6R/jjSXuKRU8vUwi113eL1zz/ASMKEb5Rji5K28xxiBO0q9FGL5PWyFZr4+
 Atiw==
X-Gm-Message-State: AOJu0YxACIWRBBYIPGtxRVGQd7i7CjJKritLeFFqz+N0+zMroO0RsZHS
 TZ777MGRG8NjEIoR/CI1wCO0gpOY7jJawetWgT6Rn3whLENPYJErML2g2Yiy3lH9U/QIPdR9tAw
 =
X-Gm-Gg: ASbGncuBnTIm30jLHScdntrJtJMtshglf/R2uiTy960iW+QmClBdJBPLY7/nhG824Aq
 1yRfvlS4+aFGIYpz3KMm4CkX11kRcBQw3SwOyWNEzUiEigK8HTfR6lNVTJ3d3G2ZL0eEPQHdQJO
 hUdKDnHbcHpVU5zOdR6ZVdDtKK3Nl0DTM3Bw5yAKWV+4zo8uY0nDINBuIfu5wn+Xfcn2wyND4gk
 7sedQfYqtdfFj5NG+XY4p+aQIy5h8MhUxatcvM9b2r7AJNpWOuvpTXgP8GJfg/f78UT+pgrLM1v
 a9mjqdq3fvqZufs3ZspEKhIepjsM111ocNCyPK7WUTZSMqY9ADl2MVdAhimcMs3Xcw==
X-Google-Smtp-Source: AGHT+IFlFtYr7LWe5WEtiEHvR3FOALU18MlF85yv6xEf3K+CMqAJsljVuHZd09E6g8ydPoJjRcGlFA==
X-Received: by 2002:a05:620a:2488:b0:7c2:40d1:8593 with SMTP id
 af79cd13be357-7c39c4a472amr1546420085a.3.1740989544704; 
 Mon, 03 Mar 2025 00:12:24 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3c1c5b10asm58798585a.100.2025.03.03.00.12.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:12:24 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 0/6] Various test fixes proposed by Thomas Schmitt
Date: Mon,  3 Mar 2025 02:12:00 -0600
Message-Id: <cover.1740988397.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhvbWFzIFNjaG1pdHQgcHJvcG9zZWQgdmFyaWF0aW9ucyBvbiB0aGVzZSBmaXhlc1sxXS4gSSd2
ZSBicm9rZW4gaGlzCnBhdGNoIGludG8gc2V2ZXJhbCBwYXRjaGVzIHdpdGggaW1wcm92ZW1lbnRz
LgoKR2xlbm4KClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvOTk1NjMwODc1NjgwMDQ3
OTM0M0BzY2RiYWNrdXAud2ViZnJhbWUub3JnLwoKdjI6CiAqIEFkZCBwYXRjaCAjMiB0byBhbGxv
dyBncnViLXNoZWxsLWx1a3MtdGVzdGVyIHRvIGNsZWFudXAgcHJvcGVybHkgb24gZXhwZWN0ZWQK
ICAgZmFpbHVyZS4KICogQWRkIHBhdGNoICM1IHRvIHJlbW92ZSBlbXB0eSBkaXJlY3RvcmllcyBs
ZWZ0IGJ5IHRoZSBjcnlwdG9tb3VudCB0ZXN0cy4KCkdsZW5uIFdhc2hidXJuICg1KToKICB0ZXN0
cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXI6IEFkZCBtaXNzaW5nIGxpbmUgdG8gY3JlYXRl
IFJFVAogICAgdmFyaWFibGUgaW4gY2xlYW51cAogIHRlc3RzOiBDbGVhbnVwIGdlbmVyYXRlZCBm
aWxlcyBvbiBleHBlY3RlZCBmYWlsdXJlIGluCiAgICBncnViX2NtZF9jcnlwdG9tb3VudAogIHRl
c3RzL2dydWJfY21kX2NyeXB0b21vdW50OiBDbGVhbnVwIHRoZSBjcnlwdHNldHVwIHNjcmlwdCB1
bmxlc3MgZGVidWcKICAgIGlzIGVuYWJsZWQKICB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudDog
RGVmYXVsdCBUTVBESVIgdG8gL3RtcAogIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbDogUmVtb3ZlIHRo
ZSB3b3JrIGRpcmVjdG9yeSBvbiBzdWNjZXNzZnVsIHJ1biBhbmQKICAgIGRlYnVnIGlzIG5vdCBv
bgoKVGhvbWFzIFNjaG1pdHQgKDEpOgogIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50OiBSZW1v
dmUgdGVtcG9yYXJ5IGRpcmVjdG9yaWVzIGlmIHN1Y2Nlc3NmdWwKICAgIGFuZCBkZWJ1ZyBpcyBu
b3Qgb24KCiB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbiAgICAgICAgfCAxOCArKysrKysr
KysrKysrKysrLS0KIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbiB8ICA3ICsr
KysrKy0KIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiAgICAgICAgICAgICB8ICAxICsKIDMgZmls
ZXMgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKClJhbmdlLWRpZmYg
YWdhaW5zdCB2MToKMTogIDUwZWEyODBhYTEzOCA9IDE6ICBlNjg2YzE4NDhhYjEgdGVzdHMvdXRp
bC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyOiBBZGQgbWlzc2luZyBsaW5lIHRvIGNyZWF0ZSBSRVQg
dmFyaWFibGUgaW4gY2xlYW51cAotOiAgLS0tLS0tLS0tLS0tID4gMjogIGY5NGViZjlmMDQwZSB0
ZXN0czogQ2xlYW51cCBnZW5lcmF0ZWQgZmlsZXMgb24gZXhwZWN0ZWQgZmFpbHVyZSBpbiBncnVi
X2NtZF9jcnlwdG9tb3VudAoyOiAgNGQ4ZmNhMzkzYmZkICEgMzogIDFkMWZhZWU5MjhjZiB0ZXN0
czogQ2xlYXVwIHRoZSBjcnlwdHNldHVwIHNjcmlwdCBpbiBncnViX2NtZF9jcnlwdG9tb3VudCB1
bmxlc3MgZGVidWcgaXMgZW5hYmxlZAogICAgQEAgTWV0YWRhdGEKICAgICBBdXRob3I6IEdsZW5u
IFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+CiAgICAgCiAgICAgICMjIENv
bW1pdCBtZXNzYWdlICMjCiAgICAtICAgIHRlc3RzOiBDbGVhdXAgdGhlIGNyeXB0c2V0dXAgc2Ny
aXB0IGluIGdydWJfY21kX2NyeXB0b21vdW50IHVubGVzcyBkZWJ1ZyBpcyBlbmFibGVkCiAgICAr
ICAgIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50OiBDbGVhbnVwIHRoZSBjcnlwdHNldHVwIHNj
cmlwdCB1bmxlc3MgZGVidWcgaXMgZW5hYmxlZAogICAgIAogICAgICAgICBUaGlzIGZpeGVzIGFu
IGlzc3VlIHdoZXJlIHRoZSBncnViX2NtZF9jcnlwdG9tb3VudCB0ZXN0IGxlYXZlcyBhIGZpbGUK
ICAgICAgICAgd2l0aCBhbiBhbWJpZ3VvdXMgbmFtZSBpbiB0aGUgLyBkaXJlY3Rvcnkgd2hlbiBU
TVBESVIgaXMgbm90IHNldC4KMzogIGUzMjE3NWIwNmJlNiAhIDQ6ICA1ZjFiNDI0OTE5YjIgdGVz
dHM6IERlZmF1bHQgVE1QRElSIHRvIC90bXAgaW4gZ3J1Yl9jbWRfY3J5cHRvbW91bnQgdGVzdHMK
ICAgIEBAIE1ldGFkYXRhCiAgICAgQXV0aG9yOiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRA
ZWZmaWNpZW50ZWsuY29tPgogICAgIAogICAgICAjIyBDb21taXQgbWVzc2FnZSAjIwogICAgLSAg
ICB0ZXN0czogRGVmYXVsdCBUTVBESVIgdG8gL3RtcCBpbiBncnViX2NtZF9jcnlwdG9tb3VudCB0
ZXN0cwogICAgKyAgICB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudDogRGVmYXVsdCBUTVBESVIg
dG8gL3RtcAogICAgIAogICAgICAgICBUaGlzIGZpeGVzIGJlaGF2aW9yIHdoZXJlIGdydWJfY21k
X2NyeXB0b21vdW50IHRlbXBvcmFyeSBmaWxlcywgd2hpY2ggYXJlCiAgICAgICAgIHNvbWUgdGlt
ZXMgbm90IGNsZWFuZWQgdXAsIGFyZSBsZWZ0IGluIHRoZSAvIGRpcmVjdG9yeS4gU2V0IFRNUERJ
UiBpZiB5b3VyCiAgICBAQCB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbjogX3Rlc3RjYXNl
KCkgewogICAgICsgICAgVE1QRElSPSR7X1RNUERJUn0vYGVjaG8gLW4gIiQoZGF0ZSArJXMpLiR7
TE9HUFJFRklYfSIgfCBzZWQgLWUgJ3MsWyAvXSxfLGcnIC1lICdzLDokLCxnJ2AKICAgICArICAg
IGV4cG9ydCBUTVBESVIKICAgICAgICAgIG1rZGlyIC1wICIkVE1QRElSIgogICAgKyAgICAgc2V0
IC0tICIkQCIgJChbICIke0VYUEVDVEVEUkVTfSIgLWVxIDEgXSAmJiBlY2hvICItLXhmYWlsIikK
ICAgICAgCiAgICAtICAgICBvdXRwdXQ9YCIkQCIgMj4mMWAgfHwgcmVzPSQ/Ci06ICAtLS0tLS0t
LS0tLS0gPiA1OiAgNzc5MjMzMDY0MTI2IHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50OiBSZW1v
dmUgdGVtcG9yYXJ5IGRpcmVjdG9yaWVzIGlmIHN1Y2Nlc3NmdWwgYW5kIGRlYnVnIGlzIG5vdCBv
bgo0OiAgNmVmNzU1NjZlNTBiID0gNjogIGU5ZmM0NGUwNzUzOSB0ZXN0cy91dGlsL2dydWItc2hl
bGw6IFJlbW92ZSB0aGUgd29yayBkaXJlY3Rvcnkgb24gc3VjY2Vzc2Z1bCBydW4gYW5kIGRlYnVn
IGlzIG5vdCBvbgotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
