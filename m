Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A79F5CCF9E3
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 03:56:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHDZz-0005Tl-Ig; Thu, 06 Nov 2025 22:56:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDZw-0005TI-9c
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:56:00 -0500
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDZu-0004WQ-H2
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:55:59 -0500
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-8804ca2a730so5900136d6.2
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 19:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762487757; x=1763092557; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=3hzPSjn+Me9S9kctdLKCORozHgbwtn/2z1VcALVqbxo=;
 b=Yq2Cx9Pn1vMF+C62nkNQ2ZSc8EdvZjwnEonXBixXXZ7jyDyxzuTgOoNtPr/P0iP7W/
 QqkVQff79itSFofgPisWgnOp4IJbshP5vTfPr+ehHkjPAgUXzn9k5ac/W+ObmM4JAH7X
 QnzZIvsOkrQGQqwkGY9pSIwEZO1MO6sFUNHfSNbDa0cY+wd6gDzNiJUNsL6ZVwzKFNB/
 OSI/y/348OtGBK9rGmV96ARao89EWxIdciR5K0zzZqr9PqPoDK9iyx8hDcJwMiqIwKCi
 ssIG1D/6Je7pgrqOHWzWRhVGz1KEMjIhu9JEVpdOcCxDUlc6Qtv4e5KaY2QnTcBW8quz
 Iu2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762487757; x=1763092557;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3hzPSjn+Me9S9kctdLKCORozHgbwtn/2z1VcALVqbxo=;
 b=DNPF9YIrAL73hYA1HH5Vt2FVacFdJloaeUQzNfNKbe0AiOALgsOk8MEsNa23M1Dv8m
 tC9eXC6wa19gpJ8YbDZGrFUUjZyA++3MUyMe8igKngjjlqMDMIccCEHfKOzMDUC8cydH
 +LrWV6Igd15FZ4IlnXdEJ2T88N41hGg0wKDznOjuB75/KipPj+Gd9JnLv3xjm+a0PewT
 G/i0qZNV6diPaYkEmuIUcfz335m7vPcNm/p4iwD2K1RiY6dg+Yc1qP52UYzkRJzxYsj0
 OeQHloR4O/AcdH3PnE6NCYxWMK5CSTIBR5fyYOz4ocSVq8yJPM1YNfccvkmEmjUYJYnB
 +HJg==
X-Gm-Message-State: AOJu0YztfDUdFJ1TH5bzZXJOIHDaCuYO1mQsN2zoe4LC/ppI1BloaNTx
 gweG2aThIZmchuUPz8jWM8oZY7R3csMkK/G5WWn3c6Xw+mGEnAl4FNAsG5EaWrQs
X-Gm-Gg: ASbGncsyWXHcszN36+vNVUtIvWIfJKM3LyoUTP96O9fC/Lw6Cu2ggxh14b6Xi7esNhR
 555ItSW2bBDANL/zepKVeUVh8Avd8m1r8GH8CmH3N/+s3Rf0KW7UDMns6VIqoyW17en1l77WDlY
 pez1YqXbTaefbuAGjDs6K52Kj/d57hOd2F/QmaWpbzLm2/AyxPi/Nctufgd7k3lFUv+lSLSTMVx
 +ye+L+LacQuaqjHl35yO3Zoxvo3Fzi6g10OMNuIzKarz7RHOXWejwNHW73JgZKGzCo73UjaQ/P2
 25amnhl9jRz96dSrwIpepKN8qxtDX+d6mRQfy0CE0HlebKJKd3saC/GIp6mcZrEqG4hcY0+V6+e
 muFwkbjCi210anR9ZJ3P4CAShSj1tYe9vLhGBxZJPbqFazMKz7sPZfIemcJeiNfAsJV07yNAYa9
 AMYW2EOfEhFaYO7jOLLcdCukLarvQxEcFdoNF4KX96MDj+K4mH1QVFZ6q663yL2j5jUvQ=
X-Google-Smtp-Source: AGHT+IFPad4WQD9BwUICQr10mhtXmvhOLfBsosPdXuQsto5n6rLOTIRquUVaj5glc6RI8TXFPW2MuA==
X-Received: by 2002:a05:6214:e65:b0:880:56e1:aee8 with SMTP id
 6a1803df08f44-8817678d569mr34075066d6.59.1762487757026; 
 Thu, 06 Nov 2025 19:55:57 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-880829c55ddsm31428636d6.37.2025.11.06.19.55.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Nov 2025 19:55:56 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2] docs: Add Security Hardening Suggestions
Date: Thu,  6 Nov 2025 21:55:41 -0600
Message-ID: <20251107035541.581066-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf35.google.com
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

QWRkIHNvbWUgc3VnZ2VzdGlvbnMgdG8gdGhlIHNlY3VyaXR5IHNlY3Rpb24gb24gbWF4aW1pemlu
ZyB0aGUKc2VjdXJpdHkgaGFyZGVuaW5nIG9mIEdSVUIuCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcg
SGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDQ1ICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDQ1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3Mv
Z3J1Yi50ZXhpCmluZGV4IDViMjNhZTQ3Yi4uYzExNWJkNWU4IDEwMDY0NAotLS0gYS9kb2NzL2dy
dWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtOTIxMyw2ICs5MjEzLDcgQEAgZW52aXJv
bm1lbnQgdmFyaWFibGVzIGFuZCBjb21tYW5kcyBhcmUgbGlzdGVkIGluIHRoZSBzYW1lIG9yZGVy
LgogKiBUUE0yIGtleSBwcm90ZWN0b3I6OiAgICAgICAgICAgICAgICAgTWFuYWdpbmcgZGlzayBr
ZXkgd2l0aCBUUE0yIGtleSBwcm90ZWN0b3IKICogU2lnbmluZyBjZXJ0aWZpY2F0ZSBhbmQgaGFz
aCBmaWxlczo6IENlcnRpZmljYXRlIGFuZCBoYXNoIGZpbGUgc2lnbmluZwogKiBTaWduaW5nIEdS
VUIgaXRzZWxmOjogICAgICAgICAgICAgICAgRW5zdXJpbmcgdGhlIGludGVncml0eSBvZiB0aGUg
R1JVQiBjb3JlIGltYWdlCisqIEhhcmRlbmluZzo6ICAgICAgICAgICAgICAgICAgICAgICAgICBD
b25maWd1cmF0aW9uIGFuZCBjdXN0b21pemF0aW9uIHRvIG1heGltaXplIHNlY3VyaXR5CiBAZW5k
IG1lbnUKIAogQG5vZGUgQXV0aGVudGljYXRpb24gYW5kIGF1dGhvcmlzYXRpb24KQEAgLTEwMTYw
LDYgKzEwMTYxLDUwIEBAIGRkIGlmPWNvcmUuZWxmLnNpZ25lZCBvZj0vZGV2L3NkYTEKIEFzIHdp
dGggVUVGSSBzZWN1cmUgYm9vdCwgaXQgaXMgbmVjZXNzYXJ5IHRvIGJ1aWxkLWluIHRoZSByZXF1
aXJlZCBtb2R1bGVzLAogb3Igc2lnbiB0aGVtIGlmIHRoZXkgYXJlIG5vdCBwYXJ0IG9mIHRoZSBH
UlVCIGltYWdlLgogCitAbm9kZSBIYXJkZW5pbmcKK0BzZWN0aW9uIEhhcmRlbmluZworCitTZWN1
cml0eSBoYXJkZW5pbmcgaW52b2x2ZXMgYWRkaXRpb25hbCAvIG9wdGlvbmFsIGNvbmZpZ3VyYXRp
b24gYW5kCitjdXN0b21pemF0aW9uIHN0ZXBzIHRvIEdSVUIgdG8gbWF4aW1pemUgc2VjdXJpdHku
IFRoZSBleHRlbnQgdG8gd2hpY2gKK2hhcmRlbmluZyBjYW4gYmUgYWNjb21wbGlzaGVkIGRlcGVu
ZHMgb24gdGhlIHRocmVhdHMgYXR0ZW1wdGluZyB0byBiZQorbWl0aWdhdGVkIGZvciBhIGdpdmVu
IHN5c3RlbSAvIGRldmljZSwgdGhlIGRldmljZSBhcmNoaXRlY3R1cmUsIGFuZCBudW1iZXIKK29m
IEdSVUIgZmVhdHVyZXMgcmVxdWlyZWQuIFRoZSBmb2xsb3dpbmcgaXMgYSBsaXN0aW5nIG9mIGhh
cmRlbmluZyBzdGVwcyB3aGljaAorbWF5IGJlIGNvbnNpZGVyZWQ6CisKK0BpdGVtaXplCitAaXRl
bSAoRUZJIE9ubHkpIEVuYWJsZSBzZWN1cmUgYm9vdCB0byBlbmFibGUgbG9ja2Rvd24gbW9kZS4g
VGhpcyB3aWxsIGxpbWl0Cit0aGUgYXR0YWNrIHN1cmZhY2Ugb2YgR1JVQiBieSBsaW1pdGluZyB0
aGUgY29tbWFuZHMgYW5kIGZpbGUgc3lzdGVtcworc3VwcG9ydGVkLiAoQHB4cmVme0xvY2tkb3du
fSkKK0BpdGVtIChFRkkgT25seSkgTm8tRXhlY3V0ZSBjYXBhYmlsaXR5IG9mIG1lbW9yeSBzZWdt
ZW50cyB3aWxsIGJlIGNvbmZpZ3VyZWQKK2J5IEdSVUIgYXMgaW5kaWNhdGVkIGJ5IHRoZSBVRUZJ
LiBUaGlzIG1ha2VzIHNvbWUgY2xhc3NlcyBvZiB2dWxuZXJhYmlsaXRpZXMKK21vcmUgZGlmZmlj
dWx0IHRvIGV4cGxvaXQgYnkgcHJvdmlkaW5nIHN1cHBvcnQgZm9yIG1hcmtpbmcgbWVtb3J5IGFz
IGVpdGhlcgord3JpdGFibGUgb3IgZXhlY3V0YWJsZS4KK0BpdGVtIChFRkkgT25seSkgV2hpbGUg
YnVpbGRpbmcgR1JVQiwgdGhlIHN0YWNrIHByb3RlY3RvciBmZWF0dXJlIG1heSBiZQorZW5hYmxl
ZCBkdXJpbmcgdGhlIGNvbmZpZ3VyYXRpb24gc3RlcC4gVGhpcyBmZWF0dXJlIGNhbiBtYWtlIGNl
cnRhaW4KK3Z1bG5lcmFiaWxpdGllcyBjYXVzZWQgYnkgc3RhY2sgYnVmZmVyIG92ZXJmbG93cyBt
b3JlIGRpZmZpY3VsdCB0byBleHBsb2l0LgorVGhpcyBjYW4gYmUgZW5hYmxlZCBieSBpbmNsdWRp
bmcgdGhlICItLWVuYWJsZS1zdGFjay1wcm90ZWN0b3IiIGZsYWcgdG8gdGhlCitjb25maWd1cmUg
c2NyaXB0OgorQGV4YW1wbGUKKyMgQGtiZHsuL2NvbmZpZ3VyZSAtLWVuYWJsZS1zdGFjay1wcm90
ZWN0b3J9CitAZW5kIGV4YW1wbGUKK1BsZWFzZSByZWZlcmVuY2UgdGhlIGZpbGUgQGZpbGV7SU5T
VEFMTH0gZm9yIGRldGFpbGVkIGluc3RydWN0aW9ucyBvbiBob3cgdG8KK2J1aWxkIEdSVUIuCitA
aXRlbSBNaW5pbWl6ZSB0aGUgaW5zdGFsbGVkIG1vZHVsZXMgaW5jbHVkZWQgd2l0aCB0aGUgR1JV
QiBpbnN0YWxsYXRpb24uCitGb3IgaW5zdGFuY2UsIGlmIGEgc3BlY2lmaWMgZmlsZSBzeXN0ZW0g
aXMgdXNlZCBmb3IgYSBnaXZlbiBzeXN0ZW0sIG1vZHVsZXMKK2ZvciBvdGhlciBmaWxlIHN5c3Rl
bXMgbWF5IGJlIGV4Y2x1ZGVkLiBAcHhyZWZ7TW9kdWxlc30gZm9yIGEgbGlzdCBvZgorbW9kdWxl
cy4KK0BpdGVtIE1pbmltaXplIGJvb3Qgc291cmNlcy4gSW4gdGhlIEdSVUIgY29uZmlndXJhdGlv
biwgcmVkdWNlIHRoZSBwb3NzaWJsZQorYm9vdCBzb3VyY2VzIHRvIHRoZSBtaW5pbXVtIG5lZWRl
ZCBmb3Igc3lzdGVtIG9wZXJhdGlvbi4gRm9yIGluc3RhbmNlLCBpZgorYm9vdGluZyBvbmx5IGZy
b20gYW4gaW50ZXJuYWwgZHJpdmUsIHJlbW92ZSBzdXBwb3J0IGZvciBuZXR3b3JrIGJvb3RpbmcK
K2FuZCBib290aW5nIGZyb20gcmVtb3ZhYmxlIG1lZGlhLgorQGl0ZW0gRGlzYWJsZSBuZXR3b3Jr
IHN1cHBvcnQgaW4gR1JVQiBpZiBub3QgcmVxdWlyZWQuIEVuc3VyZSBuZXR3b3JrCitpbnRlcmZh
Y2VzIGFyZSBub3QgY29uZmlndXJlZCBpbiB0aGUgR1JVQiBjb25maWd1cmF0aW9uIGFuZCBjb25z
aWRlcgorc2V0dGluZyBlbnZpcm9ubWVudCB2YXJpYWJsZSBAc2FtcHtmZWF0dXJlX25ldF9zZWFy
Y2hfY2ZnfSB0byBAc2FtcHtufSBpbiBhbgorZW1iZWRkZWQgR1JVQiBjb25maWcgZmlsZSBpbiBv
cmRlciB0byBkaXNhYmxlIGF0dGVtcHRpbmcgdG8gdXNlIHRoZQorbmV0d29yayBmb3Igb2J0YWlu
aW5nIGEgR1JVQiBjb25maWcgZmlsZS4KK0BlbmQgaXRlbWl6ZQorCisKIEBub2RlIFBsYXRmb3Jt
IGxpbWl0YXRpb25zCiBAY2hhcHRlciBQbGF0Zm9ybSBsaW1pdGF0aW9ucwogCi0tIAoyLjQzLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
