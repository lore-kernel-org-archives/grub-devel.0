Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VIurw-0001Nf-FO
	for mharc-grub-devel@gnu.org; Mon, 09 Sep 2013 02:22:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60901)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VIurm-0001NL-HP
	for grub-devel@gnu.org; Mon, 09 Sep 2013 02:22:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VIurd-0000mG-Uq
	for grub-devel@gnu.org; Mon, 09 Sep 2013 02:22:30 -0400
Received: from weald.air.saab.se ([136.163.212.3]:50284)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VIurd-0000jS-K0
	for grub-devel@gnu.org; Mon, 09 Sep 2013 02:22:21 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r896MAML004998
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 9 Sep 2013 08:22:10 +0200
Received: from corpappl740.corp.saab.se ([136.163.101.15])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r896M5Yg009511
	for <grub-devel@gnu.org>; Mon, 9 Sep 2013 08:22:05 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl740.corp.saab.se ([136.163.101.15]) with mapi id 14.03.0158.001;
	Mon, 9 Sep 2013 08:22:04 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH] Fix invalid USB descriptor endless loop.
Thread-Topic: [PATCH] Fix invalid USB descriptor endless loop.
Thread-Index: Ac6tI0G4s3zBd3w/TD6j5p+YQ9i+rQ==
Date: Mon, 9 Sep 2013 06:22:04 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91E92E@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: multipart/mixed;
	boundary="_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91E92Ecorpappl747corp_"
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r896M5Yg009511
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_05 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1379312525.47976@LsRJJxFO88Zy8r43h0te9g
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Mon, 09 Sep 2013 08:22:10 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Mon, 09 Sep 2013 06:22:39 -0000

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91E92Ecorpappl747corp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

I discovered that on some PC's the USB stack would produce an invalid descr=
iptor upon query without an error.
I don't know why this is the case, maybe broken hardware but I seriously do=
ubt it.
GRUB doesn't handle TT's at all, Clearing TT's or resetting them. Maybe tha=
ts a case for stuck transactions?
The descriptor would contain 0 in length, or atleast the code would think t=
hat offset was the length
and cause an endless loop.
Maybe this type of parsing is completely avoidable but for now I just added=
 a break condition.
GRUB should not hang on faulty devices.

BR,
Christian

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91E92Ecorpappl747corp_
Content-Type: application/octet-stream; name="usb-invalid-desc.patch"
Content-Description: usb-invalid-desc.patch
Content-Disposition: attachment; filename="usb-invalid-desc.patch"; size=1951;
	creation-date="Mon, 09 Sep 2013 06:09:07 GMT";
	modification-date="Mon, 09 Sep 2013 06:09:07 GMT"
Content-Transfer-Encoding: base64

SW5kZXg6IGdydWItY29yZS9idXMvdXNiL3VzYi5jCj09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLS0tIGdydWItY29yZS9i
dXMvdXNiL3VzYi5jCShyZXZpc2lvbiA1MjYwKQorKysgZ3J1Yi1jb3JlL2J1cy91c2IvdXNiLmMJ
KHJldmlzaW9uIDUyNjEpCkBAIC0xNDgsNiArMTQ4LDcgQEAKICAgICAgIGludCBwb3M7CiAgICAg
ICBpbnQgY3VycmlmOwogICAgICAgY2hhciAqZGF0YTsKKyAgICAgIHN0cnVjdCBncnViX3VzYl9k
ZXNjICpkZXNjOwogCiAgICAgICAvKiBGaXJzdCBqdXN0IHJlYWQgdGhlIGZpcnN0IDQgYnl0ZXMg
b2YgdGhlIGNvbmZpZ3VyYXRpb24KIAkgZGVzY3JpcHRvciwgYWZ0ZXIgdGhhdCBpdCBpcyBrbm93
biBob3cgbWFueSBieXRlcyByZWFsbHkgaGF2ZQpAQCAtMTc0LDE4ICsxNzUsMzUgQEAKICAgICAg
IC8qIFJlYWQgYWxsIGludGVyZmFjZXMuICAqLwogICAgICAgZm9yIChjdXJyaWYgPSAwOyBjdXJy
aWYgPCBkZXYtPmNvbmZpZ1tpXS5kZXNjY29uZi0+bnVtaWY7IGN1cnJpZisrKQogCXsKLQkgIHdo
aWxlIChwb3MgPCBjb25maWcudG90YWxsZW4KLQkJICYmICgoc3RydWN0IGdydWJfdXNiX2Rlc2Mg
KikmZGF0YVtwb3NdKS0+dHlwZQotCQkgIT0gR1JVQl9VU0JfREVTQ1JJUFRPUl9JTlRFUkZBQ0Up
Ci0JICAgIHBvcyArPSAoKHN0cnVjdCBncnViX3VzYl9kZXNjICopJmRhdGFbcG9zXSktPmxlbmd0
aDsKKwkgIHdoaWxlIChwb3MgPCBjb25maWcudG90YWxsZW4pCisgICAgICAgICAgICB7CisgICAg
ICAgICAgICAgIGRlc2MgPSAoc3RydWN0IGdydWJfdXNiX2Rlc2MgKikmZGF0YVtwb3NdOworICAg
ICAgICAgICAgICBpZiAoZGVzYy0+dHlwZSA9PSBHUlVCX1VTQl9ERVNDUklQVE9SX0lOVEVSRkFD
RSkKKyAgICAgICAgICAgICAgICBicmVhazsKKyAgICAgICAgICAgICAgaWYgKCFkZXNjLT5sZW5n
dGgpCisgICAgICAgICAgICAgICAgeworICAgICAgICAgICAgICAgICAgZXJyID0gR1JVQl9VU0Jf
RVJSX0JBRERFVklDRTsKKyAgICAgICAgICAgICAgICAgIGdvdG8gZmFpbDsKKyAgICAgICAgICAg
ICAgICB9CisgICAgICAgICAgICAgIHBvcyArPSBkZXNjLT5sZW5ndGg7CisgICAgICAgICAgICB9
CisKIAkgIGRldi0+Y29uZmlnW2ldLmludGVyZltjdXJyaWZdLmRlc2NpZgogCSAgICA9IChzdHJ1
Y3QgZ3J1Yl91c2JfZGVzY19pZiAqKSAmZGF0YVtwb3NdOwogCSAgcG9zICs9IGRldi0+Y29uZmln
W2ldLmludGVyZltjdXJyaWZdLmRlc2NpZi0+bGVuZ3RoOwogCi0JICB3aGlsZSAocG9zIDwgY29u
ZmlnLnRvdGFsbGVuCi0JCSAmJiAoKHN0cnVjdCBncnViX3VzYl9kZXNjICopJmRhdGFbcG9zXSkt
PnR5cGUKLQkJICE9IEdSVUJfVVNCX0RFU0NSSVBUT1JfRU5EUE9JTlQpCi0JICAgIHBvcyArPSAo
KHN0cnVjdCBncnViX3VzYl9kZXNjICopJmRhdGFbcG9zXSktPmxlbmd0aDsKKwkgIHdoaWxlIChw
b3MgPCBjb25maWcudG90YWxsZW4pCisgICAgICAgICAgICB7CisgICAgICAgICAgICAgIGRlc2Mg
PSAoc3RydWN0IGdydWJfdXNiX2Rlc2MgKikmZGF0YVtwb3NdOworICAgICAgICAgICAgICBpZiAo
ZGVzYy0+dHlwZSA9PSBHUlVCX1VTQl9ERVNDUklQVE9SX0VORFBPSU5UKQorICAgICAgICAgICAg
ICAgIGJyZWFrOworICAgICAgICAgICAgICBpZiAoIWRlc2MtPmxlbmd0aCkKKyAgICAgICAgICAg
ICAgICB7CisgICAgICAgICAgICAgICAgICBlcnIgPSBHUlVCX1VTQl9FUlJfQkFEREVWSUNFOwor
ICAgICAgICAgICAgICAgICAgZ290byBmYWlsOworICAgICAgICAgICAgICAgIH0KKyAgICAgICAg
ICAgICAgcG9zICs9IGRlc2MtPmxlbmd0aDsKKyAgICAgICAgICAgIH0KIAogCSAgLyogUG9pbnQg
dG8gdGhlIGZpcnN0IGVuZHBvaW50LiAgKi8KIAkgIGRldi0+Y29uZmlnW2ldLmludGVyZltjdXJy
aWZdLmRlc2NlbmRwCg==

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91E92Ecorpappl747corp_--

