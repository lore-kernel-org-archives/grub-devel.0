Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HyXv2-0007PB-Jm
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2007 14:50:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HyXuz-0007LD-Ty
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:50:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HyXuy-0007Kw-8X
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:50:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HyXuy-0007Kt-51
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:50:08 -0400
Received: from wr-out-0506.google.com ([64.233.184.230])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HyXux-0008Fv-MS
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:50:07 -0400
Received: by wr-out-0506.google.com with SMTP id 55so238777wri
	for <grub-devel@gnu.org>; Wed, 13 Jun 2007 11:50:07 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Hi+foKcnp0TVhq34s+mxQdBVWogTrKWqDL1XtfK459p/q1g/i7nqhpowTVnYM7h3XWGneYhk2wd3lFh7pr1HzcoQhhOGDyu46qnw9LNYZsjlpLhUHgfD32avZKy3DJ2i8+PdAm9PfD+L/KxPeMYakOgou54opr0Yr4895tE0zr4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=B/pfVwnUcvmgukb/h/tgse16TVofBo6G9Br5X6th3IvEi5aSx/HjsfdFvm3DW32xLEnK2lP9nx+fQgyb5t0QjN6ZgvgA3c1De6vGBTMnLckll4CiEnqrwD+xdqLUeqi1bWc135jX+dCAZXb4GmhdfZhj0usvFdYv6TUD9ih03tc=
Received: by 10.78.147.6 with SMTP id u6mr347242hud.1181760606603;
	Wed, 13 Jun 2007 11:50:06 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Wed, 13 Jun 2007 11:50:06 -0700 (PDT)
Message-ID: <8c0c43de0706131150v491df8f0jc0086bf77eac12b5@mail.gmail.com>
Date: Wed, 13 Jun 2007 14:50:06 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <46700584.1090405@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
	<8c0c43de0706130639n3192ec1ev9a6d2201836f9067@mail.gmail.com>
	<46700584.1090405@nic.fi>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: QEMU and ElTorito and EDD 3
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
X-List-Received-Date: Wed, 13 Jun 2007 18:50:10 -0000

On 13/06/07, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
> Alex Roman wrote:
>
> El Torito part of the EDD3 spec might not be accessible if you have not
> booted with such media that needs that support. At least this seems to
> be case with VMWare which uses Phoenix BIOS. I once tested out those
> CD-ROM access API's, but problem is that those devices are not exposed
> by BIOS when booted from floppy or from HDD. Eg. when you enumerate all
> devices, CD-ROM drives are not listed at all thus cannot be accessed.

That may be a problem...

>
> But then again... I noticed that your device id was 0xe0 which I think I
> may have not tried out. I had much better success with directly using ATA=
 :)

I got that through random probing... I probed for all drives which
presented EDD 3 extensions, and 0xe0 was the only one.. It turned out
it was actually the CD-ROM :) Is there any standard device numbering
algorithm used by BIOSes?

>
> If you have floppy image, I can try it out in VMWare and tell results
> what happens.

Sure, I'll send it tonight, when I get home... Thanks!

--=20
Alex Roman <alex.roman@gmail.com>


