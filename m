Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUkOZ-0004u2-Dd
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:46:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUkOX-0004tW-HJ
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:46:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUkOS-0004sR-Ib
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:46:48 -0400
Received: from [199.232.76.173] (port=36420 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUkOS-0004sO-DF
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:46:44 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:53610)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUkOR-0008Dr-Mp
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:46:43 -0400
Received: by bwz17 with SMTP id 17so1020460bwz.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 09:46:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=yZGliUHco6U+XOeHEIrpuzLs3Z8FdeHj6tPNhCEAqFI=;
	b=u88cp6K+0KDTf1qFp1YSpd37aFkUuSZdfMjqJ11B2PXRMkCVSU7K41OeOB/dHJgOMv
	9yTxtLlBHBma5WPvPM37U7/SuEcyVpe6doMp4hPGohvqarmCJlFZJd1W0OnQ+jzcAb1p
	xSnkXaVX87KLfKtrOGoZwScStrkSZvXKUZurc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=eNUY2CR2QrX5yU+TcwmtiU/hYifPebT/GHUPDhwpfHBIhXjUBRSHU1pShfFcezoSAk
	v6Az/DMIA0PWZkGRR8i18K/MqX8+2WxpnMvDrq6O7jlmcrSrXY6pvmXZSD2J/NARmmzf
	dFDehuM5/mtGyZlzysIg8LzFw8i8xC8CEFzxY=
MIME-Version: 1.0
Received: by 10.204.97.204 with SMTP id m12mr1021032bkn.185.1248540402464; 
	Sat, 25 Jul 2009 09:46:42 -0700 (PDT)
In-Reply-To: <20090725161048.GD12326@thorin>
References: <d7ead6de0907210645g58c9b157t1e16dc4b94e96b31@mail.gmail.com>
	<1248192179.27068.18.camel@mj>
	<d7ead6de0907211317h44838027g2bbf40cb5dc227a6@mail.gmail.com>
	<1248211531.18091.5.camel@mj>
	<d7ead6de0907211450ma824fe7u8669e1db0dadb170@mail.gmail.com>
	<20090722175108.GM8706@thorin>
	<d7ead6de0907221102r63e8401ewd7a65182d8397e20@mail.gmail.com>
	<20090725161048.GD12326@thorin>
Date: Sat, 25 Jul 2009 18:46:42 +0200
Message-ID: <d7ead6de0907250946t2e244ff3i8a180b8dbba38fa5@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support FreeBSD in osdetect.lua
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
X-List-Received-Date: Sat, 25 Jul 2009 16:46:50 -0000

>> LUA will probably be important for graphics.
>
> It can be useful, yes, but not essential. =A0Native scripting should cont=
inue
> to be supported, since the whole grub-mkconfig stack relies on it.
Yes, but graphics itself isn't essential either. And I also agree that
sh should be privelegied. But sh is inappropriate for handling
graphics especially advanced ones. What I want to avoid is the
maintainance burden if video subsystem has to work both with and
without lua present. Anyway standard menus even graphical ones will be
available without LUA too.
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


