Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OxrAg-000308-TR
	for mharc-grub-devel@gnu.org; Mon, 20 Sep 2010 20:57:22 -0400
Received: from [140.186.70.92] (port=46781 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OxrAe-0002y8-6e
	for grub-devel@gnu.org; Mon, 20 Sep 2010 20:57:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1OxrAc-0003pF-2g
	for grub-devel@gnu.org; Mon, 20 Sep 2010 20:57:20 -0400
Received: from mail-qy0-f176.google.com ([209.85.216.176]:56700)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1OxrAc-0003ot-0V
	for grub-devel@gnu.org; Mon, 20 Sep 2010 20:57:18 -0400
Received: by qyk2 with SMTP id 2so5498351qyk.0
	for <grub-devel@gnu.org>; Mon, 20 Sep 2010 17:57:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Xxnlby+M3jw4diqis1WxLC5XgswsDVO0bktA44P0H6s=;
	b=x4ys8O+gytWPHVToJNou7hHY9WnpSvk6M5jPaAdY3ILoOb3s4yrOhKNBXlyukLz+rx
	RABJr127um11gqSMijREtOspq+szPeW2Tn66xnSAvY/QevriPSVJSlf2G/94hosvi+VV
	Uihv8HKps4/Ne/JKvsMVZqr3kRHAf3rPqInag=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ekjPa+O2S5FO4MVVdIlh6KUqxFjZf/IY60TbbYfZrrYqpMvFd5y45NbMURSelZzFvk
	nPkhrRNHvhK65zyNuqQwASb7HtYtuQRJEfeN1QGc9nPwQBiOyvpXCdz2zqfr/XSYt/cM
	v3E1CKedrJ/TI09M7AmFNOo4xog13CVWizIlY=
MIME-Version: 1.0
Received: by 10.229.240.79 with SMTP id kz15mr6678573qcb.200.1285030637117;
	Mon, 20 Sep 2010 17:57:17 -0700 (PDT)
Received: by 10.229.95.79 with HTTP; Mon, 20 Sep 2010 17:57:17 -0700 (PDT)
In-Reply-To: <4C97FED4.2000208@gmail.com>
References: <4C97FED4.2000208@gmail.com>
Date: Mon, 20 Sep 2010 17:57:17 -0700
Message-ID: <AANLkTimBuq2iroRN8MVwUu1pxj9WXoxTj7dw=SvMi+uw@mail.gmail.com>
From: Navdeep Parhar <nparhar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 1.99 Release freeze
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Sep 2010 00:57:21 -0000

2010/9/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Hello. A I announced before the release freeze happens at the end of
> 20th September. Now it's 21st September 0:26 UTC and so I officially
> announce main trunk as frozen.

GRUB_CONTRIB does not appear to work any more.  What is the
recommended way of building stuff in grub-extras for 1.99?

Regards,
Navdeep

> Only bugfixes and documentation updates
> are to be done from now on to the trunk. Also patches that were approved
> before freeze are still allowed in. According to my notes they are:
> - "[PATCH] Handle partition devices without corresponding disk devices"
> 09/10/2010 06:33 PM +0100
> - "[PATCH] USB serial - missing configuration" 09/15/2010 07:58 AM +0200
>
> Also some of the improvements have a big importance/effort ratio so as
> of exception they are allowed to go in:
> - Detecting LVM/RAID without device.map.
> - Compressing core on yeeloong
> - Implementing new part of multiboot2 specification.
> - Networking by Manoelo Rebelo Abranches.
> - Writing embedding zone using Reed-Solomon.
> - Using cache on yeeloong for videocard.
> - Changing video IDs in linux loader.
> - Reenabling extras
>
> I know this list is longer than it should be but unfortunately I
> couldn't finish/review them in time.
>
> Further exceptions can be granted on case-by-case basis. And of course
> the developpement in experimental can continue but I recommend everyone
> to do testing and bug-hunting.
>
> I changed version to 1.99~beta0 but I don't do any upload because of
> these missing parts and known bugs.
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

