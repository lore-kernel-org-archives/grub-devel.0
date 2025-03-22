Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C14BC35FFC
	for <grub-devel@archiver.kernel.org>; Sat, 22 Mar 2025 08:43:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvuRO-0001Ey-Vy; Sat, 22 Mar 2025 04:42:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1tvuRI-0001D4-3G
 for grub-devel@gnu.org; Sat, 22 Mar 2025 04:42:45 -0400
Received: from mail-40136.protonmail.ch ([185.70.40.136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1tvuRE-0000GC-5k
 for grub-devel@gnu.org; Sat, 22 Mar 2025 04:42:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1742632954; x=1742892154;
 bh=hXNMBukX9Jkwcj/FJ864Uv53zJkjyuQRLSfYPmgfY6A=;
 h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector:List-Unsubscribe:List-Unsubscribe-Post;
 b=f0iI2KT4Ldiu87zG4xsSXNFtn9Joa8SKWka98DLcf8BH6VUqShQ/p50mUtu8Qf8uT
 dZyuz1jWDh2UZUnmRx3KAt0iuGO3aH6r4jD0MAw6EYYtXuaygvHYxTAKFuR+t6nRWA
 o79aEC4Gh2IbeE7pVDDSU+js9xXktVbItAM1gKM2MA8DuMH42NSphXGNa/QepbcDjD
 VxrDOxPTSLTe0gEJJJfzkzoQFx/ILsAqQSf16wVDUFz8dAUjEs4oPF5j4Mz6EkphM4
 lY14SzByQFfvGfiiKsX/KxVcx25zKmhn3qpUBUuGE+ySu920rhfqVVKQnAu7zKM+C/
 oe3GvqxyUza9Q==
Date: Sat, 22 Mar 2025 08:42:32 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Subject: Re: [RFC] Rust in GRUB
Message-ID: <xlaszckjsJ2RaEvB79J23nl3ERNXzLzaOypACV9TPrwVlYAdDK5CCSG0Hmswt-GPQP3Zk5a0uLx-YkSw1qJp5KADS2-G91K6k_5VD08iBrw=@fomin.one>
In-Reply-To: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
References: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
Feedback-ID: 10594471:user:proton
X-Pm-Message-ID: 7aca50c3320a592df4a219a71512ac8bc55aaa2f
MIME-Version: 1.0
Received-SPF: pass client-ip=185.70.40.136; envelope-from=maxim@fomin.one;
 helo=mail-40136.protonmail.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6853330999595988536=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6853330999595988536==
Content-Type: multipart/alternative;
 boundary="b1=_FjBRDFjSrgBqzOu3SawiEHSNqLmJGa7rRC6Czu3kyR0"

--b1=_FjBRDFjSrgBqzOu3SawiEHSNqLmJGa7rRC6Czu3kyR0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64

T24gRnJpZGF5LCBNYXJjaCAyMXN0LCAyMDI1IGF0IDg6NTEgUE0sIFZsYWRpbWlyICdwaGNvZGVy
JyBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IEhlbGxvLCBJIHdhcyBw
bGF5aW5nIHdpdGggYWRkaW5nIFJ1c3QgZW1iZWRkZWQgaW4gR1JVQi4gSeKAmXZlIHB1c2hlZCBy
ZXN1bHRzIHRvIDIgcmVwb3M6Cj4gTW9kdWxlIGdvZXMgdG8gaHR0cHM6Ly9naXRodWIuY29tL3Bo
Y29kZXIvZ3J1Yi1ydXN0LWhlbGxvL3RyZWUvbWFzdGVyCj4gQ2hhbmdlcyBpbiBHUlVCIGFyZSBm
b3VuZCBhdCBodHRwczovL2dpdGh1Yi5jb20vcGhjb2Rlci9HUlVCL3RyZWUvcnVzdAo+IE5vdGVz
IG9uIGltcGxlbWVudGF0aW9uOgo+IE9ubHkgaTM4Ni1wYyBpcyBpbXBsZW1lbnRlZCByaWdodCBu
b3cgYnV0IGl04oCZcyBub3QgYSB0ZWNobmljYWwgbGltaXQsIGp1c3Qgb3RoZXJzIGFyZSBub3Qg
aW1wbGVtZW50ZWQgeWV0Lgo+IEkgY2hhbmdlZCBHUlVCIHRvIHVzZSBFVF9EWU4gKC5zbykgYmlu
YXJpZXMgYXMgbW9kdWxlcyBpbnN0ZWFkIG9mIEVUX1JFTCAoLm8pLgo+IEkgZGlzYWJsZWQgbXJl
Z3Bhcm09My4gLVogcmVncGFybT0zIGluIFJ1c3QgZ2VuZXJhbGx5IHdvcmtzIGJ1dCB0aGUgY2Fs
bHMgdG8gbWVtY3B5KCkgc3RpbGwgdXNlcyByZWdwYXJtPTAgY2FsbGluZyBjb252ZW50aW9uLiBQ
ZXJoYXBzIGl04oCZcyBhIGJ1ZyBvbiBSdXN0IHNpZGUsIHBlcmhhcHMgd2UgbmVlZCBhbiBhZGFw
dGVyIG9uIG91ciBzaWRlLgo+IEl04oCZcyBjb21waWxlZCB3aXRoIHBhbmljPWFib3J0LiBVbndp
bmRpbmcgcGFuaWNzIHJlcXVpcmUgcnVzdF9laF9wZXJzb25hbGl0eSB0aGF0IGlzbuKAmXQgaW1w
bGVtZW50ZWQgeWV0Lgo+IHNyYy9saWIucnMgaXMgYW4gZXhhbXBsZSBvZiBoZWxsbyB3b3JsZCBh
bmQgZ3J1Yl9saWIucnMgaXMgYSBncnViLXJ1c3QgYWRhcHRlci4gSWRlYWxseSB0aGV5IHNob3Vs
ZCBiZSBpbiBzZXBhcmF0ZSBjcmF0ZXMKPiBFdmVyeSBtb2R1bGUgbm93IHB1bGxzIGluIHJ1c3Qg
cnVudGltZS4gSWRrIGhvdyB0byBzd2l0Y2ggdG8gYSBzaGFyZWQgcnVudGltZQo+IENvbnNpZGVy
IGl0IG1vcmUgYW4gZXhwZXJpbWVudCBhbmQgcmVxdWVzdCBmb3IgY29tbWVudHMgdGhhbiBhIHdv
cmtpbmcgcHJvZHVjdC4gSSB3b3VsZCBiZSBpbnRlcmVzdGVkIHRvIGhlYXIgYW55IGNvbW1lbnRz
LiBFc3BlY2lhbGx5IGl04oCZcyBpbnRlcmVzdGluZyB0byBoZWFyIGZyb20gUnVzdCBmb2xrcyBh
cyB0byBob3cgdG8gbWFrZSBpdCBtb3JlIGlkaW9tYXRpYyBSdXN0LgoKSSBmb3VuZCBpdCBpbmRp
Y2F0aXZlIHRoYXQgdGhlIHBvc3QgYWJvdXQgaW50cm9kdWNpbmcgUnVzdCBpbnRvIHRoZSBwcm9q
ZWN0IGxhY2tzIGFueSB0ZWNobmljYWwgZGlzY3Vzc2lvbiBhYm91dCB0aGUgbWVyaXRzIG9mIGRv
aW5nIHNvLiBUaGlzIGFncmVlcyB3aXRoIHRoZSBSdXN0IGNyaXRpY2lzbSBwb2ludCB0aGF0IGJy
aW5naW5nIFJ1c3QgaW50byBwcm9qZWN0IGlzIG9mdGVuIGNhdXNlZCBieSBwcm9ncmFtbWVycyB3
YW50aW5nIHRvIHNob3cgb2ZmICgibWUvcHJvamVjdCBpcyBjb29sIGJlY2F1c2UgaXQgaGFzIFJ1
c3QiKSByYXRoZXIgdGhhbiB0ZWNobmljYWwgbWVyaXRzLgoKQmVzdCByZWdhcmRzLApNYXhpbSBG
b21pbg==

--b1=_FjBRDFjSrgBqzOu3SawiEHSNqLmJGa7rRC6Czu3kyR0
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0iZm9udC1mYW1pbHk6IEFyaWFsLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDE0
cHg7Ij48ZGl2IGNsYXNzPSJwcm90b25tYWlsX3F1b3RlIj4NCiAgICAgICAgT24gRnJpZGF5LCBN
YXJjaCAyMXN0LCAyMDI1IGF0IDg6NTEgUE0sIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtv
ICZsdDtwaGNvZGVyQGdtYWlsLmNvbSZndDsgd3JvdGU6PGJyPg0KICAgICAgICA8YmxvY2txdW90
ZSBjbGFzcz0icHJvdG9ubWFpbF9xdW90ZSIgdHlwZT0iY2l0ZSI+DQogICAgICAgICAgICA8ZGl2
IGRpcj0iYXV0byI+SGVsbG8sIEkgd2FzIHBsYXlpbmcgd2l0aCBhZGRpbmcgUnVzdCBlbWJlZGRl
ZCBpbiBHUlVCLiBJ4oCZdmUgcHVzaGVkIHJlc3VsdHMgdG8gMiByZXBvczo8ZGl2IGRpcj0iYXV0
byI+TW9kdWxlIGdvZXMgdG8gPGEgcmVsPSJub3JlZmVycmVyIG5vZm9sbG93IG5vb3BlbmVyIiB0
YXJnZXQ9Il9ibGFuayIgaHJlZj0iaHR0cHM6Ly9naXRodWIuY29tL3BoY29kZXIvZ3J1Yi1ydXN0
LWhlbGxvL3RyZWUvbWFzdGVyIj5odHRwczovL2dpdGh1Yi5jb20vcGhjb2Rlci9ncnViLXJ1c3Qt
aGVsbG8vdHJlZS9tYXN0ZXI8L2E+PC9kaXY+PGRpdiBkaXI9ImF1dG8iPkNoYW5nZXMgaW4gR1JV
QiBhcmUgZm91bmQgYXQgPGEgcmVsPSJub3JlZmVycmVyIG5vZm9sbG93IG5vb3BlbmVyIiB0YXJn
ZXQ9Il9ibGFuayIgaHJlZj0iaHR0cHM6Ly9naXRodWIuY29tL3BoY29kZXIvR1JVQi90cmVlL3J1
c3QiPmh0dHBzOi8vZ2l0aHViLmNvbS9waGNvZGVyL0dSVUIvdHJlZS9ydXN0PC9hPjwvZGl2Pjxk
aXYgZGlyPSJhdXRvIj5Ob3RlcyBvbiBpbXBsZW1lbnRhdGlvbjo8L2Rpdj48ZGl2IGRpcj0iYXV0
byI+T25seSBpMzg2LXBjIGlzIGltcGxlbWVudGVkIHJpZ2h0IG5vdyBidXQgaXTigJlzIG5vdCBh
IHRlY2huaWNhbCBsaW1pdCwganVzdCBvdGhlcnMgYXJlIG5vdCBpbXBsZW1lbnRlZCB5ZXQuIDwv
ZGl2PjxkaXYgZGlyPSJhdXRvIj5JIGNoYW5nZWQgR1JVQiB0byB1c2UgRVRfRFlOICguc28pIGJp
bmFyaWVzIGFzIG1vZHVsZXMgaW5zdGVhZCBvZiBFVF9SRUwgKC5vKS48L2Rpdj48ZGl2IGRpcj0i
YXV0byI+SSBkaXNhYmxlZCBtcmVncGFybT0zLiAtWiByZWdwYXJtPTMgaW4gUnVzdCBnZW5lcmFs
bHkgd29ya3MgYnV0IHRoZSBjYWxscyB0byBtZW1jcHkoKSBzdGlsbCB1c2VzIHJlZ3Bhcm09MCBj
YWxsaW5nIGNvbnZlbnRpb24uIFBlcmhhcHMgaXTigJlzIGEgYnVnIG9uIFJ1c3Qgc2lkZSwgcGVy
aGFwcyB3ZSBuZWVkIGFuIGFkYXB0ZXIgb24gb3VyIHNpZGUuPC9kaXY+PGRpdiBkaXI9ImF1dG8i
Pkl04oCZcyBjb21waWxlZCB3aXRoIHBhbmljPWFib3J0LiBVbndpbmRpbmcgcGFuaWNzIHJlcXVp
cmUgcnVzdF9laF9wZXJzb25hbGl0eSB0aGF0IGlzbuKAmXQgaW1wbGVtZW50ZWQgeWV0LjwvZGl2
PjxkaXYgZGlyPSJhdXRvIj5zcmMvPGEgcmVsPSJub3JlZmVycmVyIG5vZm9sbG93IG5vb3BlbmVy
IiB0YXJnZXQ9Il9ibGFuayIgaHJlZj0iaHR0cDovL2xpYi5ycyI+bGliLnJzPC9hPiBpcyBhbiBl
eGFtcGxlIG9mIGhlbGxvIHdvcmxkIGFuZCA8YSByZWw9Im5vcmVmZXJyZXIgbm9mb2xsb3cgbm9v
cGVuZXIiIHRhcmdldD0iX2JsYW5rIiBocmVmPSJodHRwOi8vZ3J1Yl9saWIucnMiPmdydWJfbGli
LnJzPC9hPiBpcyBhIGdydWItcnVzdCBhZGFwdGVyLiBJZGVhbGx5IHRoZXkgc2hvdWxkIGJlIGlu
IHNlcGFyYXRlIGNyYXRlczwvZGl2PjxkaXYgZGlyPSJhdXRvIj5FdmVyeSBtb2R1bGUgbm93IHB1
bGxzIGluIHJ1c3QgcnVudGltZS4gSWRrIGhvdyB0byBzd2l0Y2ggdG8gYSBzaGFyZWQgcnVudGlt
ZTwvZGl2PjxkaXYgZGlyPSJhdXRvIj5Db25zaWRlciBpdCBtb3JlIGFuIGV4cGVyaW1lbnQgYW5k
IHJlcXVlc3QgZm9yIGNvbW1lbnRzIHRoYW4gYSB3b3JraW5nIHByb2R1Y3QuIEkgd291bGQgYmUg
aW50ZXJlc3RlZCB0byBoZWFyIGFueSBjb21tZW50cy4gRXNwZWNpYWxseSBpdOKAmXMgaW50ZXJl
c3RpbmcgdG8gaGVhciBmcm9tIFJ1c3QgZm9sa3MgYXMgdG8gaG93IHRvIG1ha2UgaXQgbW9yZSBp
ZGlvbWF0aWMgUnVzdC48L2Rpdj48ZGl2IGRpcj0iYXV0byI+PGJyPjwvZGl2PjwvZGl2Pg0KDQog
ICAgICAgIDwvYmxvY2txdW90ZT48L2Rpdj48ZGl2IGNsYXNzPSJwcm90b25tYWlsX3F1b3RlIj48
YnI+PC9kaXY+PGRpdiBjbGFzcz0icHJvdG9ubWFpbF9xdW90ZSI+SSBmb3VuZCBpdCBpbmRpY2F0
aXZlIHRoYXQgdGhlIHBvc3QgYWJvdXQgaW50cm9kdWNpbmcgUnVzdCBpbnRvIHRoZSBwcm9qZWN0
IGxhY2tzIGFueSB0ZWNobmljYWwgZGlzY3Vzc2lvbiBhYm91dCB0aGUgbWVyaXRzIG9mIGRvaW5n
IHNvLiBUaGlzIGFncmVlcyB3aXRoIHRoZSBSdXN0IGNyaXRpY2lzbSBwb2ludCB0aGF0IGJyaW5n
aW5nIFJ1c3QgaW50byBwcm9qZWN0IGlzIG9mdGVuIGNhdXNlZCBieSBwcm9ncmFtbWVycyB3YW50
aW5nIHRvIHNob3cgb2ZmICgibWUvcHJvamVjdCBpcyBjb29sIGJlY2F1c2UgaXQgaGFzIFJ1c3Qi
KSByYXRoZXIgdGhhbiB0ZWNobmljYWwgbWVyaXRzLjwvZGl2PjxkaXYgY2xhc3M9InByb3Rvbm1h
aWxfcXVvdGUiPjxicj48L2Rpdj48ZGl2IGNsYXNzPSJwcm90b25tYWlsX3F1b3RlIj5CZXN0IHJl
Z2FyZHMsPC9kaXY+PGRpdiBjbGFzcz0icHJvdG9ubWFpbF9xdW90ZSI+TWF4aW0gRm9taW48L2Rp
dj48L2Rpdj4=


--b1=_FjBRDFjSrgBqzOu3SawiEHSNqLmJGa7rRC6Czu3kyR0--



--===============6853330999595988536==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6853330999595988536==--


