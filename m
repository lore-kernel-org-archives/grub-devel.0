Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGarz-00061U-CS
	for mharc-grub-devel@gnu.org; Mon, 24 May 2010 12:51:15 -0400
Received: from [140.186.70.92] (port=45445 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGarv-0005x5-Df
	for grub-devel@gnu.org; Mon, 24 May 2010 12:51:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OGarj-0005Xq-Vo
	for grub-devel@gnu.org; Mon, 24 May 2010 12:51:03 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:52803)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OGarj-0005XO-Rj
	for grub-devel@gnu.org; Mon, 24 May 2010 12:50:59 -0400
Received: by wwi14 with SMTP id 14so2776054wwi.0
	for <grub-devel@gnu.org>; Mon, 24 May 2010 09:50:57 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.216.159.8 with SMTP id r8mr3810793wek.198.1274719854499; Mon, 
	24 May 2010 09:50:54 -0700 (PDT)
Received: by 10.216.28.209 with HTTP; Mon, 24 May 2010 09:50:53 -0700 (PDT)
X-Originating-IP: [93.203.38.95]
In-Reply-To: <4BF9CEB4.40502@gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
	<AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
	<AANLkTik2lzjb6fSQtQxKLT74tZT29E8ED5xf3fwK6wyA@mail.gmail.com>
	<4BF43302.6080106@gmail.com>
	<AANLkTikfVzzQnIUyOKr6SqAuanrDSB_uoHV-3aWLBz8e@mail.gmail.com>
	<4BF43A0A.80801@gmail.com> <4BF8FA66.5060702@gmail.com>
	<AANLkTimP8a1A5Q6gso-0se9QKXg12umFDQQGhsZGUXfZ@mail.gmail.com>
	<4BF9CEB4.40502@gmail.com>
Date: Mon, 24 May 2010 18:50:53 +0200
Message-ID: <AANLkTinku7g0kMhF0uTl4towftMcH1iGoopta7bAkkT7@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Are BSD partitions not supported?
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
X-List-Received-Date: Mon, 24 May 2010 16:51:14 -0000

2010/5/24 Gr=E9goire Sutre <gregoire.sutre@gmail.com>:
> On 05/23/2010 05:44 PM, C. P. Ghost wrote:
>
>> With bsdlabel_v3.diff, and the image I've posted here, I get dropped
>> into grub_rescue. This breaks Vladimir's second patch on FreeBSD.
>> :-(
>
> Thanks for testing the patch. =A0But I honestly don't understand why it
> does not work on your system.
>
> I could reproduce the problem with trunk on your image by installing
> grub (trunk) on a USB key and by running:
>
> qemu -hda /dev/sdf -hdb /mnt/exchange/bsddisk.img
> grub> insmod part_bsd
> grub> ls (hd1,msdos2,bsd1)
> =A0 =A0 =A0 =A0Partition hd1,msdos2,bsd1: Unknown filesystem
>
>
> However, if I build the patched version (with bsdlabel_v3.diff) and
> re-install grub on the USB key, I get:
>
> qemu -hda /dev/sdf -hdb /mnt/exchange/bsddisk.img
> grub> insmod part_bsd
> grub> ls (hd1,msdos2,bsd1)
> =A0 =A0 =A0 =A0Partition hd1,msdos2,bsd1: Filesystem type ufs2 - Last
> modification time
> =A02010-05-20 16:11:12 Thursday, UUID 4bf55bb9a21a9565
> grub> ls (hd1,msdos2,bsd1)/
> README boot/
> grub> cat (hd1,msdos2,bsd1)/README
> This file is on a UFS2 filesystem.

That's very strange...

I'm away from my test machine right now, but I'll provide
a diskimage with the v3 patch later, as soon as I can.

I don't think it's related to me using md(4) devices instead
of USB keys, but there's the slight possibility that it may
be the cause (?). I'll also test both v2 and v3 images on a
USB key as well with real hardware to see if it matters.

Thanks,
-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

