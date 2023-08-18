Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 60CDEC71159
	for <grub-devel@archiver.kernel.org>; Fri, 18 Aug 2023 17:07:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qX2w8-0006Wv-Q1; Fri, 18 Aug 2023 13:07:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qX2vz-0006QY-NG
 for grub-devel@gnu.org; Fri, 18 Aug 2023 13:06:52 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qX2vw-00070X-Oe
 for grub-devel@gnu.org; Fri, 18 Aug 2023 13:06:51 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2b72161c6e9so25983161fa.0
 for <grub-devel@gnu.org>; Fri, 18 Aug 2023 10:06:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692378405;
 x=1692983205; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=O26ekUbnan6COPK5CGh1dJjhM3LVc/JCIxmvuuEG6P0=;
 b=HFSu/Z+qoJKH3U7gijZ58jrQlpIFYEIGCaNdh1PumD+RNvVEHZnlrlRah2Ejf3w/tF
 UXBODaKC9buuDVkMNLKrygRaRLh0GV5ouqIWGCqfqRWHWU2y9//2KIo2mSmWDziGDaga
 VJKu+Cm0RO2BNzCKW5IKhEuISMd9FwrteRgCakO3Mlrvs7s2AQT0cBWnrjl3Wy7v3NKX
 JvykKlnVVTWDD9AvR285t+5WiynDcPku6Z10kb8m2ZDkI4AHtUXxjb4Gx8t6Ov6bkcqW
 m7gs5YR34pupFVcD5TyV8/ee9N6opSGOvWCvciILH+tNuYb1msDcIia2yvZ5z1vQhMG0
 MAXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692378406; x=1692983206;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=O26ekUbnan6COPK5CGh1dJjhM3LVc/JCIxmvuuEG6P0=;
 b=W3mJXwNhepVZ1UNTybr8UxWu9nhYXYralhAgu2vu4G75DVErOaCCWWgeYadd8mW4+o
 XJ6FH+m1VrbnNdQRDT5iwWPLERYMdUyGi7AVRpxNZjs1WIFQ9wkbdnARFopDILyHR6Og
 G++ZwxCt0JZECQBdSwtrQJWOREfC0Rg2fjd5hdgO7QNx9pQtKPk5LfBD+FSvauSWvyzi
 l6gpKfonUu+1ukR1scIkbTHuhOMSM9z9XKLCOT7cZpjtVVLgJWnsJ13MIt/QEg3LRvDq
 9SVQxzepgPjSGCr/irFN4Bg6ViusFc6EGd4/Bqj7NeexJxnv5cTLO6SXSgazriXpHyVa
 D4Wg==
X-Gm-Message-State: AOJu0YwjrmwGq6D9nxRNGHqIByIoF3Wlv+ZZONBzBclrtnW7zBYdSNzM
 E3HqKkD698okdkoug6C3p3xouuqrGPoLtDRjdwc=
X-Google-Smtp-Source: AGHT+IEgqYLWzRVRh7N2jo1aP3A8mdkDgqqK23Wxc2+Joa2A2PDQjuzPKte/3Ju+hFjXdBz3j0l0LA==
X-Received: by 2002:a2e:a4ae:0:b0:2b9:cb73:9a90 with SMTP id
 g14-20020a2ea4ae000000b002b9cb739a90mr2369982ljm.11.1692378405500; 
 Fri, 18 Aug 2023 10:06:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 a24-20020a2e88d8000000b002b9bf5b071bsm527389ljk.20.2023.08.18.10.06.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Aug 2023 10:06:45 -0700 (PDT)
Date: Fri, 18 Aug 2023 12:04:32 -0500
From: Glenn Washburn <development@efficientek.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
Message-ID: <20230818120432.51290178@crass-HP-ZBook-15-G2>
In-Reply-To: <20230818163319.2163e521.olaf@aepfle.de>
References: <20230816095501.18368-1-olaf@aepfle.de>
 <20230816143343.324debe3@crass-HP-ZBook-15-G2>
 <20230817110044.238d7c1a.olaf@aepfle.de>
 <20230817151104.18331b6b@crass-HP-ZBook-15-G2>
 <20230818163319.2163e521.olaf@aepfle.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=development@efficientek.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gRnJpLCAxOCBBdWcgMjAyMyAxNjozMzoxOSArMDIwMApPbGFmIEhlcmluZyA8b2xhZkBhZXBm
bGUuZGU+IHdyb3RlOgoKPiBUaHUsIDE3IEF1ZyAyMDIzIDE1OjIxOjQ0IC0wNTAwIEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ogo+IAo+ID4gT24gVGh1LCAxNyBB
dWcgMjAyMyAxMTowMDo0NCArMDIwMAo+ID4gT2xhZiBIZXJpbmcgPG9sYWZAYWVwZmxlLmRlPiB3
cm90ZToKPiA+ID4gSXQgaXMgdGhlIHJlc3VsdCBvZiBteSBhdHRlbXB0IHRvIGJ1aWxkIGp1c3Qg
dGhlIHJlcXVpcmVkIGJpbmFyaWVzLCB3aXRob3V0IGRvY3MuCj4gPiA+IEkgY2FtZSB1cCB3aXRo
IHRoaXM6Cj4gPiA+ICAgZ2l0IGNsZWFuIC1kZmZ4Cj4gPiA+ICAgYmFzaCBib290c3RyYXAKPiA+
ID4gICBta2RpciAuYgo+ID4gPiAgIGNkIC5iCj4gPiA+ICAgLi4vY29uZmlndXJlIFtvcHRpb25z
XQo+ID4gPiAgIG1ha2UgY2hlY2sKPiA+ID4gICBtYWtlIC1DIGdydWItY29yZSBpbnN0YWxsLXBs
YXRmb3JtREFUQSBpbnN0YWxsLXBsYXRmb3JtUFJPR1JBTVMgIAo+ID4gQW5kIHRoaXMgYXZvaWRz
IHRoZSBjb21waWxlIGVycm9yIGZvciBzdGFydHVwX3Jhdy5TPwo+IAo+IE5vLCB0aGUgb3RoZXIg
d2F5IGFyb3VuZDogdGhpcyB0cmlnZ2VycyBpdC4gUHJldmlvdXNseSBJIGhhZCBhIHNpbXBsZSAn
bWFrZScsCj4gZm9sbG93ZWQgYnkgdGhlIGluc3RhbGwgdGFyZ2V0cyBzaG93biBhYm92ZS4gVGhp
cyBidWlsZHMgYWxsIGRlcGVuZGVuY2llcywKPiBhbmQgYWxzbyB0aGUgZG9jIHRhcmdldC4gVG8g
Z2V0IHJpZCBvZiB0aGUgZG9jIHRhcmdldCwgSSB3YXMgdW5kZXIgdGhlCj4gYXNzdW1wdGlvbiB0
aGF0IGluc3RhbGwtc29tZXRoaW5nIGFscmVhZHkgaGFzIHByb3BlciBkZXBlbmRlbmNpZXMsIGJ1
dCBvbmx5Cj4gYSBzdWJzZXQgaXMgYnVpbHQuIGdudWxpYi5hIHdhcyBtaXNzaW5nLCBhbmQgbGlr
ZWx5IG90aGVycy4gSSBkaWQgbm90IGRpZyBkZWVwLgo+ICAKPiA+ID4gQnV0IHRoaW5raW5nIGZ1
cnRoZXIgYWJvdXQgaXQsIGFuZCBhcyBvdGhlcnMgaGF2ZSBub3RlZCwgdGhlIHJlYWwgZml4IHdv
dWxkCj4gPiA+IGJlIHRvIHdhZGUgdGhyb3VnaCBhbGwgdGFyZ2V0cyBhbmQgZXhwcmVzcyB0aGVp
ciBkZXBlbmRlbmNpZXMgcHJvcGVybHkuICAKPiA+IAo+ID4gV2hhdCB2ZXJzaW9uIG9mIGF1dG9t
YWtlIGFyZSB5b3UgdXNpbmc/IEknbSBvbiAxLjE2LjMtMiBmcm9tIERlYmlhbiAxMS4KPiA+IHJz
X2RlY29kZXIuaCBpcyBlbmRpbmcgdXAgaW4gQlVJTFRfU09VUkNFUywgc28gaXQgc2hvdWxkIGdl
dCBidWlsdAo+ID4gYmVmb3JlIGFueXRoaW5nIGlzIGNvbXBpbGVkLiBDYW4geW91IGNoZWNrICw/
IEZvciBtZQo+ID4gcnNfZGVjb2Rlci5oIGlzIGluY2x1ZGVkIHZpYSBhIGZldyBsZXZlbHMgb2Yg
dmFyaWFibGUgZXhwYW5zaW9uLCBzbyBpdAo+ID4gd29uJ3QgYmUgbGl0ZXJhbGx5IGluIHRoZSBk
ZWZpbml0aW9uIG9mIEJVSUxUX1NPVVJDRVMuIEknbSB3b25kZXJpbmcgaWYKPiA+IG1heWJlIHlv
dSdyZSB1c2luZyBhbiBvbGRlciB2ZXJzaW9uIG9mIGF1dG9tYWtlIHdpdGggYSBidWcuCj4gCj4g
SSBoYXZlIHNlZW4gaXQgd2l0aCBhdXRvbWFrZSAxLjE1LjEgYW5kIDEuMTYuNS4gCj4gIm5vZGlz
dF9sem1hX2RlY29tcHJlc3NfaW1hZ2VfU09VUkNFUyIgc2hvdWxkIGJlIHBhcnQgb2YgIkJVSUxU
X1NPVVJDRVMiLAo+IHZpYSAiYW1fX2FwcGVuZF82MjMyIi4gQnV0IGFub3RoZXIgbG9jYWwgYnVp
bGQsIHdpdGhvdXQgdGhpcyBjaGFuZ2UsIGRvZXMKPiBpbmRlZWQgZmFpbC4gVGhlICdjaGVjaycg
dGFyZ2V0IGRvZXMgaGF2ZSAiQlVJTFRfU09VUkNFUyIgYXMgZGVwZW5kZW5jeSwKPiBub3Qgc3Vy
ZSB3aHkgaXQgZG9lcyBub3QgYnVpbGQgdGhlIHRhcmdldC4KPiAKPiBXaXRoIHNvbWUgZGVidWcs
IHRoZSBjb250ZW50IGR1cmluZyAnbWFrZSBjaGVjaycgaXMganVzdDoKPiBCVUlMVF9TT1VSQ0VT
IGdydWJfZnN0ZXN0X2luaXQuYyBncnViX3NjcmlwdC50YWIuYyBncnViX3NjcmlwdC50YWIuaCBn
cnViX3NjcmlwdC55eS5jIGdydWJfc2NyaXB0Lnl5LmggbGliZ3J1Yl9hX2luaXQuYwo+IAo+IEFu
ZCB0aGUgcmVhbCByZWFzb24gaXMgYW4gaW5jb3JyZWN0IGludm9jYXRpb24gb2YgbWFrZToKPiAn
bWFrZSBjaGVjaycgd29ya3MgaW4gdGhlIHRvcGxldmVsLCB3aGlsZSAnbWFrZSAtQyBncnViLWNv
cmUgaW5zdGFsbC1zb21ldGhpbmcnCj4gd29ya3MgaW4gdGhlIGdpdmVuIGRpcmVjdG9yeS4gU28g
Zm9yIG1lIHRoZSBmaXggKHRvIGF2b2lkIHRoZSBkb2NzIHRhcmdldCkgaXM6Cj4gICBtYWtlIGNo
ZWNrCj4gICBtYWtlIC1DIGdydWItY29yZSBjaGVjawo+ICAgbWFrZSAtQyBncnViLWNvcmUgaW5z
dGFsbC1wbGF0Zm9ybURBVEEgaW5zdGFsbC1wbGF0Zm9ybVBST0dSQU1TCj4gCj4gU29ycnkgZm9y
IHRoZSBub2lzZS4KCk9rLCBJIHNlZSBub3cgdGhlIGlzc3VlLiAiQSBzb3VyY2UgZmlsZSBsaXN0
ZWQgaW4gQlVJTFRfU09VUkNFUyBpcyBtYWRlCndoZW4g4oCYbWFrZSBhbGzigJksIOKAmG1ha2Ug
Y2hlY2vigJksIOKAmG1ha2UgaW5zdGFsbOKAmSwg4oCYbWFrZSBpbnN0YWxsLWV4ZWPigJkgKG9y
Cm1ha2UgZGlzdCkgaXMgcnVuLCBiZWZvcmUgb3RoZXIgdGFyZ2V0cyBhcmUgcHJvY2Vzc2VkIlsx
XS4gVGhpcyBpcyB3aHkKdGhlIHByZXZpb3VzIHdhcyBmYWlsaW5nIGFuZCB0aGlzIG9uZSBub3cg
d29ya3MgKGllLiBtYWtlIGNoZWNrIHVzZXMKQlVJTFRfU09VUkNFUyB3aGlsZSB0aGUgb3RoZXIg
dGFyZ2V0cyBkbyBub3QpLgoKR2xlbm4KClsxXSBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJl
L2F1dG9tYWtlL21hbnVhbC9odG1sX25vZGUvU291cmNlcy5odG1sCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
