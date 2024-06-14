Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8FA3C27C77
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 17:27:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIAhF-0005bA-I8; Fri, 14 Jun 2024 13:26:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sIAhD-0005aT-51
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:26:39 -0400
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sIAhB-0006Cl-6x
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:26:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718385995; x=1718990795; i=scdbackup@gmx.net;
 bh=yqqIwDfSgg1JUQ/afT3X4j0L00dEgaJ+EJ0yLgpMhyI=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=f7pv9Jtf1sCL1uIc3xUXGne+Jrp82CXWpXb1JbSdXSx7TFIi2w8oxManLXk8nbRM
 P5tBWMh0yvGpdlL7WfksMFlIYscVvVKavs548ctjkmlGDMd6NvELW5XADI5VS2wRT
 ICgIfzIWkA3878yqLy7+CUy0YNfzLwNP81MUYNVv4aaPLf4I4ue0WYwd5CSE5d341
 IuxgtCvCqE6fDrZ8UIGrownhkhoaMeFaIYl3A6tAeFvSf1ICUleDAAzeJQ94xXcjg
 G7Lt/qxy8Yvv3Sx97QAxdmYfgs2ysDDfwh24LESz2s9Kd6JXUA49w7YMM92YCcWEF
 Ga0CwzNLidYMTrGCJQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MAwbz-1s7P3y1SeH-00D8s6 for <grub-devel@gnu.org>; Fri, 14 Jun 2024 19:26:35
 +0200
Date: Fri, 14 Jun 2024 19:27:09 +0200
To: grub-devel@gnu.org
Subject: [Solved] Re: How to test the git clone without "make install" ?
References: <CAEaD8JNdTJsB_VQQDKueZ8JC9xpp5JVSG0KEsw-pr0v8dakUFg@mail.gmail.com>
In-Reply-To: <CAEaD8JNdTJsB_VQQDKueZ8JC9xpp5JVSG0KEsw-pr0v8dakUFg@mail.gmail.com>
Message-Id: <9414315184721761826@scdbackup.webframe.org>
X-Provags-ID: V03:K1:cYd3DUlPVFTGW8GDglNmchG0xYJOz6/QATuCxGIZd9ol+lSFSum
 yI1I3v2TvyviH94dB7QjO5Fha47BnlZiEPobBnbMeAS16l1Tb+NQbeoqNVzCb9TzIoWwk/L
 jPCTq19p+XmcSA3CGYFMnmArb44kb9iGip/XFk8X1f64NOMKYEQKv50xbSSV43y0lIe+lXa
 PAA44s3mcb69hqDGptbrQ==
UI-OutboundReport: notjunk:1;M01:P0:CYIXHPcUdJw=;WAmV9oGeEqk/gQ5jGfFtQr2ZkeK
 obVFYjFFT9zEzIz5NT56lC2SB/l0tcR+EI7kX56D8OFzVhLvSfYuHdd9jikmM2QvkF/9Tpqu8
 yyFh6aGKSarbdQM8Y4LqnSzfFe2bl9fFg+n5NWpkXqbfdb2ktKY8Baj8PgfIbqA7PtNKNare8
 ERzAB711C5FVaa6UzGvlVvTfmsRcPpN9MSeWKqDqbeEaLeZhDtHLp8oReJEzOcGcD75UBt6nr
 8XJBOY7Ogb0TCKZaUST1MHULedilTi3cK0OxCn6NYAGTYmMCY/BRJI8Fzz3LRJACsZ0BJgXwb
 sHJdTV4MXfmiIms1ewUfmz9py7OUDX3PAu01QTdbApqgER2kTfhYcvilJ80LF+zbIsGoRwfko
 CrB3knzks01RVW9/Q7HsLJd/CLG7TAFS86aKFOvbpwIAWbEgeQ7An9dFd0zjcUI5pwjHdgxFQ
 wWtUQcZDE5c+ffxWpNRNbK6z7q7Q5FKRgEi8pLzwcb3I4TdKtaicNLJQvfUdzLAN1ALSl3vK9
 K4Kfb+IHYFHz5edUGMlgePNWttgwjm0y5ukQwgIFTItvpoo227lS8yNF+qtU48UvRcB6g5o+H
 vdHsYSpfOBeapgE/GZSDHMjOvK/nWFXsp1Wl6uJuQWXDj1f/qF23uwb/pohIPs8d8b+x6WXtG
 4UYWxwLTSYmDIxSOhk/uVqHshe01RL1tCVtG8FqKPKablBz5basZ/VCIIUzkKR2QNxbV+HPSb
 cqu4zYANjwcU0GlLSWd/xEb8sRSGuLCqIS/B1vyEpWGBZ8bx+PsN+3xWXlLdU6F7+d9JnNRCH
 rjY4GDmSB7A5VwKNyK1ZR4t4SxbLvWtSrwPj18NG1J880wRYAIb//0j1bOKxkL5StMpqfLtkw
 iIreqzMMOwvS5BxMGNie+rQ5kzzIk61TGvZs=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpNYXhpbWlsaWFuIFN0ZW5kbGVyIHdyb3RlOgo+IHRvIGtlZXAgdGhlIGhvc3QgaW5zdGFs
bGF0aW9uIGNsZWFuLCBJIHdvdWxkIHByb2JhYmx5IHVzZSBhIGNvbnRhaW5lci4KClllcywgYSB2
aXJ0dWFsIG1hY2hpbmUgY2FtZSB0byBteSBtaW5kLiBFYXN5IHRvIGNsb25lIGFuZCB0byBkaXNw
b3NlLgpCdXQgdGhlcmUgbXVzdCBiZSBzb21lIGJldHRlciB3YXkgdG8gdGVzdCBhIHV0aWxpdHkg
YnVpbHQgZnJvbSBnaXQKaW5kZXBlbmRlbmx5IG9mIHN5c3RlbXdpZGUgZGlyZWN0b3JpZXMuCgoK
VmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gU2V0IHBrZ2RhdGFkaXIgZW52
aXJvbm1lbnTCoHZhcmlhYmxlCgpBaHVtIC4uLgogIHJtIC91c3IvbG9jYWwvc2hhcmUvZ3J1Ygog
IHBrZ2RhdGFkaXI9LiAuL2dydWItbWtyZXNjdWUgLW8gL2R2ZGJ1ZmZlci90ZXN0Lmlzbwp5aWVs
ZHMgaW5kZWVkIGFuIElTTyB3aXRoIEVGSSBib290IGVxdWlwbWVudC4KCkJ1dCB3aGF0IHRvIGRv
IGFib3V0IC91c3IvbG9jYWwvbGliL2dydWIgPwpJIGZvdW5kIG9wdGlvbiAtZCBtZWFud2hpbGUu
IEFmdGVyIHNvbWUgZm9ydGggYW5kIGJhY2sgaSBjYW1lIHRvCgoKICBwa2dkYXRhZGlyPS4gLi9n
cnViLW1rcmVzY3VlIC1vIC9kdmRidWZmZXIvdGVzdC5pc28gLWQgLi9ncnViLWNvcmUKCgp3aGlj
aCB0byBteSBzdXJwcmlzZSBjcmVhdGVzIGFuIElTTyB3aXRoIGJvb3QgZXF1aXBtZW50IGZvciBs
ZWdhY3kgQklPUzoKCiAgJCB4b3JyaXNvIC1pbmRldiAvZHZkYnVmZmVyL3Rlc3QuaXNvIC1yZXBv
cnRfZWxfdG9yaXRvIHBsYWluIC1yZXBvcnRfc3lzdGVtX2FyZWEgcGxhaW4KICAuLi4KICBFbCBU
b3JpdG8gaW1hZ2VzICAgOiAgIE4gIFBsdGYgIEIgICBFbXVsICBMZF9zZWcgIEhkcHQgIExkc2l6
ICAgICAgICAgTEJBCiAgRWwgVG9yaXRvIGJvb3QgaW1nIDogICAxICBCSU9TICB5ICAgbm9uZSAg
MHgwMDAwICAweDAwICAgICAgNCAgICAgICAgMTM5NwogIEVsIFRvcml0byBpbWcgcGF0aCA6ICAg
MSAgL2Jvb3QvZ3J1Yi9pMzg2LXBjL2VsdG9yaXRvLmltZwogIEVsIFRvcml0byBpbWcgb3B0cyA6
ICAgMSAgYm9vdC1pbmZvLXRhYmxlIGdydWIyLWJvb3QtaW5mbwogIC4uLgogIFN5c3RlbSBhcmVh
IHN1bW1hcnk6IE1CUiBwcm90ZWN0aXZlLW1zZG9zLWxhYmVsIGdydWIyLW1iciBjeWwtYWxpZ24t
b2ZmCiAgLi4uCiAgTUJSIHBhcnRpdGlvbiB0YWJsZTogICBOIFN0YXR1cyAgVHlwZSAgICAgICAg
U3RhcnQgICAgICAgQmxvY2tzCiAgTUJSIHBhcnRpdGlvbiAgICAgIDogICAxICAgMHg4MCAgMHhj
ZCAgICAgICAgICAgIDEgICAgICAgIDEzNzgzCgpXaGlsZSBpIHVzZWQgdGhlIERlYmlhbiBzeXN0
ZW0gZGlyZWN0b3JpZXMgaXQgd2FzIEVGSToKCiAgRWwgVG9yaXRvIGltYWdlcyAgIDogICBOICBQ
bHRmICBCICAgRW11bCAgTGRfc2VnICBIZHB0ICBMZHNpeiAgICAgICAgIExCQQogIEVsIFRvcml0
byBib290IGltZyA6ICAgMSAgVUVGSSAgeSAgIG5vbmUgIDB4MDAwMCAgMHgwMCAgIDU3NjAgICAg
ICAgICAgNTIKICBFbCBUb3JpdG8gaW1nIHBhdGggOiAgIDEgIC9lZmkuaW1nCiAgLi4uCiAgU3lz
dGVtIGFyZWEgc3VtbWFyeTogTUJSIHByb3RlY3RpdmUtbXNkb3MtbGFiZWwgY3lsLWFsaWduLW9m
ZiBHUFQgQVBNCiAgLi4uCiAgTUJSIHBhcnRpdGlvbiB0YWJsZTogICBOIFN0YXR1cyAgVHlwZSAg
ICAgICAgU3RhcnQgICAgICAgQmxvY2tzCiAgTUJSIHBhcnRpdGlvbiAgICAgIDogICAxICAgMHgw
MCAgMHhlZSAgICAgICAgICAgIDEgICAgICAgIDE4MDE1CiAgLi4uIGFuZCBhIEdQVCBhbmQgYW4g
QXBwbGUgUGFydGl0aW9uIE1hcCBmb3IgSEZTKyAuLi4KCgpTbyBpIHdpbGwgc3RhcnQgYSBuZXcg
dGhyZWFkIHdpdGggdGhlIHF1ZXN0aW9uOgogIEhvdyBkbyBpIGNvbnZpbmNlIHRoZSBnaXQgY2xv
bmUgdG8gcHJvZHVjZSBwcm9ncmFtcyBhbmQgSVNPIGZvciA2NCBiaXQKICBFRkkuCgoKSGF2ZSBh
IG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
