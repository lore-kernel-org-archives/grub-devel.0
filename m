Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg5CZ-00087E-7d
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg5CY-00085n-48
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg5CT-00080h-KS
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:17 -0400
Received: from [199.232.76.173] (port=35627 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg5CT-00080X-C2
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:13 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:35774)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mg5CS-0003je-S3
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:13 -0400
Received: by bwz22 with SMTP id 22so2880210bwz.42
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 16:13:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=tz0SLhY8DRtwpYmOl0hIDpbUu6bRwewrrvdvrZhkSpg=;
	b=fE0ZUQj7LReLrkEWP6ebmwGZ6H5CAyVk13tlNnV8flS7bCVorKZA1LmE/p6WY38nuV
	qwq1kzgKTOee55MPz9emtQZ9iZFXncPF2kJ2BmE6VBLP4I896sVKaaPTxpu/HXpuSj6E
	T8R5uwE/24W7G8p5P53ibMnBq+eM7FdYTvvOc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MbnVH2ETtuYCPojCbv++JM+1gtlkhBq/7QY8zhCotA2eIdkUbWzsMT5jSAzg6GBzQc
	rKTOGdr4RcysDrTlDIVqHtDBe3D+kfwG9QaT+Fo8SPP/D42WKyNrU/CfUz9FH10AT7/3
	86eZ0s/AIFVXHiniDqGAaDAIEzqdJkNlGrEIg=
MIME-Version: 1.0
Received: by 10.204.157.24 with SMTP id z24mr2943416bkw.208.1251241991765; 
	Tue, 25 Aug 2009 16:13:11 -0700 (PDT)
In-Reply-To: <20090825230736.GA24477@thorin>
References: <d7ead6de0908021509v52a5aae7s34c55f25bbea6b35@mail.gmail.com>
	<d7ead6de0908021544n7f11494aud56ff65b07d2d43e@mail.gmail.com>
	<20090804201512.GA15811@thorin>
	<d7ead6de0908170600p418e4badu885a8245f2c33ce1@mail.gmail.com>
	<20090817140657.GP32551@thorin>
	<d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com>
	<d7ead6de0908231557k4d41cd6dh3aecb6167d4747ba@mail.gmail.com>
	<d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com>
	<d7ead6de0908251314g2dbeb8eds7dcdceb4c06ddf6e@mail.gmail.com>
	<20090825230736.GA24477@thorin>
Date: Wed, 26 Aug 2009 01:13:11 +0200
Message-ID: <d7ead6de0908251613r7232811ava6dec516257ccc72@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Tue, 25 Aug 2009 23:13:18 -0000

On Wed, Aug 26, 2009 at 1:07 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Aug 25, 2009 at 10:14:45PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Robert's request I write about the usage cases I'm aware. It's by
>> no means complete
>>
>> 1) bsdlabel on PC-style. By most *BSD flavours
>> 2) sunpc on PC-style. By Solaris
>> 3) Some kind on PC-style on PC-style by Minix. (not sure about this
>> one -it was a long time ago)
>> I vaguely heard of (I may be completely wrong):
>> 4) amiga on PC-style by AROS
>> 5) sun on apple. Polaris (?)
>
> Can someone confirm the third one? =A0It's the only one that breaks the
> "contained label inside container label" pattern.
4 and 5 would break this pattern as well. Amiga and Sun are used
standalone on corresponding systems.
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


