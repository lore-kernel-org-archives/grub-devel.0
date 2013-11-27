Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlkJR-0007D0-6M
	for mharc-grub-devel@gnu.org; Wed, 27 Nov 2013 13:58:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlkJH-0007By-LV
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:58:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlkJ9-0003mT-3a
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:58:03 -0500
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:37127)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlkJ8-0003mJ-S8
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:57:55 -0500
Received: by mail-lb0-f182.google.com with SMTP id u14so5556627lbd.41
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 10:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=SHkF5Gu7W1tRGoBfbT+d/KwwdQLod4xgurBDk+AP3p8=;
	b=lxMwTDBLO7+yaVJr1xB2k0kGHka+F/vn3fwPSM9AkSe4m3X6H+PPL7MHSucIj4L/8/
	GHP7xV13yGP72jHx3D9DCtjppvB1BTlKpBP0B7EVp4iANpUXH5VsMPhysbyXqYbwndyr
	6Jad2ZGgG1dtj38SjE9Hy1W65yUTjxdbMYAG/gPnVvGoS7z5MlYeJHU10UJBO0TyESc8
	6Qhxas/G4kehRNttBoS2UPTDf8U5Hcx5BB/iM8BK/R5XJb13IK99XnjZ1WPtclZ4x8qK
	aH0LQI70qD93WtWEFD/6ckngtH13Egp3xM+i9FIKtNV+Ut+qsjhuGmJSnsSC0hLQJZUm
	L9Kg==
X-Received: by 10.112.155.198 with SMTP id vy6mr12203lbb.91.1385578673609;
	Wed, 27 Nov 2013 10:57:53 -0800 (PST)
Received: from opensuse.site (ppp91-76-170-113.pppoe.mtu-net.ru.
	[91.76.170.113])
	by mx.google.com with ESMTPSA id z3sm41219220lag.10.2013.11.27.10.57.52
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Wed, 27 Nov 2013 10:57:52 -0800 (PST)
Date: Wed, 27 Nov 2013 22:57:52 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: PATCH: added GRUB command to get and set (U)EFI firmware variables
Message-ID: <20131127225752.153b1495@opensuse.site>
In-Reply-To: <52963D99.5020902@gmail.com>
References: <5293C281.4080601@gmail.com>
	<CAEaD8JOM7tdyZToFAWem6WE7TTd5_q2o-0angiYSmVnokYWZrw@mail.gmail.com>
	<5293C927.8080208@gmail.com> <5293CA3A.7090702@gmail.com>
	<5293CF1F.9070009@gmail.com> <5293E9B0.3090804@gmail.com>
	<52963D99.5020902@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::236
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
X-List-Received-Date: Wed, 27 Nov 2013 18:58:12 -0000

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQrQkiBXZWQs
IDI3IE5vdiAyMDEzIDEzOjQ0OjQxIC0wNTAwDQpTZXZlbkJpdHMgPHNldmVuYml0c3RlY2hAZ21h
aWwuY29tPiDQv9C40YjQtdGCOg0KDQo+IC0tLS0tQkVHSU4gUEdQIFNJR05FRCBNRVNTQUdFLS0t
LS0NCj4gSGFzaDogU0hBMQ0KPiANCj4gT24gMTEvMjUvMjAxMyAwNzoyMiBQTSwgVmxhZGltaXIg
J8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6DQo+ID4gT24gMjUuMTEuMjAxMyAy
MzoyOCwgU2V2ZW5CaXRzIHdyb3RlOg0KPiA+PiANCj4gPj4gT24gMTEvMjUvMjAxMyAwNTowNyBQ
TSwgVmxhZGltaXIgJz8tY29kZXIvcGhjb2RlcicgU2VyYmluZW5rbw0KPiA+PiB3cm90ZToNCj4g
Pj4+IE9uIDI1LjExLjIwMTMgMjM6MDMsIFNldmVuQml0cyB3cm90ZToNCj4gPj4+PiANCj4gPj4+
PiBUaGFua3MgZm9yIHlvdXIgcXVpY2sgcmVwbHkuDQo+ID4+Pj4gDQo+ID4+Pj4gSSBqdXN0IGhh
dmUgYSBjb3VwbGUgb2YgcXVlc3Rpb25zLiBIb3cgZG8geW91IHByZWZlciBJIGFsbG93DQo+ID4+
Pj4gdGhlIHVzZXIgdG8gc3BlY2lmeSB0aGUgdmVuZG9yIFVVSUQ/IEJ5IHR5cGluZyBpdCBpbiB2
aWEgdGhlDQo+ID4+Pj4ga2V5Ym9hcmQ/IEFuZCBzZWNvbmRseSwgYnkgc2F5aW5nIGl0IG5lZWRz
ICJyZWFkYWJsZSBhbGlhc2VzDQo+ID4+Pj4gZm9yIGtub3duIHR5cGVzIiBkbyB5b3UgbWVhbiB0
aGF0IHRoZXJlIHNob3VsZCBiZSBhIGZ1bmN0aW9uDQo+ID4+Pj4gdG8gc2V0IGFuIGludGVnZXIs
IG9uZSB0byBzZXQgYSBib29sZWFuLCBldGM/DQo+ID4+Pj4gDQo+ID4+PiBJIG1lYW50IGZvciBV
VUlEcy4gRS5nLiBvbmUgYWxpYXMgImVmaSIgZm9yIHNoYXJlZCBzcGFjZSwNCj4gPj4+ICJhcHBs
ZSIgZm9yIGFwcGxlIGFuZCBzbyBvbi4NCj4gPj4gU28gb3RoZXIgdGhhbiBhIGdlbmVyaWMgdmFy
aWFibGUgVVVJRCBhbmQgQXBwbGUsIGFyZSB0aGVyZSBvdGhlcnMNCj4gPj4gdGhhdCB5b3UgdGhp
bmsgbWlnaHQgYmUgbmVjZXNzYXJ5PyBJIGNhbiB0cnkgYW5kIHB1dCBpbiBzb21lDQo+ID4+IGNv
bW1vbiBvbmVzIGJ1dCBtYW51ZmFjdHVyZXJzIG1heSBub3QgZGlzY2xvc2Ugd2hhdCB0aGVpcg0K
PiA+PiBzcGVjaWZpYyBVVUlEcyBhcmUuDQo+ID4+IA0KPiA+IEknZCBpbmNsdWRlIGEgY29tbWFu
ZCB0byBsaXN0IHZhcmlhYmxlcyAoaW50ZXJhY3RpdmVseSkuIFdlIHdvdWxkDQo+ID4gcHJldHR5
IHF1aWNrbHkgY29sbGVjdCBtb3N0IGNvbW1vbiBVVUlEcyB0aGlzIHdheS4NCj4gDQo+IFNvLCBJ
J3ZlIGdvdCBhIGNvbW1hbmQgd3JpdHRlbiB0byBwcmludCBvdXQgdGhlIHN5c3RlbSdzIGZpcm13
YXJlDQo+IHZhcmlhYmxlcy4gVHJvdWJsZSBpcyBJJ20gbm90IHN1cmUgd2hhdCB0aGUgYmVzdCB3
YXkgd291bGQgYmUgdG8gcHJpbnQNCj4gb3Igb3RoZXJ3aXNlIGRpc3BsYXkgdGhlIFVVSURzIGdh
dGhlcmVkIHNvIHRoYXQgd2UgY2FuIGNvbGxlY3QgdGhlbS4NCj4gDQoNCkkgdGhpbmsgaXQgaXMg
cmF0aGVyIHByZW1hdHVyZSBhdCB0aGlzIHBvaW50LiBXaGF0IGlzIG5lZWRlZCBmaXJzdCBpcw0K
c2FuZSBmcmFtZXdvcmsgZm9yIGhhbmRsaW5nIEVGSSB2YXJpYWJsZXMsIHdoaWNoIG1lYW5zIC0g
aGFuZGxpbmcgR1VJRCwNCm9wdGlvbnMgKGR1cmluZyBzZXQgb3IgYXMgZmlsdGVyIGluIGxpc3Rp
bmcgdmFyaWFibGVzKSBhbmQgY29udmVyc2lvbiBvZg0KYXJiaXRyYXJ5IGJpbmFyeSBkYXRhIGZy
b20vdG8gZXh0ZXJuYWwgcHJpbnRhYmxlIHJlcHJlc2VudGF0aW9uLg0KDQo+IA0KPiA+Pj4gQnV0
IHR5cGUgb2YgdmFyaWFibGUgaXMgYWxzbyBhbiBpc3N1ZSBhbmQgdGhlcmUgc2hvdWxkIGJlIGF0
DQo+ID4+PiBsZWFzdCBmb2xsb3dpbmcgYXZhaWxhYmxlOiBoZXggLSB0cmFuc2Zvcm0gYWxsIGlu
IGhleCB1dGYxNiAtDQo+ID4+PiBkZWNvZGUgdXRmMTYgaW50byB1dGY4IFByb2JhYmx5IG1vcmUs
IGRpZG4ndCByZWFsbHkgbG9vayBpbnRvDQo+ID4+PiBpc3N1ZQ0KPiA+PiBJIHNlZSwgb2theSwg
SSdsbCBhZGQgc29tZSBpbi4NCj4gPj4NCg0KDQpZZXMsIHBsZWFzZS4gQWRkaW5nIGFsaWFzZXMg
Zm9yIEdVSUQgY2FuIGFsd2F5cyBjb21lIGxhdGVyIGFuZCBpcyBub3QNCnJlYWxseSB0aGF0IGlt
cG9ydGFudC4NCi0tLS0tQkVHSU4gUEdQIFNJR05BVFVSRS0tLS0tDQpWZXJzaW9uOiBHbnVQRyB2
Mi4wLjE5IChHTlUvTGludXgpDQoNCmlFWUVBUkVDQUFZRkFsS1dRTEFBQ2drUVI2TE11dHBkOTR5
TVpnQ2cwdlY4WVdzZ1dQU0RLK1pjbzluWlZmcUkNCkViQUFvS0NvODh5UE9wRDBJbERuL0VpWFox
aG5UN1JZDQo9WFVWKw0KLS0tLS1FTkQgUEdQIFNJR05BVFVSRS0tLS0tDQo=

