Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lm3v6-0000os-52
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2009 06:31:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lm3v3-0000oi-W7
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:31:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lm3uy-0000oW-Gm
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:31:40 -0400
Received: from [199.232.76.173] (port=34407 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lm3uy-0000oT-Af
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:31:36 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:47192)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1Lm3ux-0007xE-MW
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:31:36 -0400
Received: by fxm10 with SMTP id 10so2033917fxm.42
	for <grub-devel@gnu.org>; Tue, 24 Mar 2009 03:31:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=24Ji4PXMwd73R/8QUSOJWaFFfIrzgWRPXwtsK0iNJZY=;
	b=vdCR11JyL/WqlK5481lD3RI+Z40tK549EY3/ZI+zPWTb0uFIATBnOunLLxXCIebLoj
	gb/UTa4neC13bFA8RHcjB92WbLnQ7rLyYAKXxEL+oer5iuMgcNNYJWO9Iz6FLahX6lP5
	iX8U++96Piwbeiy+GeSKq02y97ZBJHWDEdLnk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oSrlH7FCYNTPZAlwNzTjZWYSB8c7NwxUiNTsW96MEJ6bjA/FXXsIzX46TqWBPuX8tG
	5sNwIm7DY2uFOHO3aYwMJ9fSxBHLd0LQ8Ujafq9x/Bi2DyhNKt9ATOCO8g/VlzFz2pqs
	1987Q4Otp7BuMZRH8bZxGhfe5r/JMR4tvuWSk=
MIME-Version: 1.0
Received: by 10.204.52.2 with SMTP id f2mr2885352bkg.90.1237890694039; Tue, 24 
	Mar 2009 03:31:34 -0700 (PDT)
In-Reply-To: <49C809BB.2000006@gmail.com>
References: <49C780C3.4010403@gmail.com>
	<fd8d61830903231416m4f61e791vd8dc0add241113b0@mail.gmail.com>
	<49C809BB.2000006@gmail.com>
Date: Tue, 24 Mar 2009 12:31:33 +0200
Message-ID: <fd8d61830903240331q1d3901b2r41a2cece67713e32@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot on EFI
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
X-List-Received-Date: Tue, 24 Mar 2009 10:31:42 -0000

Dear Vladimir,
I tried rev 2030 and 2037.
And I also had few errors on patching stage.

I think it is a good idea to commit your code to head branch.
I will wait for it and try it asap.

Thank you.

On Tue, Mar 24, 2009 at 12:14 AM, phcoder <phcoder@gmail.com> wrote:
> Try with 2030. Actually it's diffed against 2030+some of my posted and
> unposted patches. If it still doesn't apply please report I'll update and
> rediff it against HEAD.
> I'm interested in behaviour of this code on real EFI however doesn't expe=
ct
> this version to be able to work completely.
> x86_64-efi isn't supported by this patch yet
> Also if xen uses any bios interrupts it will probably triple fault. On IR=
C
> we discussed a possibility of loading seabios and it's probably feasible =
but
> will take more time
> uzer cheg wrote:
>>
>> Vladimir,
>>
>> First of all I'd like to say thank you for a quick feedback and
>> development.
>>
>> I =A0tried to apply your patches and test it on my Apple Xserve Intel 32
>> bit.
>> I've done following;
>>
>> # svn co svn://svn.sv.gnu.org/grub/trunk/grub2
>> # cd ./grub2
>> # patch -b -p1 < ./uppermem.diff
>> patching file conf/i386.rmk
>> patching file lib/i386/uppermem.c
>> =A0--- it's Ok
>> =A0--- Than
>> # =A0patch -b -p1 < ./efiboot.diff
>> patching file conf/common.rmk
>> Hunk #1 succeeded at 503 (offset -4 lines).
>> patching file conf/i386-coreboot.rmk
>> Hunk #1 succeeded at 99 with fuzz 2 (offset -3 lines).
>> Hunk #2 succeeded at 200 (offset -10 lines).
>> patching file conf/i386-efi.rmk
>> Hunk #1 FAILED at 80.
>> Hunk #2 FAILED at 103.
>> ...
>> etc.
>>
>>
>> I would like to ask you for what revision of grub2 this patches where
>> done?
>> Do I have to checkout any specific branch of grub2?
>>
>> Thank you in advance.
>>
>> 2009/3/23 phcoder <phcoder@gmail.com>:
>>>
>>> Hello. Here is an initial version of patch for booting multiboot kernel=
s
>>> on
>>> i386-efi. No Changelog yet because it's not for inclusion yet.
>>> --
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


