Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NbD7e-0005BL-Nr
	for mharc-grub-devel@gnu.org; Sat, 30 Jan 2010 08:12:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NbD7d-0005BA-59
	for grub-devel@gnu.org; Sat, 30 Jan 2010 08:12:21 -0500
Received: from [199.232.76.173] (port=46730 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NbD7c-0005Ap-Om
	for grub-devel@gnu.org; Sat, 30 Jan 2010 08:12:20 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <hramrach@gmail.com>) id 1NbD7b-0001qT-AA
	for grub-devel@gnu.org; Sat, 30 Jan 2010 08:12:20 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:42285)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NbD7a-0001qE-St
	for grub-devel@gnu.org; Sat, 30 Jan 2010 08:12:19 -0500
Received: by fxm8 with SMTP id 8so3269494fxm.26
	for <grub-devel@gnu.org>; Sat, 30 Jan 2010 05:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=ivNIGsZy7L9uByyl/fCz5VCkgkW4MZGB4yL4WpTZXQ8=;
	b=qXrJqhyJtWDTU1zFs/JrZx4xYy6efytyi8jmyWUIm5xm2TY8xhlX5p8bFwZDb5qfly
	UJm5eR62mfxXEGN4A727JayJ83ArW1j/nl3+CNvgRkbOGMefpo1U98M4T8E45LtVXoeF
	tWn5GYz9Djzg/bpjpvNv/6xwtK1kpT7UaVTY0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=TAqhhE8HHhY7MIiWt3vOMaPXQUsm6qSuWyTNY6YdjboQ4Ea6UzupdXfGjJ0Op/qXTZ
	I5iRXaZ6d4yzfbdfqZMVlKxd03wq19PEbCEa8Go7AwvTvAp/w5NiyCEmf8XVcRLjB/yF
	EwAEcP7RJAv7BYeHqS8snPR6Eih5/IrelJiNY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.187.209 with SMTP id m17mr111174hbh.148.1264857137236; 
	Sat, 30 Jan 2010 05:12:17 -0800 (PST)
In-Reply-To: <4B63C058.6070901@gmail.com>
References: <4B63C058.6070901@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sat, 30 Jan 2010 14:11:57 +0100
X-Google-Sender-Auth: 548055c4d7fcdc27
Message-ID: <a5d587fb1001300511j5de8c76atd210a551265c0c76@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB FAQ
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
X-List-Received-Date: Sat, 30 Jan 2010 13:12:21 -0000

On 30 January 2010 06:15, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
> I'm working on updating the GRUB FAQ. =C2=A0So far I've got the following
> questions. =C2=A0Does anyone have any corrections or additional questions=
?

Ones that are missing would be:

* Do I have to install grub on my hardrive?

Because it should be noted that with some bootloaders it is not quite
easy or even possible at all to load the OS from a disk/partition
different from the one where the loader is installed but GRUB can
easily run form a rescue CD or an USB stick (or perhaps PXE - can it
already?). This is something that may not be obvious to people coming
from such simplistic bootloaders and it is one of the major advantages
of GRUB.

This brings the networking issues:

* Can grub be loaded over the network (such as over PXE) ?

  It most likely can as there is a kernel for pxelinux for loading any
floppy image and emulating a floppy so it should work like this at the
very least.

* Can grub load the system from the network?

I think it is somewhat possible with some additional PXE module not
part of grub mainline but I have never tried for myself.

These questions seem to be somewhat x86-pc-centric.

The ones concerning support for different platforms would be:

* What platforms does grub support?


* How do I install/run grub on my computer?

This is non-obvious. Installing on different platforms varies wildly.

For example, Apple's EFI is somewhat supported as it somewhat conforms
to the EFI standard but I could not get a conclusive answer how to run
grub on Apple x86 hardware. When I find a way that works on one
computer it would fail on another.


Thanks

Michal


