Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JK5Q8-0001Rc-7s
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 00:23:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JK5Q6-0001RX-HX
	for grub-devel@gnu.org; Wed, 30 Jan 2008 00:23:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JK5Q4-0001RI-P2
	for grub-devel@gnu.org; Wed, 30 Jan 2008 00:23:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JK5Q4-0001R9-JM
	for grub-devel@gnu.org; Wed, 30 Jan 2008 00:23:32 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1JK5Q4-0005Ry-BV
	for grub-devel@gnu.org; Wed, 30 Jan 2008 00:23:32 -0500
Received: by py-out-1112.google.com with SMTP id u52so123252pyb.1
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 21:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=OPGbQgCodADZZqjWSODtnM5HgNT8qefpjFDc5HPJq8o=;
	b=IbFUnpNJpCuIsIsdQoBUm8knR7ZLF/Ay0NrlEUOyNIaJ7MZGX2CUt/Ih5dL89uUOABUX3cPqnN0LLoUx/rOqiIe4NE9Tee/qsMMhN20hRJkVX4ITl2Z/KdWgYyAhIaEHIL0dUwjglEfPJeJGUH7qt8hUnujrdrfet2duVUiy6fM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Mt0aFnc0ItFCjoRdEw7AKrzgNj05avQa7Ygg0fAYUk3XjYI2e/sFtPzU1jYcdpZwXJZI6RaDEezB8JUxe212lpEUWWyH350HX+VQxMsBHqbQrRHEcSh+wb6crH0nVJPVwUdJP6kzhAbUCw6j9QIppNItDSB5ajYIuTyLPKRXL4w=
Received: by 10.142.215.5 with SMTP id n5mr115625wfg.161.1201670610867;
	Tue, 29 Jan 2008 21:23:30 -0800 (PST)
Received: by 10.142.212.4 with HTTP; Tue, 29 Jan 2008 21:23:30 -0800 (PST)
Message-ID: <511f47f50801292123v1e745901ib4eaa42b618a0e85@mail.gmail.com>
Date: Wed, 30 Jan 2008 10:53:30 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re:No entries seen in grub 2 menu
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
X-List-Received-Date: Wed, 30 Jan 2008 05:23:34 -0000

>
> Message: 2
> Date: Wed, 30 Jan 2008 02:09:57 +0800
> From: Bean <bean123ch@gmail.com>
> Subject: Re: No entries seen in grub 2 menu
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Message-ID:
>         <ca0f59980801291009t78ee5dacmd1bf325cabd06d1e@mail.gmail.com>
> Content-Type: text/plain; charset=ISO-8859-1
>
> On Jan 30, 2008 2:05 AM, shirish <shirishag75@gmail.com> wrote:
> > Hi all,
> >    First of all Robert, thanx for answering.  I know grub2 uses
> > grub2.cfg & not menu.lst but was thinking if there is some way
> > whatever is in grub.cfg can be passed to menu.lst so in some way I can
> > see the menu without changing the entries manually, but now it seems
> > there is no way to do it unless I just am on grub 0.97
> >    Now there is another thing which has been the same for the last 6
> > months. There is no menu entries in grub2. I get the rectangular box &
> > that's it. Just for reference here are the same 2 links :-
> >
> > http://pastebin.ca/877007 menu.lst (which is of grub 0.97 or grub legacy)
> >
> > http://pastebin.ca/877010 grub.cfg ( the newer grub uses this)
> >
> > Now from what little I understand when I click on the first option it
> > chainloads to grub2 & tries to read grub.cfg . Now something or the
> > other doesn't get it right for I'm not able to see any of the entries.
> > I don't know whether it has anything to do with unifont.pff or
> > something else?
> >
> > I know unifont has been having some problems. I reported one such
> > thing about 6-7 months which hasn't moved anywhere till now.
> > https://bugs.launchpad.net/ubuntu/+source/unifont/+bug/122565 .
> > Subsequently I see this mail
> > http://www.mail-archive.com/debian-qa-packages@lists.debian.org/msg19430.html
> > & it isn't encouraging. If unifont has some issues how can we use
> > other fonts? What is the *.pff extension?  This again may be a repost
> > hence apologies if they are.
> > --
> >           Regards,
> >           Shirish Agarwal
> >   This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/
> >
> > 065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17
>
> are you using the cvs version ? this bug should be fixed by now.
>
> --
> Bean

Hi Bean,
          Thanx for answering. No, I'm using the release which was
done about 2 months ago but this is a relief to know. Would be looking
forward when a release happens to check out the same. :)
-- 
          Regards,
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


