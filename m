Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhUzC-000820-JL
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 16:29:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhUzA-0007zD-9O
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:29:36 -0500
Received: from [140.186.70.92] (port=39682 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhUz9-0007yA-4F
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:29:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NhUz8-0002x7-0J
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:29:35 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:64030)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NhUz7-0002wx-IG
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:29:33 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o1GLTWVH008583
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 13:29:32 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_rdjomrK+W9hsSQ5yN8YeDQ)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KXY00I00DJ09B00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Tue,
	16 Feb 2010 13:29:32 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KXY0046RECHFYG0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Tue, 16 Feb 2010 13:29:05 -0800 (PST)
Date: Tue, 16 Feb 2010 13:28:04 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <2e59e6971002161311r2a9b1f6fn9b910f52d61f42c@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.1002161325590.16579@oretfbsg.Jrfg.Fha.PBZ>
References: <201002042201.17127.szymon@janc.net.pl>
	<835ef9791a743a0bc02df541c23d7ae6@webmail.rootnode.net>
	<4B7AA14D.507@gmail.com> <201002161958.09505.szymon@janc.net.pl>
	<2e59e6971002161311r2a9b1f6fn9b910f52d61f42c@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH][UPDATED] support for xz compression format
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
X-List-Received-Date: Tue, 16 Feb 2010 21:29:36 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_rdjomrK+W9hsSQ5yN8YeDQ)
Content-type: TEXT/PLAIN; format=flowed; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-2.sun.com id o1GLTWVH008583

y

Quoting richardvoigt@gmail.com, who wrote the following on Tue, 16 Feb 20=
10:

> On Tue, Feb 16, 2010 at 12:58 PM, Szymon Janc <szymon@janc.net.pl> wrot=
e:
>> Dnia wtorek 16 luty 2010 o 14:44:45 Vladimir '=CF=86-coder/phcoder' Se=
rbinenko
>> napisa=C5=82(a):
>>
>>> + #define VLI_MAX_DIGITS 9
>>> Are you sure it's 9? It gives only 63 and not 64 bits
>> It is a limitation of xz format.
>>
>>> + =C2=A0 if (! test_header(file) || ! test_footer(file))
>>> + =C2=A0 {
>>> Seeking to the end of file is very expensive on pxe. Can it be skippe=
d?
>> xz stores uncompressed data size at the end of file, without it file s=
ize can't
>> be set.
>>
>> gzio has same issue, it reads last 4 bytes of file to determine uncomp=
ressed
>> data size.
>
> Then maybe use of a more sensible format should be strongly
> encouraged.  For sequentially accessed devices like tape, it may be
> expensive to return to the header to add the size.  For flash memory,
> it may require an overwrite (and flash memory has fast random access,
> this is pretty much the only case to prefer a footer).  And formats
> which support pipelining of course can't rewind to update a header.
> But in general the archive will be read many times for each time it is
> created, so it's best to put the size in the place which is best for
> the decompressor.
>
> Since gzip format allows decompression in pipeline mode, it's a
> virtual certainty that nothing from the footer is required for
> processing.

   I know I've said this before, but it bears repeating: Don't forget abo=
ut=20
network booting!  This is precisely the problem for which we came up with=
 a=20
different solution for loading large compressed archives via tftp when PX=
E=20
booting.  The assumption, of course, is that you can size a buffer maxima=
lly=20
(with some sane maximum)  then shrink it once the archive has been=20
decompressed.  That's what we do and it's served us will with Legacy GRUB=
 for=20
years now.

  --S

--Boundary_(ID_rdjomrK+W9hsSQ5yN8YeDQ)--


