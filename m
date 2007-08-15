Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ILNGd-0005Y8-Mx
	for mharc-grub-devel@gnu.org; Wed, 15 Aug 2007 14:06:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ILNGb-0005XQ-Uv
	for grub-devel@gnu.org; Wed, 15 Aug 2007 14:06:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ILNGb-0005Wr-2o
	for grub-devel@gnu.org; Wed, 15 Aug 2007 14:06:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ILNGa-0005Wn-VI
	for grub-devel@gnu.org; Wed, 15 Aug 2007 14:06:48 -0400
Received: from rv-out-0910.google.com ([209.85.198.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andev.debi@gmail.com>) id 1ILNGa-0001pI-HR
	for grub-devel@gnu.org; Wed, 15 Aug 2007 14:06:48 -0400
Received: by rv-out-0910.google.com with SMTP id k20so1948rvb
	for <grub-devel@gnu.org>; Wed, 15 Aug 2007 11:06:47 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=a7E4YUIlKcXH8Ra1WBpUHZXW5aNpwTwQVVYDlSt1PD7Qmd7EQYEDTDHTATOCOAPIrUe6G76rtShmDnZzPf3faosLehsF0KTIlYaC1/PIpqY8OqYO14Ta18SPjUtdC8S2iR86W6Bq5Ii/6LtLHDAC4d5/HC2hT+CdfiHE19uUU60=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=lQWWG08AkpEk08lWHeaNJF57POrTdAhdvZz7jboR6IehH2gwMqhiGoULNdINBlpNk+TM6yhM8Q+f5C6Gf6v9Y8FFeQZIOcy6YWAZ8ki0OTW3FD6OmvBugIUYOSeOLVpkSHqu0opbBFE29Y6z0z23YPOaEA7mHxZuaJRy/y8eHK0=
Received: by 10.140.139.3 with SMTP id m3mr314740rvd.1187200604899;
	Wed, 15 Aug 2007 10:56:44 -0700 (PDT)
Received: by 10.141.201.15 with HTTP; Wed, 15 Aug 2007 10:56:44 -0700 (PDT)
Message-ID: <ef8c225f0708151056qa93e4d6k7897a852b1fb46d5@mail.gmail.com>
Date: Wed, 15 Aug 2007 23:26:44 +0530
From: "Andev Debi" <andev.debi@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <ef8c225f0708150837l11f755e1q13da9fe6d1e1373e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ef8c225f0708150837l11f755e1q13da9fe6d1e1373e@mail.gmail.com>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: Booting from grub 2 console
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
X-List-Received-Date: Wed, 15 Aug 2007 18:06:50 -0000

On 8/15/07, Andev Debi <andev.debi@gmail.com> wrote:
> Hello,
> Ive installed grub 1.95 on a debian system using
> #grub-install /dev/hda
>
> After rebooting, i get the grub console. I searched a lot on the internet
> for any procedure to boot my system from here, but got nothin.
> Most of them are for grub legacy, and all the commands have  changed.
>
> So if u please specify this, it will be clear for everyone interested
> how to deal with tht.
>
> Thank You,
> Andev
>

Ok, after a lot of tinkering around, i found the way:

grub>set root=(hd0,1)
grub>linux (hd0,1)/boot/vmlinuz-2.6.21-2-486 root=/dev/sda1 ro

grub>initrd /boot/initrd.img-2.6.21-2-486
grub>boot

This should do it. I think this all should be present in the grub.cfg
file which should have been created by grub-install.
The default grub-install did not create this file. I will manually
create this file and try to boot it.

Thanks,
Andev.


