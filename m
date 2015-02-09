Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YKpD1-0002D9-RY
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2015 09:21:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44047)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.ewanco@genband.com>) id 1YKpD0-0002Ci-2B
	for grub-devel@gnu.org; Mon, 09 Feb 2015 09:21:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.ewanco@genband.com>) id 1YKpCw-0006j0-TF
	for grub-devel@gnu.org; Mon, 09 Feb 2015 09:21:06 -0500
Received: from us-smtp-delivery-181.mimecast.com ([216.205.24.181]:45889)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.ewanco@genband.com>) id 1YKpCw-0006iU-ON
	for grub-devel@gnu.org; Mon, 09 Feb 2015 09:21:02 -0500
Received: from owa.genband.com (64.129.37.136 [64.129.37.136]) (Using TLS)
	by us-mta-3.us.mimecast.lan; Mon, 09 Feb 2015 09:20:58 -0500
Received: from GBEX04.genband.com (172.16.21.214) by GBEX01.genband.com
	(172.16.21.148) with Microsoft SMTP Server (TLS) id 14.3.174.1;
	Mon, 9 Feb 2015 08:19:00 -0600
Received: from GBPLMAIL01.genband.com ([fe80::70bf:29d1:2cfe:42b5]) by
	gbex04.genband.com ([::1]) with mapi id 14.03.0195.001; Mon, 9 Feb 2015
	08:18:59 -0600
From: Eric Ewanco <Eric.Ewanco@genband.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: initrd loading, max size, addr_min, and page_align
Thread-Topic: initrd loading, max size, addr_min, and page_align
Thread-Index: AdBBjW+0rVw+NZInTbeCnjFLEYeyzQCZeDEAAABq/QAAFYbAAAAJ3lGg
Date: Mon, 9 Feb 2015 14:18:59 +0000
Message-ID: <66CA070CE60D374FB9F56957F4E00BBA14E295A5@gbplmail01.genband.com>
References: <66CA070CE60D374FB9F56957F4E00BBA14E22944@gbplmail01.genband.com>
	<20150208200230.53f274fe@opensuse.site>	<54D79974.3080507@gmail.com>
	<20150209063050.3d64840f@opensuse.site>
In-Reply-To: <20150209063050.3d64840f@opensuse.site>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [172.16.21.173]
MIME-Version: 1.0
X-MC-Unique: djCdycS_STG5CWSC5dwQWQ-19
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 216.205.24.181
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
X-List-Received-Date: Mon, 09 Feb 2015 14:21:07 -0000

QW5kcmVpIEJvcnplbmtvdiB3cm90ZToNCg0KPklmIHlvdSB3YW50IHRvIGRpc2N1c3MgYSBwcm9i
bGVtIG9uIGRldmVsb3BtZW50IGxpc3QsDQo+IHlvdSBzaG91bGQgYXQgbGVhc3QgdmVyaWZ5IGlm
IHRoaXMgcHJvYmxlbSBleGlzdHMgaW4gY3VycmVudCBjb2RlLiANCg0KSW4gIG15IGRlZmVuc2Us
IEkgZGlkIGRvIGEgZ2l0IHB1bGwgYmVmb3JlIHBvc3RpbmcgYW5kIGF0dGVtcHRlZCB0byBsb29r
IGF0IHRoZSBsYXRlc3QgY29kZS4gIEFwcGFyZW50bHksIGhvd2V2ZXIsIEkgc29tZWhvdyBpbmFk
dmVydGVudGx5IGxvb2tlZCBhdCB0aGUgd3JvbmcgY29weSBvZiB0aGUgZmlsZSAoSSBoYXZlIHNl
dmVyYWwgY29waWVzIG9mIEdSVUIgaGFuZ2luZyBhcm91bmQpIGFuZCBtaXNzZWQgdGhlIGZhY3Qg
dGhpcyB3YXMgZml4ZWQgZXhhY3RseSBhcyBJIHRob3VnaHQgaXQgc2hvdWxkIGJlLiAgTXkgYXBv
bG9naWVzIGZvciBub3QgZG91YmxlLWNoZWNraW5nIGFuZCBmb3Igd2FzdGluZyBldmVyeW9uZSdz
IHRpbWUuICBUaGFua3MgZm9yIHRoZSByZXNwb25zZXMuDQoNCg0K


