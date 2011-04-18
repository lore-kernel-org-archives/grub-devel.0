Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBotj-0007ij-Pa
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2011 09:53:51 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53174)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QBotc-0007hr-Gd
	for grub-devel@gnu.org; Mon, 18 Apr 2011 09:53:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QBotU-00050q-4G
	for grub-devel@gnu.org; Mon, 18 Apr 2011 09:53:44 -0400
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:39251)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QBotT-00050Q-Qx
	for grub-devel@gnu.org; Mon, 18 Apr 2011 09:53:36 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6319"; a="1953645"
X-IronPort-AV: E=Sophos;i="4.64,232,1301868000"; d="txt'?scan'208";a="1953645"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout2.verwaltung.uni-muenchen.de with ESMTP;
	18 Apr 2011 15:53:33 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="----_=_NextPart_001_01CBFDD0.02072747"
X-MimeOLE: Produced By Microsoft Exchange V6.5
Subject: RE: Patch re-submission: documentation update
Date: Mon, 18 Apr 2011 15:53:33 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F602EFA366@ex2.zuv.uni-muenchen.de>
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F60124B3A3@ex2.zuv.uni-muenchen.de>
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
Thread-Topic: Patch re-submission: documentation update
Thread-Index: Acv3suy+Du/bUA3+TU608kSYnaA8gAAiFX7wAV6SgZAABog28A==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.7
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2011 13:53:50 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01CBFDD0.02072747
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

sorry, my submission below was corrupt due to wrong EOL=20
representations in on of the diff'ed files.

This one is hopefully better ... thanks to phcoder ...
--
  Bernhard=20

> -----Original Message-----
> From: Treutwein Bernhard=20
> Sent: Monday, April 18, 2011 1:00 PM
> To: 'grub-devel@gnu.org'
> Subject: Patch re-submission: documentation update
>=20
>=20
> grub.texi has changed since my first submission last week, so=20
> I try again.
>=20
> To somebody with write access to the repo:
>=20
> my attempt to cointribute a little bit:
>=20
> 1. name and shortly explain the commands lsmod and rmmod=20
> 2. some corrections in the install section (drop the claim=20
>   that Grub can be installed "by running GRUB itself from a=20
>   floppy" which is as far as I know not possible any more=20
>   (see=20
> http://lists.gnu.org/archive/html/grub-devel/2010-11/msg00007.html
>   and=20
> http://lists.gnu.org/archive/html/grub-devel/2010-09/msg00105.html).
>=20
> I tried to produce unified diffs (this time in the hopefully correct=20
> sequence) by:
>=20
> 	diff -pruN grub.texi mygrub.texi=20
>=20
> The original is grub.texi at Revision 3218 fetched from the=20
> launchpad mirror=20
> this morning:
> =20
> http://bazaar.launchpad.net/~vcs-imports/grub/grub2-bzr/files/
head:/docs/)

regards
--
  Bernhard Treutwein

------_=_NextPart_001_01CBFDD0.02072747
Content-Type: text/plain;
	name="grub_diffs-pruN.txt"
Content-Transfer-Encoding: base64
Content-Description: grub_diffs-pruN.txt
Content-Disposition: attachment;
	filename="grub_diffs-pruN.txt"

LS0tIGdydWIudGV4aQkyMDExLTA0LTE4IDEwOjQ5OjQ4LjE4MDIyMDMwMCArMDIwMAorKysgbXln
cnViLnRleGkJMjAxMS0wNC0xOCAxNTo0ODoxMS4wNDIxODE1MDAgKzAyMDAKQEAgLTE0ODcsMTMg
KzE0ODcsMTIgQEAgcmVzaWRlIGFueXdoZXJlIG9uIHRoZSBmaWxlIHN5c3RlbSwgYW5kIAogCiBB
ZnRlciB0aGUgZW1iZWRkZWQgY29uZmlndXJhdGlvbiBmaWxlIChpZiBhbnkpIGlzIGV4ZWN1dGVk
LCBHUlVCIHdpbGwgbG9hZAogdGhlIEBzYW1we25vcm1hbH0gbW9kdWxlIChAcHhyZWZ7bm9ybWFs
fSksIHdoaWNoIHdpbGwgdGhlbiByZWFkIHRoZSByZWFsCi1jb25maWd1cmF0aW9uIGZpbGUgZnJv
bSBAZmlsZXskcHJlZml4L2dydWIuY2ZnfS4gIEJ5IHRoaXMgcG9pbnQsIHRoZQorY29uZmlndXJh
dGlvbiBmaWxlIGZyb20gQGZpbGV7JHByZWZpeC9ncnViLmNmZ30uICBCeSB0aGlzIHBvaW50LCB0
aGUgCiBAY29kZXtyb290fSB2YXJpYWJsZSB3aWxsIGFsc28gaGF2ZSBiZWVuIHNldCB0byB0aGUg
cm9vdCBkZXZpY2UgbmFtZS4gIEZvcgogZXhhbXBsZSwgQGNvZGV7cHJlZml4fSBtaWdodCBiZSBz
ZXQgdG8gQHNhbXB7KGhkMCwxKS9ib290L2dydWJ9LCBhbmQKIEBjb2Rle3Jvb3R9IG1pZ2h0IGJl
IHNldCB0byBAc2FtcHtoZDAsMX0uICBUaHVzLCBpbiBtb3N0IGNhc2VzLCB0aGUgZW1iZWRkZWQK
IGNvbmZpZ3VyYXRpb24gZmlsZSBvbmx5IG5lZWRzIHRvIHNldCB0aGUgQGNvZGV7cHJlZml4fSBh
bmQgQGNvZGV7cm9vdH0KLXZhcmlhYmxlcywgYW5kIHRoZW4gZHJvcCB0aHJvdWdoIHRvIEdSVUIn
cyBub3JtYWwgcHJvY2Vzc2luZy4gIEEgdHlwaWNhbAotZXhhbXBsZSBvZiB0aGlzIG1pZ2h0IGxv
b2sgbGlrZSB0aGlzOgordmFyaWFibGVzLCBhbmQgdGhlbiBkcm9wIHRocm91Z2ggdG8gR1JVQidz
IG5vcm1hbCBwcm9jZXNzaW5nLiAgQSB0eXBpY2FsIGV4YW1wbGUgb2YgdGhpcyBtaWdodCBsb29r
IGxpa2UgdGhpczoKIAogQGV4YW1wbGUKIEBncm91cApAQCAtMzA4OSw2ICszMDg4LDcgQEAgeW91
IGZvcmdldCBhIGNvbW1hbmQsIHlvdSBjYW4gcnVuIHRoZSBjbwogKiBsb2FkX2Vudjo6ICAgICAg
ICAgICAgICAgICAgICBMb2FkIHZhcmlhYmxlcyBmcm9tIGVudmlyb25tZW50IGJsb2NrCiAqIGxv
b3BiYWNrOjogICAgICAgICAgICAgICAgICAgIE1ha2UgYSBkZXZpY2UgZnJvbSBhIGZpbGVzeXN0
ZW0gaW1hZ2UKICogbHM6OiAgICAgICAgICAgICAgICAgICAgICAgICAgTGlzdCBkZXZpY2VzIG9y
IGZpbGVzCisqIGxzbW9kOjogICAgICAgICAgICAgICAgICAgICAgIExpc3QgbG9hZGVkIG1vZHVs
ZXMKICogbm9ybWFsOjogICAgICAgICAgICAgICAgICAgICAgRW50ZXIgbm9ybWFsIG1vZGUKICog
bm9ybWFsX2V4aXQ6OiAgICAgICAgICAgICAgICAgRXhpdCBmcm9tIG5vcm1hbCBtb2RlCiAqIHBh
cnR0b29sOjogICAgICAgICAgICAgICAgICAgIE1vZGlmeSBwYXJ0aXRpb24gdGFibGUgZW50cmll
cwpAQCAtMzA5OCw2ICszMDk4LDcgQEAgeW91IGZvcmdldCBhIGNvbW1hbmQsIHlvdSBjYW4gcnVu
IHRoZSBjbwogKiBweGVfdW5sb2FkOjogICAgICAgICAgICAgICAgICBVbmxvYWQgdGhlIFBYRSBl
bnZpcm9ubWVudAogKiByZWFkOjogICAgICAgICAgICAgICAgICAgICAgICBSZWFkIHVzZXIgaW5w
dXQKICogcmVib290OjogICAgICAgICAgICAgICAgICAgICAgUmVib290IHlvdXIgY29tcHV0ZXIK
Kyogcm1tb2Q6OiAgICAgICAgICAgICAgICAgICAgICAgUmVtb3ZlIG5hbWVkIG1vZHVsZQogKiBz
YXZlX2Vudjo6ICAgICAgICAgICAgICAgICAgICBTYXZlIHZhcmlhYmxlcyB0byBlbnZpcm9ubWVu
dCBibG9jawogKiBzZWFyY2g6OiAgICAgICAgICAgICAgICAgICAgICBTZWFyY2ggZGV2aWNlcyBi
eSBmaWxlLCBsYWJlbCwgb3IgVVVJRAogKiBzZW5ka2V5OjogICAgICAgICAgICAgICAgICAgICBF
bXVsYXRlIGtleXN0cm9rZXMKQEAgLTM1NDcsNiArMzU0OCwxNCBAQCBuYW1lIHN5bnRheH0pLCB0
aGVuIGxpc3QgdGhlIGNvbnRlbnRzIG9mCiBAZW5kIGRlZmZuCiAKIAorQG5vZGUgbHNtb2QKK0Bz
dWJzZWN0aW9uIGxzbW9kCisKK0BkZWZmbiBDb21tYW5kIGxzbW9kIAorTGlzdCB0aGUgY3VycmVu
dGx5IGxvYWRlZCBtb2R1bGVzLgorQGVuZCBkZWZmbgorCisKIEBub2RlIG5vcm1hbAogQHN1YnNl
Y3Rpb24gbm9ybWFsCiAKQEAgLTM2NzYsNiArMzY4NSwxNCBAQCBSZWJvb3QgdGhlIGNvbXB1dGVy
LgogQGVuZCBkZWZmbgogCiAKK0Bub2RlIHJtbW9kCitAc3Vic2VjdGlvbiBybW1vZAorCitAZGVm
Zm4gQ29tbWFuZCBybW1vZCBtb2R1bGUKK1VubG9hZC9yZW1vdmUgdGhlIGR5bmFtaWMgR1JVQiBt
b2R1bGUgY2FsbGVkIEB2YXJ7bW9kdWxlfS4KK0BlbmQgZGVmZm4KKworCiBAbm9kZSBzYXZlX2Vu
dgogQHN1YnNlY3Rpb24gc2F2ZV9lbnYKIAo=

------_=_NextPart_001_01CBFDD0.02072747--

