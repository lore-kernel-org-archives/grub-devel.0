Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuWXf-0008G9-SE
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2009 14:42:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuWXd-0008FE-21
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:42:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuWXX-0008D6-Lp
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:42:28 -0400
Received: from [199.232.76.173] (port=47723 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuWXX-0008Cs-D9
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:42:23 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:64583)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1LuWXW-0001HB-Az
	for grub-devel@gnu.org; Thu, 16 Apr 2009 14:42:22 -0400
Received: by fxm10 with SMTP id 10so601126fxm.42
	for <grub-devel@gnu.org>; Thu, 16 Apr 2009 11:42:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=uQqOwtQPw/9km3DHq9QwogXjktoDWLtkeF+ghuma5GE=;
	b=D/Ug6zybXmn+SBnCGciz8MfnF5mWLPksR+ebJp59X9bUIfuXAkrH5oYn9c0NmFqRBP
	ypQ+BGeuC9Adn+lHtpP7K+PUG74CeH4i3/ENOkgvr5Svizml424PpyL972wLeLyFWBK4
	iq1D+NxN9hbgpsH+7Zzjm4d/KNQRY2+CaNQeE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=E6Sj4S/aZV0RFD8S4EPsfwf1zYeg02BXFi7eWOJRUdwiH0uetkgBtmOC/lBDPc1S8X
	IXQqHlDwNqXGeIY3vNoe37NAvh3SI7FcRh7trRISj1aQUMa1lomjyAebGHVyenYqWP4V
	ShvgKVxLvJL9qbENw6RiNZndz7kklW4IqpJ8s=
MIME-Version: 1.0
Received: by 10.223.119.198 with SMTP id a6mr509072far.42.1239907338419; Thu, 
	16 Apr 2009 11:42:18 -0700 (PDT)
In-Reply-To: <49E777F7.5080805@gmail.com>
References: <20090415185854.25415b00@debian> <20090416211205.7b715cf8@debian>
	<49E75C75.40706@gmail.com>
	<200904161919.55035.michael@gorven.za.net>
	<49E777F7.5080805@gmail.com>
Date: Thu, 16 Apr 2009 21:42:18 +0300
Message-ID: <9e0cf0bf0904161142i50d43adcuce9987948c46c90a@mail.gmail.com>
From: Alon Bar-Lev <alon.barlev@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: truecrypt support in grub ?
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
X-List-Received-Date: Thu, 16 Apr 2009 18:42:30 -0000

Correct.

Stronger encryption is offered by loop-aes [1], and it also has a
simper on-disk format.

The main problem an encryption solution should address is where the
keys are stored.

A password only based encryption is considered weak.

Placing the keys on external media, such as USB Mass storage device is
better, protecting the key on the USB Mass storage device is even
better.

Placing keys on cryptographic hardware is almost the best solution...

The best solution is to have a cryptographic device with no
extractable keys on the SATA/IDE bus...

The main problem is that to support all these sequences and devices in
a boot loader is somewhat difficult.

I use decrypted boot partition with loop-aes and cryptographic hardware [2].

When the Linux kexec method will be actually usable, I may consider to
kexec a kernel within the encrypted partition. The problem is how to
guarantee a clean hand-over.

Alon

[1] http://loop-aes.sourceforge.net/
[2] http://wiki.tuxonice.net/EncryptedSwapAndRoot


On 4/16/09, phcoder <phcoder@gmail.com> wrote:
> Is there any info about the truecrypt booting process too? This is more
> important than being able to read truecrypted files because I don't think
> that anyone wants to boot linux from truecrypt when luks is faster, better
> integrated and provides similar set of features
>  I don't see it on the link you provided. Whirlpool is based on tweaked
> rijndael which is already a part of your patch. And LRW and xts are used
> (and recommended) for luks too.
>  Michael Gorven wrote:
>
> > On Thursday 16 April 2009 18:27:33 phcoder wrote:
> >
> > > Why don't you help us with that? Install truecrypt, dump mbr and mbr
> > > gap. Disassemble mbr and send an explanation of what it does in plain
> > > english here
> > >
> >
> > There seems to be a decent specification[1] of the TrueCrypt format on
> their website. It would probably need an additional hash (Whirlpool) and
> cipher modes (XTS and LRW).
> >
> > Michael
> >
> > [1] http://www.truecrypt.org/docs/technical-details
> >
> >
> >
> >
> ------------------------------------------------------------------------
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>  --
>
>  Regards
>  Vladimir 'phcoder' Serbinenko
>
>
>  _______________________________________________
>  Grub-devel mailing list
>  Grub-devel@gnu.org
>  http://lists.gnu.org/mailman/listinfo/grub-devel
>


