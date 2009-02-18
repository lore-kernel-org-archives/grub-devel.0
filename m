Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LZo4d-0005lu-11
	for mharc-grub-devel@gnu.org; Wed, 18 Feb 2009 10:10:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LZo4b-0005kl-H3
	for grub-devel@gnu.org; Wed, 18 Feb 2009 10:10:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LZo4a-0005jb-ED
	for Grub-devel@gnu.org; Wed, 18 Feb 2009 10:10:52 -0500
Received: from [199.232.76.173] (port=52584 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LZo4a-0005jT-AX
	for Grub-devel@gnu.org; Wed, 18 Feb 2009 10:10:52 -0500
Received: from mail-bw0-f208.google.com ([209.85.218.208]:52071)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LZo4Z-0007RK-Pn
	for Grub-devel@gnu.org; Wed, 18 Feb 2009 10:10:52 -0500
Received: by bwz4 with SMTP id 4so6420710bwz.18
	for <Grub-devel@gnu.org>; Wed, 18 Feb 2009 07:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=/pXZPC44RNsWpmPqkQeKKZTPmxXBcZNza902119+qKI=;
	b=ArPyDzRj1hhjOau0KRo2ObNK6Y6Gp5+BcOBmnORtVlyGcVyj1Nf46SFZ0rL5RYEtOx
	9Sb9HY75/dM4Tmljr4Bk96LHZ4RrfMB/fjR+2HHdQtPpxy3lNovTX+yyejoaircfdmom
	80/KiXi8M/c+G3JRXGHfWgWMBK7QpzJxV1nsY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=Tw2tT3Zh0b/jUWkR2KnrvJixxRAbjGlrREPObRAZtTa/Adp644yz2KAATsbAcyvfSe
	EXHc43VLy1R0J8KZeAJy1PSlHatTzAhppJHA+K3d6P43i/ND9VRnv68+ckyZNMFam4om
	O+6rzWxdnH8J04eY3dc3hgVyki8PBmEi2tQ0A=
MIME-Version: 1.0
Received: by 10.181.152.15 with SMTP id e15mr1150082bko.164.1234969850723; 
	Wed, 18 Feb 2009 07:10:50 -0800 (PST)
In-Reply-To: <200902180952.10351.ml@isaac.cedarswampstudios.org>
References: <f9ca530f0902180610r154198d0v9de2e2652ef9c509@mail.gmail.com>
	<200902180952.10351.ml@isaac.cedarswampstudios.org>
Date: Wed, 18 Feb 2009 17:10:50 +0200
Message-ID: <f9ca530f0902180710i3a43e3c0k3918c03f8c2da699@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: Isaac Dupree <ml@isaac.cedarswampstudios.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel <Grub-devel@gnu.org>
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Wed, 18 Feb 2009 15:10:53 -0000

On Wed, Feb 18, 2009 at 4:52 PM, Isaac Dupree
<ml@isaac.cedarswampstudios.org> wrote:
> Alex Besogonov wrote:
> But guess what?  While your system is running, they can take out your RAM and
> read it (disk-encryption key and all) before the RAM forgets its contents, see
> e.g. http://blogs.zdnet.com/security/?p=900
I know. But there's no way to guard against this attack, so there's no
sense fretting over it for now.

>> or
>> exploiting some local vulnerability (which is rather unlikely).
> maybe.  But how do you patch security vulnerabilities in e.g. the GRUB
> install, if modification = tampering?  (I guess there's a way to do it,
> though.)
Yes, there are ways to do this. They require additional credentials
(which won't be available for attackers), of course.

>> I'm trying to guard against attacker who can _steal_ the server itself
>> and/or tamper with the hardware.
> which is very difficult.  Why do you have to reboot, though?
Power failure, kernel panic, someone accidentally kicking the power cord, etc.

10-15 minutes of downtime for reboot are acceptable, but several
hours, required to dispatch administrator with enough access rights to
boot the server, are not.

> and is there someway you can store the key locally in those cases, without
> compromising it further?
I can't think of one. I'm open to suggestions, though :)

>> PS: please, at least read the relevant specs before calling TPM
>> 'Treacherous'.
> the ones that say to keep the keys in the hands of the manufacturers?(no I
> haven't read the specs either, maybe Robert Millan has though)
So far every TPM I tried can be fully controlled by me. I also don't
remember bits of specs saying about keeping keys in the hands of
manufacturers.

Of course, TPM in theory can be used to lock down your computer, but I
doubt that in this case DRM Mafiaa is going to consider using GRUB to
do this. Also, projects like SELinux can then be used to lock down
your computer even further, but somehow we don't see Richard Stallman
battling SELinux folks.

Maybe we can just rename TPM to 'Secure Key Storage'?


