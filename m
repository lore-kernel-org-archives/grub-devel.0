Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oe6xE-0005ku-4B
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 09:45:52 -0400
Received: from [140.186.70.92] (port=45562 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oe6x9-0005jV-Uz
	for grub-devel@gnu.org; Wed, 28 Jul 2010 09:45:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <tuco.xyz@gmail.com>) id 1Oe6x5-0007iN-Pb
	for grub-devel@gnu.org; Wed, 28 Jul 2010 09:45:47 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:42506)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <tuco.xyz@gmail.com>) id 1Oe6x5-0007i2-Ll
	for grub-devel@gnu.org; Wed, 28 Jul 2010 09:45:43 -0400
Received: by wyg36 with SMTP id 36so4739606wyg.0
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 06:45:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=gPBI5W2Xdus5BZj2Z2XpHuTPzR8u3+vUaXeDI/A4670=;
	b=KJe2YpsneClW3eypY2Vy3jNiBFea9WwUZXUS/8hWEthLQQG+wEOfqA9lqTMGb7LZpY
	mS4OXTBUFHDLgiGMoGdEpzjhUEzkHw4UjBMqb+0X01i/5B90HPIr33RW+vGPwtWtayAr
	D8W9AMgobDzZCdOfKX3osTVhkGaKkT7+qiQnQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Nrt2K3ACjBfvcAwR1qAMQgt7qhKldQOA7hmEsYQ9JqYGryRNugIov7NK72SOAFUSmd
	PP61t3dyxgkIj2FztDueZBweroSRDzpwsIBcer+B+0PmsFoK1r8Zwm6q1+GkMmaktbbA
	vSqWSYy+/B1wTo1XKSO+5FrxVIykCzyzCOkY0=
MIME-Version: 1.0
Received: by 10.227.148.2 with SMTP id n2mr10563867wbv.216.1280324741929; Wed, 
	28 Jul 2010 06:45:41 -0700 (PDT)
Received: by 10.216.202.206 with HTTP; Wed, 28 Jul 2010 06:45:41 -0700 (PDT)
Date: Wed, 28 Jul 2010 15:45:41 +0200
Message-ID: <AANLkTim9L7Oa9VNCq2ANP6UP2eoDSL1hEq4adTO2KPFD@mail.gmail.com>
From: Tuco <tuco.xyz@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: libzfs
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
X-List-Received-Date: Wed, 28 Jul 2010 13:45:49 -0000

On 7/23/10, Robert Millan <rmh@gnu.org> wrote:
> 2010/7/21 Tuco <tuco.xyz@gmail.com>:
>> Is this a known problem? Should I investigate? Can you give some
>> guideline?
>
> If you want to help, you could have a look at porting libzfs over to
> GNU/kFreeBSD.
> It's likely that GRUB will need it, and in either case the Debian
> folks definitely will.

Hi,

I was already on this. I made some progress and have libzfs now,
expect zpool/zfs to follow soon. Here is my patch if you want to build
libzfs yourself:
http://bugs.debian.org/cgi-bin/bugreport.cgi?msg=5;filename=libzfs.diff;att=1;bug=590639

