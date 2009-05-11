Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3Zrl-0005Sz-6j
	for mharc-grub-devel@gnu.org; Mon, 11 May 2009 14:04:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3Zrj-0005Rw-Lo
	for grub-devel@gnu.org; Mon, 11 May 2009 14:04:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3Zre-0005OO-Ng
	for grub-devel@gnu.org; Mon, 11 May 2009 14:04:39 -0400
Received: from [199.232.76.173] (port=32951 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3Zre-0005OG-Hb
	for grub-devel@gnu.org; Mon, 11 May 2009 14:04:34 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:61084)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1M3Zrd-0003eH-R9
	for grub-devel@gnu.org; Mon, 11 May 2009 14:04:34 -0400
Received: by fxm17 with SMTP id 17so3022478fxm.42
	for <grub-devel@gnu.org>; Mon, 11 May 2009 11:04:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=rf/3fgWeaO2PanplnSF3U+8BAmNH+XVE/8S1Zfa6p9g=;
	b=LOYuhz8LTMT6AhGmFjAlYfXZkKCIFvmCXpTqazS3uWPoNoJHpXtrDkxeGrZGwqiTqd
	nt4i1xdMJQ/av82bZBXw4lf/1nvEkYlZRY6mEjox86FX8Ic6vLGh7WKWZ06+HiaO9BCF
	fGoXP4NJ0KNejhvf6NzIOZtXWmSFCT41V0Wtk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=RXzqgR+Iup3ogxBSOsICzGqNflyIYj2OwAyewCmUbsl2JeWzIDUfBkTXSVpKevEhQI
	bi5L8a8jRS42j9mhojd5wPm9MygOj6tyKA5bGzilCEOIUaATxuIwT+gd6MJjtVwcGHL5
	/OuplWHAcHylM59/dhc2AiLCWs1tixuv7zxfo=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.65.9 with SMTP id n9mr6826470fga.47.1242065071924; Mon, 11 
	May 2009 11:04:31 -0700 (PDT)
In-Reply-To: <d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<48f46e890905110348u23ca548bh68b068cb4cc9008@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
Date: Mon, 11 May 2009 20:04:31 +0200
X-Google-Sender-Auth: 9b9c0f7cfafe3f82
Message-ID: <acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Mon, 11 May 2009 18:04:40 -0000

It compiles for me, but even with outcommented line in grub-mkimage.c
it does not start.

On Mon, May 11, 2009 at 6:45 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On Mon, May 11, 2009 at 6:30 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>> On Mon, May 11, 2009 at 12:48 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>>
>>> Hi,
>>> patches were applied with grub2 rev 2202, compiles and builds grub.efi =
in Mac OSX 10.5.6 , i686-apple-darwin9-gcc-4.0.1, with no errors, but fails=
 to run grub.efi.
>>> ./configure =A0--with-platform=3Defi --target=3Dx86_64
>>> ./grub-mkimage -d . -o grubosx.efi appleldr boot cat cmp chain configfi=
le crc date echo ext2 fixvideo fat fs_uuid gpt gptsync halt help hexdump hf=
s =A0hfsplus iso9660 linux loopback loadbios lspci ls minicmd memrw ntfs pc=
 pci reboot reiserfs read scsi sleep search sh video videotest xfs
>>> rEFIt then gives -
>>> =A0=A0 =A0Starting grubosx.efi
>>> and hangs there (i.e. before the Welcome to GRUB).
>>
> Also it looks like the problems are limited to kernel.mod. If you take
> this file from linux build rest should be fine
>> It's a bug in grub-mkimage - it inappropriately assumes that text is a
>> first segment. I'll fix it. Temporarily you can just comment out the
>> following line:
>> util/i386/efi/grub-mkimage.c: line 104: strcpy (kernel_image + sizeof
>> (Elf_Ehdr) + GRUB_KERNEL_MACHINE_PREFIX, prefix);
>>>
>>> Attempt to compile macho2img.c gave error, but is this needed for x86_6=
4?
>>>
>>> On Mon, May 11, 2009 at 2:46 AM, Vladimir 'phcoder' Serbinenko <phcoder=
@gmail.com> wrote:
>>>>
>>>> Hello. With this patch you can compile grub2 using Apple's gcc. Only p=
artially tested. You need objconv available from http://www.agner.org/optim=
ize/ licensed under GPL and additionally patched with attached patch
>>>> Then you need to patch grub2 with attached patch. If you compile for i=
386-pcbefore you begin you need to compile execute:
>>>> gcc -o macho2img util/macho2img.c -Iinclude
>>>> Then just compile grub2 normally. I will look how to automatise the co=
mpilation of macho2img
>>>> --
>>>> Regards
>>>> Vladimir 'phcoder' Serbinenko
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>>
>>>
>>> --
>>> Cros (pxw)
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


