Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC698CA0ED3
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 14:09:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sl7k3-0005eG-Ok; Mon, 02 Sep 2024 10:09:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sl7k1-0005ds-Si
 for grub-devel@gnu.org; Mon, 02 Sep 2024 10:09:13 -0400
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sl7k0-0003Mc-3G
 for grub-devel@gnu.org; Mon, 02 Sep 2024 10:09:13 -0400
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-6d61adccd3dso9073787b3.0
 for <grub-devel@gnu.org>; Mon, 02 Sep 2024 07:09:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725286150; x=1725890950; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=nI8FDs1kXX4s8wLBswfUsG8dOBF/sGqR0tqm+TSflW0=;
 b=Z1faIbXNRIu/iueuKdb4uv3q05LnGVJYV7Tmy3eegi/W/58ZkJ6a6NHDGtjauCva2v
 7YZ/LQJ+oRYf7BxYQ/9OX7b9HnFg8XF6l7Ii5ItOkPGd2314PhL6t1xhH7JIUyD0ndHb
 D+vUBNv6dQ493sXRpBIv5TzgfP1DIyFG+2Wal/aRIR6LRwMAuixFM1R+VkjC/vbjQSvE
 6BRYkTMaiSEX4H1iLi11qBkcrirR35+9BXog4zbG5mPhivUKf4OlRtywLmn07zhnzng5
 mQxrwQfhgy7Rpm63/uFqCk+Oo6+J9Td6lI06cxVDoxa+Keu6Kesv+NLmrxGioPhf6lm/
 K+vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725286150; x=1725890950;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=nI8FDs1kXX4s8wLBswfUsG8dOBF/sGqR0tqm+TSflW0=;
 b=X059z9n+vc3lPs4spRrNPO50xnSVBIYpELgrXjnDeCLtwsMwtXemvf6oDAhJW6aYRb
 L5gZoelIUyXmNUL9M9w89N0zllG3ir8AE3j+z4c4tEmL4PzglGeAn+fOIjeEL85zA1xp
 +LgXb8GMk+GSu2klUcF3CAWaE9FnN52vBr3AK4MGSbrtBk3Ohhqrpj4mDvcRL2Azt0v1
 x1cSv3WQNOIlgs/nHgNeiQbnB6W9qjitC1rWSt0MKUOPfpDhSGJkV4A4dDkgMRNIZVSy
 zbr78/7v+7heUu1ZfTuasEG0qHQ1C11WJknymrlvCUZRCLXsgiVNgXO0vknsMjcX6Qqt
 s1sQ==
X-Gm-Message-State: AOJu0Yx71MAk8MtEwPBjrstb0QamzC9SG04x2/jtfX04MGxW4vPSLHM/
 MjRUecb9KvEZKStWMGxmP1qkCnwYmZyYb2y4RrDLbXeblcIUP+MFDdnZgxPOQQ6yPRoj9t7bQmg
 yjbx9QI+38WR2f5uaINordMar4IU+UYHJ
X-Google-Smtp-Source: AGHT+IHJUf15QumaCRsO6qzowkZeApLhs4873ZQy8sf7D37kIiMpfbn3OFoEecjOXFb0nleByJ7UQWDOEfCgJ1IbdPI=
X-Received: by 2002:a05:690c:1c:b0:63b:ba95:c8b3 with SMTP id
 00721157ae682-6d3f8595338mr102003717b3.6.1725286150065; Mon, 02 Sep 2024
 07:09:10 -0700 (PDT)
MIME-Version: 1.0
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 2 Sep 2024 09:08:59 -0500
Message-ID: <CA+04=Da6bEA_JkjH4mEbOn8uqUF9=oeVVFNxRWHhDiBX9BN1-w@mail.gmail.com>
Subject: Feedback Request: Creating Minimal Virtio-Net for GRUB/Qemu
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x1130.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SGVsbG8sCgpJIHdhcyBhdHRlbXB0aW5nIHRvIGdldCBHUlVCIHRvIGJlIGFibGUgdG8gY29tbXVu
aWNhdGUgb3ZlciBpdHMKbmV0d29yayBzdGFjayBmb3IgaTM4Ni1wYyBpbnNpZGUgUWVtdSB0byBk
ZXZlbG9wIHNvbWUgYWRkaXRpb25hbCBHUlVCCm5ldHdvcmsgcHJvdG9jb2wgdGVzdHMuICBJIHdh
c24ndCBhYmxlIHRvIGdldCB0aGlzIHdvcmtpbmcuLi4gaXQgc2VlbXMKdGhlIHNpbXVsYXRlZCBC
SU9TIG5lZWRzIHRvIGhhdmUgUFhFIHN1cHBvcnRlZCBhbmQgZW5hYmxlZCBmb3IgR1JVQiB0bwpi
ZSBhYmxlIHRvIGNvbW11bmljYXRlIGluIHRoaXMgc2NlbmFyaW8uCgpCYXNlZCBvbiB0aGlzLCBJ
IHdhcyBjb25zaWRlcmluZyB3cml0aW5nIGEgbWluaW1hbCBHUlVCIG5ldHdvcmsgZHJpdmVyCmZv
ciB2aXJ0aW8tbmV0IHRvIGFsbG93IEdSVUIgdG8gY29tbXVuaWNhdGUgb3ZlciB0aGUgbmV0d29y
ayBpbiBRZW11LgpTb21lIGhlbHBmdWwgaW5mbyBvbiB2aXJ0aW8tbmV0IGNhbiBiZSBzZWVuIGhl
cmU6Cmh0dHBzOi8vd3d3LnJlZGhhdC5jb20vZW4vYmxvZy9kZWVwLWRpdmUtdmlydGlvLW5ldHdv
cmtpbmctYW5kLXZob3N0LW5ldAoKVGhlIHNwZWNpZmljYXRpb24gaXMgaGVyZSAoZm9yIG1pbmlt
YWwgdmlydGlvLW5ldCBkcml2ZXIgcmVxdWlyZW1lbnRzKToKaHR0cHM6Ly9kb2NzLm9hc2lzLW9w
ZW4ub3JnL3ZpcnRpby92aXJ0aW8vdjEuMi9jczAxL3ZpcnRpby12MS4yLWNzMDEuaHRtbCN4MS02
NzAwMDA0CgpJdCBtYXkgcmVxdWlyZSBhIHZpcnRpbyBQQ0kgZHJpdmVyIGFzIHdlbGwsIGJ1dCBJ
J20gbm90IHN1cmUgYWJvdXQKdGhpcyB5ZXQuLi4gSSdkIGxpa2UgdG8gYXZvaWQgdGhpcyBpZiBw
b3NzaWJsZS4KClRob3VnaHRzIG9uIHRoaXMgdG9waWMgKGlmIHRoZXJlIGlzIHN1cHBvcnQgLyBp
bnRlcmVzdCk6CjEuIFRoZXJlIGFyZSBzb21lIC1xZW11IHRhcmdldHMgdG9kYXksIHNvIEknZCBl
eHBlY3QgaXQnZCBtYWtlIHNlbnNlCnRvIGluY2x1ZGUgdGhpcyBuZXcgZHJpdmVyIGZvciB0aG9z
ZSB0YXJnZXRzIG9ubHkgKHBvc3NpYmx5IGEgcWVtdQpvc2RlcD8pLiBJdCBtYXkgYmUgcG9zc2li
bGUgdG8gZXhwYW5kIHRoaXMgdG8gY292ZXIgb3RoZXIgdGFyZ2V0cyBhcwp3ZWxsIGFzIGxvbmcg
YXMgSSBjYW4gYXZvaWQgYW55IFFlbXUgLyBLVk0gYnVpbGQgdGltZSBkZXBlbmRlbmNpZXMgaWYK
dGhpcyBpcyBkZXNpcmFibGUuCjIuIEkgd2Fzbid0IGFibGUgdG8gZmluZCBhIEdQTCAzLjArIHZp
cnRpby1uZXQgcmVmZXJlbmNlIGRyaXZlciBzbyBJJ2QKcGxhbiB0byB3cml0ZSB0aGlzIGZyb20g
c2NyYXRjaCBiYXNlZCBvbiB0aGUgc3BlYwozLiBUaGlzIG1heSBoZWxwIHNvbWUga25vd2xlZGdl
YWJsZSB1c2VycyBvZiBHUlVCIHdpc2hpbmcgdG8gdGVzdApuZXR3b3JrIGFzcGVjdHMgaW4gUWVt
dSwgYnV0IG15IG1haW4gdXNlLWNhc2UgaXMgbW9zdGx5IHRvIGVuYWJsZQpidWlsZGluZyAvIGNy
ZWF0aW5nIGFkZGl0aW9uYWwgbmV0d29yayB0ZXN0cyBJIGNhbiBydW4gaW5zaWRlIFFlbXUuCgoK
UGxlYXNlIGxldCBtZSBrbm93IHlvdXIgdGhvdWdodHMuCgpTaW5jZXJlbHksCkFuZHJldyBIYW1p
bHRvbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
