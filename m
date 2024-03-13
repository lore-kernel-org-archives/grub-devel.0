Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CBABEC54E66
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 18:24:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkTGX-0005yv-3Q; Wed, 13 Mar 2024 14:23:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tilmann@bubecks.de>)
 id 1rkTGV-0005yn-R1
 for grub-devel@gnu.org; Wed, 13 Mar 2024 14:23:47 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.24])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tilmann@bubecks.de>)
 id 1rkTGT-0008DF-VT
 for grub-devel@gnu.org; Wed, 13 Mar 2024 14:23:47 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1710354223; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=BiIO/1utBUOu46OEr7ZZLeSSe5f3pCI0hijlJgz7VDBc9OG0K/PkZFh0ije9yu10k3
 yFWinpPD0PgkfxWxsTUTMrwMAcaSlNTwieIr/sGUIgnMLLJccZHG9dJHMHF2wKj5GrVH
 fqLrjXnEyglF1h4TGU1ZUEl+27yHJ+AByBIA/gUJuhYRIOSOKDhR25C0vodIKYpjSD2P
 dNCDvAnyWu1W1YI8A5m1oVkLJWWbOUKokz+pZGJr4nIPsUC0lh9T3jEuDOCAilD4+87h
 YIBKsTQDkJwpL8SivRR1ZaUaQxUMdJPrLd+Uu/+GmzHShxXqgBlRUIyXUhO3rfuTFSu+
 kPDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1710354223;
 s=strato-dkim-0002; d=strato.com;
 h=In-Reply-To:From:References:To:Subject:Date:Message-ID:Cc:Date:From:
 Subject:Sender;
 bh=PtSocvyhu3BQ68lT9nQcOycAxbItS9lRUqIVUzPPPsU=;
 b=eAdLGODCqdUrqhGPo6DkZbvh3uzh+cIr8tYX75Djz6+9qOu1lsewyhjZKBLOzqf6zN
 YzgfRFwQkh+6S2FUrQNpFC1eNC9tFiNNpU11IbSA3PWDCGIdJv9e/zr9bZ8QBRHJYQeL
 pU0eZnLqLv0rAQLWrNGCgeyoKkti8jZzwGvGvA+0q2Jj6h12K6AFpWQIX0hQxgrNGVVL
 oPvsWd84Em5aCKYQvf4RNt3Q/DTQXlhToIacJ39Xp9HTew7kYBbyX9LeE+QGuMASZgsz
 kku0abXhu0xwDt5gqO3LWmoiwAWKmhMnoRyWFGCMM3Mp7EsrtW0n7fGodJZl9Ju0xa5U
 RtAQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1710354223;
 s=strato-dkim-0002; d=bubecks.de;
 h=In-Reply-To:From:References:To:Subject:Date:Message-ID:Cc:Date:From:
 Subject:Sender;
 bh=PtSocvyhu3BQ68lT9nQcOycAxbItS9lRUqIVUzPPPsU=;
 b=N2JggywOIW7MZoXLWMrNDgErwiwNMxdzenh6m30bs0haubjMM2Jsima1wOsWGyL5H9
 WUOnDA4U0UMH5Va4dz9I6PyerVk8NNtUYMnFwsMxks6YnYZMqkMrep3i/SHY7BB4+wWl
 5m2yUBIV3oO1qRIsF2Nf6PkfOpUyCv5PCEaEIgRegim3Ce2Q9eqccLv5vQf5ygaaU+IO
 1Vt0UsMAMDJd1LrenROe8OXsk/izeWlwwegaQgFxDSPTbDs/RBMJ8J5z0AZsZm9ni0/9
 dX3Plo5CEvCYlOjbwh0SmT5Fi4HzZx/EP5OHCj4ua9No9hDNtDqTgqP/8DpDRqhqRs+P
 t5eQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1710354223;
 s=strato-dkim-0003; d=bubecks.de;
 h=In-Reply-To:From:References:To:Subject:Date:Message-ID:Cc:Date:From:
 Subject:Sender;
 bh=PtSocvyhu3BQ68lT9nQcOycAxbItS9lRUqIVUzPPPsU=;
 b=Ft5AtLWredf+YdB4BcpwV3dkRWPi2+PK+M5CRIwt22HxkqzLQdQI7Y+E5SoOWPZEBu
 347RRnw3orYgqwYk9uCg==
X-RZG-AUTH: ":OGUIeEGmdd9LocaRWNUrTCqIQctGnH8orm57sQiv1j44enxRSYGbUmoNqgDmO1+Lj/dJb/SyD9U="
Received: from brain.wid.bubecks.de by smtp.strato.de (RZmta 50.2.2 DYNA|AUTH)
 with ESMTPSA id c5550502DINh213
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 13 Mar 2024 19:23:43 +0100 (CET)
Received: from [10.2.1.4] (fw.wid.bubecks.de [10.2.1.254])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
 (No client certificate requested)
 by brain.wid.bubecks.de (Postfix) with ESMTPSA id E196482AD3
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 19:23:42 +0100 (CET)
Message-ID: <8a35a241-84bd-4850-b87b-107288239a23@bubecks.de>
Date: Wed, 13 Mar 2024 19:23:42 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Idea: Improve ext2 to allow for embedding
To: grub-devel@gnu.org
References: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
 <e76802ccadc7f1a01a2a1550bf7f4980@bubecks.de>
 <3de15fea-8ff2-4585-844e-0353d38094fb@plouf.fr.eu.org>
Content-Language: en-US
From: "Dr. Tilmann Bubeck" <tilmann@bubecks.de>
In-Reply-To: <3de15fea-8ff2-4585-844e-0353d38094fb@plouf.fr.eu.org>
Received-SPF: none client-ip=85.215.255.24; envelope-from=tilmann@bubecks.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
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

CgpBbSAxMy4wMy4yNCB1bSAxNjozMSBzY2hyaWViIFBhc2NhbCBIYW1ib3VyZzoKPiBPbiAxMy8w
My8yMDI0IGF0IDE2OjE4LCBEci4gVGlsbWFubiBCdWJlY2sgd3JvdGU6Cj4+IFllcywgdGhhdHMg
ZXhhY3RseSB0aGUgdXNlIGNhc2U6IEkgYWx3YXlzIGhhdmUgbXVsdGlwbGUgbGludXggaW5zdGFs
bGF0aW9ucyAodWJ1bnR1IGFuZCBmZWRvcmEpIGluIHR3byBzZXBlcmF0ZSBwYXJ0aXRpb25zLiBU
byBzdGF5IGNvbXBhdGlibGUgd2l0aCB0aGVpciBpbmRpdmlkdWFsIGtlcm5lbCBhbmQgZ3J1YiB1
cGRhdGVzLCBJIGFsd2F5cyBpbnN0YWxsIGEgc2Vjb25kIEdSVUIgaW50byB0aGUgcm9vdCBwYXJp
dGlvbiBvZiB0aGUgc3BlY2lmaWMgbGludXggaW5zdGFsbGF0aW9uLiBJbiBNQlIgSSBoYXZlIGEg
bWFzdGVyIEdSVUIgdG8gc2VsZWN0IHRoZSBsaW51eCBzeXN0ZW0gKHBhcnRpdGlvbikgdG8gY2hh
aW5sb2FkIHRoZSBzZWNvbmQgR1JVQiBvZiB0aGF0IGRpc3RyaWJ1dGlvbi4gRm9yIHRoaXMgdXNl
IGNhc2UgSSBuZWVkIEdSVUIgdG8gYmUgaW5zdGFsbGVkIGludG8gZXh0NCBvZiB0aGUgcm9vdCBw
YXJ0aXRpb24gb2YgdGhhdCBsaW51eCBzeXN0ZW0uCj4gCj4gQWx0ZXJuYXRpdmVseSwgdGhlIHBy
aW1hcnkgR1JVQiBjYW4gbG9hZCBhIHNlY29uZGFyeSBHUlVCIGNvcmUgaW1hZ2UgZmlsZSAvYm9v
dC9ncnViL2kzODYtcGMvY29yZS5pbWcgd2l0aCB0aGUgIm11bHRpYm9vdCIgY29tbWFuZCB0byBh
dm9pZCByZWx5aW5nIG9uIGJsb2NrIGxpc3RzLgoKWWVzLCB0aGVyZSBhcmUgbWFueSB3YXlzIHRv
IGNoYWlubG9hZCBhIHNlY29uZCBHUlVCLiBBcyBmc19lbWJlZCBpcyBhbHJlYWR5IGltcGxlbWVu
dGVkIGZvciBidHJmcyBJIHRob3VnaHQgaXQgd291bGQgYmUgZ29vZCB0byBiZSBhdmFpbGFibGUg
Zm9yIGV4dDIgYXMgd2VsbC4gU28gcXVlc3Rpb24gaXMsIGlmIHRoaXMgc2hvdWxkIGJlIGRvbmUg
KEkgYW0gd2lsbGluZyB0byBkbyBzbykgb3IgaWYgZ3J1Yi1kZXZlbCBpcyBub3QgaW50ZXJlc3Rl
ZCBpbiB0aGlzLiBUaGlzIGlzIHdoeSBJIGFzayBmaXJzdCwgYmVmb3JlIGRvaW5nIHRoZSB3b3Jr
LiA6LSkKClRoYW5rcy4gOi0pCgoKCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
