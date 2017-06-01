Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dGFSZ-00037l-UV
	for mharc-grub-devel@gnu.org; Wed, 31 May 2017 22:03:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58715)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1dGFSX-00036Q-6z
	for grub-devel@gnu.org; Wed, 31 May 2017 22:03:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1dGFSV-0001CY-Q0
	for grub-devel@gnu.org; Wed, 31 May 2017 22:03:33 -0400
Received: from mail-io0-x231.google.com ([2607:f8b0:4001:c06::231]:33388)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jordan.uggla@gmail.com>)
	id 1dGFSV-0001C2-LT
	for grub-devel@gnu.org; Wed, 31 May 2017 22:03:31 -0400
Received: by mail-io0-x231.google.com with SMTP id p24so25296353ioi.0
	for <grub-devel@gnu.org>; Wed, 31 May 2017 19:03:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=+POdsXcMFlRF+ADoM7Yuxwf6vc/RFzPnTlIUMsQFzek=;
	b=EWAnwx1DkviHWXxGvOVyPslXEUtHj7mDlMOwcs8t3Wm33aSxE+yquhbJggbFh7c0rz
	DD9TjemFRQae3hu4OkXDUsoQ24lHzQaZBP6p7CtbAWtVmJV1m2H3ulGQxcorHQlc+cc4
	bvQ5lbXODWXvMP4xARQCWRDBwdVN2VfZucAqwqBva5pwNu7j8S+jEsheZxJrA4L1UJRe
	WOsmnF4tQN3psZZNm3YbZB18JTIqfrfanG2kVIDr2fog7fJWzuq7P4wAHpci8ivfwJaw
	XgY4Yh5AS5w+MneOnDQkEOBL2SWY7WdK8B4MkgpPfNdeLmm0lRS6HYSBST43qtzvJh2o
	Klig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=+POdsXcMFlRF+ADoM7Yuxwf6vc/RFzPnTlIUMsQFzek=;
	b=ZfWedP+IuPg7+a6Q7XSi7UDzq9pD7ptDnHn/iowBpXq/WS4/TydUylZDOEvOUFrHKs
	qLpkfZFBeX3quH9N3ZJRssEbz4ywSNY5r1g73+d9Pb34oHySzdXB0DUiY8nZ5s1EGvfT
	6ApFhBq6Ad1C8UHf1CgWKBc2uDwViIgq7Sp2kL48eHt5ezQYMYdr3wwd0CWiZqXmiBl5
	ECoUNgG5iktDaRe0xX7i81RFDYtzfpjZmzsNdLRrJwr+6bimVCd/GM3XFOFGMDAH31fc
	lE4HdP6jJfxAQrzQVvtCXd1lB8cS+rTDFJedhblNzucpgRg266znNPwWKTpyq6OwQeMz
	zcPA==
X-Gm-Message-State: AODbwcASPnXs7BuAlsZKEVAEEv6XYux3M2yLmMH5aDk64ID1Htd14N5V
	w6JJvRSCoVDuaohFAYl4OUCSy7yCrcc2
X-Received: by 10.107.187.135 with SMTP id l129mr24683766iof.219.1496282607416;
	Wed, 31 May 2017 19:03:27 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.68.2 with HTTP; Wed, 31 May 2017 19:02:46 -0700 (PDT)
In-Reply-To: <CAGkQCM0FQoCsPry9Ke=hxhSLQ-Cyzt4xB+OrT5=iPyORHQvYow@mail.gmail.com>
References: <CAOv0b7mgZT0jWyVdsiWyB6huFNSS7oX=JaHBwat_y72fY0giZQ@mail.gmail.com>
	<CAOv0b7=Y+QcTnyk1RSdHH-AViDsBVOXuPpPPEtVGPk7B6mjb8A@mail.gmail.com>
	<CAOv0b7mzxgEKUQ-DNRNzMvkWLBpJC-N8NytzbCd6-VfdJNaO5g@mail.gmail.com>
	<CAOv0b7=gFq=OMCc26bH2rU8vksdfz=UWrfS4ouT5sZHNCCB3Yw@mail.gmail.com>
	<CAOv0b7=qzZTxsDRamL0WZ4zgSE19WQcwNay8EDyCGxgOM=69zw@mail.gmail.com>
	<CAOv0b7ki1pit5HXHDnt3+JD_N-sqFETcoj6_4=K2C7+p6M6sdw@mail.gmail.com>
	<CAOv0b7nRdsG3Jo8qmWPBS00x_Yo1K6oSL+9Mga8svzEftQw38Q@mail.gmail.com>
	<CAOv0b7=jzD3XrmrbVCE=DHiPw6EPoPGVhsvRiY=s4Rx=GTPNzw@mail.gmail.com>
	<CAOv0b7k2PKmGuj3Tno0L8pyG-80jwAR1afw4=+hnx89eSCPdLA@mail.gmail.com>
	<CAOv0b7nMgs6Rckf9Cu7Vm0Eh1mHVVy1C=87ETE3ObLZO5KkFnQ@mail.gmail.com>
	<CAOv0b7k3vojft09vnwy59BOPyh+WN2zLDL_OK3u4GP0xqmSWcg@mail.gmail.com>
	<CAOv0b7ninTJ4v=p=45dv52zG-L-nRs5oriu5WiJeJqH2K6k6Sg@mail.gmail.com>
	<CAOv0b7moEWmK2P7z9DKjG-C_GZYZdjZ8jRZY=AifCsqT8pxxbQ@mail.gmail.com>
	<CAOv0b7nKyQgwcek0LWsGfaxxKLNoZm5ADw=jx7acB+ytDi2rvA@mail.gmail.com>
	<CAOv0b7mLCjnpnx3Q+NWRn5-5av6cPh5yOBs1PwRywY2Lg0g4fA@mail.gmail.com>
	<CAGkQCM0FQoCsPry9Ke=hxhSLQ-Cyzt4xB+OrT5=iPyORHQvYow@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Wed, 31 May 2017 19:02:46 -0700
Message-ID: <CAHh2SORiQKKnj8D=tBdq8MPKbAbz-2Xi=0esa5Ues-pR3CJ6vQ@mail.gmail.com>
Subject: Re: Adding spoken lenguages to the menu
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Jun 2017 02:03:34 -0000

On Wed, May 24, 2017 at 8:27 AM, adrian15 adrian15
<adrian15sgd@gmail.com> wrote:
> Hi Pol,
>
>   I think we already do this in Super Grub2 Disk (
> https://github.com/supergrub/supergrub ) .
>
> I did not implement the translation system myself so I don't know how
> exactly you would apply to a bare GNU/Grub system. Our translation
> documentation is here:
> https://github.com/supergrub/supergrub/blob/master/TRANSLATION .
> As far as I understand GNU/GRUB supports the use of PO files and by using
> $"some text" you make that text translatable depending on the $lang varia=
ble
> value.
>
> Probably the GNU/GRUB documentation has a chapter on menues translation t=
oo.

Indeed, Super GRUB2 Disk allows you to change language at the main
menu and have all menus, and messages from grub, be translated into
the chosen language. I implemented this support and would be happy to
help you implement the same for upstream grub. SG2D uses unpatched
upstream grub (at least last I checked) and so the infrastructure is
already there. In fact, to get all of grub's interface other than the
menu to be translated all you need to do is change the $lang
environment variable.

I haven't looked at this for years and I don't have time to check the
code at the moment, but from memory here are the areas that need
changing to be able to select a language at the grub menu:

1: Right now translation of menuentries is done at grub-mkconfig time
rather than boot time. All other messages (like error messages, the
text above and below the menu, etc) are actually already translated at
boot time using gettext. grub-script (the language grub.cfgs are
written in) supports gettext as well, though currently that support is
not used with the grub-mkconfig generated grub.cfg. The support for
gettext in grub-script is used with the $"Some string to translate
here" syntax. For example as long as the Spanish locale (stored in
es.mo) has the string "Enable GRUB2's LVM support" translated then the
following code:

echo $"Enable GRUB2's LVM support"

Will print "Activa soporte LVM de GRUB2"

(Which is an example menuentry title from Super GRUB2 Disk.)

This is the same syntax supported by bash, but most people
(rightfully) don't use it due to security issues. grub-script's
implementation was made to avoid those security problems by (possibly
among other things) limiting it so that the only variables that can be
expanded from the translated string (msgstr) are variables that are
included in the string found in the source code (msgid).

So "all" you need to do, is replace the areas of grub-mkconfig that
spit out menuentry titles (and the few strings echoed in the grub.cfg)
so that rather than using gettext and expanding variable in
/etc/grub.d/10_linux variables to output a grub.cfg entry like:

menuentry "Debian GNU/Linux mit Linux 4.11" { ...

You would make grub-mkconfig output a set of lines like:

grub_distributor=3D"Debian"
linux_version=3D"4.11"
menuentry $"$grub_distributor GNU/Linux with Linux $linux_version" { ...

Which, with lang=3Dde, would show "Debian GNU/Linux mit Linux 4.11" in
the grub menu, and with lang=3Des might show "Debian GNU/Linux con Linux
4.11".

Major obstacles I foresee in this are

1: This will be yet another layer of shell quoting within shell
quoting from grub-mkconfig. This will have readability, stability
(things shouldn't break when an msgstr includes a quotation mark) and
security implications. We've had multiple problems related to properly
escaping quotes in translations in grub-mkconfig in the past. Let's
try not to repeat that mistake again.

2: Readability of the grub.cfg. I think that we can all agree that
menuentry $"$grub_distributor GNU/Linux with Linux $linux_version" is
not fun to read. grub-mkconfig already creates a grub.cfg that is very
intimidating and hard to understand for grub users. I think the long
complicated grub.cfgs created by grub-mkconfig are a large part of why
people think that grub is "too complicated". I hope that there is some
way to achieve translation at boot time without making the situation
of grub.cfg readability much worse than it already is.

3: In my above example I added two variables, $grub_distributor and
$linux_version. We're likely going to need to have a discussion about
namespacing variables used in the grub.cfg so that we don't get
conflicts with people's additions in places like custom.cfg. Also, you
should be on the lookout for security implications of expanding
variables even if you do get all of the quoting correct in the
grub-mkconfig step.

4: menuentry creates a new context for environment variables, similar
to a subshell / subprocess in bash. That means that if you want to
change $lang in a menuentry, the following will alone will *not* work:

lang=3Den
menuentry "Espa=C3=B1ol" {
  lang=3Des
}

because your menuentry will create a new context with a *copy* of
$lang, will change that copy, then will exit destroying the changed
copy and leaving you back with $lang having a value of "en". Super
GRUB2 Disk works around this by using configfile within the menuentry
to re-load the grub.cfg within the new context. This means that if you
change languages 20 times you will be 21 layers deep in submenus and
contexts (which users will only notice if they press escape to go to
the previous menu, or possibly cause an overflow if they're really
ambitious). I figured that was good enough for SG2D, but it's probably
not good enough for upstream grub. Now that I've said all that, it
looks like $lang may be special in this regard since quick test showed
that such a menuentry actually *did* successfully change the language
used for grub's interface. This may be a bug, or may be me
misunderstanding something.

5: Even if the above weren't the case, I can't see how re-executing
the grub.cfg after a language change can be avoided since you need to
re-run each menuentry command such that the title will expand to the
new different translation.

I don't have a lot of free time at the moment (I shouldn't have spent
it on this message in the first place to be honest) but I'll try to
help when I can and if you want to take code from Super GRUB2 Disk
that I wrote I am willing to say that my copyright assignment to grub
covers that code as well. That said 1: I Am Not A Lawer, 2: Do *not*
copy any code from SG2D or anywhere else without clearly stating where
it came from when you submit it to grub.

I hope that helps and I really hope you're able to add this feature!

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

