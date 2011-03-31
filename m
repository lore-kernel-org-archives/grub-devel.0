Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5ETJ-0002ca-H8
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 05:47:21 -0400
Received: from [140.186.70.92] (port=52856 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5ETG-0002b3-V5
	for grub-devel@gnu.org; Thu, 31 Mar 2011 05:47:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1Q5ETF-0004BG-KA
	for grub-devel@gnu.org; Thu, 31 Mar 2011 05:47:18 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:34297)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>)
	id 1Q5ETC-0004AQ-Cg; Thu, 31 Mar 2011 05:47:14 -0400
Received: by iyf13 with SMTP id 13so2886703iyf.0
	for <multiple recipients>; Thu, 31 Mar 2011 02:47:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=d0KDl6CQ36XXBaLh5V7ErY4OWEYMlKyQMWe1FMvJPXQ=;
	b=eiUVi9F3ABJnxC4YVJmFFzsSk/IT/pMDxskPItf97zvRQaqCs9ouVzAFSbvopUp8cY
	3GGDE77NAAAvMConz/VUOPbVSFiNSTKJ06jKpomTMY5/uCC3219j9m32/pVUdRKaIx5j
	urrZIXwoeEA5sJ3zUnMsQilDS+ohm7+lXsP0w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=pOfAqzRtO9s/mioJDszRbh8sKdK1AouJ1OodnhZfQouBodjzHspNgmPrOwyuf0N6WI
	zak/sYEPTMFDABjEttYnchJBWG+Lmi91rQhgho02PWGppZzLPSM7o7uZmsB7QR1wkw+z
	NB7jr+aToZJzctISpkyHePX4/huSpAcaFZDWo=
Received: by 10.43.70.138 with SMTP id yg10mr2960866icb.495.1301564833097;
	Thu, 31 Mar 2011 02:47:13 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.43.57.6 with HTTP; Thu, 31 Mar 2011 02:46:53 -0700 (PDT)
In-Reply-To: <AANLkTimfkcjhihKHyzqOFUUCckgUB91m3vgHUdyLjohq@mail.gmail.com>
References: <797D65C0-7105-4988-B773-6EFB49E57B26@colorremedies.com>
	<AANLkTimfkcjhihKHyzqOFUUCckgUB91m3vgHUdyLjohq@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Thu, 31 Mar 2011 15:16:53 +0530
Message-ID: <AANLkTimHCmGm9GS0_LHVNPCf5ZUAyY6uXjNmnV9F3=TU@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>, help-grub@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Cc: 
Subject: Re: Testing On Macbook on enbug.org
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
X-List-Received-Date: Thu, 31 Mar 2011 09:47:20 -0000

On Thu, Mar 31, 2011 at 05:59, Chris Murphy <bugzilla@colorremedies.com> wr=
ote:
> re: http://grub.enbug.org/TestingOnMacbook
>
> I am wondering who the author of this page is, and if it's possible to ge=
t a
> more clear step by step of how a Macbook Pro 4,1 =E2=80=93 one of the tes=
ting
> configurations on that page =E2=80=93 was configured to successfully boot=
 Linux in
> EFI native mode. So far I have been unable to reproduce it based on the
> information provided on that page, and have found no other guides or
> resources indicating it's possible.
> See Ben Skaggs take on this "I think you'll find the binary driver will a=
lso
> fail in this case with "NVRM: failed to copy vbios to system memory". Unl=
ess
> there's some other magic way of retrieving the VBIOS image on these
> machines, there's not a lot we can do."
> https://bugzilla.redhat.com/show_bug.cgi?id=3D493754#c12
> An advantage of GRUB2 here is the ability to use loadbios. But I have not
> been successful at getting this to work as described.
>

I do not know who started the page and wrote most of it, but i merged
http://grub.fsij.org/TestingOnEFI with
http://grub.fsij.org/TestingOnMacbook (since the latter had more info,
but the page itself is appplicable to both Apple and non-Apple
systems). Most of the troubleshooting part was written by
http://ubuntuforums.org/member.php?u=3D1121774 (nickname metatech). He
is active in http://ubuntuforums.org/forumdisplay.php?f=3D328 sub-forum.

You can try these instructions
http://www.rodsbooks.com/ubuntu-efi/index.html written by the author
of GPT fdisk (aka gdisk).

If loadbios does not work, you can try fakebios, although i cant help
you there since i have not used that option and i do not own a mac (i
did my testing in a proper UEFI 2.3 x86_64 firmware - non Apple
system).

> http://bugzilla.redhat.com/show_bug.cgi?id=3D691609
> Basically this problem blocks Live CD's from natively EFI booting a large
> class of EFI supporting hardware. But even if it's not possible to get th=
is
> to work with Live CD, it would be nice if a clear step by step were
> documented with best practice to get this working after a e.g. text only
> installation (under EFI native booting) were performed.
>
> Chris Murphy
> _______________________________________________
> Help-grub mailing list
> Help-grub@gnu.org
> http://lists.gnu.org/mailman/listinfo/help-grub
>
>

Regards.

Keshav

