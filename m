Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB6D4C021B8
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 09:56:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpP0B-0004pU-6K; Tue, 04 Mar 2025 04:55:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1tpP02-0004od-Gp
 for grub-devel@gnu.org; Tue, 04 Mar 2025 04:55:45 -0500
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1tpOzw-0005Ua-7M
 for grub-devel@gnu.org; Tue, 04 Mar 2025 04:55:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1741082129; x=1741686929; i=scdbackup@gmx.net;
 bh=30hJYSLSa5zoW64iYKQj+x/Zjl4CW/Bti+fRyo60Tgc=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=H/E8HTGePmdNLgFrKc11cMYOjEgOL3biAqXKlCNCl5T5hLHpCw3jDv1KwCqTUEfF
 EQUIhVU8yfXXRj6liqLeqcG9b1SxdSZFeY8pUkGBKXAQIIkrYSBeZxBnVJcHcVp9E
 c0vCma5Ae13xuwNNyP01Zd75YbXRhyA5L+ksbtlS1lz4aK81+1fwmgJv2ojnoyNqz
 wkj5rJpBjgimul9VWHk1Qu0/IGodbUy4FJeu6ljAWeFS41Swhx7DmRrJgb2ec8XOH
 kjT0LJWgcQokvjHMDLBvfYIYHQPTCunCxrDakiT/wqI6uFF5d5CDrzNVGE3pdJsnd
 PrIJUCbjnqJz7HNVcw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.171.113]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MmlXA-1tNFG31Ssg-00pt3b; Tue, 04 Mar 2025 10:55:29 +0100
Date: Tue, 04 Mar 2025 10:56:15 +0100
To: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/6] Various test fixes proposed by Thomas Schmitt
References: <cover.1740988397.git.development@efficientek.com>
In-Reply-To: <cover.1740988397.git.development@efficientek.com>
Message-Id: <18811325313795624465@scdbackup.webframe.org>
X-Provags-ID: V03:K1:vW8LG3GYDZQgcBxvft3N138sUH7eBWkFD4TVUHZv75bEvEgbx4t
 AKzS80HpHuUTacT9ebOjA+YtWCfQZHZocaD+2pIpfOih1+AqXDh3PKTWZ78D2J5fTYucbqM
 gLJLlphR2NUutegNQVBH5iLMbvNpn8LZE08xcUK8WSPfTA3QustxlIuR9eatBsdvUcPBwTL
 1/YcLKgie3HoA65uCMArA==
UI-OutboundReport: notjunk:1;M01:P0:GppCZgHAF6o=;ufb2G9kFeVlVUJMuUuSE+aBfgP+
 QiPg5mQUJqZjVIDrPU6U1f11X++XcZHguwDrj0UwfLT+qQwxUB/zHBaVslEbiwjmV+h+rHGIa
 cFbZBEPv1yhwgizUHfj8SKm2DQq6PV7NQciNaQI5GwTLQgVWSe96D9vZ2hazObRrei5lJEAV2
 WgWjnOERrTdy7EsSDZfGtAZZlKaLjaTBZlkGtQ7LRgdK02C9LG7R66HauK1buGWHtQ+NpobUA
 AzWdt5oASInOyKWnySqy+k8dt4ZfnrZLAfNe20zPSeiTZA5guVW+VTCRdfrSnBne5VHYI/nUC
 dTT7NTaPUbg0vzJOCqRMxPseRqDaMdyy/GyePvEUEQZzvziX3Dydu3rCgTjsphvB6AXdejjDZ
 mDn3u5MCb5CsRdWgPO8IhvWmDlUFAEaKHzOu0vNKGvOQhoUXpLptSW/PJubudl6rtHnt3W3x0
 7mrkrLYVBzdPU1HEQ32tPsUPt9bINaNnX/ScIv15XURgzcEvlhWTKr0vaJ01TzULzXhNqfP14
 99Ir6/pHKQSsx9XR/lQKnG7uyYovw/EKxzmXgq8mJ+VHXBCpCrpDiS+dl1ddsfKYRemugRCqw
 Exb1kzc8Ivz45Ct8cY/KpdS78L2Knc21wmFhnF3nFCsL3Ed+JGPP41QSn6qcv0MkUGluTS/ks
 X/i0F0AXGcQLwrfbYlRxQtBxq4V5aymzoZqRNhehgDzrPA1zXKtoLe/Zl1TYOGD9Vo1M6Xm21
 pT+4M/2oJG0dN5fD1XrGE1spBG4EO4oF0SsZOFUq8st6jso6QoBM7UK3CcUSRkjmlWDA5faZd
 GTe1kB/cjhXRulmJK/HZmlh1Pc9hw3z8RC1GmI5hzk+Dow8CFp4oPA0okdJglL7PDf83JBocW
 VW4MhQ1JWsZaRzuzvNmYaQqot/1RHbfNsfo5FzTqPUVt41CpFM48Cf66y+/vRuyb2XlDoK9Bp
 0245+y4/bF+MNdzIgi4knH8G7GER0Asx/ko4oqMv5+c+VljyysjzMS+ELJ+kZZp+2fC/+nqyP
 8sNbCN41d7RnBKuH4uzbsACuPaaM94+QDaDxlyozHA5+rrV3tXz+jmZNDze6MCRFJBnVR9uNF
 RvzT0Lmwe+9YoJXm1FkqfBIOozB0EmuXtq5rmm3mOGCoZhNzyVOEalbT5TpyEEfV1hNFsLVjx
 LTXy0HCHtPi5AkQ5rzyLDwowySK1mIUrC9GfRQ2n0AYQkD2DkFc3GnFCr3IVX9jBP4nsoDgbh
 UCC+rhq2kmVsf+dk+vX3pxomPaVTNo4BRsqHQs7WQRMumALa7ApxZE4UhhhW60WsW+MxexI0l
 s9KCi4YlxqkUQpUBjP+8JDVX9NGf9Isb0GSEsM3j+fO2OqU05NxWhxxBbPanLXt66xIa9HI+M
 xkYLnzTNGAbRmuobtDwPWJvJrDHx2jZSs8VWdBNxf3IURPqC48VxWEi8/1U+vBD9quo1MVHg7
 t7WbbLwcfPRj0LjzhFPlpHX3pQLI=
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SGksCgpUZXN0ZWQtYnk6IFRob21hcyBTY2htaXR0IDxzY2RiYWNrdXBAZ214Lm5ldD4KCndpdGgg
cmVtYWluaW5nIHVucmVsYXRlZCBwcm9ibGVtcy4KCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tClRlc3QgZGV0YWls
czoKClRoZSBwYXRjaCBzZXJpZXMgYXBwbGllZCBieSAiZ2l0IGFtIiB3aXRob3V0IHByb2JsZW1z
IHRvIGEgYnJhbmNoIGNsb25lZApmcm9tIGZyZXNobHkgcHVsbGVkICJtYXN0ZXIiLgoKICBtYWtl
IGNoZWNrIFRFU1RTPWdydWJfY21kX2NyeXB0b21vdW50Cgpwcm9kdWNlcwoKICAjIFBBU1M6ICAx
CgpObyByZW1haW5pbmcgZmlsZXMgZnJvbSB0aGF0IHJ1biBhcmUgdG8gc2VlIGluIC8gYW5kIC90
bXAuCkR1cmluZyB0aGUgIm1ha2UgY2hlY2siIGkgY291bGQgc2VlIGZpbGVzIGFwcGVhciBhbmQg
dmFuaXNoIGluIC90bXAuCgoKVGhlbiBpIHJhbiB0aGUgZnVsbCAibWFrZSBjaGVjayIgKHdoaWNo
IGxhc3RzIHJlYWxseSBsb25nIG9uIGEgNCBHSHoKWGVvbiB3aXRoICJ0b3AiIHJlcG9ydGluZyB0
aGUgc3lzdGVtIGJlaW5nIG1vc3RseSBpZGxlKS4KClRoZXNlIGZhaWx1cmVzIGRpZCBub3QgaGFw
cGVuIGluIGp1bmUgMjAyNCwgd2hlbiBpIHJhbiAibWFrZSBjaGVjayI6CgogIEZBSUw6IG50ZnNf
dGVzdAogIEZBSUw6IHpmc190ZXN0CgpPdGhlciBmYWlsdXJlcyB3aGljaCBpIGFscmVhZHkgaGFk
IGluIDIwMjQgYXJlOgoKICBGQUlMOiBoZnNfdGVzdAogIEZBSUw6IGx1a3MxX3Rlc3QKICBGQUlM
OiBsdWtzMl90ZXN0CiAgRkFJTDogZ3J1Yl9mdW5jX3Rlc3QKClNvbWUgdGVzdHMgd2hpY2ggZmFp
bGVkIGluIDIwMjQgYnV0IGRvbid0IGFueSBtb3JlOgogIFBBU1M6IGVyb2ZzX3Rlc3QKICBQQVNT
OiBleGZhdF90ZXN0CgooTXkgbWFpbCBpbiBqdW5lIDIwMjQgd2l0aCB0aGUgbGlzdCBvZiB0ZXN0
IGZhaWx1cmVzIHdhcwogRGF0ZTogVGh1LCAyMCBKdW4gMjAyNCAyMjowNTowMiArMDIwMAogTWVz
c2FnZS1JZDogPDIwMjQwNjIwMjAwNTA0LjQ2NjY4My0xLXNjZGJhY2t1cEBnbXgubmV0PgpSZWdy
ZXR0YWJseSBodHRwOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwg
ZG9lcyBub3QKd29yayBmb3IgbWUgdG9kYXkuIFNvIGkgY2Fubm90IGdpdmUgYSBsaW5rIGludG8g
dGhlIGFyY2hpdmUuKQoKRmlsZXMgd2hpY2ggcmVtYWluZWQgaW4gL3RtcDoKCiAgZ3J1Yi1mcy10
ZXN0ZXIuMjAyNTAzMDQxMDAyNDQ4ODAzMjkzMTAubnRmcy5KclcKICBncnViLWZzLXRlc3Rlci4y
MDI1MDMwNDEwMDczMjgwODYyNzQ0NS52ZmF0MTIuQUtpCiAgZ3J1Yi1mcy10ZXN0ZXIuMjAyNTAz
MDQxMDIxMTE3NTM5NDYwNDMuemZzX3pzdGQuSGVJCiAgZ3J1Yi1mcy10ZXN0ZXIuMjAyNTAzMDQx
MDIxMzI1NjAzNjI5MzcubHVrczEuc3pICiAgZ3J1Yi1mcy10ZXN0ZXIuMjAyNTAzMDQxMDIxNDAx
MjY3NzY4MTgubHVrczIuZVRWCiAgdG1wLjN0NEFHY2tzVTgKICB0bXAuNWNoOFF4WlQ2cAogIHRt
cC42bXNMeWFxTHVxCiAgdG1wLkNlRlJxbUNObGYKICB0bXAubTYwbDdOMHd1agoKdG1wLkNlRlJx
bUNObGYgbG9va3MgbGlrZSBhIEdSVUIgY29uZmlndXJhdGlvbi4KdG1wLm02MGw3TjB3dWogbG9v
a3MgbGlrZSB0aGUgcmVzdWx0IG9mIEdSVUIncyAibHMiIGNvbW1hbmQsIHBvc3NpYmx5CndpdGgg
YSBncnViLW1rcmVzY3VlIElTTyBpbiAoY2QwKS4KVGhlIGNvbnRlbnRzIG9mIHRoZSBvdGhlcnMg
Z2l2ZSBtZSBubyBjbHVlLgoKCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KCkkgYWxzbyByZXZpZXdlZCB0aGUgcGF0
Y2hlcy4KKEdpdmUgbWUgYSBub3RlIGlmIGkgc2hhbGwgYWRkIHRoZSB0YWdzIGJ5IHNpbmdsZSBt
YWlscyB0byB0aGUgcGF0Y2gKbWFpbHMuKQoKCj4gW1BBVENIIHYyIDEvNl0gdGVzdHMvdXRpbC9n
cnViLXNoZWxsLWx1a3MtdGVzdGVyOiBBZGQgbWlzc2luZyBsaW5lCj4gICAgdG8gY3JlYXRlIFJF
VCB2YXJpYWJsZSBpbiBjbGVhbnVwCgpSZXZpZXdlZC1ieTogVGhvbWFzIFNjaG1pdHQgPHNjZGJh
Y2t1cEBnbXgubmV0PgoKCj4gW1BBVENIIHYyIDIvNl0gdGVzdHM6IENsZWFudXAgZ2VuZXJhdGVk
IGZpbGVzIG9uIGV4cGVjdGVkIGZhaWx1cmUKPiAgICBpbiBncnViX2NtZF9jcnlwdG9tb3VudAoK
UmV2aWV3ZWQtYnk6IFRob21hcyBTY2htaXR0IDxzY2RiYWNrdXBAZ214Lm5ldD4KKERlZXBseSBp
bXByZXNzZWQgYnkgdGhlICJzZXQgLS0iIGdlc3R1cmUpCgoKPiBbUEFUQ0ggdjIgMy82XSB0ZXN0
cy9ncnViX2NtZF9jcnlwdG9tb3VudDogQ2xlYW51cCB0aGUgY3J5cHRzZXR1cAo+ICAgIHNjcmlw
dCB1bmxlc3MgZGVidWcgaXMgZW5hYmxlZAoKUmV2aWV3ZWQtYnk6IFRob21hcyBTY2htaXR0IDxz
Y2RiYWNrdXBAZ214Lm5ldD4KCgo+IFtQQVRDSCB2MiA0LzZdIHRlc3RzL2dydWJfY21kX2NyeXB0
b21vdW50OiBEZWZhdWx0IFRNUERJUiB0byAvdG1wCgpSZXZpZXdlZC1ieTogVGhvbWFzIFNjaG1p
dHQgPHNjZGJhY2t1cEBnbXgubmV0PgoKCj4gW1BBVENIIHYyIDUvNl0gdGVzdHMvZ3J1Yl9jbWRf
Y3J5cHRvbW91bnQ6IFJlbW92ZSB0ZW1wb3JhcnkKPiAgICBkaXJlY3RvcmllcyBpZiBzdWNjZXNz
ZnVsIGFuZCBkZWJ1ZyBpcyBub3Qgb24KClNpZ25lZC1vZmYtYnk6IFRob21hcyBTY2htaXR0IDxz
Y2RiYWNrdXBAZ214Lm5ldD4KCgo+IFtQQVRDSCB2MiA2LzZdIHRlc3RzL3V0aWwvZ3J1Yi1zaGVs
bDogUmVtb3ZlIHRoZSB3b3JrIGRpcmVjdG9yeSBvbgo+ICAgIHN1Y2Nlc3NmdWwgcnVuIGFuZCBk
ZWJ1ZyBpcyBub3Qgb24KCihBbHJlYWR5IGNvbnRhaW5zIFNpZ25lZC1vZmYtYnk6IFRob21hcyBT
Y2htaXR0IDxzY2RiYWNrdXBAZ214Lm5ldD4gKQoKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQoKSGF2ZSBhIG5pY2Ug
ZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
