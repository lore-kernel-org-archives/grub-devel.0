Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vv6vC-0003NM-RR
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 09:55:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55706)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv6vA-0003ND-6b
	for grub-devel@gnu.org; Mon, 23 Dec 2013 09:55:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv6v9-0004P0-46
	for grub-devel@gnu.org; Mon, 23 Dec 2013 09:55:52 -0500
Received: from mail-wi0-x22a.google.com ([2a00:1450:400c:c05::22a]:39320)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv6v8-0004OD-Tz
	for grub-devel@gnu.org; Mon, 23 Dec 2013 09:55:51 -0500
Received: by mail-wi0-f170.google.com with SMTP id hq4so10511955wib.3
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 06:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=4Uu5KN/KgA2gIbp2C02vbjdNzkH7kGbs46rpM99EoC8=;
	b=j8QHszSk/IUIEtFwrMHYtjWdUdc2YqEvc8YMUooLd0Ul2KYl8Ih1KJJB08aNOHOQyR
	51sCB8QffQiVsXIt/sGNNPXtPKa+RFgQLJq+dM2m91Y2/0xzFv0GS31pG8W5mV6r8dK9
	KUfQ6kSpvq5uGGQ1oKhVpR+vljQTMTXPpaVhmmeFedbskMnWLIyPM1XEZMMrLD6ltqtl
	Rz725QPqVjQSJ/GMadeNegv1WNBeLrpUPy5a/PDMuknVzX2zyUhJHuS2P55nik7ue785
	uZyBoT3597Tqc/dJ08s1PcY3/vsHMUbly3n/WN+Zy6sDMo/pueDU6Xnf3mrDybZiMbiK
	b7Ow==
MIME-Version: 1.0
X-Received: by 10.194.237.99 with SMTP id vb3mr19134617wjc.28.1387810550061;
	Mon, 23 Dec 2013 06:55:50 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 23 Dec 2013 06:55:50 -0800 (PST)
In-Reply-To: <52B841F3.6030802@gmail.com>
References: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
	<52B841F3.6030802@gmail.com>
Date: Mon, 23 Dec 2013 18:55:50 +0400
Message-ID: <CAA91j0Xpzsk3ayoAhyGZPkFPQY6W+R1yvNyoki8Va2FwD=VwPQ@mail.gmail.com>
Subject: Re: "Decompressor is too big" building i386-pc image on Cygwin
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22a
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
X-List-Received-Date: Mon, 23 Dec 2013 14:55:53 -0000

On Mon, Dec 23, 2013 at 6:00 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 23.12.2013 13:42, Andrey Borzenkov wrote:
>> bor@server ~/grub-2.02~beta1
>> $ ./grub-mkimage -d grub-core -O i386-pc -o grub.img
>> ./grub-mkimage: error: Decompressor is too big.
>>
>> bor@server ~/grub-2.02~beta1
>> $ ls -l grub-core/*_decompress.img
>> -rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.img
>>
>> bor@server ~/grub-2.02~beta1
>> $
>>
>> Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 =3D=3D
>> 3584). As I definitely can use beta1 on Linux for the same platform,
>> it looks like Cygwin related?
>>
>
> It has a .rdata section with following contents:
> Contents of section .rdata:
>  9000 4743433a 2028474e 55292034 2e382e32  GCC: (GNU) 4.8.2
>  9010 00000000
> We'll need to find an option to inhibit this

Even if I manually remove .ident "GCC: (GNU) 4.8.2" from generated
assembly file file, it still generates empty .idata section:

bor@server ~/grub-2.02~beta1
$ objdump -h grub-core/lzma_decompress.image.exe

grub-core/lzma_decompress.image.exe:     file format pei-i386

Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .text         00000b30  00008200  00008200  000001e0  2**5
                  CONTENTS, ALLOC, LOAD, CODE
  1 .idata        00000014  00009000  00009000  00000de0  2**2
                  CONTENTS, ALLOC, LOAD, DATA

bor@server ~/grub-2.02~beta1
$ objdump -s -j .idata grub-core/lzma_decompress.image.exe

grub-core/lzma_decompress.image.exe:     file format pei-i386

Contents of section .idata:
 9000 00000000 00000000 00000000 00000000  ................
 9010 00000000                             ....

bor@server ~/grub-2.02~beta1

