Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18B7EC35FFA
	for <grub-devel@archiver.kernel.org>; Wed, 19 Mar 2025 12:54:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tussv-0001fy-AR; Wed, 19 Mar 2025 08:51:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1tuss3-0001Ee-Oy
 for grub-devel@gnu.org; Wed, 19 Mar 2025 08:50:08 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1tusrz-0006Op-4p
 for grub-devel@gnu.org; Wed, 19 Mar 2025 08:50:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1742388601;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=3CVEckIU6tGVj+QSVn6QFnc0nVEQlLq3vxyC4LyY5EU=;
 b=JvzN0el85z1oKQbeFemPGBHefK/tfSlSobNaUWYu2hoLLffaNqocECAmRQPx6vOAoqAG9/
 Fkuvg2Wow/UnZyz+jAbVWTbhiC60ADoMy9gu039GuGMHJGUHTwJVudRbs7qVpcoY5GSQ86
 4/QZRpJIt8yXkM18+tESKu4uArwPOhA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-605-aWfqSECcNT6254zI26lrHw-1; Wed, 19 Mar 2025 08:48:19 -0400
X-MC-Unique: aWfqSECcNT6254zI26lrHw-1
X-Mimecast-MFC-AGG-ID: aWfqSECcNT6254zI26lrHw_1742388498
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-43943bd1409so29325185e9.3
 for <grub-devel@gnu.org>; Wed, 19 Mar 2025 05:48:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742388498; x=1742993298;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=3CVEckIU6tGVj+QSVn6QFnc0nVEQlLq3vxyC4LyY5EU=;
 b=VG5uhdoY944r1mYvsQY89phkeek+Qu7fIRVTPzSKbMK3ABFArJNqZAV1XJOIDRCDjL
 bIIoMiePqQBMQvCxN8rSMyHKmi9MY77nKrTQmCpSiy3g6CHsTbBm8n6QXqt4P0PN3wnc
 0J40c8aA56fiVaOZnXxQYM3DcRwVGIW6MMo/51JLA06EV4AZFNHLZB87rNnlta18/uHX
 TznQhWT86E/pyZ7C+3NTc6f2wORxUL+c2DQ/EnOFT05A8cCuafXK5gsU7LqkSMhygzX5
 +9XsNJMYkWad/nyhyac9y1VZT7WtvShJFXajiD+gtSJnHQxmObUmKdKj5ZCedLl9zrkq
 ZAMw==
X-Gm-Message-State: AOJu0Yz3CmpH4vdinUwKz+dmTcbgJxuL1Q1WN0t1Qw4K4UOC2ADMuOsK
 pEECNFar8HLkB/FU6hNq9ZcTTk1/saZZdzehPBHpr+zySRq6QnRbvbbqhxPXLfL0uMKkfXN73kG
 ibmXQvxZi4Oqws77rnI8JfJ/ZLW3zVFkfxWGTuhv7Eor5PcP7ap4NWdx1hUMZQE3PBSlQyg117e
 iyX8V+rIuGvGVCTRpfzAmiSn4shLZICxa9igY=
X-Gm-Gg: ASbGncu9/CPs0FOWsrikI5XHtSDyzlwo7FVC3DdX5SS/KQSngi3HIgKT+f1Zr6beI5d
 8lH58QQl4Yvt3y8laWsWHzvE/K8yNEbUTgu4UtB/fYueunoNsB3AiloYe4JagbTFYFnCjw68aWg
 IB9VieBGyBX/seBoJdTcRzf02gTC/jmfBiFJTSzW0yGg5UFNdxrzu0ee7PVfWDQYALOhtFL664+
 YM8NVamnksP0WGYsK5sdtUc8bWxgYRBuY4SQkz2+CSktAi/73E8nx3Gl0oo0aYf67z7buDQPEP/
 NpoblSXI9A==
X-Received: by 2002:a05:600c:4ed3:b0:43d:b32:40aa with SMTP id
 5b1f17b1804b1-43d437816f8mr23355035e9.3.1742388497812; 
 Wed, 19 Mar 2025 05:48:17 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEoD0/BnvzA+BYWVPjOvvwIsgxErJ7DYiKs4KaNbZQx69Lklau3LDB40EVN7tmhuQxTgseM3g==
X-Received: by 2002:a05:600c:4ed3:b0:43d:b32:40aa with SMTP id
 5b1f17b1804b1-43d437816f8mr23354685e9.3.1742388497339; 
 Wed, 19 Mar 2025 05:48:17 -0700 (PDT)
Received: from p1.libvirt ([87.89.125.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43d43f476a7sm18039885e9.9.2025.03.19.05.48.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Mar 2025 05:48:17 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v6 1/2] lsefi: fixed memory leaks
Date: Wed, 19 Mar 2025 13:47:56 +0100
Message-ID: <20250319124757.1805528-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XXbqO1oAMXpkpeXHE19F0ESoCXgzXminh5NOuEOBLXI_1742388498
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.337,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
IGdydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyB8IDQgKysrKwogMSBmaWxlIGNoYW5nZWQs
IDQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNl
ZmkuYyBiL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYwppbmRleCA3YjgzMTZkNDEuLmJk
YTI1YTNhOSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCisrKyBi
L2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYwpAQCAtMTI3LDggKzEyNywxMiBAQCBncnVi
X2NtZF9sc2VmaSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwK
IAkgICAgZ3J1Yl9wcmludGYgKCIgICVwR1xuIiwgcHJvdG9jb2xzW2pdKTsKIAl9CiAKKyAgICAg
IGlmIChwcm90b2NvbHMpCisJZ3J1Yl9lZmlfZnJlZV9wb29sIChwcm90b2NvbHMpOwogICAgIH0K
IAorICBncnViX2ZyZWUgKGhhbmRsZXMpOworCiAgIHJldHVybiAwOwogfQogCi0tIAoyLjQ4LjEK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
