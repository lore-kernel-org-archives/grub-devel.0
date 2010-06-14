Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OO9W7-00039Z-NT
	for mharc-grub-devel@gnu.org; Mon, 14 Jun 2010 09:15:55 -0400
Received: from [140.186.70.92] (port=52072 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OO9W4-00032m-9T
	for grub-devel@gnu.org; Mon, 14 Jun 2010 09:15:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OO9O5-0008UP-31
	for grub-devel@gnu.org; Mon, 14 Jun 2010 09:07:41 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:63936)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OO9O5-0008UG-0t
	for grub-devel@gnu.org; Mon, 14 Jun 2010 09:07:37 -0400
Received: by qyk4 with SMTP id 4so249301qyk.0
	for <grub-devel@gnu.org>; Mon, 14 Jun 2010 06:07:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=BUt4Pjmd58mBnjgZmUgQx5VrgzP3nldjrd+iqiY/k98=;
	b=r1IBCe0GCoukomr/FZykLfnegMSriEUWbbdm7AzTydJA3LqoymW527OIonAeOWkRIc
	joinl8l7i82be1EKPVCWBGyrlzhOFmRbggAD7R2PBmKrijQzZ1Xw88lpOwr5kSp6snJ9
	sX31JdX/P4P9wiSXlu7hnukqbcPyqopPoKinY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=VWmuzuOxnhjdUplwRUc8QJIie+vhQS1qtV6arhuW5sMXaz3vCMude6TfLpbKjb8CJ7
	WioRD1OlVWl5LhYQ7FrsaTL4ru+/l53f2XW81+UbZM0LRBkVEPeX9Rc37WD90ILOBaHU
	pFLA0KCBes2GWN37vxqishRHww2MbiZpN+GOI=
MIME-Version: 1.0
Received: by 10.224.64.76 with SMTP id d12mr2171472qai.208.1276520855744; Mon, 
	14 Jun 2010 06:07:35 -0700 (PDT)
Received: by 10.220.175.30 with HTTP; Mon, 14 Jun 2010 06:07:35 -0700 (PDT)
In-Reply-To: <20100614113702.GN21862@riva.ucam.org>
References: <4C0BE2C7.4020407@gmail.com> <4C0D5AAE.6070504@gmail.com>
	<4C13B6A8.7060102@gmail.com> <4C13C33B.4090302@gmail.com>
	<4C15044D.9050608@gmail.com> <20100614113702.GN21862@riva.ucam.org>
Date: Mon, 14 Jun 2010 08:07:35 -0500
Message-ID: <AANLkTinXsnLZJrIZfaFPtt5JmKPwWPoi6cIw5s8do8T3@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Which partitioning schemes should be supported by GRUB?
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
X-List-Received-Date: Mon, 14 Jun 2010 13:15:54 -0000

> I can think of an alternative. =C2=A0We do still need grub_install_dos_pa=
rt
> and grub_install_bsd_part for the multiboot trampoline, which is in
> assembly, so it's difficult to abandon them altogether. =C2=A0However,
> there's no reason we need to use them in make_install_device. =C2=A0How a=
bout
> we invent a way to encode most of the information in string form in
> grub_prefix, while leaving a placeholder for make_install_device to fill
> in the disk? =C2=A0There are 64 bytes available for grub_prefix, which sh=
ould
> be plenty. =C2=A0For example, how about the following (with \0 standing f=
or
> ASCII NUL):
>
> =C2=A0(\0,msdos1,bsd1)/boot/grub
>
> It's then just a matter of spotting the "(\0," sequence and replacing
> the \0 with the drive name. =C2=A0I think this can probably be done using
> less code than the first option above, and all told it feels a bit less
> hacky to me.

Instead of doing string replacement, why not just define a
disk-relative partition format?

Also, the '\0' seems unnecessary.  Is having "(," meaningful in some
way already?


>
>
> What do people prefer?
>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

