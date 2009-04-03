Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpbmB-0005oc-7g
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 01:17:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lpbm9-0005mF-45
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:17:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lpbm6-0005jf-AB
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:17:07 -0400
Received: from [199.232.76.173] (port=53840 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lpbm6-0005jR-0K
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:17:06 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:14087)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1Lpbm5-00059P-M7
	for grub-devel@gnu.org; Fri, 03 Apr 2009 01:17:05 -0400
Received: by fg-out-1718.google.com with SMTP id 19so434499fgg.7
	for <grub-devel@gnu.org>; Thu, 02 Apr 2009 22:17:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=8B1RYJ8WA5hrZ8BdS8nXPOSlfF5wgGuHtWqtwQskLeQ=;
	b=Wo5MtAF2/G28iInywKcCaZbY1I+akymFyhxFgRN/tVNG1CU0xrXEQyZ4IpetMEsI4A
	zos+pmqDwHmXix4hMs5r560NtQ3LfrphN0yaLQ72cwu5aHQu6TJusC6WzoESSk+wCpbj
	BA7srayoLxf6P7IkgdCOJkfwj7ONK+OyJSGxI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ABylOnTqpjnNNr4uKYHkpsdipVj1xjib1dniQ/ytlWDHjqZALxMLuY4d3tmRhMM9cH
	gviIiZvSYGNPLxQR4X2DDdx9+4xTTjc8HD9FXmKVJZB3rzWQshRBgJWHutIQ70ma2mhD
	SMYaLZMLyoeRHk4Q89fzue7OnPEymzXxwniPY=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.89.20 with SMTP id m20mr656662fgb.71.1238735824296; Thu, 02 
	Apr 2009 22:17:04 -0700 (PDT)
In-Reply-To: <49D59588.30205@earthlink.net>
References: <49D52767.4050603@earthlink.net> <1238710774.10732.16.camel@mj>
	<49D59588.30205@earthlink.net>
Date: Fri, 3 Apr 2009 07:17:04 +0200
X-Google-Sender-Auth: 3f1a959a94b89679
Message-ID: <acc911d90904022217u3490cdb0g9d3143e08f697ba5@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 svn2059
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
X-List-Received-Date: Fri, 03 Apr 2009 05:17:09 -0000

Hey, just a wild guess, but I think boot.mod got dropped and the boot
command is now included in minicmd.mod
So maybe your build script needs to be adjusted for that, to copy that
one to the right place? Not familiar with grub2 booting on i386/bios
though anymore, so just a guess.

On Fri, Apr 3, 2009 at 6:50 AM, BandiPat <magicpage91@earthlink.net> wrote:
> Pavel Roskin wrote:
>
>>> What happened?
>>
>> GRUB cannot find some module, probably "minicmd". =A0Please post the
>> output of "ls" and "set". =A0Perhaps "prefix" points to an undetected
>> device.
>
> =3D=3D=3D=3D=3D=3D=3D
> Just recompiled Grub2-svn2059 with some changes, I thought might have bee=
n
> causing my particular problem, but it still will not work. =A0Here are th=
e
> results of the above question.
>
> ls
> (hd0) (hd0,1) (hd0,2) (hd0,3) (hd0,4) (fd0)
>
> set
> root=3Dhd0,2
>
> lsmod
> pc =A0 1
> ext2 =A01 =A0 =A0 =A0 =A0fshelp
> fshelp 2
> biosdisk =A01
>
> Hope that helps. =A0Need any further info, hardware, etc. please let me k=
now.
>
> Pat
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


