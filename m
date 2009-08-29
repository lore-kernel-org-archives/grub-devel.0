Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MhEvl-0001Jg-LH
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 23:48:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MhEvj-0001HH-BX
	for grub-devel@gnu.org; Fri, 28 Aug 2009 23:48:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MhEve-0001Aw-Qj
	for grub-devel@gnu.org; Fri, 28 Aug 2009 23:48:43 -0400
Received: from [199.232.76.173] (port=51666 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MhEve-0001AF-7k
	for grub-devel@gnu.org; Fri, 28 Aug 2009 23:48:38 -0400
Received: from mail-pz0-f202.google.com ([209.85.222.202]:39450)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MhEvd-0008Ak-Hs
	for grub-devel@gnu.org; Fri, 28 Aug 2009 23:48:37 -0400
Received: by pzk40 with SMTP id 40so2428245pzk.26
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 20:48:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7eIE7DNmeAsjUOfZMqusKutzatFdX2uJyaDfc3OquYQ=;
	b=FxFKIF5KADkvMvPFd65kBeIy6yPFE2EX3tQWfvMCeOrGXIriZykbZLB71kSa4uXf9X
	7AsfNpMsppY8fxKCvsNucPtEfIpcPTvyJuwnS4AoRPAkNlSCm7M8ASW0pmDobGuzRpSH
	qG6bNvidv6+i1SFBZmg9lrFBZEfF6AOm9YBuM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZBG4MTypXeztuj2HzWN9c2prywCwbzm6+p4sIAq5aVDdgfebOv5jPNsTrbzA2991Ea
	YndTLPuGOTg6YjvronxRhXOpV0BIsjncxpBBbmr1teSbt38BworPz2ruNwz29NkXNAr8
	u+CwBKVRAHE6UsbGW4+zWnF7MGlHYKlm/RTrc=
MIME-Version: 1.0
Received: by 10.140.135.20 with SMTP id i20mr1024718rvd.145.1251517715097; 
	Fri, 28 Aug 2009 20:48:35 -0700 (PDT)
In-Reply-To: <a5d587fb0908281559k56d6d65bsafc1925f2986351c@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
	<d7ead6de0904190350k385a507al76d5211fed3db832@mail.gmail.com>
	<48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
	<d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
	<a5d587fb0908281559k56d6d65bsafc1925f2986351c@mail.gmail.com>
Date: Sat, 29 Aug 2009 11:48:35 +0800
Message-ID: <ca0f59980908282048w768f9224ua805c517d8647152@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Sat, 29 Aug 2009 03:48:43 -0000

On Sat, Aug 29, 2009 at 6:59 AM, Michal Suchanek<hramrach@centrum.cz> wrote=
:
> Hello
>
> the bless command is nice.
>
> 2009/4/19 Vladimir Serbinenko <phcoder@gmail.com>:
>> Thank you for the testing and info.
>>>
>>> Redundant info -
>>> I checked the OSX bless utility, it requires both folder and file, or i=
t
>>> will not agree to bless the file.
>>
>> I'm nearly sure now that folder blessing (+tbxi attribute) is used on pp=
c
>> macs and file blessing on=A0 intel macs. Now the question is how we do i=
t. We
>> can either keep the current syntax or IMO it's better to have two comman=
ds:
>
> Wouldn't it be reasonable to bless both the file and the directory?

Hi,

Actually, I think the correct handling is to first bless a boot
directory (storing the directory id in header), then bless a boot file
(add +tbxi attribute), that's why the bless command in OSX needs needs
both --folder and --file option.

>
>> intelmacbless and ppcmacbless both accepting file as an argument. First =
one
>> updates finderInfo[1] and the second one updates finderInfo[0] and sets
>> filetype of given file to tbxi and if any other file has the type tbxi i=
n
>> the same directory then change it to any other value (e.g. tbxj)
>
> Couldn't the bless command check the machine type of the file and
> change file type on ppc files and bless the file for i386 files?
>
> It's OK if the command has parameters that specify what to do and are
> explained in the help but it should just do the right thing when you
> specify the file to bless.
>
> Would it be possible to make an i386+ppc efi boot CD this way? Would
> the i386 grub boot on 64bit systems or are two CDs needed for i386 and
> amd64?

Yeah, osx support fat binaries that contains code from multiple architectur=
e.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


