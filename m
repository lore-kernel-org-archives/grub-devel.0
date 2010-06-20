Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OQPDN-0002pi-50
	for mharc-grub-devel@gnu.org; Sun, 20 Jun 2010 14:25:53 -0400
Received: from [140.186.70.92] (port=44992 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OQPDJ-0002oL-NH
	for grub-devel@gnu.org; Sun, 20 Jun 2010 14:25:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OQPDH-0007LW-VN
	for grub-devel@gnu.org; Sun, 20 Jun 2010 14:25:49 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:55849)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OQPDH-0007LO-Qx
	for grub-devel@gnu.org; Sun, 20 Jun 2010 14:25:47 -0400
Received: by vws14 with SMTP id 14so609002vws.0
	for <grub-devel@gnu.org>; Sun, 20 Jun 2010 11:25:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Iagg0LiQaTNe0bXgB5xxEnFicCDQpBU4FTyBpMXyPp0=;
	b=RX97O3KBmpjL1I1aVtrBi+OSpGbuojGF3Z/awlvWdN7N4y/Q9oxyS/EH6MsYOCLQln
	/87CtHQJb4Otiy5DoeylvdibkFD0rHADC1A5wiUEfHy4bmlP1UPynw8be3L4kkLQvotk
	+3Ho+fL8Ap+HAQgKUx5+PZCIVaXCHR5YmvI4k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kk+ha9NrYlF+uAgou6GH9Y5I9ag4VUquh63gF4HotxsyQoZz4AqXIPq2P0tX07czy1
	FnhZeKjw/Dkp3I+8td+FH8ntQFtFUyDxxshyTKmbktuxghNq2PUqks8MUiLPD3kY7NQ6
	U2QkEj22/8tG/XCF8DwLESKbwjeTiDJy6pRa0=
MIME-Version: 1.0
Received: by 10.220.48.89 with SMTP id q25mr1338027vcf.73.1277058346752; Sun, 
	20 Jun 2010 11:25:46 -0700 (PDT)
Received: by 10.220.175.30 with HTTP; Sun, 20 Jun 2010 11:25:46 -0700 (PDT)
In-Reply-To: <1277025716.4952.4.camel@pracovna>
References: <1277025716.4952.4.camel@pracovna>
Date: Sun, 20 Jun 2010 13:25:46 -0500
Message-ID: <AANLkTimlbbLIcFST5gmnrjV0zukPE3-qmom8Cr7dZWkz@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] Simple USB hub support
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
X-List-Received-Date: Sun, 20 Jun 2010 18:25:51 -0000

On Sun, Jun 20, 2010 at 4:21 AM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote=
:
> Hi,
>
> included patch should make USB hubs operational.
>
> It works in the same simple way as whole GRUB2 USB support, i.e. USB hub
> and device must be connected to computer BEFORE uhci/ohci module is
> loaded.
>
> Note (mainly for Vladimir):
> Via hub are normally working also devices which I reported to be not
> functional on UHCI. So, from my point of view it looks like there is
> surely some problem in powering of UHCI root hubs on my computer. But I
> still don't know why only some devices are sensitive to this problem
> (all of them are not big consumers of power).

When connected via USB-HS hub, even low-speed and full-speed devices
enumerate under the EHCI, not UHCI.  So it's not surprising that the
behavior changes and the devices start working.

Can you verify the speed of the devices in question, and that the hub
is USB 2.0 high-speed?

>
> Best regards
> Ales
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

