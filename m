Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrsEf-0002p7-VK
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 07:48:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrsEe-0002p2-5f
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:48:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrsEd-0002on-Ex
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:48:11 -0400
Received: from [199.232.76.173] (port=60693 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrsEd-0002ok-79
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:48:11 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:41869)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MrsEc-0000ij-Jl
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:48:10 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1115714fge.12
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 04:48:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=S3Tb5WwphlJObfpryGWlcDHHN6a0xnm3eb51/DHs7hA=;
	b=x3zO5qqja5yJfPXFZtY1bZM2dICHrt3JZar7Xp5LZiG4kHHkCekyYhdbR1GxyGeWlR
	hJAWr1qm53J3lndClWqdngzRP8UvEWs/GEkMpXlieKnLuM6pKJqQ7TPSoz3ALEdSJfAS
	vZB1NmYkjtm6WcqhlypPG0CCMFIoBFeMfXmaI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=XNkaGQaCnCx2UUk5kJZ2wkpPu6YfX0466X1WRvfr/Tc9utQ4xXZ6nbgqcrtoglEmlv
	K5Ad8iNMd0Ga1F8pGlAGs3dkXi1DOS8nKbxtV7onh2kxquPeHSJbM/8mPvVJthkYI7FJ
	GRtUO9a2Pyg3elR4adH/RBI0y3JOfoKdVTPG8=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.251.40 with SMTP id y40mr2439552fgh.57.1254052089455; Sun, 
	27 Sep 2009 04:48:09 -0700 (PDT)
In-Reply-To: <4ABF4F23.1010506@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<1253641375.2840.32.camel@fz.local>
	<4AB90F3F.7020904@zbh.uni-hamburg.de>
	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>
	<4AB92F99.3020302@zbh.uni-hamburg.de>
	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
	<4ABBBC1B.7020102@zbh.uni-hamburg.de>
	<4ABE0A5A.7020709@zbh.uni-hamburg.de>
	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
	<4ABF4F23.1010506@zbh.uni-hamburg.de>
Date: Sun, 27 Sep 2009 13:48:09 +0200
X-Google-Sender-Auth: cb25944b7142b9af
Message-ID: <a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 27 Sep 2009 11:48:12 -0000

2009/9/27 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
>>> - The menu is rather small, is it possible to expand the display to
>>> 1280x800?
>>>
>>> - Since I own a Macbook, I want my boot manager nice and shiny. How do I
>>> set the looks? E.g. Background image? Couldn't find helpful info in the
>>> manual-draft.
>>
>> If you use my repo, you can enable graphic mode for EFI, it even
>> allows you to set a background image. Add these lines in grub.cfg:
>
>> set gfxmode="0x0"
>> loadfont /unifont.pf2
>> terminal_output.gfxterm
>> background_image /splash.png
>
> So, my grub.cfg now contains:
>
> set gfxmode="0x0"
> search --set --file /boot/unifont.pf2
> loadfont /boot/unifont.pf2
> terminal_output.gfxterm
> search --set --file /boot/splash.jpg
> background_image /boot/splash.jpg
>
> But this does not work. I also tried loading gfxterm in the
> grub2-console. Even with insmod video, insmod efi_fb before.
> If I cast terminal_output.gfxterm to the console, grub2 seems to hang.
>

Guess it might be broken.

Who has actually tested efi graphics, and on what hardware?

Does it clear/reset graphics before it hangs? If not we could perhaps
add some debug prints to find out what it is doing before the hang.

I could perhaps try the efi graphics driver on some iMacs later
this/next week (depending on the location where you are reading this).

Thanks

Michal


