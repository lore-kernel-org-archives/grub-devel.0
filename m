Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfApC-0003NX-9D
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfApA-0003MP-LF
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAp6-0003K0-0k
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:24 -0400
Received: from [199.232.76.173] (port=34416 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAp5-0003Jt-PQ
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:19 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:41860)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfAp4-00068r-MT
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:19 -0400
Received: by ewy7 with SMTP id 7so1701624ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 04:01:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=EwbzwLG/7jBBm5JrYHm+8KrWTuUW+BGeYArt6hRCKGg=;
	b=KItiLTHf3X1dGdicicgjidzmKCrbczYk7NTlWt8vZV/7OFOU9q0u2iv3AxCNt4MViO
	Bp0TycCmtMmahgEGXS9vfQLpY9OhW0YTGrTpfCGamc2ArDdptd+7czwYPW25/8HLrB/H
	EqQRm7l3cGqYrxKulFBKO22TcikpEcI6EXbls=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Tzr3xwrPigjAFD+ef624z6erNN39+/AeLa19balxfHyhjG4GKOb6+5wB79M9X5Pi56
	bdbq402VvzEhq1hvAO3BGnLplVvRq18H4Gy3pfoMyf5aRgKCtwhNK8gLI1Np44cStSHP
	0ndolO/rx2UoVvdPhIDM5g6RDNzA5a4zqNKj8=
MIME-Version: 1.0
Received: by 10.210.17.14 with SMTP id 14mr3505758ebq.11.1251025276259; Sun, 
	23 Aug 2009 04:01:16 -0700 (PDT)
In-Reply-To: <20090823103254.GD4130@thorin>
References: <d7ead6de0908161151w45621c35p6a6d6e1c69d21019@mail.gmail.com>
	<20090817134956.GM32551@thorin>
	<d7ead6de0908210557x2c15ed3dm725e36fec5d28943@mail.gmail.com>
	<20090823103254.GD4130@thorin>
Date: Sun, 23 Aug 2009 13:01:16 +0200
Message-ID: <d7ead6de0908230401x3f2ba344he29469a0d009a3be@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] "auto" keyword in gfxmode and gfxpayload 
	specification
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
X-List-Received-Date: Sun, 23 Aug 2009 11:01:24 -0000

>
> Ah, I see. =A0Yeah, we really should contemplate into detecting native
> resolutions.
>
> But is there any reason we don't want this behaviour when gfxmode was
> not set? =A0If we can avoid an additional keyword, what we do fits better
> with what the user would expect.
When gfxmode wasn't set it's treated like if it was set to "auto".I
feel like having keyword "auto" can be handy in situations like
gfxpayload=3Dkeep,auto
Which with payloads needing working graphics would mean "use current
graphics mode if we're already in one, otherwise autodetect"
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


