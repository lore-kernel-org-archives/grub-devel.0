Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKz75-0000zp-4b
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 11:51:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKz72-0000xg-KQ
	for grub-devel@gnu.org; Fri, 01 Feb 2008 11:51:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKz70-0000v5-4Z
	for grub-devel@gnu.org; Fri, 01 Feb 2008 11:51:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKz6z-0000uP-Ga
	for grub-devel@gnu.org; Fri, 01 Feb 2008 11:51:33 -0500
Received: from wr-out-0506.google.com ([64.233.184.224])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tsahmarco@gmail.com>) id 1JKz6z-0004MQ-3U
	for grub-devel@gnu.org; Fri, 01 Feb 2008 11:51:33 -0500
Received: by wr-out-0506.google.com with SMTP id 58so1118698wri.10
	for <grub-devel@gnu.org>; Fri, 01 Feb 2008 08:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=1DGMcTTTQyMynZVja4d3Izj+dqqlJM2pvc4NXIwKnHU=;
	b=fTBYCO9jfvZGEBBJ6qmxXfRkQvMa5Qi/6PkU0hkdk8rYRsTWkENR0dRNiKiBALVqqzY0LHAxykA6Aj3Y4KveAxCmlmyvh7YaMe1r74qXnCdQ4L6Hf6PebdJjaN0tYXrAEajgJPLZeHl//eLZHdpies3kiwPNilAsj4en8E4kjhs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jRDY0HzBuP2nhHBjWqMRoFo2wJrWURWfZLhqsT2mCbqfSYVE14cp6D7RA8DSrpfLC4rzrAK4ZHa2jqgetNw5+434gfmRSxCenBK57W2tjwmwbGrj5UOazQFYFq3p0rFzxa5lww9gacHQ2h6u3UTHj1RPf57t45bwGfKIXELQeDI=
Received: by 10.114.210.2 with SMTP id i2mr4245852wag.36.1201884684135;
	Fri, 01 Feb 2008 08:51:24 -0800 (PST)
Received: by 10.114.200.11 with HTTP; Fri, 1 Feb 2008 08:51:24 -0800 (PST)
Message-ID: <23dcc150802010851q698da0e2x8bac6c9040a1118b@mail.gmail.com>
Date: Fri, 1 Feb 2008 18:51:24 +0200
From: "tsah marco" <tsahmarco@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080130220347.GC6731@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <23dcc150801260648i32e06160k4c1d46af85ab3bd5@mail.gmail.com>
	<23dcc150801260658u1b81dd13w9ff3eb2b8ca55ea3@mail.gmail.com>
	<20080126170546.GB3482@thorin>
	<23dcc150801301310h3c720cb3g8aee7831cd0dd1ab@mail.gmail.com>
	<20080130220347.GC6731@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: install grub problem with scsi usb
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
X-List-Received-Date: Fri, 01 Feb 2008 16:51:37 -0000

do you link to this site,
what is CVS ?

tsah

On Jan 31, 2008 12:03 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Jan 30, 2008 at 11:10:41PM +0200, tsah marco wrote:
> > i download the grub1.95.tar.gz
> > and tar it .
> > ./configure
> > make install
> >
> > is  it the right way to install grub ?
>
> CVS is preferred.  1.95 is very old now.
>
> --
>
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call=85 if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Tsah
Marco
Cel - 972-54-5414357
Home - 972-774240642
Fax - 972-77-4240642


