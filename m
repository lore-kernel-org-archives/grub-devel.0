Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFlRW-00056p-Ol
	for mharc-grub-devel@gnu.org; Mon, 07 Jul 2008 03:47:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFlRU-00054A-Lc
	for grub-devel@gnu.org; Mon, 07 Jul 2008 03:47:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFlRT-00051D-1f
	for grub-devel@gnu.org; Mon, 07 Jul 2008 03:47:24 -0400
Received: from [199.232.76.173] (port=38516 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFlRS-00050t-MJ
	for grub-devel@gnu.org; Mon, 07 Jul 2008 03:47:22 -0400
Received: from mx20.gnu.org ([199.232.41.8]:2605)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60)
	(envelope-from <prvs=lampersperger.andreas=067ae8b49@heidenhain.de>)
	id 1KFlRS-0005FG-4z
	for grub-devel@gnu.org; Mon, 07 Jul 2008 03:47:22 -0400
Received: from mx02.jhcn.net ([194.25.102.130])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <prvs=lampersperger.andreas=067ae8b49@heidenhain.de>)
	id 1KFlRI-0005w7-UY
	for grub-devel@gnu.org; Mon, 07 Jul 2008 03:47:13 -0400
Received: from unknown (HELO de01mx04.global.jhcn.net) ([10.1.1.57])
	by mx02out.jhcn.net with ESMTP; 07 Jul 2008 09:47:05 +0200
Received: (from mail@localhost)
	by de01mx04.global.jhcn.net (8.12.10/8.12.10) id m677l5go021972
	for <grub-devel@gnu.org>; Mon, 7 Jul 2008 09:47:05 +0200
Received: from de01ex06.global.jhcn.net by gateway id /processing/kwYkMq8d;
	Mon Jul 07 09:46:59 2008
Received: from de01ex03.GLOBAL.JHCN.NET (10.1.1.42) by
	de01ex06.GLOBAL.JHCN.NET (10.1.1.176) with Microsoft SMTP Server id
	8.1.278.0; Mon, 7 Jul 2008 09:46:59 +0200
Received: from de01ex02.GLOBAL.JHCN.NET ([10.1.1.22]) by
	de01ex03.GLOBAL.JHCN.NET with Microsoft SMTPSVC(6.0.3790.2499);
	Mon, 7 Jul 2008 09:46:59 +0200
X-MimeOLE: Produced By Microsoft Exchange V6.5
MIME-Version: 1.0
Date: Mon, 7 Jul 2008 09:46:58 +0200
Message-ID: <7B9B6F61B189D94CA8CEE58A449BF3A903338727@de01ex02.GLOBAL.JHCN.NET>
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH] Test for files with ls
Thread-Index: AcjgBaKcrCA7QwnkTjSNv213t2Uvcw==
From: Lampersperger Andreas <lampersperger.andreas@heidenhain.de>
To: <grub-devel@gnu.org>
X-OriginalArrivalTime: 07 Jul 2008 07:46:59.0126 (UTC)
	FILETIME=[A2D31560:01C8E005]
Content-Class: urn:content-classes:message
Content-Type: multipart/mixed; boundary="----_=_NextPart_001_01C8E005.A3111AF5"
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: [PATCH] Test for files with ls
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Jul 2008 07:47:24 -0000

------_=_NextPart_001_01C8E005.A3111AF5
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

I have there a small patch to commands/ls.c, whichs makes the
ls-command return an error for non existing fils (as the bash ls
command).

With this patch, one can have in the grub.cfg files statements like:

if ls /boot/grub/grub.cfg.gfx ; then
    source /boot/grub/grub.cfg.gfx
fi

I would be glad if you accept the patch or give me comments to improve
the patch.

Andreas


------_=_NextPart_001_01C8E005.A3111AF5
Content-Type: application/octet-stream; name="lsreturnserr"
Content-Transfer-Encoding: base64
Content-Description: lsreturnserr
Content-Disposition: attachment; filename="lsreturnserr"

SW5kZXg6IGdydWItMS45Ni9jb21tYW5kcy9scy5jCj09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLS0tIGdydWItMS45Ni5v
cmlnL2NvbW1hbmRzL2xzLmMKKysrIGdydWItMS45Ni9jb21tYW5kcy9scy5jCkBAIC02OCw2ICs2
OCw3IEBAIGdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGwKICAgZ3J1Yl9m
c190IGZzOwogICBjb25zdCBjaGFyICpwYXRoOwogICBncnViX2RldmljZV90IGRldjsKKyAgZ3J1
Yl9lcnJfdCBlcnIgPSAwOwogICBhdXRvIGludCBwcmludF9maWxlcyAoY29uc3QgY2hhciAqZmls
ZW5hbWUsIGludCBkaXIpOwogICBhdXRvIGludCBwcmludF9maWxlc19sb25nIChjb25zdCBjaGFy
ICpmaWxlbmFtZSwgaW50IGRpcik7CiAgIApAQCAtMTQxLDggKzE0MiwxMCBAQCBncnViX2xzX2xp
c3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsCiAKICAgZGV2aWNlX25hbWUgPSBncnViX2Zp
bGVfZ2V0X2RldmljZV9uYW1lIChkaXJuYW1lKTsKICAgZGV2ID0gZ3J1Yl9kZXZpY2Vfb3BlbiAo
ZGV2aWNlX25hbWUpOwotICBpZiAoISBkZXYpCisgIGlmICghIGRldikgeworICAgIGVyciA9IEdS
VUJfRVJSX0ZJTEVfTk9UX0ZPVU5EOwogICAgIGdvdG8gZmFpbDsKKyAgfQogCiAgIGZzID0gZ3J1
Yl9mc19wcm9iZSAoZGV2KTsKICAgcGF0aCA9IGdydWJfc3RyY2hyIChkaXJuYW1lLCAnKScpOwpA
QCAtMTcxLDYgKzE3NCwxMiBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGlu
dCBsCiAgICAgICBlbHNlCiAJKGZzLT5kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGVzKTsKIAor
CSAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfRklMRV9OT1RfRk9VTkQKKwkgICAgJiYgcGF0
aFtncnViX3N0cmxlbiAocGF0aCkgLSAxXSAhPSAnLycpIHsKKwkJZXJyID0gZ3J1Yl9lcnJubzsK
KwkJZ290byBmYWlsOworCSAgfQorCiAgICAgICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9C
QURfRklMRV9UWVBFCiAJICAmJiBwYXRoW2dydWJfc3RybGVuIChwYXRoKSAtIDFdICE9ICcvJykK
IAl7CkBAIC0xODEsMTUgKzE5MCwxOSBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5h
bWUsIGludCBsCiAJICBncnViX2Vycm5vID0gMDsKIAkgIAogCSAgZmlsZSA9IGdydWJfZmlsZV9v
cGVuIChkaXJuYW1lKTsKLQkgIGlmICghIGZpbGUpCisJICBpZiAoISBmaWxlKSB7CisJICAgIGVy
ciA9IEdSVUJfRVJSX0ZJTEVfTk9UX0ZPVU5EOwogCSAgICBnb3RvIGZhaWw7CisJICB9CiAJICAK
IAkgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7CiAJICAKIAkgIHAgPSBncnViX3N0cnJjaHIgKGRp
cm5hbWUsICcvJykgKyAxOwogCSAgZGlybmFtZSA9IGdydWJfc3RybmR1cCAoZGlybmFtZSwgcCAt
IGRpcm5hbWUpOwotCSAgaWYgKCEgZGlybmFtZSkKKwkgIGlmICghIGRpcm5hbWUpIHsKKwkgICAg
ZXJyID0gR1JVQl9FUlJfRklMRV9OT1RfRk9VTkQ7CiAJICAgIGdvdG8gZmFpbDsKKwkgIH0KIAog
CSAgYWxsID0gMTsKIAkgIGlmIChsb25nbGlzdCkKQEAgLTIxMiwxOSArMjI1LDIxIEBAIGdydWJf
bHNfbGlzdF9maWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGwKICAgICAgIAogICBncnViX2ZyZWUg
KGRldmljZV9uYW1lKTsKIAotICByZXR1cm4gMDsKKyAgcmV0dXJuIGVycjsKIH0KIAogc3RhdGlj
IGdydWJfZXJyX3QKIGdydWJfY21kX2xzIChzdHJ1Y3QgZ3J1Yl9hcmdfbGlzdCAqc3RhdGUsIGlu
dCBhcmdjLCBjaGFyICoqYXJncykKIHsKKyAgZ3J1Yl9lcnJfdCByZXQ7CisKICAgaWYgKGFyZ2Mg
PT0gMCkKLSAgICBncnViX2xzX2xpc3RfZGV2aWNlcyAoc3RhdGVbMF0uc2V0KTsKKyAgICByZXQg
PSBncnViX2xzX2xpc3RfZGV2aWNlcyAoc3RhdGVbMF0uc2V0KTsKICAgZWxzZQotICAgIGdydWJf
bHNfbGlzdF9maWxlcyAoYXJnc1swXSwgc3RhdGVbMF0uc2V0LCBzdGF0ZVsyXS5zZXQsCisgICAg
cmV0ID0gZ3J1Yl9sc19saXN0X2ZpbGVzIChhcmdzWzBdLCBzdGF0ZVswXS5zZXQsIHN0YXRlWzJd
LnNldCwKIAkJCXN0YXRlWzFdLnNldCk7CiAKLSAgcmV0dXJuIDA7CisgIHJldHVybiByZXQ7CiB9
CiAKIEdSVUJfTU9EX0lOSVQobHMpCg==

------_=_NextPart_001_01C8E005.A3111AF5
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

---------------------------------------------------------------------------=
----------------------------
Registergericht: Traunstein / Registry Court: HRB 275 =E2=80=93 Sitz / Head=
 Office: Traunreut
Aufsichtsratsvorsitzender / Chairman of Supervisory Board: Rainer Burkhard
Gesch=C3=A4ftsf=C3=BChrung / Management Board: Thomas Sesselmann (Vorsitzen=
der / Chairman),
Michael Grimm, Rainer Hagl, Matthias Fauser

E-Mail Haftungsausschluss / E-Mail Disclaimer: http://www.heidenhain.de/dis=
claimer


------_=_NextPart_001_01C8E005.A3111AF5--




