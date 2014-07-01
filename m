Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X20lN-0006Ic-FO
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2014 12:18:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41156)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1X20lF-0006HP-Mr
	for grub-devel@gnu.org; Tue, 01 Jul 2014 12:18:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1X20l9-0003Gz-Ve
	for grub-devel@gnu.org; Tue, 01 Jul 2014 12:18:25 -0400
Received: from mail-lb0-x22e.google.com ([2a00:1450:4010:c04::22e]:49512)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1X20l9-0003GA-Nb
	for grub-devel@gnu.org; Tue, 01 Jul 2014 12:18:19 -0400
Received: by mail-lb0-f174.google.com with SMTP id u10so7162483lbd.33
	for <grub-devel@gnu.org>; Tue, 01 Jul 2014 09:18:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=CyJfln8KCfPmZyXaf5JNw6fg9iDihkFGWrf96UbBsSs=;
	b=fS/f38Hs8stoPwWiLFsSfJdxeauJ1c+Ab5vyC+vf/DEVTGar7mitMWi0UY0FFSQoQE
	dC8pKI+IqeK5IYoK7YhQaivD9bR6sC3ckdZo0zxTmendvjBp5mUPSmswKA5z8z2DEvqx
	F7kGTMW+W2f1Q2i+0xg94f/qDM1j2n3I/ZGaWXrsdE49ir2QPLbaod1MlPCmAC8Rs2Jf
	pYYNDKk9Pv401J1g3yj7PepCENMrszIYVG8KjWjvSAMmVOSQIrOLY5ImKTusdmxbTJHH
	dxOR8LmRf3cNG36YsTxwNGSXtXLivAG7rGFqugVqqA+LHn/I3jcXHJw1aWk8/zn4dNpQ
	y69A==
X-Received: by 10.112.180.225 with SMTP id dr1mr7646159lbc.51.1404231497627;
	Tue, 01 Jul 2014 09:18:17 -0700 (PDT)
Received: from opensuse.site (ppp94-29-76-101.pppoe.spdop.ru. [94.29.76.101])
	by mx.google.com with ESMTPSA id
	e8sm16773069lbo.10.2014.07.01.09.18.16 for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 01 Jul 2014 09:18:16 -0700 (PDT)
Date: Tue, 1 Jul 2014 20:18:14 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Loading a 32 bit kernel from 64 bit grub-xen
Message-ID: <20140701201814.6234200d@opensuse.site>
In-Reply-To: <53B2DC70.1040109@ubuntu.com>
References: <53B2DC70.1040109@ubuntu.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22e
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
X-List-Received-Date: Tue, 01 Jul 2014 16:18:31 -0000

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQr3IFR1ZSwg
MDEgSnVsIDIwMTQgMTI6MDY6MDggLTA0MDANClBoaWxsaXAgU3VzaSA8cHN1c2lAdWJ1bnR1LmNv
bT4g0MnbxdQ6DQoNCj4gLS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KPiBIYXNo
OiBTSEExDQo+IA0KPiBJIGhhdmUgYmVlbiB0cnlpbmcgdG8gZml4IGdydWIgdG8gbG9hZCBhIDMy
IGJpdCBrZXJuZWwgZnJvbSB0aGUgNjQgYml0DQo+IHhlbiBidWlsZC4gIEFmdGVyIGZpeGluZyB1
cCBvbmUgb3IgdHdvIG1pbm9yIGlzc3VlcyB3aXRoIHRoZSBlbGYNCj4gbG9hZGVyLCBJIGJlbGll
dmUgSSBub3cgaGF2ZSBpdCB0byB0aGUgcG9pbnQgd2hlcmUgaXQganVtcHMgY29ycmVjdGx5DQo+
IHRvIHRoZSAzMiBiaXQga2VybmVsIGFuZCBpdCBjcmFzaGVzIHRoZXJlLCBzaW5jZSBpdCBpcyAz
MiBiaXQgY29kZQ0KPiBzdGlsbCBleGVjdXRpbmcgb24gYSBjcHUgaW4gNjQgYml0IG1vZGUuICBU
aGUgcXVlc3Rpb24gaXMgaG93IHRvDQo+IHJldHVybiB0aGUgY3B1IHRvIDMyIGJpdCBtb2RlICp1
bmRlciB4ZW4qPw0KPiANCg0KSUlSQyBpdCB3YXMgYWxyZWFkeSBkaXNjdXNzZWQgbm90IGxvbmcg
YWdvIGFuZCBpdCBzZWVtcyB0byBiZSBYZW4NCmxpbWl0YXRpb24uIFlvdSBwcm9iYWJseSBuZWVk
IHRvIGFzayBvbiB4ZW4tZGV2ZWwgdG8gYmUgc3VyZS4NCg0KSXMgaXQgbm90IG1vcmUgc2ltcGxl
IHRvIHVzZSAzMiBiaXQgZ3J1YiB3aXRoIDMyIGJpdCBrZXJuZWwgdG8gc3RhcnQNCndpdGg/IA0K
LS0tLS1CRUdJTiBQR1AgU0lHTkFUVVJFLS0tLS0NClZlcnNpb246IEdudVBHIHYyLjAuMjIgKEdO
VS9MaW51eCkNCg0KaUVZRUFSRUNBQVlGQWxPeTMwWUFDZ2tRUjZMTXV0cGQ5NHhtMkFDZlVsMUJD
RktnRHpMMytFM2QyMmltSXJwcw0KQlk4QW4yNkltUGFrZ0dQQmpRK1M1Y1pTUzhJMTl6dTUNCj10
RWhPDQotLS0tLUVORCBQR1AgU0lHTkFUVVJFLS0tLS0NCg==

