Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJE4a-0003wA-8W
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 15:25:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJE4Y-0003vx-4V
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:25:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJE4V-0003vl-P9
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:25:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJE4V-0003vi-HU
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:25:43 -0500
Received: from wa-out-1112.google.com ([209.85.146.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJE4V-0003DR-DL
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:25:43 -0500
Received: by wa-out-1112.google.com with SMTP id k34so3312008wah.10
	for <grub-devel@gnu.org>; Sun, 27 Jan 2008 12:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=T6J5ODqa99UzX1t9Hl1DOqswua1ND+W7rRpPefCQtlw=;
	b=usyenHHHMXDB0d3Pzcvo+IDiqiDcEwkaqiEZ51KRYwpFOk9Xy7eJvfZ0T5MGGQp4VN7JBbLb7Pr+JB9F9htmCzGvM/OF3Z2GBQOkizdiq9HwyCvtzQB0vRdW8Rx9+2wWLZ4lMPN8zSnsjOoxJ9BkmSe6HvUhNoVf6q5BT+E25SI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tZOkNcTMid3ACJjoaixsHDOK16hiSJlCCOUXEyOkOkPWw3luUEKlglPfJ80Q5ZpoiWJDNcLse2qypnubCz6aXmxZwrzWGOGqMZvCxChHCiCyn/zjjcBWQbi7R4VoZmYTUTy/KPGgrAlTWoE50HRUvUA+mgisiglzYFokx4etOJY=
Received: by 10.110.17.6 with SMTP id 6mr1730127tiq.0.1201465540929;
	Sun, 27 Jan 2008 12:25:40 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sun, 27 Jan 2008 12:25:40 -0800 (PST)
Message-ID: <ca0f59980801271225u306a6fadt5e5ed0effd4ea529@mail.gmail.com>
Date: Mon, 28 Jan 2008 04:25:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1201464791.964.23.camel@k9>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fmtfdf$ano$1@ger.gmane.org> <fna6pi$jlr$1@ger.gmane.org>
	<20080124143306.GB8248@thorin> <20080124145317.GA9385@thorin>
	<1201193272.334.2.camel@k9.localnet> <20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
	<1201382697.541.11.camel@k9.localnet>
	<ca0f59980801261735h28939fe7s38b1d126fa4e60f6@mail.gmail.com>
	<1201464791.964.23.camel@k9>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken in
	grub2)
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
X-List-Received-Date: Sun, 27 Jan 2008 20:25:46 -0000

On Jan 28, 2008 4:13 AM, walt <wa1ter@myrealbox.com> wrote:
>
> On Sun, 2008-01-27 at 09:35 +0800, Bean wrote:
> > On Jan 27, 2008 5:24 AM, walt <wa1ter@myrealbox.com> wrote:
> > >
> > > Apparently "something bad" happens to the kernel in the process of
> > > reading or loading it from the UFS fs.  I can read small text files
> > > from a UFS fs, however, so I'm thinking maybe this has something to
> > > do with the size of the netbsd kernel?
>
> > please make a small ufs image containing the netbsd kernel, i don't a
> > a bsd system at hand.
>
> I can use dd to copy a UFS fs to a file.  Is that what you mean?  Are
> you planning to use the loopback feature in grub2 to use the image?
> (I want to test the image before I send it to you.)

yes, thanks.

btw, if you have time, please try the a.out loader, it should be able
to boot /boot/loader of freebsd, i don't know if openbsd and netbsd
use the same booting method.

-- 
Bean


