Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdqj3-0004I0-1Y
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 15:21:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdqj0-0004HH-F1
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:21:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdqiz-0004Gs-Il
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:21:34 -0400
Received: from [199.232.76.173] (port=40080 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdqiz-0004Gm-Au
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:21:33 -0400
Received: from mx20.gnu.org ([199.232.41.8]:64494)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hramrach@gmail.com>) id 1Mdqiy-0003cw-R7
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:21:33 -0400
Received: from fg-out-1718.google.com ([72.14.220.157])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mdqix-0003vr-BS
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:21:31 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1054714fge.7
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 12:21:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=WYwcmCIJFs9/ncQwOFVNNh0Xj6VVkhsvMhTUYe2fV64=;
	b=BxLUdOlsfxAMvAcDWPYxd/RFKHTko3eXhgy+rAp1g4sWQWz3DJanG5P4JsaIa/illt
	2cdHDvvxWuPGVLRYy5JSg9o26gJeX2DDJmTdVwGGtbyUEmqj+XwiWOjrSOlt1SBOmady
	oUkyac8UK20K0sJ7yZm7a94t8O1QJ2V9uSI4k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=JQnz/4h6zj6Ivgpfxe2UeTf9K3v93U7xxLHTYVmW6eV9gn+nmeAUf1gleDn6UHf3zE
	MtRSE2B+LQ3FHfuMJXJuoCFumgl+HqQl5ijkqx+96lTar4DlnaB6YJp9ijkzy0x5+yRn
	ItMyNRCsdHva7JSpg57jnWjcVtwaMiIYfLMGw=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.238.30 with SMTP id l30mr4404537fgh.75.1250709688569; Wed, 
	19 Aug 2009 12:21:28 -0700 (PDT)
In-Reply-To: <d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
References: <4A8BDB5B.5000407@labri.fr> <4A8C2970.5070200@duboucher.eu>
	<d7ead6de0908191004o5b9ba94ia05319d81f1208a8@mail.gmail.com>
	<4A8C40CB.5020209@duboucher.eu>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
Date: Wed, 19 Aug 2009 21:21:28 +0200
X-Google-Sender-Auth: 0f0b5827bee80130
Message-ID: <a5d587fb0908191221q119890fbr7d3bd904d0036411@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 19:21:36 -0000

2009/8/19 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Wed, Aug 19, 2009 at 8:13 PM, Duboucher Thomas<thomas@duboucher.eu> wr=
ote:
>> -----BEGIN PGP SIGNED MESSAGE-----
>> Hash: SHA1
>>
>> Vladimir 'phcoder' Serbinenko a =C3=A9crit :
>>>>> 2) Ethical Aspects
>>>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>>>
>>>> Every technology has its evil uses, so does TPM. However, there's a ve=
ry
>>>> large gap between currently implemented solutions and what you suggest=
.
>>> How can you know this? I met persons who say that it's very difficult
>>> to mount a PKI infrastructure to make remote attestation. =C2=A0would h=
ave
>>> agreed if remote attestation would be a corner case of something and
>>> if there was no coordination between TPMs. But none of this holds
>>> true. Additionally some manufacturers even say explicitly that the key
>>> is "approved" and if you reset your TPM your key will be "unaproved"
>>> which implies that some kind of such infrastructure exists.
>> What key are you talking? The Endorsment Key Pair? Those are bound to
>> the TPM (and so the platform). They may only be used for AIK generation
>> and ownership. The result is that you can trust the medium you use to
>> exchange private data with the tpm after taking control of it (using
>> HMACs). Of course, if you reset the EKP, then the TPM is marked as
>> unsecure (would you trust a website if its certificate has changed? oO).
> But why does a third instance (manufacturer) need to trust my key?
> Only one: he wants a control.
>> Also, most of the time, the reset operation is disabled by the TPME.
> This is a problem (again): you can't make TPM to behave like you want.
>> It _can't_ be used for other operations iirc.
> Checking you use windows?
>>
>>>> Of course, someone may use TPM in a software suite that completly lock
>>>> down your computer. However, I don't think that it's the TPM's fault;
>>>> its just a technology.
>>> Handcuffs are just a technology too but you probably wouldn't disagree
>>> if I say that they are the opposite of freedom.
>> Hmmm, handcuffs :)
>> I don't think we are in a good direction, since you use different
>> schemes to protect material and immaterial property. I don't disagree
>> the fact that they are the opposite of freedom, but I won't personnaly
>> count this as an argument.
>>
> The argument was "TPM aren't opposite of freedom".
>>
>>>> The goal of TPM is to be used in broader security schemes. Its use is
>>>> only to make sure that the integrity of the system was preserved. This
>>>> would prevent an attacker from inserting a stealth PCI device which ca=
n
>>>> leaks data using SMM.
>>>>
>>> Please ellaborate. Who is the attacker? What is he after in someone
>>> else's computer? Obviously he isn't after hardware components. If he's
>>> after the data then the owner of data should encrypt is with a decent
>>> password.
>> The attacker is someone that wants to steal a secret from you (and not
>> the computer, the TPM is useless in this case). Imagine you have an
>> unbreakable password (that requires a lot of imagination). The attacker
>> will simply modify for example your bootloader with something like
>> Stoned. However, if you use a shared secret and the TPM is part of share
>> process (that means the integrity of your computer is part of the key
>> retrieval process), then this attack will simply fail.
> Why wouldn't he connect a hardware keylogger (price about $100,
> reusable) or change keyboard firmware. Neither is detectable by TPM.
>> I was talking about trust. Who and what can you trust? A closed-source
>> software?
> No
>> A black box? Your local cyber-caf=C3=A9?
> No
>> Do you trust a TPM in being a part of a chain of trust?
> No
>>
>> I completly agree with the fact that we must be vigilant. TPM is another
>> brick that can be used in any cryptographic applications (like CSS).
>> However, I truly think that simply disregarding it is a mistake: It is
>> an incredible tool in hardened software.
> I don't believe it to be wonderful in anything except giving
> impression of security. Increase of $100 is a gain but if your data is
> worth less than that your laptop will be stolen for hardware and not
> data.
> If this measure didn't come with the risk of losing freedom I would be
> for its inclusion but with warnings in manual that it provides no real
> security (I wouldn't have spend time coding it though, neither would I
> have used it). But considering the price (freedom) I reject it.
> You lose the freedom the moment when you go in prison cell and someone
> is able to close it regardless whether he actualy closes it or not -
> he has you at his mercy.
>

These TPM discussions are .. interesting.

I have a challenge for people who want TPM support:

Tell me one technical benefit of TPM over coreboot.

The disadvantage is obvious: TPM was designed for DRM schemes. However
hard these might be to implement in practice it's what they had in
mind when designing the TPM chips. When you reset the internal key of
the TPM you can still trust the chip because you can verify that next
time is still the same - nobody has reset it again. But the media and
other IP vendors using DRM schemes would only trust the manufacturer's
key. If it was not designed for DRM the device would come blank and
you would generate a key when you first use the device. This is how
many USB/SmartCard/1wire/.. devices work with the additional benefit
that you can easily remove them from the system when it is not in use
for additional protection.

So coreboot+removable crypto device >> TPM in my book.

Remember that it's the CPU what runs your system, not the TPM so you
still rely on BIOS to do the right thing while initializing the TPM.

Thanks

Michal


