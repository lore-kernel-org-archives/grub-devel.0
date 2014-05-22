Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WnWFk-0006iM-R3
	for mharc-grub-devel@gnu.org; Thu, 22 May 2014 12:54:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58984)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WnWFc-0006g4-Np
	for grub-devel@gnu.org; Thu, 22 May 2014 12:53:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WnWFW-0005rK-7V
	for grub-devel@gnu.org; Thu, 22 May 2014 12:53:52 -0400
Received: from mga01.intel.com ([192.55.52.88]:59301)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WnWFW-0005qa-2L
	for grub-devel@gnu.org; Thu, 22 May 2014 12:53:46 -0400
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga101.fm.intel.com with ESMTP; 22 May 2014 09:53:44 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.98,888,1392192000"; d="scan'208";a="543454362"
Received: from orsmsx101.amr.corp.intel.com ([10.22.225.128])
	by fmsmga002.fm.intel.com with ESMTP; 22 May 2014 09:53:43 -0700
Received: from orsmsx112.amr.corp.intel.com (10.22.240.13) by
	ORSMSX101.amr.corp.intel.com (10.22.225.128) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Thu, 22 May 2014 09:53:41 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.222]) by
	ORSMSX112.amr.corp.intel.com ([169.254.12.115]) with mapi id
	14.03.0123.003; Thu, 22 May 2014 09:53:42 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: RFC Patch [0/2] PXE Add support for proxy DHCP
Thread-Topic: RFC Patch [0/2] PXE Add support for proxy DHCP
Thread-Index: Ac9bZgbK/xJMyQNnTDGT+UDzlA/udgBdkMkAAi91/PAEENwjgA==
Date: Thu, 22 May 2014 16:53:41 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA532979768BCDA@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329797665DF1@ORSMSX109.amr.corp.intel.com>
	<5353D436.60007@gmail.com>
	<6D165E863E048E4D86C25F15CEA532979767E5C2@ORSMSX109.amr.corp.intel.com>
In-Reply-To: <6D165E863E048E4D86C25F15CEA532979767E5C2@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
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
X-List-Received-Date: Thu, 22 May 2014 16:53:59 -0000

PiBGcm9tIE1yb2N6ZWssIEpvc2VwaCBUDQo+IFNlbnQ6IFRodXJzZGF5LCBNYXkgMDEsIDIwMTQg
NToxMSBQTQ0KPiA+IEZyb206IFZsYWRpbWlyICdmLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28N
Cj4gPiBTZW50OiBTdW5kYXksIEFwcmlsIDIwLCAyMDE0IDc6MDYgQU0NCj4gPg0KPiA+IE9uIDE5
LjA0LjIwMTQgMDI6MjYsIE1yb2N6ZWssIEpvc2VwaCBUIHdyb3RlOg0KPiA+ID4gSGVsbG86DQo+
ID4gPg0KPiA+ID4gQ3VycmVudGx5LCBncnViIGRvZXMgbm90IHN1cHBvcnQgZ2V0dGluZyBib290
IHNlcnZlciBpbmZvcm1hdGlvbg0KPiA+ID4gZnJvbSBhDQo+ID4gcHJveHkgREhDUCBzZXJ2ZXIu
IFRoaXMgcGF0Y2ggc2V0IGFkZHMgdGhpcyBzdXBwb3J0IGZvciBFRkkuIElmIHRoZQ0KPiA+IGFw
cHJvYWNoIGlzIGdvb2QsIEkgd2lsbCBnbyBiYWNrIGFuZCBjcmVhdGUgYSBpMzg2LXBjIHBhdGNo
IGFzIHdlbGwuDQo+ID4gPg0KPiA+ID4gSXQgd29ya3MgYnkgY29tYmluaW5nIHRoZSBjb250ZW50
cyBmcm9tIHRoZSB0d28gREhDUCBwYWNrZXRzIGludG8gYQ0KPiA+IHNpbmdsZSBzb3VyY2UuIFRo
aXMgc2VlbXMgc2ltcGxlciBhbmQgY2xlYW5lciB0aGFuIHVwZGF0aW5nIGFsbCB0aGUNCj4gPiBE
SENQIGNvZGUgdG8gd29yayB3aXRoIG11bHRpcGxlIHBhY2tldHMgYW5kIGp1Z2dsaW5nIHByZWNl
ZGVuY2UgYWNyb3NzDQo+ID4gYWxsIHRoZSBvcHRpb25zLg0KPiA+ID4NCj4gPiA+IEFueSBoZWxw
IGluIGdldHRpbmcgdGhpcyBzdXBwb3J0IGludG8gZ3J1YiB3b3VsZCBiZSBncmVhdGx5IGFwcHJl
Y2lhdGVkLg0KPiA+ID4NCj4gPiBXZSBoYXZlIHBhdGNoIGZvciBzaW1pbGFyIHByb2JsZW0gZm9y
IGkzODYtcGMgcG9ydCAoYXR0YWNoZWQpLg0KPiA+IFRoZSBtYWluIHByb2JsZW0gd2l0aCBpdCBp
cyB0aGF0IGl0IHdhc24ndCB0ZXN0ZWQuIElmIHlvdSBjYW4gY29uZmlybQ0KPiA+IHRoYXQgaXQg
d29ya3MgZm9yIEVGSSBhcyB3ZWxsIChhZnRlciBhZGFwdGF0aW9ucyBmcm9tIHlvdXIgcGF0Y2gp
LCB3ZQ0KPiA+IGNvdWxkIGNvbW1pdCBweGUyLmRpZmYgYW5kIG5lY2Vzc2FycnkgYWRhcHRhdGlv
bnMgb24gdG9wIG9mIGl0Lg0KPiA+ID4gfmpvZQ0KPiANCj4gQXR0YWNoZWQgaXMgYW4gdXBkYXRl
ZCB2ZXJzaW9uIG9mIHRoZSBwYXRjaC4gSXQgaXMgYWdhaW5zdCBncnViLTIuMDJ+YmV0YTIuIEkN
Cj4gaGF2ZSB0ZXN0ZWQgdGhlIGZvbGxvd2luZyBlbnZpcm9ubWVudHM6IGkzODYtcGMtcHhlLCBp
Mzg2LWVmaSwgYW5kIHg4Nl82NC0NCj4gZWZpLiBBbGwgbmV0d29yayB2YXJpYWJsZXMgZXhjZXB0
IGJvb3QgZmlsZW5hbWUgd2VyZSBzZXQgcHJvcGVybHkNCj4gKGV4cGVjdGVkKSwgYW5kIEkgd2Fz
IGFibGUgdG8gY29udGludWUgYm9vdCBub3JtYWxseS4gVGhlcmUgaXMgb25lIGNhdmVhdCwgSQ0K
PiBoYWQgdG8gYWRkIHRoZSBwYXRjaCB0byBjb3JyZWN0IHJvdXRpbmcgYmVoYXZpb3IgZm9yIHRo
ZSBib290IHNlcnZlciB0aGF0IEkNCj4gcHJldmlvdXNseSBwcm9wb3NlZC4gSSBkb27igJl0IGZl
ZWwgdGhhdCBpcyByZWxldmFudCB0byB0aGUgdmFsaWRpdHkgb2YgdGhpcyBwYXRjaC4NCj4gDQo+
IFBsZWFzZSBsZXQgbWUga25vdyBpZiB0aGVyZSBpcyBhbnl0aGluZyBJIGNhbiBkbyB0byBhc3Np
c3Qgd2l0aCBpbnRlZ3JhdGlvbiBvZg0KPiB0aGlzIHN1cHBvcnQuDQo+DQoNCkkgZG9u4oCZdCBz
ZWUgdGhpcyBpbiB0aGUgbGlzdCBvZiBjb21taXRzLiBJcyB0aGVyZSBhbnl0aGluZyBJIGNhbiBk
byB0byBoZWxwIHRoaXMgcGF0Y2ggYWxvbmc/DQoNCn5qb2UNCg0K

