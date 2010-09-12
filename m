Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oui6t-00054B-3L
	for mharc-grub-devel@gnu.org; Sun, 12 Sep 2010 04:40:27 -0400
Received: from [140.186.70.92] (port=40597 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oui6q-00053u-6t
	for grub-devel@gnu.org; Sun, 12 Sep 2010 04:40:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oui6p-0007NI-57
	for grub-devel@gnu.org; Sun, 12 Sep 2010 04:40:24 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:47768)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oui6o-0007NC-WF
	for grub-devel@gnu.org; Sun, 12 Sep 2010 04:40:23 -0400
Received: by wyb36 with SMTP id 36so5703386wyb.0
	for <grub-devel@gnu.org>; Sun, 12 Sep 2010 01:40:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=Hytv+g7HOHTkMfoSGTQcL0cF3z0de0Zppto5Dh3M5/Q=;
	b=EilkwnkBUTwLCnE2eNpZ9CX4CjwnsD51L99E999FjJti19NfPa2DOuflADSefMLYXN
	RB5Nd/4EeT2aoaUXD7v/jyLSeqQRAuXhUk3ZIWH970ivNCapzh/MWnTSpSVQAZfBFT5y
	tgGEJ0Yz2N5L+JayD4jYDuU9yC2kd1rcBZIzg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=CSoriKLgD8nkiqLVWyVzUQQQtueJfEUPaAe0zL8+z1p3AA2v1llb9eG+gBuHdDKz39
	acDtAbG20Bzro6+G9HFs0Z3IIOs/6wJQ5fwEHnEbCruf2fesAncuDLmj3Ex0A1ll8ZYx
	6sjKxcXnrLtwWKTJlInzSU1Ypc7wP8LcLKmmI=
Received: by 10.227.154.211 with SMTP id p19mr1805122wbw.19.1284280820908;
	Sun, 12 Sep 2010 01:40:20 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.157.145 with HTTP; Sun, 12 Sep 2010 01:40:00 -0700 (PDT)
In-Reply-To: <4C888D4D.3010301@gmail.com>
References: <AANLkTimhnFfOgx1ZhE6z4qYe-3HmB4=mx0jWe_QQ=_9j@mail.gmail.com>
	<4C888D4D.3010301@gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sun, 12 Sep 2010 14:10:00 +0530
Message-ID: <AANLkTimuy+xOkbg7A7A0yKEgUx8S1qtp1te71f45rNFB@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Questions regarding bzr Install Branch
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
X-List-Received-Date: Sun, 12 Sep 2010 08:40:25 -0000

>
> I implemented --bootloader-id in install branch.
>

I tried the updated install branch (branch rev 2045). There is a
problem with the --bootloader-id option

lines 193 and 194 of util/grub-install.in

 --bootloader_id=*)
	bootloader_id=`echo "$option" | sed 's/--bootloader_id=//'` ;;

It should be

 --bootloader-id=*)
	bootloader_id=`echo "$option" | sed 's/--bootloader-id=//'` ;;

The --bootloader-id option provides the --grub-prefix functionality
that I wanted. However the default --prefix="" option for grub-mkimage
for efi has been removed with a common core.$imgext in grub-install
(line 552) in which the prefix is hard coded.

The grub.efi generated using --prefix="" (in line 560 of grub-install)
is replaced by core.efi being copied as grub.efi (in line 611).

Also since --boot-directory is set to replace --root-directory, how to
pass the efisys part mount point directly using --boot-directory
instead of --root-directory ( Eg:- efisys mounted at /media/efisys
instead of /boot/efi or /efi). Which is the standard efisys mount
point that grub2 assumes - /boot/efi or /efi or some other dir?

My efisys partition is currently mounted at /boot/efi (this is the
standard efisys mount point fedora/redhat uses - some systems may use
/efi ) , this is the grub-install command I used (x86_64-efi)

sudo grub-install --boot-directory=/boot/efi
--bootloader-id=grub2_install --no-floppy --recheck --debug /dev/sda

This command setup the grub efi along with the modules at
/boot/efi/grub2_install/ instead of the expected
/boot/efi/efi/grub2_install/

using --boot-directory=/boot/efi/efi setup grub2 at
/boot/efi/efi/grub2_install/ correctly.

Using --root-directory=/boot/efi also setup grub2 at
/boot/efi/efi/grub2_install/. So to directly pass the efisys part
mount point what should I use --root-directory or --boot-directory.

Also why is it compulsory to provide a install_device at the end of
grub-install command, in case of efi systems it is meaningless. There
was no need for passing /dev/sda or /dev/sdb etc to the old
grub-install command for efi that is present in the mainline.

Regards.

Keshav

