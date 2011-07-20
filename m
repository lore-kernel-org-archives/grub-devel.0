Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjVKJ-0007N1-IK
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2011 07:52:31 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56308)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1QjVKF-0007Lm-WD
	for grub-devel@gnu.org; Wed, 20 Jul 2011 07:52:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1QjVKC-0001Lc-2F
	for grub-devel@gnu.org; Wed, 20 Jul 2011 07:52:27 -0400
Received: from mail-ey0-f174.google.com ([209.85.215.174]:55564)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1QjVKB-0001LS-BW
	for grub-devel@gnu.org; Wed, 20 Jul 2011 07:52:23 -0400
Received: by eyx24 with SMTP id 24so1150842eyx.19
	for <grub-devel@gnu.org>; Wed, 20 Jul 2011 04:52:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=hz4aMykh/qHWTMT22esu4yDOlQBaFXqqrmaUms8s6f0=;
	b=NXyhW3oOLeZ7/gc3ScOYj7S6Jl0d1GBkLtI/2iBpIgZ8p5YOwOfyylcwYeh/KdmTwm
	Fq4FfGtzH35p40jtp6FJs7p1HdmxuInyNmpAXaaQpvYUOyjBEGybUJJY4luq9G4OLJEE
	i8D44u0bAx01DBfEF/T1pI5wiVI8e6hNszMgQ=
MIME-Version: 1.0
Received: by 10.14.127.3 with SMTP id c3mr3313832eei.21.1311162740780; Wed, 20
	Jul 2011 04:52:20 -0700 (PDT)
Received: by 10.14.186.12 with HTTP; Wed, 20 Jul 2011 04:52:20 -0700 (PDT)
Date: Wed, 20 Jul 2011 17:22:20 +0530
Message-ID: <CAJnayPBc3yz36=SM2-H+cNPd4-Ra0P5A3R6K1xxK=u_+2bnwvg@mail.gmail.com>
Subject: Legacy GRUB to GRUB2
From: Yash Jain <yash2learn@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.174
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Jul 2011 11:52:29 -0000

Hello All,
I am using a legacy grub boot-loader with patches provided by GRUB-IMA
for software integrity and  also i am using trusted GRUB for few
families.
Now i have to upgrade it to the advanced kernel(2.6.37) which will be
loaded on ext4 DOM,
Could you please let me know how can i upgrade to GRUB2(because
trusted GRUB is based on legacy GRUB) or it is still fine if i can use
the legacy GRUB to load kernel 2.6.37.
and also could you let me know that how can i build the legacy GRUB on
a 64bit machine - when ever i try to build it gives me a error "error:
GRUB requires a working absolute objcopy; upgrade your binutils".

Thanks and Regards,
Yeshpal Jain.

