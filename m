Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PdY47-0005Jw-P9
	for mharc-grub-devel@gnu.org; Thu, 13 Jan 2011 20:02:55 -0500
Received: from [140.186.70.92] (port=41282 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PdY45-0005IK-Gm
	for grub-devel@gnu.org; Thu, 13 Jan 2011 20:02:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PdY44-0005SD-5x
	for grub-devel@gnu.org; Thu, 13 Jan 2011 20:02:53 -0500
Received: from mail-qy0-f169.google.com ([209.85.216.169]:33908)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PdY44-0005S7-1t
	for grub-devel@gnu.org; Thu, 13 Jan 2011 20:02:52 -0500
Received: by qyk7 with SMTP id 7so5557751qyk.0
	for <grub-devel@gnu.org>; Thu, 13 Jan 2011 17:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=8UQwB8pbu4Ihrr2rUzJ0+eQZlo/eB14Ey0fvu8K0Ze4=;
	b=hL5pbYbVwdd0vgyAMtGyZWfO/StucsMVyHqfSTnCu9+lb//fg+s0LYWMhVKAmW8nzW
	ibW3crfsIxXmfUvPIyfkjwjQNgofmUALi6C2Tu+WOqOR4TUxlLw4O/Mpn144Qdi6zwE3
	ZUqCRCvGbUnoieQXuJ/EEEsMqLGkpdxYgLneQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=np+cRgL/apQD9owhcnMT6S0iU/ForClc1oTUGsia6Yi7F54/yMTaL0zjEjHvMoX29A
	jMahStQYFnxLdeyq8GuSVnGpAfOLx6wSZkBVSd56Go1wQdpslN2WhJaPx8SEMJ1LKHa2
	n4wNDx1jhDx5O38X9GG7Wrrp4NlK5YHqKBGqI=
MIME-Version: 1.0
Received: by 10.224.2.79 with SMTP id 15mr84392qai.177.1294966971439; Thu, 13
	Jan 2011 17:02:51 -0800 (PST)
Received: by 10.220.168.200 with HTTP; Thu, 13 Jan 2011 17:02:51 -0800 (PST)
In-Reply-To: <AANLkTik2ggAQF0RFkD=K1BdAODuGe2qwt3b+WZ-s23qq@mail.gmail.com>
References: <AANLkTik2ggAQF0RFkD=K1BdAODuGe2qwt3b+WZ-s23qq@mail.gmail.com>
Date: Fri, 14 Jan 2011 01:02:51 +0000
Message-ID: <AANLkTinntN25yMQcNWsmR+eksnJV6S7NfR3=mkE-8Hd5@mail.gmail.com>
From: Matt Sturgeon <mttza1@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bugs in GfxMenu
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
X-List-Received-Date: Fri, 14 Jan 2011 01:02:54 -0000

Another major bug is that GRUB does not load fonts used by themes automatic=
ally.

update-grub or grub-mkconfig should parse the theme configuration file
(usually theme.txt) referanced by /etc/default/grub and load fonts in
the directory (and sub-directories) of the theme file.
Or, better still, fonts could be installed to /usr/share/grub/fonts,
/boot/grub/fonts or /boot/grub/fonts (depending on the directory
choosen by GRUB developers, not theme developers/users) and use that
as a standard directory to store fonts for autoload if called by the
choosen theme during the process of running update-grub or
grub-mkconfig.

Therefore, there is no neccisessity to place scripts into /etc/grub.d/
just to have GRUB include fonts.

On 14 January 2011 00:54, Matt Sturgeon <mttza1@gmail.com> wrote:
> Hi, as demonstrated by the attatched screenshots, the following key
> undesireble behaviour is beeing displayed by gfxmenu in GRUB 1.99:
>
> * No icons are beeing printed for Ubuntu (probobly all Operating Systems)
> * The selected pixmap is beeing drawn at a larger scale than the Boot Men=
u.
> * The boxes with pixmaps (Selected, Boot Menu and Terminal) should
> draw all content within the '_c.png' pixmap, as this is the center or
> "content" area or the pixmap - this is mainly noticed in the terminal,
> as the contend is printed OVER the north ('_n.png') pixmap.
> * =A0The Terminal prints a black background, even though the '_c.png' is
> designed to be used as the content-background.
>
> Thanks for the good work.
>

