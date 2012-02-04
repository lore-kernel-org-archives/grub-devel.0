Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RtoCO-0005IQ-SE
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2012 17:35:12 -0500
Received: from eggs.gnu.org ([140.186.70.92]:53073)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1RtoCJ-0005Ff-LS
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:35:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1RtoCF-0006SK-JX
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:35:07 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:52370)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1RtoCF-0006S5-9B
	for grub-devel@gnu.org; Sat, 04 Feb 2012 17:35:03 -0500
Received: by obbta7 with SMTP id ta7so7045975obb.0
	for <grub-devel@gnu.org>; Sat, 04 Feb 2012 14:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=0bY7L4qbyICfpmT4l0cPiA/5BurfXwIQb+nIBIXGMRg=;
	b=jGAiofuaSuWg+BwK2Tdt2uUdf/qjBDkdKsnrT4AHNM9xyhPvlFVMDEsohmHrV8qs+v
	p/mjlWGocj1FfTHFvHag+mFf3WM1YuZ35mhMWCmIoV3rzgOA3/XvlEpyuBZhaszABsdg
	oc/5q6u+qYoHpHLdPdGiXQdTg3PU7nvUDVzUc=
Received: by 10.182.160.2 with SMTP id xg2mr11402985obb.33.1328394902231; Sat,
	04 Feb 2012 14:35:02 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.10.193 with HTTP; Sat, 4 Feb 2012 14:34:22 -0800 (PST)
In-Reply-To: <1328181390.3572.74.camel@watermelon.coderich.net>
References: <1328181390.3572.74.camel@watermelon.coderich.net>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sat, 4 Feb 2012 14:34:22 -0800
Message-ID: <CAHh2SOQps3sbHNJ_hp-i7s2SBCbo6Vz=mLkhUO8S7Rfc1rjWjQ@mail.gmail.com>
Subject: Re: [PATCH] Don't create grubenv on ZFS
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Sat, 04 Feb 2012 22:35:11 -0000

On Thu, Feb 2, 2012 at 3:16 AM, Richard Laager <rlaager@wiktel.com> wrote:
> GRUB can't write to ZFS. =A0Creating a grubenv file leads to a misleading
> "sparse file not allowed" error on boot. =A0The attached patch for
> grub-install skips the creation of a grubenv file on ZFS.

I think that not writing /boot/grub/grubenv is a poor work around for
the problem of grubenv not being writable.

1: Even if it doesn't now, I would expect an error message when
save_env is run and no grubenv is present, so there should be an error
message either way.

2: There are uses for grubenv that do not involve writing to it at
boot. Fedora's grub2 documentation recommends grub-set-default as the
best way to change the default menu entry:
http://fedoraproject.org/wiki/Grub2#Setting_default_entry and if I
understand correctly this should continue to work on any filesystem
which grub can read.

3: It can't be determined with certainty that grubenv will be
writeable at boot. I have run into problems where I installed grub to
an SD card and then flipped the write protect switch on the card,
which could not have been anticipated at grub-install time. For this
reason I think the focus should be on graceful degradation and
understandable error messages when save_env is called with a read only
grubenv (and possibly there should be ways to disable calls to grubenv
in grub-mkconfig, especially in the case of Ubuntu's recordfail
modifications).

I do however think that some utilities should warn (but not otherwise
change their behavior) when grubenv does not appear to be writable.
The prime example of this would be grub-reboot. When grub-reboot is
called with a filesytem / abstraction which will prevent grub from
writing to the grubenv at boot, grub-reboot cannot possibly function.
It already degrades to basically having no effect, so there is no harm
in making the changes to grubenv on the off chance the user knows
better, but it should produce a clear warning that grub-reboot cannot
function without a grubenv writeable by grub at boot.

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

