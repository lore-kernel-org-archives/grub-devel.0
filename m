Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmuA1-0002iP-MM
	for mharc-grub-devel@gnu.org; Sun, 13 Sep 2009 14:50:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmuA0-0002iI-8H
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:50:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mmu9z-0002i4-AL
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:50:51 -0400
Received: from [199.232.76.173] (port=38771 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mmu9z-0002i1-5j
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:50:51 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:6558)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mmu9y-0000bQ-OQ
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:50:50 -0400
Received: by fg-out-1718.google.com with SMTP id e21so309483fga.12
	for <grub-devel@gnu.org>; Sun, 13 Sep 2009 11:50:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=Jo63O+g4Hmv2twhEn4LEI0YFOEKpiEeV34y9uA6FsWo=;
	b=esZSBoRzMDBFzsm+8BIKJkxfJ1pqfh3tzoYqBC2DZaooRaLnKr4A+E10vLJxwkDPIQ
	oIykdxbr5j8bi4oF4bSkQl0f4enKw6IyKsWyvD0KbRr2kMDzW2UcIzE/hGmlGasT1Ar3
	YlCUilpecNv/0WVSINIfnc5eqtmlC1dsZcfa8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=vn2HE1PA6ZTwzFvXZhieVGnblZxm7e4V/wBxYMsgoPFkGRIFHTy/+0WDaUBXZNeu/1
	X0Nl/ObDGF6I/HN7VtB0AnhuycGMSDi+f/fgrNz+6e+XGLXWg3ZxqU0oVp3fBw2uX648
	z0RbXikPrxRQkvOWXBzPZ/qk6AHo2Te0wB+j8=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.227.1 with SMTP id z1mr4228145fgg.56.1252867849307; Sun, 13 
	Sep 2009 11:50:49 -0700 (PDT)
In-Reply-To: <a5d587fb0908312357wd1fb5d3v6e414ce51328a27a@mail.gmail.com>
References: <20090830160124.GA10639@thorin>
	<a5d587fb0908312357wd1fb5d3v6e414ce51328a27a@mail.gmail.com>
Date: Sun, 13 Sep 2009 20:50:49 +0200
X-Google-Sender-Auth: faec9e7e03866406
Message-ID: <a5d587fb0909131150j71f66a03t645ae2ab1ec54b77@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Announcing GNU GRUB 1.97 beta1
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
X-List-Received-Date: Sun, 13 Sep 2009 18:50:52 -0000

2009/9/1 Michal Suchanek <hramrach@centrum.cz>:
> Hello
>
> With 1.97 beta1 I cannot use config files like the one attached.
>
> The message is 'You need to load the kernel first.'
>
> I did not try with 1.97 beta1 yet but with recent trunk I could not
> use the config file but I still could boot using these commands.
>
> linux /boot/vmlinuz-... root=/dev/sda7 ro
> initrd /boot/initrd.img-...
> boot
>
> A there is a suggestion in the Debian bug report to comment out the
> search lines but that does not help.
>
> Any ideas why booting with the config file might fail?
>

This is because the config file is from a previous broken grub
packaged in Debian.

I think this problem is caused by not loading the ext2 module before
attempting to load the kernel. I will try to test with some modified
config file to confirm if this is the case.

Thanks

Michal


