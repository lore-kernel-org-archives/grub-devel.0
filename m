Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkzVD-0007dy-NA
	for mharc-grub-devel@gnu.org; Fri, 07 Jun 2013 12:26:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50903)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UkzVA-0007cf-VH
	for grub-devel@gnu.org; Fri, 07 Jun 2013 12:26:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UkzV6-0004EQ-Jb
	for grub-devel@gnu.org; Fri, 07 Jun 2013 12:26:56 -0400
Received: from mail-la0-x234.google.com ([2a00:1450:4010:c03::234]:40289)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UkzV6-0004Dy-A6
	for grub-devel@gnu.org; Fri, 07 Jun 2013 12:26:52 -0400
Received: by mail-la0-f52.google.com with SMTP id fo12so1977817lab.25
	for <grub-devel@gnu.org>; Fri, 07 Jun 2013 09:26:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	bh=qUXR9ogFtHb3X8xPA0tr4TQ6e6T+1i7PRN+fh3adq6A=;
	b=P7NElHNSiZTrVJQo/jMV/PU5vkEaG5CURRZFC7mxLgu9KjQL5rN8bREUwXushkLhW1
	anz4Uu+g1l5LdvOknsIbwWkvDM8cm2kbFq0ZilfidgRAq1r3V2+tJ5MP12NgXrZa4vhr
	XWZPj7c2YOoo2NVwyr+iRhJKQf9ohU7CxpC194c5Cw63t5pJKyhZvj5XkSTxS1UauI2g
	WLGxaTTtqs+rZHdiKkutbQHkPmrrU5eMhARu9UXobaUiqwHrIc0EeFdfY63Tl3kWLEGN
	QhfY731M2FQrz6sxHEw+SOClTNB225r6IzYnwxB0qKnx6ecHB34T5tS7bNRMLOiPJWLu
	ninA==
X-Received: by 10.112.168.226 with SMTP id zz2mr1525920lbb.56.1370622411373;
	Fri, 07 Jun 2013 09:26:51 -0700 (PDT)
Received: from opensuse.site (ppp79-139-160-84.pppoe.spdop.ru. [79.139.160.84])
	by mx.google.com with ESMTPSA id h5sm2892266laf.1.2013.06.07.09.26.50
	for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 07 Jun 2013 09:26:50 -0700 (PDT)
Date: Fri, 7 Jun 2013 20:26:50 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: horizontal boot menu
Message-ID: <20130607202650.5875c5ce@opensuse.site>
In-Reply-To: <CADqfLFrrcrXfy77PmoV3xD0mb2f9=dJfaiuWq+3GRFD=pbCakQ@mail.gmail.com>
References: <CADqfLFooogwvBOHUTv=p+Fcsw0WzjwoNX9eW9is_TeDwDbobQA@mail.gmail.com>
	<20130531144935.GP11182@csclub.uwaterloo.ca>
	<CADqfLFpDDPcfGeNtf=ThCksiM5iFf=1CYAd4wMj3+313g+Za6w@mail.gmail.com>
	<BLU173-W4506A98A41140E5BAB26E1FD930@phx.gbl>
	<CADqfLFrrcrXfy77PmoV3xD0mb2f9=dJfaiuWq+3GRFD=pbCakQ@mail.gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::234
Cc: pskirann@gmail.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 07 Jun 2013 16:26:58 -0000

В Fri, 7 Jun 2013 12:36:08 +0530
kiran ps <pskirann@gmail.com> пишет:

> how to apply these paches
> 

Using command "patch". Although they are old enough and may not cleanly
apply anymore, in which case you will need to fix any conflict manually.

> 
> 
> On 2 June 2013 02:52, Gerard Butler <legendary_bibo@hotmail.com> wrote:
> 
> > Here's the link
> > http://lists.gnu.org/archive/html/grub-devel/2011-04/msg00083.html
> >
> > ------------------------------
> > Date: Fri, 31 May 2013 23:12:59 +0530
> > Subject: Re: horizontal boot menu
> > From: pskirann@gmail.com
> > To: grub-devel@gnu.org
> >
> > can someone post the patches
> >
> >
> >
> > On 31 May 2013 20:19, Lennart Sorensen <lsorense@csclub.uwaterloo.ca>wrote:
> >
> > On Fri, May 31, 2013 at 12:32:56PM +0530, kiran ps wrote:
> > > is there any way to make horizontal boot menu
> >
> > I remember someone working on it in the past with some patches suggested,
> > but I don't think they were ever sufficiently done to get accepted.
> >
> > --
> > Len Sorensen
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > _______________________________________________ Grub-devel mailing list
> > Grub-devel@gnu.org https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >


