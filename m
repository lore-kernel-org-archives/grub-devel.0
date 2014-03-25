Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WSTpI-0004ST-AB
	for mharc-grub-devel@gnu.org; Tue, 25 Mar 2014 12:03:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59430)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WSTl8-0005kC-9F
	for grub-devel@gnu.org; Tue, 25 Mar 2014 12:03:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WSTgf-0001LW-Lz
	for grub-devel@gnu.org; Tue, 25 Mar 2014 11:59:21 -0400
Received: from mail-la0-x22a.google.com ([2a00:1450:4010:c03::22a]:45147)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WSTgf-0001LG-CG
	for grub-devel@gnu.org; Tue, 25 Mar 2014 11:54:49 -0400
Received: by mail-la0-f42.google.com with SMTP id ec20so531102lab.15
	for <grub-devel@gnu.org>; Tue, 25 Mar 2014 08:54:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=gIo/1fru2dMgGBAT1B+caxHubEOkDK9dAw5EcIFmJVg=;
	b=bsQXonJ110s4b//CvQ+I0VmorbC9HelpdRH7BtJ8pXovMgIptCY80cD7UKenDMF92B
	OPuBSD5/FAPlJ0b4n1GEM3VyZRxqH4UhlHNG1thQ+ARnLdTrNy1USvyxxCubXpplbaJ+
	xkKVTLC/R5yDTD2/qUHlGJ/DOVSACLAB5dZ0UXZ1Jq2uYbmzp9+xQVIhLplfr2/rmFYR
	Ugv9tp5qJtPsOuqQ2jLAwVXlkbs4vtW+Va9c78hXIhEHgk5PeR+OpAKn4brRkoVcvqVD
	Pd0Lwwm4bftZd6gXloDTy59ERmTbOTWIQB7emMCrJCG67TuiF8Ysjt39JtISplxkBAlR
	pa4g==
X-Received: by 10.152.37.137 with SMTP id y9mr49850879laj.8.1395762887541;
	Tue, 25 Mar 2014 08:54:47 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id jm3sm3484042lbc.29.2014.03.25.08.54.46
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 25 Mar 2014 08:54:46 -0700 (PDT)
Date: Tue, 25 Mar 2014 19:54:46 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe --target=disk not documented
Message-ID: <20140325195446.75919054@opensuse.site>
In-Reply-To: <5331A26D.1060008@ubuntu.com>
References: <5331A26D.1060008@ubuntu.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22a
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
X-List-Received-Date: Tue, 25 Mar 2014 16:03:42 -0000

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQr3IFR1ZSwg
MjUgTWFyIDIwMTQgMTE6MzY6MTMgLTA0MDANClBoaWxsaXAgU3VzaSA8cHN1c2lAdWJ1bnR1LmNv
bT4g0MnbxdQ6DQoNCj4gLS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KPiBIYXNo
OiBTSEExDQo+IA0KPiBJIG5vdGljZWQgdGhhdCAtLXRhcmdldD1kaXNrIGlzIG5vdCBtZW50aW9u
ZWQgaW4gZWl0aGVyIHRoZSBncnViLXByb2JlDQo+IG1hbiBwYWdlLCBub3IgLS1oZWxwLg0KPiAN
Cg0KSXQgaXMgaW4gY3VycmVudCBtYXN0ZXIgKG1hbiBwYWdlIGlzIGF1dG9nZW5lcmF0ZWQgZnJv
bSAtLWhlbHAgb3V0cHV0KS4NCg0KPiBBbHNvIEkgbm90aWNlZCB0aGF0IGl0IGdpdmVzIG5vIG91
dHB1dCwgb3IgZXJyb3IgZm9yIGx2bSBkaXNrczoNCj4gDQo+IGdydWItcHJvYmUgLS10YXJnZXQ9
ZGlzayAvDQo+ICNubyBvdXRwdXQgb3IgZXJyb3INCj4gZ3J1Yi1wcm9iZSAtLXRhcmdldD1kZXZp
Y2UgLw0KPiAvZGV2L21hcHBlci9kZXZzZXJ2LXJvb3QNCj4gZ3J1Yi1wcm9iZSAtLXRhcmdldD1k
aXNrIC1kIC9kZXYvbWFwcGVyL2RldnNlcnYtcm9vdA0KPiAjbm8gb3V0cHV0IG9yIGVycm9yDQo+
IGdydWItcHJvYmUgLS10YXJnZXQ9ZGlzayAtZCAvZGV2L21hcHBlci9tZDANCj4gL2Rldi9tZDAN
Cj4gDQo+IFdoeSBkb2VzIGl0IGFwcGVhciB0byBnaXZlIHRoZSBzYW1lIG91dHB1dCBhcyAtLXRh
cmdldD1kZXZpY2Ugd2hlbiBydW4NCj4gb24gbWQgb3Igc2QgZGV2aWNlcywgdGhlbiBub3RoaW5n
IGZvciBsdm0/DQo+IA0KDQpUaGVyZSB3YXMgcXVpdGUgYSBudW1iZXIgb2YgY2hhbmdlcyBpbiBt
YXN0ZXIgcmVsYXRlZCB0byBkZXZpY2UtbWFwcGVyDQpoYW5kbGluZyBzbyBJIHN1Z2dlc3QgeW91
IHJldGVzdCB1c2luZyBjdXJyZW50IEhFQUQuDQoNCmJvckBvcGVuc3VzZTp+L2J1aWxkL2dydWI+
IHN1ZG8gLi9ncnViLXByb2JlIC0tdGFyZ2V0IGRpc2sgLS1kZXZpY2UgL2Rldi9tYXBwZXIvc3lz
dGVtLXJvb3QNCi9kZXYvbWFwcGVyL3N5c3RlbS1yb290DQpib3JAb3BlbnN1c2U6fi9idWlsZC9n
cnViPiANCg0KLS0tLS1CRUdJTiBQR1AgU0lHTkFUVVJFLS0tLS0NClZlcnNpb246IEdudVBHIHYy
LjAuMjIgKEdOVS9MaW51eCkNCg0KaUVZRUFSRUNBQVlGQWxNeHBzWUFDZ2tRUjZMTXV0cGQ5NHdp
SVFDZ3dLY0djb1A5ZldsbklFekJYKys0SVhwNQ0KakV3QW4yalpmSmx2aWJVTjFxOTRzU1lPSHJv
UVhnK1kNCj12N2xIDQotLS0tLUVORCBQR1AgU0lHTkFUVVJFLS0tLS0NCg==

