Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A86CBE7716B
	for <grub-devel@archiver.kernel.org>; Wed,  4 Dec 2024 14:12:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tIq6M-0001AT-Mr; Wed, 04 Dec 2024 09:11:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1tIpn6-0006zN-1R
 for grub-devel@gnu.org; Wed, 04 Dec 2024 08:51:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1tIpn4-0001sR-Mr
 for grub-devel@gnu.org; Wed, 04 Dec 2024 08:51:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1733320300;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=5pf9S0wjsHVB1d0I1/9M9wV7z3+qpSZXgCM8JJTgUk0=;
 b=YaYkAZxB2JQJFhqP2M4AjK3Nf70TXk5kOeCfypv5fO7CRhdPorUA2FVgRl+3PsU3kYjyYW
 QvV8YLChPNhVdew01sNTLjZOgLbGpLVUT+de9vJQf00GAnTYXSmEJWAmmkIvueHfIp5OMd
 gG5pSdwDuPPnEs0JvP4dWjc8JVRtdAY=
Received: from mail-il1-f197.google.com (mail-il1-f197.google.com
 [209.85.166.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-OYuapJjqObiSzjK0Fhc3kA-1; Wed, 04 Dec 2024 08:50:31 -0500
X-MC-Unique: OYuapJjqObiSzjK0Fhc3kA-1
X-Mimecast-MFC-AGG-ID: OYuapJjqObiSzjK0Fhc3kA
Received: by mail-il1-f197.google.com with SMTP id
 e9e14a558f8ab-3a78589df29so63628235ab.2
 for <grub-devel@gnu.org>; Wed, 04 Dec 2024 05:50:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733320230; x=1733925030;
 h=content-transfer-encoding:subject:from:cc:to:content-language
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=5pf9S0wjsHVB1d0I1/9M9wV7z3+qpSZXgCM8JJTgUk0=;
 b=i3ldLvSrjRJ29R8jNqIxaFTBBqIuCGdzZf7Qgdz/eWka2jaEws8yWtRKk9jVxYIF3Z
 6F92gNeRKIWwlHw4hQDJDqlqAfRB3dIJm1/69U6VhRhQtvWitqmOweQ9jDRoWOctqfLO
 dS91m2w5ZUFoS11T4d31goeegi0I2+cLmKT5kleI/KKVjWyh9sSsZdY3gvlprFuxxkjF
 F/ZgjomGCZyTR9Fjux0CJkg9Tp73+nhIKVgTaxXTrFdoXwyIeWIFpVjlvUChPBJHB3Sy
 wm1H5TrYMUW1GrX3ZRJo2GiJVmpgceUdNBEEPn8heLbGLxXiLZYZO8OOE6wUQuWy4eFx
 cbZw==
X-Gm-Message-State: AOJu0YxDUEDysydQ/9gA8MxGYq4TYvmfkTiO62xD7BI6yc04j6grN5jQ
 fCAlD9acTHPN1NzASDm5zCWjWapoMJnHFl+UNxtqALDaj0yR4u6XtPfW5LE0PslCf9B4PQ7buyh
 Ko0dYwZrsDupshBUly2I5TW503+PxGnwRhZXc6iqWt8Qih5DOTB1QXADXtXiZV/A30xaocJezMb
 6523Atx1IPlfm8fAmGcIxWZnVZ9ZUXqGM=
X-Gm-Gg: ASbGncv4ayQVtd8Zgn/2eoccvvNnZasS5NBvuKaBGaaDpgW+FgCBo/kPtSb6RUb04bQ
 a1zKBr0kzMbJtk6lQULPNp6Jqn1cwsMm6qLLVsl2wwu6pqVmTPL5g/P2Z4K7LiFrb/hNrh/awyJ
 V8V2tUWLed/7WdOMyQ4/9AC1XOeYk8Dd1TOAzBsoEaN5n0jjXM/BkDOYC16EQ7/GqVxxtmyxlEc
 7dU2UJXPkfmidMlHsju5vdqrsCvKCG0DpBJInDPIla+MKNXwts0EWCoW64bzXe6brxgVqPilj7e
 uEmInXqHlELE
X-Received: by 2002:a05:6e02:1947:b0:3a7:86ab:be6d with SMTP id
 e9e14a558f8ab-3a7f9a98002mr78600455ab.16.1733320230497; 
 Wed, 04 Dec 2024 05:50:30 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHJTJhFY2RkeecoVqc8TmnWUl/lXTdWQIbV3hxDrxsH9RqzgNpW8Lo2I4Bckols8CiOL9prQQ==
X-Received: by 2002:a05:6e02:1947:b0:3a7:86ab:be6d with SMTP id
 e9e14a558f8ab-3a7f9a98002mr78600145ab.16.1733320230168; 
 Wed, 04 Dec 2024 05:50:30 -0800 (PST)
Received: from [10.0.0.214] (97-116-181-73.mpls.qwest.net. [97.116.181.73])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3a7e2046ecfsm22892885ab.2.2024.12.04.05.50.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 04 Dec 2024 05:50:29 -0800 (PST)
Message-ID: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
Date: Wed, 4 Dec 2024 07:50:28 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org
Cc: "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>,
 Anthony Iliopoulos <ailiop@suse.com>, Marta Lewandowska
 <mlewando@redhat.com>, Andrey Albershteyn <aalbersh@redhat.com>,
 Jon DeVree <nuxi@vault24.org>
From: Eric Sandeen <sandeen@redhat.com>
Subject: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kU5ByJQHxFyB7nVIsObrVGu1fwTkdyb-FaiCtW-Dvi8_1733320230
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.133.124; envelope-from=sandeen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-2.999,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 04 Dec 2024 09:11:36 -0500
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

V2hlbiBsYXJnZSBleHRlbnQgY291bnRlciAvIE5SRVhUNjQgc3VwcG9ydCB3YXMgYWRkZWQgdG8g
Z3J1YiwgaXQgbWlzc2VkCmEgY291cGxlIG9mIGRpcmVjdCByZWFkcyBvZiBuZXh0ZW50cyB3aGlj
aCBuZWVkIHRvIGJlIGNoYW5nZWQgdG8gdGhlIG5ldwpOUkVYVDY0LWF3YXJlIGhlbHBlciBhcyB3
ZWxsLiBXaXRob3V0IHRoaXMsIHdlJ2xsIGhhdmUgbWlzLXJlYWRzIG9mIHNvbWUKZGlyZWN0b3Jp
ZXMgd2l0aCB0aGlzIGZlYXR1cmUgZW5hYmxlZC4KCihUaGUgbGFyZ2UgZXh0ZW50IGNvdW50ZXIg
Zml4IGxpa2VseSByYWNlZCBvbiBtZXJnZSB3aXRoCjA3MzE4ZWU3ZSAoImZzL3hmczogRml4IFhG
UyBkaXJlY3RvcnkgZXh0ZW50IHBhcnNpbmciKSB3aGljaCBhZGRlZCB0aGUgbmV3CmRpcmVjdCBu
ZXh0ZW50cyByZWFkcyBqdXN0IHByaW9yLCBjYXVzaW5nIHRoaXMgaXNzdWUuKQoKRml4ZXM6IGFh
N2MxMzIyNjcxZSAoImZzL3hmczogQWRkIGxhcmdlIGV4dGVudCBjb3VudGVycyBpbmNvbXBhdCBm
ZWF0dXJlIHN1cHBvcnQiKQpTaWduZWQtb2ZmLWJ5OiBFcmljIFNhbmRlZW4gPHNhbmRlZW5AcmVk
aGF0LmNvbT4KLS0tCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jIGIvZ3J1Yi1jb3Jl
L2ZzL3hmcy5jCmluZGV4IDhlMDJhYjRhMy4uOTIwNDZmOWJkIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvZnMveGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCkBAIC05MjYsNyArOTI2LDcgQEAg
Z3J1Yl94ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiAJICAgICAqIExl
YWYgYW5kIHRhaWwgaW5mb3JtYXRpb24gYXJlIG9ubHkgaW4gdGhlIGRhdGEgYmxvY2sgaWYgdGhl
IG51bWJlcgogCSAgICAgKiBvZiBleHRlbnRzIGlzIDEuCiAJICAgICAqLwotCSAgICBpZiAoZGly
LT5pbm9kZS5uZXh0ZW50cyA9PSBncnViX2NwdV90b19iZTMyX2NvbXBpbGVfdGltZSAoMSkpCisJ
ICAgIGlmIChncnViX3hmc19nZXRfaW5vZGVfbmV4dGVudHMoJmRpci0+aW5vZGUpID09IDEpCiAJ
ICAgICAgewogCQlzdHJ1Y3QgZ3J1Yl94ZnNfZGlyYmxvY2tfdGFpbCAqdGFpbCA9IGdydWJfeGZz
X2Rpcl90YWlsIChkaXItPmRhdGEsIGRpcmJsb2NrKTsKIApAQCAtOTgwLDcgKzk4MCw3IEBAIGdy
dWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAogCQkgKiBUaGUgZXhw
ZWN0ZWQgbnVtYmVyIG9mIGRpcmVjdG9yeSBlbnRyaWVzIGlzIG9ubHkgdHJhY2tlZCBmb3IgdGhl
CiAJCSAqIHNpbmdsZSBleHRlbnQgY2FzZS4KIAkJICovCi0JCWlmIChkaXItPmlub2RlLm5leHRl
bnRzID09IGdydWJfY3B1X3RvX2JlMzJfY29tcGlsZV90aW1lICgxKSkKKwkJaWYgKGdydWJfeGZz
X2dldF9pbm9kZV9uZXh0ZW50cygmZGlyLT5pbm9kZSkgPT0gMSkKIAkJICB7CiAJCSAgICAvKiBD
aGVjayBpZiBsYXN0IGRpcmVudHJ5IGluIHRoaXMgYmxvY2sgaXMgcmVhY2hlZC4gKi8KIAkJICAg
IGVudHJpZXMtLTsKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
