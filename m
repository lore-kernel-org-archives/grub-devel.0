Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dz2aD-0007Uk-8t
	for mharc-grub-devel@gnu.org; Mon, 02 Oct 2017 11:24:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38309)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dz2aA-0007UT-EE
	for grub-devel@gnu.org; Mon, 02 Oct 2017 11:24:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dz2a6-0006HM-92
	for grub-devel@gnu.org; Mon, 02 Oct 2017 11:24:34 -0400
Received: from mout.web.de ([217.72.192.78]:60647)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dz2a5-0006Gf-V3
	for grub-devel@gnu.org; Mon, 02 Oct 2017 11:24:30 -0400
Received: from [192.168.178.22] ([87.155.232.102]) by smtp.web.de (mrweb101
	[213.165.67.124]) with ESMTPSA (Nemesis) id 0MNcV4-1dwGMU0DrG-007Gov;
	Mon, 02 Oct 2017 17:24:24 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<91b2d843-1c11-25ec-30ba-ad02b3aefdf8@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
Message-ID: <a32953d2-d41c-4f51-422c-161c37200ddc@web.de>
Date: Mon, 2 Oct 2017 17:24:23 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <91b2d843-1c11-25ec-30ba-ad02b3aefdf8@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K0:7f753ONVy1RRnXqeN5mPHh0kPJ33R+/IluzPuVlat0VJw8NMnVQ
	k4xOl3qlmCuTkf4m5Pawc+dZWHGpBIMytrgHJzGPMUEUBvhNHBj8+A0hGXlHY7wG1OWWl6K
	wl5EJkTbYZ4zzKKpGdmsrdiisbytKuNvSc7+f/XtO1mX0vqlhSGFQJfU7VBifphht2VvqvE
	rBdOj9sreHZWXYpOufJ0g==
X-UI-Out-Filterresults: notjunk:1;V01:K0:Zt260Nt45jU=:rckD8JJuBgHC29JMobv4rm
	fYTVNmwLn5KXUABxy4xsyKfmNFoYnQqRkNFY0hw7j1M252twKLyfYULe5DXZmHfxbAgYj2Z9Z
	fOi7kAYlzKWXXUg+9mK95bsnFkoWuypeqvSObblq8j2uc7NBNfG9k2Lt6+SHHMY/k6zvwvlGM
	7UM1CGWYjF/sm7KO0wlyOY/5RwEolyuf+YYXh+Q1vERYrxMriUs/0ilhomEbFQ+j8hKFiueLV
	g+e1xTqGLcRPcAw+EZNLCPvEKhGywgwrlKA1NcuRopLQmxDnsHi3BIUlRe65YAbel/MFfaiMw
	SY77Nlwpyqi3LxRPviZiLTKLDpVyNqVdg38Ht98olCkrKB0oP4y61JVLZU6MBg7sGd5H7UQTD
	5iRh6RXSarZ0ew5xSjBiklbjexBx7xuyCdB+Hw9bVVXpidZLxFfjCWfEJWpX9CRfjp5N0aBxv
	NAl6cA8r6mMfpKcSILOCJPHF9uVr38dGcNvc2qZKxYuMp5Dw5FEjEBsosEoeJ/nUwT2TfHLK9
	KnZtf3LqX9r2wGlB+nZRA1hZITDO1sFRMeltkH9SK8b1ALh5vLNb5Mrxf/Bi7pPFfFD9HTZoM
	OxujKMP53GQiI1nyUNxwAYtFr5SyrzMOBY8PN5w3yKLDVw99DVtzVREawE66XZtZ35pIAKN4G
	6wB1izSo/1rYXLJLY01jxitrJRAiyl/U4m6cQl4fhX7x9zlAVoekqGO9uo9XqXGzpD1Sh5mfu
	qRhFO+tiu3rndfJkxVMOGibJQ6vkQsupYfBMSEeEM6u2xd1a8BcCLKUcWdcPe0KPeF9NLCW4r
	C7lCGxm46MKLyTi6wGcr8nFww8Etvs6UpjEv1/AL9qNK06eyA0=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 217.72.192.78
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
X-List-Received-Date: Mon, 02 Oct 2017 15:24:36 -0000

Hi Adrian,

On 09/26/2017 09:16 PM, John Paul Adrian Glaubitz wrote:
> On 09/26/2017 08:57 PM, Frank Scheiner wrote:
>> Sorry, I'm a little occupied recently, but I was successful in installing and
>> using Grub to boot my Xserve G4 on Debian Sid this weekend. Haven't tried on other
>> G3 or G4 Power Macs yet, though.
> 
> Please try to perform some more testing. I'm especially interested in tests
> on 32-bit hardware to make sure we don't break anything there.

To speed up things I just used the disk(s) from the Xserve G4 with 
working Grub installation and Debian Sid (powerpc) in the machines I 
tested and tried to boot them with Grub, which succeeded* for all of the 
following machines (in the given order):

* Power Macintosh G4 (3,3 aka Gigabit)
* Power Macintosh G3 (1,1 aka Blue&White)

* Power Macintosh G4 (3,6 aka MDD)
* Power Macintosh G4 (3,5 aka QS 2002)
* Power Macintosh G4 (3,1 aka AGP)

*) Unfortunately I had some problems during my initial testing which 
cost me quite some time and made it necessary to reinstall Debian on the 
Xserve G4 on another disk (which cost even more time and multiple tries 
as the OF path to the disk partition containing yaboot couldn't be 
determined correctly on the Xserve G4). After testing the G3 where Grub 
was able to boot the machine, I observed multiple problems during 
execution of several programs (e.g. `time 7z b -mmt1` and `time 7z b` 
assumed four execution threads (!) and gave a decoding error and a 
segfault respectively during benchmarking, `halt` also segfaulted, 
hitting the power button powered the machine down instantly without a 
proper shutdown). On the next reboot the root file system was  damaged 
and no longer accessible. I gave up on the repair from a Debian 8 
installer CD-ROM, as there were hundreds of errors and because I 
remembered to have read somewhere that the early G3s had a buggy ATA 
controller installed, which could be one reason for the FS damage. On 
the other hand, the Xserve G4 showed an fsck error during startup with 
Debian Sid, too:

```
[...]
Begin: Will now check root file system ... fsck from util-linux 2.29.2
[/sbin/fsck.ext4 (1) -- /dev/sda3] fsck.ext4 -a -C0 /dev/sda3
Signal (4) SIGILL si_code=ILL_ILLOPC fault addr=0x8acd8c
fsck.ext4(+0x3466c)[0x92f66c]
linux-vdso32.so.1(__kernel_sigtramp_rt32+0x0)[0x1003f0]
/lib/powerpc-linux-gnu/libext2fs.so.2(ext2fs_get_mem+0x3c)[0x8acd8c]
/lib/powerpc-linux-gnu/libext2fs.so.2(ext2fs_get_mem+0x2c)[0x8acd7c]
/lib/powerpc-linux-gnu/libext2fs.so.2(ext2fs_open2+0x7f8)[0x8b5458]
fsck.ext4(+0xed68)[0x909d68]
fsck.ext4(main+0x614)[0x9071f4]
/lib/powerpc-linux-gnu/libc.so.6(+0x21254)[0x5b1254]
/lib/powerpc-linux-gnu/libc.so.6(__libc_start_main+0xdc)[0x5b145c]
fsck exited with status code 8
done.
Warning: File system check failed but did not detect errors
[...]
```

...but I initially did not pay that much attention to it and just 
assumed it could be a problem of the tools integrated in the initrd - 
exit code 8 is for an "operational error". But it could as well be, that 
the FS got corrupted on the Xserve G4 already and was fully destroyed by 
the G3.

After reinstalling Debian Sid on another ATA disk on the Xserve G4 - 
this time starting with Debian Jessie, I could finish my testing with 
the remaining Power Macintosh G4 types I have available. I did not 
observe the above mentioned FS issues with the reinstalled Debian Sid.

Despite these problems, all listed machines could be booted by Grub 
2.02-2 from Debian Sid during my tests as already mentioned. I booted 
Grub manually via `boot hd:2,grub.img`.

The root FS was an EXT4 formatted with Debian Wheezy (for G3 and G4 
(3,3)) and Debian Jessie (for G4 (3,1), G4 (3,5), G4 (3,6)). No separate 
partition for `/boot` was used.

As the Xserve G4 comes with an externally usable serial port by default, 
Grub was configured to also use this port as console. This machines (and 
I believe also the other listed machines) have two sets of input and 
output device NVRAM vars:

* `input-device`
* `output-device`

...and:

* `input-device-1`
* `output-device-1`

With the following NVRAM setting:

```
[...]
input-device            keyboard             keyboard
output-device           screen               screen
input-device-1          scca                 scca
output-device-1         scca                 scca
[...]
```

...and no keyboard connected, the OF interface falls back to the serial 
console, but the Grub menu is displayed only on the glass console and no 
interaction from the serial console is possible. With the settings reversed:

```
[...]
input-device            scca                 keyboard
output-device           scca                 screen
input-device-1          keyboard             scca
output-device-1         screen               scca
[...]
```

...and a keyboard connected, both OF interface and the Grub menu are 
using the serial console. No output was observed on the glass console. 
The embedded Grub config shown on [1] should actually configure Grub to 
use both glass and serial console, but it seems like the console device 
that is actually used depends on what is set for `input-device` and 
`output-device` in the NVRAM - or I'm doing something wrong.

[1]: https://lists.debian.org/debian-powerpc/2017/10/msg00005.html

Cheers,
Frank

