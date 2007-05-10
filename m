Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HmBty-0004ak-7e
	for mharc-grub-devel@gnu.org; Thu, 10 May 2007 12:54:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HmBtw-0004Ww-3L
	for grub-devel@gnu.org; Thu, 10 May 2007 12:54:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HmBtv-0004WF-Jg
	for grub-devel@gnu.org; Thu, 10 May 2007 12:53:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HmBtv-0004WC-Eb
	for grub-devel@gnu.org; Thu, 10 May 2007 12:53:59 -0400
Received: from wr-out-0506.google.com ([64.233.184.239])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HmBma-0002WK-96
	for grub-devel@gnu.org; Thu, 10 May 2007 12:46:24 -0400
Received: by wr-out-0506.google.com with SMTP id i23so674660wra
	for <grub-devel@gnu.org>; Thu, 10 May 2007 09:46:22 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=b1Qa/iV7Bm8OfGbVV4cVALG+3o5BPUvitA0F1kTGKXFsrFK+mWMVCy8Ppz7W6rcPX1Xz8fdm4TVp1OGyPndKGMgI3B6pdG3/mQB4pWD6EmWSheSgpONhOj8IFQa4PPbM8EbgbZu54cyvr78sCjq89p9rGYEzcPUaK6ORG8wgmmA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=i1XrFBUh8sGpRi4jRNU8ZfP0v3OP+hXs+MTZKo0GFViqrduGzvojITjdoQoLv2GpieiL26vpfXpxlG1QDXWv2jAkZuzivIg54LiBQPnpo1Qyg9UOarjMYJQ+DPSf8XhqFJPsUk/b4yDrZgqTj8UZpMEVV5LE0f9RYizA4vtKAOA=
Received: by 10.78.48.16 with SMTP id v16mr514416huv.1178815580382;
	Thu, 10 May 2007 09:46:20 -0700 (PDT)
Received: by 10.78.197.13 with HTTP; Thu, 10 May 2007 09:46:20 -0700 (PDT)
Message-ID: <8c0c43de0705100946p47dcfb87je802d650128b65d0@mail.gmail.com>
Date: Thu, 10 May 2007 12:46:20 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8f1791d20705070843j5eb49413odf432aabfbb5b9f7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <8f1791d20705070843j5eb49413odf432aabfbb5b9f7@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Feature Request: in x86,
	the ability to boot an arbitrary bootable CD from a grub boot menu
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
X-List-Received-Date: Thu, 10 May 2007 16:54:00 -0000

Actually, this is my project for the Google Summer of Code. I will be
working on GRUB2 to add CD-ROM booting functionality.

I will post more details during the course of the summer. Watch this
list for any updates.

On 07/05/07, Dustin Harriman <dustinharriman@gmail.com> wrote:
> Hello,
>
> In the x86 world there is another boot loader somewhat similar to grub
> called "Smart Boot Manager":
> http://btmgr.sourceforge.net/about.html
> Summary: "Smart Boot Manager (SBM) is an OS independent and
> full-featured boot manager with an easy-to-use user interface.  SBM
> now supports booting from CD-ROM."
>
> SBM seems to have a killer feature that grub does not: the ability to
> give a menu option to the end user at boot time to boot some bootable
> CD.  In other words, when you have SBM installed in your MBR, you can
> choose to boot a bootable CD, say to install Ubuntu, for example.  Can
> grub do this?
>
> I'm guessing not, as there is a tutorial on how to make a grub boot
> menu entry to boot SBM to effectively allow this ability (having SBM
> stored not in the MBR,
> but from the root filesystem of, say, Ubuntu, much like memtest86 is done=
.)
> Here is info on how to do that:
> "GRUB/Chainloaded CD-ROM"
> http://gentoo-wiki.com/TIP_Chainloading_a_bootable_CD-ROM_from_GRUB
>
> I think it's really important for grub to have this ability to give an
> option to boot an arbitrary bootable CD, like SMB has.  Why?  Because
> end users, especially newbies/novice users should not have to access
> BIOS whatsoever to be able to boot from a CD.  The main "use case" of
> this killer feature, IMHO, would be to help make dead-easy installing
> an alternative Operating System such as Ubuntu, or some other linux or
> BSD variant.
>
> Let me elaborate on the importance of this very important "use case"
> (IMHO) of this requested feature:
>
> Virtually all PCs now come from the factory having default BIOS
> settings to NOT boot from CD before hard drive (which is
> super-annoying).  So if a user boots their machine with an Ubuntu CD
> in the drive, the CD will not boot (until they go into their BIOS to
> change the boot order).
>
> Consider the implications of these unfortunate-for-Ubuntu (et al) circums=
tances:
>  -The special key (eg. F1, delete, etc.) one needs to press to enter
> the BIOS is usually only shown when you tap Escape right at boot time.
>  And you're not invited to press Escape.  You just magically need to
> know to press it.  Therefore the BIOS is effectively completely hidden
> from most users.  This makes it really tough for novice users to learn
> about the existence of the BIOS, much less get inside it.
>  -Most users have no idea what a BIOS is or how to access it.  And
> they DO NOT want to learn.  It is too nebulous, technical, risky, and
> uninteresting.
>  -Of those who vaguely do know what a BIOS is, most are intimidated by
> the BIOS and don't want to go in there whatsoever.
>  -And even if users are brave enough to go into the BIOS, it's
> impossible to give specific, procedural instructions in the Ubuntu (et
> al) documentation as to how to modify the boot order, since all BIOS's
> have different menus and controls.  All you can do is vaguely suggest
> "search for a menu called something like Boot Order", and hope for the
> best (ie. that the user doesn't give up on Ubuntu (et al))
>
> So the BIOS presents a considerable technical roadblock to installing
> Ubuntu (et al) for your average novice user (who is probably
> installing an Operating System of any kind for the first time).  In
> fact, the BIOS is probably the single most technically complex part of
> the average Ubuntu (et al) install (by far), since the BIOS is such an
> ugly, text-based, poorly-documented hell hole.  Therefore it must be
> "smoothed over" at all costs!  No novice user should have to go in
> there.
>
> If and when grub gains this ability to boot an arbitrary boot CD (and
> I'm just talking about x86 here, naturally), then perhaps as a next
> step, someone could make a dead-simple Windows installer that puts
> grub into the MBR, having two menu options: one to boot to Windows,
> and one to boot from CD.  This menu option to boot from CD would make
> it dead-easy for an end user to boot up an install CD for Ubuntu (et
> al), allowing them to bypass the need to configure their BIOS.
>
> Cheers,
> Dustin Harriman
>
> My Blog: http://ca.blog.360.yahoo.com/dustinharriman
> RSS Feed: http://ca.blog.360.yahoo.com/rss-RkGSoVA1brWtXrVH9Gr5CzgVujwwGg=
--?cq=3D1
>
> "Freedom is not the capacity to do whatever we please; freedom is the
> capacity to make intelligent choices"  -Francis Moore Lapp=E9
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Alex Roman <alex.roman@gmail.com>


