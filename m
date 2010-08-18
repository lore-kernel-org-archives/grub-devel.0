Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Olo8d-0008PK-L1
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2010 15:17:27 -0400
Received: from [140.186.70.92] (port=55009 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Olo8Y-0008DM-Uj
	for grub-devel@gnu.org; Wed, 18 Aug 2010 15:17:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1Olo8J-00054f-AH
	for grub-devel@gnu.org; Wed, 18 Aug 2010 15:17:12 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:44286)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1Olo8J-00054Y-08
	for grub-devel@gnu.org; Wed, 18 Aug 2010 15:17:07 -0400
Received: by eyg7 with SMTP id 7so685286eyg.0
	for <grub-devel@gnu.org>; Wed, 18 Aug 2010 12:17:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hoo9kEO/yzxl8C3SnFaC78s/1qh88UfdsshKGVZOLik=;
	b=UGi5aIgVmO5CTotzlgwMzMun4tiKJBmbajyvXn9Ntnyy7qVTD0+uCDEPH6COLYtE2K
	ZkOq460bvYAz7e/pwQshU3+2moAVnEGlTnq9WOZm8dsQY7y5IjCaqKCZMLeanQbnm+GJ
	g2H6K731DaVfSFg+5c6R5N81WrLwEdgCqqL6Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xoRU8XKz2sGsmoMTpnJnN3z2QJ71sTKce/l8DkLsX0tf/ONtN9YqxHSL66Smc6n0gg
	31GaXFhcZodfkQ1PikTttlvdRZK88+2S9dGtGB12jh2s+5tQeGyXiPaWGiM4o1m4AvBp
	hyWfxHJXKcCfEP7aoe03UZKFPba743bjEo9cw=
MIME-Version: 1.0
Received: by 10.213.10.147 with SMTP id p19mr648705ebp.66.1282159026173; Wed,
	18 Aug 2010 12:17:06 -0700 (PDT)
Received: by 10.213.34.9 with HTTP; Wed, 18 Aug 2010 12:17:06 -0700 (PDT)
In-Reply-To: <20100818175726.GF2632@caffeine.csclub.uwaterloo.ca>
References: <4C698F9F.1080609@post.cz>
	<AANLkTin8fYqFLm7A4J_jSYxa5tsFhGKR99wE8LjVNZ9r@mail.gmail.com>
	<AANLkTikQNgE+ARrja6npqrRVO_DY9m2nquxF+Q92G5YE@mail.gmail.com>
	<20100818144402.GD2632@caffeine.csclub.uwaterloo.ca>
	<AANLkTinCd9o7iJT+f9QPB2sQ+KapX2L5SQ7EsP-Rp3xb@mail.gmail.com>
	<20100818175726.GF2632@caffeine.csclub.uwaterloo.ca>
Date: Thu, 19 Aug 2010 04:47:06 +0930
Message-ID: <AANLkTin4ovShRK8GarxQp+coi0S7asNSqFdLRjGx4qp7@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: my thoughts about grub 2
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
X-List-Received-Date: Wed, 18 Aug 2010 19:17:25 -0000

Hi,

On Thu, Aug 19, 2010 at 3:27 AM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
> On Thu, Aug 19, 2010 at 03:18:53AM +0930, Brendan Trotter wrote:
>> Um, what?
>
> Well at least update-grub reads from /etc to generate the final config
> (which is still /boot/grub/grub.cfg, so it does go in /boot, but since
> it is generated (at least on my debian system), I don't consider it
> config anymore).
>
>> Imagine you've got 3 OSs: Hiaku, FreeDOS and ReactOS. Given that none
>> of these OSs normally have an "/etc" directory, which "/etc" should be
>> used to store GRUB's configuration?
>
> Well whichever one is responsible for generating the grub.cfg could
> store the files wherever is normal on that OS.
>
>> Perhaps you're saying that GRUB should be useless for anything that
>> isn't a Unix clone. In that case, imagine you've got 3 Unix clones. Of
>> course all of them want to automatically update their boot loader's
>> configuration when their kernel is updated, and they can't all share
>> the same "/etc". Does the user nominate one Unix clone as "working"
>> and let the other 2 OSs fail?
>
> I honestly don't personally care at all about any OS that isn't a unix
> clone anymore. =A0Fortunately, I am only a grub user and not one of the
> developers. =A0They seem to care.

You missed my point - it doesn't work for Unix clones either. You
could even have 2 copies of the exact same OS (something like Ubuntu)
installed on the same computer (in different partitions), and it fails
because both copies of the OS can't share the same "/etc". Any changes
to "/etc" done by one copy won't be seen by the other copy.

>> Using a separate partition for "/boot" that contains GRUB's
>> configuration for all OSs worked (at least in theory) because all OSs
>> that are installed could mount that partition without conflicts (as
>> long as you use a file system that all OSs understand).
>
> grub2 certainly has no issue with that. =A0The default is to use grub.cfg
> in the /boot/grub directory.
>
>> I was talking about boot managers, not boot loaders.
>
> Why should there be a difference?

A few sayings come to mind:
- "Write programs that do one thing and do it well" (
http://en.wikipedia.org/wiki/Unix_philosophy )
- "jack of all trades" (
http://en.wikipedia.org/wiki/Jack_of_all_trades,_master_of_none )

A boot manager can be very simple to install and very simple to
configure. You should probably take a look at a few (I created a list
including URLs earlier). A few of them even claimed to have "single
click configuration" because they automatically detect installed OSs.

A pure boot loader (something without "boot manager" features, that is
designed specifically for one OS only) typically needs a single
command to install and doesn't need any configuration.

>> Conceptually you have a boot manager (to select which OS to boot) that
>> doesn't really need to care about any of the details for any
>> particular OS; plus a boot loader for each OS which is designed
>> specifically for that OS (and doesn't really need to care about other
>> file systems, etc). The difference between them often gets blurred
>> because feature creep is tempting (for example, a lot of the boot
>> managers I looked at earlier had features for creating/removing
>> partitions, even though this is normally done using separate utilities
>> designed for the purpose, like fdisk, parted, etc; and a lot of boot
>> loaders are probably able to chainload).
>>
>> GRUB is different in that it's intended to be a boot manager and a
>> boot loader for many OSs (and isn't primarily intended for a single
>> role); and I'd guess that is the reason it has to be too complex to be
>> "user friendly" for any specific role.
>
> Almost every x86 boot loader for linux has also been a boot manager
> (through chainloading if nothing else). =A0Even the ntldr can do that. =
=A0It
> seems to me that a boot manager is a stripped down boot loader that
> doens't do very much. =A0Seems like a completely useless piece of softwar=
e
> to me. =A0I don't get it.

SYSLINUX is a collection of pure boot loaders. ELILO is a pure boot
loader too. In the old days so was loadlin. If I remember correctly,
early versions of Linux also had a boot loader built directly into the
kernel (but I think that was only for booting from floppies). GRUB,
LILO, SILO and PALO are a mixture. I can't think of any other Linux
loaders.


Cheers,

Brendan

