Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ltZK2-0002sR-LN
	for mharc-grub-devel@gnu.org; Wed, 16 Jun 2021 13:27:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gregoria80@doqtorific.com.au>)
 id 1ltXNy-0006z9-Ji
 for grub-devel@gnu.org; Wed, 16 Jun 2021 11:23:22 -0400
Received: from out116-153-vmse03.mailcluster.com.au ([116.90.2.153]:38749)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gregoria80@doqtorific.com.au>)
 id 1ltXNw-0005wN-Ce
 for grub-devel@gnu.org; Wed, 16 Jun 2021 11:23:22 -0400
Received: from vmcp61.digitalpacific.com.au ([101.0.119.207])
 by vmse03.mailcluster.com.au with esmtps (TLSv1.2:AES128-GCM-SHA256:128)
 (Exim 4.92) (envelope-from <gregoria80@doqtorific.com.au>)
 id 1ltXNK-0005GS-DH
 for grub-devel@gnu.org; Thu, 17 Jun 2021 01:22:56 +1000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=doqtorific.com.au; s=default; h=MIME-Version:Message-ID:Subject:From:To:
 Date:Content-Type:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vi0JpwwFaH43XNfR03apgWszOcnCEuO1otTD76muk6w=; b=pn7gt9hkNGaqqHr7OaGnHx7Po8
 HXohTg8HVPlqpIh9J0jdlI20bOvaUegdxuqvrJLjPqA73DiPywo4r0naZLzgWX2t67sk2fjVqJeUr
 vA69TNYv7EQw6tys2Gfc9odHYvUMeFUgNMNxERqLWcq1Kej2pmA23bSEB+atXbI4OyAVYBcMPV677
 f5mYo4lVXh9TfbArz8Ju9hqVi7eOmfhwM4MyjeLbNcDFFHp694Fa5NoYfO411xtFAry9KpyZqvid0
 G61lNw7IJuQCW72gZN75Ulqb7HIhbx9BQp8RToGFfgsin9r4A0YPvxdvhGhfDiIf7IPuWF6sdNM6i
 ppN66aPw==;
Received: from [46.23.204.32] (port=50881 helo=vmcp61.digitalpacific.com.au)
 by vmcp61.digitalpacific.com.au with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA (Exim 4.94.2)
 (envelope-from <gregoria80@doqtorific.com.au>) id 1ltXNI-001wIc-Hp
 for grub-devel@gnu.org; Thu, 17 Jun 2021 01:22:41 +1000
Content-Type: multipart/alternative;
 boundary=b1_4C5eYzOYjQEHXaY4sHeuQZBGJy3B9PjrlHaMqMzbt8
Date: Wed, 16 Jun 2021 16:22:40 +0200
To: "The development of GNU GRUB" <grub-devel@gnu.org>
From: "Javier Martinez Canillas" <gregoria80@doqtorific.com.au>
Subject: Re: GRUB error: unknown filesystem on ia64
Message-ID: <D7E3FA1A9A787D2FC717F86AE42AEA4C70C66FA0@unknown>
MIME-Version: 1.0
X-Authenticated-User: gregoria80@doqtorific.com.au
X-Authenticator: dovecot_login
X-Originating-IP: 101.0.119.207
X-SpamExperts-Domain: digipac-sh-outbound6.mailcluster.com.au
X-SpamExperts-Username: 101.0.119.207
Authentication-Results: mailcluster.com.au; auth=pass
 smtp.auth=101.0.119.207@digipac-sh-outbound6.mailcluster.com.au
X-SpamExperts-Outgoing-Class: ham
X-SpamExperts-Outgoing-Evidence: Combined (0.11)
X-Recommended-Action: accept
X-Filter-ID: Pt3MvcO5N4iKaDQ5O6lkdGlMVN6RH8bjRMzItlySaT/4q4QsJYBOfyuznud1d3oBPUtbdvnXkggZ
 3YnVId/Y5jcf0yeVQAvfjHznO7+bT5zm/d4p6BEbWqwGfzxN0NdubA/nwrcN5XO9vX75jP2nUxqe
 g2rwUiJ3Vj4YuHllKWjilbHtbFYVmmyNP/jzd7CCzPgfBgZM0FjuQW6Y55dUieB9H2bbzIGIJ59V
 i1sV8Dt55tB0lcLF3TbJ+MTJq4VJ+gaXrHkgRC7/tI3CjXmVyts41aWFozvkxQFZNXL2mEUp8Gnm
 YnDDwZLHsvD3pj+LvuKTBmuOVTCmQ/b22sw+yoj/3DdQ0wDV188+gffZv/QAKQlQdTfwbSciar+2
 JCMst0dEunmtVTQWqR0MJGYnYGBIZS4rRgm1GD0QN7Psq7kMoOLjGsRz/MUE6aIZoCcUNXR4aVG4
 tVHU1Zldyy+zfUDxL9JOnKpwCa/96WCNL7Nv7Oaw24XMhy7xkuiwK5Q+rqq9GopDryQPg7s3heG/
 sptwIRuNuppYmJAhwWaToKKnOLgkNYSIm5/jKyA2MtlghlgxLlvRESdkaYhW0Bwb9pK95426LKJC
 TMMdtS9sqU8sWkULIn/2FBvF31UHbsndehIqUczFWeS6sE8e1b5/UlaX0Ao5X99TlizdjWjXhcst
 +EayWFgor+x8X99EVomb/h4RbxJVrqkaRTshcnpKBdA/5x7iMnD5u+V43qUszSoHmFDqewO9xyOq
 CYO8P1aHzS4Qi7+EpO0CqGHg5exWRV9L2zldRguLVknTBH19KmZPvhkSot3yX0Uz6/z7iRxNFJ+t
 7bWVeoDAY3hnzgM/zgP+rk4jr+zMvsPI4zh/Uf3tnqKrETATiEVBG2RaL0GK/eh1u3nEVaWRkLHY
 TLE/tPgbU/JaYsnvNKJqf12z/R3yAyoxy/UKd1WegUhaHSAjo/wPAL1KXx2oewJ/iGx2Dn6m+UeF
 XprlCOm3BAEbJtAPuUZL7iRQNds213M0iNSbtEv9OgfJZKwUdyxo3karTzVDbJMhM0SqiQIppFM6
 lGK/Ol5NjkUxH5H7TiNrHCcEc4M6en4NDwk86pPC0V3Vi64GQGWbHfF+lD6+I53ObFd1KRVtfIeS
 z76M7qROooCH98Gc52kgleqXYO95Ih19dlajoZnafQ5wrkhDgPhgqn8=
X-Report-Abuse-To: spam@vmse01.mailcluster.com.au
Received-SPF: pass client-ip=116.90.2.153;
 envelope-from=gregoria80@doqtorific.com.au;
 helo=out116-153-vmse03.mailcluster.com.au
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 16 Jun 2021 13:27:25 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 16 Jun 2021 15:23:22 -0000

--b1_4C5eYzOYjQEHXaY4sHeuQZBGJy3B9PjrlHaMqMzbt8
Content-Type: text/plain; charset=utf-8; boundary=b2_TT8EM9dSU7YiWz04nVwXF3n5MNbr0IJJnyWs1E5jNq;
 format=flowed
Content-Transfer-Encoding: base64

R3JlZXRpbmdzIHRvIHlvdQoKV2l0aCB0aGlzIGxldHRlciBJIGRpcmVjdCB5b3UgYWxsIHRoZSBk
b2N1bWVudHMgY29uY2VybmluZyBvdXIgY29taW5nCm1lZXRpbmcsIHJpZ2h0IGFzIHdlIHJldmVh
bGVkIG5vdCBzbyBsb25nIGFnby4gUGxlYXNlIHRha2UgYSBsb29rIGF0IMOQwrBsbApuZWNlc3Nh
cnkgIGRhdGEgdmlhIHRoZSBuZXh0IGxpbms6Cgpwb3J0dWdhbHRoZW1hbi5uZXQvbmVoYS1rb3pl
eS9ncnViLWRldmVsLTcxLnppcAoKCgotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQpPbiBTYXR1
cmRheSwgMTAgQXByaWwgMjAyMSwgMTE6NDAsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+
IEdyZWV0aW5ncyB0byB5b3UKPiAKPiBXaXRoIHRoaXMgbGV0dGVyIEkgZGlyZWN0IHlvdSBhbGwg
dGhlIGRvY3VtZW50cyBjb25jZXJuaW5nIG91ciBjb21pbmcKPiBtZWV0aW5nLCByaWdodCBhcyB3
ZSByZXZlYWxlZCBub3Qgc28gbG9uZyBhZ28uIFBsZWFzZSB0YWtlIGEgbG9vayBhdCDDkMKwbGwK
PiBuZWNlc3NhcnkgIGRhdGEgdmlhIHRoZSBuZXh0IGxpbms6Cj4gCj4gcG9ydHVnYWx0aGVtYW4u
bmV0L25laGEta296ZXkvZ3J1Yi1kZXZlbC03MS56aXA=

--b1_4C5eYzOYjQEHXaY4sHeuQZBGJy3B9PjrlHaMqMzbt8
Content-Type: text/html; charset=utf-8; boundary=b2_TT8EM9dSU7YiWz04nVwXF3n5MNbr0IJJnyWs1E5jNq
Content-Transfer-Encoding: base64

R3JlZXRpbmdzIHRvIHlvdTxiciAvPgo8YnIgLz4KV2l0aCB0aGlzIGxldHRlciBJIGRpcmVjdCB5
b3UgYWxsIHRoZSBkb2N1bWVudHMgY29uY2VybmluZyBvdXIgY29taW5nIG1lZXRpbmcsIHJpZ2h0
IGFzIHdlIHJldmVhbGVkIG5vdCBzbyBsb25nIGFnby4gUGxlYXNlIHRha2UgYSBsb29rIGF0IMOQ
wrBsbCBuZWNlc3NhcnkgJm5ic3A7ZGF0YSB2aWEgdGhlIG5leHQgbGluazo8YnIgLz4KPGJyIC8+
CjxiciAvPgpwb3J0dWdhbHRoZW1hbi5uZXQvbmVoYS1rb3pleS9ncnViLWRldmVsLTcxLnppcDxi
ciAvPgo8YnIgLz4KPGJyIC8+CjxiciAvPgo8YnI+PGJyPjxibG9ja3F1b3RlIHR5cGU9ImNpdGUi
Pk9uIDQvOC8yMSA3OjMwIFBNLCBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6IHdyb3RlOg0KPiBP
biA0LzgvMjEgNzoxMCBQTSwgSmF2aWVyIE1hcnRpbmV6IENhbmlsbGFzIHdyb3RlOg0KPj4+IEFu
eSBuZXdzIG9uIHRoaXM/IEkgYXNzdW1lIHRoaXMgc2hvdWxkIGJlIHRyaXZpYWwgdG8gZml4IHdo
ZW4gY29uc2lkZXJpbmcganVzdCB0aGUNCj4+DQo+PiBOb3QgeWV0LCBzb3JyeS4gSSBkaXNjdXNz
ZWQgYSBsaXR0bGUgYml0IHdpdGggUGV0ZXIgeWVzdGVyZGF5IGJ1dCBpdCdzIHN0cmFuZ2UNCj4+
IHRoYXQgb25seSBhZmZlY3RzIGlhNjQgYW5kIG5vdCB4NjQuIEknbGwgdHJ5IHRvIHRha2UgYSBs
b29rIGF0IHRoaXMgbmV4dCB3ZWVrLg0KPiANCj4gSXQncyBwcm9iYWJseSBjYXVzZWQgYnkgZGlm
ZmVyZW50IG5hdHVyYWwgYWxpZ25tZW50IHdoaWNoIGNhdXNlcyB0aGUgY29kZSBvbiB4ODZfNjQN
Cj4gdG8gbGFuZCBhdCB0aGUgcmlnaHQgcG9zaXRpb24gYXV0b21hdGljYWxseS4NCg0KT0ssIHNv
IEkgaGFkIGFub3RoZXIgZGlzY3Vzc2lvbiB3aXRoIE1pY2hhZWwgS2FyY2hlciB3aG8gYW5hbHl6
ZWQgdGhlIGJ1ZyBhbmQgdGhlDQpwcm9ibGVtIGlzIGFwcGFyZW50bHkgdGhhdCBhZnRlciB0aGUg
Y2hhbmdlLCBta2ltYWdlIGFkZHMgYW4gYWxpZ25tZW50IHRvIHRoZSBtb2R1bGUNCmFkZHJlc3Mg
d2hpY2ggaXQgZGlkIG5vdCBiZWZvcmUgdGhlIGNoYW5nZS4NCg0KQW5kIHRoZSBzdXNwaWNpb24g
d2h5IHRoaXMgYWZmZWN0cyBpYTY0IGFuZCBub3QgeDg2XzY0IGNvdWxkIGJlIHRoYXQgdGhlIG1v
ZHVsZSBkYXRhDQppcyBwcm9wZXJseSBhbGlnbmVkIGFzIG1raW1hZ2UgZXhwZWN0cyB3aGlsZSBp
dCdzIG5vdCBvbiBpYTY0Lg0KDQpBZHJpYW4NCg0KLS0gDQogLicnYC4gIEpvaG4gUGF1bCBBZHJp
YW4gR2xhdWJpdHoNCjogOicgOiAgRGViaWFuIERldmVsb3BlciAtIGdsYXViaXR6QGRlYmlhbi5v
cmcNCmAuIGAnICAgRnJlaWUgVW5pdmVyc2l0YWV0IEJlcmxpbiAtIGdsYXViaXR6QHBoeXNpay5m
dS1iZXJsaW4uZGUNCiAgYC0gICAgR1BHOiA2MkZGIDhBNzUgODRFMCAyOTU2IDk1NDYgIDAwMDYg
NzQyNiAzQjM3IEY1QjUgRjkxMw0KDQo8L2Jsb2NrcXVvdGU+

--b1_4C5eYzOYjQEHXaY4sHeuQZBGJy3B9PjrlHaMqMzbt8--


