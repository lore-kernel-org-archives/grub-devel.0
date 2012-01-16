Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RnBnP-0000VS-TJ
	for mharc-grub-devel@gnu.org; Tue, 17 Jan 2012 11:22:03 -0500
Received: from eggs.gnu.org ([140.186.70.92]:43259)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1Rmob0-00084D-UB
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:35:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1Rmoau-0004kv-VV
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:35:42 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:29306)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1Rmoau-0004kp-RO
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:35:36 -0500
X-Authority-Analysis: v=2.0 cv=JJy5Qr2b c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=seg9fo12g4kA:10 a=i9zxtDuH7v0A:10 a=S1A5HrydsesA:10
	a=IkcTkHD0fZMA:10 a=xe8BsctaAAAA:8 a=mv0Ifvkhw-GQsWSkv14A:9
	a=QEXdDO2ut3YA:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:52201] helo=[10.1.1.230])
	by cdptpa-oedge03.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id FA/98-18618-4C3441F4; Mon, 16 Jan 2012 15:35:32 +0000
Message-ID: <4F1443C4.5060807@ubuntu.com>
Date: Mon, 16 Jan 2012 10:35:32 -0500
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:9.0) Gecko/20111222 Thunderbird/9.0.1
MIME-Version: 1.0
To: Thomas Nilsen <cumulusnimbus@gmail.com>
Subject: Re: Multiboot video mode request on EFI-gop
References: <CAHtC_A36sRnXhkABQT+V0nEc3267gg916HOeVDp-8S+qCADa0g@mail.gmail.com>
	<4F143983.7030407@ubuntu.com>
	<CAHtC_A23KN_uOr5TeTkOdYLw-=Db8eXU5QH-tJ9H50_hhAKbFw@mail.gmail.com>
In-Reply-To: <CAHtC_A23KN_uOr5TeTkOdYLw-=Db8eXU5QH-tJ9H50_hhAKbFw@mail.gmail.com>
X-Enigmail-Version: 1.3.4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
X-Mailman-Approved-At: Tue, 17 Jan 2012 11:22:02 -0500
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Jan 2012 15:35:48 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 1/16/2012 10:22 AM, Thomas Nilsen wrote:
> Hi,
> 
> I think i might have explained myself incorrect.
> 
> What i mean is:
> 
> 1. Grub2 runs very well on BIOS & (U)EFI bios. Nice graphics as
> requested in gfxmode etc.
> 
> 2. Grub2 loads multiboot kernel and gives it its requested
> videomode (from the videomode request part of multibootheader)
> 
> 3. Grub2 does NOT load multiboot kernel and gives it its requested 
> videomode. It seems to give it its mode, but the info is not right
> in the multiboot parameters.. So the "kernel" cannot tell what mode
> it is, where its LFB is and bpp etc.

Ahh, yes, this is because gop doesn't set a vesa mode and let you play
with the flat frame buffer.  You actually  make gop calls to perform
the IO for you.  Grub can leave the display in that state when passing
off to the kernel, but the kernel has to have its own KMS video driver
to take over; it can't just start poking at a frame buffer like it can
with VESA.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iQEcBAEBAgAGBQJPFEPEAAoJEJrBOlT6nu75SmgIAJq8XvbE8/g/dtwwVOmwLpgW
ahFS5MQU1CCvkmXE54GteIfMVmdLxiRgBdlLH8VxXr4CW19YpYyAWtoi+ib038QB
b7DeaReDw2WzYrikw7Ezt1mWejw7t4Ysv1eEjw0ppQlLMm+/Rnwf+qum5nddWeIh
ognAT03nqcu+AsOv7G++wiSltNLKXfACrjhdr/VRAmibGT1a5/er0z26evGW1U5/
eXWX5kSpsNDuMQILBKvVkLkACK8cC4apKkhATBGA2pGENPgys+fu7NzTJm/j16dt
sAuck2a+LpCEJ7os90JwouPVITLeQ05p07LwqJhMMfRkDApoIfgWYXGBFPlTbbE=
=EUzD
-----END PGP SIGNATURE-----

