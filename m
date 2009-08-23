Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAmm-0002Iu-Et
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 06:58:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAmj-0002HX-6u
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:58:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAme-0002DZ-He
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:58:52 -0400
Received: from [199.232.76.173] (port=34382 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAme-0002DM-Ar
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:58:48 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:45879)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfAmd-0005ht-Rj
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:58:48 -0400
Received: by ewy7 with SMTP id 7so1700722ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 03:58:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=MVUVT8XHTRe8jM+357Yl7xRvHfKgwvKiUPjcxE6kCZo=;
	b=bRLYGMibnCaoEm3l0jMQcFmpEy8zoyhNEzqAZROrVdTpxv+PpSgYPdF3KpyQ72lZYB
	wWv3vc48CCy7ru2eEBCjI5S6q+fzbWKNZiEMD/MSTB1OWbKbLD0StE7dXnquFL38a7A9
	wyonWBBWDmAbHxF6GYHPIzuOp254lDmqVG96U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZTIKI1ntU1x1PrEFuP9amnYWsGaZIAJmc6U+kT2gvAIjkLKRM14jU3YeG1e8MjUfv7
	SaUBSduWmfuDO/isV1Loh1jDOVO75HFawIk8ZeKzfAQ+ddC6OpCm2fEoQBd1LlbAiJzX
	G2/Sw1wNwKldU95iGFCwTAmR6X7AzazfSU8Og=
MIME-Version: 1.0
Received: by 10.210.27.8 with SMTP id a8mr3337495eba.90.1251025127031; Sun, 23 
	Aug 2009 03:58:47 -0700 (PDT)
In-Reply-To: <20090823103010.GC4130@thorin>
References: <d7ead6de0908161151k4bd2b22clb0a3a887c5ff1f70@mail.gmail.com>
	<20090823103010.GC4130@thorin>
Date: Sun, 23 Aug 2009 12:58:46 +0200
Message-ID: <d7ead6de0908230358t67bdd20dj755c4a49f8ca248f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 1/2] Replace hook-based with flag-based approach for 
	choosing video mode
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
X-List-Received-Date: Sun, 23 Aug 2009 10:58:53 -0000

On Sun, Aug 23, 2009 at 12:30 PM, Robert Millan<rmh@aybabtu.com> wrote:
>
> I've only one comment, the rest looks fine.
>
> Btw, please include a ChangeLog entry next time.
Ok. I will from now one but it will also mean a delay sending patches ;)
> People usually associate "pure text" mode with a managed mode like 80x25
> vga text. =A0I understand here it means something else,
It means exactly the modes like 80x25


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


