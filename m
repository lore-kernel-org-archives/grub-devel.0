Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94815CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:47:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D5i-0005zo-Ix; Thu, 02 Oct 2025 02:47:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5Z-0005zC-Jh
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:46:53 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5M-0006ef-1t
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:46:53 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3ecde0be34eso989968f8f.1
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387586; x=1759992386; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=zVbZ3fr22vzqhbXDuKkWulVqujU3G2ge8E/TpytZ+Hg=;
 b=bZUYGdqVO9Z41zNjuVKKDld2lvrvRiJqkaAsP5IepMz+0CI2TcTeM6UAiU98aroM1U
 keHVm5OkBZORQnetT3Zc3iwwh3ZwDGOp60atJwY8UoWjhHdbT2T7Al9Ngyq4fQ0gAwn+
 2WGYwMYXukgxscPXPm+IyU39/RtEfBclxf3Qfp3Xhe+8X7mLVR4i68DZOBxla53xBJc0
 G3MV1LY94PnqaoJ4AUV6Bxjvx1S2VlkLFta2nVCWIm+HffwKXVcfsu1r1r/u9hJt/cMh
 nkV93g9CSye9QUX5tnS+bRTv8JtxCngtHvjoJvm6/A97rxr1FAXiJ2OUMLC1Z/BMvSLD
 rNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387586; x=1759992386;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=zVbZ3fr22vzqhbXDuKkWulVqujU3G2ge8E/TpytZ+Hg=;
 b=cdlLW8IchYxHOwGPgmwtMZw/4GIzrGcxmEEwiN6SNnZcYYSCBN2dqHrxpYLtYPqgkJ
 43aU8HDli/wM2QR1/mudJIXD3PystHVjlEoMkBsmh+QmabN8yLbkoMCbRELU2vAI3I0f
 v9VNld5mEo9oMwRi2qctlYaJ/CvAFk1WiXiGAin8e5AvvUFl7P6vTMNCtcNFCgKvlvv2
 QTX0pvJNfHwSA9BRO6IvxVZuDmYgCzobhkw6IO77aveNWzKxAG0nYiy00wlSyQmB0Uc2
 dudosOeeaMJfKLJV8y77dphc4wLI20C36AMHTmxSmazt1n7RqOdiSnpmJKYiDECkrudO
 /WBg==
X-Gm-Message-State: AOJu0YzZknbAb/wyU+TyHULjWWaQPNy3Uka6ZU4xecmfTsvWFnPRkcFP
 d5Hlg4XhsL5Wk0ymzTx4lKghbbG1pKhyLhjKxpvJQPvqJkmtPlbOQNRvzRZQfiCMlega9hh7ZIE
 CRkn2ZRo=
X-Gm-Gg: ASbGnctsJ3InNcwLDM5mj1sQztBquGgnUZxndHEkYpESJkhawpLeUE5S2gGrIs0ydks
 /QUX27JxYqt5yQnYfiuQpGMtNuuAriW1GqoxjQ57l/FaLXgF3Gv1DQtUF+B0DB5KbZnVbHVBz4X
 82n8Dxijeaq72dTNKkZlMHMC2b7+trysxDpcXZenQFag+9olnzqvgE9H0OcdkCorR+qklO5ZBuD
 J473Tb6tH+7UPVjWrxWePIIXUCBvjOmhgk9L9REzVE1Or+C4F7K1V1ixZgxp01VO6BvTOqvXheJ
 7k1XfhBV7Sk7O5Luu09BRC2ZW1+ZG0wRfbvf7eyOp//GfZ3DCPBqZacp98cHbXRfgjxBO6DyZHZ
 KfF6c4uiznEBkhKXAj1DC3iNEzzBJQ0FQVBj5qyLMlJXx01vHBX51zeufUpNQ4frMhXAZ2Dz6xx
 gSergtOI2lMgeNUZUQod/9JGxpH5hOz/IJnEFfqTg=
X-Google-Smtp-Source: AGHT+IFdIqCWR8rZcItEI1qMuBDdmv/hCAyDt3VTmtyplTriQfs8zPz/gJYZrujbPLhYczdFrNlXqA==
X-Received: by 2002:a05:6000:2c05:b0:3f4:ad3f:7c35 with SMTP id
 ffacd0b85a97d-4255d2d65c5mr1269093f8f.27.1759387585872; 
 Wed, 01 Oct 2025 23:46:25 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b6099ad9405sm1306327a12.10.2025.10.01.23.46.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 0/9] Add support for external environment block on Btrfs
Date: Thu,  2 Oct 2025 14:46:13 +0800
Message-ID: <20251002064622.154952-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=mchang@suse.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciBzdG9yaW5nIHRoZSBHUlVCIGVudmly
b25tZW50IGJsb2NrIGluCmEgcmVzZXJ2ZWQgYXJlYSBvZiB0aGUgQnRyZnMgaGVhZGVyLiBPbiBj
b3B5IG9uIHdyaXRlIGZpbGVzeXN0ZW1zIHN1Y2gKYXMgQnRyZnMsIHRoZSBub3JtYWwgZmlsZSBi
YXNlZCBlbnZibGsgY2Fubm90IGJlIHVwZGF0ZWQgc2FmZWx5IGF0CnJ1bnRpbWUgYmVjYXVzZSBi
bG9jayBhZGRyZXNzZXMgYXJlIG5vdCBzdGFibGUuIFRoZSByZXNlcnZlZCBhcmVhCnByb3ZpZGVz
IGEgZml4ZWQgbG9jYXRpb24gdGhhdCBHUlVCIGNhbiB3cml0ZSBkaXJlY3RseSwgYWxsb3dpbmcK
Y29tbWFuZHMgc3VjaCBhcyBncnViLXJlYm9vdCBhbmQgc2F2ZWRlZmF1bHQgdG8gd29yayBvbiBC
dHJmcyB2b2x1bWVzLgoKVGhlIHNlcmllcyBwcm9jZWVkcyBpbiBzbWFsbCBjaHVua3MgdG8ga2Vl
cCBlYWNoIGNoYW5nZSBidWlsZGFibGUgYW5kCmVhc2llciB0byByZXZpZXcuIFRoZSBmaXJzdCBw
YXRjaGVzIGFkZCBuZXcgZGF0YSBzdHJ1Y3R1cmVzIGFuZCBoZWxwZXJzCmZvciBjcmVhdGluZywg
b3BlbmluZywgYW5kIHdyaXRpbmcgYW4gZW52aXJvbm1lbnQgYmxvY2sgaW4gdGhlIHJlc2VydmVk
CmFyZWEuIExhdGVyIHBhdGNoZXMgdXBkYXRlIHNldF92YXJpYWJsZXMsIHVuc2V0X3ZhcmlhYmxl
cywgYW5kCmxpc3RfdmFyaWFibGVzIHNvIHRoZXkgY2FuIHVzZSB0aGUgZXh0ZXJuYWwgYmxvY2sg
d2hlbiBpdCBpcyBwcmVzZW50LiBBbgplbnRyeSBpcyBhZGRlZCB0byB0aGUgQnRyZnMgaGVhZGVy
IHRvIHJlc2VydmUgc3BhY2UgYXQgMjU2IEtpQiBmb3IgdGhlCmVudmlyb25tZW50IGJsb2NrLiBG
aW5hbGx5LCBncnViLmNmZyBpcyBtb2RpZmllZCBzbyB0aGF0IGxvYWRfZW52IGFuZApzYXZlX2Vu
diB1c2UgdGhlIGV4dGVybmFsIGJsb2NrIGF1dG9tYXRpY2FsbHkgd2hlbiBlbnZfYmxvY2sgaXMg
ZGVmaW5lZC4KCnYyOgotIERlZmluZSBFTlZfQlRSRlNfT0ZGU0VUIGFzIDI1NioxMDI0Ci0gRG8g
bm90IGNvbmZsYXRlIHR5cGUgYW5kIHZhcmlhYmxlIGRlZmluaXRpb25zCi0gQWxpZ24gdHlwZWRl
ZiB3aXRoIHN0cnVjdCBkZWNsYXJhdGlvbiB0byBmb2xsb3cgY29kaW5nIHN0eWxlCi0gVXNlIGJv
b2wgYXMgdGhlIHJldHVybiB0eXBlIG9mIGlzX2Fic3RyYWN0aW9uKCkKLSBBZGQgImlmIChkZXYt
PmRpc2sgIT0gTlVMTCkiIGNoZWNrIGluIGlzX2Fic3RyYWN0aW9uKCkKLSBSZWZpbmUgdGhlIGxv
b3AgbG9naWMgaW4gaXNfYWJzdHJhY3Rpb24oKSB0ZXN0cwotIFJlbW92ZSBleHRyYSBpbmRlbnRh
dGlvbiBhbmQgcmVkdW5kYW50IGxpbmVzIGluIHJlYWRfZW52YmxrX2ZzCi0gVXNlIG9mZl90IGFu
ZCBzaXplX3QgZm9yIG9mZnNldCBhbmQgc2l6ZSB2YXJpYWJsZXMsIGZpeCBzaW1pbGFyIGNhc2Vz
CiAgdGhyb3VnaG91dAotIFVzZSBleHBsaWNpdCBjaGVjayAiKGZwID09IE5VTEwpIiBpbnN0ZWFk
IG9mICIoISBmcCkiLCBmaXggc2ltaWxhcgogIGNhc2VzIHRocm91Z2hvdXQKLSBVc2UgYm9vbCBm
b3IgdGhlICJmb3VuZCIgZmllbGQgaW4gdmFyX2xvb2t1cF9jdHgKLSBBZGQgZG9jdW1lbnRhdGlv
biBkZXNjcmliaW5nIHRoZSBCdHJmcyBlbnZpcm9ubWVudCBibG9jayBhbmQgc3BlY2lhbAogIGVu
dmlyb25tZW50IGJsb2NrIHZhcmlhYmxlcwp2MzoKLSBSZXBsYWNlICFmcCB3aXRoIGV4cGxpY2l0
IChmcCA9PSBOVUxMKSBmb3IgY2xhcml0eQotIEZpeCBtaXNzaW5nIGJsYW5rIGxpbmUgYmVmb3Jl
IHJldHVybiBzdGF0ZW1lbnQKLSBGaXggbWlzc2luZyBzcGFjZSBhZnRlciBjYXN0IG9wZXJhdG9y
CgpNaWNoYWVsIENoYW5nICg5KToKICB1dGlsL2dydWItZWRpdGVudjogYWRkIGJhc2ljIHN0cnVj
dHVyZXMgYW5kIHByb2JlIGNhbGwgZm9yIGV4dGVybmFsCiAgICBlbnZibGsKICB1dGlsL2dydWIt
ZWRpdGVudjogYWRkIGZzX2VudmJsayBvcGVuIGhlbHBlcgogIHV0aWwvZ3J1Yi1lZGl0ZW52OiBh
ZGQgZnNfZW52YmxrIHdyaXRlIGhlbHBlcgogIHV0aWwvZ3J1Yi1lZGl0ZW52OiB3aXJlIHNldF92
YXJpYWJsZXMgdG8gb3B0aW9uYWwgZnNfZW52YmxrCiAgdXRpbC9ncnViLWVkaXRlbnY6IHdpcmUg
dW5zZXRfdmFyaWFibGVzIHRvIG9wdGlvbmFsIGZzX2VudmJsawogIHV0aWwvZ3J1Yi1lZGl0ZW52
OiB3aXJlIGxpc3RfdmFyaWFibGVzIHRvIG9wdGlvbmFsIGZzX2VudmJsawogIGJ0cmZzOiBhZGQg
ZW52aXJvbm1lbnQgYmxvY2sgdG8gcmVzZXJ2ZWQgaGVhZGVyIGFyZWEKICAwMF9oZWFkZXIuaW46
IHdpcmUgZ3J1Yi5jZmcgdG8gdXNlIGVudl9ibG9jayB3aGVuIHByZXNlbnQKICBkb2NzOiBhZGQg
QnRyZnMgZW52IGJsb2NrIGFuZCBzcGVjaWFsIGVudiB2YXJzCgogZG9jcy9ncnViLnRleGkgICAg
ICAgICAgIHwgIDYwICsrKysrKwogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgICAgIHwgICAzICstCiBp
bmNsdWRlL2dydWIvZnMuaCAgICAgICAgfCAgIDIgKwogdXRpbC9ncnViLWVkaXRlbnYuYyAgICAg
IHwgMzk1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLQogdXRpbC9ncnVi
LmQvMDBfaGVhZGVyLmluIHwgIDI2ICsrLQogNSBmaWxlcyBjaGFuZ2VkLCA0NzkgaW5zZXJ0aW9u
cygrKSwgNyBkZWxldGlvbnMoLSkKCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
