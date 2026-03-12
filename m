Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4795C106ACD2
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 18:21:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0kek-00019w-7Y; Thu, 12 Mar 2026 14:21:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1w0kea-00018r-Sh
 for grub-devel@gnu.org; Thu, 12 Mar 2026 14:21:01 -0400
Received: from mail.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1w0keS-0006hI-Rk
 for grub-devel@gnu.org; Thu, 12 Mar 2026 14:20:58 -0400
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id A7B9A342505
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 18:20:39 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-b9358bc9c50so176623766b.1
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 11:20:39 -0700 (PDT)
X-Gm-Message-State: AOJu0YydVoMFr+KJq3G73gLbEJMIPOAAuUD+2Fx6JK/1C2VVvieu7iJk
 uPuP08DxUWMIORVy4ItzVJaI48/gHgbLiFrU0B0Xcwrc14G5gFd7irwibeHE1xCHTCQlnRP9Gd+
 iIx5MrVuJCLxvUUOk1+Lq0ZSOVaCeUyE=
X-Received: by 2002:a17:906:3db:b0:b87:206a:a241 with SMTP id
 a640c23a62f3a-b976507cd1cmr14938066b.11.1773339635792; Thu, 12 Mar 2026
 11:20:35 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
In-Reply-To: <20260312163042.2189685-2-lsandova@redhat.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Thu, 12 Mar 2026 14:20:24 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41zRm45RD4Qa_NrEw98iWKrgYL4xZ4XjB_ksFHL4-Bpmw@mail.gmail.com>
X-Gm-Features: AaiRm523GLZG3Ei72zBSti3gILhEoGetv4wxHDOPrjxjsH9bSwSeVgcOq8rXBZc
Message-ID: <CAJ0EP41zRm45RD4Qa_NrEw98iWKrgYL4xZ4XjB_ksFHL4-Bpmw@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCBNYXIgMTIsIDIwMjYgYXQgMTI6MzDigK9QTSBMZW8gU2FuZG92YWwgdmlhIEdydWIt
ZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4KPiBXZSBhcmUgYW5ub3VuY2luZyB0
aGUgbmV3IHBsYWNlIHdoZXJlIHRoZSBHUlVCIHJlcG9zaXRvcnkgWzFdIHdpbGwgYmUgaG9zdGVk
Cj4gYW5kIGl0cyBjb3JyZXNwb25kaW5nIG1haWxpbmcgbGlzdCBbMl0uIFRoZSByZXBvc2l0b3J5
IGF0IGZyZWVkZXNrdG9wIFsxXSB3b3VsZAo+IGJlY29tZSBzb29uIHRoZSB1cHN0cmVhbSByZXBv
c2l0b3J5LCBzbyBuZXcgY29udHJpYnV0aW9ucyB3aWxsIG5lZWQgdG8KPiBiZSBkb25lIHRocm91
Z2ggbWVyZ2UtcmVxdWVzdHMuCj4KPiBUaGUgZGVjaXNpb24gdG8gbWlncmF0ZSB0byBhIG1vcmUg
bW9kZXJuIHJlcG9zaXRvcnkgc3lzdGVtIChmcmVlZGVza3RvcCBpcwo+IGluZGVlZCBhIGdpdGxh
YiBpbnN0YW5jZSkgaXMgY2xlYXIgYW5kIGJhc2VkIG9uIHNldmVyYWwgcHJvcG9zZWQKPiBvcHRp
b25zLCBmcmVlZGVza3RvcCB0dXJuZWQgb3V0IHRvIGJlIHRoZSBiZXN0IG9wdGlvbi4gTW9yZQo+
IGluZm9ybWF0aW9uIGFib3V0IHRoaXMgbWlncmF0aW9uIGlzIGNvbW1pbmcgc29vbi4KClRoaXMg
aXMgY2VydGFpbmx5IGEgd2VsY29tZSBjaGFuZ2UhCgpIb3dldmVyLCBJIGFtIGN1cmlvdXMgd2hv
IHdhcyBpbnZvbHZlZCBpbiB0aGUgZGVjaXNpb24gYW5kIHdoZXJlIGl0CndhcyBkaXNjdXNzZWQ/
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
