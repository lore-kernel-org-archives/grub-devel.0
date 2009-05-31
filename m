Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAqHE-0007Bn-PI
	for mharc-grub-devel@gnu.org; Sun, 31 May 2009 15:01:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAqHD-00079C-52
	for grub-devel@gnu.org; Sun, 31 May 2009 15:00:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAqH7-00071m-Il
	for grub-devel@gnu.org; Sun, 31 May 2009 15:00:57 -0400
Received: from [199.232.76.173] (port=58627 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAqH7-00071O-E9
	for grub-devel@gnu.org; Sun, 31 May 2009 15:00:53 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:45837)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAqH6-00055A-Sa
	for grub-devel@gnu.org; Sun, 31 May 2009 15:00:53 -0400
Received: by bwz5 with SMTP id 5so7841679bwz.42
	for <grub-devel@gnu.org>; Sun, 31 May 2009 12:00:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=j2v47VVxEsmyGoYvfg6PG2NmeYzUSR/gClg59Twsba4=;
	b=gePjrC9BJNfdTcrqYlptGkgf4CtlgkT6Jpd+o5HwysKC5OWnM8xDkRT615J29cjyIE
	6CE9njAng4nU5+onY6HBUSBx6kc1m4YjGU6ZfLQlwiG/+ATQpszXfAYdDBvpArX0q2l7
	BMi2iLPe3btUUZerMXrLW1R0lf6Q7eP8oOcoM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=pJ5VranrmR2qO7Ra1MDMz1ijfsQntf7ETLrpQiSYC5jOuTXa55PCYUeSUSqMf1/IEG
	zc6liQYeycYg5BHL4aLu6hOjalPzd35xEfmxRH2ESPHgYh74Rhk1xiIBhjPV0klO+kXP
	sH46Zby4qVVKLQA6BFidcbzeHjcPpIlnzYkYE=
MIME-Version: 1.0
Received: by 10.204.52.2 with SMTP id f2mr4915694bkg.90.1243796448171; Sun, 31 
	May 2009 12:00:48 -0700 (PDT)
In-Reply-To: <1243795811.8044.64.camel@accesodirecto.casa>
References: <49E3E0FB.1070907@verizon.net> <1242325022.6056.7.camel@mj>
	<d7ead6de0905300828i4d7bdff7m132d6213a0c89eca@mail.gmail.com>
	<1243764078.22342.10.camel@accesodirecto.casa>
	<d7ead6de0905310436r5fbfb55duabdf1751bbeb5b1a@mail.gmail.com>
	<1243774114.8044.2.camel@accesodirecto.casa>
	<d7ead6de0905310900k4c59b0ddq102cc4d2fccfa5d2@mail.gmail.com>
	<1243787189.8044.21.camel@accesodirecto.casa>
	<d7ead6de0905311105h1dbf1a6dycc9e8f7198ad7588@mail.gmail.com>
	<1243795811.8044.64.camel@accesodirecto.casa>
Date: Sun, 31 May 2009 21:00:48 +0200
Message-ID: <d7ead6de0905311200l645d9815j1f759ade4b0473ca@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Sun, 31 May 2009 19:00:59 -0000

>> AFAIR CHS FAT32 FreeDOS sector does
> No, it doesn't: check it out. It overwrites es and di quite soon indeed:
> =A0real_start: =A0 cld
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0cli
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0sub =A0 =A0 ax, ax
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0mov =A0 =A0 ds, ax
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0mov =A0 =A0 bp, 0x7c00
>
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0mov =A0 =A0 ax, 0x1FE0
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0mov =A0 =A0 es, ax
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0mov =A0 =A0 si, bp
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0mov =A0 =A0 di, bp
> Same applies to the other two FreeDOS bootsectors.
Ok. I was wrong.
>
>> > Regarding that "biosdrive", it would add more
>> > complexity to what already is a non-simple system. I'd say that either
>> > this mapping gets done automagically
>> biosdrive is necessary only when authomatic routines fail (no or wrong r=
esult)
> The point is writing the automatic routine you described so that
> biosdrive is not required.
>
If this was reliable then yes but as it will never be user must be
able to override it
> --
> -- Lazy, Oblivious, Recurrent Disaster -- Habbit
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


