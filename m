Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmG73-0003ZA-L4
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 20:05:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmG71-0003Yp-GU
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:05:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmG70-0003YX-9J
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:05:07 -0400
Received: from [199.232.76.173] (port=46435 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmG70-0003YU-4Q
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:05:06 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:39924)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MmG6z-0001D0-HJ
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:05:05 -0400
Received: by fg-out-1718.google.com with SMTP id e21so80160fga.12
	for <grub-devel@gnu.org>; Fri, 11 Sep 2009 17:05:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=rzSAk0MLhPeg14TV+otPriIAQgkogzgJX81pcC+C9sY=;
	b=lGkkHeXO/kW1sLp4Wil4BlWGozx8/rNtuEHirx327vE4Tttp3gd1yeA8ZTm4AKYLKC
	LCiHn5/MyW9xP6ErMZc13CQDRnZ/KLlUOqC96Q7Q8uWJbMddgIe3iJb76hK19IEzce0d
	E4gZPwBQxyMePgSt1nTsWyQbZR2+u8yQE97YM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=CV2WKbjrWp2c/hJzN03rFZM+9f18v+Lzz7JTkXR1iMwJkQzFMoihSdlo0qpPk8cfoS
	IrWbmvOfc50Bun0YmYt9msa/P/bHaId3jnVc7RuUqDgWDZ33yjllPGuQEyOGhFkL5XwC
	hxBOiOSRDeXmFCAIIxgxN/B5wJ3Yn7CE8vAVQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.184.35 with SMTP id h35mr2799203fgf.18.1252713904077; Fri, 
	11 Sep 2009 17:05:04 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.0909111404510.13483@oretfbsg.Jrfg.Fha.PBZ>
References: <4AA7B690.20909@gmail.com> <1252505468.2998.16.camel@fz.local>
	<a5d587fb0909090804o5ea8dcebke002718e1ad1d7d3@mail.gmail.com>
	<alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
	<1252587711.2908.38.camel@fz.local>
	<alpine.GSO.2.00.0909101417010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090911131709.GC7959@thorin>
	<alpine.GSO.2.00.0909111404510.13483@oretfbsg.Jrfg.Fha.PBZ>
Date: Sat, 12 Sep 2009 02:05:04 +0200
X-Google-Sender-Auth: 017b7966d864d871
Message-ID: <a5d587fb0909111705we57a568u65a06e23f0e6e116@mail.gmail.com>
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
X-List-Received-Date: Sat, 12 Sep 2009 00:05:07 -0000

2009/9/11 Seth Goldberg <Seth.Goldberg@sun.com>:
> Hi,
>
> Quoting Robert Millan, who wrote the following on Fri, 11 Sep 2009:
>
>> On Thu, Sep 10, 2009 at 02:17:56PM -0700, Seth Goldberg wrote:
>>>
>>>>> It sounds good. Looks like gPXE should work on EFI.
>>>>>
>>>>> I will try to build an image.
>>>>>
>>>>
>>>> Though that doestn't change that pxe.mod is currently only build for
>>>> i386-pc and nothing else
>>>
>>> =C2=A0Does anyone have any patches that enable PXE on EFI-firmware-base=
d
>>> systems?
>>
>> What we need is firmware-independant support. =C2=A0I can live with the
>> PXE-on-BIOS
>> hack if it's useful, but what we're supposed to have is a driver framewo=
rk
>> like
>> the one in GRUB Legacy, not a stub for each firmware type.
>>
>> Reliing on firmware is problematic, because it's usually proprietary and
>> buggy,
>> we shouldn't do it if it can be avoided.
>
>
> =C2=A0I strongly disagree with you in this specific case. =C2=A0Our exper=
ience in
> Solaris has demonstrated that PXE firmware is surprisingly robust (when t=
he
> right combination of API calls (i.e. those tested by Windows) are used). =
=C2=A0We
> have been successfully using PXE-based firmware for netbooting for many
> years now, and we would like to continue to do so. =C2=A0Maintaining a dr=
iver
> collection for NICs is futile, IMHO. =C2=A0Using the firmware that's ther=
e, and
> that's reliable should be the goal. =C2=A0Not all firmware is our enemy :=
).

Real hardware drivers should provide much better functionality than
PXE (other firmwares may do better, though).

Still using PXE and other firmware as the networking driver allows
driving huge class of devices in the same way (although perhaps not
optimally). Also there will be likely devices that have firmware
drivers but not gPXE/Linux/... drivers.

Thanks

Michal


