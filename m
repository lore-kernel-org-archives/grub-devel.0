Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 773A7CEBF9D
	for <grub-devel@archiver.kernel.org>; Fri, 27 Sep 2024 12:00:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1su9dI-0001Db-Nn; Fri, 27 Sep 2024 07:59:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1su9dH-0001DK-Sc
 for grub-devel@gnu.org; Fri, 27 Sep 2024 07:59:35 -0400
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1su9dF-0007TR-Uv
 for grub-devel@gnu.org; Fri, 27 Sep 2024 07:59:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1727438369; x=1728043169; i=scdbackup@gmx.net;
 bh=VIvNliQYA1zJYR27UsBuWfQtcVh59n88dndSrCZjVgQ=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=CZHAaKZHiHVLS4MeZ2JgwJI2T5uUZBG6AN1iDcD1yvmLpuHv96UKqRasv7H+yijb
 6JI4SOQBIuzSwf3yCWj2cNnyKZk56plEw1B09tUKjfE3+kXG0kC/+78RbL1nJSLel
 uBICXBj00PCiWJdI0/tb9MAKBarP6fhvmEQmICESemyUyOzjKlkheSbnNC3h/NZK3
 /14a33k8qVGu9s7uxsXD4qbCs51YaiVRA9fwcReOGJci+Eb3CAhjIDPwHGhnDKabA
 7U2ekGCeTjPqANXGoLRzuT8u0aSCV/+GT2XGWMe4CA8828FOytGY+rBjn0d+KcS4H
 GMdHjGdz0wK7O0mWhg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.239.3]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1N9dsb-1rpHOe3P2j-010K1d; Fri, 27 Sep 2024 13:59:29 +0200
Date: Fri, 27 Sep 2024 13:59:35 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
References: <20240926172105.6e769fdd@crass-HP-ZBook-15-G2>
In-Reply-To: <20240926172105.6e769fdd@crass-HP-ZBook-15-G2>
Message-Id: <8774307475739330099@scdbackup.webframe.org>
X-Provags-ID: V03:K1:Edn8G1Gu6U8iPKhOqKGyJ+i231fnyZK30VO+Xvbn+MyPIt1b6yh
 aSlKfhcE0E53syDXwz5PfycQzzGoyc8oP6u3R4bgoxvRqkr6RpjsZil2hPEdnqcv9hiLbFi
 bBfGs8QH9X38nXgekAoDjPemjlqaKeFDEsTd4Xvcurp5l1O4m/IO09+xoqoW51SMdfRE/BJ
 DI85B9n6RSb2hlq/mWpJw==
UI-OutboundReport: notjunk:1;M01:P0:nEP11iQKAUs=;L5086u5dKppwEM5VkxHiyIkYFNc
 XY8vOksR+KTA7Pq2uSInMKXeI737yUdiPJDZI3Qi2XBhUJa0PSBhG9lCtOgDf1tKoKmFJwpEs
 ZkP5jpV1UID7dBMA84bHtADFZo+qdcleZQJCu0ow1QFNt6qgm7XXjCN4YPTCeDVItQhrdO2Wd
 EQ140dQ/H8GGJkWjZag0mit3OrZwmoj8ijWhZmbCcfVOesqixg1tpo42uHM0TYyPc8ma9SvRr
 BsPpwLb30Po2mk7iRpIRLAHyHav7pMDOZci4SmRI4Vrkiupf+IZi13GaGXiHyzdKeL3lgSCtZ
 5EIIAeLOY5Ql1eyG8p7KjO0qQBGUsZUsoCw/ZcRCp18wJ7N9hQnQUElwn6/W6z9CIzOBCtSS1
 5tiP4OCV0QJHUtusrCdCjUq8bal/N5STPmD9GWBWWAh7aNYZTOuHCq+T6iQVzRrFgQqb419ir
 f3NBie3H4puGhH/0aqg3sexoaoGESSje9J+9heXoD/vipTtFshY64LLw5FalGyLR0QALLOvZx
 VrvgUGjoRQ4cNUcmeELUWiYKxFACM5YtB09JQLgXXfVWP+vxLulWn1/rlebaDqtC6q2jF84Gh
 JQlGw6G5DMNiG2hAgYTXcySPLAsH0HqWCIA6uc6hvO41gGZYuk2Wlt+6mTxz5RZTred4qNMrp
 xek2Tlifn+6lYNbIyXnBtBgy7mhanrJf1etVIsQZeyIFeXQKyRbbYIAt2KsKng9KoPLO7d8go
 TTJR2IiKCGp8LsFyqtz+utM5lDErHv6+DANf1CcmJjNFvE29NlCzDNPRqmCjgRBYorc4rOSWX
 t9KVTOeS5Tsv4df97s3FiwS71MjP79f/Kge11XCtfa4cB9E4uUe4ZtGltZ15tBEbzdBN+Dk2P
 rQLxwygiM/iouzw==
Received-SPF: pass client-ip=212.227.17.20; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpHbGVubiBXYXNoYnVybiB3cm90ZToKPiBbLi4uXSBncnViLXNoZWxsLWx1a3MtdGVzdGVy
IGNsZWFucyB1cCBhZnRlcgo+IGl0c2VsZiwgaWYgaXQgcmV0dXJucyBzdWNjZXNzLiBncnViX2Nt
ZF9jcnlwdG9tb3VudCBoYXMgYSB0ZXN0IHRoYXQKPiBleHBlY3RzIGZhaWx1cmUuIEJ1dCBncnVi
LXNoZWxsLWx1a3MtdGVzdGVyIGRvZXNuJ3Qga25vdyB0aGF0IHRoaXMgaXMKPiBhbiBleHBlY3Rl
ZCBmYWlsdXJlIGFuZCBzaG91bGQgY2xlYW51cCBhbmQgZ3J1Yl9jbWRfY3J5cHRvbW91bnQgZG9l
c24ndAo+IGV2ZXIgY2xlYW51cCBhZnRlciBncnViLXNoZWxsLWx1a3MtdGVzdGVyLiBQZXJoYXBz
Cj4gZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciBzaG91bGQgYmUgcGFzc2VkIGEgcGFyYW1ldGVyIHRv
IGluZGljYXRlCj4gZXhwZWN0ZWQgZmFpbHVyZSAoZWcuIC0teGZhaWwpLiBIYXZlIGFueSBvdGhl
ciBpZGVhcz8KCkkgYWdyZWUgdG8gdGhlIGlkZWEgb2YgYW4gb3B0aW9uIHRvIGludmVydCB0aGUg
ZWZmZWN0IG9mClsgIiRSRVQ6LTEiIC1lcSAwIF0gaW4gY2xlYW51cCgpIG9mIHRlc3RzL3V0aWwv
Z3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbiAuCgpBc3N1bWluZyB2YXJpYWJsZSAieGZhaWwiIGlz
IGJlIHNldCB0byBhIG5vbi1lbXB0eSBzdHJpbmcgZXhhY3RseSBpZgphcmd1bWVudCAiLS14ZmFp
bCIgaXMgZ2l2ZW4sIGknZCByZXBsYWNlOgoKICAgIGlmIFsgLXogIiRkZWJ1ZyIgXSAmJiBbICIk
e1JFVDotMX0iIC1lcSAwIF07IHRoZW4KICAgICAgICBybSAtcmYgIiRsdWtzdGVzdGRpciIgfHwg
OgogICAgZmkKCmJ5OgoKICAgIGlmIFsgLXogIiRkZWJ1ZyIgXTsgdGhlbgogICAgICAgIGlmIFsg
LW4gIiR4ZmFpbCIgXTsgdGhlbgogICAgICAgICAgICBpZiBbICIke1JFVDotMH0iIC1uZSAwIF07
IHRoZW4KICAgICAgICAgICAgICAgIHJtIC1yZiAiJGx1a3N0ZXN0ZGlyIiB8fCA6CiAgICAgICAg
ICAgIGZpCiAgICAgICAgZWxzZQogICAgICAgICAgICBpZiBbICIke1JFVDotMX0iIC1lcSAwIF07
IHRoZW4KICAgICAgICAgICAgICAgIHJtIC1yZiAiJGx1a3N0ZXN0ZGlyIiB8fCA6CiAgICAgICAg
ICAgIGZpCiAgICAgICAgZmkKICAgIGZpCgpFcXVpdmFsZW50LCBidXQgaGVhdmlseSBlY29ub21p
emluZyBvbiBsaW5lIGNvdW50IHdvdWxkIGJlOgoKICAgIGlmIFsgLXogIiRkZWJ1ZyIgXSAmJiBb
IC1uICIkeGZhaWwiIF0gJiYgWyAiJHtSRVQ6LTB9IiAtbmUgMCBdOyB0aGVuCiAgICAgICAgcm0g
LXJmICIkbHVrc3Rlc3RkaXIiIHx8IDoKICAgIGVsaWYgWyAteiAiJGRlYnVnIiBdICYmIFsgLXog
IiR4ZmFpbCIgXSAmJiBbICIke1JFVDotMX0iIC1lcSAwIF07IHRoZW4KICAgICAgICBybSAtcmYg
IiRsdWtzdGVzdGRpciIgfHwgOgogICAgZmkKCkkgdGVzdGVkIGJvdGggY29kZSBwaWVjZXMgaW4g
YSBkcnktcnVuIHNjcmlwdCB3aXRoIHRoZSAxMiB2YXJpYXRpb25zIG9mCmRlYnVnPXsiIiwgIjEi
fSAsIHhmYWlsPXsiIiwgIjEifSAsIFJFVD17dW5kZWZpbmVkLCAiMCIsICIxIn0gLgpEZWNpc2lv
biBmb3IgcmVtb3ZhbCBoYXBwZW5lZCBvbmx5IHdpdGg6CiAgKGRlYnVnPSIiLCB4ZmFpbD0iIiwg
UkVUPSIwIikKICAoZGVidWc9IiIsIHhmYWlsPSIxIiwgUkVUPSIxIikKClRoZSBmaXJzdCBjb2Rl
IHBlcmZvcm1zIGxlc3MgW10tZXhwcmVzc2lvbnMgYW5kIHNlZW1zIGNsZWFyZXIgdG8gbWUgYXQK
dGhlIHByaWNlIG9mIGRvdWJsZWQgbGluZSBjb3VudC4KCgpIYXZlIGEgbmljZSBkYXkgOikKClRo
b21hcwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
