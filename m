Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdoq0-0000im-Tz
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 13:20:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdopy-0000iK-RI
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:20:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdopu-0000gt-Ve
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:20:38 -0400
Received: from [199.232.76.173] (port=48542 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdopu-0000gq-QP
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:20:34 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:64767)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mdopu-0005Wz-Al
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:20:34 -0400
Received: by bwz22 with SMTP id 22so4147267bwz.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 10:20:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ieIVW45iQH4kvEIudsxrcLWaTa6OsCp/NwT78mCRA9c=;
	b=YzBwzTcGvCMev1ibAGMzqTlCbxsj61OaigH0q+QfiemNOugs/WtbcVOOh/SaHzGZm6
	06Cge80RCREI7YK6lBfjEuDs2rOvd1BWJk5tv9WFCVGIrn/Clh7oftCSceHtWLbsNMzt
	5bkyk1wdyGJQEASozY3KPCkjKvnAngfzBcJ1Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oLXBcnMQS5GxW3B/QD1P0Kc2urH5WtvBMbs6R2zfivcFtsB6X1myM6NDwC8mqA7hFF
	lHLy39LGApwJPUeQlP/1DdPIc4i13lJAUP3l1Z1VUWNEgv3MnSwPoIfF6cgFnsfNlIZH
	hF5u1WeQKre6vcfHsR0lga1X8u6dvp3dUacSY=
MIME-Version: 1.0
Received: by 10.204.10.6 with SMTP id n6mr5144886bkn.27.1250702432926; Wed, 19 
	Aug 2009 10:20:32 -0700 (PDT)
In-Reply-To: <4A8C1DED.7030501@isaac.cedarswampstudios.org>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
Date: Wed, 19 Aug 2009 19:20:32 +0200
Message-ID: <d7ead6de0908191020x73cd567en10f2fb8c2d3e77a2@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 Aug 2009 17:20:39 -0000

> Technical measures can never decide who, morally, "owns" a computer.
I agree. Anyone who can open the computer can make it do whatever he
wants too. It's possible to increase the cost of such operations by
all kind of obfuscation schemes. If a cost to make a laptop behave for
the thief is bigger than the cost of the laptop noone will steal one.
To achieve this some kind of hardware secret (which needs to be
figured out for operating laptop) or watermarking (or visible
engravings) should be enough, no need for TPM. The last one in this
case is actually of no use - it can replaced with a new chip.
All the software can protect is the data. Just encrypt your data with
your password. Some people say "with TPM I don't need to enter my
password". If you don't want to, buy a small USB stick and put the key
on it and attach it on your keychain. This way you keep the key and
not TPM manufacturer.
> It's why I still have set an unrestricted boot
> option on my computer (without access to my personal-data encryption
> password of course - it's in my head)
I made the same decision.
> *some options:
> - Lock down not very much at all: Let anyone boot a CD, or even log in
> directly as root, or at least replace your hard drive. =A0Allowing only t=
he
> former probably makes you safer from someone lazy grabbing your computer =
out
> of your hands and deleting your files in a stroke of anger; adding some
> time/practicality delay that's still much less than the nuisance of
> replacing hardware can be an okay compromise.

Someone who wants your data to be gone would just destroy the HD.

I mostly agree with the rest of the mail just there is an additional
usecase which is remote booting
> - Lock down via open chain of trust: Coreboot, and so forth, verifying
> signatures. =A0Booting a CD, and removing/modifying/replacing your hard d=
rive,
> neither will allow the computer to boot something different. Different
> software can happen if "attacker" figured out how to physically replace y=
our
> BIOS. =A0This is claiming ownership of your computer for as long as it re=
mains
> your computer (or until someone steals your personal passwords or persona=
l
> crypto-keys). =A0It's open design, but it's worth noticing that by choosi=
ng
> even this, you are still trying to using technical measures to decide who
> owns a computer... it just gets less 1984-esque when someone does decide =
to
> replace your computer's BIOS (they can use a standard chip rather than a
> horrible hack discovered by black hats)... This choice might be a good on=
e
> to use in airplane cockpits.
> - Lock down via proprietary crypto chip (TPM). =A0Different software can
> happen if "attacker" figured out how to break into your TPM, which is
> actually quite possibly easier, not harder, than replacing hardware becau=
se
> the TPMs are closed systems that don't disclose their design and flaws...
> This option is not safe from TPM manufacturers even if it does *seem*
> convenient and secure (considering how many PCs have TPMs these days). =
=A0This
> might be okay for airplanes because -Airplane manufacturers are big enoug=
h
> to negotiate with TPM manufacturers -Airplane control systems had better
> never function as ordinary computers for ordinary people! (-Isolating the
> risks in a smaller chip might be safer from electromagnetic effects; Exce=
pt
> that you don't actually get reliability that way. =A0You can make every
> security measure here, and even TPM remote attestation, flawed, as soon a=
s
> your RAM becomes unpredictable. =A0Not in a convenient way, but it should
> definitely be possible..) =A0Also, none of the airplane arguments really =
apply
> to small, non-life-critical systems. =A0If car manufacturers build PCs in=
to
> the cars for people's enjoyment, the PCs should not be locked down; the
> critical circuits should use separate chips anyway, because it's just bet=
ter
> engineering practice not to rely on a fast multi-purpose computer when yo=
u
> don't have to.
>
> I think, we need to be activists for open (e.g. Coreboot-based) security.
> =A0Fewer of its possible scenarios lead to dystopian circumstances. =A0To=
o many
> people expect and demand a logical chain of security for their computers
> (I'm not one of them, I don't want to lock down my laptop, as above). =A0=
I
> don't know if this chain of security is "useful" in an absolute sense, bu=
t
> it is nevertheless part of the struggle to make computers more open and
> understandable, including making people understand better the comparative
> role of TPM. =A0I believe this role is: a very badly implemented form of
> basically the Coreboot chain of things, plus a form of remote attestation
> that requires you (or anyone) to tech-battle the manufacturer to circumve=
nt
> (or instead of battling, maybe you're an agency that can convince
> manufacturers to give you a backdoor. Money and slimy promises are good
> tools for this.). =A0I'm not sure, I might be missing something here -- w=
hat
> are you thinking about it?
>
> -Isaac
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


