Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IxQrt-00072w-Ja
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2007 12:38:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IxQrs-00072a-8V
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:38:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IxQrn-00071J-Lz
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:38:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IxQrn-00071G-IY
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:38:31 -0500
Received: from rv-out-0910.google.com ([209.85.198.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1IxQrn-0003hi-7F
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:38:31 -0500
Received: by rv-out-0910.google.com with SMTP id c27so1604696rvf
	for <grub-devel@gnu.org>; Wed, 28 Nov 2007 09:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	bh=q0vw1Zd6HR7coXbVF/zGUxRGBapfNrN87Ph3sf/2uJI=;
	b=BzL6gO4X2W9wOPifN10+8KK5g4L9WAMBrH1Y3UlQJby+HK3vicLsLPA7AEixfdRG+tGLDaHVfCTCXcar1xqiMP9pRqPslYq6r8mJQl9a1hCjsJkZFgvPAaRlX84YoflBuTrT8yhFv/JhwX3/q5D7wtVefkQAlVUTkyaJDzGqy/w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=LPTel3R26CgV3eYPSwWTdAPcUyDgv10wnj77Py550RcbRYkoFYehG9/oTh0Zz1Jmf4+orqWR0f+2TvnsA5ZvGQQMmu7LDWqbMnspc97sWEATdJPf5LWccIJpsme5k0fqyWP7WQyEZSgKwcXsYgr5uwX/4442GI5Swfm0JrJhSFU=
Received: by 10.141.44.13 with SMTP id w13mr2714886rvj.1196271509363;
	Wed, 28 Nov 2007 09:38:29 -0800 (PST)
Received: from ?10.66.74.170? ( [131.193.229.159])
	by mx.google.com with ESMTPS id v56sm6078742pyh.2007.11.28.09.38.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 28 Nov 2007 09:38:27 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <474DA47A.3020504@cfl.rr.com>
References: <474DA47A.3020504@cfl.rr.com>
Content-Type: text/plain; charset=KOI8-R; delsp=yes; format=flowed
Message-Id: <CC0F3A65-A206-4458-83E4-EEC4A03E75E5@gmail.com>
Content-Transfer-Encoding: quoted-printable
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Wed, 28 Nov 2007 11:38:08 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Guidance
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
X-List-Received-Date: Wed, 28 Nov 2007 17:38:36 -0000

My understanding, as a user of GRUB, was that GRUB relied on the =20
system BIOS to perform any disk I/O, thunk to RM to invoke INT 0x13 =20
for all disk accesses.

Is the disk controller visible for the system BIOS? Can you boot off =20
of it? Is there a bios disk number assigned to it? Does it  play nice =20=

with the BIOS Boot Specification or does hook INT 19?

28.11.2007, =D7 11:25, Vince Radice =D0=C9=D3=C1=CC(=C1):

> I am having a problem with GRUB 1 and 2.  It seems that neither =20
> version correctly works with my IDE controller.  I have 2 hdds but =20
> grub (both versions) only recognize the first.  =46rom what I can =20
> determine, I am unique in having this problem and the only way to =20
> get it fixed is to do it myself.  So, here is my request - can =20
> someone point me to the module that would determine the type of IDE =20=

> controller installed where I would have to insert some code to have =20=

> the controller report the correct number of hdds attached?  I have =20
> downloaded the source code for grub2.
>
> Any guidance would be greatly appreciated.
>
> Thank you,
> Vince Radice
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



