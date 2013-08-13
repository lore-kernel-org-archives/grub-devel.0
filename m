Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9BJd-0003gQ-U6
	for mharc-grub-devel@gnu.org; Tue, 13 Aug 2013 05:55:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37794)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9BJV-0003ev-4L
	for grub-devel@gnu.org; Tue, 13 Aug 2013 05:54:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9BJO-0008Dv-GW
	for grub-devel@gnu.org; Tue, 13 Aug 2013 05:54:53 -0400
Received: from mga14.intel.com ([143.182.124.37]:36386)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9BJO-0008Db-A3
	for grub-devel@gnu.org; Tue, 13 Aug 2013 05:54:46 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga102.ch.intel.com with ESMTP; 13 Aug 2013 02:54:40 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,868,1367996400"; d="scan'208";a="345592457"
Received: from irsmsx102.ger.corp.intel.com ([163.33.3.155])
	by azsmga001.ch.intel.com with ESMTP; 13 Aug 2013 02:54:13 -0700
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX102.ger.corp.intel.com ([169.254.2.58]) with mapi id
	14.03.0123.003; Tue, 13 Aug 2013 10:54:10 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, "Vladimir
	'f-coder/phcoder' Serbinenko" <phcoder@gmail.com>
Subject: RE: Some questions about GRUB
Thread-Topic: Some questions about GRUB
Thread-Index: Ac6IdaCw1mFaPENdTAWTgWtwKxAl2wAC73sAAC/9/7D///omAP/ibvig
Date: Tue, 13 Aug 2013 09:54:10 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D7B1A@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B0D4B5C@IRSMSX104.ger.corp.intel.com>
	<51EFFEDE.60202@gmail.com>
	<67BFA875989E5748A862DFF55409F2A21B0D4F6A@IRSMSX104.ger.corp.intel.com>
	<51F13C08.1080201@gmail.com>
In-Reply-To: <51F13C08.1080201@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.181]
Content-Type: text/plain; charset="iso-8859-7"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.37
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
X-List-Received-Date: Tue, 13 Aug 2013 09:54:59 -0000

SGVsbG8gVmxhZGltaXIsCgpJIG1hbmFnZWQgdG8gZG93bmxvYWQgR05VIGJhemFhciBienIgYW5k
IHVwZ3JhZGUgbXkgRmVkb3JhIDE4IFZNIHdpdGggdGhpcyBwYWNrYWdlLiBUaGVuIEkgZXhlY3V0
ZWQgdGhlIGNvbW1hbmQ6CmJ6ciBicmFuY2ggaHR0cDovL2J6ci5zYXZhbm5haC5nbnUub3JnL3Iv
Z3J1Yi90cnVuay9ncnViCgpBbmQgZG93bmxvYWRlZCBsYXRlc3QgR1JVQiA1MDkxIHNvdXJjZSBj
b2RlIHRyZWUgcmV2aXNpb24sIGFzIHlvdSBwb2ludGVkIHRvIG1lOgpodHRwOi8vYnpyLnNhdmFu
bmFoLmdudS5vcmcvbGgvZ3J1Yi90cnVuay9ncnViL2NoYW5nZXMKCkkgZXhlY3V0ZWQgY29uZmln
dXJlIGFzOiBbem9yYW5AbG9jYWxob3N0IGdydWJdJCAuL2NvbmZpZ3VyZSAtLXdpdGgtcGxhdGZv
cm09Y29yZWJvb3QgLS1wcmVmaXg9L3Vzci9sb2NhbCAtLXN5c2NvbmZkaXI9L2V0YwpUaGVuIEkg
c3RhcnRlZCBtYWtlLiBUaGUgZm9sbG93aW5nIGVycm9yIGFwcGVhcmVkOgptYWtlWzRdOiBMZWF2
aW5nIGRpcmVjdG9yeSBgL2hvbWUvem9yYW4vcHJvamVjdHMvZ3J1Yi1kZXZlbC9ncnViL2dydWIt
Y29yZS9nbnVsaWInCm1ha2VbM106IExlYXZpbmcgZGlyZWN0b3J5IGAvaG9tZS96b3Jhbi9wcm9q
ZWN0cy9ncnViLWRldmVsL2dydWIvZ3J1Yi1jb3JlL2dudWxpYicKbWFrZVsyXTogTGVhdmluZyBk
aXJlY3RvcnkgYC9ob21lL3pvcmFuL3Byb2plY3RzL2dydWItZGV2ZWwvZ3J1Yi9ncnViLWNvcmUv
Z251bGliJwpNYWtpbmcgYWxsIGluIC4KbWFrZVsyXTogRW50ZXJpbmcgZGlyZWN0b3J5IGAvaG9t
ZS96b3Jhbi9wcm9qZWN0cy9ncnViLWRldmVsL2dydWInCm1ha2VbMl06ICoqKiBObyBydWxlIHRv
IG1ha2UgdGFyZ2V0IGBncnViLW1rY29uZmlnX2xpYicsIG5lZWRlZCBieSBgYWxsLWFtJy4gIFN0
b3AuCm1ha2VbMl06IExlYXZpbmcgZGlyZWN0b3J5IGAvaG9tZS96b3Jhbi9wcm9qZWN0cy9ncnVi
LWRldmVsL2dydWInCm1ha2VbMV06ICoqKiBbYWxsLXJlY3Vyc2l2ZV0gRXJyb3IgMQptYWtlWzFd
OiBMZWF2aW5nIGRpcmVjdG9yeSBgL2hvbWUvem9yYW4vcHJvamVjdHMvZ3J1Yi1kZXZlbC9ncnVi
JwptYWtlOiAqKiogW2FsbF0gRXJyb3IgMgoKSSB1c2UgbGF0ZXN0IHVwZ3JhZGVzIGZyb20gRmVk
b3JhIDE4IChzb21lIHBhY2thZ2VzIHZlcnNpb24pOgpnY2MgdmVyc2lvbiA0LjcuMiAyMDEyMTEw
OSAoUmVkIEhhdCA0LjcuMi04KSAoR0NDKSAKR05VIE1ha2UgMy44MgpnZXR0ZXh0IChHTlUgZ2V0
dGV4dC1ydW50aW1lKSAwLjE4LjEKZmxleCAyLjUuMzYKUHl0aG9uIDIuNy4zCmF1dG9jb25mIChH
TlUgQXV0b2NvbmYpIDIuNjkKYXV0b21ha2UgKEdOVSBhdXRvbWFrZSkgMS4xMi4yCgpBbnkgY2x1
ZSAoYW55Ym9keSkgd2h5IHRoaXMgZG9lcyBoYXBwZW4/CgpUaGFuayB5b3UsClpvcmFuCl9fX19f
X18KTW9zdCBvZiBUaGUgVGltZSB5b3Ugc2hvdWxkIGJlICJpbnRlbCBpbnNpZGUiIHRvIGJlIGNh
cGFibGUgdG8gdGhpbmsgIm91dCBvZiB0aGUgYm94Ii4KCkludGVsIEdtYkgKRG9ybmFjaGVyIFN0
cmFzc2UgMQo4NTYyMiBGZWxka2lyY2hlbi9NdWVuY2hlbiwgRGV1dHNjaGxhbmQKU2l0eiBkZXIg
R2VzZWxsc2NoYWZ0OiBGZWxka2lyY2hlbiBiZWkgTXVlbmNoZW4KR2VzY2hhZWZ0c2Z1ZWhyZXI6
IENocmlzdGlhbiBMYW1wcmVjaHRlciwgSGFubmVzIFNjaHdhZGVyZXIsIERvdWdsYXMgTHVzawpS
ZWdpc3RlcmdlcmljaHQ6IE11ZW5jaGVuIEhSQiA0NzQ1NgpVc3QuLUlkTnIuL1ZBVCBSZWdpc3Ry
YXRpb24gTm8uOiBERTEyOTM4NTg5NQpDaXRpYmFuayBGcmFua2Z1cnQgYS5NLiAoQkxaIDUwMiAx
MDkgMDApIDYwMDExOTA1Mgo=


