Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WgAmn-0004Em-B6
	for mharc-grub-devel@gnu.org; Fri, 02 May 2014 06:33:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WgAmg-0004E9-B2
	for grub-devel@gnu.org; Fri, 02 May 2014 06:33:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WgAmY-0007OR-TJ
	for grub-devel@gnu.org; Fri, 02 May 2014 06:33:38 -0400
Received: from smtp5-g21.free.fr ([212.27.42.5]:54536)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WgAmY-0007OF-NN
	for grub-devel@gnu.org; Fri, 02 May 2014 06:33:30 -0400
Received: from mac-de-yves.private.network (unknown [88.175.100.234])
	by smtp5-g21.free.fr (Postfix) with ESMTP id 19F41D480B1
	for <grub-devel@gnu.org>; Fri,  2 May 2014 12:32:39 +0200 (CEST)
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: Patch to compile grub2 with Apple compiler
From: Yves Blusseau <blusseau@zetam.org>
In-Reply-To: <5353D572.7020309@gmail.com>
Date: Fri, 2 May 2014 12:33:26 +0200
Content-Transfer-Encoding: quoted-printable
Message-Id: <E795D1CA-00D1-492F-91E9-EA161B4D75C9@zetam.org>
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>	<534301C7.9060306@gmail.com>	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>	<FFF7D58D-DC50-4427-B47A-DE469974C3C2@zetam.org>	<53470B1D.5090908@gmail.com>	<4B88F6F1-7508-493F-AEFF-38E80FE8100D@zetam.org>	<20140412210620.6cf2563c@opensuse.site>
	<76E9DB82-FC79-440E-B506-2484773D99C0@zetam.org>
	<5353D572.7020309@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 212.27.42.5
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
X-List-Received-Date: Fri, 02 May 2014 10:33:44 -0000


Le 20 avr. 2014 =C3=A0 16:10, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> a =C3=A9crit :

> On 12.04.2014 19:54, Yves Blusseau wrote:
>>=20
>> Le 12 avr. 2014 =C3=A0 19:06, Andrey Borzenkov <arvidjaar@gmail.com> =
a =C3=A9crit :
>>=20
>>> =D0=92 Sat, 12 Apr 2014 13:27:57 +0200
>>> Yves Blusseau <blusseau@zetam.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>=20
>>>> The "i386-pc" version built from OSX doesn't work.
>>>> It will only display Grub Loading=E2=80=A6
>>>>=20
> Not surprising. Apple misassembler generates correct 16-bit code only
> when stars are right.
> Every version of Apple misassembler has bugs, every version they are
> different. You'd need to disassemble the resulting code and compare it
> with original file to know which instructions are wrong.
> Just a hunch: it may be ADDR32/DATA32. Attached is my experimental =
patch
> for removal of ADDR32/DATA32

Same Error with the patch: only Grub Loading=E2=80=A6 is displayed.
Do you want some files to find the differences with grub compiled on =
linux ?

Regards,
Yves


