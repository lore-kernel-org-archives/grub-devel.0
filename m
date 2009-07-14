Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmjb-0002EX-Se
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 14:28:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmjZ-0002ES-CQ
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:28:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmjU-0002EF-Un
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:28:08 -0400
Received: from [199.232.76.173] (port=49110 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmjU-0002EC-OG
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:28:04 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:61310)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MQmjU-00032Z-Ce
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:28:04 -0400
Received: by ewy17 with SMTP id 17so3864083ewy.42
	for <grub-devel@gnu.org>; Tue, 14 Jul 2009 11:28:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=YMBZplstGqeneSL92Xb2JuVXHH4euRr45cmCP/wjW48=;
	b=Abh73gv05SoRckbEVUu0Ugk7U3EBBd+Fke2m/RRHf6wi65mZ+sIJWVdeewu301PFHe
	gobHVPi4+ho/xZ82gmCj96x16fGeMp9/PEx92kvyW2kYgappKL8XM/GlmzBM0EU1d3B7
	5rjDLovx+2aEBMMi0KbxewLOsKyBhK332Q0Z4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rzfDIW37RkGuWYxSEvpSmYabuXW1PMI0/gppczLo2bPkKMlR/FjSfxewCYKmhaN5PZ
	Cvbm0kTQs0rMscHtXHU6llSwdIdyv+gOGODtlBTu+zyd4MLcedmgUI1CRZQ/5SJE5sIU
	LtDt2uh+/cDtYLK/9saqTHo9BHvx+23fmJSkE=
MIME-Version: 1.0
Received: by 10.210.59.14 with SMTP id h14mr6533247eba.2.1247596081235; Tue, 
	14 Jul 2009 11:28:01 -0700 (PDT)
In-Reply-To: <7fd3376f0907141114m64cc59c0i2cc4a02e4f385d74@mail.gmail.com>
References: <7fd3376f0907141044i6622b992x56251270a068d0a7@mail.gmail.com>
	<d7ead6de0907141104p42579b3fuc65a5c0879ffc2f7@mail.gmail.com>
	<7fd3376f0907141114m64cc59c0i2cc4a02e4f385d74@mail.gmail.com>
Date: Tue, 14 Jul 2009 20:28:01 +0200
Message-ID: <d7ead6de0907141128x104cf532o410d4aa13b852e9a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub change direcional KEYS F9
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
X-List-Received-Date: Tue, 14 Jul 2009 18:28:10 -0000

On Tue, Jul 14, 2009 at 8:14 PM, Gilberto
Fenix<gilberto@sistemafenix.com.br> wrote:
> ok. So How I can make this in grub2?
>
AFAIK it's not implemented yet but it is a useful feature especially
for accessibility. Patches are welcome
> 2009/7/14 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
>>
>> On Tue, Jul 14, 2009 at 7:44 PM, Gilberto
>> Fenix<gilberto@sistemafenix.com.br> wrote:
>> > Hi, People Anybody, know how I can put one key to entry automatic in
>> > grub
>> > option, for example if I push F9 in my keyboard automatic the grub wil=
l
>> > execute teste in file menu.lst.
>> This list is for grub2 and developement exclusively nothing about
>> grub-legacy is accepted. Neither are support requests
>> > See bellow.
>> >
>> > # menu.lst - See: grub(8), info grub, update-grub(8)
>> > #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-install(8), grub-floppy(8),
>> > #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-md5-crypt, /usr/share/doc/grub
>> > #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 and /usr/share/doc/grub-legacy-doc/=
.
>> >
>> > timeout=A0=A0=A0 =A0=A0=A0 5
>> >
>> >
>> > title=A0=A0=A0 =A0=A0=A0 Debian GNU/Linux, kernel 2.6.26-2-686
>> > root=A0=A0=A0 =A0=A0=A0 (hd0,1)
>> > kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-2.6.26-2-686 root=3D/dev/sda2 =
ro quiet
>> > initrd=A0=A0=A0 =A0=A0=A0 /boot/initrd.img-2.6.26-2-686
>> >
>> > ## DO NOT UNCOMMENT THEM, Just edit them to your needs
>> >
>> >
>> > title=A0=A0=A0 =A0=A0=A0 Teste
>> > root=A0=A0=A0 =A0=A0=A0 (hd0,1)
>> > kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-2.6.26-1-686-bigmem root=3D/de=
v/sda2 ro
>> > initrd=A0=A0=A0 =A0=A0=A0 /boot/initrd-2.6.26-1-686-bigmem
>> >
>> > ### END DEBIAN AUTOMAGIC KERNELS LIST
>> >
>> > I need push F9 and execute Title Teste
>> >
>> > What I do this?
>> >
>> > Thanks
>> >
>> > Regards
>> >
>> > Gilberto
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


