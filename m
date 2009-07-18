Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSHSt-00026N-Vd
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 17:29:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSHSq-00025W-7Q
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:29:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSHSl-00025G-N8
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:29:03 -0400
Received: from [199.232.76.173] (port=53660 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSHSl-00025D-Hf
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:28:59 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:60832)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSHSl-0000w6-74
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:28:59 -0400
Received: by bwz19 with SMTP id 19so1635527bwz.42
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 14:28:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6MIS2sFdotogjfvvPp+h5G9fGTHSqsjrJjx4QOAsTOw=;
	b=lZni91O0K+sArHzlOVS19tpKS2kH3ZwfUAJZqoVrP5+8xYZhcunWE5Y+zBEHTZsh2O
	4VGHpKZXQGndbTPGsACYsPUFpLCcnqEiisOPVKxq7cHYHvVLiVB0oPd3yAZ77GhXdOyO
	p1AP4bLjp7k2i6mqZf1g0hMIH3rwzXA+MNbK0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qM7JiP9e07MC7k5oJdrBFKjR6tJjwN5A+0yPe9388CUOLj2Vw1JQCctNcxQZaHxx5I
	X/8u8jrFHNhLnj0bCtVCD1Ed3TUJ9vLdl51RxUJndGAame/rITj9CVKaEuf0GtHLQV4l
	j4XKXmKYmBnkk8LsxIEFVe7mgxAKSA9UXrfsI=
MIME-Version: 1.0
Received: by 10.204.66.17 with SMTP id l17mr2522553bki.51.1247952538170; Sat, 
	18 Jul 2009 14:28:58 -0700 (PDT)
In-Reply-To: <20090718192211.GN8867@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090718184255.GG8867@thorin>
	<d7ead6de0907181200i4f802544g75a061a6bfc9587e@mail.gmail.com>
	<20090718192211.GN8867@thorin>
Date: Sat, 18 Jul 2009 23:28:58 +0200
Message-ID: <d7ead6de0907181428t5a73e6c2w9317f29c864bf746@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Sat, 18 Jul 2009 21:29:04 -0000

> I don't understand what you mean here.
Let's take a common example of cdrom. Most of the users and developers
are accustomed to a cdrom holding one filesystem. On macs however cds
are partitioned and not being able to access all the partitions is a
problem for end user. Such situations are probably common. If we ditch
has_partitions altogether the only negative side effect will be that
in some weird configurations unpartitioned media may appear to have
partitions but whole media is still accessible. Additionally it
simplifies and makes kernel smaller
>
>> > I'm not sure there's much we can do about this. =A0Using heuristics so=
unds like
>> > it will make the solution worse than the problem. =A0I don't care much=
 about
>> > Microsoft filesystems, but I'd hate to see GRUB fail on a completely s=
ane
>> > ext3 inside msdos label because it happened to look like FAT in raw di=
sk at
>> > the same time.
>> The approach proposed by Collin avoids such problems since correct
>> pc_partition_map is always detected as such.
>
> I haven't looked at the source code, but what he said is we can determine=
 if
> an MBR is valid by checking the bootable flag, and this is not always so.
I don't see any problem. He said: checking that bootable flags of all
partitions are either set (0x80) or unset (0x0) and not another value
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


