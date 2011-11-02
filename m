Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLf6v-0004Kz-0G
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2011 14:00:25 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35371)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLf6s-0004Kq-OE
	for grub-devel@gnu.org; Wed, 02 Nov 2011 14:00:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLf6q-0004ws-E9
	for grub-devel@gnu.org; Wed, 02 Nov 2011 14:00:22 -0400
Received: from mail-qy0-f176.google.com ([209.85.216.176]:58138)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLf6q-0004wd-Am
	for grub-devel@gnu.org; Wed, 02 Nov 2011 14:00:20 -0400
Received: by qyk29 with SMTP id 29so581281qyk.0
	for <grub-devel@gnu.org>; Wed, 02 Nov 2011 11:00:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=TpsjVaemjKtr0Q6zHxTbZfcyI0YSERdfJCl2Dggi3UU=;
	b=lIQ8vVGIUSKYrynrkRWEOf70NYt48g1ri7X8+3uMhfeoN00ONywbwK3IgUhY/yY3wi
	gnamfQsIgqsmdCtadrHgCbyrS6XCuTRL0j7y7gWOB5tMNwVJb9Dy6KibNswUuLhcrmE8
	O6DwrkpNw74yHZeHt6KDHzpH2ypbgSt7lakmU=
Received: by 10.229.34.1 with SMTP id j1mr682795qcd.131.1320256818095; Wed, 02
	Nov 2011 11:00:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.51.135 with HTTP; Wed, 2 Nov 2011 10:59:57 -0700 (PDT)
In-Reply-To: <4EB0792D.6060701@canonical.com>
References: <4EB0792D.6060701@canonical.com>
From: Lukas Anzinger <l.anzinger@gmail.com>
Date: Wed, 2 Nov 2011 18:59:57 +0100
Message-ID: <CACB1AetBp9qjqaMWL3fpYeX-XaO3gFMJCOmauBHQH1=3B0OKWw@mail.gmail.com>
Subject: Re: luks testing and source deb pkg
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.176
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
X-List-Received-Date: Wed, 02 Nov 2011 18:00:24 -0000

Hi,

I'm currently also trying to use to the luks code from trunk by using
a modified Debian package and the latest source from the Bazaar
repository.

However after entering the password, the grub menu doesn't show up and
it states that the password is incorrect. I used 12345 which is
obviously very hard to misspell repeatedly. I then tried to insert the
master password from the LUKS partition directly into the source code
and luckily succeeded with that! I'll post the snippet and my
modifications to the package tomorrow if someone is interested. Since
there is practically no information about this in the internet, I'll
probably write a tutorial on how to do a full system encryption
"TrueCrypt style" (i.e. with an encrypted /boot partition).

So my question is, James, how did you create your encrypted partition
and what file system did you use?

I always use "cryptsetup luksFormat /dev/sda1" (on Debian Sid) which
uses aes-cbc-essiv as a default value AFAIK and ext3.

Could you also append your tared "debian" folder which generates the
grub package(s)?

Regards,

Lukas

On Tue, Nov 1, 2011 at 23:56, James M. Leddy <james.leddy@canonical.com> wr=
ote:
> Hi,
>
> I've successfully tested the luks code in ubuntu using a modified grub2
> package. You can test yourself if you're already using crypted root and
> separate /boot by rsying the /boot dev to the root filesyste, removing th=
e
> /etc/fstab entry, and running:
>
> # GRUB_CRYPTODISK_ENABLE=3Dy grub-install --debug --modules=3Dconfigfile
> --modules=3Dgcry_sha1 --modules=3Dgcry_sha256 --modules=3Dfshelp
> --modules=3Dbiosdisk --modules=3Dpart_msdos --modules=3Dlinux --modules=
=3Dext2
> --modules=3Dhelp --modules=3Dminicmd --modules=3Dcrypto --modules=3Dcrypt=
odisk
> --modules=3Dgcry_rijndael --modules=3Dluks /dev/sda
> # GRUB_CRYPTODISK_ENABLE=3Dy update-grub
>
>
> The merged source is available here:
>
> https://code.launchpad.net/~jm-leddy/+junk/grub-luks
>
> just do a :
>
> =C2=A0 $ bzr branch lp:~jm-leddy/+junk/grub-luks
> =C2=A0 $ cd grub-luks
> $ bzr builddeb
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

