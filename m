Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WYtny-0001Pp-FY
	for mharc-grub-devel@gnu.org; Sat, 12 Apr 2014 05:00:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54319)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WYtnn-0000xb-Ri
	for grub-devel@gnu.org; Sat, 12 Apr 2014 05:00:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WYtne-0006Fh-QD
	for grub-devel@gnu.org; Sat, 12 Apr 2014 05:00:43 -0400
Received: from smtp4-g21.free.fr ([2a01:e0c:1:1599::13]:51666)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WYtnd-0006FM-OO
	for grub-devel@gnu.org; Sat, 12 Apr 2014 05:00:34 -0400
Received: from mac-de-yves.private.network (unknown [88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 4FD264C80DB
	for <grub-devel@gnu.org>; Sat, 12 Apr 2014 11:00:25 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_8C56F80E-4377-413F-A5AA-F70189D1ADAC";
	protocol="application/pkcs7-signature"; micalg=sha1
Message-Id: <E98A2B31-9A26-4F10-B939-671C508FACA9@zetam.org>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: Patch to compile grub2 with Apple compiler
Date: Sat, 12 Apr 2014 11:00:22 +0200
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>	<534301C7.9060306@gmail.com>	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
	<FFF7D58D-DC50-4427-B47A-DE469974C3C2@zetam.org>
	<53470B1D.5090908@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <53470B1D.5090908@gmail.com>
X-Mailer: Apple Mail (2.1510)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:e0c:1:1599::13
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
X-List-Received-Date: Sat, 12 Apr 2014 09:00:52 -0000


--Apple-Mail=_8C56F80E-4377-413F-A5AA-F70189D1ADAC
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


Le 10 avr. 2014 =C3=A0 23:20, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> a =C3=A9crit :

> On 09.04.2014 13:11, Yves Blusseau wrote:
>> Is this patch ok ?
>> Is yes can i commit it ?
>>=20
> Did you test it?
Yes i test it. Compile grub (EFI) on OSX 10.8.5 (Mountain Lion) with =
Xcode 5.1 and it's working.
I have needed to copy the boot.efi file manually. I will try to make a =
patch to correct the problem.
Also i need to test the "bios" version of grub.

So you can commit the patch.

Regards,
Yves=

--Apple-Mail=_8C56F80E-4377-413F-A5AA-F70189D1ADAC
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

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

--Apple-Mail=_8C56F80E-4377-413F-A5AA-F70189D1ADAC--

