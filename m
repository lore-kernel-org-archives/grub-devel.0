Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLeXY-0001xF-79
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 08:05:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLeXX-0001vk-Gh
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:05:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLeXV-0001sT-Si
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:05:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLeXV-0001sB-M4
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:05:41 -0500
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JLeXV-0003aC-1j
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:05:41 -0500
Received: by ti-out-0910.google.com with SMTP id a20so56562tia.10
	for <grub-devel@gnu.org>; Sun, 03 Feb 2008 05:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=gD1LNk3kIM5vaT2ZamUt1yVU0gqP2BexV2+6S4MaP8Y=;
	b=qX0V0NYfhZaT7VTMMad2cjwsHoWJ6TSfnWhGV+kSwBnDlGW/lcwPt7wvTEHqMtDDBvJTHGT3T54IVJb9pkpteV8Z0JCZ0qHan5rTm8tOZcZpq37s+Py+zjvPeg7yHQFX7hTfpd0GX+lL2GnRHeTEj58RIh+p6P7jnWpYwo9bXNw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tovdul4zJdMsKrXetlJiAdKgIb8RJIt0MsTsusCDxKnBMSZcyPwY9T2g7WgZhHSlew69tikJnQNPMroO0cGilVMT3qycugExdkcIcK1k8l6ZInDaXyareblKh3gT10ldwrscngnNXnRSOBxI0rGBByGPHZehZMRivYCM1HqqOfk=
Received: by 10.110.47.17 with SMTP id u17mr2782093tiu.6.1202043938633;
	Sun, 03 Feb 2008 05:05:38 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sun, 3 Feb 2008 05:05:38 -0800 (PST)
Message-ID: <ca0f59980802030505m636c4425x9c2e130788cf7d9@mail.gmail.com>
Date: Sun, 3 Feb 2008 21:05:38 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080203105506.GA19947@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080202204400.GA346@thorin> <87r6fvcbw2.fsf@xs4all.nl>
	<20080202210714.GA7593@thorin>
	<ca0f59980802021905ndce3e3j5ef8ac84a13a1a18@mail.gmail.com>
	<20080203105506.GA19947@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub.cfg parser still doesn't abort on error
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
X-List-Received-Date: Sun, 03 Feb 2008 13:05:43 -0000

On Feb 3, 2008 6:55 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Feb 03, 2008 at 11:05:26AM +0800, Bean wrote:
> > > > > Try the following grub.cfg:
> > > > >
> > > > >   cat (memdisk)/non-existant-file
> > > > >   echo this point should never be reached
> > > > >   read
> > > > >
> > > > > You'll see that the echo is reached, even if cat returned an error.
> > > > >
> > > > > This becomes much worse when found in situations like:
> > > > >
> > > > >   font (xxx)/some-file.pff
> > > > >   terminal gfxterm
> > > > >
> > > > > and the font wasn't loaded.
> > > >
> > > > Urgh!  Bean committed a patch that zero'ed the error.  Perhaps it was
> > > > wrong? ;-)
> > > >
> > > > Can you try reverting it? :-)
> > >
> > > Actually, it was wrong before that.
> >
> > i think you can use the if statement to test command result.
>
> You mean it is intentional?  I think it's a bad plan to assume user will check
> for error status of each command, specially in situations like font/gfxterm.

In fact, the most common error is the font command, as sometimes it
can't find the font file from disk. I think you can change the
grub.cfg to something like this:

if font (xxx)/some-file.pff ; then
  # graphic mode setting
else
  # text mode setting
fi

i think this behavior is consistent with sh, an error code returned
from command should not cause the script to abort.

-- 
Bean


