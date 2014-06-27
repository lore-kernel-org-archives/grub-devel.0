Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X0Pbz-0005Ao-0b
	for mharc-grub-devel@gnu.org; Fri, 27 Jun 2014 02:26:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37669)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1X0Pbr-00058f-PW
	for grub-devel@gnu.org; Fri, 27 Jun 2014 02:26:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1X0Pbl-00048z-M1
	for grub-devel@gnu.org; Fri, 27 Jun 2014 02:26:07 -0400
Received: from mail-we0-x22e.google.com ([2a00:1450:400c:c03::22e]:56083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1X0Pbl-00048v-EO
	for grub-devel@gnu.org; Fri, 27 Jun 2014 02:26:01 -0400
Received: by mail-we0-f174.google.com with SMTP id u57so4845541wes.33
	for <grub-devel@gnu.org>; Thu, 26 Jun 2014 23:26:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=qMExP/2QkjoAQsaG4dQdZeqCpR/H1tvor7q2nVL/+NI=;
	b=CEmEhJnC4w8+8WNk8wJG+JSmpNPjBpjDTHnOqsBeEVT+lbei2K1KU+gJULfOON1xRe
	k/RnYyXUbz8OavuHuaZhH3VCVIhJG0H/WE7WzJ05eslR1xkMY81NW4edFAHyZcdu7dJo
	5MiU7/BAnkHsoQmH2T/FLiGD29EwYz7oupQgM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=qMExP/2QkjoAQsaG4dQdZeqCpR/H1tvor7q2nVL/+NI=;
	b=F/+AVYSpOHnJSOjLWvx+cHoH+8MMRCySq8mC5HN/M/AQasyWiyC5FP1ElNLP7tkL8J
	XtA5aDsMQ6Y19RgFhERXQoMZfmYmzpRlmLBMcPJzoM6PGipu43mvUpOpw90MZJ3DrdVm
	BWZKj2oaHK3YsT4hU2kI3ur9jlzGfvcDNuF0KdzAnoMtlSUoCe4e7gqHznbKTdVwc4Pf
	V/whuzxbiHNHGERtEDjBA4H6DgLDpcmDS59FfCu5o218GKH/pATVIJqGF4GdfS0Sze5x
	RGdCvDA2ReMJ0XmjpBy0ITZNcMjAI64jzE1tm1mzQAecKtvnYSEZMmtjfoU3CcSfcwd6
	DzvA==
X-Gm-Message-State: ALoCoQm7OdUyYy4nLvubircY1tGNIKeN0oiB8RfDyJYfr4UTo8P2D0qAaoeRsaTtBHapqJeFaxsa
X-Received: by 10.194.134.70 with SMTP id pi6mr23749876wjb.1.1403850359672;
	Thu, 26 Jun 2014 23:25:59 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.223.12]) by mx.google.com with ESMTPSA id
	v17sm19229072wjr.33.2014.06.26.23.25.57 for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Thu, 26 Jun 2014 23:25:58 -0700 (PDT)
Date: Fri, 27 Jun 2014 09:26:05 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: PXE-Grub has no menu - File not found
Message-ID: <20140627092605.38ea0961@rsbsd.rsb>
In-Reply-To: <20140626195851.70df3c79@opensuse.site>
References: <CAPSTsksdDeQd9MCvZkorguiZifdy0CL3Bnisp=rxN87uO=Fp8g@mail.gmail.com>
	<20140608092200.55f3c290@opensuse.site>
	<CAPSTsksFgcqFepLAzw0HRd2GYHcZK9Jcf8w80Woh64d26dQpVQ@mail.gmail.com>
	<20140623223943.15d2a963@rsbsd.rsb>
	<20140624181900.10517d67@rsbsd.rsb>
	<20140626195851.70df3c79@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22e
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 27 Jun 2014 06:26:13 -0000


> How did you create your netboot directory and grub image? Your grub
> requests /boot/grub/i386-pc/normal.mod, *NOT* grub/i386-pc/normal.mod.
> It has wrong prefix.

my tftp & dhcp are running in a jail (consider it like a VM) and the
jail(VM)'s root (data/amd64) is NFS exported so that it can be mounted
as " / ro ".

My settings for tftp & dhcp:
tftp: -s /boot
dhcp for Grub: filename "grub/i386-pc/core.0";
dhcp for btx: filename "pxeboot";

As far as boot sequence goes, the tftp + dhcp combined path as
"/boot/grub/i386-pc/core.0" should be correct? Netboot dir made as:
cd /data/amd64 && grub-mknetdir --net-directory=3D./

Regards.

--=20
FreeBSD_amd64_11-Current_RadeonKMS

