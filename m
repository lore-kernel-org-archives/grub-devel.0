Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIVgm-0005uA-9Q
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 18:11:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIVgk-0005sM-CS
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:11:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIVgf-0005nV-NC
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:11:18 -0500
Received: from [199.232.76.173] (port=47937 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIVgf-0005nK-JF
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:11:13 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:37128)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NIVgf-0001l8-0L
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:11:13 -0500
Received: by fxm5 with SMTP id 5so7369331fxm.8
	for <grub-devel@gnu.org>; Wed, 09 Dec 2009 15:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7Slk18qT3N1V2g49rfKWpVW1Q/bltNquKa8fXrwMJxI=;
	b=lz9cJaNnPqszV9QACM6+9GGQPDdu3xTD8clqVNToD+63SGJi1zG1FV+WV0M5z1tnNr
	Vv6yM0CVlNbyZHcPqkb9kbC4aRMFdKpxXt6gQxmq4Ekuq8+HOF3L4RwEn0IoQVWTv36q
	3C4NOJWlRGVVOBzlNr+mFwlPB8ScF5LqJl0pI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=SNtTD1XXf5qqiBLB1dB4JxmOX4BiJ7SfrFKDE6IVlFGNn9WNs17VdDZEfOYtiJFKdS
	FS0QZy448gAzxDRqEO4XPyS4ebaf/gHAiVdORC2Xh8d+BZfHpXV0u/YmywUBNZo0ErqE
	SgR390R4nmuVaPTrGnnXPriGK4zaQh0Je6lz4=
MIME-Version: 1.0
Received: by 10.239.168.213 with SMTP id l21mr1088144hbe.26.1260400271149; 
	Wed, 09 Dec 2009 15:11:11 -0800 (PST)
In-Reply-To: <20091206182533.GB15091@pina.cat>
References: <20091206182533.GB15091@pina.cat>
Date: Wed, 9 Dec 2009 17:11:11 -0600
Message-ID: <2e59e6970912091511g93a7716kacea87ef35b1b01f@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: gettext: commands/hdparm.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Dec 2009 23:11:18 -0000

On Sun, Dec 6, 2009 at 12:25 PM, Carles Pina i Estany <carles@pina.cat> wro=
te:
>
> Hello,
>
> commands/hdparm.c has some grub_printf's:
> =C2=A0grub_printf ("Model: =C2=A0 =C2=A0\"%.40s\"\n", le16_to_char (tmp, =
&idw[27], 40));
> =C2=A0grub_printf ("Firmware: \"%.8s\"\n", =C2=A0le16_to_char (tmp, &idw[=
23], 8));
> =C2=A0grub_printf ("Serial: =C2=A0 \"%.20s\"\n", le16_to_char (tmp, &idw[=
10], 20));
>
> To have a proper alignment it needs to code something (dynamic "tab").
>
> I could change it to:
> =C2=A0grub_printf (_("Model:\t\"%.40s\"\n"), le16_to_char (tmp, &idw[27],=
 40));
> =C2=A0grub_printf (_("Firmware:\t\"%.8s\"\n"), =C2=A0le16_to_char (tmp, &=
idw[23], 8));
> =C2=A0grub_printf (_("Serial:\t\"%.20s\"\n"), le16_to_char (tmp, &idw[10]=
, 20));
>
> Or just don't translate Model/Firmware/Serial (leave like it's now)
>
> Or do the dynamic coding that maybe it's not needed...
>
> Thoughts?

How about using the string width specifier to control padding?

grub_printf ("%20s \"%.40s\"\n", _("Model:"), le16_to_char (tmp, &idw[27], =
40));

>
> --
> Carles Pina i Estany
> =C2=A0 =C2=A0 =C2=A0 =C2=A0http://pinux.info
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


