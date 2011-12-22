Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RdgYT-0004g0-J2
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2011 06:11:21 -0500
Received: from eggs.gnu.org ([140.186.70.92]:51031)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daletomega@gmail.com>) id 1RdgYQ-0004fF-Cc
	for grub-devel@gnu.org; Thu, 22 Dec 2011 06:11:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daletomega@gmail.com>) id 1RdgYP-0002Zt-9R
	for grub-devel@gnu.org; Thu, 22 Dec 2011 06:11:18 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:52123)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daletomega@gmail.com>) id 1RdgYO-0002ZJ-Pg
	for grub-devel@gnu.org; Thu, 22 Dec 2011 06:11:17 -0500
Received: by eabm6 with SMTP id m6so7233160eab.0
	for <grub-devel@gnu.org>; Thu, 22 Dec 2011 03:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=mZeRkfzLLrqWKOUpRsNW4imZ/wyPYtg+VUx1smMOjQQ=;
	b=cEOFfAPQGECSIbJRRjOIyPRwf/f7xQzMfn1OoLxpptwiuqmScMHIkPLSpO3e97wlFw
	pQikliMvoTuVx2PJHc7TSbmXO2UxL9Ms9t0mNiKiZSJZnfTT3hQb6cDuslj01oESmDU+
	U3BF7iDSJsZMhyadMuST5kDOryZRhMSBTmRYc=
MIME-Version: 1.0
Received: by 10.205.128.12 with SMTP id hc12mr2902639bkc.133.1324552274814;
	Thu, 22 Dec 2011 03:11:14 -0800 (PST)
Received: by 10.204.16.133 with HTTP; Thu, 22 Dec 2011 03:11:14 -0800 (PST)
Date: Thu, 22 Dec 2011 12:11:14 +0100
Message-ID: <CA+dAtZm502WhguSUGTH75XA3hW8bR+ebsNciw2j3WgPJTYrSDQ@mail.gmail.com>
Subject: Default theme for GRUB 2
From: Dalet Omega <daletomega@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000e0cdfd87ed3a72804b4ac5bd1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Thu, 22 Dec 2011 11:11:19 -0000

--000e0cdfd87ed3a72804b4ac5bd1
Content-Type: multipart/alternative; boundary=000e0cdfd87ed3a72104b4ac5bcf

--000e0cdfd87ed3a72104b4ac5bcf
Content-Type: text/plain; charset=ISO-8859-1

Hello,

I composed a theme for GRUB2. You can find it at
http://download-mirror.savannah.gnu.org/releases/grub/daletomega/ (uploaded
by phcoder). In order to get rid of information texts in the theme.txt, the
attached patch is needed. No proprietary material has been used for the
theme.

Kind Regards

Daletomega

--000e0cdfd87ed3a72104b4ac5bcf
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello,<br><br>I composed a theme for GRUB2. You can find it at <a href=3D"h=
ttp://download-mirror.savannah.gnu.org/releases/grub/daletomega/">http://do=
wnload-mirror.savannah.gnu.org/releases/grub/daletomega/</a> (uploaded by p=
hcoder). In order to get rid of information texts in the theme.txt, the att=
ached patch is needed. No proprietary material has been used for the theme.=
<br>
<br>Kind Regards<br><br>Daletomega<br>

--000e0cdfd87ed3a72104b4ac5bcf--
--000e0cdfd87ed3a72804b4ac5bd1
Content-Type: text/x-patch; charset=US-ASCII; name="temp.diff"
Content-Disposition: attachment; filename="temp.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gwhnz5080

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9nZnhtZW51L2d1aV9sYWJlbC5jJwotLS0gZ3J1
Yi1jb3JlL2dmeG1lbnUvZ3VpX2xhYmVsLmMJMjAxMC0xMi0xMCAxNjo0NTo1OCArMDAwMAorKysg
Z3J1Yi1jb3JlL2dmeG1lbnUvZ3VpX2xhYmVsLmMJMjAxMS0xMi0xNSAxMjoxNTozMSArMDAwMApA
QCAtMjIsNiArMjIsNyBAQAogI2luY2x1ZGUgPGdydWIvZ3VpLmg+CiAjaW5jbHVkZSA8Z3J1Yi9m
b250Lmg+CiAjaW5jbHVkZSA8Z3J1Yi9ndWlfc3RyaW5nX3V0aWwuaD4KKyNpbmNsdWRlIDxncnVi
L2kxOG4uaD4KIAogc3RhdGljIGNvbnN0IGNoYXIgKmFsaWduX29wdGlvbnNbXSA9CiB7CkBAIC0x
NzYsNiArMTc3LDE3IEBAIGxhYmVsX3NldF9wcm9wZXJ0eSAodm9pZCAqdnNlbGYsIGNvbnN0IGMK
IAl9CiAgICAgICBlbHNlCiAJeworCSAgIGlmIChncnViX3N0cmNtcCAodmFsdWUsICJAS0VZTUFQ
X0xPTkdAIikgPT0gMCkKKwkgICAgdmFsdWUgPSBfKCJQcmVzcyBlbnRlciB0byBib290IHRoZSBz
ZWxlY3RlZCBPUywgIgorCSAgICAgICAiXCdlXCcgdG8gZWRpdCB0aGUgY29tbWFuZHMgYmVmb3Jl
IGJvb3RpbmcgIgorCSAgICAgICAib3IgXCdjXCcgZm9yIGEgY29tbWFuZC1saW5lLiBFU0MgdG8g
cmV0dXJuIHByZXZpb3VzIG1lbnUuIik7CisgICAgICAgICAgIGVsc2UgaWYgKGdydWJfc3RyY21w
ICh2YWx1ZSwgIkBLRVlNQVBfTUlERExFQCIpID09IDApCisJICAgIHZhbHVlID0gXygiUHJlc3Mg
ZW50ZXIgdG8gYm9vdCB0aGUgc2VsZWN0ZWQgT1MsICIKKwkgICAgICAgIlwnZVwnIHRvIGVkaXQg
dGhlIGNvbW1hbmRzIGJlZm9yZSBib290aW5nICIKKwkgICAgICAgIm9yIFwnY1wnIGZvciBhIGNv
bW1hbmQtbGluZS4iKTsKKwkgICBlbHNlIGlmIChncnViX3N0cmNtcCAodmFsdWUsICJAS0VZTUFQ
X1NIT1JUQCIpID09IDApCisJICAgIHZhbHVlID0gXygiZW50ZXI6IGJvb3QsIFwnZVwnOiBvcHRp
b25zLCBcJ2NcJzogY21kLWxpbmUiKTsKKwkgICAvKiBGSVhNRTogQWRkIG1vcmUgdGVtcGxhdGVz
IGhlcmUgaWYgbmVlZGVkLiAgKi8KIAkgIHNlbGYtPnRlbXBsYXRlID0gZ3J1Yl9zdHJkdXAgKHZh
bHVlKTsKIAkgIHNlbGYtPnRleHQgPSBncnViX3hhc3ByaW50ZiAodmFsdWUsIHNlbGYtPnZhbHVl
KTsKIAl9Cgo=
--000e0cdfd87ed3a72804b4ac5bd1--

