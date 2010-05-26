Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OHPUH-0001Jg-6I
	for mharc-grub-devel@gnu.org; Wed, 26 May 2010 18:54:09 -0400
Received: from [140.186.70.92] (port=42009 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OHPUE-0001ER-JH
	for grub-devel@gnu.org; Wed, 26 May 2010 18:54:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <terry.simons@gmail.com>) id 1OHPUC-0003Vd-Av
	for grub-devel@gnu.org; Wed, 26 May 2010 18:54:06 -0400
Received: from mail-gx0-f221.google.com ([209.85.217.221]:50994)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <terry.simons@gmail.com>) id 1OHPUC-0003UY-8j
	for grub-devel@gnu.org; Wed, 26 May 2010 18:54:04 -0400
Received: by gxk21 with SMTP id 21so5041736gxk.14
	for <grub-devel@gnu.org>; Wed, 26 May 2010 15:53:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:reply-to:from
	:date:message-id:subject:to:content-type;
	bh=JOsRY8+IVfRUbLRd11VQJkzrI80LKghQoeWlaLpDbIA=;
	b=qoeP2DKimT5a0tAOTNH89qehiE7yl0yi00U9PRX2mKhZg0bRhieS8QCXN/zmg7xrET
	i223lhYj6PaLj64qXwEcIr6xxMpfNFRfN/Ucx3zaD6P4i+7i/T+WCiND9xj68t0ckSvO
	bilk2EXvskyow+W/ZBYjXUgxvFwSAy7c4ZYks=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:reply-to:from:date:message-id:subject:to:content-type;
	b=sE3gjj9854Bgb8Ja7RlRcHkO5SpbFM1p0+BZZSNK7bfR9nOeN73E535OMOUbepPLU2
	Mv+CfhhR9NBoclGNabMqrD9z4msSiGQScFlBnB42Jmxpy/giJgNcA0YjAmsSXaFWQE+/
	9flTw7pl93M/8alnFF5NPV5HvuKC8P0E/E3QU=
Received: by 10.231.120.159 with SMTP id d31mr7722484ibr.89.1274914437190; 
	Wed, 26 May 2010 15:53:57 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.146.7 with HTTP; Wed, 26 May 2010 15:53:37 -0700 (PDT)
From: Terry Simons <terry.simons@gmail.com>
Date: Wed, 26 May 2010 16:53:37 -0600
Message-ID: <AANLkTilQwXYmRtBc2j6SDYIc91ZKieHVoLq092cRn-cw@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Is it possible to build grub2 completely static?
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
X-List-Received-Date: Wed, 26 May 2010 22:54:07 -0000

Hi,

Is it possible to build a completely static version of grub2?

I tried to do this with:

CFLAGS="-static" ./configure; make

but that doesn't seem to do the trick.

I'm booting off a USB stick with a pre-packaged Linux "distro" that I
don't have a build toolchain for, and it would make my life easier if
I could just statically build grub2.

I'm dealing with GPT partitions, so I need grub2, but it's not
included with the distro I'm using.

Any help is appreciated.

Thanks!

- Terry

