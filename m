Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TOQXP-0004w4-0p
	for mharc-grub-devel@gnu.org; Wed, 17 Oct 2012 06:07:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50000)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TOQXH-0004s5-Kt
	for grub-devel@gnu.org; Wed, 17 Oct 2012 06:07:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TOQX8-00073q-HL
	for grub-devel@gnu.org; Wed, 17 Oct 2012 06:07:35 -0400
Received: from mail-vc0-f169.google.com ([209.85.220.169]:48220)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TOQX8-00073k-DG
	for grub-devel@gnu.org; Wed, 17 Oct 2012 06:07:26 -0400
Received: by mail-vc0-f169.google.com with SMTP id fl17so9023475vcb.0
	for <grub-devel@gnu.org>; Wed, 17 Oct 2012 03:07:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cNd5IqpFASRMaw52AE0RH1ez0bgyGyCmvRpqw9t8gOM=;
	b=coIKarqKRNjdjFDBxbGa9C/W4Oj8SKWvQ7LmocwSCXgXyMKxmKyvo5p+R/afvZ6ARk
	1ns0KyP1NXLhhlzKgiqe7m0eo2dRJHJJoS3KT+Aovo4k/1lzi0NabNAt7wtKFqsBC/hL
	dfPdtbH0CETjI59pB2rDQNa0ThaBDLMl74WH+anvId5XjFnn3yVtWiAgzADBb2eA2Jq4
	8xEnK9fNAuXWxznvEP0KRtKnWKbISmUrGPMRWxd/TQpM3t/5V1XxAhhIm9+i8wW5EQK/
	noFg8vvWoWXkGtvCrdY9WSPG9M/xLLby/BeFLlQwZEyUIUsKTcCjYHZCsIgyVz0q14bD
	1GIA==
MIME-Version: 1.0
Received: by 10.58.18.239 with SMTP id z15mr10273642ved.27.1350468445702; Wed,
	17 Oct 2012 03:07:25 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.220.189.133 with HTTP; Wed, 17 Oct 2012 03:07:25 -0700 (PDT)
In-Reply-To: <1350441981.2842.20.camel@opensuse.site>
References: <1350406272.2842.17.camel@opensuse.site>
	<1350441981.2842.20.camel@opensuse.site>
Date: Wed, 17 Oct 2012 18:07:25 +0800
X-Google-Sender-Auth: EoM2WupgBX8VJNTBZrguQVRVVrI
Message-ID: <CAOx4COUaEW3DGaB-EOLJj7NFi52e4740VobYWmYHsS4SZapC3A@mail.gmail.com>
Subject: Re: GRUB2 msdos logical partition numbering mismatch with Linux
	partitions
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Wed, 17 Oct 2012 10:07:41 -0000

2012/10/17 Andrey Borzenkov <arvidjaar@gmail.com>:
> =F7 =F7=D4., 16/10/2012 =D7 20:51 +0400, Andrey Borzenkov =D0=C9=DB=C5=D4=
:
>> It appears that in case of logical partitions GRUB2 counts each "glue"
>> entry (that points to the next EBR) as fully fledged partition which
>> results in
>>
>> bor@opensuse:~/src/grub> sudo /usr/sbin/grub2-probe -t drive
>> -d /dev/sda8
>> (hd0,msdos11)
>>
>
> Sorry, ignore that. It was caused by local distribution patch. I had to
> check better.

Probably the patch allowing embedding on extended partition is the
culprit. It's only in openSUSE.

http://www.mail-archive.com/grub-devel@gnu.org/msg18893.html

Regards,
Michael

>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

