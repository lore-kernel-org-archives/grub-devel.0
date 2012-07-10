Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SoPB3-0007UY-4U
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2012 21:23:45 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoPAz-0007UH-U1
	for grub-devel@gnu.org; Mon, 09 Jul 2012 21:23:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoPAx-0004bk-Lc
	for grub-devel@gnu.org; Mon, 09 Jul 2012 21:23:41 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:50933)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoPAx-0004YM-94
	for grub-devel@gnu.org; Mon, 09 Jul 2012 21:23:39 -0400
Received: by pbbrp2 with SMTP id rp2so22806629pbb.0
	for <grub-devel@gnu.org>; Mon, 09 Jul 2012 18:23:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=GPLi1MSbVSCvaV2nYg7G82QC9W5vKAhk1W7ciUKZWVA=;
	b=yJxiJT3pIkMDtvd82NCYQx2j76mYxAjJbc2G8SBe0Tztrwq45UdkMSKnUUrQlEZn/m
	jZZdrh8sKmfSJdmEKYv+uZQ+GawOOnP3iCiJrbju7kKlx1WtkntheQ2JZsaF4+A4KE1y
	JlL7VS0GNPEAzmGyRReJi76njgOzPaGYf7aNQUDiB+Wfuwyc29lAd5MIrSvLdhPX0UKn
	7yH77aS5O0+3TLdur+5RhKmqodnmlD3maPnDS7lubk6+iOBdafr3XSVwXg65w2QEJgM5
	Gi/8Gy1JZYgoC+OpdK5oqfY6Jtbr6BfufZPrfMJ7pqF7w1Bf+M6riTEVlSDo1mvsn00W
	W5QA==
MIME-Version: 1.0
Received: by 10.68.211.194 with SMTP id ne2mr65839598pbc.14.1341883415841;
	Mon, 09 Jul 2012 18:23:35 -0700 (PDT)
Received: by 10.68.196.233 with HTTP; Mon, 9 Jul 2012 18:23:35 -0700 (PDT)
In-Reply-To: <1341873508.37363.YahooMailNeo@web171405.mail.ir2.yahoo.com>
References: <1341873508.37363.YahooMailNeo@web171405.mail.ir2.yahoo.com>
Date: Mon, 9 Jul 2012 20:23:35 -0500
Message-ID: <CAO_2OxX2mP_Q9U+4TY8EmJSxeDwjg8f4=Xif5bna-SUdNzfO2Q@mail.gmail.com>
Subject: Re: Secure Boot. Why don't you take the wind out of their sails?
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Jul 2012 01:23:43 -0000

I'll decloak to offer my response, but please remember that I'm not
one of the developers so my opinion is of limited value.  By the same
token, I've been recognized by Microsoft for community contributions,
but I do not work for them and do not speak for them.

First, putting things in simple language is very positive and necessary.

However, your short easy-to-understand summary is incorrect.  The
bootloader password doesn't protect against malware, and it offers
only a little protection against "anybody taking over your computer".
In fact, if some malware rewrote the grub configuration file, it could
be quite annoying to recover.

Also, the bootloader password solves a very different problem from the
secure boot initiative.  The grub password check doesn't verify
integrity of system files.

Finally, the secure boot initiative isn't a threat to open source
operating systems.  The computer administrator has to install a signed
OS and then enable signature verification in the firmware.  All
systems ship with verification disabled, and all the major motherboard
manufacturers have indicated that secure boot will always stay an
opt-in mechanism.  And even then, the firmware setup utility can be
used to once again disable verification, so it isn't even a hindrance
to resale of used equipment, as long as the sale is authorized and the
configuration is changed.  It might create some barrier to use of
stolen equipment, but even then it is likely that clearing the NVRAM
by removing the backup battery will gain access.  Full-disk encryption
is still the best safeguard in case physical security is compromised.

So definitely, this sort of thing needs to be summarized and then
explained in detail using plain English that can be understood by
those who aren't so technically astute.  But lets not sacrifice
accuracy in the desire to use simpler words.

Ben Voigt

On Mon, Jul 9, 2012 at 5:38 PM, Graham Cunnington <geecee4u5@yahoo.co.uk> w=
rote:
> Subject:  Secure Boot. Why don't you take the wind out of their sails?
>
> (1) Now is the time to move quickly.
> The development needs to be short and clear so that even a beginner can u=
se
> it immediately.
>
> (2)  The Problem:
>
> Microsoft and allied companies have an idea to force a Microsoft (Verisig=
n)
> key on to hardware manufacturers which may be an attempt once again to br=
ing
> in anti-competitive practices and may decrease the uptake of Linux system=
s.
> The "Secure boot key" proposed could in fact limit consumer choice and dr=
ag
> Grub2 into a fight none of its making.
>
> (3) The Problem of Verbosity:
>
> Grub2 already has the solution to protect Grub and therefore the kernels
> that Grub boots, but that solution is currently unavailable because Grub
> developers have no idea how to KISS.
>
> Keep It Simple Silly. Long-winded geeky sentences have no place in Grub.
>
> "in some environments, such as kiosks, it may be appropriate to lock down
> the boot loader to require authentication before performing certain
> operations.
> The =E2=80=98password=E2=80=99 (see Section 14.3.33 [password], page 62) =
and
> =E2=80=98password_pbkdf2=E2=80=99 (see
> Section 14.3.34 [password pbkdf2], page 62) commands can be used to defin=
e
> users, each
> of which has an associated password. =E2=80=98password=E2=80=99 sets the =
password in plain
> text, requiring
> =E2=80=98grub.cfg=E2=80=99 to be secure; =E2=80=98password_pbkdf2=E2=80=
=99 sets the password hashed using
> the Password-
> Based Key Derivation Function (RFC 2898), requiring the use of
> grub-mkpasswd-pbkdf2
> (see Chapter 30 [Invoking grub-mkpasswd-pbkdf2], page 101) to generate
> password hashes.
> In order to enable authentication support, the =E2=80=98superusers=E2=80=
=99 environment
> variable
> must be set to a list of usernames, separated by any of spaces, commas,
> semicolons, pipes,
> or ampersands. Superusers are permitted to use the GRUB command line, edi=
t
> menu
> entries, and execute any menu entry. If =E2=80=98superusers=E2=80=99 is s=
et, then use of the
> command line
> is automatically restricted to superusers."
>
> The above is incomprehensible to most users who are not developers.  Why =
not
> just say:
>
> "You can password-protect Grub.  This will secure it against malware and
> anybody taking over your computer."
>
>
> (4) The Solution:
>
> (a) Insert into the standard Grub Menu a link which says:  Set a password=
 on
> Grub, which when clicked allows the user to do so.
>
> (b) If this has already been done, then on switching on the computer, the
> password dialog box should pop up prior to the boot Menu.
>
> (c) If this is done then we already have Secure Boot and the administrato=
rs
> of companies and home computers will have protected their computers and t=
he
> Microsoft initiative becomes unnecessary, at least for Secure Boot (Secur=
e
> Bios is another matter and another battle).
>
> (d) do it quickly, keep it simple, keep it smart then tell the world what
> you have done.
>
> Computer journalists will love you for it.
>
> Remember, it has to be easy to understand even to people new to computers
> can quickly set a password on their boot.
>
>
> (5) Who am I?
> A pemsioner with no background in computing, science or mathematics.
> I came to computing late and have been using only open-source software fo=
r 8
> years.
> I have 2 oldish computers. On one I am multi-bootiong 14 operating system=
s
> with Grub2 (13 Linux + Haiku, an experimental modular operating system).
>
>
> Best wishes
>
> grahamc
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

