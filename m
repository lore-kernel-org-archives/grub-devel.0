Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lpigj-0006K0-PM
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 08:40:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lpigf-0006Gn-Uq
	for grub-devel@gnu.org; Fri, 03 Apr 2009 08:39:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lpigd-0006Ei-Vt
	for grub-devel@gnu.org; Fri, 03 Apr 2009 08:39:57 -0400
Received: from [199.232.76.173] (port=52474 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lpigc-0006EJ-H9
	for grub-devel@gnu.org; Fri, 03 Apr 2009 08:39:55 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:3609)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1Lpigc-0006kI-0Q
	for grub-devel@gnu.org; Fri, 03 Apr 2009 08:39:54 -0400
Received: by fg-out-1718.google.com with SMTP id l27so1003148fgb.7
	for <grub-devel@gnu.org>; Fri, 03 Apr 2009 05:39:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=elWKsDaZ/QmvWmKWDZnvCFQory/YP9p2KUUkag6j81g=;
	b=eh+6sdqPyPByuLp/WSqCsTBlFOL0qETRSfDFZYhOkR8diQkOcEupNiGQ08mz+3q4hA
	Ovy3JpReRgAketTmEOUxvDlfqFu3G/pkpIzqbzSLLbLLpBTMKYIVx5eFL/Y/cW6w59sm
	dxVpok8EkX9Cb9VpIACu7C/r7pMqtWKJKmlVM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=wDlcHXuyoQdBfG+vzG0J2T41DmBzg2A8FQGWkIg6B3ffEbgIAtXq189AuRJJHv7OCU
	8QDcgeUasW2bFMvJnXW++tstTYNG0/xKG8SnXuPe01pJ2IceRX6cJpfVnFVZIrSa40U8
	BOM2+ItUsU5OJWL7mw0RHYs1UXpPD1MOhib2Q=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.65.9 with SMTP id n9mr945798fga.55.1238762393038; Fri, 03 
	Apr 2009 05:39:53 -0700 (PDT)
In-Reply-To: <49D5FEB5.2070902@earthlink.net>
References: <49D52767.4050603@earthlink.net> <1238710774.10732.16.camel@mj>
	<49D59588.30205@earthlink.net>
	<acc911d90904022217u3490cdb0g9d3143e08f697ba5@mail.gmail.com>
	<49D5FEB5.2070902@earthlink.net>
Date: Fri, 3 Apr 2009 14:39:52 +0200
X-Google-Sender-Auth: 2b5682d57753c62b
Message-ID: <acc911d90904030539r725e6185u5fd0fe30779cba85@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 svn2059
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
X-List-Received-Date: Fri, 03 Apr 2009 12:39:58 -0000

yes, it probably should. i know that when creating an efi image for an
efi based system with grub-mkimage you specify the modules, so it gets
specified there, on a bios system I'm not sure. I don't think a
symlink is the right solution.Did you run autogen.sh after updating?
What might also work is to re-check out grub to a seperate directory,
and try if that works.

On Fri, Apr 3, 2009 at 2:19 PM, BandiPat <magicpage91@earthlink.net> wrote:
> step21 wrote:
>>
>> Hey, just a wild guess, but I think boot.mod got dropped and the boot
>> command is now included in minicmd.mod
>> So maybe your build script needs to be adjusted for that, to copy that
>> one to the right place? Not familiar with grub2 booting on i386/bios
>> though anymore, so just a guess.
>
> ------------
> This could be a very good guess on your part! =A0Looking at the 2031 buil=
d, I
> see the boot.mod, but do not see that in the 2059 build. =A0So how should=
 this
> be handled in the build? =A0Add a symlink to minicmd.mod with a boot.mod =
or
> something else. =A0Shouldn't the new Grub2 know to look at minicmd.mod in=
stead
> of boot.mod?
>
> I'll try with the symlink to test your theory, but this seems like a bug =
to
> me, if that is the case?
>
> ...still testing
> Pat
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


