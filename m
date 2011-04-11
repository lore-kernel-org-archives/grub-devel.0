Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q9FLo-0007tB-8Y
	for mharc-grub-devel@gnu.org; Mon, 11 Apr 2011 07:32:12 -0400
Received: from [140.186.70.92] (port=58619 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q9FLl-0007sG-UF
	for grub-devel@gnu.org; Mon, 11 Apr 2011 07:32:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q9FLk-00050E-3w
	for grub-devel@gnu.org; Mon, 11 Apr 2011 07:32:09 -0400
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:21658)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q9FLj-0004zE-PE
	for grub-devel@gnu.org; Mon, 11 Apr 2011 07:32:08 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6312"; a="1938234"
X-IronPort-AV: E=Sophos;i="4.63,338,1299452400"; d="txt'?scan'208";a="1938234"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout2.verwaltung.uni-muenchen.de with ESMTP;
	11 Apr 2011 13:32:04 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="----_=_NextPart_001_01CBF83C.152C1E3E"
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Mon, 11 Apr 2011 13:32:04 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F602E3796C@ex2.zuv.uni-muenchen.de>
In-Reply-To: <EX2Kv518QpFEqOrnxfc00001de0@ex2.zuv.uni-muenchen.de>
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
Thread-Topic: Patch submission: documentation update
Thread-Index: Acv3suy+Du/bUA3+TU608kSYnaA8gAAiFX7w
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.7
Subject: Patch submission: documentation update
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 Apr 2011 11:32:11 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01CBF83C.152C1E3E
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

to somebody with write access to the repo:

my attempt to name and shortly explain the commands lsmod and rmmod as=20

	diff -pruN mygrub.texi grub.texi=20

(the latter in the version fetched from the launchpad mirror at:
 =
http://bazaar.launchpad.net/~vcs-imports/grub/grub2-bzr/files/head:/docs/=
)

regards
--
  Bernhard Treutwein

------_=_NextPart_001_01CBF83C.152C1E3E
Content-Type: text/plain;
	name="grub_diffs-pruN.txt"
Content-Transfer-Encoding: base64
Content-Description: grub_diffs-pruN.txt
Content-Disposition: attachment;
	filename="grub_diffs-pruN.txt"

LS0tIG15Z3J1Yi50ZXhpCTIwMTEtMDQtMTEgMTM6MjQ6MzAuOTM2MzQ2OTAwICswMjAwCisrKyBn
cnViLnRleGkJMjAxMS0wNC0xMSAxMTozNzoxNS45NDE4OTcyMDAgKzAyMDAKQEAgLTMwODksNyAr
MzA4OSw2IEBAIHlvdSBmb3JnZXQgYSBjb21tYW5kLCB5b3UgY2FuIHJ1biB0aGUgY28KICogbG9h
ZF9lbnY6OiAgICAgICAgICAgICAgICAgICAgTG9hZCB2YXJpYWJsZXMgZnJvbSBlbnZpcm9ubWVu
dCBibG9jawogKiBsb29wYmFjazo6ICAgICAgICAgICAgICAgICAgICBNYWtlIGEgZGV2aWNlIGZy
b20gYSBmaWxlc3lzdGVtIGltYWdlCiAqIGxzOjogICAgICAgICAgICAgICAgICAgICAgICAgIExp
c3QgZGV2aWNlcyBvciBmaWxlcwotKiBsc21vZDo6ICAgICAgICAgICAgICAgICAgICAgICBMaXN0
IGxvYWRlZCBtb2R1bGVzCiAqIHBhcnR0b29sOjogICAgICAgICAgICAgICAgICAgIE1vZGlmeSBw
YXJ0aXRpb24gdGFibGUgZW50cmllcwogKiBwYXNzd29yZDo6ICAgICAgICAgICAgICAgICAgICBT
ZXQgYSBjbGVhci10ZXh0IHBhc3N3b3JkCiAqIHBhc3N3b3JkX3Bia2RmMjo6ICAgICAgICAgICAg
IFNldCBhIGhhc2hlZCBwYXNzd29yZApAQCAtMzA5Nyw3ICszMDk2LDYgQEAgeW91IGZvcmdldCBh
IGNvbW1hbmQsIHlvdSBjYW4gcnVuIHRoZSBjbwogKiBweGVfdW5sb2FkOjogICAgICAgICAgICAg
ICAgICBVbmxvYWQgdGhlIFBYRSBlbnZpcm9ubWVudAogKiByZWFkOjogICAgICAgICAgICAgICAg
ICAgICAgICBSZWFkIHVzZXIgaW5wdXQKICogcmVib290OjogICAgICAgICAgICAgICAgICAgICAg
UmVib290IHlvdXIgY29tcHV0ZXIKLSogcm1tb2Q6OiAgICAgICAgICAgICAgICAgICAgICAgUmVt
b3ZlIG5hbWVkIG1vZHVsZQogKiBzYXZlX2Vudjo6ICAgICAgICAgICAgICAgICAgICBTYXZlIHZh
cmlhYmxlcyB0byBlbnZpcm9ubWVudCBibG9jawogKiBzZWFyY2g6OiAgICAgICAgICAgICAgICAg
ICAgICBTZWFyY2ggZGV2aWNlcyBieSBmaWxlLCBsYWJlbCwgb3IgVVVJRAogKiBzZW5ka2V5Ojog
ICAgICAgICAgICAgICAgICAgICBFbXVsYXRlIGtleXN0cm9rZXMKQEAgLTM1NDcsMTQgKzM1NDUs
NiBAQCBuYW1lIHN5bnRheH0pLCB0aGVuIGxpc3QgdGhlIGNvbnRlbnRzIG9mCiBAZW5kIGRlZmZu
CiAKIAotQG5vZGUgbHNtb2QKLUBzdWJzZWN0aW9uIGxzbW9kCi0KLUBkZWZmbiBDb21tYW5kIGxz
bW9kIAotTGlzdCB0aGUgY3VycmVudGx5IGxvYWRlZCBtb2R1bGVzLgotQGVuZCBkZWZmbgotCi0K
IEBub2RlIHBhcnR0b29sCiBAc3Vic2VjdGlvbiBwYXJ0dG9vbAogCkBAIC0zNjU2LDE0ICszNjQ2
LDYgQEAgUmVib290IHRoZSBjb21wdXRlci4KIEBlbmQgZGVmZm4KIAogCi1Abm9kZSBybW1vZAot
QHN1YnNlY3Rpb24gcm1tb2QKLQotQGRlZmZuIENvbW1hbmQgcm1tb2QgbW9kdWxlCi1VbmxvYWQv
cmVtb3ZlIHRoZSBkeW5hbWljIEdSVUIgbW9kdWxlIGNhbGxlZCBAdmFye21vZHVsZX0uCi1AZW5k
IGRlZmZuCi0KLQogQG5vZGUgc2F2ZV9lbnYKIEBzdWJzZWN0aW9uIHNhdmVfZW52CiAK

------_=_NextPart_001_01CBF83C.152C1E3E--

