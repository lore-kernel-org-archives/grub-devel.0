Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXo1H-0001C0-2g
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 10:33:03 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33028)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1hXo1E-0001Bo-SS
	for grub-devel@gnu.org; Mon, 03 Jun 2019 10:33:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1hXo1D-0001tn-G8
	for grub-devel@gnu.org; Mon, 03 Jun 2019 10:33:00 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:33551)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1hXo1D-0001qj-9X
	for grub-devel@gnu.org; Mon, 03 Jun 2019 10:32:59 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:ECDHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1hXo1A-002zyr-Vx>; Mon, 03 Jun 2019 16:32:57 +0200
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:ECDHE-RSA-AES128-GCM-SHA256:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1hXo1A-002Bp7-PO>; Mon, 03 Jun 2019 16:32:56 +0200
Subject: Re: GRUB failed to install on Fujitsu M10-4
To: Sonnie Hook <sonnie.hook@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
References: <CAKKxTjT5v-KqyxMV6ew=gEGZ+LBJO85=emAQqCNPvBXZTK5J2g@mail.gmail.com>
	<f2d16599-8462-bfdb-5bb4-bff8e854441d@physik.fu-berlin.de>
	<CAKKxTjRPpBJJaA6t7SxyRgAkqsMK961vtzCTnjGrbL-4g8VECw@mail.gmail.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Openpgp: preference=signencrypt
Autocrypt: addr=glaubitz@physik.fu-berlin.de; keydata=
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
Message-ID: <0c534212-526e-c8a1-ecba-3871f07ed70e@physik.fu-berlin.de>
Date: Mon, 3 Jun 2019 16:32:56 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <CAKKxTjRPpBJJaA6t7SxyRgAkqsMK961vtzCTnjGrbL-4g8VECw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Originating-IP: 160.45.32.140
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
X-List-Received-Date: Mon, 03 Jun 2019 14:33:02 -0000

On 6/3/19 4:18 PM, Sonnie Hook wrote:
> You are right. In the past few mails, the messages I pasted were all from rescue mode until I re-installed the whole OS tonight.
> Besides, after bind-mount those directories, those "Unknown device" errors disappeared. Manual installation of GRUB succeeded.
> `grub-ofpathname /dev/sda` output: /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0
> And... still can't open boot device :(

The best would be to ask Eric Snowberg from Oracle for advise. He has the most insight.

Adrian

> John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de <mailto:glaubitz@physik.fu-berlin.de>> 于2019年6月3日周一 下午9:47写道：
> 
>     On 6/3/19 3:37 PM, Sonnie Hook wrote:
>     > When installing Debian SPARC 10.0(2019-05-24) on Fujitsu M10-4, everything
>     > seemed OK except that the GRUB installation reported an EFI warning.
> 
>     Wait, you didn't say that there was an "EFI warning" when you posted this
>     to the debian-sparc mailing list. And there shouldn't be one as the machine
>     uses OpenFirmware plus GPT for the partitions tables.
> 
>     I forced to install GRUB on /dev/sda, finally the installation finished without any error...but failed to boot with "Can't open boot device".
>     >
>     > Then I re-installed the whole OS and before rebooting, I executed a shell and tried to find the real OBP boot path. 
>     > # chroot /target grub-ofpathname /dev/sda
>     > grub-ofpathname: error: failed to get canonical path of `/sys/block/sda'.
> 
>     You need to bind-mount /dev, /proc and /sys into the chroot before
>     that command works:
> 
>     # mount -o bind /dev /target/dev
>     # mount -o bind /proc /target/proc
>     # mount -o bind /sys /target/sys
> 
>     > It seemed that there was something wrong with GRUB installation , so I manually executed:
>     > # chroot /target grub-install  --force-extra-removable --force "/dev/sda"
>     > Installing for sparc64-ieee1275 platform.
>     > /proc/devices: fopen failed: No such file or directory
>     > Unknown device "/dev/sda2": No such device
>     > Unknown device "/dev/sda1": No such device
>     > Unknown device "/dev/sda1": No such device
>     > Unknown device "/dev/sda2": No such device
>     > Unknown device "/dev/sda1": No such device
>     > Unknown device "/dev/sda2": No such device
>     > Unknown device "/dev/sda3": No such device
>     > Unknown device "/dev/sda2": No such device
>     > /proc/devices: fopen failed: No such file or directory
>     > Unknown device "/dev/sda2": No such device
>     > /proc/devices: fopen failed: No such file or directory
>     > Unknown device "/dev/sda2": No such device
>     > /proc/devices: fopen failed: No such file or directory
>     > Unknown device "/dev/sda2": No such device
>     > Installation finished. No error reported.
> 
>     Those above error messages are also a result of the missing bind mounts.
> 
>     Adrian
> 
>     -- 
>      .''`.  John Paul Adrian Glaubitz
>     : :' :  Debian Developer - glaubitz@debian.org <mailto:glaubitz@debian.org>
>     `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de <mailto:glaubitz@physik.fu-berlin.de>
>       `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
> 

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

