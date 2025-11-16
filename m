Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A061CEBF61
	for <grub-devel@archiver.kernel.org>; Sun, 16 Nov 2025 21:32:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKkLW-0003s7-4P; Sun, 16 Nov 2025 16:31:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vKi15-0007Zq-NH
 for grub-devel@gnu.org; Sun, 16 Nov 2025 14:02:27 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vKi14-0000RS-4R
 for grub-devel@gnu.org; Sun, 16 Nov 2025 14:02:27 -0500
Received: by mail-qt1-x835.google.com with SMTP id
 d75a77b69052e-4ee2293e6a2so1366201cf.0
 for <grub-devel@gnu.org>; Sun, 16 Nov 2025 11:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763319744; x=1763924544; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=STFNpdErtOhq/zZIOiI+JBdlcxhC3YfyAyCdEEqxs8w=;
 b=bzFkgkTNrmdk11wLf4+rKCfVfhBQLZh2dno8fpxSgGyv4gd0YevF3Ny1g6lum3OZjj
 bWp+usxPAjIemuDA6gaJhHQHnEcAVkcFd51z7WZjunCcFzLrbTabpcusvE3Sax0Cgk6z
 rT11fMD9qUS/GNq0vvDLXgJERflF8unDARw43K7schI9pg90oJtvpk1yOb5Tz9MFXE6N
 f7PwI0or6oNF8usVM/O0gFABf6yfhG4G60dN3brhEWwjh7GxJIH1ejKW8n8y1N+VQ6MY
 ivsBqzBBdAtlPaipj6z7atWtYcjH+gT1bjPeKlXiXChnao+NOSyimnoVY1Rv4EsbVJAq
 cyuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763319744; x=1763924544;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=STFNpdErtOhq/zZIOiI+JBdlcxhC3YfyAyCdEEqxs8w=;
 b=Z5l35l7ONBzQHUNfXv+Y1KZe6vwVyABDrATCEWulPsBKZXzmtKKjKYjn2i5euu1oOg
 Tj2FNR6mna049CSAL54H+EBuNwuIezinEhRxd7nHfq2Ua9fmFfRi7cgVVWkzsfqKtkH8
 Lv6hMnGM+sCK6B4j6OxJn1Ms10lY3WPva9q4ypCpBaH6MJ0tDOSU7Jqg86sMAVWxDirO
 rY1qWfFKH7gFndrPyfZ2bt5qs1qDEKH9pZGZoFnKWwd6NmdAdR5HxLqxIPj2pcc1gYVi
 NNDXX6m9PTJNsZ+0DEYv2P/CHLLFqZ/86LzlpGm7ix+omj6KZCjt4W45FpsbYz4Ae/Bc
 f5hQ==
X-Gm-Message-State: AOJu0YxmgqyUmB7RZZd2qOdGSqNsJDi2veVNj1gFCglgXzVAm6m6+668
 d0Ci83GPycnJLlCN7YvqK9DA+mHPWJxZU0ltCiz7mZU84ftXhkERGjXB4xvofQ==
X-Gm-Gg: ASbGncts4DsQf/ocLl6CsEPYJfiOIGlhJt6n+ssiYSpRpMNQhcokwj6ba+7xi7dywR4
 LNFYVobdFdw2Suu/5ByvBPK6C63nT1fOwdhsjdEjee6kmolekXu8PIDHNHU1e9lmtmmHlZ8nQgp
 dYAXSiQ0TZGPe+UjfRm9wAtTHrGsSWf+30kWHlmi8IQHQLP4uyibic2s+CnhAF0AH35dVvvWa33
 FoUHcS/dNsAkUXXhpzgKWSwVmTijpja0sFK05ec9ro7MQ7HLJtkeiZgre045zWEVyJnRSZEBwRI
 L6ZOBCIz4Y3n5oC+xItUgWRDw/Juo+QzTBmpZluKE+S2EhCV4/WmumO6I7fAH5nsE9/q0d36m9T
 tArfJkRRdAiS+CsdsyZAeTcl/1BSF7YWuUn1JYuVMBPAJ3MvfCyZuF5DSf7svvulm3eQrAVNjmQ
 t638rTPwicN7TM
X-Google-Smtp-Source: AGHT+IHzw8/izU1n83UlqkKfBEnEK0VKqCzY+r0vVWJbBA9wc5PTLfulXZOWbKNRVPoEv1bWA7Attg==
X-Received: by 2002:a05:622a:1988:b0:4ee:146f:24f9 with SMTP id
 d75a77b69052e-4ee146f2779mr52250741cf.58.1763319743968; 
 Sun, 16 Nov 2025 11:02:23 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-4ee14e050a5sm24177641cf.25.2025.11.16.11.02.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 16 Nov 2025 11:02:23 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH] Check linker for --image-base support
Date: Sun, 16 Nov 2025 14:02:04 -0500
Message-ID: <7de3d067a244eccc2844b7ebe6fc22a50b4ec2c8.1763319692.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.51.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 16 Nov 2025 16:31:41 -0500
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

SW4gc2V2ZXJhbCBzY2VuYXJpb3MsIGNvbmZpZ3VyZSB0ZXN0cyBhc3N1bWUgaXQncyBzYWZlIHRv
IHVzZQonLVdsLC1UdGV4dCw8YWRkcmVzcz4nLCBidXQgc3RhcnRpbmcgd2l0aCBsZC5sbGQtMjEs
IGJsaW5kbHkgdXNpbmcgdGhhdApmbGFnIG1heSByZXN1bHQgaW4gY29uZmlndXJlLXRlc3QgZmFp
bHVyZXMgZHVlIHRvIGxkLmxsZCBmYWlsaW5nIHRvCmxpbmsuIFRoZSBmYWlsdXJlIGlzIGJlY2F1
c2UgbGQubGxkLTIxIG5vIGxvbmdlciBhbGxvd3MgdGhlIHNwZWNpZmllZAphZGRyZXNzIGlzIGxl
c3MgdGhhbiB0aGUgYmFzZSBhZGRyZXNzLgoKSG93ZXZlciwgbGQubGxkLTIxKyBhbmQgbGQuYmZk
LTIuNDQrIGJvdGggcHJvdmlkZSBzdXBwb3J0IGZvciB0aGUKLS1pbWFnZS1iYXNlIGZsYWcgbWFr
aW5nIGl0IHByZWZlcmFibGUgb3ZlciB0aGUgb2xkZXIgYC1UdGV4dGAgZmxhZy4KCkZpeGVzOiA2
NzY2MgpTaWduZWQtb2ZmLWJ5OiBOaWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29t
PgotLS0KIGFjaW5jbHVkZS5tNCB8ICA1ICsrKysrCiBjb25maWd1cmUuYWMgfCAxNCArKysrKysr
KysrKystLQogMiBmaWxlcyBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2FjaW5jbHVkZS5tNCBiL2FjaW5jbHVkZS5tNAppbmRleCBmYTc4NDBm
MDkuLjcwYzE5MTJmOCAxMDA2NDQKLS0tIGEvYWNpbmNsdWRlLm00CisrKyBiL2FjaW5jbHVkZS5t
NApAQCAtNzksNiArNzksMTEgQEAgQUNfREVGVU4oW2dydWJfUFJPR19PQkpDT1BZX0FCU09MVVRF
XSwKIFtBQ19NU0dfQ0hFQ0tJTkcoW3doZXRoZXIgJHtUQVJHRVRfT0JKQ09QWX0gd29ya3MgZm9y
IGFic29sdXRlIGFkZHJlc3Nlc10pCiBBQ19DQUNIRV9WQUwoZ3J1Yl9jdl9wcm9nX29iamNvcHlf
YWJzb2x1dGUsCiBbY2F0ID4gY29uZnRlc3QuYyA8PFxFT0YKK2FzbSAoCisgICAgIi5nbG9ibCBz
dGFydCwgX3N0YXJ0LCBfX3N0YXJ0XG4iCisgICAgIi5pZmRlZiBjbWFpbjsgLnNldCBzdGFydCA9
IF9zdGFydCA9IF9fc3RhcnQgPSBjbWFpblxuLmVuZGlmXG4iCisgICAgIi5pZmRlZiBfY21haW47
IC5zZXQgc3RhcnQgPSBfc3RhcnQgPSBfX3N0YXJ0ID0gX2NtYWluXG4uZW5kaWZcbiIKKyk7CiB2
b2lkIGNtYWluICh2b2lkKTsKIHZvaWQKIGNtYWluICh2b2lkKQpkaWZmIC0tZ2l0IGEvY29uZmln
dXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IDE3OTM3YmFmNC4uYzllMmM1YjhjIDEwMDY0NAot
LS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDYxLDcgKzE0NjEsNiBA
QCBlbGlmIHRlc3QgeCRncnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtbWkzODZwZSB8
fCB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfYwogICBUQVJHRVRfSU1HX0xEU0NSSVBUPSckKHRvcF9z
cmNkaXIpJyIvY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MiCiAgIFRBUkdFVF9JTUdfTERGTEFH
Uz0iLVdsLC1UJHtUQVJHRVRfSU1HX0xEU0NSSVBUfSIKICAgVEFSR0VUX0lNR19MREZMQUdTX0FD
PSItV2wsLVQke3NyY2Rpcn0vY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MiCi0gIFRBUkdFVF9J
TUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4dCIKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBlbHNlCiAg
IFRBUkdFVF9BUFBMRV9MSU5LRVI9MApAQCAtMTQ2OSw3ICsxNDY4LDYgQEAgZWxzZQogICBUQVJH
RVRfSU1HX0xEU0NSSVBUPQogICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1XbCwtTicKICAgVEFSR0VU
X0lNR19MREZMQUdTX0FDPSctV2wsLU4nCi0gIFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1U
dGV4dCIKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBmaQogCkBAIC0xNzk1LDYgKzE3OTMsMTggQEAg
TElCUz0iIgogZ3J1Yl9BU01fVVNDT1JFCiBncnViX1BST0dfVEFSR0VUX0NDCiBpZiB0ZXN0ICJ4
JFRBUkdFVF9BUFBMRV9MSU5LRVIiICE9IHgxIDsgdGhlbgorQVhfQ0hFQ0tfTElOS19GTEFHKFst
V2wsLS1pbWFnZS1iYXNlLDB4NDAwMDAwXSwKKyAgICBbVEFSR0VUX0lNR19CQVNFX0xET1BUPSIt
V2wsLS1pbWFnZS1iYXNlIl0sCisgICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4
dCJdLAorICAgIFtdLAorICAgIFtbCithc20gKCIuZ2xvYmwgc3RhcnQ7IHN0YXJ0OiIpOworYXNt
ICgiLmdsb2JsIF9zdGFydDsgX3N0YXJ0OiIpOworYXNtICgiLmdsb2JsIF9fc3RhcnQ7IF9fc3Rh
cnQ6Iik7Cit2b2lkIF9fbWFpbiAodm9pZCk7Cit2b2lkIF9fbWFpbiAodm9pZCkge30KK2ludCBt
YWluICh2b2lkKTsKK11dKQogZ3J1Yl9QUk9HX09CSkNPUFlfQUJTT0xVVEUKIGZpCiBncnViX1BS
T0dfTERfQlVJTERfSURfTk9ORQotLSAKMi41MS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
