Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaYO4-0001Ah-CC
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 13:10:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaYO2-00018z-PP
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:10:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaYNy-00017x-6T
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:10:18 -0400
Received: from [199.232.76.173] (port=35740 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaYNx-00017n-VQ
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:10:13 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:44831)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaYNx-000669-IM
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:10:13 -0400
Received: by fxm1 with SMTP id 1so2433641fxm.31
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 10:10:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6g16vDSLatiR++qU03wCwCNpWg/+bQhmi4L4WW5hAwQ=;
	b=UQXa0sv2AVTSfAIwDOtmU9CAts9JGBYp34uaAdCHKCM9Lf9+U6GKMOvbzW3Ggb8LOc
	Wqh4QKHKabyg9CjBukODXobc+CzlyubfCbw3X/4cf7u85KAoX0nEwI6PGNQsSqZ94q8b
	uxle/z4W0MwO6vJdvbZsFGvYg9kO5UnRSNWio=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Qp9QREEThFe2xMcN/J2EGAXsjsANwKA5tTG77u0PncTEh5dtUYNsKxelsYs7YaYWQ5
	VmYsS7thHMpbEkZQT24vXzBtVyqElQrpzVBr6Sb91sMvw9YbzlC7UHFjXvh6apmoPUHt
	8q083BwWwnC9wqGwQcyIG0bR0brmWSclAxPCw=
MIME-Version: 1.0
Received: by 10.204.60.212 with SMTP id q20mr6149613bkh.200.1249924212248; 
	Mon, 10 Aug 2009 10:10:12 -0700 (PDT)
In-Reply-To: <20090810161040.GA16306@thorin>
References: <20090810161040.GA16306@thorin>
Date: Mon, 10 Aug 2009 19:10:12 +0200
Message-ID: <d7ead6de0908101010s701d4758va3dccca2f7f6bf5f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RFC: 1.97 roadmap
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
X-List-Received-Date: Mon, 10 Aug 2009 17:10:18 -0000

On Mon, Aug 10, 2009 at 6:10 PM, Robert Millan<rmh@aybabtu.com> wrote:
>
> Hi,
>
> I think it's time we begin the discussion on GRUB 1.97. =A0What do we wan=
t to
> see in it, and a rough schedule. =A01.97 is meant to be a point release, =
without
> any major changes (I mean, except for those we already have ;-)), and it =
should
> happen soon (like this month or so).
I think it would be good if we release before ubuntu's beta freeze.
>
> Here's what I'd like to see included:
>
> =A0- Low memory heap (useful to move code off kern/i386/pc/startup.S).
Originally I thought of a path relocator32->relocator users->mm
relocator32 is ready for next round of review but is untested. Now I
think about it mm patch isn't actually dependent on relocator32, just
you won't get some features (as loading big initrds and removal of
os_area_size/os_area_addr fields) before relocator32 is used by all
loaders. I will adjust mm patch to this and add
.(text|data|bss)-lowmem section support.
> =A0- Authentication support (even if it only supports passwords initially=
).
> =A0- Gettext.
> =A0- Integrated "hiddenmenu" functionality.
> =A0- Other cleanups, like Vladimir's video split.
>
What about savedefault? Which savedefault way you prefer?
>
> Bigger overhauls like the fancy menu
I started splitting Collin's patches and actually only quite few need
to go to the parts already present in grub2. Perhaps 1.97 can be
brought to a state when gfxmenu can be compiled externally?
> or Bean's proposal for new module
> format, I think should be considered after 1.97.
>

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


