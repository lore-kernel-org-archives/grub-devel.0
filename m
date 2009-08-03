Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MY6gw-0001xy-8Y
	for mharc-grub-devel@gnu.org; Mon, 03 Aug 2009 19:11:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MY6gr-0001st-2m
	for grub-devel@gnu.org; Mon, 03 Aug 2009 19:11:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MY6gp-0001qW-R5
	for grub-devel@gnu.org; Mon, 03 Aug 2009 19:11:36 -0400
Received: from [199.232.76.173] (port=39750 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MY6gn-0001pm-Kq
	for grub-devel@gnu.org; Mon, 03 Aug 2009 19:11:34 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:40879)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MY6gn-000788-1x
	for grub-devel@gnu.org; Mon, 03 Aug 2009 19:11:33 -0400
Received: by fg-out-1718.google.com with SMTP id l26so1034251fgb.7
	for <grub-devel@gnu.org>; Mon, 03 Aug 2009 16:11:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=xCwTGpJE409bmHE/ufFZb1Tp09C3i61+h5fatLXBDnk=;
	b=NDuGnVuw4T7dlSP1Ce7uHkkTgPHPCAM6KlEQWBb+BQfuDPaSp27+RXwdczVbu4P5k+
	FgcKM/dbsZ16Zj1+bgQZKQaz8x2l229mMFOO+yx0aje2COdPSIUKQFAV8vKiuQKPl8eu
	s08xr+m9gpKH++z4adtu8oAvIzqbElYYRIm1Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ms9qtegji7KXzqoW6PMLRm/g9PTK33dPH2cFE+BDlzFpbh6l4gKXN6BYcvAIhThvsK
	JHK48l/xhEbxroYXbSxweDWopRKTqUVGlMoc9ipPVViRb5AAVVKI4xhEuK+6yEq/jYNx
	SxbCR1yY1wgW04teoloq1eE7BELsRZkkfubvo=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.82.4 with SMTP id f4mr2414494fgb.27.1249341091253; Mon, 03 
	Aug 2009 16:11:31 -0700 (PDT)
In-Reply-To: <5CF70C44-A156-4B09-A007-2F84E2AC99BB@mac.com>
References: <5CF70C44-A156-4B09-A007-2F84E2AC99BB@mac.com>
Date: Tue, 4 Aug 2009 01:11:31 +0200
X-Google-Sender-Auth: c6a6eeae89e0f13a
Message-ID: <a5d587fb0908031611w199c776dkbebcf144c2c01c28@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Apple Xserve running Fedora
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
X-List-Received-Date: Mon, 03 Aug 2009 23:11:37 -0000

2009/8/3 drew rosen <drewsta@mac.com>:
> Hi Guys.
>
> We're under a deadline to get our Xserve's running fedora. Looking forward
> to signing into the IRC to get some help pushing thru the EFI issues.
>
> Does anyone have any fresh tips / newest file we should use?

Yes. If you can get some usable hardware ;-)

Other than that, booting grub-efi should mostly work. It works for me
on a mac mini. However, I could not get it working without installing
it on OS X (which you should have received with that hardware anyway).

I did

0) repartition your disk to install OS X in smallest space possible or
use a flash disk for it or something
1) build grub-efi on Linux in virtualbox (see the wiki for building
latest SVN checkout on Linux, should work on OS X by now)
2) install it on OS X with bless (see the wiki)
3) enjoy booting OS X and Linux from grub - just add an entry to
chainload the grub-efi installed on the Linux partition that the
frimware cannot read

HTH

Michal


