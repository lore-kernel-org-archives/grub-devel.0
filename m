Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D667FCA1002
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 01:47:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utG7S-0003XP-7H; Mon, 01 Sep 2025 21:47:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7Q-0003Wq-Kx
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:32 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7M-0007XQ-H5
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:32 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-45b7d497ab9so42676345e9.0
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 18:47:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756777646; x=1757382446; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=kc+RnpPGFQwOs/wYXKak4FCcvjthGqMHt7ZOuU801Io=;
 b=Hwwi+N/vjfaP83A11imBq5fb0itGvaTdGqf9xs6CaPzQoMjDiNrhBcx5LG3x9fiSx+
 aNClfBMQ2+DxjP8+4+MZxczxsMS5jg6Vc7mj6b4IFRelLiVEI5aPIE/FCbDkJZ+Zva7q
 +5PFF5GAMRgTryjPnAtvVdvINHLBLQk6wUXIicZCshp65au3cY9QhmLaAYtBs9cyEeWi
 6qeRBlBzJWyXKNGtdGMXwjn73PiVxOBcFqtOrNRVcIT6UUeBd9w+btR8MqfkD7gwfO9v
 883Sc7dJEdd1WzpY9t4QnRRkQMrcowW7clDemNSOvs15xaLcYgf/AATWOaXSCUiyKAz4
 agRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756777646; x=1757382446;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=kc+RnpPGFQwOs/wYXKak4FCcvjthGqMHt7ZOuU801Io=;
 b=K750zQgBxdDcSWhWCOhSfGb8rsT8JAK7LB1u1WbWkFHhYuGcJHLGShl5ulTT2nVchM
 AFjFQnuNz4VLIrbuSgF6bQWflJINPLAh8GTkekRGSyUapXhMSW+87jaSfBvXB8vqjVl6
 B5q2fPrqKT0W+hfJl8Q84ycwHjAV+DCoOF/mYGpHE6enrMvRaqEZxVckGV84IH+TCBnY
 y+pYL1Lf+6yDE/IGQp0SnlSyRFDZTlMHmsaUmzI1uVc2Ov4N/2ApJm/Y8odZxrs7kQrN
 +ONrnTWPwXQfAj0iJzr+ijwiZyAfOQPWSnsxAdmFOdC5Hjn7ulgvtrGkc35FXAAzQUKK
 SbXQ==
X-Gm-Message-State: AOJu0YxrGRlVP7fBD114X0nfLePbUQ8EsNYSl/B9GyfrjgJfE4VmEXPi
 OptcB3L7ADF5h38ve2RRdI+o4BRHxinvO1ZjaiwNwODHf+TJQRl1OSQBCgidhCFaAhXYnQVlrGy
 CX83N
X-Gm-Gg: ASbGncvhIVnDECkS0Dy36OwRn4tiROTJOyLTMjMB5PjrUL617MJnD9NqGQLocpYcINQ
 94Bb1waPeNB8Cn0R9vXz1clPC17dOT0F1jXi2upKEhGH/ztVa4dAOox8xVNtaiFvcV5sK5irwd5
 ZXGMl3tHd0o6oFgJSvTSgEAonCrHSKRFquDvI67bW0n4dM98FIs3YP2gXa+i6SOZOMSvRtOLfMo
 aG8g8AptTTt7BcUItym3AeVGy8DGxkUgR7XRCwOlngXys5M4hfOD7F2WZOUPsbgYiRDwjqSxVfV
 +wzjG4OetBhenkNseFPzwKikDb9E4ENHwweCfSFIqPQ3vQ9O2PmK9bG813IdNj6JR5s/d/oyC59
 fG5eb0EsScjTdyIX+A71/Zjyz/RpCTWmMt0NSrs1ggKmh2ppTxFKk95KAVKc006U=
X-Google-Smtp-Source: AGHT+IE4jjNM+6JPjSfSA9CDrBCz5uPt+ZtCdBWgjBjWJHJDGSo0LgJRG7V26nyxn1ZhwWnUH5cfLQ==
X-Received: by 2002:a05:6000:2893:b0:3d3:8711:d951 with SMTP id
 ffacd0b85a97d-3d38711dd3emr7450317f8f.45.1756777645829; 
 Mon, 01 Sep 2025 18:47:25 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3274188757bsm9046430a91.1.2025.09.01.18.47.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 18:47:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 0/7] TPM2 PCR Capping
Date: Tue,  2 Sep 2025 09:47:15 +0800
Message-ID: <20250902014722.27665-1-glin@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=glin@suse.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rm9yIHVzZXJzIHdobyByZXF1aXJlIGEgc2VhbGVkIGtleSB0byBiZSB1bnNlYWxhYmxlIG9ubHkg
b25jZSBwZXIgYm9vdApwcm9jZXNzLCBhIHN0cmFpZ2h0Zm9yd2FyZCB0ZWNobmlxdWUgaW52b2x2
ZXMgImNhcHBpbmciIHRoZSBrZXkgYnkKZXh0ZW5kaW5nIHRoZSBhc3NvY2lhdGVkIFBDUnMuIFRo
aXMgcGF0Y2ggc2V0IGludHJvZHVjZXMgUENSIGNhcHBpbmcKc3VwcG9ydCBmb3IgdGhlIFRQTTIg
a2V5IHByb3RlY3RvciwgYWxsb3dpbmcgdXNlcnMgdG8gc2VsZWN0IHNwZWNpZmljClBDUnMgdG8g
ZXh0ZW5kIGltbWVkaWF0ZWx5IGFmdGVyIHRoZSBrZXkgaXMgdW5zZWFsZWQuCgp2MzoKICAtIEFt
ZW5kaW5nIHRoZSBjb25kaXRpb25hbCBjaGVjayBmb3IgdGhlIGV2ZW50IGJ1ZmZlciBpbiBlZmkv
dGNnMi5jCnYyOgogIC0gRml4aW5nIHR5cG9zCiAgLSBNb3ZpbmcgdGhlIGVycm9yIG1lc3NhZ2Ug
dG8gZ3J1Yl9pZWVlMTI3NV9pYm12dHBtXzJoYXNoX2V4dF9sb2coKQogIC0gUmVwbGFjaW5nICdT
RVBBUkFUT1InIHdpdGggJ0VWX1NFUEFSQVRPUicKICAtIEFtZW5kaW5nIHRoZSBjb25kaXRpb25h
bCBjaGVjayBmb3IgZ3J1Yl90cG0yX2J1ZmZlci5lcnJvcgogIC0gUmVtb3ZpbmcgdGhlIHVubmVj
ZXNzYXJ5ICdleHRlcm4nIGZyb20gZ3J1Yl90cG0yX3Bjcl9ldmVudCgpCgpHYXJ5IExpbiAoNyk6
CiAgdHNzMjogQWRkIFRQTTJfUENSX0V2ZW50IGNvbW1hbmQKICB0c3MyOiBJbnRyb2R1Y2UgZ3J1
Yl90Y2cyX2NhcF9wY3IoKQogIHRzczI6IEltcGxlbWVudCBncnViX3RjZzJfY2FwX3BjcigpIGZv
ciBFRkkKICB0c3MyOiBJbXBsZW1lbnQgZ3J1Yl90Y2cyX2NhcF9wY3IoKSBmb3IgaWVlZTEyNzUK
ICB0c3MyOiBJbXBsZW1lbnQgZ3J1Yl90Y2cyX2NhcF9wY3IoKSBmb3IgRU1VCiAgdHBtMl9rZXlf
cHJvdGVjdG9yOiBTdXBwb3J0IFBDUiBjYXBwaW5nCiAgdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9y
X3Rlc3Q6IEFkZCBhIHRlc3QgZm9yIFBDUiBDYXBwaW5nCgogZG9jcy9ncnViLnRleGkgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIHwgMjAgKysrKystCiBncnViLWNvcmUvY29tbWFuZHMv
aWVlZTEyNzUvaWJtdnRwbS5jICAgICAgICAgfCA1OSArKy0tLS0tLS0tLS0tLS0tLQogLi4uL2Nv
bW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYyAgICAgIHwgNTYgKysrKysrKysrKysr
KysrLQogZ3J1Yi1jb3JlL2xpYi9lZmkvdGNnMi5jICAgICAgICAgICAgICAgICAgICAgIHwgNDAg
KysrKysrKysrKysrCiBncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYyAgICAgICAgICAgICAg
ICAgfCA2NSArKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUvbGliL3RzczIvdGNnMi5oICAg
ICAgICAgICAgICAgICAgICAgfCAgNSArKwogZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMg
ICAgICAgICAgICAgICAgIHwgMjAgKysrKysrCiBncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQu
YyAgICAgICAgICAgICAgICAgfCA1MSArKysrKysrKysrKysrKysKIGdydWItY29yZS9saWIvdHNz
Mi90cG0yX2NtZC5oICAgICAgICAgICAgICAgICB8ICA3ICsrCiBncnViLWNvcmUvbGliL3RzczIv
dHNzMl9tdS5jICAgICAgICAgICAgICAgICAgfCAxOCArKysrKwogZ3J1Yi1jb3JlL2xpYi90c3My
L3RzczJfbXUuaCAgICAgICAgICAgICAgICAgIHwgIDQgKysKIGdydWItY29yZS9saWIvdHNzMi90
c3MyX3N0cnVjdHMuaCAgICAgICAgICAgICB8ICA3ICsrCiBncnViLWNvcmUvbGliL3RzczIvdHNz
Ml90eXBlcy5oICAgICAgICAgICAgICAgfCAgMSArCiBncnViLWNvcmUvbm9ybWFsL21haW4uYyAg
ICAgICAgICAgICAgICAgICAgICAgfCAgMiArLQogaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5o
ICAgICAgICAgICAgICAgICAgIHwgIDUgKysKIHRlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0
LmluICAgICAgICAgICAgICB8IDY1ICsrKysrKysrKysrKysrKysrKysKIDE2IGZpbGVzIGNoYW5n
ZWQsIDM2NyBpbnNlcnRpb25zKCspLCA1OCBkZWxldGlvbnMoLSkKClJhbmdlLWRpZmYgYWdhaW5z
dCB2MjoKMTogIGU1ZDMwNWI4MyAhIDE6ICA3YWY5ODNhNDkgdHNzMjogQWRkIFRQTTJfUENSX0V2
ZW50IGNvbW1hbmQKICAgIEBAIENvbW1pdCBtZXNzYWdlCiAgICAgICAgIG9ubHkgYXZhaWxhYmxl
IG1ldGhvZCB0byBleHRlbmQgUENScy4KICAgICAKICAgICAgICAgU2lnbmVkLW9mZi1ieTogR2Fy
eSBMaW4gPGdsaW5Ac3VzZS5jb20+CiAgICArICAgIFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CiAgICAgCiAgICAgICMjIGdydWItY29yZS9s
aWIvdHNzMi90cG0yX2NtZC5jICMjCiAgICAgQEAgZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21k
LmM6IGdydWJfdHBtMl9mbHVzaGNvbnRleHQgKGNvbnN0IFRQTUlfREhfQ09OVEVYVF90IGhhbmRs
ZSkKMjogIDViMzBmNjA4NiAhIDI6ICA0OTk4OWNjMjkgdHNzMjogSW50cm9kdWNlIGdydWJfdGNn
Ml9jYXBfcGNyKCkKICAgIEBAIENvbW1pdCBtZXNzYWdlCiAgICAgCiAgICAgICAgIFNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgogICAgICAgICBSZXZpZXdlZC1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgogICAgKyAgICBSZXZpZXdlZC1ieTog
U3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgogICAgIAogICAgICAj
IyBncnViLWNvcmUvbGliL3RzczIvdGNnMi5oICMjCiAgICAgQEAKMzogIDE4ZDU2MTZlNSAhIDM6
ICAyZTEzYTczZWUgdHNzMjogSW1wbGVtZW50IGdydWJfdGNnMl9jYXBfcGNyKCkgZm9yIEVGSQog
ICAgQEAgQ29tbWl0IG1lc3NhZ2UKICAgICAKICAgICAgICAgU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+CiAgICAgICAgIFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxz
dGVmYW5iQGxpbnV4LmlibS5jb20+CiAgICArICAgIFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CiAgICAgCiAgICAgICMjIGdydWItY29yZS9s
aWIvZWZpL3RjZzIuYyAjIwogICAgIEBACiAgICBAQCBncnViLWNvcmUvbGliL2VmaS90Y2cyLmM6
IGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZCAoZ3J1Yl9zaXplX3QgaW5wdXRfc2l6ZSwKICAgICAr
ICAgIHJldHVybiBlcnI7CiAgICAgKwogICAgICsgIGV2ZW50ID0gZ3J1Yl96YWxsb2MgKHNpemVv
ZiAoRUZJX1RDRzJfRVZFTlQpICsgc2l6ZW9mIChzZXBhcmF0b3IpKTsKICAgIC0rICBpZiAoIWV2
ZW50KQogICAgKysgIGlmIChldmVudCA9PSBOVUxMKQogICAgICsgICAgcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksCiAgICAgKwkJICAgICAgIE5fKCJjYW5ub3QgYWxs
b2NhdGUgVFBNIGV2ZW50IGJ1ZmZlciIpKTsKICAgICArCjQ6ICA5MGZhNjcyMWUgPSA0OiAgNzRj
MjFjYjM3IHRzczI6IEltcGxlbWVudCBncnViX3RjZzJfY2FwX3BjcigpIGZvciBpZWVlMTI3NQo1
OiAgZWNjZTQ2Y2VhICEgNTogIGI4ZDNhMzMxMSB0c3MyOiBJbXBsZW1lbnQgZ3J1Yl90Y2cyX2Nh
cF9wY3IoKSBmb3IgRU1VCiAgICBAQCBDb21taXQgbWVzc2FnZQogICAgIAogICAgICAgICBTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KICAgICAgICAgUmV2aWV3ZWQtYnk6
IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KICAgICsgICAgUmV2aWV3ZWQt
Ynk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KICAgICAKICAg
ICAgIyMgZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMgIyMKICAgICBAQAo2OiAgNTFiYzkx
OGE2ID0gNjogIDU2N2M4MDY3YyB0cG0yX2tleV9wcm90ZWN0b3I6IFN1cHBvcnQgUENSIGNhcHBp
bmcKNzogIDdkMTAxMTg5YiA9IDc6ICBkMDlhYjhhMWUgdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9y
X3Rlc3Q6IEFkZCBhIHRlc3QgZm9yIFBDUiBDYXBwaW5nCi0tIAoyLjUxLjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
