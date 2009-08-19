Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdoaC-00072O-Q3
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 13:04:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdoaB-00071W-F6
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:04:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdoa8-00071D-0A
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:04:19 -0400
Received: from [199.232.76.173] (port=55078 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdoa7-00071A-QP
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:04:15 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:47232)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mdoa7-0002W1-7F
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:04:15 -0400
Received: by fxm26 with SMTP id 26so3606685fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 10:04:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=EuN8stsJmRhRNm0n9SNrPsy4VzqD2UBb09JNqu3cui8=;
	b=yGLkX8xj10LKVGR4mQl2+yhI4cl+61J7mL7mCHQsC9FovZ4UWmw/ZLnIoUv5RsQNXg
	0AjGZv1pVkOFlR+HaekXtHh0UzKLJrUHIekQC0yDvkiykWQds+zCeHCJ1JhxRcwy74Lb
	gzHRwLPXjDTvbQgdwNAOx3JYrl1Uirg77+gNU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=sblXl1qCcVlAhBvWUvOHqSIDVfGMP1oBo7QrPR4o/hqul2Te/vPnWWoWM7Vdyg/T3P
	4Nf3G4N0XwtHItwAV4/p6rMM239Tf1W7FelxwMRK86YSQAUZeTx5HJtQW6nyiFHgSGGj
	56SVcQ+IcAxFg/kVTAi3l/FXW8m8ZnOaR4V74=
MIME-Version: 1.0
Received: by 10.204.34.197 with SMTP id m5mr5075371bkd.106.1250701453745; Wed, 
	19 Aug 2009 10:04:13 -0700 (PDT)
In-Reply-To: <4A8C2970.5070200@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr> <4A8C2970.5070200@duboucher.eu>
Date: Wed, 19 Aug 2009 19:04:13 +0200
Message-ID: <d7ead6de0908191004o5b9ba94ia05319d81f1208a8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Wed, 19 Aug 2009 17:04:19 -0000

>> 2) Ethical Aspects
>> ==================
>>
> Every technology has its evil uses, so does TPM. However, there's a very
> large gap between currently implemented solutions and what you suggest.
How can you know this? I met persons who say that it's very difficult
to mount a PKI infrastructure to make remote attestation.  would have
agreed if remote attestation would be a corner case of something and
if there was no coordination between TPMs. But none of this holds
true. Additionally some manufacturers even say explicitly that the key
is "approved" and if you reset your TPM your key will be "unaproved"
which implies that some kind of such infrastructure exists.
> Of course, someone may use TPM in a software suite that completly lock
> down your computer. However, I don't think that it's the TPM's fault;
> its just a technology.
Handcuffs are just a technology too but you probably wouldn't disagree
if I say that they are the opposite of freedom.
> I would rather consider it's the fault of
> countries with laws that tolerates these behaviours ...
Money makes goverments blind.
>
> The goal of TPM is to be used in broader security schemes. Its use is
> only to make sure that the integrity of the system was preserved. This
> would prevent an attacker from inserting a stealth PCI device which can
> leaks data using SMM.
>
Please ellaborate. Who is the attacker? What is he after in someone
else's computer? Obviously he isn't after hardware components. If he's
after the data then the owner of data should encrypt is with a decent
password.
> As an ending note, I am much more less confident in Intel's processor
> microcode that is patented than in a chip I can deactivate and live
> without it.
>
Intel microcode is an issue too but it's not hte one which is
discussed right now
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.9 (MingW32)
> Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org
>
> iEYEARECAAYFAkqMKXAACgkQBV7eXqefhqgLiwCgnQf3/vAS05SaFQhFm8op44y7
> 9+oAoIzZouLxPa16A2d+L8VTFNPlZit6
> =zq07
> -----END PGP SIGNATURE-----
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


