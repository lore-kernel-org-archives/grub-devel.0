Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F338BC54E66
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:19:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQNl-0000dq-GC; Wed, 13 Mar 2024 11:19:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tilmann@bubecks.de>)
 id 1rkQNe-0000cf-Tb
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:18:58 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tilmann@bubecks.de>)
 id 1rkQNc-0000DZ-Uk
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:18:58 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1710343134; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=pgOU7hLj213UjRQHUrA2n74aOE5HVvuyP9SwFNAWXVOUuVwd3lnNlUyL4DjKbBh9Ue
 YqibEek+ZCe7hwmP1cDazxRdxpXRwEReXuzxMh7Bwmjxp2xn+oseURvf4vQqy/wihXHu
 guhMWirKSYkK+UOJawem5hY+TTrh+H6hOD87puklW4/ZkNPshFOKKoupskxlsIzirs12
 2SBmfqQrOjmOO9i/oYJzotU3NVzl6EryKRUCFN0mB6PuyUTiIF39/UsNqE1w2ktyTK/Q
 bTQsNIexUywPvhQFJDpCBI19+zmjRjFOJsXV37TnhL9LsCCOikY96SAAIwYmFTbGqWve
 l49g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1710343134;
 s=strato-dkim-0002; d=strato.com;
 h=Message-ID:References:In-Reply-To:Subject:To:From:Date:Cc:Date:From:
 Subject:Sender;
 bh=IoMDg2wlJhp/pyk5c8kSlgrsObuClrebbllUyjTPhoE=;
 b=iEaONOU9rMRIyTNAtCFpJMw4x5+YwCMc3CQFlyQJF80lMWrGz3D91X6+lJjOd7VYvl
 b4JDSlh1DSMU0X1SyTD64yhafnr+++KAmeskjAoommXqpUPdiR1DY7zI8Go6+LzhB7Sj
 Ro30ujsJJxSL4ZENHFj+sb68gUdUaGS/mqX4H7ahVYJM8s7gQQmO/vY1D6YOp4qSW6+C
 RrzVYTTHJSKBg1ttKiUtIO2eyRcg165Eg8mcz9ZsxJXM4Z6xGIKFg+IZcprE8mszrw3X
 Yxes8wH4bwip0lWhICJ+pXlXKyrqsTFIhx7iY+GP4EMjC0L77axSpqQ7mrRbTz9NCXdR
 j6Ag==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1710343134;
 s=strato-dkim-0002; d=bubecks.de;
 h=Message-ID:References:In-Reply-To:Subject:To:From:Date:Cc:Date:From:
 Subject:Sender;
 bh=IoMDg2wlJhp/pyk5c8kSlgrsObuClrebbllUyjTPhoE=;
 b=Pn7T3Xotv2Y038fLQS3Ow3r1i8dDiAz+ri1pj0u4+vAj+jbQjbhHtwDi+Dau8HXFcp
 64s/unYkLWHwl72rVSZ3XpsfVZBt2+DvH1Gqtbh1igsO/M7bKNfLrEDdlNOrt3xRqed9
 HX9ORYM2HsFErPRBiC8Y1v9kg2s+j0rI6CLmum4iX8ksTZVnSnK8fEuwEKXDIS3BOaVz
 TkDTXGFRiRxkSu2ZybscjwpAOanMc0S+/3w5Fjkk3Q+EybfcPjSvTYPsnT3FI+l7gwJw
 eLvxlZrMltM7SUAFR6yEdXJiiQIOjN6EhIlw4Q4J9MifRcrmf6xSm6ZwoJ9HDJQ+3lbl
 BjlQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1710343134;
 s=strato-dkim-0003; d=bubecks.de;
 h=Message-ID:References:In-Reply-To:Subject:To:From:Date:Cc:Date:From:
 Subject:Sender;
 bh=IoMDg2wlJhp/pyk5c8kSlgrsObuClrebbllUyjTPhoE=;
 b=wtyTaaVP4U9CQTA869/yy+rCgXfmkPQOee0RJ3rBQdck9a9AepusTA9V5N2P0CukkO
 rzkD6FxlXUgd152GqTBg==
X-RZG-AUTH: ":OGUIeEGmdd9LocaRWNUrTCqIQctGnH8orm57sQiv1j44enxRSYGbUmoNqgDmO1+Lj/dJb/SyD9U="
Received: from brain.wid.bubecks.de by smtp.strato.de (RZmta 50.2.2 DYNA|AUTH)
 with ESMTPSA id c5550502DFIs0ww
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 13 Mar 2024 16:18:54 +0100 (CET)
Received: from localhost (fw.wid.bubecks.de [10.2.1.254])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
 (No client certificate requested)
 by brain.wid.bubecks.de (Postfix) with ESMTPSA id 1A31583A0C
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 16:18:54 +0100 (CET)
MIME-Version: 1.0
Date: Wed, 13 Mar 2024 16:18:53 +0100
From: "Dr. Tilmann Bubeck" <tilmann@bubecks.de>
To: grub-devel@gnu.org
Subject: Re: Idea: Improve ext2 to allow for embedding
In-Reply-To: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
References: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
Message-ID: <e76802ccadc7f1a01a2a1550bf7f4980@bubecks.de>
X-Sender: tilmann@bubecks.de
Received-SPF: none client-ip=81.169.146.216; envelope-from=tilmann@bubecks.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

WWVzLCB0aGF0cyBleGFjdGx5IHRoZSB1c2UgY2FzZTogSSBhbHdheXMgaGF2ZSBtdWx0aXBsZSBs
aW51eCAKaW5zdGFsbGF0aW9ucyAodWJ1bnR1IGFuZCBmZWRvcmEpIGluIHR3byBzZXBlcmF0ZSBw
YXJ0aXRpb25zLiBUbyBzdGF5IApjb21wYXRpYmxlIHdpdGggdGhlaXIgaW5kaXZpZHVhbCBrZXJu
ZWwgYW5kIGdydWIgdXBkYXRlcywgSSBhbHdheXMgCmluc3RhbGwgYSBzZWNvbmQgR1JVQiBpbnRv
IHRoZSByb290IHBhcml0aW9uIG9mIHRoZSBzcGVjaWZpYyBsaW51eCAKaW5zdGFsbGF0aW9uLiBJ
biBNQlIgSSBoYXZlIGEgbWFzdGVyIEdSVUIgdG8gc2VsZWN0IHRoZSBsaW51eCBzeXN0ZW0gCihw
YXJ0aXRpb24pIHRvIGNoYWlubG9hZCB0aGUgc2Vjb25kIEdSVUIgb2YgdGhhdCBkaXN0cmlidXRp
b24uIEZvciB0aGlzIAp1c2UgY2FzZSBJIG5lZWQgR1JVQiB0byBiZSBpbnN0YWxsZWQgaW50byBl
eHQ0IG9mIHRoZSByb290IHBhcnRpdGlvbiBvZiAKdGhhdCBsaW51eCBzeXN0ZW0uCgpPbiAxMy8w
My8yMDI0IGF0IDExOjI1LCBNYXRlIEt1a3JpIHdyb3RlOgoKPj4gICAgRG8geW91IGhhdmUgYSBw
cm9wb3NlZCB1c2UtY2FzZSBmb3IgdGhpcyBpbiBtaW5kPwo+PiAgICBPbiBNQlIgZGlza3MgdGhl
cmUgaXMgdXN1YWxseSBlbm91Z2ggc3BhY2UgZm9yIGNvcmUuaW1nIGJlZm9yZSB0aGUKPj4gICAg
Zmlyc3QgcGFydGl0aW9uLgo+PiAgICBPbiBHUFQgeW91IGNhbiBzaW1wbHkgY3JlYXRlIGEgc28t
Y2FsbGVkICJCSU9TIGJvb3QgcGFydGl0aW9uIiB0bwo+PiAgICBzdG9yZSBjb3JlLmltZy4KCj4g
QSB1c2UgY2FzZSBjb3VsZCBiZSB3aGVuIHlvdSBkbyBub3Qgd2FudCB0byBpbnN0YWxsIHRoZSBH
UlVCIGJvb3QgaW1hZ2UgCj4gaW4gdGhlIGRpc2sgTUJSIGFzIHRoZSBwcmltYXJ5IGJvb3QgbG9h
ZGVyIGJ1dCBpbiBhIHBhcnRpdGlvbiBib290IAo+IHNlY3RvciBhcyBhIHNlY29uZGFyeSBib290
IGxvYWRlci4KCgogICAgIE9uIFdlZCwgTWFyIDEzLCAyMDI0IGF0IDEwOjIy4oCvQU0gRHIuIFRp
bG1hbm4gQnViZWNrIAo8dGlsbWFubkBidWJlY2tzLmRlPiB3cm90ZToKCgogICAgICAgICBJIHdv
dWxkIGxpa2UgdG8gcHJvcG9zZSBhIGNoYW5nZSB0byBHUlVCIHRvIGFsbG93IGVtYmVkZGluZyAK
KGZzX2VtYmVkKQogICAgICAgICBvZiBjb3JlLmltZyBmb3IgZXh0Mi8zLzQgaW50byB0aGUKICAg
ICAgICAgZmlsZXN5c3RlbS4gVGhpcyBhbGxvd3MgdGhlIGluc3RhbGxhdGlvbiBvZiBHUlVCIGlu
dG8gZXh0MiAKd2l0aG91dCB0aGUKICAgICAgICAgbmVlZCB0byB1c2UgKHVuc2FmZSkgYmxvY2sg
bGlzdHMuCgogICAgICAgICBJdCB3aWxsIGJlIHJlYWxpemVkIHVzaW5nIHRoZSBpb2N0bChFWFQ0
X0lPQ19TV0FQX0JPT1QpIAppbnRyb2R1Y2VkIGludG8KICAgICAgICAgTGludXggMy4xMCBpbiAy
MDEzLiBUaGlzIGlvY3RsIGJhc2ljYWxseSBzd2FwcyB0aGUgZGF0YSBibG9ja3MgCm9mIHRoZQog
ICAgICAgICBhc3NvY2lhdGVkIGZpbGUgd2l0aCB0aGUgRVhUMl9CT09UX0xPQURFUl9JTk8gaW5v
ZGUuIEFmdGVyIHVzaW5nIAp0aGUKICAgICAgICAgaW9jdGwgdGhlIGNvZGUgb2YgY29yZS5pbWcg
aXMgc3RvcmVkIGluIHRoZSBCT09UX0xPQURFUiBpbmNvZGUgCm9mIHRoZQogICAgICAgICBmaWxl
c3lzdGVtIGFuZCBpdCBpcyBub3QgYWNjZXNzaWJsZSB0byBmaWxlIHN5c3RlbSB0b29scyAKYW55
bW9yZS4gVGhpcwogICAgICAgICBlbnN1cmVzLCB0aGF0IHRoZSBib290IGNvZGUgaXMgc2FmZSBh
bmQgaW5zdGFsbGF0aW9uIGludG8gYSAKcGFydGl0aW9uIGlzCiAgICAgICAgIHBvc3NpYmxlLgoK
ICAgICAgICAgV2hhdCB3b3VsZCB5b3UgdGhpbmsgYWJvdXQgdGhpcyBwcm9wb3NhbC4gQXJlIHlv
dSB3aWxsaW5nIHRvIAppbnRlZ3JhdGUKICAgICAgICAgdGhpcywgaWYgSSBkZXZlbG9wIHRoaXMg
Zm9yIEdSVUI/CgogICAgICAgICBDaGFuZ2VzIHdpbGwgYmUgZG9uZSBtYWlubHkgaW4gc2V0dXAu
YyBhbmQgZXh0Mi5jCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
