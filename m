Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQ3jw-0002pr-F3
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2009 14:25:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQ3jt-0002o3-O0
	for grub-devel@gnu.org; Sun, 12 Jul 2009 14:25:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQ3jo-0002j4-W4
	for grub-devel@gnu.org; Sun, 12 Jul 2009 14:25:29 -0400
Received: from [199.232.76.173] (port=49148 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQ3jo-0002io-Qk
	for grub-devel@gnu.org; Sun, 12 Jul 2009 14:25:24 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:62404)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nissarin@gmail.com>) id 1MQ3jn-0002Qb-TS
	for grub-devel@gnu.org; Sun, 12 Jul 2009 14:25:24 -0400
Received: by ewy17 with SMTP id 17so2254748ewy.42
	for <grub-devel@gnu.org>; Sun, 12 Jul 2009 11:25:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer
	:content-transfer-encoding;
	bh=ThQ9XXiH7aGmzMSv9YzUF5oYKufHd/6br4FDL3QQKMc=;
	b=Htm6fo5HCb+G+X9JOXBWih8LDC4rPWtxXzG832bww8EWtMmB9g8VVnV3pIrOlGEOpX
	7eO3ixSlHuUnHfGvsKpHebxOma5JDbg/RmJJbbvVGj2MzviNOAFd4dmbde2qIBlwgKzz
	df66m2i+NTk0dw3cWQ2lYmx1hK3lzKDN8XyBo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer:content-transfer-encoding;
	b=hs6il2IkqtueT2epV44QBOblLGHJT9BQBGutdRJ+sGrPP3RZ3A3XTIwsInthuo038O
	gLCswx3pQE1bxWP3A+dSHL8l0sRCZs6uE5SVVc4ji9beCoGCP1rEYIrGHuKhs2T1Q0t/
	EieS0mkJoYHf6/JSHZ7Tee8vxbG+YZ+B7TE9s=
Received: by 10.211.179.6 with SMTP id g6mr5193104ebp.32.1247423122572;
	Sun, 12 Jul 2009 11:25:22 -0700 (PDT)
Received: from ?91.202.192.102? ([91.202.192.102])
	by mx.google.com with ESMTPS id 28sm4279912eyg.12.2009.07.12.11.25.20
	(version=SSLv3 cipher=RC4-MD5); Sun, 12 Jul 2009 11:25:21 -0700 (PDT)
From: Wojciech Pyczak <nissarin@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1340f8530907120725i419f6077s8c6663f667372795@mail.gmail.com>
References: <1340f8530907120725i419f6077s8c6663f667372795@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 12 Jul 2009 20:25:29 +0200
Message-Id: <1247423129.16321.3.camel@radscorpion>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2, ext3 boot/root on LVM on RAID 5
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
X-List-Received-Date: Sun, 12 Jul 2009 18:25:30 -0000

It doesn't work for me either, however it's works with LVM on RAID0/1
(file system doesn't matter).


Dnia 2009-07-12, nie o godzinie 16:25 +0200, Patrik Horník pisze:
> Hello,
> 
> should booting from ext3 boot/root filesystem installed on LVM volume
> work with Grub2? LVM is created on top of couple of RAID 5 arrays.
> 
> I've tested today's version of Grub2 from Debian testing and also
> revision 2404 from SVN and it did not work. Both grub-probe and grub
> on boot stop with error "unknown filesystem". Module ext2 is included
> in core.img and ls command in grub rescue lists also LVM volume on
> which the boot files and root filesystem resides. grub-probe detects
> ext2 on native partitions, so I guess problem is in combination ext2 +
> LVM + RAID 5...
> 
> Thanks.
> 
> Best regards,
> 
> Patrik Horník
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



