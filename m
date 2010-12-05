Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PP9hj-0004K4-2t
	for mharc-grub-devel@gnu.org; Sun, 05 Dec 2010 03:12:19 -0500
Received: from [140.186.70.92] (port=56357 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PP9hh-0004Jw-DM
	for grub-devel@gnu.org; Sun, 05 Dec 2010 03:12:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PP9hg-00068O-5A
	for grub-devel@gnu.org; Sun, 05 Dec 2010 03:12:17 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:64967)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PP9hf-000677-Vp
	for grub-devel@gnu.org; Sun, 05 Dec 2010 03:12:16 -0500
Received: by vws10 with SMTP id 10so4750519vws.0
	for <grub-devel@gnu.org>; Sun, 05 Dec 2010 00:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=C8GvuDqChvVgxKEhv5V9Oj+c2HCTIgnSae2iD/mmjLI=;
	b=glJXW4vVyQI5t/Ppl9oCHQSVkQ4Q1L/Vwyd7zRlay/iJfn3A1rbalV75Ot7knM6isj
	eyG060DNs9Z7qUWq/sSwkKr8nX5KD8EmOvS2ae0m6r5lcotMMuE+GNdcBHXjvbw4JoSP
	sALEtHBNDkXgk5R0CKU68yISdSr6UYGVOHito=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=pH6HCf5EDsh+iFRX3JcfPVxKtLd1P1e+PlxutKnTWX0z/cyNIPcWp266z9KFM0RKA4
	IB9gJpsEnEeq4ZbgO22mr48k5GKd26zpvrZdxEtwPmJWa9artRrnb1at5bT5JxeHe9Ym
	QJoq08N0AoJ1yBVMxuy3P4X8/XjQOayggzmO8=
Received: by 10.220.182.196 with SMTP id cd4mr834094vcb.223.1291536734170;
	Sun, 05 Dec 2010 00:12:14 -0800 (PST)
MIME-Version: 1.0
Received: by 10.220.29.5 with HTTP; Sun, 5 Dec 2010 00:11:54 -0800 (PST)
In-Reply-To: <20101205005447.GD21862@riva.ucam.org>
References: <20101124172029.GN21862@riva.ucam.org> <4CEDCFCB.3090003@gmail.com>
	<loom.20101130T143425-83@post.gmane.org>
	<20101205005447.GD21862@riva.ucam.org>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sun, 5 Dec 2010 00:11:54 -0800
Message-ID: <AANLkTinuvU8_RWBCTQcnvLS6L79cpimjozbXHGZkuBtX@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Use submenus for 10_linux
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 05 Dec 2010 08:12:18 -0000

On Sat, Dec 4, 2010 at 4:54 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> + =A0 =A0 =A0 =A0 =A0 =A0 /* To make this work with submenus, we need to =
extract entries
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0from the submenu, then return the entry =
number of the
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0submenu itself if one of its entries (re=
cursively) matches;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0when the submenu is executed for real, i=
t will then have to
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0call this function again one level down.=
 =A0This is not going
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0to be very efficient with a deep menu st=
ack, but it seems
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0unlikely that many people will bother wi=
th more than a
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0couple of levels. =A0*

In addition to the performance impact with static submenus, this will
be completely unworkable with dynamically generated submenus. (Yes, I
can think of use cases for a saved default with a dynamically
generated submenu)

I would prefer something like:
GRUB_DEFAULT=3D"Advanced options for Ubuntu>Ubuntu, with Linux 2.6.36.1"

Where '>' (or some other character) designates the what follows,
"Ubuntu, with Linux 2.6.36.1", is an entry within the submenu created
by selecting what precedes it, "Advanced options for Ubuntu".

Separately this also highlights an advantage of using a simplified
primary menu title (without a kernel version), as in this case if a
user wanted the default selection to be Ubuntu with the latest
installed kernel they would simply specify:
GRUB_DEFAULT=3D"Ubuntu"

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

