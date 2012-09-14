Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TCXzV-0008VK-Nt
	for mharc-grub-devel@gnu.org; Fri, 14 Sep 2012 11:39:37 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53711)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TCXzP-0008Pj-10
	for grub-devel@gnu.org; Fri, 14 Sep 2012 11:39:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TCXzE-0003z0-AY
	for grub-devel@gnu.org; Fri, 14 Sep 2012 11:39:30 -0400
Received: from e8.ny.us.ibm.com ([32.97.182.138]:47299)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TCXzE-0003ym-6D
	for grub-devel@gnu.org; Fri, 14 Sep 2012 11:39:20 -0400
Received: from /spool/local
	by e8.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Fri, 14 Sep 2012 11:39:16 -0400
Received: from d01relay05.pok.ibm.com (9.56.227.237)
	by e8.ny.us.ibm.com (192.168.1.108) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 14 Sep 2012 11:39:14 -0400
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by d01relay05.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q8EFdCJG134224
	for <grub-devel@gnu.org>; Fri, 14 Sep 2012 11:39:13 -0400
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP
	id q8EFcppF016646
	for <grub-devel@gnu.org>; Fri, 14 Sep 2012 09:38:53 -0600
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d03av01.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q8EFcpAn016590; Fri, 14 Sep 2012 09:38:51 -0600
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id CDD5416021C6; Fri, 14 Sep 2012 11:38:50 -0400 (EDT)
Received: from 9.8.12.231 ([9.8.12.231]) by imap.linux.ibm.com (Horde
	Framework) with HTTP; Fri, 14 Sep 2012 11:38:50 -0400
Date: Fri, 14 Sep 2012 11:38:50 -0400
Message-ID: <20120914113850.Horde.LnehqZir309QU0_KrbfCiyA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Use dynamic allocation for the bootpath buffer
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_RWMRkpir309QU0_KrZQCiyA"
MIME-Version: 1.0
x-cbid: 12091415-9360-0000-0000-00000AA62FAE
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.182.138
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
X-List-Received-Date: Fri, 14 Sep 2012 15:39:36 -0000

This message is in MIME format.

--=_RWMRkpir309QU0_KrZQCiyA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

There are some cases when the device path is bigger then 64 chars.  
Using a dynamic allocation will avoid problems with the size.

--
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group

--=_RWMRkpir309QU0_KrZQCiyA
Content-Type: application/octet-stream; name=bootpath_size.path
Content-Disposition: attachment; filename=bootpath_size.path; size=1764
Content-Transfer-Encoding: base64

PT09IG1vZGlmaWVkIGZpbGUgJ0NoYW5nZUxvZycKLS0tIENoYW5nZUxvZwkyMDEyLTA5LTE0IDEw
OjIzOjM2ICswMDAwCisrKyBDaGFuZ2VMb2cJMjAxMi0wOS0xNCAyMTo0NjoxNyArMDAwMApAQCAt
MSwzICsxLDggQEAKKzIwMTItMDktMTQgIFBhdWxvIEZsYWJpYW5vIFNtb3JpZ28gPHBmc21vcmln
b0Bici5pYm0uY29tPgorCisJKiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgKGdydWJf
bWFjaGluZV9nZXRfYm9vdGxvY2F0aW9uKTogVXNlCisJZHluYW1pYyBhbGxvY2F0aW9uIGZvciB0
aGUgYm9vdHBhdGggYnVmZmVyLgorCiAyMDEyLTA5LTE0ICBDb2xpbiBXYXRzb24gIDxjandhdHNv
bkB1YnVudHUuY29tPgogCiAJKiBncnViLWNvcmUvdGVybS90ZXJtaW5mby5jOiBPbmx5IGZpeCB1
cCBwb3dlcnBjIGtleSByZXBlYXQgb24KCj09PSBtb2RpZmllZCBmaWxlICdncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9pbml0LmMnCi0tLSBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMJMjAx
Mi0wNi0xMSAxODo0NDozOCArMDAwMAorKysgZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5j
CTIwMTItMDktMTQgMjE6Mjc6MjggKzAwMDAKQEAgLTgyLDE4ICs4MiwyOCBAQAogdm9pZAogZ3J1
Yl9tYWNoaW5lX2dldF9ib290bG9jYXRpb24gKGNoYXIgKipkZXZpY2UsIGNoYXIgKipwYXRoKQog
ewotICBjaGFyIGJvb3RwYXRoWzY0XTsgLyogWFhYIGNoZWNrIGxlbmd0aCAqLworICBjaGFyICpi
b290cGF0aDsKKyAgZ3J1Yl9zc2l6ZV90IGJvb3RwYXRoX3NpemU7CiAgIGNoYXIgKmZpbGVuYW1l
OwogICBjaGFyICp0eXBlOwotICAgCi0gIGlmIChncnViX2llZWUxMjc1X2dldF9wcm9wZXJ0eSAo
Z3J1Yl9pZWVlMTI3NV9jaG9zZW4sICJib290cGF0aCIsICZib290cGF0aCwKLQkJCQkgIHNpemVv
ZiAoYm9vdHBhdGgpLCAwKSkKKworICBpZiAoZ3J1Yl9pZWVlMTI3NV9nZXRfcHJvcGVydHlfbGVu
Z3RoIChncnViX2llZWUxMjc1X2Nob3NlbiwgImJvb3RwYXRoIiwKKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAmYm9vdHBhdGhfc2l6ZSkpCiAgICAgewogICAgICAg
LyogU2hvdWxkIG5ldmVyIGhhcHBlbi4gICovCiAgICAgICBncnViX3ByaW50ZiAoIi9jaG9zZW4v
Ym9vdHBhdGggcHJvcGVydHkgbWlzc2luZyFcbiIpOwogICAgICAgcmV0dXJuOwogICAgIH0KIAor
ICBib290cGF0aCA9IChjaGFyICopIGdydWJfbWFsbG9jICgoZ3J1Yl9zaXplX3QpIGJvb3RwYXRo
X3NpemUpOworICBpZiAoISBib290cGF0aCkKKyAgICB7CisgICAgICBncnViX3ByaW50ZiAoIkNh
bm5vdCBhbGxvY2F0ZSBib290cGF0aCBidWZmZXIuXG4iKTsKKyAgICAgIHJldHVybjsKKyAgICB9
CisgIGdydWJfaWVlZTEyNzVfZ2V0X3Byb3BlcnR5IChncnViX2llZWUxMjc1X2Nob3NlbiwgImJv
b3RwYXRoIiwgYm9vdHBhdGgsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAoZ3J1Yl9z
aXplX3QpIGJvb3RwYXRoX3NpemUsIDApOworCiAgIC8qIFRyYW5zZm9ybSBhbiBPRiBkZXZpY2Ug
cGF0aCB0byBhIEdSVUIgcGF0aC4gICovCiAKICAgdHlwZSA9IGdydWJfaWVlZTEyNzVfZ2V0X2Rl
dmljZV90eXBlIChib290cGF0aCk7CkBAIC0xMzIsNiArMTQyLDcgQEAKIAkgICpwYXRoID0gZmls
ZW5hbWU7CiAJfQogICAgIH0KKyAgZ3J1Yl9mcmVlIChib290cGF0aCk7CiB9CiAKIC8qIENsYWlt
IHNvbWUgYXZhaWxhYmxlIG1lbW9yeSBpbiB0aGUgZmlyc3QgL21lbW9yeSBub2RlLiAqLwoK
--=_RWMRkpir309QU0_KrZQCiyA--


