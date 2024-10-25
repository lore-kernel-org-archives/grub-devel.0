Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E2ECD10399
	for <grub-devel@archiver.kernel.org>; Fri, 25 Oct 2024 01:39:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t49Hr-0004hH-KI; Thu, 24 Oct 2024 21:38:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Hi-0004aF-TX
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:40 -0400
Received: from mail-io1-xd2f.google.com ([2607:f8b0:4864:20::d2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Hh-00010n-AA
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:38 -0400
Received: by mail-io1-xd2f.google.com with SMTP id
 ca18e2360f4ac-83aba237c03so58329339f.3
 for <grub-devel@gnu.org>; Thu, 24 Oct 2024 18:38:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729820316; x=1730425116; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=OSBC1WYqu18YmbprAKP5IzlKu3ZjzCnI8n0oXP/jteE=;
 b=SW0KCrjRipIURz8+ScsIILqKgUIPM2CQnKraWi9YdUlegdVVBWHgBGv+9wNAx93ctJ
 aCpn9zGNKAasmCCPocjM3gxcMr7pYANTPhsfE6NnoLyNhV6iQOuFRiROVBpJHq6SouHB
 Z9pqrOsejBeolmDN6Ta7Vank+zfNSY+n63plXsa9HBsDI2vEJMUZeVU40T36rIGXxuGu
 ZALDVCD1x+S9ufShoj3/8GKfJEMf8N3/jkqrw9KHpPghFo0FPC6n5+wKsB03sIgVzfr/
 94WEw3Ja5b+5cijdVuTztYud7PJLDk2KVuz+O04CExMYU5GA5QupYOsWm4IgKc2z7caJ
 SIag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729820316; x=1730425116;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=OSBC1WYqu18YmbprAKP5IzlKu3ZjzCnI8n0oXP/jteE=;
 b=AREcQNd/kFloVbZb/amwMh49Z29EHGggll5RpHRNmXxa5TmV96kcRpPAxqCckZVMyD
 MnWuLv0HOAcaMVc9tBVUetwekTrs3flhtROohYS3+nLYImskqUuT8LB4zhgCj3lCOIqs
 YMp09h3/4YRwyHCvcpV+EJp49ikvFOuZjj+5DNGDwUX4UKVp1cFJKLwBCS9YtKBeJ/Zz
 eBgPdldMNK1Ji4FWnq6OsJm0vtUgbXPXtqmHXDcuZlmeUFYyoJmB/gtcZX0Hpf+jPB1I
 hgQwmcY8rpddUsqEThR4UuS7C1x+v4vAUuNPWXK3qcdqfOUDPg8dwwG9KzZop6ehS4z1
 0jKA==
X-Gm-Message-State: AOJu0YxalBNGeOlouyjwLAhr9ClP0BSpwHM6NZgQ9UMdIPUyqPiTey+g
 2/l+ROwzeeWhsLBh7TSf0MMP2xCO1y8q+YQNGCI1/VCskvv1J1mV6o+cLR/d
X-Google-Smtp-Source: AGHT+IHfhB0477NNcoTd0FdDz6rUe/OJuBrtndPNn+GtDaIxcfY5fLcUaPKk0RwkX1LRGRYp2WrrFQ==
X-Received: by 2002:a05:6602:14c7:b0:82c:eeaa:b1e0 with SMTP id
 ca18e2360f4ac-83af63fe31fmr850686239f.11.1729820315904; 
 Thu, 24 Oct 2024 18:38:35 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4dc727b06c2sm23700173.163.2024.10.24.18.38.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Oct 2024 18:38:35 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 3/3] docs: Small Fixes for Network, Secure Boot, PXE
Date: Thu, 24 Oct 2024 20:37:54 -0500
Message-Id: <20241025013754.10532-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241025013754.10532-1-adhamilt@gmail.com>
References: <20241025013754.10532-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2f;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29ycmVjdCB0aGUgZG9jdW1lbnRhdGlvbiBmb3IgdGhlIGdydWIuY2ZnIHNlYXJjaGluZyB2aWEg
bmV0d29yayB0aGF0CndpbGwgYmUgZG9uZSBiYXNlZCBvbiBhIGdpdmVuIE1BQyBhZGRyZXNzICh3
YXMgbWlzc2luZyB0aGUgRXRoZXJuZXQKVHlwZSAtIDAxKS4KCkZpeGVzOiBodHRwczovL3NhdmFu
bmFoLmdudS5vcmcvYnVncy8/NjUxNTIKClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8
YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgNCArKy0tCiAxIGZpbGUg
Y2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2Rv
Y3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggNWRkNGVkODRmLi43OGQ0N2Y0Njcg
MTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC0yNTcx
LDcgKzI1NzEsNyBAQCB2YWx1ZSBjb3JyZXNwb25kcyB0byBhIHZhbHVlIG9uIHRoZSBjbGllbnQg
bWFjaGluZS4KIEBleGFtcGxlCiBAZ3JvdXAKIEBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy1Ac2Ft
cHsoVVVJRCBPRiBNQUNISU5FKX0KLUBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy1Ac2FtcHsoTUFD
IEFERFJFU1MgT0YgTklDKX0KK0BzYW1weyhGV1BBVEgpfS9ncnViLmNmZy0wMS1Ac2FtcHsoTUFD
IEFERFJFU1MgT0YgTklDKX0KIEBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy1Ac2FtcHsoSVB2NCBP
UiBJUHY2IEFERFJFU1MpfQogQHNhbXB7KEZXUEFUSCl9L2dydWIuY2ZnCiBAZW5kIGdyb3VwCkBA
IC0yNTk2LDcgKzI1OTYsNyBAQCBJUFY0OiAxMC4wLjAuMTMwICgwQTAwMDA4MikKIEBleGFtcGxl
CiBAZ3JvdXAKIEBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy03NzI2YTY3OC03ZmMwLTQ4NTMtYTRm
Ni1jODVhYzM2YTEyMGEKLUBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy01Mi01NC0wMC1lYy0zMy04
MQorQHNhbXB7KEZXUEFUSCl9L2dydWIuY2ZnLTAxLTUyLTU0LTAwLWVjLTMzLTgxCiBAc2FtcHso
RldQQVRIKX0vZ3J1Yi5jZmctMEEwMDAwODIKIEBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy0wQTAw
MDA4CiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctMEEwMDAwCi0tIAoyLjM5LjUKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
