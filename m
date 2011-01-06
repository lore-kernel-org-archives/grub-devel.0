Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Paqpo-00009y-PJ
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 09:29:00 -0500
Received: from [140.186.70.92] (port=52265 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Paqpj-0008Sf-Ix
	for grub-devel@gnu.org; Thu, 06 Jan 2011 09:28:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1Paqp3-00030E-Et
	for grub-devel@gnu.org; Thu, 06 Jan 2011 09:28:15 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:59571)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1Paqp3-0002za-BZ
	for grub-devel@gnu.org; Thu, 06 Jan 2011 09:28:13 -0500
Received: by iyj17 with SMTP id 17so16764317iyj.0
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 06:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=/lZMUxyyoqdME5BBYcmDRfoVl2vSyrT2kwDPtsy7DmU=;
	b=C+YW0K2KZ1CSCq0TvhEkFq3WR7i6QBO+4nGHTD/mb93hlW8+jXirZOa1fcwataZRa+
	OyHMhV82UIZU7+3ANjWkEO1kavZ5btRng43q921btM8Zh4vwhk89vgi+1OEOnPOHIRKW
	6S5C/SM8xoO9iIdqVsEajutHGJbL/OkDaF+yY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=SygdySxOeMXBrmJOhZr/2ZLhLQYr3vvpIZ/YaldxMtQtNH+zQjTJWfYpd7vrYHOmun
	4+RVdgDhgxyDY0BZ/ILKpgV8J6pnFGHBH5eeePM6RWI585RyyVjmTyOk23Zp3NEwo1xs
	YoFA5QH/W81Z+RU1zdlD2JTDXsutEjkQd5bSg=
Received: by 10.42.217.68 with SMTP id hl4mr2622205icb.181.1294324091664; Thu,
	06 Jan 2011 06:28:11 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.173.68 with HTTP; Thu, 6 Jan 2011 06:27:51 -0800 (PST)
In-Reply-To: <4D24A00C.1010100@Dell.com>
References: <4D24A00C.1010100@Dell.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Thu, 6 Jan 2011 19:57:51 +0530
Message-ID: <AANLkTik=OJAAFJ9-90ZyRZknDJN2aytn6kn=KL2geQ5F@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Explicitly build msdos partition support into EFI
	executables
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
X-List-Received-Date: Thu, 06 Jan 2011 14:28:59 -0000

On Wed, Jan 5, 2011 at 22:15, Mario Limonciello
<Mario_Limonciello@dell.com> wrote:
> Hi:
>
> Currently EFI executables don't include part_msdos or vfat support by
> default.=C2=A0 This means that EFI executables can only be launched direc=
tly from
> ISO9660 filesystems.=C2=A0 The attached patch explicitly adds part_msdos =
and vfat
> so that the rest of the GRUB files can be found on other devices, such as
> USB keys.
>
part_gpt should also be included (after all GPT is part of UEFI spec).
> Thanks,
>
> --
> Mario Limonciello
> Linux Engineer
> Dell | OS Engineering
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

- Keshav

