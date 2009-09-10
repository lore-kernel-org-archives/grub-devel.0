Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mliw8-0005As-U0
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 08:39:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mliw7-0005AI-Bh
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:39:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mliw6-00059m-7R
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:39:38 -0400
Received: from [199.232.76.173] (port=44054 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mliw5-00059f-V1
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:39:37 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:36701)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mliw5-0000Fz-GY
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:39:37 -0400
Received: by fg-out-1718.google.com with SMTP id 22so32894fge.12
	for <grub-devel@gnu.org>; Thu, 10 Sep 2009 05:39:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=/nqg0e5B4zcNfB9Fn9jdhi2rWZYxa74nmCped6aAksw=;
	b=AVPGMLST7VbKUiNoJ4xlkIAgRzQ8VVx9tcVmzB42rlAwSq4hYU2LsZNZvF4jgcmDb7
	CEulnGbALb/rppVGHMzboB6WUfIM9TwFFz+TUGlDEH9w3j2fIMkAavIpSijLcfdH2v6y
	1eQMz2kA5W7wOHVphyib8jZTjnc0Wz7RpkWIM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=wIeZYSdIMpwuxIvv3KEDW1fXGw5JZxrD2A9SW22V2JdzxLeIrRxqzfUi3FHFd51MN5
	8PP5bgRmvn505PnBQH/SCZWIRZdDYUhRCTFqRi5t2aWyeZdt642ZMBQ1oSBGaCW/w4hm
	gxKikCUXi+C4pxahvxr1vrMy225JeMLNrfzq8=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.10.36 with SMTP id 36mr1115805fgj.61.1252586375682; Thu, 10 
	Sep 2009 05:39:35 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
References: <4AA7B690.20909@gmail.com> <1252505468.2998.16.camel@fz.local>
	<a5d587fb0909090804o5ea8dcebke002718e1ad1d7d3@mail.gmail.com>
	<alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
Date: Thu, 10 Sep 2009 14:39:35 +0200
X-Google-Sender-Auth: 1e2bac4dfe42e239
Message-ID: <a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: PXEgrub development on grub2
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
X-List-Received-Date: Thu, 10 Sep 2009 12:39:39 -0000

2009/9/9 Seth Goldberg <Seth.Goldberg@sun.com>:
>
>
> Quoting Michal Suchanek, who wrote the following on Wed, 9 Sep 2009:
>
>> HEllo
>>
>> 2009/9/9 Felix Zielcke <fzielcke@z-51.de>:
>>>
>>> Am Mittwoch, den 09.09.2009, 17:07 +0300 schrieb Lars Nooden:
>>>>
>>>> I see that all new work is on Grub2. =C2=A0What timeline is there for
>>>> bringing the pxegrub functionality forward to grub2 from legacy grub?
>>>>
>>>> Regards
>>>> -Lars
>>>>
>>>
>>> I don't know what pxegrub can do, but GRUB 2 has PXE support:
>>> http://grub.enbug.org/PXEBOOT
>>>
>>
>> This would suffice for reading config and/or default from tftp so the
>> boot selection can be changed remotely on systems that have PXE.
>>
>> Is it possible to do something similar on systems that do not have PXE
>> (ie systems without PXE BIOS or Apple EFI)?
>
> =C2=A0Have you looked at gPXE? http://etherboot.org/wiki/index.php
>

It sounds good. Looks like gPXE should work on EFI.

I will try to build an image.

Thanks

Michal


