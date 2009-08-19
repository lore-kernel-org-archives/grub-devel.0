Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdq2V-0003zC-Ii
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 14:37:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdq2T-0003yW-6f
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:37:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdq2O-0003wk-Hi
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:37:36 -0400
Received: from [199.232.76.173] (port=55904 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdq2O-0003wg-EB
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:37:32 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:36787)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mdq2N-0001Bk-To
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:37:32 -0400
Received: by bwz22 with SMTP id 22so4195616bwz.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 11:37:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=BcBy9zmmPllZ0YzRFAT8Wfa8jzI4456RXhi8KSBJ0B0=;
	b=hgsJv6xKOnUSNx9z2FsekL5k3JFDSdcZ4cPA8lbWk/fDFVj3lmYQ+OazN1YylVdeIG
	EVEJwifUpI5kQgL8CtvShumNFy6GVEEx86RTit3zV19F5SJ9oCV6r1GM2ZAnOg861xhK
	WeuMe9h592YuI9eyd9OGfIN8mmSJISnUBI58M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=L+adI6uOSC2lhctUGJARrWOM1Dha9iNGOYXSkA0oOq0m8i0B0Q4LmDJY30D4uMlyCN
	q2TAUPWpbZVNUR8P3rH1jJ7wn8veTZojQ1ObBDlZ9541+8qLYqcfhPB+dauy4riYKjdI
	FKTwK3al8lYZrDSb5vy60zfpY2fVETikdwXzk=
MIME-Version: 1.0
Received: by 10.204.160.90 with SMTP id m26mr828015bkx.63.1250707049870; Wed, 
	19 Aug 2009 11:37:29 -0700 (PDT)
In-Reply-To: <4A8C40CB.5020209@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr> <4A8C2970.5070200@duboucher.eu>
	<d7ead6de0908191004o5b9ba94ia05319d81f1208a8@mail.gmail.com>
	<4A8C40CB.5020209@duboucher.eu>
Date: Wed, 19 Aug 2009 20:37:29 +0200
Message-ID: <d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 19 Aug 2009 18:37:37 -0000

On Wed, Aug 19, 2009 at 8:13 PM, Duboucher Thomas<thomas@duboucher.eu> wrot=
e:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> Vladimir 'phcoder' Serbinenko a =E9crit :
>>>> 2) Ethical Aspects
>>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>>
>>> Every technology has its evil uses, so does TPM. However, there's a ver=
y
>>> large gap between currently implemented solutions and what you suggest.
>> How can you know this? I met persons who say that it's very difficult
>> to mount a PKI infrastructure to make remote attestation. =A0would have
>> agreed if remote attestation would be a corner case of something and
>> if there was no coordination between TPMs. But none of this holds
>> true. Additionally some manufacturers even say explicitly that the key
>> is "approved" and if you reset your TPM your key will be "unaproved"
>> which implies that some kind of such infrastructure exists.
> What key are you talking? The Endorsment Key Pair? Those are bound to
> the TPM (and so the platform). They may only be used for AIK generation
> and ownership. The result is that you can trust the medium you use to
> exchange private data with the tpm after taking control of it (using
> HMACs). Of course, if you reset the EKP, then the TPM is marked as
> unsecure (would you trust a website if its certificate has changed? oO).
But why does a third instance (manufacturer) need to trust my key?
Only one: he wants a control.
> Also, most of the time, the reset operation is disabled by the TPME.
This is a problem (again): you can't make TPM to behave like you want.
> It _can't_ be used for other operations iirc.
Checking you use windows?
>
>>> Of course, someone may use TPM in a software suite that completly lock
>>> down your computer. However, I don't think that it's the TPM's fault;
>>> its just a technology.
>> Handcuffs are just a technology too but you probably wouldn't disagree
>> if I say that they are the opposite of freedom.
> Hmmm, handcuffs :)
> I don't think we are in a good direction, since you use different
> schemes to protect material and immaterial property. I don't disagree
> the fact that they are the opposite of freedom, but I won't personnaly
> count this as an argument.
>
The argument was "TPM aren't opposite of freedom".
>
>>> The goal of TPM is to be used in broader security schemes. Its use is
>>> only to make sure that the integrity of the system was preserved. This
>>> would prevent an attacker from inserting a stealth PCI device which can
>>> leaks data using SMM.
>>>
>> Please ellaborate. Who is the attacker? What is he after in someone
>> else's computer? Obviously he isn't after hardware components. If he's
>> after the data then the owner of data should encrypt is with a decent
>> password.
> The attacker is someone that wants to steal a secret from you (and not
> the computer, the TPM is useless in this case). Imagine you have an
> unbreakable password (that requires a lot of imagination). The attacker
> will simply modify for example your bootloader with something like
> Stoned. However, if you use a shared secret and the TPM is part of share
> process (that means the integrity of your computer is part of the key
> retrieval process), then this attack will simply fail.
Why wouldn't he connect a hardware keylogger (price about $100,
reusable) or change keyboard firmware. Neither is detectable by TPM.
> I was talking about trust. Who and what can you trust? A closed-source
> software?
No
> A black box? Your local cyber-caf=E9?
No
> Do you trust a TPM in being a part of a chain of trust?
No
>
> I completly agree with the fact that we must be vigilant. TPM is another
> brick that can be used in any cryptographic applications (like CSS).
> However, I truly think that simply disregarding it is a mistake: It is
> an incredible tool in hardened software.
I don't believe it to be wonderful in anything except giving
impression of security. Increase of $100 is a gain but if your data is
worth less than that your laptop will be stolen for hardware and not
data.
If this measure didn't come with the risk of losing freedom I would be
for its inclusion but with warnings in manual that it provides no real
security (I wouldn't have spend time coding it though, neither would I
have used it). But considering the price (freedom) I reject it.
You lose the freedom the moment when you go in prison cell and someone
is able to close it regardless whether he actualy closes it or not -
he has you at his mercy.

--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


