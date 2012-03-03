Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3pwI-00074g-MB
	for mharc-grub-devel@gnu.org; Sat, 03 Mar 2012 09:28:02 -0500
Received: from eggs.gnu.org ([208.118.235.92]:49589)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordi@gnu.org>) id 1S3pwF-00074a-VV
	for grub-devel@gnu.org; Sat, 03 Mar 2012 09:28:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordi@gnu.org>) id 1S3pwD-0005a7-Th
	for grub-devel@gnu.org; Sat, 03 Mar 2012 09:27:59 -0500
Received: from flatline.sindominio.net ([213.27.140.72]:47235)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordi@gnu.org>) id 1S3pwD-0005a1-MR
	for grub-devel@gnu.org; Sat, 03 Mar 2012 09:27:57 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 3365F262967
	for <grub-devel@gnu.org>; Sat,  3 Mar 2012 15:27:56 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id gPpNy1dSIo5Y for <grub-devel@gnu.org>;
	Sat,  3 Mar 2012 15:27:54 +0100 (CET)
Received: from aigua.oskuro.net (14.109.221.87.dynamic.jazztel.es
	[87.221.109.14])
	by flatline.sindominio.net (Postfix) with ESMTPA id 11AB7262859
	for <grub-devel@gnu.org>; Sat,  3 Mar 2012 15:27:54 +0100 (CET)
Received: by aigua.oskuro.net (Postfix, from userid 1000)
	id 978E7CA010A; Sat,  3 Mar 2012 15:27:53 +0100 (CET)
Date: Sat, 3 Mar 2012 15:27:53 +0100
From: Jordi Mallach <jordi@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Device instability, gettext and default
Message-ID: <20120303142753.GB10790@aigua.oskuro.net>
References: <4F521E88.7070401@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F521E88.7070401@gmail.com>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 3.2.0-1-amd64 x86_64)
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 213.27.140.72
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
X-List-Received-Date: Sat, 03 Mar 2012 14:28:01 -0000

On Sat, Mar 03, 2012 at 02:37:12PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Attached patch changes it to the use of IDs specified by --id but
> keeps title possiblity for backward compatibility. Any comments?

Massive +1 here!

This was something that bugged me quite a lot. Thanks for squeezing it
into 2.0!

--=20
Jordi Mallach P=C3=A9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

