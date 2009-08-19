Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdpTI-0006gZ-JH
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 14:01:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdpTF-0006fx-RC
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:01:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdpTB-0006dd-8R
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:01:13 -0400
Received: from [199.232.76.173] (port=52827 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdpTB-0006da-5D
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:01:09 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:35160)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdpTA-00045H-Ff
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:01:08 -0400
Received: by fxm26 with SMTP id 26so3643702fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 11:01:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=huiCJjgNf0XxcpBG+zf4V6NolKFZ8czhYrYpmqBN5LM=;
	b=gS4guOMalqYc88ZKocDfTJL9ee6WjWeCg91VnfwnIJre3RCpqxpB5xiiPV9ZVRMWB+
	HlWNmZmdIzfXtGOvy6mxAgZA8KMDmJ1kYUr9FWA4Gz7x9EW+d1Va8nGsXv9OWNxGcUb1
	4USEYuQ5qmWfVP9kzbCdmzWhVKeiYANlpReOo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rY8j5StdEVO6XLhDrrcWGlG7cl5k+xcPLsgLWNuRAmwGRHXyJyE9qLnvyRTVRq0qL+
	wommc2ZJTZtc7/KI21PV869ly5r/daqy6hcGUgTaxejiiCLDJJNCn9OEGSFv2etEYvFf
	ePqoKViQwSyifXn3ri5iCqBpCJNAlwROnRH6k=
MIME-Version: 1.0
Received: by 10.204.30.195 with SMTP id v3mr5150908bkc.46.1250704866164; Wed, 
	19 Aug 2009 11:01:06 -0700 (PDT)
In-Reply-To: <4A8C3577.2060104@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
	<4A8C3577.2060104@duboucher.eu>
Date: Wed, 19 Aug 2009 20:01:06 +0200
Message-ID: <d7ead6de0908191101t2960f683lf960673228263378@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 Aug 2009 18:01:14 -0000

> I can imagine a world with computers you can access from free and from
> whom you can boot with your USB pen-drive (or trust the installed OS, or
> whatever you want). But this world is still far away from here ... :|
TPM doesn't protect your computer from being stolen and HD wiped.
>> replace your computer's BIOS (they can use a standard chip rather than a
>> horrible hack discovered by black hats)... This choice might be a good
>> one to use in airplane cockpits.
> No! No! No! and No! Coreboot is not an CRTM, and then you can't speak
> about chain of trust if you are starting it with Coreboot ... It is
> already very difficult to consider the TPM as a CRTM since there are
> design flaws.
Yes! Yes! Yes! Yes! Yes! Yes! Yes! Yes! Yes! Yes! Yes! Yes! Yes! Yes!
Yes! Yes! Yes! Yes!
Coreboot is perfect for my use for *****.
Did I bring any argument in last 2 lines?
> Also, you are not owning a computer by using a chain of trust. You are
> only sure that the software you trust on your computer haven't been
> tampered. And you can keep trusting them, even if they have a backdoor
> you weren't aware of! ;)
>
That's what open source is here for. You just said it yourself that
you can easier trust open source than closed source and TPM doesn't
change that.

>> - Lock down via proprietary crypto chip (TPM). =A0Different software can
>> happen if "attacker" figured out how to break into your TPM, which is
>> actually quite possibly easier, not harder, than replacing hardware
>> because the TPMs are closed systems that don't disclose their design and
>> flaws...
> Wow! Software hacked TPM? Software breaking into TPM? I must be missing
> something. :|
It's possible that using some kind of obscure power control sequence
you can reset tpm to its boot state and then nicely ask it to do
whatever you want.
> Every technology has its design and its implementation, and also its
> design flaws and implementation flaws. Remember Debian and OpenSSL.
> Well, if a chip has a design flaw, it is more expensive to change it;
> however, people that will truly require it will also be able to. ;)
>
TPM claims to e.g. protect your hd encryption keys. But what a hacker
would do is to boot computer, wait that it retrieves the keys and then
execute cold boot attack (in most cases it's enough to just cool RAM
down and reboot with a USB key which will dump the memory). I don't
spend my time on implementing a "security" which increases hacking
cost by $15, claims to be unbreakable and can be used for evil
purposes (in which case it's more difficult to crack)
>> attestation, flawed, as soon as your RAM becomes unpredictable. =A0Not i=
n
>> a convenient way, but it should definitely be possible..) =A0Also, none =
of
>> the airplane arguments really apply to small, non-life-critical systems.
> Airplane manufacter aren't using ordinary computer ...
So what?
Example stays an interesting one and their computers probably have
some kind of protection.
> This chain of trust is useful for people that have to work with a
> computer and data in an untrusted environnement, and that's how and what
> it was designed for.
Then this design is fundamentaly flawed. You just can't trust hardware
in untrusted environment.
Claiming to achieve impossible is an advantage proprietary security
suites have over free ones.

--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


