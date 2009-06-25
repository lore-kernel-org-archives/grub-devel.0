Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJeD5-0007WU-Qk
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2009 21:57:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJeD2-0007VE-U3
	for grub-devel@gnu.org; Wed, 24 Jun 2009 21:57:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJeCy-0007Sy-57
	for grub-devel@gnu.org; Wed, 24 Jun 2009 21:57:04 -0400
Received: from [199.232.76.173] (port=34475 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJeCx-0007St-TG
	for grub-devel@gnu.org; Wed, 24 Jun 2009 21:57:00 -0400
Received: from mx20.gnu.org ([199.232.41.8]:38199)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1MJeCx-0006NH-Bn
	for grub-devel@gnu.org; Wed, 24 Jun 2009 21:56:59 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MJeCw-0005oz-NE
	for grub-devel@gnu.org; Wed, 24 Jun 2009 21:56:58 -0400
Received: by pxi6 with SMTP id 6so1032306pxi.14
	for <grub-devel@gnu.org>; Wed, 24 Jun 2009 18:56:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=8MO4FLvt48kDzNnDD7h0Iy+LrHDAjGu+eBkLdHgXDBA=;
	b=dQjj0ACnaBptq/xK17wPjseW56+aCI8MqHMpN+b7GD+rbp5IH+q6u9k4WxlbnqhtRO
	hTHYoxO9w52zIMVKHV2ScS9XK+gOaDzvhUCC25ETs2THjUjHvHILuPlzzz2+nePwAH0V
	eI6K9E5rr3qzGFUbmD1eitOSvTZe/Y9c8XUJs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=mVsc5QVdVDWtXPOzTrpnD0j999nCY79KTMdXeGSFcfLL1a9UlxdGaeqBHoGl3eITxN
	5YsgmDjm+yIZ4swyWM3I7QY2VObN3oxgkk6Gwz3JTMTV/cZGOVcCNw5z3a+42NBT9mcD
	2Fx7is43qmwfOqSWrRCOq/kzKYhmJE2Z2GQqQ=
MIME-Version: 1.0
Received: by 10.115.92.8 with SMTP id u8mr2988793wal.152.1245895016836; Wed, 
	24 Jun 2009 18:56:56 -0700 (PDT)
In-Reply-To: <d7ead6de0906241307w2f258d41ndf705e6f68630c5e@mail.gmail.com>
References: <ca0f59980906240152h161ee8e7y49f0745715e6ff7b@mail.gmail.com>
	<20090624120651.GB1429@thorin>
	<ca0f59980906240513p129ec56ckf5e5e0cc3649a787@mail.gmail.com>
	<d7ead6de0906241307w2f258d41ndf705e6f68630c5e@mail.gmail.com>
Date: Thu, 25 Jun 2009 09:56:56 +0800
Message-ID: <ca0f59980906241856o3aec7dc7gc2ea1e07a9dbe097@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Support splitting SOURCE in multiple rmk files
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
X-List-Received-Date: Thu, 25 Jun 2009 01:57:05 -0000

On Thu, Jun 25, 2009 at 4:07 AM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> Sory for not being present last few days - I split my time between non-gr=
ub
> things and making zfs work welll in grub2 (I'm already able to boot FreeB=
SD
> off ZFS with branch I have in my personal repo)
>>
>> Hi,
>>
>> You can use =3D or +=3D, actually the macro is used by genmk.rb to
>> generate the rules, it's not used by Makefile itself, so no problem
>> overriding it.
>
> +=3D is clearer and using it may avoid problems in future. Also I suggest
> having a look at my patch about the same subject.

Hi,

Oh, could you give me a link ?

>>
>> >
>> > --
>> > Robert Millan
>> >
>> > =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide wh=
en
>> > (and
>> > =A0how) you may access your data; but nobody's threatening your freedo=
m:
>> > we
>> > =A0still allow you to remove your data and not access it at all."
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>>
>>
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean


