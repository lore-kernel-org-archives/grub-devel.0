Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13211C71135
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 07:04:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPyRA-0004QZ-4o; Fri, 13 Jun 2025 03:02:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPyR8-0004QP-RE
 for grub-devel@gnu.org; Fri, 13 Jun 2025 03:02:51 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPyR7-0000Wp-4G
 for grub-devel@gnu.org; Fri, 13 Jun 2025 03:02:50 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3a4f78ebec8so1214924f8f.0
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 00:02:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749798167; x=1750402967; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=trIBROYURXG1R3iAYgxi2f7eAI5NRZ0eqJ54yuQ3SQ4=;
 b=RGdR0FdsIXlYfBaWe3YBjqMgTqKJtEj7DdK4FZFG/F/Br49qrr6liVqh9jhY9PMg0h
 FcRZgIDoOfRAdQQL1bz9OhTEook8b2vE+TOD5r3JRlVVJfrvIpARUBhgxd6Tf6UM1OzI
 zNc9q5goH+0aRpoE25o0sKCo8N+3kMvtZt1Pf2qlh8sIk0HJ6aawyNwDlIzI9FSxY199
 nKHO31KuQGNjCwWPL+x8LalvFUiEbZmQWhUN19muwUavQ4161qlwX3TQlhenwZNbYsWH
 oFSIc1ere7NDImVmbSNMYBDO/rSIjx+N96s/lU6DJi8IOvchUYHYpR+qFHNXCBUfcFuy
 EKWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749798167; x=1750402967;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=trIBROYURXG1R3iAYgxi2f7eAI5NRZ0eqJ54yuQ3SQ4=;
 b=QZm/Xbg3bLRQoSp7Tf0BOwd66zIaCArvGgLFhC1PzdvcLETQs2raSeP4QoPawUdme/
 bRjgxO5uvMzpiINVTJkX8YLj/RlXiznBgjDsgIRVuUwjEBfEqrlBFdkJnU4ZFhJBdaVa
 JSAitBfKfvSSjJuPVjWgobLX2YelRXiXrIGM165I2J3Hmp1VkZHqpBIHFjK/qX+zIvJ6
 zNQK9oWvtTWs7axbB8XXeTvQ7qc/YEHPjAtEgOwSC/Z0dMWHEx3REzYV9QsnleSZuxvV
 Ghd2osCHFJwzf7eB3jkN8r3EISorUjiU2bs6qgO4ZF6d5ubJobOna1Edah1la/jFcECd
 +ubQ==
X-Gm-Message-State: AOJu0YyyxywABzB3zLz6P75xMFuS49vBd9QHbF/JIb7nzobIus8B9Hr9
 GOsdB8RtKPUWhYOUqNuu7horHvB+0QbBHhCIZD0gKYxXSE8YzEL2NFTzLCbVA6ke2IJ6E6wwHPW
 FYVWL
X-Gm-Gg: ASbGnctIiBBfBVOQKu9JwkmTI3Tze0bzPyKlH8nmE7Yg7X1POHeqX1uspr2Z4k1sSlA
 ot3ELcq4MbvrJIhzGDJ/Ek7YjzJAjiYhIqCXjLb8N75fj+1dkLvfK82BAreDTs0T2izoIzh4f+n
 sHR38s7v8iXjpFtsUvZXrmCrBcU3e1KkHn+a4XFbfxrwBqXwaYknhLwa+TRheeaZ8jCdZwj5Kb8
 CCzI3MzvQSFLR+JPgJH2CaxRPSd7pGxC8WNhQRJaye1IOJHwSuSYcRYl52YZeUT8wpqeB2AgtVx
 n94KPWUOi5HPDe2mX4XAlRR1+DLadKaaIZ+zlr+zmxb6rj2E554MDLqQ09ClJXxHaQu+vN5OlbB
 H3FI1PLeAVQr/FRiH
X-Google-Smtp-Source: AGHT+IE9+T+ByXnzX3ExnGIsdoB+OdpSZicDgsLp/LbTHNmqaLiTTrB+iNqRvcmsED4QDqa3ULgk9Q==
X-Received: by 2002:a05:6000:18a6:b0:3a4:e8bc:594 with SMTP id
 ffacd0b85a97d-3a56864c36dmr1332225f8f.8.1749798167226; 
 Fri, 13 Jun 2025 00:02:47 -0700 (PDT)
Received: from localhost (111-240-133-220.dynamic-ip.hinet.net.
 [111.240.133.220]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2365dea8de5sm7858395ad.149.2025.06.13.00.02.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Jun 2025 00:02:46 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 1/3] grub-protect: Fix the hash algorithm of PCR digest
Date: Fri, 13 Jun 2025 15:02:33 +0800
Message-ID: <20250613070235.25749-2-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250613070235.25749-1-glin@suse.com>
References: <20250613070235.25749-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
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

Rm9yICJ0cG0yX2tleV9wcm90ZWN0b3IiIGFuZCAiZ3J1Yi1wcm90ZWN0IiwgJ1NIQTI1NicgaXMg
Y2hvc2VuIGFzIHRoZQpoYXNoIGFsZ29yaXRobSBmb3IgdGhlIFRQTSBzZXNzaW9uLiBIb3dldmVy
LCBncnViLXByb3RlY3QgbWlzdGFrZW5seQp1c2VkIHRoZSBoYXNoIGFsZ29yaXRobSBvZiB0aGUg
UENSIGJhbmsgdG8gY2FsY3VsYXRlIFBDUiBkaWdlc3QuIElmIHRoZQp1c2VyIGNob3NlIGEgUENS
IGJhbmsgb3RoZXIgdGhhbiAnU0hBMjU2IiwgImdydWItcHJvdGVjdCIgY3JlYXRlZCBhCm5vbi1T
SEEyNTYgUENSIGRpZ2VzdCB0byBzZWFsIHRoZSBrZXkuIEJ1dCwgInRwbTJfa2V5X3Byb3RlY3Rv
ciIgZXhwZWN0cwphIFNIQTI1NiBQQ1IgZGlnZXN0IHRvIHRoZSBUUE0gdW5zZWFsaW5nIHNlc3Np
b24sIHNvIGl0IHdvdWxkIGZhaWwgZHVlCnRvIGRpZ2VzdCBtaXNtYXRjaC4KClRoaXMgY29tbWl0
IGZpeGVzIHRoZSBoYXNoIGFsZ29yaXRobSBvZiBQQ1IgZGlnZXN0IGluIGdydWItcHJvdGVjdCB0
bwphdm9pZCB0aGUgcG90ZW50aWFsIHVuc2VhbGluZyBmYWlsdXJlLgoKUmVmOiBodHRwczovL2dp
dGh1Yi5jb20vbGNwL2dydWIyL2lzc3Vlcy80CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJt
LmNvbT4KUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJt
LmNvbT4KLS0tCiB1dGlsL2dydWItcHJvdGVjdC5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLXByb3Rl
Y3QuYyBiL3V0aWwvZ3J1Yi1wcm90ZWN0LmMKaW5kZXggNDBkNGEzZmM1Li5kNTNjMjU3MmQgMTAw
NjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1wcm90ZWN0LmMKKysrIGIvdXRpbC9ncnViLXByb3RlY3QuYwpA
QCAtNDgzLDcgKzQ4Myw3IEBAIHByb3RlY3RfdHBtMl9nZXRfcG9saWN5X2RpZ2VzdCAocHJvdGVj
dF9hcmdzX3QgKmFyZ3MsIFRQTTJCX0RJR0VTVF90ICpkaWdlc3QpCiAgICAgfQogICBwY3JfY29u
Y2F0LnNpemUgPSBwY3JfY29uY2F0X2xlbjsKIAotICByYyA9IGdydWJfdHBtMl9oYXNoIChOVUxM
LCAmcGNyX2NvbmNhdCwgYXJncy0+dHBtMl9iYW5rLCBUUE1fUkhfTlVMTCwgJnBjcl9kaWdlc3Qs
IE5VTEwsIE5VTEwpOworICByYyA9IGdydWJfdHBtMl9oYXNoIChOVUxMLCAmcGNyX2NvbmNhdCwg
VFBNX0FMR19TSEEyNTYsIFRQTV9SSF9OVUxMLCAmcGNyX2RpZ2VzdCwgTlVMTCwgTlVMTCk7CiAg
IGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKICAgICB7CiAgICAgICBmcHJpbnRmIChzdGRlcnIs
ICJGYWlsZWQgdG8gZ2VuZXJhdGUgUENSIGRpZ2VzdCAoVFBNMl9IYXNoOiAweCV4KVxuIiwgcmMp
OwotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
