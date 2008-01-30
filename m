Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKKCs-0005FH-03
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 16:10:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKKCq-0005Bb-9B
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:10:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKKCl-00052g-Ei
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:10:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKKCl-00052Y-BU
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:10:47 -0500
Received: from wa-out-1112.google.com ([209.85.146.176])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tsahmarco@gmail.com>) id 1JKKCk-0005Su-SW
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:10:47 -0500
Received: by wa-out-1112.google.com with SMTP id k34so573213wah.10
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 13:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=NnXldYFuVsxnTsrOELO0ifKYpsZScwxAKT9X/MjbNvU=;
	b=V2SConlSADKs5MikH/fPL4tlUvNsVsusAVw6upfeMIjnniYFQP5L7DOqdPy9sQfixy1Obwu0En6SRMHnhCcR/+7Mq5xGGnz5gFBwsZCMB4y4DIfDdIbSFh34HlT28HjSMiyLdxiUCxysYDJFdehOY6CktqrO02G4Io1bGnoR3eI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=beCgcNix2tuMD0Q7TLqqxPux0Jg0Poll/zZF/s2ZQ+nE/CKsN5gwk/01ZyJYPb1QUTGJqPk1sxTUPiLf9Gpxm4Ryl7f6s+posmxxQ1dEqws86b0GS6olUBit6MOGnCqEAOkaGVdfXxOIn/yfDXbTEJ5hp8M1sVBIA78z/TqsTek=
Received: by 10.115.55.1 with SMTP id h1mr1422092wak.69.1201727441873;
	Wed, 30 Jan 2008 13:10:41 -0800 (PST)
Received: by 10.114.200.11 with HTTP; Wed, 30 Jan 2008 13:10:41 -0800 (PST)
Message-ID: <23dcc150801301310h3c720cb3g8aee7831cd0dd1ab@mail.gmail.com>
Date: Wed, 30 Jan 2008 23:10:41 +0200
From: "tsah marco" <tsahmarco@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080126170546.GB3482@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <23dcc150801260648i32e06160k4c1d46af85ab3bd5@mail.gmail.com>
	<23dcc150801260658u1b81dd13w9ff3eb2b8ca55ea3@mail.gmail.com>
	<20080126170546.GB3482@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 30 Jan 2008 21:10:52 -0000

i download the grub1.95.tar.gz
and tar it .
./configure
make install

is  it the right way to install grub ?
Can i download RPM/or any other packsge and from were ?

thanks
tsah

On 1/26/08, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Jan 26, 2008 at 04:58:41PM +0200, tsah marco wrote:
> >  Hi all,
> >
> >  help is needed  ?
> >
> >  I am trying to install grub on usb inorder to load linux from grub,
> >  when i am connecting the usb i see that sg2 is added to /dev,(with dme=
sg)
> >
> >  the usb is empty, so i will add /boot/grub/stage1 and stage2 and fat_s=
tage1_5,
> >  then i will enter grub shell and do
> >  -find /boot/grub/stage1
> >  (hd0,1)
> >
> >  only the Hard disk will be shown the sg2 will not appear,
> >  I don't understand why ?
> >  any one knows why? because i can't continue
>
> Hi,
>
> Please try with GRUB 2 and come back if you still have this problem.
>
> --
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


