Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLr5d-00022F-4B
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 01:11:05 -0400
Received: from [140.186.70.92] (port=46478 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLr5Z-000227-UZ
	for grub-devel@gnu.org; Tue, 08 Jun 2010 01:11:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OLr5Y-00077z-Dw
	for grub-devel@gnu.org; Tue, 08 Jun 2010 01:11:01 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:36397)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OLr5Y-00077u-B5
	for grub-devel@gnu.org; Tue, 08 Jun 2010 01:11:00 -0400
Received: by gyg4 with SMTP id 4so3536125gyg.0
	for <grub-devel@gnu.org>; Mon, 07 Jun 2010 22:10:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=76uYQe/HCVfNE6LYfNDvo1n4ysKy0j3hnx0BBcuexmc=;
	b=dPcse4Rib/JMzP/vbbTwaFV+iMO9zJnLI12JQnyj1dukJUJo5HUqcXXt730h6f9w9q
	6FzI1Hv65Z4L2QGfRxFw89mKklkaPzxbhvAYpsCuZ9lnaU0tagnYOv7UqzhPTUWyFh2+
	6Z2HjShpuleNwDLDS0gqAQGPX1yszKf6T721s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=OpXGEtPFbL54ZlpwnFK0EOS/YLeApK3zhQQb6f+1E5Qxb2kTpHB/G8AdPGhsODw+LE
	LUsC8vmNiYGV/51+lRgaAY1VBNAqug0guEyUTsr4ULDJCqvFijovhZ0HNeKmVq2eCJOE
	9qGS9fppnmVO//oTrXAwVU3lykglVjqlBuwlI=
MIME-Version: 1.0
Received: by 10.229.224.199 with SMTP id ip7mr5569046qcb.190.1275973858601; 
	Mon, 07 Jun 2010 22:10:58 -0700 (PDT)
Received: by 10.220.108.129 with HTTP; Mon, 7 Jun 2010 22:10:57 -0700 (PDT)
In-Reply-To: <AANLkTin-I2ZnIy4xS8ksEJj1WrrVm6IGgY6w6Yy9orkb@mail.gmail.com>
References: <u2td019d53c1003310407o107e730fjbdc23d855c4374ed@mail.gmail.com>
	<AANLkTin-I2ZnIy4xS8ksEJj1WrrVm6IGgY6w6Yy9orkb@mail.gmail.com>
Date: Tue, 8 Jun 2010 10:40:57 +0530
Message-ID: <AANLkTimDHEGuEUpDogt3lKY2weiVNm8sG39vAnn9_SBe@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: New build system for GRUB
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
X-List-Received-Date: Tue, 08 Jun 2010 05:11:03 -0000

It seems my mail couldn't be delivered due to patch size.  Please look
at branches/bvk/automake for this patch.


On Tue, Jun 8, 2010 at 10:28 AM, BVK Chaitanya <bvk.groups@gmail.com> wrote=
:
> Hi
>
>
> Attached is the patch for autogen+automake based build system for
> GRUB. =A0It is building successfully on freebsd, cygwin and netbsd
> platforms, but I did not test it for booting yet. =A0If you have time,
> please test it for booting on respective platforms and let me know
> your comments.
>
> Its been pushed into branches/bvk/automake too.
>
>
> thanks,
> --
> bvk.chaitanya
>



--=20
bvk.chaitanya

