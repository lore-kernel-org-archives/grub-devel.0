Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWyl1-0002WA-3g
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 16:31:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWyl0-0002VC-9X
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:31:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWykv-0002PL-GE
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:31:13 -0400
Received: from [199.232.76.173] (port=37322 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWykv-0002P8-CS
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:31:09 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:47428)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWyku-0004dg-5u
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:31:08 -0400
Received: by fxm26 with SMTP id 26so327364fxm.42
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 13:31:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=HNAVAJQMVpY5a+LE1tDJX3jBtCQ9cvnlBlKMQxcYW1s=;
	b=seNlCrFspSsO1alo5F7+79PvA8HR9bT9yuintRU/25jgNnYKthQ107YvOrIAVaTwag
	rU/Vt/2lCnqYYasJ4QffntbyVnnlQBAvMdg8t+euf3K+zS2p0xEspPUwdO+xKkeRIjGB
	ngedcIo9lEOGrBcOHX8EvEuRoLn9d6TGYy4v0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=hpfv/81SlMnw1mqW52fNJ5N5wKgou6wjEAdpS87BBl22Jf+cg32Lg2Fg38iXP5VCXb
	XXI5JZX4VMdOTSyygZDDWDWplwn47JJXwn8G1OtnYls1HDjlwAxD0nP1MgKEUboInnTC
	uzdnL7i+i/cuiPDvkUC/aRgwG691+zl1MjBRc=
MIME-Version: 1.0
Received: by 10.204.124.19 with SMTP id s19mr3408356bkr.6.1249072267067; Fri, 
	31 Jul 2009 13:31:07 -0700 (PDT)
In-Reply-To: <20090731160039.GE14675@thorin>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230250h13df5d6du29ce32ef0e187123@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090728175052.GD32726@thorin>
	<d7ead6de0907281421v1d9188a9mc08a12aacabc7622@mail.gmail.com>
	<20090731160039.GE14675@thorin>
Date: Fri, 31 Jul 2009 22:31:07 +0200
Message-ID: <d7ead6de0907311331v416d0809o7593c2b6b94de7ac@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Fri, 31 Jul 2009 20:31:14 -0000

> Well, that fits the definition of backend.
>
But there are other backends too - network backend, opengl backend, ...
Framebuffer is a term often used to designated memory ranged which is
mapped to the screen.
May we stop discussing about names and rather either commit or discuss
technical details?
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


