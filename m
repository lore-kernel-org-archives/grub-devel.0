Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CB71CCFA18
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 07:14:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIiZo-0000G5-O2; Tue, 11 Nov 2025 02:14:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZl-0000Cv-U0
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:01 -0500
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZj-0001Up-Nu
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:01 -0500
Received: by mail-qt1-x829.google.com with SMTP id
 d75a77b69052e-4e4d9fc4316so38939181cf.2
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 23:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762845238;
 x=1763450038; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eRsPakF1ndbaCa0mA7qBmQO1jzxD3WFx1yKWPypaekc=;
 b=j4a0K0azeMwwnHrZ7OTeRkRTDncoJ9Ew+nM0Mrs4PYzpOladgqMA+Ap7SymmFw/dGd
 nn10jsdHW4Kv7VfqXMb0x2rokyGHu1syVOOk2PNftiks8M6FmJ54yucaVnqhRcHTzLWw
 F5rp5h9EAg+WSTRO56kI4MsCJ0oPcbaQ4rqBIz20fX3mug77scgklgwqjlUItV58nT5p
 YbcVzB4uMbHvs/jzrmVV1u39leB/LFmvPRCJtQfvw5UR9aDk0rec18XjT3qeK7fJUYmF
 WSj2dRRW4jHATkINCJDKjRvh1Fd6Db4wOXwfAw+4eG+JH/4M42WXpw+nUlsAVjcD4rPO
 PtRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762845238; x=1763450038;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=eRsPakF1ndbaCa0mA7qBmQO1jzxD3WFx1yKWPypaekc=;
 b=crT6tFvurP1jcMaPuFdxHbgLkVy6HuC/iuBQCa914fSVSc/KWH3CWYk+9AJNaf/9fz
 hWDpRWm3D5XxBbd8jSCVRamIBzZe4FDHTfDfzNQzVRphp59OYkd1YNI2beRhwIpGW7jm
 audo9qJY2KlNMkBaOetPn03FEClKcH2waXFRxiQ3QCRtk9fkG1eXvfaNBTpKQBoALUPD
 CQHyCrG5caGi6RO3tYXnz+efpOjhdl+YiC0zMm867uzYGzSkPr6hID/4v6GPVOUbNiDR
 aFYiMlG12iyRP50VpQj996w9erJmtZATQobrLeOjx1/Rwpb/wL5+EnkpwB1M2WDE2l7N
 9kOw==
X-Gm-Message-State: AOJu0Yxs2ag625BbD90fUxdDNbcgQJUMLiAX8Tk9yOkJHjSLvqE3SrXk
 Os/53oXWIrcODU2jPkXdB66Ap9TdRb6s57NnpDeXneARZVrV8GVCad96yy6oVnEoHBgwIg3CCAK
 UM39ihw==
X-Gm-Gg: ASbGncv6PFg4mxSPQUL8lJx/TQV3nh7ni234CAUZIhJtyEnZr4TTI6o13Ap1Zw7MeCx
 Qw8aqvihpSQHienGuft6bV4kc16ejylR6M81aiV6mnhnoVKzoqtjQNWZhS2aASPNmzzW0+6BymD
 vbDjXNEqk6ui62dcuWz1+6me/OmriliOeoX5QY4n2MsiALRgLrk9Oe9XMRI90nxTvGmtyhZRhPg
 2T7OeHXCtNFOo2L2Ap4C+aopYAVQ5DZ9iOaHkaSPzA2kean+VXv/837FjleOkd4+qFF8ifZoyWb
 psHkyn9Mbm5gc9wYFsu+AeSTqtuFX+iURF0ZGw/JV94jnjPSH15msu9M/i1WNxQldhroiBh85Cl
 eur4LbRmAENSpfPCpakfHBo8P45idP9WsCqurWxbaregEXrTd7t9P2rIi71zo1yYNqoa5lWc6F8
 jqGdfGrQrylYOLHlClHDBT+vrnBqV3wHPyqOc=
X-Google-Smtp-Source: AGHT+IGShCfjhaaJ7/FYqNBN03d9oJqFqwC4FMRKWY1lDBFlmIXb5uNKy6d1e+0zCaBgFN1OA38Ozw==
X-Received: by 2002:ac8:594d:0:b0:4ed:1bba:f935 with SMTP id
 d75a77b69052e-4eda4fbc576mr133931551cf.57.1762845237921; 
 Mon, 10 Nov 2025 23:13:57 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4eda7116927sm58893401cf.13.2025.11.10.23.13.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 23:13:57 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/4] bootstrap: Run linguas.sh in bootstrap epilogue
Date: Tue, 11 Nov 2025 01:13:26 -0600
Message-Id: <62f0c39659216f1f1edd8f749cba069c31801c60.1762844371.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762844371.git.development@efficientek.com>
References: <cover.1762844371.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

SGVyZXRvZm9yZSwgbGluZ3Vhcy5zaCBoYWQgdG8gYmUgcnVuIGJ5IHRoZSB1c2VyIGFuZCBhIGNv
bW1vbiBtaXN0YWtlCm1hZGUgd2hlbiBidWlsZGluZyBHUlVCIHdhcyB0byBub3QgcnVuIHRoZSBj
b21tYW5kLiBCeSBhZGRpbmcgaXQgdG8KdGhlIGJvb3RzdHJhcCBlcGlsb2d1ZSBpdCB3aWxsIGJ5
IGRlZmF1bHQgZ2V0IHJ1biBhdCB0aGUgZW5kIG9mIHRoZQpib290c3RyYXAgc2NyaXB0LiBUaGUg
dXNlciBubyBsb25nZXIgbmVlZHMgdG8gcmVtZW1iZXIgdG8gcnVuIGl0LgpJZiB0aGUgLS1za2lw
LXBvIG9wdGlvbiBpcyBwYXNzZWQgdG8gYm9vdHN0cmFwLCBkbyBub3QgcnVuIGxpbmd1YXMuc2gu
ClRoaXMgYWxsb3dzIGZvciBib290c3RyYXAgdG8gYmUgcnVuIHdpdGhvdXQgdXBkYXRpbmcgdGhl
IHRyYW5zbGF0aW9ucywKd2hpY2ggbWlnaHQgYmUgZGVzaXJlZCBpbiB0aGUgZnV0dXJlIGlmIHdl
IHRyYWNrIHBvIGZpbGVzIHNvIHRoYXQKdHJhbnNsYXRpb25zIGNhbiBiZSB1c2VkIGFzIHRoZXkg
d2VyZSBhdCB0aW1lIG9mIHJlbGVhc2UuCgpVcGRhdGUgSU5TVEFMTCBmaWxlIHRvIHJlZmxlY3Qg
dGhhdCBpdCBpcyBubyBsb25nZXIgbmVjZXNzYXJ5IHRvIHJ1bgpsaW5ndWFzLnNoLiBBbHNvLCBm
aXggYSBsaXN0IG51bWJlcmluZyBlcnJvci4KCkZpeGVzOiA5ZjczZWJkNDliZSAoKiBJTlNUQUxM
OiBEb2N1bWVudCBsaW5ndWFzLnNoLikKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRl
dmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBJTlNUQUxMICAgICAgICB8IDE3ICsrKysr
KystLS0tLS0tLS0tCiBib290c3RyYXAuY29uZiB8ICA4ICsrKysrKystCiAyIGZpbGVzIGNoYW5n
ZWQsIDE0IGluc2VydGlvbnMoKyksIDExIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL0lOU1RB
TEwgYi9JTlNUQUxMCmluZGV4IDIyYjY4Y2I2Yzc2Ni4uZjQ5YmZkZDJkMGM1IDEwMDY0NAotLS0g
YS9JTlNUQUxMCisrKyBiL0lOU1RBTEwKQEAgLTE0MCwxNSArMTQwLDEyIEBAIFRoZSBzaW1wbGVz
dCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAKICAgMS4gYGNkJyB0byB0aGUgZGly
ZWN0b3J5IGNvbnRhaW5pbmcgdGhlIHBhY2thZ2UncyBzb3VyY2UgY29kZS4KIAotICAyLiBTa2lw
IHRoaXMgYW5kIGZvbGxvd2luZyBzdGVwIGlmIHlvdSB1c2UgcmVsZWFzZSB0YXJiYWxsIGFuZCBw
cm9jZWVkIHRvCi0gICAgIHN0ZXAgNC4gSWYgeW91IHdhbnQgdHJhbnNsYXRpb25zIHR5cGUgYC4v
bGluZ3Vhcy5zaCcuCi0gIAotICAzLiBUeXBlIGAuL2Jvb3RzdHJhcCcuCisgIDIuIFR5cGUgYC4v
Ym9vdHN0cmFwJy4KIAogICAgICBUaGUgYXV0b2dlbi5zaCAoY2FsbGVkIGJ5IGJvb3RzdHJhcCkg
dXNlcyBweXRob24uIEJ5IGRlZmF1bHQgYXV0b2RldGVjdAogICAgICBpdCwgYnV0IGl0IGNhbiBi
ZSBvdmVycmlkZGVuIGJ5IHNldHRpbmcgdGhlIFBZVEhPTiB2YXJpYWJsZS4KIAotICA0LiBUeXBl
IGAuL2NvbmZpZ3VyZScgdG8gY29uZmlndXJlIHRoZSBwYWNrYWdlIGZvciB5b3VyIHN5c3RlbS4K
KyAgMy4gVHlwZSBgLi9jb25maWd1cmUnIHRvIGNvbmZpZ3VyZSB0aGUgcGFja2FnZSBmb3IgeW91
ciBzeXN0ZW0uCiAgICAgIElmIHlvdSdyZSB1c2luZyBgY3NoJyBvbiBhbiBvbGQgdmVyc2lvbiBv
ZiBTeXN0ZW0gViwgeW91IG1pZ2h0CiAgICAgIG5lZWQgdG8gdHlwZSBgc2ggLi9jb25maWd1cmUn
IGluc3RlYWQgdG8gcHJldmVudCBgY3NoJyBmcm9tIHRyeWluZwogICAgICB0byBleGVjdXRlIGBj
b25maWd1cmUnIGl0c2VsZi4KQEAgLTE1NiwxOSArMTUzLDE5IEBAIFRoZSBzaW1wbGVzdCB3YXkg
dG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAgICAgIFJ1bm5pbmcgYGNvbmZpZ3VyZScgdGFr
ZXMgYXdoaWxlLiAgV2hpbGUgcnVubmluZywgaXQgcHJpbnRzIHNvbWUKICAgICAgbWVzc2FnZXMg
dGVsbGluZyB3aGljaCBmZWF0dXJlcyBpdCBpcyBjaGVja2luZyBmb3IuCiAKLSAgNi4gVHlwZSBg
bWFrZScgdG8gY29tcGlsZSB0aGUgcGFja2FnZS4KKyAgNC4gVHlwZSBgbWFrZScgdG8gY29tcGls
ZSB0aGUgcGFja2FnZS4KIAotICA3LiBPcHRpb25hbGx5LCB0eXBlIGBtYWtlIGNoZWNrJyB0byBy
dW4gYW55IHNlbGYtdGVzdHMgdGhhdCBjb21lIHdpdGgKKyAgNS4gT3B0aW9uYWxseSwgdHlwZSBg
bWFrZSBjaGVjaycgdG8gcnVuIGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3aXRoCiAgICAgIHRo
ZSBwYWNrYWdlLiBOb3RlIHRoYXQgbWFueSBvZiB0aGUgdGVzdHMgcmVxdWlyZSByb290IHByaXZp
bGVnZXMgaW4KICAgICAgb3JkZXIgdG8gcnVuLgogCi0gIDguIFR5cGUgYG1ha2UgaW5zdGFsbCcg
dG8gaW5zdGFsbCB0aGUgcHJvZ3JhbXMgYW5kIGFueSBkYXRhIGZpbGVzIGFuZAorICA2LiBUeXBl
IGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBhbnkgZGF0YSBmaWxl
cyBhbmQKICAgICAgZG9jdW1lbnRhdGlvbi4KIAotICA5LiBUeXBlIGBtYWtlIGh0bWwnIG9yIGBt
YWtlIHBkZicgdG8gZ2VuZXJhdGUgdGhlIGh0bWwgb3IgcGRmCisgIDcuIFR5cGUgYG1ha2UgaHRt
bCcgb3IgYG1ha2UgcGRmJyB0byBnZW5lcmF0ZSB0aGUgaHRtbCBvciBwZGYKICAgICAgZG9jdW1l
bnRhdGlvbi4gIE5vdGUsIHRoZXNlIGFyZSBub3QgYnVpbHQgYnkgZGVmYXVsdC4KIAotIDEwLiBZ
b3UgY2FuIHJlbW92ZSB0aGUgcHJvZ3JhbSBiaW5hcmllcyBhbmQgb2JqZWN0IGZpbGVzIGZyb20g
dGhlCisgIDguIFlvdSBjYW4gcmVtb3ZlIHRoZSBwcm9ncmFtIGJpbmFyaWVzIGFuZCBvYmplY3Qg
ZmlsZXMgZnJvbSB0aGUKICAgICAgc291cmNlIGNvZGUgZGlyZWN0b3J5IGJ5IHR5cGluZyBgbWFr
ZSBjbGVhbicuICBUbyBhbHNvIHJlbW92ZSB0aGUKICAgICAgZmlsZXMgdGhhdCBgY29uZmlndXJl
JyBjcmVhdGVkIChzbyB5b3UgY2FuIGNvbXBpbGUgdGhlIHBhY2thZ2UgZm9yCiAgICAgIGEgZGlm
ZmVyZW50IGtpbmQgb2YgY29tcHV0ZXIpLCB0eXBlIGBtYWtlIGRpc3RjbGVhbicuICBUaGVyZSBp
cwpkaWZmIC0tZ2l0IGEvYm9vdHN0cmFwLmNvbmYgYi9ib290c3RyYXAuY29uZgppbmRleCA4ZWZm
MzViNDVkNWQuLmU4OTQ2NjZmZDI1MiAxMDA2NDQKLS0tIGEvYm9vdHN0cmFwLmNvbmYKKysrIGIv
Ym9vdHN0cmFwLmNvbmYKQEAgLTYzLDcgKzYzLDcgQEAgY2hlY2tvdXRfb25seV9maWxlPQogY29w
eT10cnVlCiB2Y19pZ25vcmU9CiAKLVNLSVBfUE89dAorU0tJUF9QTz1uCiAKICMgQnVpbGQgcHJl
cmVxdWlzaXRlcwogYnVpbGRyZXE9IlwKQEAgLTEwOCw0ICsxMDgsMTAgQEAgYm9vdHN0cmFwX3Bv
c3RfaW1wb3J0X2hvb2sgKCkgewogCiBib290c3RyYXBfZXBpbG9ndWUgKCkgewogICBtdiBJTlNU
QUxMLmdydWIgSU5TVEFMTAorCisgICMgVXBkYXRlIHRyYW5zbGF0aW9uIGZpbGVzIGFuZCBjcmVh
dGUgTElOR1VBUyBmaWxlIHVzZWQgdG8gZGV0ZXJtaW5lCisgICMgdGhlIHNldCBvZiBsYW5ndWFn
ZXMgdXNlZCB0byB0cmFuc2xhdGUuCisgIGlmIFsgIngkU0tJUF9QTyIgPSAieG4iIF07IHRoZW4K
KyAgICAuL2xpbmd1YXMuc2gKKyAgZmkKIH0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
