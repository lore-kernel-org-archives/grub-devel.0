Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THfus-0006Xy-5T
	for mharc-grub-devel@gnu.org; Fri, 28 Sep 2012 15:08:02 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nils.faerber@kernelconcepts.de>) id 1THfup-0006WZ-Qq
	for grub-devel@gnu.org; Fri, 28 Sep 2012 15:08:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nils.faerber@kernelconcepts.de>) id 1THfun-0007fv-Rb
	for grub-devel@gnu.org; Fri, 28 Sep 2012 15:07:59 -0400
Received: from mail.kernelconcepts.de ([212.60.202.196]:40938)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nils.faerber@kernelconcepts.de>) id 1THdC7-0001qh-Hq
	for grub-devel@gnu.org; Fri, 28 Sep 2012 12:13:39 -0400
Received: from [192.168.2.135] by mail.kernelconcepts.de with esmtpsa
	(TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.72)
	(envelope-from <nils.faerber@kernelconcepts.de>) id 1THdBg-0005UW-6G
	for grub-devel@gnu.org; Fri, 28 Sep 2012 18:13:12 +0200
Message-ID: <5065CCB1.6060100@kernelconcepts.de>
Date: Fri, 28 Sep 2012 18:13:37 +0200
From: Nils Faerber <nils.faerber@kernelconcepts.de>
Organization: kernel concepts GbR
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:15.0) Gecko/20120827 Thunderbird/15.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: CPU MSR register "tweak" module?
References: <506597CE.9030703@kernelconcepts.de> <5065C944.7000607@gmail.com>
In-Reply-To: <5065C944.7000607@gmail.com>
X-Enigmail-Version: 1.4.4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 212.60.202.196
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
X-List-Received-Date: Fri, 28 Sep 2012 19:08:00 -0000

Am 28.09.2012 17:59, schrieb Vladimir '=CF=86-coder/phcoder' Serbinenko:
>> I did search through the docs and also had a brief look at the Grub
>> source but could not find something like that.
>=20
> This isn't done as of now. But it's easy to code. I'd recommend plungin=
g
> forward and coding it.

Oh boy - I feared a reply like that ;)

Since I have not done any Grub development yet, do you have some
keywords for me to get started? I.e. probably a very rough description
of how *you* would implement such a feature... it would help me to find
the right starting points.

Thanks!

Cheers
  nils

--=20
kernel concepts GmbH       Tel: +49-271-771091-12
Sieghuetter Hauptweg 48
D-57072 Siegen             Mob: +49-176-21024535
http://www.kernelconcepts.de


