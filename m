Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Soclc-0001ND-DL
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2012 11:54:24 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35806)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoclV-0001K7-Gb
	for grub-devel@gnu.org; Tue, 10 Jul 2012 11:54:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoclI-0005lt-6I
	for grub-devel@gnu.org; Tue, 10 Jul 2012 11:54:17 -0400
Received: from mail-gg0-f169.google.com ([209.85.161.169]:46580)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoclH-0005lH-U9
	for grub-devel@gnu.org; Tue, 10 Jul 2012 11:54:04 -0400
Received: by ggm4 with SMTP id 4so165766ggm.0
	for <grub-devel@gnu.org>; Tue, 10 Jul 2012 08:54:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=7mp8In+/fQBhB7u+2nG22ANEdkMbyQ1YMe5Asy6Dbdw=;
	b=hE3yGc8AFqWiAzQwGNrSULSSylp5yAQT9KM4nxiPXsHucRzRxNLRTjrJTtwdWwYf9E
	MOSLOJ0CVBRiQsXEhhFoY/WciTequuQd2YrXgafn0nWLdRfqlrioXfa9F3V65q82vcxV
	8DcLlMvB+9LsswYW3eo10F+WxpM6TeB1wXcKwm0fOs5omVlM/MV+xwL+D6NSyHRByvQH
	hCbRPgRNjc1zdHcnIwT0lFt9c+LV6PUpZx03UwYOee5aJfu5Nnbs25AmK4v7oc5VCFN7
	JXW9oAVMC77wjsEmHdvedDyZQfArW8Y3HD3RrCi5NZg7Al1/kjLishPqjY+qht2MMm84
	sQ2w==
MIME-Version: 1.0
Received: by 10.66.72.163 with SMTP id e3mr53319561pav.42.1341935641928; Tue,
	10 Jul 2012 08:54:01 -0700 (PDT)
Received: by 10.68.196.233 with HTTP; Tue, 10 Jul 2012 08:54:01 -0700 (PDT)
In-Reply-To: <5CB4CA6B-9C7D-4683-9F9A-3DA7B32EAFD0@colorremedies.com>
References: <1341873508.37363.YahooMailNeo@web171405.mail.ir2.yahoo.com>
	<CAO_2OxX2mP_Q9U+4TY8EmJSxeDwjg8f4=Xif5bna-SUdNzfO2Q@mail.gmail.com>
	<5CB4CA6B-9C7D-4683-9F9A-3DA7B32EAFD0@colorremedies.com>
Date: Tue, 10 Jul 2012 10:54:01 -0500
Message-ID: <CAO_2OxWC=VNVVDVj9SPGC7jOaF2UVU1WbkCkC4vEuq7nD-RxPQ@mail.gmail.com>
Subject: Re: Secure Boot. Why don't you take the wind out of their sails?
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.161.169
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
X-List-Received-Date: Tue, 10 Jul 2012 15:54:22 -0000

On Tue, Jul 10, 2012 at 12:04 AM, Chris Murphy <lists@colorremedies.com> wr=
ote:
>
> On Jul 9, 2012, at 7:23 PM, richardvoigt@gmail.com wrote:
>>  All
>> systems ship with verification disabled, and all the major motherboard
>> manufacturers have indicated that secure boot will always stay an
>> opt-in mechanism.
>
> This is mystifying because it directly contradicts the Microsoft Windows =
hardware certification requirements, which require that to get the made for=
 Windows 8 certification, the hardware must be UEFI, must implement Secure =
Boot, must have it enabled by default (except servers), and must have a Mic=
rosoft key included. It also requires a user chooseable option to disable S=
ecure Boot on x86, but not ARM.

Maybe I'm missing something, but when I read this, it doesn't say the
hardware must have Secure Boot enabled by default.  Rather, it must be
enabled by the OEM as part of the Windows preinstallation process, so
that it's enabled when it reaches the end user.  System builders are
still going to purchase UEFI Secure Boot-capable motherboards with
Secure Boot disabled-by-default, and they will "just work" if you want
to install Linux.  End-users who bought pre-installed Windows will
have to change the configuration option in system setup, which for
someone planning to install a new OS from scratch is not a major
hurdle.  It will be a minor road bump for people using live-CD style
media (including USB), but won't be a showstopper if the user actually
has permission from the computer owner to boot the alternate media.
What likely is that it will prevent unauthorized (by the owner)
rebooting public computers using alternate media, but that's not
exactly a valid scenario to begin with.

ARM is a red herring, IMO.  Pretty much all ARM processors include
some sort of code security module that blocks external access to the
bootloader without the correct reprogramming key.  This is pretty
standard for embedded systems, and has been for decades.  Most
embedded systems aren't designed to boot from removable media.

Most tablets don't give the end user root privilege.  That's a shame,
and something we should work to fix, but going around telling everyone
that the world will end if Microsoft gets Secure Boot onto media
devices is just dishonest.  Those devices have been locked down
already, and the world didn't end.

