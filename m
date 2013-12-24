Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvMa3-0000Y2-RJ
	for mharc-grub-devel@gnu.org; Tue, 24 Dec 2013 02:39:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56777)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvMZx-0000XW-E7
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:39:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvMZw-00010L-Hq
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:39:01 -0500
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:51455)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvMZw-00010E-BC
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:39:00 -0500
Received: by mail-wg0-f41.google.com with SMTP id y10so9856060wgg.0
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 23:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=3chsghs9sAHFyBALAxuWVDTl7j3h8GKwgW/ypTeoVo8=;
	b=PcznI7Cmat36dLUq9NvJC0jzyB2eZAT7Yz/CCLd2e0rEO3IfX6FS2BdMdmuNLsBacU
	FHMyaiv0zebMfx9VIRA6/4iSP+7Z24KfKPaU76XpPcqNQHNOJcO3y3FnuJKJi+Jby7Ho
	VMy3FzY01raTEk7XmWDhUsFhX9NUinWG7H4HtF5T+niHIV2MoGV7rgWQ9UiXgEqlYi4o
	C+ZiPacAIprU1acufNyxQta7fFlBTjf/s/7d6oA8xH8Sdx3Ne7xxunhxRA/CadGXtY6C
	P92YYDBvaN10//EFodpT+X95yJZo7PKS1IwtlUdpbMoAHeh98GSnR/MgNb6+EtdmzwjK
	+HsA==
MIME-Version: 1.0
X-Received: by 10.180.74.174 with SMTP id u14mr22132565wiv.45.1387870739143;
	Mon, 23 Dec 2013 23:38:59 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 23 Dec 2013 23:38:59 -0800 (PST)
In-Reply-To: <52B841F3.6030802@gmail.com>
References: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
	<52B841F3.6030802@gmail.com>
Date: Tue, 24 Dec 2013 11:38:59 +0400
Message-ID: <CAA91j0UFojhL-thy6bKsG+-bNCWzYJ-VqstiSkjsj09TLfofXw@mail.gmail.com>
Subject: Re: "Decompressor is too big" building i386-pc image on Cygwin
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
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
X-List-Received-Date: Tue, 24 Dec 2013 07:39:06 -0000

On Mon, Dec 23, 2013 at 6:00 PM, Vladimir '=F6-coder/phcoder' Serbinenko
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

Adding -Qn to TARGET_CFLAGS fixes it.

Small downside is, compiler used to generate files is no more present
in *.image and *.modules. May be we could stuff it in modinfo.sh to
facilitate debugging.

