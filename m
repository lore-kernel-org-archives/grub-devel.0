Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hPLAF-0001Ej-5V
	for mharc-grub-devel@gnu.org; Sat, 11 May 2019 02:07:19 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57116)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1hPLAC-0001EQ-Tb
	for grub-devel@gnu.org; Sat, 11 May 2019 02:07:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1hPLAB-0003Py-KK
	for grub-devel@gnu.org; Sat, 11 May 2019 02:07:16 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:35115)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1hPLAB-0003OS-CQ
	for grub-devel@gnu.org; Sat, 11 May 2019 02:07:15 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:ECDHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1hPLA8-001xcW-ST>; Sat, 11 May 2019 08:07:12 +0200
Received: from p57bd9bb3.dip0.t-ipconnect.de ([87.189.155.179]
	helo=[192.168.178.95]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:ECDHE-RSA-AES128-GCM-SHA256:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1hPLA8-002A8U-IU>; Sat, 11 May 2019 08:07:12 +0200
Subject: Re: Debian Installer GRUB test image available
To: debian-powerpc@lists.debian.org
References: <304142f4-7393-7051-98b8-46da6f6dcade@physik.fu-berlin.de>
	<41AF1373-3EE4-4DC9-831A-079186F994CE@gmail.com>
	<e1bbc145-ee9b-e916-6151-20d9755b00a2@physik.fu-berlin.de>
	<8D07108B-9A27-4989-AA9F-5CC588F88B4A@gmail.com>
	<8aafed57-0e23-ad87-0540-ee297d228b25@physik.fu-berlin.de>
	<87ftptapiv.fsf@lonestar.fn.ogness.net>
	<5a638697-bb76-4ab0-5638-6a19be321679@physik.fu-berlin.de>
	<87pnoxyi7a.fsf@lonestar.fn.ogness.net>
	<2546f533-3454-b116-b3be-c34851d034ca@physik.fu-berlin.de>
	<871s15ki8z.fsf@lonestar.fn.ogness.net>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Openpgp: preference=signencrypt
Autocrypt: addr=glaubitz@physik.fu-berlin.de; prefer-encrypt=mutual; keydata=
	mQINBE3JE9wBEADMrYGNfz3oz6XLw9XcWvuIxIlPWoTyw9BxTicfGAv0d87wngs9U+d52t/R
	EggPePf34gb7/k8FBY1IgyxnZEB5NxUb1WtW0M3GUxpPx6gBZqOm7SK1ZW3oSORw+T7Aezl3
	Zq4Nr4Nptqx7fnLpXfRDs5iYO/GX8WuL8fkGS/gIXtxKewd0LkTlb6jq9KKq8qn8/BN5YEKq
	JlM7jsENyA5PIe2npN3MjEg6p+qFrmrzJRuFjjdf5vvGfzskrXCAKGlNjMMA4TgZvugOFmBI
	/iSyV0IOaj0uKhes0ZNX+lQFrOB4j6I5fTBy7L/T3W/pCWo3wVkknNYa8TDYT73oIZ7Aimv+
	k7OzRfnxsSOAZT8Re1Yt8mvzr6FHVFjr/VdyTtO5JgQZ6LEmvo4Ro+2ByBmCHORCQ0NJhD1U
	3avjGfvfslG999W0WEZLTeaGkBAN1yG/1bgGAytQQkD9NsVXqBy7S3LVv9bB844ysW5Aj1nv
	tgIz14E2WL8rbpfjJMXi7B5ha6Lxf3rFOgxpr6ZoEn+bGG4hmrO+/ReA4SerfMqwSTnjZsZv
	xMJsx2B9c8DaZE8GsA4I6lsihbJmXhw8i7Cta8Dx418wtEbXhL6m/UEk60O7QD1VBgGqDMnJ
	DFSlvKa9D+tZde/kHSNmQmLLzxtDbNgBgmR0jUlmxirijnm8bwARAQABtFRKb2huIFBhdWwg
	QWRyaWFuIEdsYXViaXR6IChGcmVpZSBVbml2ZXJzaXRhZXQgQmVybGluKSA8Z2xhdWJpdHpA
	cGh5c2lrLmZ1LWJlcmxpbi5kZT6JAlEEEwEIADsCGwMFCwkIBwMFFQoJCAsFFgIDAQACHgEC
	F4AWIQRi/4p1hOApVpVGAAZ0Jjs39bX5EwUCWhQoUgIZAQAKCRB0Jjs39bX5Ez/ID/98r9c4
	WUSgOHVPSMVcOVziMOi+zPWfF1OhOXW+atpTM4LSSp66196xOlDFHOdNNmO6kxckXAX9ptvp
	Bc0mRxa7OrC168fKzqR7P75eTsJnVaOu+uI/vvgsbUIosYdkkekCxDAbYCUwmzNotIspnFbx
	iSPMNrpw7Ud/yQkS9TDYeXnrZDhBp7p5+naWCD/yMvh7yVCA4Ea8+xDVoX+kjv6EHJrwVupO
	pMa39cGs2rKYZbWTazcflKH+bXG3FHBrwh9XRjA6A1CTeC/zTVNgGF6wvw/qT2x9tS7WeeZ1
	jvBCJub2cb07qIfuvxXiGcYGr+W4z9GuLCiWsMmoff/Gmo1aeMZDRYKLAZLGlEr6zkYh1Abt
	iz0YLqIYVbZAnf8dCjmYhuwPq77IeqSjqUqI2Cb0oOOlwRKVWDlqAeo0Bh8DrvZvBAojJf4H
	nQZ/pSz0yaRed/0FAmkVfV+1yR6BtRXhkRF6NCmguSITC96IzE26C6n5DBb43MR7Ga/mof4M
	UufnKADNG4qz57CBwENHyx6ftWJeWZNdRZq10o0NXuCJZf/iulHCWS/hFOM5ygfONq1Vsj2Z
	DSWvVpSLj+Ufd2QnmsnrCr1ZGcl72OC24AmqFWJY+IyReHWpuABEVZVeVDQooJ0K4yqucmrF
	R7HyH7oZGgR0CgYHCI+9yhrXHrQpyLkCDQRNyRQuARAArCaWhVbMXw9iHmMH0BN/TuSmeKtV
	h/+QOT5C5Uw+XJ3A+OHr9rB+SpndJEcDIhv70gLrpEuloXhZI9VYazfTv6lrkCZObXq/NgDQ
	Mnu+9E/E/PE9irqnZZOMWpurQRh41MibRii0iSr+AH2IhRL6CN2egZID6f93Cdu7US53ZqIx
	bXoguqGB2CK115bcnsswMW9YiVegFA5J9dAMsCI9/6M8li+CSYICi9gq0LdpODdsVfaxmo4+
	xYFdXoDN33b8Yyzhbh/I5gtVIRpfL+Yjfk8xAsfz78wzifSDckSB3NGPAXvs6HxKc50bvf+P
	6t2tLpmB/KrpozlZazq16iktY97QulyEY9JWCiEgDs6EKb4wTx+lUe4yS9eo95cBV+YlL+BX
	kJSAMyxgSOy35BeBaeUSIrYqfHpbNn6/nidwDhg/nxyJs8mPlBvHiCLwotje2AhtYndDEhGQ
	KEtEaMQEhDi9MsCGHe+00QegCv3FRveHwzGphY1YlRItLjF4TcFz1SsHn30e7uLTDe/pUMZU
	Kd1xU73WWr0NlWG1g49ITyaBpwdv/cs/RQ5laYYeivnag81TcPCDbTm7zXiwo53aLQOZj4u3
	gSQvAUhgYTQUstMdkOMOn0PSIpyVAq3zrEFEYf7bNSTcdGrgwCuCBe4DgI3Vu4LOoAeI428t
	2dj1K1EAEQEAAYkCHwQYAQgACQUCTckULgIbDAAKCRB0Jjs39bX5E683EAC1huywL4BlxTj7
	FTm7FiKd5/KEH5/oaxLQN26mn8yRkP/L3xwiqXxdd0hnrPyUe8mUOrSg7KLMul+pSRxPgaHA
	xt1I1hQZ30cJ1j/SkDIV2ImSf75Yzz5v72fPiYLq9+H3qKZwrgof9yM/s0bfsSX/GWyFatvo
	Koo+TgrE0rmtQw82vv7/cbDAYceQm1bRB8Nr8agPyGXYcjohAj7NJcra4hnu1wUw3yD05p/B
	Rntv7NvPWV3Oo7DKCWIS4RpEd6I6E+tN3GCePqROeK1nDv+FJWLkyvwLigfNaCLro6/292YK
	VMdBISNYN4s6IGPrXGGvoDwo9RVo6kBhlYEfg6+2eaPCwq40IVfKbYNwLLB2MR2ssL4yzmDo
	OR3rQFDPj+QcDvH4/0gCQ+qRpYATIegS8zU5xQ8nPL8lba9YNejaOMzw8RB80g+2oPOJ3Wzx
	oMsmw8taUmd9TIw/bJ2VO1HniiJUGUXCqoeg8homvBOQ0PmWAWIwjC6nf6CIuIM4Egu2I5Kl
	jEF9ImTPcYZpw5vhdyPwBdXW2lSjV3EAqknWujRgcsm84nycuJnImwJptR481EWmtuH6ysj5
	YhRVGbQPfdsjVUQfZdRdkEv4CZ90pdscBi1nRqcqANtzC+WQFwekDzk2lGqNRDg56s+q0KtY
	scOkTAZQGVpD/8AaLH4v1w==
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <ea160111-971c-25ef-ddf7-55fc9bc6b8b9@physik.fu-berlin.de>
Date: Sat, 11 May 2019 08:07:12 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <871s15ki8z.fsf@lonestar.fn.ogness.net>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.189.155.179
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 130.133.4.66
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 11 May 2019 06:07:18 -0000

CC-ing GRUB upstream.

The context are the new Debian installation ISOs which are now using GRUB
instead of Yaboot for booting the installer.

The debian-cd script which generates the ISO image with xorriso can be found
here:

> https://salsa.debian.org/images-team/debian-cd/blob/master/tools/boot/buster/boot-powerpc

This script uses files from the debian-cd_info.tar.gz tarball which has
been created in debian-installer natively on powerpc with the help of
this Makefile:

> https://salsa.debian.org/installer-team/debian-installer/blob/master/build/config/powerpc.cfg

It was noticed that the files bootinfo.txt.in and grub.chrp.in from GRUB
upstream have one interesting difference. The grub.chrp.in script defines
a partition in the boot-script tag while the bootinfo.txt.in does not
(see below).

On 5/11/19 1:22 AM, John Ogness wrote:
> On 2019-05-05, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:
>> If just removing the extra colon fixes the problem *and* also does not
>> break the boot using a CD-ROM (which currently works so it should be
>> tested it still does with the change), we should fix the bug upstream.
> 
> I would like to point out that ppc/bootinfo.txt does _not_ specify
> "&partition;". So I really wonder why System/Library/CoreServices/BootX
> is specifying it.

Both these files come from GRUB upstream. If you think those need to
be corrected, I would appreciate if you send a patch upstream. Since
GRUB 2.04 is due to be released within the next weeks, it probably
makes sense to include the fix for the release.

The bootinfo.txt is generated from bootinfo.txt.in which can be found
here:

> http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/boot/powerpc/bootinfo.txt.in

The BootX comes from the grub.chrp.in located in the same folder:

> http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/boot/powerpc/grub.chrp.in

> When I get some free time I'll try to find out where &partition; came
> from and why BootX is using it.
> 
> If you find some time, I think it would be interesting if we had a
> grub-boot test image where BootX is using:
> 
> <BOOT-SCRIPT>
> boot &device;:,\System\Library\CoreServices\grub.elf
> </BOOT-SCRIPT>
> 
> I suspect Apple users would then be able to "properly" boot from USB
> with:
> 
> boot usb0/disk:,\\:tbxi

Well, I can do a test build if you like with the file manually edited.

If that fixes the USB issue, we can just send a patch to GRUB upstream
to fix the issue just before the release.

Adrian


-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

