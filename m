Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8329C52D7C
	for <grub-devel@archiver.kernel.org>; Sun, 18 Aug 2024 16:21:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfies-0005t4-6I; Sun, 18 Aug 2024 12:21:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfiep-0005sQ-0k
 for grub-devel@gnu.org; Sun, 18 Aug 2024 12:21:31 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfien-0003vT-8Z
 for grub-devel@gnu.org; Sun, 18 Aug 2024 12:21:30 -0400
Received: by mail-vk1-xa29.google.com with SMTP id
 71dfb90a1353d-4ef76f04977so1147813e0c.2
 for <grub-devel@gnu.org>; Sun, 18 Aug 2024 09:21:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723998087; x=1724602887; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Q6EfDnBMPevz7VmnRBeB3iLxAuf3UBB7FzyDRTVnE+U=;
 b=TbX2n5PBJyPN/KLZ+yuM6NPbnuhLmtUgOWG5NvQaNWcl8kgsMhAJjrkJIlbFb6T3mA
 QpXQ0kL1Dqcxwuwpj2pyUEv1mu8tjtKwmVmZ+G+ErHjAcAwelQ765IyWtA058ykDLHXZ
 ollwPcYT00NS3PzColq47LFcsHPOb/Vl/g5JZeCnCHOl2M2O3ymdHAd37owgtLOh5xQA
 xnIaWRolpmham0MBQmZ0sbX09K7N+B9E1LOdy9sJTRkZFRZNSFZa1JOjz1bfpaDJba/w
 iH6xItGIaQC827JAZW/Ru/U1wxt6MJfu8+s/GKcmS2pMKRQWZRRONYPwGkQLjc4oTN6u
 nLoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723998087; x=1724602887;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Q6EfDnBMPevz7VmnRBeB3iLxAuf3UBB7FzyDRTVnE+U=;
 b=MnljFjZ5HJGrFlPMYkvULc2o+TPsQeR06kBZ6jxKOcbOh1kumG5hpl6ghja7yLnx7E
 DLL3ROt9/6ncVSDDdSqGBC630Soay9YfK75H14l0EwY61a4CpW3Vwrd2icC/APZSg3OS
 DtrJCM8kUaU5bR64uB2SxgV7UWOoL2V/umJFsX9huRZ+jecTArz8Lc/30SXMiPHQH9+j
 7XDwn0hGcwsc/7HXrjOm8BsVKlf1+Sb2iKjI8ydF7NRYAysaYvHZAukH4hWnEqSMRHQG
 OoFnxzkHSC6dp71+LjdesukpnpCjWycJ21KU2um/h7TJo3DUVW8p+oF5lCuRQ1R6lNFo
 ebVQ==
X-Gm-Message-State: AOJu0YxUOT4a6D2+mrCpXO7Sxn1v0xmMzSrEzhVm7R+6HQ71ZHiWlahJ
 l0wtUoleLVG/a/ewgWC4E7exIKIujHrg25gW2/g0AJ6tFAVvDb5Z1upQ4/jf
X-Google-Smtp-Source: AGHT+IF5A5fKvtT54MOIfY4ZDFf69c/uY30aEu5QaltNsuavJFv7JimF8UQoh00SXP2YysnJoidaEQ==
X-Received: by 2002:a05:6122:1d51:b0:4f2:a974:29e5 with SMTP id
 71dfb90a1353d-4fc6c580866mr10727728e0c.1.1723998087211; 
 Sun, 18 Aug 2024 09:21:27 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-214.cgn.imoncommunications.net. [204.144.197.214])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4536a04e676sm33694161cf.67.2024.08.18.09.21.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 Aug 2024 09:21:26 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/1] docs: Small Fixes for Network, Secure Boot, PXE
Date: Sun, 18 Aug 2024 11:20:45 -0500
Message-Id: <20240818162045.4318-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240818162045.4318-1-adhamilt@gmail.com>
References: <20240818162045.4318-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=adhamilt@gmail.com; helo=mail-vk1-xa29.google.com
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

Q29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBweGVfZGVmYXVsdF9zZXJ2ZXIsIHB4ZV9kZWZhdWx0
X2dhdHdheSwgCmFuZCBweGVfYmxrc2l6ZS4gT25seSBweGVfZGVmYXVsdF9zZXJ2ZXIgaXMgYWN0
dWFsbHkgdXNlZCAgKGFsaWFzIApmb3IgbmV0X2RlZmF1bHRfc2VydmVyKSBzbyBjYXB0dXJlIHRo
aXMsIGFuZCByZW1vdmUgdGhlIG90aGVyIHR3by4KQ29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBz
ZWN1cmUgYm9vdCB3aXRoIFVFRkkgdG8gcmVtb3ZlIHN0YXRlbWVudCAKdGhhdCBjaGFpbmxvYWRl
ciBkb2VzIG5vdCB3b3JrIHdpdGggc2VjdXJlIGJvb3QsIGFzIHRoaXMgd2FzIGFkZGVkIApieSBh
IHByZXZpb3VzIEdSVUIgdXBkYXRlLiBDb3JyZWN0IHRoZSBkb2N1bWVudGF0aW9uIGZvciB0aGUg
CmdydWIuY2ZnIHNlYXJjaGluZyB2aWEgbmV0d29yayB0aGF0IHdpbGwgYmUgZG9uZSBiYXNlZCBv
biBhIGdpdmVuIApNQUMgYWRkcmVzcyAod2FzIG1pc3NpbmcgdGhlIEV0aGVybmV0IFR5cGUgLSAw
MSkuCgpDbG9zZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz81NDQ4MApDbG9zZXM6
IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82MjAwNApDbG9zZXM6IGh0dHBzOi8vc2F2
YW5uYWguZ251Lm9yZy9idWdzLz82NTE1MgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9u
IDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAzNSArKysrKysrKysr
KystLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMo
KyksIDIzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9n
cnViLnRleGkKaW5kZXggYTA1MGRjMGZjLi42OWRkZjA5ZTIgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1
Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC0yNTcxLDcgKzI1NzEsNyBAQCB2YWx1ZSBj
b3JyZXNwb25kcyB0byBhIHZhbHVlIG9uIHRoZSBjbGllbnQgbWFjaGluZS4KIEBleGFtcGxlCiBA
Z3JvdXAKIEBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy1Ac2FtcHsoVVVJRCBPRiBNQUNISU5FKX0K
LUBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy1Ac2FtcHsoTUFDIEFERFJFU1MgT0YgTklDKX0KK0Bz
YW1weyhGV1BBVEgpfS9ncnViLmNmZy0wMS1Ac2FtcHsoTUFDIEFERFJFU1MgT0YgTklDKX0KIEBz
YW1weyhGV1BBVEgpfS9ncnViLmNmZy1Ac2FtcHsoSVB2NCBPUiBJUHY2IEFERFJFU1MpfQogQHNh
bXB7KEZXUEFUSCl9L2dydWIuY2ZnCiBAZW5kIGdyb3VwCkBAIC0yNTk2LDcgKzI1OTYsNyBAQCBJ
UFY0OiAxMC4wLjAuMTMwICgwQTAwMDA4MikKIEBleGFtcGxlCiBAZ3JvdXAKIEBzYW1weyhGV1BB
VEgpfS9ncnViLmNmZy03NzI2YTY3OC03ZmMwLTQ4NTMtYTRmNi1jODVhYzM2YTEyMGEKLUBzYW1w
eyhGV1BBVEgpfS9ncnViLmNmZy01Mi01NC0wMC1lYy0zMy04MQorQHNhbXB7KEZXUEFUSCl9L2dy
dWIuY2ZnLTAxLTUyLTU0LTAwLWVjLTMzLTgxCiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctMEEw
MDAwODIKIEBzYW1weyhGV1BBVEgpfS9ncnViLmNmZy0wQTAwMDA4CiBAc2FtcHsoRldQQVRIKX0v
Z3J1Yi5jZmctMEEwMDAwCkBAIC0yNjgwLDYgKzI2ODAsOSBAQCBUaGUgZGVmYXVsdCBpbnRlcmZh
Y2UncyBNQUMgYWRkcmVzcy4gIFJlYWQtb25seS4gIFRoaXMgaXMgYWxpYXMgZm9yIHRoZQogVGhl
IGRlZmF1bHQgc2VydmVyIHVzZWQgYnkgbmV0d29yayBkcml2ZXMgKEBweHJlZntEZXZpY2Ugc3lu
dGF4fSkuICBSZWFkLXdyaXRlLAogYWx0aG91Z2ggc2V0dGluZyB0aGlzIGlzIG9ubHkgdXNlZnVs
IGJlZm9yZSBvcGVuaW5nIGEgbmV0d29yayBkZXZpY2UuCiAKK0BpdGVtIHB4ZV9kZWZhdWx0X3Nl
cnZlcgorVGhpcyBwZXJmb3JtcyB0aGUgc2FtZSBmdW5jdGlvbiBhcyBAc2FtcHtuZXRfZGVmYXVs
dF9zZXJ2ZXJ9LgorCiBAZW5kIHRhYmxlCiAKIApAQCAtMzMxMCw4ICszMzEzLDYgQEAgVGhlc2Ug
dmFyaWFibGVzIGhhdmUgc3BlY2lhbCBtZWFuaW5nIHRvIEdSVUIuCiAqIG5ldF9kZWZhdWx0X3Nl
cnZlcjo6CiAqIHBhZ2VyOjoKICogcHJlZml4OjoKLSogcHhlX2Jsa3NpemU6OgotKiBweGVfZGVm
YXVsdF9nYXRld2F5OjoKICogcHhlX2RlZmF1bHRfc2VydmVyOjoKICogcm9vdDo6CiAqIHNoaW1f
bG9jazo6CkBAIC0zNzU1LDE4ICszNzU2LDYgQEAgZHluYW1pY2FsbHkgbG9hZGVkIGZyb20gdGhp
cyBkaXJlY3RvcnksIHNvIGl0IG11c3QgYmUgc2V0IGNvcnJlY3RseSBpbiBvcmRlcgogZm9yIG1h
bnkgcGFydHMgb2YgR1JVQiB0byB3b3JrLgogCiAKLUBub2RlIHB4ZV9ibGtzaXplCi1Ac3Vic2Vj
dGlvbiBweGVfYmxrc2l6ZQotCi1AeHJlZntOZXR3b3JrfS4KLQotCi1Abm9kZSBweGVfZGVmYXVs
dF9nYXRld2F5Ci1Ac3Vic2VjdGlvbiBweGVfZGVmYXVsdF9nYXRld2F5Ci0KLUB4cmVme05ldHdv
cmt9LgotCi0KIEBub2RlIHB4ZV9kZWZhdWx0X3NlcnZlcgogQHN1YnNlY3Rpb24gcHhlX2RlZmF1
bHRfc2VydmVyCiAKQEAgLTY1NzksMTMgKzY1NjgsMTMgQEAgc2VjdXJlIGJvb3QgY2hhaW4uCiBA
bm9kZSBVRUZJIHNlY3VyZSBib290IGFuZCBzaGltCiBAc2VjdGlvbiBVRUZJIHNlY3VyZSBib290
IGFuZCBzaGltIHN1cHBvcnQKIAotVGhlIEdSVUIsIGV4Y2VwdCB0aGUgQGNvbW1hbmR7Y2hhaW5s
b2FkZXJ9IGNvbW1hbmQsIHdvcmtzIHdpdGggdGhlIFVFRkkgc2VjdXJlCi1ib290IGFuZCB0aGUg
c2hpbS4gVGhpcyBmdW5jdGlvbmFsaXR5IGlzIHByb3ZpZGVkIGJ5IHRoZSBzaGltX2xvY2sgdmVy
aWZpZXIuIEl0Ci1pcyBidWlsdCBpbnRvIHRoZSBAZmlsZXtjb3JlLmltZ30gYW5kIGlzIHJlZ2lz
dGVyZWQgaWYgdGhlIFVFRkkgc2VjdXJlIGJvb3QgaXMKLWVuYWJsZWQuIFRoZSBAc2FtcHtzaGlt
X2xvY2t9IHZhcmlhYmxlIGlzIHNldCB0byBAc2FtcHt5fSB3aGVuIHNoaW1fbG9jayB2ZXJpZmll
cgotaXMgcmVnaXN0ZXJlZC4gSWYgaXQgaXMgZGVzaXJlZCB0byB1c2UgVUVGSSBzZWN1cmUgYm9v
dCB3aXRob3V0IHNoaW0sIG9uZSBjYW4KLWRpc2FibGUgc2hpbV9sb2NrIGJ5IGRpc2FibGluZyBz
aGltIHZlcmlmaWNhdGlvbiB3aXRoIE1va1NiU3RhdGUgVUVGSSB2YXJpYWJsZQotb3IgYnkgYnVp
bGRpbmcgZ3J1YiBpbWFnZSB3aXRoIEBzYW1wey0tZGlzYWJsZS1zaGltLWxvY2t9IG9wdGlvbi4K
K1RoZSBHUlVCIHdvcmtzIHdpdGggVUVGSSBzZWN1cmUgYm9vdCBhbmQgdGhlIHNoaW0uIFRoaXMg
ZnVuY3Rpb25hbGl0eSBpcworcHJvdmlkZWQgYnkgdGhlIHNoaW1fbG9jayB2ZXJpZmllci4gSXQg
aXMgYnVpbHQgaW50byB0aGUgQGZpbGV7Y29yZS5pbWd9IGFuZCBpcworcmVnaXN0ZXJlZCBpZiB0
aGUgVUVGSSBzZWN1cmUgYm9vdCBpcyBlbmFibGVkLiBUaGUgQHNhbXB7c2hpbV9sb2NrfSB2YXJp
YWJsZSBpcworc2V0IHRvIEBzYW1we3l9IHdoZW4gc2hpbV9sb2NrIHZlcmlmaWVyIGlzIHJlZ2lz
dGVyZWQuIElmIGl0IGlzIGRlc2lyZWQgdG8gdXNlCitVRUZJIHNlY3VyZSBib290IHdpdGhvdXQg
c2hpbSwgb25lIGNhbiBkaXNhYmxlIHNoaW1fbG9jayBieSBkaXNhYmxpbmcgc2hpbQordmVyaWZp
Y2F0aW9uIHdpdGggTW9rU2JTdGF0ZSBVRUZJIHZhcmlhYmxlIG9yIGJ5IGJ1aWxkaW5nIGdydWIg
aW1hZ2Ugd2l0aAorQHNhbXB7LS1kaXNhYmxlLXNoaW0tbG9ja30gb3B0aW9uLgogCiBBbGwgR1JV
QiBtb2R1bGVzIG5vdCBzdG9yZWQgaW4gdGhlIEBmaWxle2NvcmUuaW1nfSwgT1Mga2VybmVscywg
QUNQSSB0YWJsZXMsCiBEZXZpY2UgVHJlZXMsIGV0Yy4gaGF2ZSB0byBiZSBzaWduZWQsIGUuZywg
dXNpbmcgUEdQLiBBZGRpdGlvbmFsbHksIHRoZSBjb21tYW5kcwotLSAKMi4zOS4yCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
