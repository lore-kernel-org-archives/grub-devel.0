Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ODfPk-00027q-2Z
	for mharc-grub-devel@gnu.org; Sun, 16 May 2010 11:06:00 -0400
Received: from [140.186.70.92] (port=58244 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ODfPg-00027Y-D7
	for grub-devel@gnu.org; Sun, 16 May 2010 11:05:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1ODfPe-0006GW-2N
	for grub-devel@gnu.org; Sun, 16 May 2010 11:05:56 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:33595)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1ODfPd-0006G9-TD
	for grub-devel@gnu.org; Sun, 16 May 2010 11:05:54 -0400
Received: by ewy8 with SMTP id 8so1223111ewy.8
	for <grub-devel@gnu.org>; Sun, 16 May 2010 08:05:52 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.72.138 with SMTP id m10mr1664106ebj.91.1274022351943; Sun, 
	16 May 2010 08:05:51 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Sun, 16 May 2010 08:05:51 -0700 (PDT)
X-Originating-IP: [93.203.37.170]
In-Reply-To: <20100513075528.GD21862@riva.ucam.org>
References: <AANLkTilP6B7FC_-a5ag1JbwqlEaDUY7RJ74Jjs34H1GM@mail.gmail.com>
	<20100513075528.GD21862@riva.ucam.org>
Date: Sun, 16 May 2010 17:05:51 +0200
Message-ID: <AANLkTikMfDobaZdX0izKW80tCvdLpvDzhGknMDQrSSNt@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-mkrescue without --image-type=floppy?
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
X-List-Received-Date: Sun, 16 May 2010 15:05:57 -0000

On Thu, May 13, 2010 at 9:55 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Wed, May 12, 2010 at 08:31:12PM +0200, C. P. Ghost wrote:
>> How does one create a floppy image with grub-mkrescue?
>>
>> Old documentation says that there's a --image-type=3Dfloppy
>> option, but it isn't there on grub-1.98. Do I have to use the
>> grub-mkrescue script from an older version (say, grub-1.96)
>> to create floppy images, or is there a better way?
>
> You don't need an option any more - the images produced by grub-mkrescue
> in 1.98 are valid floppy images as well as CD-ROM images.

Ah, yes, indeed. I should have tried it before asking.

Thank you very much,
-cpghost.

> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]

--=20
Cordula's Web. http://www.cordula.ws/

