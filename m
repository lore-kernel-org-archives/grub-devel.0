Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YlhPe-0007qq-Jb
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2015 13:29:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40084)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlhPc-0007qj-AF
	for grub-devel@gnu.org; Fri, 24 Apr 2015 13:29:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlhPX-0000Is-4D
	for grub-devel@gnu.org; Fri, 24 Apr 2015 13:29:12 -0400
Received: from mail-la0-x22f.google.com ([2a00:1450:4010:c03::22f]:35661)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlhPW-0000Ik-Tf
	for grub-devel@gnu.org; Fri, 24 Apr 2015 13:29:07 -0400
Received: by labbd9 with SMTP id bd9so40288871lab.2
	for <grub-devel@gnu.org>; Fri, 24 Apr 2015 10:29:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=k/XxAAa8jE/uk+5Fq5Z1p861SXWux9WamlEzJqOW4es=;
	b=PjomLdIBPm+BExN0Pc+9LbT+cSJTSXg9HB0mfdq8ek50OnRUQRsnfD3PRMKMGCeWdr
	g63N1/LGlIzvbQKkBC1mK/trquP+t7ccsLZlfdszmajmyCcPj0eG3G5ERbk71hObki/m
	GTtQxxdl35QlJpHUiN6bjVzDAZvr/Anq3UomVKx2Eb3PtGVY+R7Jo1FWGfaWG/qf49I8
	g424N1xp0ojQ64ZuRozbMa+VI+rPjTeJ/x+Kdh0+6vlGIMu7KkT531mAcgPI0GZxfio7
	EIibK9SxlUEmieu4Z5RWp2zVplUWtaKNy1CS5RoiCL1F3imtrDv+jd3iv6KJW+OvXQ9U
	23Gg==
X-Received: by 10.153.4.43 with SMTP id cb11mr7948372lad.122.1429896546061;
	Fri, 24 Apr 2015 10:29:06 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id 7sm2762428lax.44.2015.04.24.10.29.04
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 24 Apr 2015 10:29:05 -0700 (PDT)
Date: Fri, 24 Apr 2015 20:29:03 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: David Johnson <david.m.johnson158@gmail.com>
Subject: Re: grub2 dev
Message-ID: <20150424202903.076c7f05@opensuse.site>
In-Reply-To: <CAP7DPyaTjnBY2h1sz28XU7uOa00PG3HKxaB7+hYHXO5FCG7JoQ@mail.gmail.com>
References: <CAP7DPyaTjnBY2h1sz28XU7uOa00PG3HKxaB7+hYHXO5FCG7JoQ@mail.gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22f
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Fri, 24 Apr 2015 17:29:13 -0000

=D0=92 Fri, 24 Apr 2015 07:52:19 -0400
David Johnson <david.m.johnson158@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> I would like to subscribe to the dev team emails, but I also have a
> question.
> Where do you maintain documentation for the new grub2 standard?
> I want to do a load of grub2 over uefi secureboot over pxe, but I wasn't
> certain how to set that up, if current versions can set it up. If not, are
> there methods and standards to maintain when programming for such an
> eventuality, as I now have the necessity to make something boot in just
> that way.

You can subscribe to grub-devel on grub project page on
savannah.gnu.org.

To boot over PXE with secure boot enabled you need image signed with
key accepted by your firmware. Both are outside of scope of grub. There
are a lot of tutorials how to enroll your key and sign EFI binary.

