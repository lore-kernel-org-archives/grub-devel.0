Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA80EC5B543
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 09:53:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOvf7-0002e7-9o; Tue, 10 Jun 2025 05:52:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1uOvf1-0002dn-Vl
 for grub-devel@gnu.org; Tue, 10 Jun 2025 05:52:52 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1uOvez-0002uL-TW
 for grub-devel@gnu.org; Tue, 10 Jun 2025 05:52:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1749549166;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=O9MDHyv/Gjvlb/w3xRKel+T26vRvApN8CDgcUBdrfqo=;
 b=I8TXIoMMdyBNiIpUHcSWTFJYf/uFwWYZQbzCteRYM+zcZJMmxPm/bHr0RsJiCfHwZuq/qn
 y3vtLq/FE4F2jwe6SorGBZd9jif527cSUIOVC2GRl3E7PqeGt/u2ZTlLJjFDbGvfcI0S0K
 AGl8JEI8mwei6Z9rXonMaU+UQj4CH7M=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-472-lf61gHF4NSWTdnrik96rSg-1; Tue, 10 Jun 2025 05:52:45 -0400
X-MC-Unique: lf61gHF4NSWTdnrik96rSg-1
X-Mimecast-MFC-AGG-ID: lf61gHF4NSWTdnrik96rSg_1749549164
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-453145854a6so10514935e9.0
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 02:52:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749549163; x=1750153963;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=O9MDHyv/Gjvlb/w3xRKel+T26vRvApN8CDgcUBdrfqo=;
 b=LQ/9WOPTJvxlOlrtQTitxmX2DLODFMcYY11ZwO+tCyZZfvLNuk2iLTDLtF8srVvy2R
 WqdEp4ShDcm909x/DqcBSlOUSkho0RMpFT2nVxXTh1gtlWBktKxd42Jb01kePt2MDwfV
 K0ogtpX2gJ2K+o3cNcFRh3T8Z06L94WUwaOjF4wYEHybpmbhPe5UL+5hssHTD80ODLVf
 pykJvVvScRhontP/XPilM3b6e47AyuHFOtOdv/jU5o7r6cY/bgGxnJBSmaCGdMxJpA+G
 conBzMCsUHtEnY2bBYa4m9cccux5B7bJLFTI9Tmrkrb095V1FLqF9MSOcNpfROI4tHJl
 weww==
X-Gm-Message-State: AOJu0YzeOwWyeG+oKIhJuvcnrD/MxK8UNy1gHJg4J13GGK+luRX5kxCs
 jmO1mkPj+Q4N3SPnknwjQzhge2dPa/TcgXejzIyBmmQqDM0TB/DrtorEV+sZWBYWBN/gEQRUTkh
 jdP9gYQF/nEthfmbI3oDgf0GP77y/OYsYy5XV4J9pNkWuukyyvv1jMFL0wa8+mt74cs+Qt4wxb9
 1zZbzj7Ll5KVw+IH24fPzasdu2XJu+Mxx1TOoMySA=
X-Gm-Gg: ASbGncstnsn3jz9Y3cI15eDXQcPue9JYOUe2i4ACCF2S5oXbmXzdTTmiqZJnNqEeQAT
 WUMKceDXMj2XWxQcYEMBh1xuq0QTkDYZavyJbbQFrWkGRSaRYH4hqM8LDuAiAWCF3wWGq00uycU
 6JyZyPohLQA6VqqI+W//Qr4JMD0XVUfyHt4OnHahaeoqu0P35cJlckv2544+1NBYYglTxVOfJmC
 T/WjEPR6yBPHgHzy6poS38mR4CtcTmUbdPqokTDLAY9NwS/s9U7litfBoVz6CDshir+zYP/qhA9
 9eSFvGvCd29iY3PR
X-Received: by 2002:a05:6000:401f:b0:3a4:d722:5278 with SMTP id
 ffacd0b85a97d-3a5522c97a5mr1661910f8f.39.1749549163490; 
 Tue, 10 Jun 2025 02:52:43 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFfoQTpEPj/9opOZWCs0O1hM8aleq8fv7RUWKroB+QAt8HLxMVGb0WiC9PF39sKGQIeL1xlww==
X-Received: by 2002:a05:6000:401f:b0:3a4:d722:5278 with SMTP id
 ffacd0b85a97d-3a5522c97a5mr1661878f8f.39.1749549162954; 
 Tue, 10 Jun 2025 02:52:42 -0700 (PDT)
Received: from p1.libvirt ([87.89.125.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a5324638e9sm11660283f8f.89.2025.06.10.02.52.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jun 2025 02:52:42 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v1] lsefi: fixed memory leaks
Date: Tue, 10 Jun 2025 11:52:39 +0200
Message-ID: <20250610095239.93779-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eug8p1EIWQePENqaJG5cLrL70CLUit7lJxpusIHsUD8_1749549164
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: =?utf-8?q?Renaud_M=C3=A9trich_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmVuYXVkIE3DqXRyaWNoIDxybWV0cmljaEByZWRoYXQuY29tPgotLS0K
IGdydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyB8IDYgKysrKystCiAxIGZpbGUgY2hhbmdl
ZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCmlu
ZGV4IDdiODMxNmQ0MS4uYTcwZjI0M2QwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMv
ZWZpL2xzZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCkBAIC0xLDYg
KzEsNiBAQAogLyoKICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCi0gKiAg
Q29weXJpZ2h0IChDKSAyMDEyICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqICBD
b3B5cmlnaHQgKEMpIDIwMjUgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgogICoKICAq
ICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpAQCAtMTI3LDggKzEyNywxMiBAQCBncnViX2NtZF9sc2Vm
aSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAkgICAgZ3J1
Yl9wcmludGYgKCIgICVwR1xuIiwgcHJvdG9jb2xzW2pdKTsKIAl9CiAKKyAgICAgIGlmIChwcm90
b2NvbHMpCisJZ3J1Yl9lZmlfZnJlZV9wb29sIChwcm90b2NvbHMpOwogICAgIH0KIAorICBncnVi
X2ZyZWUgKGhhbmRsZXMpOworCiAgIHJldHVybiAwOwogfQogCi0tIAoyLjQ5LjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
