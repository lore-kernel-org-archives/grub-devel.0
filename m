Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VAIIB-0005VH-L0
	for mharc-grub-devel@gnu.org; Fri, 16 Aug 2013 07:34:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34484)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VAII3-0005Ts-6C
	for grub-devel@gnu.org; Fri, 16 Aug 2013 07:34:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VAIHw-0001Rt-KI
	for grub-devel@gnu.org; Fri, 16 Aug 2013 07:33:59 -0400
Received: from mga03.intel.com ([143.182.124.21]:33595)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VAIHw-0001PK-Cs
	for grub-devel@gnu.org; Fri, 16 Aug 2013 07:33:52 -0400
Received: from azsmga002.ch.intel.com ([10.2.17.35])
	by azsmga101.ch.intel.com with ESMTP; 16 Aug 2013 04:33:40 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,894,1367996400"; d="scan'208";a="282801180"
Received: from irsmsx103.ger.corp.intel.com ([163.33.3.157])
	by AZSMGA002.ch.intel.com with ESMTP; 16 Aug 2013 04:33:33 -0700
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX103.ger.corp.intel.com ([169.254.3.49]) with mapi id
	14.03.0123.003; Fri, 16 Aug 2013 12:32:33 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: Vladimir 'f-coder/phcoder' Serbinenko <phcoder@gmail.com>
Subject: RE: Some questions about GRUB
Thread-Topic: Some questions about GRUB
Thread-Index: Ac6Y84dJCrmnPE8AQxyTTSU1/Pt7H///91iA///uF7CAABT4AP/8++Hw
Date: Fri, 16 Aug 2013 11:32:33 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D84B9@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B0D8030@IRSMSX104.ger.corp.intel.com>
	<520B8F15.4080706@gmail.com>
	<67BFA875989E5748A862DFF55409F2A21B0D807A@IRSMSX104.ger.corp.intel.com>
	<520B91A6.1060507@gmail.com>
In-Reply-To: <520B91A6.1060507@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.181]
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.21
Cc: 'The development of GNU GRUB' <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 16 Aug 2013 11:34:05 -0000

SGVsbG8gVmxhZGltaXIsDQoNClR3byB0aGluZ3M6IHdoZW4gSSB0cmllZCB0byBhdXRvIGdlbmVy
YXRlIGxhdGVzdCBncnViLTUxMDcgLCBJIGdvdCB3aGlsZSBkb2luZyBtYWtlIHRoZSBmb2xsb3dp
bmcgZXJyb3I6DQpbem9yYW5AbG9jYWxob3N0IGdydWItNTEwN10kIC4vYXV0b2dlbi5zaCANClt6
b3JhbkBsb2NhbGhvc3QgZ3J1Yi01MTA3XS4vY29uZmlndXJlIC0td2l0aC1wbGF0Zm9ybT1jb3Jl
Ym9vdCAtLXByZWZpeD0vdXNyL2xvY2FsIC0tc3lzY29uZmRpcj0vZXRjDQpbem9yYW5AbG9jYWxo
b3N0IGdydWItNTEwN11tYWtlDQoNCltzbmFwXQ0KDQpnY2MgLW8gYnVpbGQtZ3J1Yi1ta2ZvbnQg
LUkuL2luY2x1ZGUgIC1ETE9DQUxFRElSPVwiL3Vzci9sb2NhbC9zaGFyZS9sb2NhbGVcIiAtREdS
VUJfRklMRT1cInV0aWwvZ3J1Yi1ta2ZvbnQuY1wiIC1JLiAtSS4gLUkuIC1JLiAtSS4vaW5jbHVk
ZSAtSS4vaW5jbHVkZSAtSS4vZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9pbmNsdWRlIC1J
Li9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy8gLUkuL2dydWItY29yZS9nbnVsaWIg
LURHUlVCX01LRk9OVD0xIC1ER1JVQl9VVElMPTEgdXRpbC9ncnViLW1rZm9udC5jIGdydWItY29y
ZS91bmlkYXRhLmMgZ3J1Yi1jb3JlL2tlcm4vZW11L2FyZ3BfY29tbW9uLmMgZ3J1Yi1jb3JlL2tl
cm4vZW11L21pc2MuYyB1dGlsL21pc2MuYyBncnViLWNvcmUvZ251bGliL3Byb2duYW1lLmMgICAN
CnV0aWwvZ3J1Yi1ta2ZvbnQuYzozODoyMjogZmF0YWwgZXJyb3I6IGZ0MmJ1aWxkLmg6IE5vIHN1
Y2ggZmlsZSBvciBkaXJlY3RvcnkNCmNvbXBpbGF0aW9uIHRlcm1pbmF0ZWQuDQptYWtlWzJdOiAq
KiogW2J1aWxkLWdydWItbWtmb250XSBFcnJvciAxDQptYWtlWzJdOiBMZWF2aW5nIGRpcmVjdG9y
eSBgL2hvbWUvem9yYW4vcHJvamVjdHMvZ3J1Yi1kZXZlbC9ncnViLTUxMDcnDQptYWtlWzFdOiAq
KiogW2FsbC1yZWN1cnNpdmVdIEVycm9yIDENCm1ha2VbMV06IExlYXZpbmcgZGlyZWN0b3J5IGAv
aG9tZS96b3Jhbi9wcm9qZWN0cy9ncnViLWRldmVsL2dydWItNTEwNycNCm1ha2U6ICoqKiBbYWxs
XSBFcnJvciAyDQpfX19fX19fDQoNCkJhY2sgdG8gZ3J1Yi01MDkxLg0KDQpRZW11PyBJIHNob3Vs
ZCB0cnkgdGhpcyB3ZWIgcG9pbnRlcjogaHR0cDovL3d3dy5jb3JlYm9vdC5vcmcvUUVNVSNjb3Jl
Ym9vdF92M18uMkJfT3BlbkJJT1MgPw0KV2hpY2ggb3B0aW9uIHNob3VsZCBJIHVzZSB0aGVyZT8g
KG1heWJlIGNvcmVib290IHYzICsgT3BlbkJJT1MpPz8/DQpEbyBJIG5lZWQgdG8gaW5zdGFsbCBz
b21lIHBhY2thZ2UgcWVtdSBvbiBteSBGZWRvcmEgMTggKHFlbXUgLUwgImZvbyIgLWhkYSAiL2Rl
di96ZXJvIiAtc2VyaWFsIHN0ZGlvKT8NCg0KVGhhbmsgeW91LA0KWm9yYW4NCl9fX19fX18NCk1v
c3Qgb2YgVGhlIFRpbWUgeW91IHNob3VsZCBiZSDigJxpbnRlbCBpbnNpZGXigJ0gdG8gYmUgY2Fw
YWJsZSB0byB0aGluayDigJxvdXQgb2YgdGhlIGJveOKAnS4NCg0KLS0tLS1PcmlnaW5hbCBNZXNz
YWdlLS0tLS0NCj4gQ291bGQgeW91LCBwbGVhc2UsIGV4cGxhaW4gdG8gbWUgYml0IG1vcmUgaG93
IEkgY2FuIHRyeSB3aXRoIHFlbXU/IEkgYW0gbm92aWNlIHdpdGggR1JVQiwgYnV0IGxvdCBvZiBl
eHBlcmllbmNlIHdpdGggT3BlbiBTb3VyY2UuDQoNClRoZXJlIGlzIHFlbXUgcG9ydCBvZiBjb3Jl
Ym9vdC4gSSdkIHRyeSB3aXRoIHRoaXMuDQoNCkludGVsIEdtYkgKRG9ybmFjaGVyIFN0cmFzc2Ug
MQo4NTYyMiBGZWxka2lyY2hlbi9NdWVuY2hlbiwgRGV1dHNjaGxhbmQKU2l0eiBkZXIgR2VzZWxs
c2NoYWZ0OiBGZWxka2lyY2hlbiBiZWkgTXVlbmNoZW4KR2VzY2hhZWZ0c2Z1ZWhyZXI6IENocmlz
dGlhbiBMYW1wcmVjaHRlciwgSGFubmVzIFNjaHdhZGVyZXIsIERvdWdsYXMgTHVzawpSZWdpc3Rl
cmdlcmljaHQ6IE11ZW5jaGVuIEhSQiA0NzQ1NgpVc3QuLUlkTnIuL1ZBVCBSZWdpc3RyYXRpb24g
Tm8uOiBERTEyOTM4NTg5NQpDaXRpYmFuayBGcmFua2Z1cnQgYS5NLiAoQkxaIDUwMiAxMDkgMDAp
IDYwMDExOTA1Mgo=


