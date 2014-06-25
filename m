Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wzr4y-0000Pf-1y
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2014 13:33:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57743)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Wzr4q-0000Jf-MU
	for grub-devel@gnu.org; Wed, 25 Jun 2014 13:33:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Wzr4l-0007JD-0W
	for grub-devel@gnu.org; Wed, 25 Jun 2014 13:33:44 -0400
Received: from mail-lb0-x232.google.com ([2a00:1450:4010:c04::232]:53975)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Wzr4k-0007It-Po
	for grub-devel@gnu.org; Wed, 25 Jun 2014 13:33:38 -0400
Received: by mail-lb0-f178.google.com with SMTP id 10so2115549lbg.9
	for <grub-devel@gnu.org>; Wed, 25 Jun 2014 10:33:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=6OVtqg8ITpyodt9omjon7WbdUYQr+zWRnWUQJ9PbDGc=;
	b=t9PUql54xkKk+fnm6bHizTeeeyuuNpXP9IqmnVkcyXLECahTr5jKbIjDeNmYvH94OY
	4VXt314Kqy8VF4pD/P2HYXIcVVojdEsMUKr+rJcPe4MyWZOQSNpHN0lKapcnpusBWxEO
	muuhOSkAomHzpW/XRmn2evS89vPwFpkwAas/XOpX8ZJdsLrn4RTgZUk8E3qSsFJdX97N
	tX31zgg7l61d9XKYSXZBManmvO2/ylKXYBWvbz7DgR7Kynx74wbjkZmpuB+JULfNJ8Aw
	Pj+VuVpf8QL+Ub/zndwKSZrWFSRjZu2yJ9lc37J2Pr4FcH4BFH66dkeCoIZjjJEgKbIV
	cRog==
X-Received: by 10.112.34.8 with SMTP id v8mr1756615lbi.106.1403717617162;
	Wed, 25 Jun 2014 10:33:37 -0700 (PDT)
Received: from opensuse.site (ppp94-29-76-101.pppoe.spdop.ru. [94.29.76.101])
	by mx.google.com with ESMTPSA id
	d6sm4255968lbc.45.2014.06.25.10.33.36 for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 25 Jun 2014 10:33:36 -0700 (PDT)
Date: Wed, 25 Jun 2014 21:33:35 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-install hidden options weirdness
Message-ID: <20140625213335.3e683422@opensuse.site>
In-Reply-To: <53AAD927.1000806@ubuntu.com>
References: <53AAD927.1000806@ubuntu.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::232
Cc: psusi@ubuntu.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Jun 2014 17:33:50 -0000

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQr3IFdlZCwg
MjUgSnVuIDIwMTQgMTA6MTM6NTkgLTA0MDANClBoaWxsaXAgU3VzaSA8cHN1c2lAdWJ1bnR1LmNv
bT4g0MnbxdQ6DQoNCj4gLS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KPiBIYXNo
OiBTSEExDQo+IA0KPiBBIHVzZXIgY29tcGxhaW5lZCB0aGF0IGdydWItaW5zdGFsbCBoYXMgc29t
ZSB1bmRvY3VtZW50ZWQgb3B0aW9ucyBzdWNoDQo+IGFzIC0tcm9vdC1kaXJlY3RvcnkuICBJIHN0
YXJ0ZWQgbG9va2luZyBpbnRvIGl0IGFuZCBub3RpY2VkIGEgbG90IG9mDQo+IHdlaXJkbmVzcyBo
ZXJlLg0KPiANCj4gMSkgIEl0IHNlZW1zIHRoYXQgLS1yb290LWRpcmVjdG9yeSB1c2VkIHRvIGp1
c3QgYmUgdXNlZCB0byBmaW5kIHRoZQ0KPiBib290IGRpcmVjdG9yeSBieSBhcHBlbmRpbmcgImJv
b3QiIHRvIHJvb3RkaXIuICAtLWJvb3QtZGlyZWN0b3J5IHdhcw0KPiBhZGRlZCBhcyBhIG1vcmUg
YXBwcm9wcmlhdGUgd2F5IHRvIGRpcmVjdGx5IHNwZWNpZnkgdGhhdC4gIFNob3VsZG4ndA0KPiB0
aGUgbWFuIHBhZ2UgbWVudGlvbiB0aGF0IGl0IHN0aWxsIGFjY2VwdHMgLS1yb290LWRpcmVjdG9y
eSBmb3INCj4gYmFja3dhcmRzIGNvbXBhdGliaWxpdHkgYnV0IGl0J3MgdXNlIGlzIGRlcHJlY2lh
dGVkPw0KPiANCg0KVGhpcyBjb3VsZCBiZSBjb25zaWRlcmVkIGFzIGVuZG9yc2VtZW50IHRvIGNv
bnRpbnVlIHRvIHVzZSBpdCAuLi4gIA0KDQo+IDIpICBJdCBzZWVtcyB0aGF0IC0tcm9vdC1kaXJl
Y3RvcnkgaGFzIGJlZW4gb3ZlcmxvYWRlZCB0byBzcGVjaWZ5IHRoZQ0KPiBlZmkgc3lzdGVtIGRp
cmVjdG9yeS4gIFRoaXMgc2VlbXMgbGlrZSBpdCB3YXMgdGhlIHdyb25nIHRoaW5nIHRvIGRvDQo+
IGFuZCBhZ2FpbiwgaXMgdG90YWxseSB1bmRvY3VtZW50ZWQuDQo+IA0KDQpXZSBhbHJlYWR5IGhh
dmUgLS1lZmktZGlyZWN0b3J5LiBXaHkgd291bGQgeW91IHdhbnQgdG8gZW5kb3JzZSB0aGlzDQph
cmNoYWljIHVzYWdlPyAgDQoNCj4gMykgIEl0IGFwcGVhcnMgdGhhdCAtLWdydWItc2V0dXAgdXNl
ZCB0byBhbGxvdyB5b3UgdG8gc3BlY2lmeSBhbg0KPiBhbHRlcm5hdGUgcHJvZ3JhbSB0byBydW4g
aW5zdGVhZCBvZiBncnViLXNldHVwLiAgTm93IGl0IHNlZW1zIHRvIGNoZWNrDQo+IGlmIGl0cyBh
cmd1bWVudCBpcyAic2V0dXAiIGFuZCBpZiBzbywgaGFzIHRoZSBzYW1lIGFmZmVjdCBhcw0KPiAt
IC0tbm8tYm9vdHNlY3RvciwgYW5kIG90aGVyd2lzZSBoYXMgbm8gZWZmZWN0LiAgVGhpcyBzZWVt
cyBjb21wbGV0ZWx5DQo+IHdyb25nLg0KPiANCg0KVGhpcyBjb3ZlcnMgdHdvIGNvbW1vbiB1c2Ug
Y2FzZXMga25vd24gdG8gbWUgYSkgdXNpbmcgaXQgZnJvbSB3aXRoaW4NCmJ1aWxkIGRpcmVjdG9y
eSB3aXRoIC0tZ3J1Yj1zZXR1cD0uL2dydWItc2V0dXAgYW5kIGIpIHVzaW5nIGl0IHRvDQpkaXNh
YmxlIGFjdHVhbCBpbnN0YWxsYXRpb24gd2l0aCAtLWdydWItc2V0dXA9L2Jpbi90cnVlLiBDdXJy
ZW50IGNvZGUNCmlzIGNvbXBhdGlibGUgd2l0aCB0aGVtLg0KDQpJIGtub3cgdGhhdCBzb21lIHBl
b3BsZSBkaWQgY3JlYXRpdmUgdGhpbmdzIHdpdGggZ3J1Yi1zZXR1cA0KcmVwbGFjZW1lbnQgLi4u
IGJ1dCBpdCBub3JtYWxseSBjYW4gYmUgZG9uZSB1c2luZyBncnViLW1raW1hZ2UgKw0Kd2hhdGV2
ZXIgcmVwbGFjZXMgZ3J1Yi1zZXR1cC4gVGhlIG9ubHkgdGhpbmcgSSBtaXNzIGluIHRoaXMgY2Fz
ZSBpcw0KYXV0b2RldGVjdGlvbiBvZiBuZWNlc3NhcnkgbW9kdWxlcyBhbmQgcHJlZml4LiBNYXkg
YmUgZ3J1Yi1wcm9iZSBjYW4NCmJlIGV4dGVuZGVkLg0KDQo+IDQpICBUaGUgc2ltaWxhciBhcmd1
bWVudHMgLS1ncnViLW1rcmVscGF0aCwgLS1ncnViLXByb2JlLA0KPiAtIC0tZ3J1Yi1lZGl0ZW52
LCBhbmQgLS1mb250IGFyZSBhY2NlcHRlZCBhbmQgY29tcGxldGVseSBpZ25vcmVkLiAgSWYNCj4g
dGhlIG9wdGlvbiBubyBsb25nZXIgd29ya3MsIGl0IHNob3VsZCBiZSByZW1vdmVkIHJhdGhlciB0
aGFuIHNpbGVudGx5DQo+IGlnbm9yZWQuICBBdCBsZWFzdCB0aGF0IHdheSB5b3UgZG9uJ3QgaGF2
ZSBwZW9wbGUgdXNpbmcgaXQgYW5kDQo+IHdvbmRlcmluZyB3aHkgaXQgaXNuJ3Qgd29ya2luZy4N
Cj4gDQoNCkFnYWluIC0gY29tbW9uIHVzZSBjYXNlIGlzIHVzaW5nIGp1c3QgYnVpbHQgZ3J1YiB3
aXRob3V0IGluc3RhbGxpbmcgaXQuDQpEbyB5b3UgaGF2ZSBleGFtcGxlIG9mIG90aGVyIG5vbi10
cml2aWFsIHVzZSBjYXNlcz8NCi0tLS0tQkVHSU4gUEdQIFNJR05BVFVSRS0tLS0tDQpWZXJzaW9u
OiBHbnVQRyB2Mi4wLjIyIChHTlUvTGludXgpDQoNCmlFWUVBUkVDQUFZRkFsT3JCKzhBQ2drUVI2
TE11dHBkOTR3SGhBQ2VMMDZ5K0VXVjhRWDFJZnl5ZTRXa25MM20NCitIOEFvSzdLWGtodUFvdGtT
RC9Qano0SjdMczNwSFNuDQo9WUN3UA0KLS0tLS1FTkQgUEdQIFNJR05BVFVSRS0tLS0tDQo=

