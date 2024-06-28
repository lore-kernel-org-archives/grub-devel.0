Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89016C2BD09
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 11:14:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN9Y9-0004pg-VA; Fri, 28 Jun 2024 07:13:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1sN9Y6-0004pN-9L
 for grub-devel@gnu.org; Fri, 28 Jun 2024 07:13:51 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1sN9Y4-0004bM-9W
 for grub-devel@gnu.org; Fri, 28 Jun 2024 07:13:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1719573224;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=hB1j7/xprd/0xumPMeCpQYHTIDaGnURdrrzw/fSltLM=;
 b=VYi8NJ6ho79Y6fa9g2tYCYt4UB2TqyxCGQdy1RnKDtT+cgk1uQ8e7fE8AxfmC3MTHdy0r/
 dB+9N8PnIYdRihWVCcFB1xX8RJ8LZKl2nerE0hbFuXqTrdRhGEcS0HcgvjruyyY3C+5WDk
 7433e2L6TbGQOIJBl3E1npnMw/7lNIM=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-440-vwkgz2zPO_y9wtjs7iY4Qg-1; Fri, 28 Jun 2024 07:13:43 -0400
X-MC-Unique: vwkgz2zPO_y9wtjs7iY4Qg-1
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-2ec613ce7ffso5014691fa.0
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 04:13:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719573221; x=1720178021;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hB1j7/xprd/0xumPMeCpQYHTIDaGnURdrrzw/fSltLM=;
 b=SVzPgvNlfnnhutkc73fgmeCTSmPCOpyhcUFV6sJFoNqK0S5Yqa2CO7v/XAeMX/qhh2
 C/L/1tyGVT+/GF+jvoy1YLkzfuQHPzGpe6L0j/BlP2KLpqb5+KO1j0gwRHN2nsNOUt9r
 ImHfP19ZUiTyMhGTXgcC0bpSmLkLJw0fT4mX4w16M2UyGDLmCeVO4vvf1eEwA9OVNDck
 z6h/jGJTtDAr4G46rnqRhgwzf9sgXlPhX2N4YN/YtDfsvr/dXBR86ErKeaMC4Rq4MHAd
 N4xmkfGZiVET9Bwtx3xlJoVU+ifOZdjHX282K8f9I1BASzrxp8Cq3VvFJSIu0KWtuQU9
 tKyQ==
X-Gm-Message-State: AOJu0YxHPTzgOEhGHOJgd+NNUAIUFJcaLNZuIpCHzTAiK6iB58o0SC9b
 0FhW7w62X7RU8NFpFIcRG9s1/AY+PdL+FzU2K+dKtA67vhUBfh2OH+gCrg8qsbXMqMaj9UkqKcx
 i3FggPc+wOgHS0ZEKn55fI8mujWXIhN1DBIZZ7d8IxBN72GrE9euHnAUqBpRDDuMz4UXl8852Di
 3EFPSs69+0ETqhbYbGoB8yxijTKQfbshoN
X-Received: by 2002:a2e:9ed6:0:b0:2ec:5488:e2 with SMTP id
 38308e7fff4ca-2ec594ccaa4mr95362351fa.42.1719573221514; 
 Fri, 28 Jun 2024 04:13:41 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFhFw8Kpfj/XZNbyv7YqDAlSyDKPYz71+3esKYLNBl5HGC16ISmhTDF4g2413DRIRviWPm4Hw==
X-Received: by 2002:a2e:9ed6:0:b0:2ec:5488:e2 with SMTP id
 38308e7fff4ca-2ec594ccaa4mr95362211fa.42.1719573220971; 
 Fri, 28 Jun 2024 04:13:40 -0700 (PDT)
Received: from p1.libvirt (ip-62-129-184-28.evc.net. [62.129.184.28])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4256af3cf9bsm31381515e9.8.2024.06.28.04.13.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 04:13:40 -0700 (PDT)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Subject: [PATCH v5 1/2] lsefi: fixed memory leaks
Date: Fri, 28 Jun 2024 13:13:33 +0200
Message-ID: <20240628111334.485205-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.206,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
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
IAorICBncnViX2ZyZWUgKGhhbmRsZXMpOworCiAgIHJldHVybiAwOwogfQogCi0tIAoyLjQ1LjIK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
