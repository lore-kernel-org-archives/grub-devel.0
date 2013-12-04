Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VoKPB-0004jr-Gv
	for mharc-grub-devel@gnu.org; Wed, 04 Dec 2013 16:54:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VoKP8-0004e9-QO
	for grub-devel@gnu.org; Wed, 04 Dec 2013 16:54:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VoKP7-00021z-R0
	for grub-devel@gnu.org; Wed, 04 Dec 2013 16:54:46 -0500
Received: from mail-ie0-x233.google.com ([2607:f8b0:4001:c03::233]:36894)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VoKP7-00021j-LR
	for grub-devel@gnu.org; Wed, 04 Dec 2013 16:54:45 -0500
Received: by mail-ie0-f179.google.com with SMTP id x13so27807145ief.38
	for <grub-devel@gnu.org>; Wed, 04 Dec 2013 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=ltxXuRiVlgUWfIfce7KMNMw/2oBXJbwPrCO8AxisU8A=;
	b=hhuO5/96/ErbJsIQXOXyWUuGp12V53l/0nm4+OvSFAaJU2UncV7ooxs4k5Fq4htlF9
	MXYQnzVuPNz7HeRxQrqyueWtvSuzj8selcRIivWUnzpkFHeLNHHXRCSwUylnYOnmuBLA
	7J0WrIGttTVxBMBt+T7vNQEv7CeVtWXhPaWGZ5UsZrP5YnXbSJeCEgce5lO465+rh5Wz
	AdQpmfc3W7ClHPvlNUZx4RJMSDSpx3Rppc7Xi/UWy2woOA8hCoIy/JZyPs10N76XLM6Y
	v8Axp/1z9dezP0HfF6vYCAk3bMLsGjCno07RnJlalNSWycS9K44whZQH4wWRX/JnCce8
	dP0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=ltxXuRiVlgUWfIfce7KMNMw/2oBXJbwPrCO8AxisU8A=;
	b=LoMk499lmYcAAikBeT1ph/9z3wup5WeAHZKzBbtMHk4QCTPTPDVEpRhhxjNP9Nb+Jp
	/jkWIw49sxCxpnn7cYS6edjtpo3TvQSPLkCrAxSlEBPLZ1t843okkjrqy/nQe/fP+gBc
	BoZeGkZNx4TVh149gOlnvp1vKyqWExjeSA/EZ7sbns68bMx5g9+6pwfO8WqFXnfRJBlI
	hGVhHmCwdT+JkgmfJqU6OegbaWlr7x+oc428FUble0BGx6JlKpHVrTEg+x5YhLeNUbal
	ua/9N0UGZ5oYDXVO3WQKa6ib1Ek/7r5NqKF4Qc5Fhc3SLjAp8XVSdNiDKge7FwObxJKu
	+V7Q==
X-Gm-Message-State: ALoCoQm2EvhG5otTlzViZqbA46lj5dTMx+SdGuVYMLQui0zDzuZJitiP/DgouZzT+2HRAWm4QHl4S+AD0cXj5aJpNZGg7tC80IxawBILJxCfO1bdIYsUP2HKV11ReC7vzpjvWP9DuMSTQYXm1eEU9R1dzxSHPBdE72AiheKgYSUnRoq4y4eZuA3rU9vi2jXT3wlGr7Xz55v+
MIME-Version: 1.0
X-Received: by 10.42.61.147 with SMTP id u19mr37948262ich.36.1386194082338;
	Wed, 04 Dec 2013 13:54:42 -0800 (PST)
Received: by 10.64.81.17 with HTTP; Wed, 4 Dec 2013 13:54:42 -0800 (PST)
In-Reply-To: <20131204213904.GK16147@riva.ucam.org>
References: <20131204213904.GK16147@riva.ucam.org>
Date: Wed, 4 Dec 2013 13:54:42 -0800
Message-ID: <CADtfRCU-Yu6i-1Q+QNf4W0B1D9uHX64t_y65No+VdqXmqQUxbQ@mail.gmail.com>
Subject: Re: [PATCH] Fix grub-install with OS device name
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf302234d5de2d7304ecbc7565
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::233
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
X-List-Received-Date: Wed, 04 Dec 2013 21:54:47 -0000

--20cf302234d5de2d7304ecbc7565
Content-Type: text/plain; charset=ISO-8859-1

On Wed, Dec 4, 2013 at 1:39 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> * util/setup.c (SETUP): Accept new dev_is_drive argument.  If
> passed, don't map dev to a GRUB drive again.
> * include/grub/util/install.h (grub_util_bios_setup): Update
> prototype.
> (grub_util_sparc_setup): Likewise.
> * util/grub-install.c (main): Tell grub_util_bios_setup that
> install_drive has already been mapped to a GRUB drive.  Likewise for
> grub_util_sparc_setup, and pass install_drive rather than
> install_device.
> * util/grub-setup.c (main): Adjust call to GRUB_SETUP_FUNC.
>

Tested successfully on i386-pc in a QEMU VM.

-Jon

--20cf302234d5de2d7304ecbc7565
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On W=
ed, Dec 4, 2013 at 1:39 PM, Colin Watson <span dir=3D"ltr">&lt;<a href=3D"m=
ailto:cjwatson@ubuntu.com" target=3D"_blank">cjwatson@ubuntu.com</a>&gt;</s=
pan> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">* util/setup.c (SETUP): Accept new dev_is_dr=
ive argument. =A0If<br>
passed, don&#39;t map dev to a GRUB drive again.<br>
* include/grub/util/install.h (grub_util_bios_setup): Update<br>
prototype.<br>
(grub_util_sparc_setup): Likewise.<br>
* util/grub-install.c (main): Tell grub_util_bios_setup that<br>
install_drive has already been mapped to a GRUB drive. =A0Likewise for<br>
grub_util_sparc_setup, and pass install_drive rather than<br>
install_device.<br>
* util/grub-setup.c (main): Adjust call to GRUB_SETUP_FUNC.<br>
</blockquote><div><br></div><div>Tested successfully on i386-pc in a QEMU V=
M.</div><div><br></div><div>-Jon</div><div><br></div></div></div></div>

--20cf302234d5de2d7304ecbc7565--

