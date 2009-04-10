Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ls7lt-0005Ny-1E
	for mharc-grub-devel@gnu.org; Thu, 09 Apr 2009 23:51:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ls7lr-0005Nm-ET
	for grub-devel@gnu.org; Thu, 09 Apr 2009 23:51:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ls7lm-0005NZ-2t
	for grub-devel@gnu.org; Thu, 09 Apr 2009 23:51:14 -0400
Received: from [199.232.76.173] (port=45450 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ls7ll-0005NW-Th
	for grub-devel@gnu.org; Thu, 09 Apr 2009 23:51:09 -0400
Received: from web42106.mail.mud.yahoo.com ([209.191.86.239]:24057)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <mr_hyro@yahoo.com>) id 1Ls7ll-0004fX-FE
	for grub-devel@gnu.org; Thu, 09 Apr 2009 23:51:09 -0400
Received: (qmail 97309 invoked by uid 60001); 10 Apr 2009 03:51:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1239335468; bh=f1DPbX5nSdrl30cKls6ep/e4Mjy8To9N9aeYmkePbC4=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=mIrWDXkmaX/TAVyUzisWwxPIc4dXpLTvsx8BlDy5LWxm7k0MFGuF9rkiSD94z6wYFHnLkRGYF+ol8+8Atewgct3m7EXVuw6tkS1giLIb8KnT29QC/VnYfRNL9YCeSAsVURKl6vvreWCCtFTwZa+1z+HfaSChkvgYdmUfzOU8r0M=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=w5+/0tECdPo+RonVR5pVBcNSAYOrkbhYOWyx1nMybaPeCHnbI6KT9zwzxH9kkV7auuU93JKqav0/V4dBrJvLcggq9UA2BLKN2vUtBQDb7Q1m/FfCBVDm4rwqROgKlLlohwmvEJgh/Mvl1BvO7NnENAcUjLv0+zkaeF9TNYfsNbk=;
Message-ID: <573774.95509.qm@web42106.mail.mud.yahoo.com>
X-YMail-OSG: PZa3CvEVM1n7SB9xYBwvbE1h8x8YTr_DMgiI5pVQ2P2hoM0.HAXLAz2BxrK4W6_fRV9Qi188LI7lewkdJI_UHAsFwpB2jLGUlWdOVeGNWP5kUmOi_9JscLtD0p8K1HYqnqmzZYsiNLT7Z5AScS1R4MnUpnb7arRZ.sRhHNj_Fw1Q1n61YaDk_J6pTOHJDb.sot8g488vZcnzYI0E6.pLFZRt5a3HFj5iu2bpWpNwvDkrTAbS7.j88U.9deo5BDDQAH5dcRPMj5wZhtyyTE2CZJSEiPkK0XRtQjF8MOAsB8G7BcRT6lQYRUw9S7JGLGYIllBJNM53Qp5rlVbKQnM-
Received: from [98.109.157.67] by web42106.mail.mud.yahoo.com via HTTP;
	Thu, 09 Apr 2009 20:51:08 PDT
X-Mailer: YahooMailClassic/5.2.15 YahooMailWebService/0.7.289.1
Date: Thu, 9 Apr 2009 20:51:08 -0700 (PDT)
From: Andrey Shuvikov <mr_hyro@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: stat for FreeBSD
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
X-List-Received-Date: Fri, 10 Apr 2009 03:51:15 -0000


--- On Thu, 4/9/09, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> From: Yoshinori K. Okuji <okuji@enbug.org>
> Subject: Re: stat for FreeBSD
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Date: Thursday, April 9, 2009, 7:31 PM
> On Wednesday 08 April 2009 23:32:18
> Andrey Shuvikov wrote:
> > --- On Mon, 4/6/09, Yoshinori K. Okuji <okuji@enbug.org>
> wrote:
> > > From: Yoshinori K. Okuji <okuji@enbug.org>
> > > Subject: Re: stat for FreeBSD
> > > To: "The development of GRUB 2" <grub-devel@gnu.org>
> > > Date: Monday, April 6, 2009, 8:35 PM
> > > On Tuesday 07 April 2009 00:48:37
> > >
> > > Andrey Shuvikov wrote:
> > > > Here is the patch against the latest
> revision to make
> > >
> > > grub-probe working on
> > >
> > > > FreeBSD. It includes this ioctl call,
> FreeBSD device
> > >
> > > names parsing, and
> > >
> > > > accounts for the fact that disk drives are
> character
> > >
> > > devices under FreeBSD.
> > >
> > > Do you have an account on Savannah? I can have
> you to check
> > > it in yourself. ;)
> > >
> > > Regards,
> > > Okuji
> >
> > No I don't have an account. I was just trying to
> compile Grub2 under
> > FreeBSD. :-)
> 
> Ok, but if you are willing to maintain the FreeBSD port, I
> think it would be 
> convenient for you to have an account, otherwise you will
> have to wait for 
> someone else to pick up your patch and check it in instead
> of you all the 
> time. It's up to you.
> 

I'm an expert in neither FreeBSD nor Grub, I just wanted to dual-boot FreeBSD to play with it. :-) And frankly I don't know how much time I can devote to it. But I can try. I'm on vacation for the next two weeks anyway and if nobody picks up the patch until then I can check it in myself. What's involved in creating an account?

Thanks,
Andrey


      


