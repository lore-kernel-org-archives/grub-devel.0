Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 530A9ECD6E0
	for <grub-devel@archiver.kernel.org>; Wed, 11 Feb 2026 19:18:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqFiQ-0005Si-On; Wed, 11 Feb 2026 14:17:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1vqFiP-0005SU-M4
 for grub-devel@gnu.org; Wed, 11 Feb 2026 14:17:33 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1vqFiN-0002W9-Tm
 for grub-devel@gnu.org; Wed, 11 Feb 2026 14:17:33 -0500
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by sea.source.kernel.org (Postfix) with ESMTP id 278E943A28;
 Wed, 11 Feb 2026 19:17:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7C8C19425;
 Wed, 11 Feb 2026 19:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1770837443;
 bh=GoHuDUqJzbxxLBsFZqW9GfHf4/rAJD0wWOD/InbLZf4=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject:From;
 b=kyDK26rRoZ2tB+vfNpcVn1TGP7RDK12y1pzG2uHBPOscnuu6xzAciRN3iIJfpvANJ
 7BdiyIZ5qee5Z8hSiWWdIF8qUYC5aaQAwj1DNJpp2WNChgvEo/yz6ReGRX4z/Twa8O
 clJoCW66BNzjApyUXCSeyXuOaYlGXpKoq+Ik2risr/p498xb3Z6ldffIr8jBK4bxcI
 Q+05POpEbM5epl2+STitm++bRWaEjpGKTAgvEJs6+xhxBkZf8wYq7KfvnxN6MDVYbD
 zUUAAPP+JKe1yAXMCra8n8CThV+ju4PZKVWc027QOzXKyEnKSZHhFD2M3AZplF8aPM
 1IO+7EKYXVGvQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfauth.phl.internal (Postfix) with ESMTP id C1941F40068;
 Wed, 11 Feb 2026 14:17:21 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
 by phl-compute-01.internal (MEProxy); Wed, 11 Feb 2026 14:17:21 -0500
X-ME-Sender: <xms:wdWMabqn1hDL5R8O864NsCyv1A0ykEiXdaj8W4G7jwueoK5tPAbCTA>
 <xme:wdWMaQdaHc1UELVt_z7A_J69CjbL770RkH1Frrnk-qZjsq5_7zMdxXAEm0tBmfKbi
 hSoKC5jxPjGdSMleRf6Pwztc-Lcm13daJPkvh1wwyqkjByVUTXgmgc>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeefgedrtddtgddvtdeffeeiucetufdoteggodetrf
 dotffvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfurfetoffkrfgpnffqhgenuceu
 rghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmnecujf
 gurhepofggfffhvfevkfgjfhfutgfgsehtjeertdertddtnecuhfhrohhmpedftehrugcu
 uehivghshhgvuhhvvghlfdcuoegrrhgusgeskhgvrhhnvghlrdhorhhgqeenucggtffrrg
 htthgvrhhnpedvueehiedtvedtleekuddutefgffdtleetfeetveejveejieehfefhjeei
 jeefudenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhrohhmpe
 grrhguodhmvghsmhhtphgruhhthhhpvghrshhonhgrlhhithihqdduieejtdehtddtjeel
 qdeffedvudeigeduhedqrghruggspeepkhgvrhhnvghlrdhorhhgseifohhrkhhofhgrrh
 gurdgtohhmpdhnsggprhgtphhtthhopeelpdhmohguvgepshhmthhpohhuthdprhgtphht
 thhopehjuhhlihgrnhdrkhhlohguvgestggrnhhonhhitggrlhdrtghomhdprhgtphhtth
 hopehmrghtvgdrkhhukhhrihestggrnhhonhhitggrlhdrtghomhdprhgtphhtthhopeel
 fehsrghmseguvggsihgrnhdrohhrghdprhgtphhtthhopehgrhhusgdquggvvhgvlhesgh
 hnuhdrohhrghdprhgtphhtthhopehjrghnrdhsvghtjhgvvghilhgvrhhssehorhgrtghl
 vgdrtghomhdprhgtphhtthhopehlshgrnhguohhvrgesrhgvughhrghtrdgtohhmpdhrtg
 hpthhtohepmhhlvgifrghnughosehrvgguhhgrthdrtghomhdprhgtphhtthhopehpjhho
 nhgvshesrhgvughhrghtrdgtohhmpdhrtghpthhtohepmhgthhgrnhhgsehsuhhsvgdrtg
 homh
X-ME-Proxy: <xmx:wdWMaSa1pEKkRDWSympOdn506Zqy2S0ptPgw_jIjCdOuC0LTpLvpoA>
 <xmx:wdWMaX8lnYBcwoOYGwhHLqnuxeLoIx1fb0BXA74bkIRV4jw8uL534A>
 <xmx:wdWMaQnmyizMRjL7wYU11_POAoKb3wJjmgtgAWK3Au-8On3lSQN9Kg>
 <xmx:wdWMaUy96EhJi8cEBja1zCGjxtn6y--p_iEwt4iT1CzPuydzbIiq4A>
 <xmx:wdWMaS4RuxCGc-y5oGanMoc0wsI8npZVNsTQTwYrogezgonPzuV3a2Uf>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
 id A125A700065; Wed, 11 Feb 2026 14:17:21 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
MIME-Version: 1.0
X-ThreadId: AcEBM6MN_o3c
Date: Wed, 11 Feb 2026 20:17:01 +0100
To: Grub-devel <grub-devel@gnu.org>
Message-Id: <5d64695e-adbe-46a9-9acc-b2bad0a3a880@app.fastmail.com>
In-Reply-To: <20251208100348.639655-1-mchang@suse.com>
References: <20251208100348.639655-1-mchang@suse.com>
Subject: Re: [PATCH v2] efi/sb: Fix boot failure when shim validation is
 disabled
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=ardb@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Ard Biesheuvel via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, Michael Chang <mchang@suse.com>,
 jan.setjeeilers@oracle.com, pjones@redhat.com, 93sam@debian.org,
 mlewando@redhat.com, lsandova@redhat.com, mate.kukri@canonical.com,
 julian.klode@canonical.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGVsbG8gTWljaGFlbCwKCk9uIE1vbiwgOCBEZWMgMjAyNSwgYXQgMTE6MDMsIE1pY2hhZWwgQ2hh
bmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gRnJvbTogTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1k
ZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+Cj4gV2hlbiBzaGltIGlzIHN3aXRjaGVkIHRvIGlu
c2VjdXJlIG1vZGUgdmlhICJtb2t1dGlsCj4gLS1kaXNhYmxlLXZhbGlkYXRpb24iLCBHUlVCIGFi
b3J0cyBtaWR3YXkgd2hlbiBhdHRlbXB0aW5nIHRvIGJvb3QgdGhlCj4ga2VybmVsLiBXaXRoIGRl
YnVnIG91dHB1dCBlbmFibGVkLCB0aGUgZm9sbG93aW5nIGVycm9yIGlzIHNob3duOgo+Cj4gICBl
cnJvcjoKPiAgIC4uLy4uL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmM6Z3J1Yl9hcmNoX2Vm
aV9saW51eF9ib290X2ltYWdlOjIyNzpjYW5ub3QKPiAgIGxvYWQgaW1hZ2UuCj4KPiBUaGUgZmFp
bHVyZSBvY2N1cnMgYmVjYXVzZSBVRUZJIFNlY3VyZSBCb290IGl0c2VsZiByZW1haW5zIGVuYWJs
ZWQsIGJ1dAo+IHRoZSBrZXJuZWwgaXMgZGVsZWdhdGVkIHRvIHRoZSBmaXJtd2FyZSBMb2FkSW1h
Z2UoKSBwYXRoIHNpbmNlIGJvdGggdGhlCj4gc2hpbV9sb2FkZXIgYW5kIHNoaW1fbG9jayBwcm90
b2NvbHMgYXBwZWFyIHRvIGJlIGFic2VudC4gVGhpcyBkZWxlZ2F0aW9uCj4gd2FzIGludHJvZHVj
ZWQgd2hlbiBHUlVCIGdhaW5lZCBzdXBwb3J0IGZvciBzaGltX2xvYWRlciwgYWxsb3dpbmcKPiBr
ZXJuZWxzIHRvIHRha2UgYWR2YW50YWdlIG9mIHRoZSBMb2FkRmlsZTIgcHJvdG9jb2wuIFRoYXQg
bG9naWMgYXNzdW1lZAo+IGJvdGggc2hpbSBwcm90b2NvbHMgd2VyZSBtaXNzaW5nLgo+Cj4gSW4g
ZmFjdCwgdGhlIHNoaW0gcHJvdG9jb2xzIGFyZSBzdGlsbCBwcmVzZW50IGJ1dCBiZWNvbWUgbWlz
c2luZyB0byBHUlVCCj4gYmVjYXVzZSBwcm9iaW5nIGluIHRoZSBzaGltIHZlcmlmaWVyIGlzIHNr
aXBwZWQuIFRoaXMgaGFwcGVucyBiZWNhdXNlCj4gZ3J1Yl9lZmlfZ2V0X3NlY3VyZWJvb3QoKSBj
b25zaWRlcnMgTW9rU0JTdGF0ZS4gV2hlbiB1c2VycyBkaXNhYmxlIHNoaW0KPiB2YWxpZGF0aW9u
LCBTZWN1cmUgQm9vdCBpcyBkZXRlY3RlZCBhcyAib2ZmIiBhbmQgYXMgYSByZXN1bHQgdGhlIHNo
aW0KPiBwcm90b2NvbHMgYXJlIG5ldmVyIHByb2Nlc3NlZC4KPgo+IFRoaXMgcGF0Y2ggZml4ZXMg
dGhlIHByb2JsZW0gYnkgaW50cm9kdWNpbmcKPiBncnViX2VmaV9nZXRfc2VjdXJlYm9vdF9yZWFs
KCksIHdoaWNoIGJ5cGFzc2VzIE1va1NCU3RhdGUgd2hlbiBkZWNpZGluZwo+IHdoZXRoZXIgdG8g
c2V0IHVwIHRoZSBzaGltIHByb3RvY29scy4gVGhpcyBhbGxvd3MgdGhlIHNoaW0gcHJvdG9jb2xz
IHRvCj4gYmUgY29ycmVjdGx5IGRpc2NvdmVyZWQgYW5kIHVzZWQgZXZlbiB3aGVuIHNoaW0gaXMg
cGxhY2VkIGludG8gaW5zZWN1cmUKPiBtb2RlLiBPbmNlIHRoZSBzaGltIHByb3RvY29scyBhcmUg
Zm91bmQsIHRoZSBib290IHBhdGggcHJvY2VlZHMgYXMKPiBpbnRlbmRlZCwgZWl0aGVyIHRocm91
Z2ggdGhlIGxlZ2FjeSBmYWxsYmFjayBwYXRoIG9yIHRocm91Z2ggdGhlIHNoaW0KPiBsb2FkZXIg
b3ZlcnJpZGUsIGJvdGggb2Ygd2hpY2ggc3RlZXIgYXdheSBmcm9tIGV4ZWN1dGluZyB0aGUgZmly
bXdhcmUKPiBMb2FkSW1hZ2UoKSBwYXRoIGRpcmVjdGx5Lgo+Cj4gQXQgdGhlIHNhbWUgdGltZSwg
Z3J1Yl9lZmlfZ2V0X3NlY3VyZWJvb3QoKSByZXRhaW5zIHRoZSBiZWhhdmlvciB0aGF0Cj4gbWF0
Y2hlcyB0aGUgTGludXgga2VybmVsIGltcGxlbWVudGF0aW9uLCBsZWF2aW5nIHRoZSBleGlzdGlu
ZyBzaGltX2xvY2sKPiBhbmQgbG9ja2Rvd24gdmVyaWZpZXIgcmVnaXN0cmF0aW9uIHVuY2hhbmdl
ZCBhbmQgY29uc2lzdGVudC4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFu
Z0BzdXNlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyB8ICA2ICsrKysr
Kwo+ICBncnViLWNvcmUva2Vybi9lZmkvc2IuYyAgIHwgNDEgKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLS0tLS0tLS0tCj4gIGluY2x1ZGUvZ3J1Yi9lZmkvc2IuaCAgICAgfCAxMiArKysr
KysrKysrKy0KPiAgMyBmaWxlcyBjaGFuZ2VkLCA0OSBpbnNlcnRpb25zKCspLCAxMCBkZWxldGlv
bnMoLSkKPgoKSSByYW4gaW50byB0aGUgc2FtZSBpc3N1ZSB0b2RheS4gCgpZb3VyIGZpeCBsb29r
cyBjb3JyZWN0IHRvIG1lLCBidXQgcGVyaGFwcyBhIGJpdCBjb252b2x1dGVkPyBCZWZvcmUgZmlu
ZGluZyB5b3VyIHBhdGNoLCBJIGZpeGVkIGl0IGxvY2FsbHkgYnkganVzdCBhZGRpbmcgYSAnYm9v
bCcgYXJndW1lbnQgdG8gZ3J1Yl9lZmlfZ2V0X3NlY3VyZWJvb3QgKCksIGFuZCBsZXQgdGhlIGNh
bGxlciBkZWNpZGUgd2hldGhlciB0aGUgTU9LIHN0YXRlIHNob3VsZCBiZSB0YWtlbiBpbnRvIGFj
Y291bnQuIElPVywgSSBkb24ndCB0aGluayB0aGVyZSBpcyBuZWNlc3NhcmlseSBhIGdsb2JhbCAn
c2tpcF9tb2tzYnN0YXRlJyBzdGF0ZSB0aGF0IGRlY2lkZXMgdGhpcyBmb3IgYWxsIGNhc2VzLgoK
SW4gYW55IGNhc2UsIGl0IHdvdWxkIGJlIG5pY2UgdG8gZ2V0IHRoaXMgZml4ZWQgc28gbWFpbmxp
bmUgR1JVQiB3b3JrcyBhcyBleHBlY3RlZCB3aGVuIGV4ZWN1dGluZyB1bmRlciBhIHNpZ25lZCBT
SElNLgoKQWNrZWQtYnk6IEFyZCBCaWVzaGV1dmVsIDxhcmRiQGtlcm5lbC5vcmc+CgoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
