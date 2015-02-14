Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YMVgR-0002s5-Uu
	for mharc-grub-devel@gnu.org; Sat, 14 Feb 2015 00:54:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35533)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1YMTNL-0005ZL-88
	for grub-devel@gnu.org; Fri, 13 Feb 2015 22:26:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1YMTNH-0005t9-MD
	for grub-devel@gnu.org; Fri, 13 Feb 2015 22:26:34 -0500
Received: from web006.ispnoc.net ([178.21.20.23]:50373)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1YMTNH-0005sy-Fq
	for grub-devel@gnu.org; Fri, 13 Feb 2015 22:26:31 -0500
Received: from 236.193.187.81.in-addr.arpa ([81.187.193.236]
	helo=[192.168.1.68])
	by web006.ispnoc.net with esmtpsa (TLSv1:DHE-RSA-AES128-SHA:128)
	(Exim 4.85) (envelope-from <info@gluglug.org.uk>)
	id 1YMTND-0007RD-HL; Sat, 14 Feb 2015 04:26:27 +0100
Message-ID: <54DEC062.5040408@gluglug.org.uk>
Date: Sat, 14 Feb 2015 03:26:26 +0000
From: The Gluglug <info@gluglug.org.uk>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: arvidjaar@gmail.com
Subject: Re: [bug #44238] Add support for menu.c32 and vesamenu.c32
	in	lib/syslinux_parse
References: 20150213234024.48b03da1@opensuse.site
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 178.21.20.23
X-Mailman-Approved-At: Sat, 14 Feb 2015 00:54:25 -0500
Cc: lunar@torproject.org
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
X-List-Received-Date: Sat, 14 Feb 2015 03:26:36 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

<fchmmr> Lunar^, I updated to the latest GRUB and tested those 2
patches. Tails does indeed boot as you said. However, Trisquel
ISOLINUX menu now no longer appears: I see these 3 messages: "error:
syntax error.", "error: Incorrect command.", "error: syntax error.".
This is with Trisquel 7.0 GNOME, which you can find at
https://trisquel.info/
<fchmmr> Lunar^, shall we take this to #grub?
<fchmmr> Lunar^, this is with the very first patches that you sent. I
just noticed the follow-up patches that you posted to grub-devel; I'll
try those instead.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iQEcBAEBAgAGBQJU3sBiAAoJEP9Ft0z50c+UDEUIAIQK0BmGQSoD51yfV4xIcvfG
xC82w8ddJICSfo2YZjSbKdcKJZvOKzxZgeudx2f2OVkta2VbHbN6qtNl2IXWxtvH
JdMAK9wb/5NQXJ16EGTOYxuzB7eXpyzsY8P44c0O1nS3UxtFsyEGWxS5Mm/JJHMD
ROGluN8D2cIgD3vnqtiOl7nOQCqx7ReOdNkUAn454KazP6N7hThtB/XGmF07i3+x
HukKTnx5s19wnottlbL+yqaQiYLpdlM3ZyXZ49ZHA0V0b6ULuM07wPe06V2n698G
Kak4fqgZsW3SipMOdMJUCSRAbrZ2+CmPUhCpzwcwlIQFVQfU+OKED+xqhkL+Jwc=
=FdlH
-----END PGP SIGNATURE-----

