Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD6A4D12D7C
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 07:48:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAP8O-0006lm-TF; Mon, 11 Nov 2024 02:46:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP8M-0006af-9k
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:46:50 -0500
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP8K-0006hE-KD
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:46:50 -0500
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2fb57f97d75so37820991fa.2
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 23:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731311207; x=1731916007; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8vXqU9gGqa4Zh9w4EtYaVjQ29kkaT2CgCT7KijS7Z3o=;
 b=JM0aNTQ6X9CR+xToB7jS0HwI2v58i8XTbZMND4R1rlhFeqE177bGIo8PijraHgBKpu
 JqBLtbSjaJIUMb18qIN2dZ1prF5G/WKELayzYhCO6+cIYMcL0L8eNKGV2uGbfctrw2fe
 tHb/wscZ52EUidRfFGwpN/MbSC6FWX2mpwS70IkA8uEeoBSUB2TlDmrw4l44fYdOpxp+
 oqQjB7/h3YbE7nr3yhmGE9nZUgJZLLidQMd0ofZB0/sX0i9FoSC8MRhGZINXPtXBTE+5
 bUrybQrUsFo4Gz2pWklj83fkZZiV3QHktRXwBPnAAR4dnCsL8WSY2A5rULqs0uTEVG1i
 JYUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731311207; x=1731916007;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8vXqU9gGqa4Zh9w4EtYaVjQ29kkaT2CgCT7KijS7Z3o=;
 b=GihFmzpW90qVaP2Qh60RvInXNFuvvHnzs8E82BZ73C3PdzwHxLARlZPGKdMMfBuEW1
 wl0eFfuw4JKPuN7RNBCYVLedD76IAa+8CxvtjjLCZWRiPbJyQPvqAILGI8W9WvcGlXrE
 mpluU42JhyDpkSeuKxt8AuHjAAqIGyL+9w/ZZczrJ8WdDDnJzH7hODNbyXRwVxol0xc/
 x2+NZarpq9XkDI8wnUfqgqwmP/agREzo9a0acAc7S5IxLSvREQNruiinbUbh2yjuK78E
 9lOZP4mwZ8MHze+znAj+kEls5WQpNfG44a3L042W15mbzbDmVdfkH/nVFNidTKLv7B7Q
 RShw==
X-Gm-Message-State: AOJu0YxElbXHbAdO7cORARHvZJolhfsQKpXaXftlvofLoAWR/fVGN7Ls
 +ihzfgjPF8KbHBAvvumsRWw1c62PO7QxbNkdcAIjhzmbXPgyF0YlcQCnYE/qahgn10do5Oy1AFG
 W
X-Google-Smtp-Source: AGHT+IGG/YvCyR1SPGCl3uU9ksZ33j6Qg+vZQRZ8Bx62QWqQMTHwi+6NiptrPhWTcm3ftFFLs/oXsA==
X-Received: by 2002:a05:651c:2227:b0:2fb:382e:410f with SMTP id
 38308e7fff4ca-2ff2025a3b8mr42928211fa.26.1731311206947; 
 Sun, 10 Nov 2024 23:46:46 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-724078a7ee9sm8658487b3a.64.2024.11.10.23.46.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Nov 2024 23:46:46 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v22 30/33] diskfilter: look up cryptodisk devices first
Date: Mon, 11 Nov 2024 15:45:04 +0800
Message-ID: <20241111074508.32285-31-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241111074508.32285-1-glin@suse.com>
References: <20241111074508.32285-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=glin@suse.com; helo=mail-lj1-x230.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwg
Z3J1Yi5jZmcgbWF5Cmxvb2sgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAt
LXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIvc2VhbGVkLnRwbQogIGNyeXB0b21vdW50IC11
IDxQQVJULVVVSUQ+IC1QIHRwbTIKICBzZWFyY2ggLS1mcy11dWlkIC0tc2V0PXJvb3QgPEZTLVVV
SUQ+CgpTaW5jZSB0aGUgZGlzayBzZWFyY2ggb3JkZXIgaXMgYmFzZWQgb24gdGhlIG9yZGVyIG9m
IG1vZHVsZSBsb2FkaW5nLCB0aGUKYXR0YWNrZXIgY291bGQgaW5zZXJ0IGEgbWFsaWNpb3VzIGRp
c2sgd2l0aCB0aGUgc2FtZSBGUy1VVUlEIHJvb3QgdG8KdHJpY2sgR1JVQiB0byBib290IGludG8g
dGhlIG1hbGljaW91cyByb290IGFuZCBmdXJ0aGVyIGR1bXAgbWVtb3J5IHRvCnN0ZWFsIHRoZSB1
bnNlYWxlZCBrZXkuCgpEbyBkZWZlbmQgYWdhaW5zdCBzdWNoIGFuIGF0dGFjaywgd2UgY2FuIHNw
ZWNpZnkgdGhlIGhpbnQgcHJvdmlkZWQgYnkKJ2dydWItcHJvYmUnIHRvIHNlYXJjaCB0aGUgZW5j
cnlwdGVkIHBhcnRpdGlvbiBmaXJzdDoKCnNlYXJjaCAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAtLWhp
bnQ9J2NyeXB0b3V1aWQvPFBBUlQtVVVJRD4nIDxGUy1VVUlEPgoKSG93ZXZlciwgZm9yIExWTSBv
biBhbiBlbmNyeXB0ZWQgcGFydGl0aW9uLCB0aGUgc2VhcmNoIGhpbnQgcHJvdmlkZWQgYnkKJ2dy
dWItcHJvYmUnIGlzOgoKICAtLWhpbnQ9J2x2bWlkLzxWRy1VVUlEPi88TFYtVVVJRD4nCgpJdCBk
b2Vzbid0IGd1YXJhbnRlZSB0byBsb29rIHVwIHRoZSBsb2dpY2FsIHZvbHVtZSBmcm9tIHRoZSBl
bmNyeXB0ZWQKcGFydGl0aW9uLCBzbyB0aGUgYXR0YWNrZXIgbWF5IGhhdmUgdGhlIGNoYW5jZSB0
byBmb29sIEdSVUIgdG8gYm9vdAppbnRvIHRoZSBtYWxpY2lvdXMgZGlzay4KClRvIG1pbmltaXpl
IHRoZSBhdHRhY2sgc3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBkaXNrIGRldmljZSBz
ZWFyY2gKaW4gZGlza2ZpbHRlciB0byBsb29rIHVwIGNyeXB0b2Rpc2sgZGV2aWNlcyBmaXJzdCBh
bmQgdGhlbiBvdGhlcnMsIHNvCnRoYXQgdGhlIGF1dG8tdW5sb2NrZWQgZGlzayB3aWxsIGJlIGZv
dW5kIGZpcnN0LCBub3QgdGhlIGF0dGFja2VyJ3MgZGlzay4KCkNjOiBGYWJpYW4gVm9ndCA8ZnZv
Z3RAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZp
ZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUv
ZGlzay9kaXNrZmlsdGVyLmMgfCAzMSArKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tCiAx
IGZpbGUgY2hhbmdlZCwgMjIgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgYi9ncnViLWNvcmUvZGlzay9kaXNrZmls
dGVyLmMKaW5kZXggMjFlMjM5NTExLi42MDYxOTVjMjYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9k
aXNrL2Rpc2tmaWx0ZXIuYworKysgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKQEAgLTIy
NiwxNSArMjI2LDI4IEBAIHNjYW5fZGV2aWNlcyAoY29uc3QgY2hhciAqYXJuYW1lKQogICBpbnQg
bmVlZF9yZXNjYW47CiAKICAgZm9yIChwdWxsID0gMDsgcHVsbCA8IEdSVUJfRElTS19QVUxMX01B
WDsgcHVsbCsrKQotICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5l
eHQpCi0gICAgICBpZiAocC0+aWQgIT0gR1JVQl9ESVNLX0RFVklDRV9ESVNLRklMVEVSX0lECi0J
ICAmJiBwLT5kaXNrX2l0ZXJhdGUpCi0JewotCSAgaWYgKChwLT5kaXNrX2l0ZXJhdGUpIChzY2Fu
X2Rpc2tfaG9vaywgTlVMTCwgcHVsbCkpCi0JICAgIHJldHVybjsKLQkgIGlmIChhcm5hbWUgJiYg
aXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQotCSAgICByZXR1cm47Ci0JfQor
ICAgIHsKKyAgICAgIC8qIGxvb2sgdXAgdGhlIGNyeXRvZGlzayBkZXZpY2VzIGZpcnN0ICovCisg
ICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQorCWlmIChw
LT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQgJiYgcC0+ZGlza19pdGVyYXRl
KQorCSAgeworCSAgICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBOVUxM
LCBwdWxsKSkKKwkgICAgICByZXR1cm47CisJICAgIGlmIChhcm5hbWUgJiYgaXNfbHZfcmVhZGFi
bGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQorCSAgICAgIHJldHVybjsKKwkgICAgYnJlYWs7CisJ
ICB9CisKKyAgICAgIC8qIGNoZWNrIHRoZSBkZXZpY2VzIG90aGVyIHRoYW4gY3J5dG9kaXNrICov
CisgICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQorCWlm
IChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJU0tGSUxURVJfSUQgJiYgcC0+ZGlza19pdGVy
YXRlKQorCSAgeworCSAgICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBO
VUxMLCBwdWxsKSkKKwkgICAgICByZXR1cm47CisJICAgIGlmIChhcm5hbWUgJiYgaXNfbHZfcmVh
ZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQorCSAgICAgIHJldHVybjsKKwkgIH0KKyAgICB9
CiAKICAgc2Nhbl9kZXB0aCA9IDA7CiAgIG5lZWRfcmVzY2FuID0gMTsKLS0gCjIuNDMuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
