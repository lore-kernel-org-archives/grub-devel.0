Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M1DTJ-0003NG-Pq
	for mharc-grub-devel@gnu.org; Tue, 05 May 2009 01:45:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M1DTH-0003My-Cq
	for grub-devel@gnu.org; Tue, 05 May 2009 01:45:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1DTC-0003MR-9z
	for grub-devel@gnu.org; Tue, 05 May 2009 01:45:38 -0400
Received: from [199.232.76.173] (port=36501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1DTC-0003MO-2u
	for grub-devel@gnu.org; Tue, 05 May 2009 01:45:34 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:64608)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M1DTB-0008HY-FS
	for grub-devel@gnu.org; Tue, 05 May 2009 01:45:33 -0400
Received: by ti-out-0910.google.com with SMTP id b6so467784tic.10
	for <grub-devel@gnu.org>; Mon, 04 May 2009 22:45:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=+SQBe+Ppb1Qv8C9VQzN6ppaeD4FoYQn+yMhfN0PYZsY=;
	b=CMozJDisQhle2B7syLVXCs1nKQGF+of7ZcGEHeJ+G8jPP6KCQi6AIJetsIOs3IQhKX
	FOvEahBXwna8TBDjGXHZnt8aS7YzM9i9P6btKVEz4W6VMObWYMURPU6+AL2qHA6WQop1
	OwZlB8I5mvZEJT0kJ1YG5XsucZrANhgzT3sW4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=leCyj+s/NYUsbvm5MWzb31Ys5OFwd3M2yXsNKU10iY/3a+9IM5StPbp5ChNFuaOloB
	Vq7kX9ux57UU0CIEHE+b3Lxb1/sJt128F1CpEuLjhLWcuBCf3hVwV2EANDTZRxbFrZot
	TD2v4M3dcdkv3sP/Boj6wTNArY0UQG8h9hHus=
MIME-Version: 1.0
Received: by 10.110.57.5 with SMTP id f5mr313602tia.10.1241502331563; Mon, 04 
	May 2009 22:45:31 -0700 (PDT)
In-Reply-To: <20090504203911.GC6649@thorin>
References: <20090504192725.GA19518@thorin>
	<ca0f59980905041257g19b56822i594a87fddd94e1ad@mail.gmail.com>
	<20090504203911.GC6649@thorin>
Date: Tue, 5 May 2009 13:45:31 +0800
Message-ID: <ca0f59980905042245m608161e8q809bec47a4ad4703@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-dumpbios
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
X-List-Received-Date: Tue, 05 May 2009 05:45:40 -0000

On Tue, May 5, 2009 at 4:39 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, May 05, 2009 at 03:57:17AM +0800, Bean wrote:
>> Hi,
>>
>> Perhaps we could incorporate them in grub-update/grub-install, I guess
>> there should be no harm adding two files in /boot/grub.
>
> Please don't. =A0This is really corner case; =A0I at least wouldn't want =
GRUB
> to install non-free blobs in /boot/grub automagically.
>
> (Those blobs were already in the hardware, so GRUB is not responsible for
> them, but still...)
>
> Is this use case documented somewhere (e.g. in the wiki)? =A0Then users w=
ho
> need it can learn about the procedure from the same place. =A0Also ...
>

Hi,

I've documented the usage of grub-dumpbios in wiki page:

http://grub.enbug.org/TestingOnMacbook

The commands can be placed there as well. I personally doesn't mind,
but perhaps it would be easier for casual user to use a command
instead of typing the dd's directly.

> On Mon, May 04, 2009 at 10:28:52PM +0200, Stefan Reinauer wrote:
>> As a side note: On many machines dumping the VGA option rom like that
>> does not produce good option rom images. Many option roms are
>> self-modifying and the above method only dumps the modified variants of
>> the ROMs that are normally not good for "POSTing" a graphics card
>> anymore. They're still good for other purposes though I guess.
>
> ... as Stefan points out (thanks Stefan) this may not be so
> straightforwarded. =A0I don't think this kind of tweaking is suitable
> for a setup that "Joe user" will get by default.
>
> Btw, if the video rom can be obtained directly from memory, why doesn't
> GRUB read it in runtime instead?

Actually, the modified rom is what we need, as it contains information
such as DDC table which is detected on POST, the original rom is not
very useful in this respect.

A better approach would be to fetch the rom from pci, then emulate the
POST process in grub2. But this need to port code from x86emu.

>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


