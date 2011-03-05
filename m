Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PvsNv-0008IU-1t
	for mharc-grub-devel@gnu.org; Sat, 05 Mar 2011 09:23:07 -0500
Received: from [140.186.70.92] (port=53730 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PvsNn-0008H9-S1
	for grub-devel@gnu.org; Sat, 05 Mar 2011 09:23:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1PvsNj-0008N1-1s
	for grub-devel@gnu.org; Sat, 05 Mar 2011 09:22:59 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:45920)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <famcool@gmail.com>) id 1PvsNi-0008Mu-V2
	for grub-devel@gnu.org; Sat, 05 Mar 2011 09:22:55 -0500
Received: by iwl42 with SMTP id 42so3671845iwl.0
	for <grub-devel@gnu.org>; Sat, 05 Mar 2011 06:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=wuAkTud1sNRtg5k4FUfH2S/KRQNWO7ODjFNfh3fB9+k=;
	b=OhwbMh0pf6DJfc9vOPvaLxNvgNpzZqFqRXfecZgtPl/lKB7WFU4fbEf2Yi9P3pZQXi
	tf/fGAML4ZxudFcp1D10zQ2p7/u6bV3FFTwjSB4ZPa+Y18aqNqezmrDJ8A06fafUiGzb
	KHOf1mDhd3LXyXMn83Gz97vLbCCnWC4qiViZY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=oqfLmh497807T0jpFWPavlV/CDdBSg48L123Cq1ZbBO5ErNHSbj3lzBC07/uBK5aWN
	eviJf8pWNfKZsfgYBKQLISoTm0L+UiMjN8m5sSGAf84lptNjY+XONw/6AiLgHHZFQjcp
	wwGCFbacPs/0YOKCgG4qpWOQnTla0gqS+8Jao=
Received: by 10.42.169.138 with SMTP id b10mr2291786icz.223.1299334974044;
	Sat, 05 Mar 2011 06:22:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.164.199 with HTTP; Sat, 5 Mar 2011 06:22:34 -0800 (PST)
In-Reply-To: <506451df.148b8.12e7f0637c7.Coremail.zhaowei1334@163.com>
References: <506451df.148b8.12e7f0637c7.Coremail.zhaowei1334@163.com>
From: Feiran Zheng <famcool@gmail.com>
Date: Sat, 5 Mar 2011 22:22:34 +0800
Message-ID: <AANLkTi=0CzuXz9O_KZdk5t7NB+j0PLNYd-MvY5cxj9hw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Subject: Re: How To Install Grub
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
X-List-Received-Date: Sat, 05 Mar 2011 14:23:05 -0000

Bison is a compiler that is needed to compile grub, you need to
install it first, either via your system's package management system
or compile from source.

See [1] for more info on how to install Bison. You'll probably also
need other packages required by GRUB, please check README file in GRUB
source.

[1] http://www.gnu.org/software/bison/

=E5=9C=A8 2011=E5=B9=B43=E6=9C=884=E6=97=A5 =E4=B8=8B=E5=8D=8812:00=EF=BC=
=8C=E8=B5=B5=E4=BC=9F <zhaowei1334@163.com> =E5=86=99=E9=81=93=EF=BC=9A
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hello, We meet a truble that install grub:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 configure: error: bison is not found ,=
if you are free
> ,please solve the problem thank you
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Best regards!
Fam Zheng

