Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a6143-00069S-AV
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2015 14:03:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42736)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1a613z-000691-U4
	for grub-devel@gnu.org; Mon, 07 Dec 2015 14:03:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1a613y-0006ZY-QX
	for grub-devel@gnu.org; Mon, 07 Dec 2015 14:03:07 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:36177)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1a613y-0006ZQ-H7
	for grub-devel@gnu.org; Mon, 07 Dec 2015 14:03:06 -0500
Received: by wmww144 with SMTP id w144so153245963wmw.1
	for <grub-devel@gnu.org>; Mon, 07 Dec 2015 11:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro-org.20150623.gappssmtp.com; s=20150623;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=bxpybNDtqNOx5ZZ4Kx2FwZ0kzUGh9erar6+LDsTW8c0=;
	b=jx1N5Hb/jCXlo1NpLP7GDctnRvA5nbJCGWzcvx9hyH5274eU1q2akinWtlOL9+fqap
	00WgOUVZbGqsKIU5hKaGvJDMLUFDEk/kybEzvEII02bAxUXoDyHWpwowB5YwSHiAJ4QI
	kwb4pK65+Fiwlp5+dnPsIhPyhAMFaQzyyUJ1qj2GDPiQlBR0IxPQ/6mZcIFbqdOecs3F
	HBKpd9JvCFvp81kmi94KHJyhGtoRF8WWqWercElBkhHZ0K8xdFAcLC5bW/ffeSOHrwIi
	f1nFE4l6IIgbfv8TdqTbf9Xw1ydhpG4seb4hwK4+07wjcENqWcAFsLU+Ecr98v37Exz5
	7RPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=bxpybNDtqNOx5ZZ4Kx2FwZ0kzUGh9erar6+LDsTW8c0=;
	b=UWvajhRv/qYlouqnOLJzD7xMWPI6TlHukseyEdlm/CREbsOWpxxFwM9RvPeASEFVeh
	xcUdu9mbKApnw//H93SAD1zqULykO285iXi/rF4GWA5YCpJYN5+qekTCWCwl1CyDn25q
	MMjK8GCmQk6g6UEZaix5XqVxeoofxvDhdeyJX5/Zw8ID4PzJAbD7StSFSRcOl6ZX5gKg
	HSu98FKp1FnivOxtwWpFlMWfQrAKzgyzQIwN/geMeexuJJkwm/LYkfba2dPqgNnLp3df
	kUppkylPYshRfokRG6Utazj9HG7xnyK14WPFZ2nbLSKlui15/R+uRB7RI+BDlXzXrbFB
	mWPg==
X-Gm-Message-State: ALoCoQn4WOVpw3E7BlxlY//DEgQduffeQ03MwN63jUEd4kfo6JpLjxRbJs4NgfLeHXe/3KPDUilE
X-Received: by 10.194.185.6 with SMTP id ey6mr35161352wjc.42.1449514985919;
	Mon, 07 Dec 2015 11:03:05 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	c13sm17761518wmd.14.2015.12.07.11.03.04
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 07 Dec 2015 11:03:05 -0800 (PST)
Date: Mon, 7 Dec 2015 19:03:03 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: State of ARM port
Message-ID: <20151207190303.GU1108@bivouac.eciton.net>
References: <565AACBA.7050503@gmail.com>
	<20151207170256.GS1108@bivouac.eciton.net>
	<5665C073.3090901@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5665C073.3090901@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Mon, 07 Dec 2015 19:03:09 -0000

On Mon, Dec 07, 2015 at 08:22:59PM +0300, Andrei Borzenkov wrote:
> >> 1. upstream U-Boot prefers extlinux for loading, CONFIG_API is
> >> considered edge case, deprecated. They do not consider GRUB valid reason
> >> to maintain it :)
> > 
> > Do you have any references to this?
> > (Not questioning it, sounds likely, but would like to read through
> > any existing discussions.)
> 
> https://www.marc.info/?l=u-boot&m=140881607132099&w=2
> http://lists.denx.de/pipermail/u-boot/2015-October/229915.html (full thread)

It stops at Rafal pointing out it's needed for FreeBSD though.

But certainly there seems to be an ideological clash here.

> https://github.com/openSUSE/perl-bootloader/pull/81#issuecomment-158543744

Hmm. They haven't reported any issues here, or to the Linaro cross-distro
mailing list.

> >> 3 depends on motivation to debug and fix issues; as long as GRUB is not
> >> considered there is none.
> >>
> >> So what should we do with this port?
> > 
> > Unsure.
> > 
> > I have had people start asking me for the arm64 variant, but if the
> 
> arm64 EFI grub port is used as standard in openSUSE. Only U-Boot
> platforms are moving away.
> 
> Or do you mean arm64 U-Boot?

Yeah, sorry, I meant arm64 U-Boot.

/
    Leif

