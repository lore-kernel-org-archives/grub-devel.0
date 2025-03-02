Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A99CC19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 08:09:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toeNy-0007Ya-2t; Sun, 02 Mar 2025 03:09:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1toeNu-0007Y7-97
 for grub-devel@gnu.org; Sun, 02 Mar 2025 03:09:15 -0500
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1toeNr-00034m-Rg
 for grub-devel@gnu.org; Sun, 02 Mar 2025 03:09:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1740902948; x=1741507748; i=scdbackup@gmx.net;
 bh=PDJ7Y78N7lXELc4nLkhWVt8fPNwT3KKJ9CSnNmq6k1s=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=TraL6dkWSfWKtG8+TxUvwldWxf71AsEg6vrTKQjZxtp3vhpnd0qs/MZihMs0WvPF
 973lNtcNAxep5siGDTGvF/MBSyNs10Kkr5dFhbduL/9o8LbaJ/XFRBU5zfTRSr3Op
 kHF8KKfUP3meVtyJBvGehPLZtXtHfbnUpkYDBjLejaCA/kM66TiFZ8wpaY8+6vDX/
 yF0n3jay/0y9RU7IrbY3y4WNl02lrmt6mORydcceY2pOCuaAEgOMKSDtTRnCkuYLh
 RQtXOdI58Sy7KjRUtqIc/jx64FphW1JDxch40KTnrC5qGNl8oWrk0iQ5sypscysmp
 SGKmRytcMCuR9Lhfsw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.171.113]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MIx3C-1tZsQI2txq-00Xo8t; Sun, 02 Mar 2025 09:09:08 +0100
Date: Sun, 02 Mar 2025 09:09:49 +0100
To: grub-devel@gnu.org
Subject: Re: [SECURITY PATCH 18/73] fs/ntfs: Implement attribute verification
References: <20250301164313.6c2d185f@crass-HP-ZBook-15-G2>
In-Reply-To: <20250301164313.6c2d185f@crass-HP-ZBook-15-G2>
Message-Id: <6169325138801793674@scdbackup.webframe.org>
X-Provags-ID: V03:K1:aqgVNeMx0M06SlLM3nY/xLvImlZd3PBNlvkmszoH/oqJ2tekAAQ
 iwvNQ82AVC45hHmePqigjJHJHNJXfGm8MZknfO4inQbt2+1ZDF9A5Czg7qQGUezQF9gopdC
 hkgru+aOGgbpM8YqmZk9hUb48QcQRmurjvA1+TlhAx132B+UXpvNFppKKwG6K0G2IQymg06
 Eabr7Nv6+yxSMvELXDRoA==
UI-OutboundReport: notjunk:1;M01:P0:XslDu1rbaWk=;ur5DHhmjIYE+kiKS41TyZUgE6iI
 ZX50vh8gDUW37P+NmuwcdmuSnxJxWY67fI+idA7fGlugXZijGtKWmMbWVirLAcZ4H6umHuYJ5
 DXSBdPjSOw7WmGg2/84it/Cs8ttRD/mi/D4PHB5awguR7XSHjwPkXiPbhCCsBWRUVyBByYuZe
 bsTIs4ZtmTN+zt0qonTIyRLFZmB7WtjuUfmnSYibSSpk9mJ8DlOsryf7fnntakgXOtz2BjFHJ
 o8jL72sjmW+TdayeAHR8yGK9BFiqdEjH9wDHRBmY7AsqbVEMCK2/Ai0toDFF0aZ0jglr4TDa5
 jG/egU5acDfeH0pJ7+6cqa9rzih2BJvxflfvvZsNMo+w4ZNETHEpMTkm2Y3QLW+FcItfHfqkW
 GMmpmPZVGgA6t0KptsOzlser0Us8cHyZTooxr8SD7sDEH1UOXW5VOebBOp7o8ncuyGnwdLi9m
 kmr0iUlCPMRZseegTvaIiMNrQglE2vTHDLEBYAkc9j/liApW/NglG89V+0xeBbtAcag5Kb5DI
 swTtRvPZR8o9ZWEfs4d418Pn3vWLPZ1XvPVdi5I9Mup1GY57ZCMhvxmsOQFaV3ODVEv0M7YDI
 DdrU2wJWdzY3woxisd7sH3YAR7HZkJuY/lPiqoVVRfv2jzqLnMIMOD1/svDd4UTCLl5UQE1AY
 OV2Us9MV6hzf+E3WsqMjSBk8ljs3EaN/DD4lonMYW4W1MDy3V2V+2XJ7Fh84ZPv87YYZbC0cN
 kWcgH5oI5Jrn3tywn6BQsC+GthiBzAJhm80c1HWSi9Y9Y1h+a8h7p7qYoXGqC9RFDxxihCerN
 A6Ax5NGBhvJWLwAYL6Q/L/BbgrmOBZiJ5Mp8Cwv7Q5H2FULGIDMvFUikA6IF1BMvWvq5rmQR0
 VI2fCK1aJhxt8A09j+1puFdwrAqJMV7YkA/0a133X2BtSsseGSnnkuL1i1wBuihYspATQbKMr
 ijm2NoKtOnVPNHrwopEI5RS5Pl+Z4JJiovcSpr6e79Fcvsc9SXy+XUrENoyLeL+Ews9SBGLTj
 EHjP2+wPg34f1gHSZfTdFkrQsG+CfBMylYGv5kxh6s6AZg86ZpAnm/kOP96Bb+ruEJlWkuIKs
 LkHEd7uAUyDg+W4tDFHGyMOpa5SpNY7AP3EpZn2qn1zVAPdjiQwdLi6gHi1nWmFlIm1y1mNTP
 4oKeBAtPmXvGzP7X1g+xWL1QVE5yQLyFRTUG3nC4w1TD6pCK6NbOqQqjyoZ3G9zh+OWZItz/M
 0Tu/0rCCAz3fhPbe2Z7P6g2r13+wc/aAxYll2KtBnu5aXovKa9ZmGCDpiTYb/ubytFbhnALZy
 JNqTeem8DK22FfFqGCoGKiRqTl8/RKleUF1SLrBRxPWWVTNYQK/2ylTD+88y+aXGkahC//ZsK
 y+WSGa6h4jhQivos3rkXQ5s6ueW49LQA1JvujsEmzqfJA4JxMsC5+IFzcrFh8zDCuoZgZm/1d
 BihfVwxs+4xHBrGF1hHG6KsUIXOU=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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

SGksCgpHbGVubiBXYXNoYnVybiB3cm90ZToKPiBTZWVtcyBsaWtlIHJ1bm5pbmcgdGhlbSB0aGUg
dGVzdHMgYmVmb3JlCj4gY29tbWl0dGluZyBsYXJnZSBwYXRjaCBzZXJpZXMsIGxpa2UgdGhpcyBz
ZWN1cml0eSB1cGRhdGUsIG1pZ2h0IGJlIGEKPiBnb29kIGlkZWEuCgpJIHRoaW5rIHRoYXQgYW55
IGNoYW5nZSBvZiB0aGUgZmlsZXN5c3RlbSBjb2RlIHNob3VsZCBiZSB0ZXN0ZWQgYXMKbXVjaCBh
cyBwb3NzaWJsZS4KQnV0IGl0IGlzIHF1aXRlIHNvbWUgaHVyZGxlIHRoYXQgc29tZSBvZiB0aGUg
dGVzdHMgbmVlZCB0byBiZSBydW4gYXMKc3VwZXJ1c2VyLiBMZWFraW5nIHRlbXBvcmFyeSBmaWxl
cyBmdXJ0aGVyIHJlZHVjZXMgdGhlIGFwcGVhbC4KCkkgd29uZGVyIHdoYXQgaGFwcGVuZWQgdG8g
dGhlIGZpeGVzIGZvciB0aGUgZmlsZSBsZWFrcyBvZgpncnViX2NtZF9jcnlwdG9tb3VudCB3aGlj
aCB3ZSBkaXNjdXNzZWQgaW4KICBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dy
dWItZGV2ZWwvMjAyNC0wOS9tc2cwMDIyMi5odG1sCmFuZCBmb2xsb3ctdXBzLiBUaGUgZGlzY3Vz
c2lvbiB3ZW50IG9uIHVudGlsCiAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9n
cnViLWRldmVsLzIwMjQtMTAvbXNnMDAwNTQuaHRtbApJIGZhaWwgdG8gc2VlICJncnViX2NtZF9j
cnlwdG9tb3VudCIgaW4gZ2l0IGxvZyBzaW5jZSBvY3RvYmVyIDIwMjQKb3IgYSBjb21taXQgYnkg
R2xlbm4gV2FzaGJ1cm4gd2hpY2ggd291bGQgYWRkcmVzcyB0aGlzIGlzc3VlLgoKV2FzIHRoZXJl
IGEgcHJvYmxlbSBmb3VuZCBvZiB3aGljaCBpIGFtIG5vdCBhd2FyZSA/CgoKSGF2ZSBhIG5pY2Ug
ZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
