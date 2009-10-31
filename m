Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4G34-00021O-U7
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 11:39:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4G32-00020P-QN
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:39:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4G2x-0001xq-PG
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:39:24 -0400
Received: from [199.232.76.173] (port=40249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4G2x-0001xS-CM
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:39:19 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:63305)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N4G2w-0001A4-A4
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:39:18 -0400
Received: by pzk30 with SMTP id 30so2602670pzk.24
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 08:39:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=1ICZdmiCpoXniWCfq4SIPSYa2BN4gxAnRqVYfRfFOLw=;
	b=lM2cxkQTxJvmD7ZnHvvdDTcCbaGKdCvLU656w0IHDYTFT/ToPUKhYht16MxAp2tXBb
	FDnHCFb8XR3ylSF3psEJVIfN+wUaXBaNBgtyYfY+Ju5Qjg323QBXrx5asoZK26JNEEAY
	GUcJV+37Y7mClqUJtrda4xUMLsUqueu/Ipvuc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=SNrmPbXUVGXMxsidUul8t1pr8W+fA1xmcRLn52k/uxryvPjUQRCLVVfDU5+pNvgqwz
	5GbWmw7mqM6JZLBEKJNv2jKEEAs7A+hFmIx97/iLVYlFIpdxRSzTaVaSjJRel95syFzv
	birqPBl1UDdd/gqIh67xoUdCQQXJebaXPRi6U=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.136.3 with SMTP id j3mr135250rvd.254.1257003556659; Sat, 
	31 Oct 2009 08:39:16 -0700 (PDT)
In-Reply-To: <1256983491.3186.2.camel@fz.local>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<20091030185759.GA30150@thorin>
	<57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
	<20091030224639.GA32482@thorin>
	<57a6d2110910302344x4209dcb4mb745e30487ad7428@mail.gmail.com>
	<1256983491.3186.2.camel@fz.local>
Date: Sat, 31 Oct 2009 11:39:16 -0400
X-Google-Sender-Auth: 5b20e507e4dfeed5
Message-ID: <57a6d2110910310839p7324bb59vf9184c2c29db3dbb@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] grub incorrectly identifies ext3 as fat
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
X-List-Received-Date: Sat, 31 Oct 2009 15:39:25 -0000

Hi Felix,

2009/10/31 Felix Zielcke <fzielcke@z-51.de>:
> That only happens if you use grub-install with --modules or you directly
> create it with grub-mkimage.
> By default there's just one module and there only needs to be one.
> The one to access /boot/grub.
> It doestn't make sense to include more then one fs module into core.img
> With grub.efi the situation seems to be different though. But IMO it's a
> bug there.

What if you have a dual boot setup, with say ntfs and ext3?

When you go to boot from a kernel from ext3, it might break if the
user loaded the ntfs module.

Isn't it easy to just fix the bug?

Cheers,
Andrew


