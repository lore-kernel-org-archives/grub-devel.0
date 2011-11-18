Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RRBwI-0005oS-Nj
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 19:04:18 -0500
Received: from eggs.gnu.org ([140.186.70.92]:58950)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RRBwD-0005hN-Sd
	for grub-devel@gnu.org; Thu, 17 Nov 2011 19:04:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RRBwC-0006LE-U7
	for grub-devel@gnu.org; Thu, 17 Nov 2011 19:04:13 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:57820)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RRBwC-0006Ky-Ks
	for grub-devel@gnu.org; Thu, 17 Nov 2011 19:04:12 -0500
Received: by faas10 with SMTP id s10so4550435faa.0
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 16:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=bx/IUpYUViiLPTWePRaI++MDb+uQ3auXB6sRDq4I/pQ=;
	b=djf3BSoEuQNJHtUkjbRIJLTl0k8WIa+JR6YOAgWP0gb1zHcY+/JGytINxC1am+Ao/k
	o3lUzvmcibrJgYCBLmffjc4wLYhpkCfBf43u8t7Kz2b5Bzr24Zdjwpl2H8i/Klqyx2qP
	O2PEjKz6hAHx9nT8IIXvobyFE+74WuV7tu7u8=
MIME-Version: 1.0
Received: by 10.182.110.1 with SMTP id hw1mr189248obb.38.1321574651432; Thu,
	17 Nov 2011 16:04:11 -0800 (PST)
Received: by 10.182.187.66 with HTTP; Thu, 17 Nov 2011 16:04:11 -0800 (PST)
In-Reply-To: <4EC55D48.5090108@gmail.com>
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>
	<4EC14160.5020404@gmail.com>
	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>
	<4EC458D4.2090602@gmail.com>
	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>
	<4EC4DE5B.4000405@gmail.com>
	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>
	<4EC53322.2070805@gmail.com>
	<CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>
	<4EC5376B.2000908@gmail.com>
	<CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>
	<4EC549C2.7090701@gmail.com>
	<CAAJw_Zu-qa9zyFTkNKH8fTuHpTVHbkM5-gtPooF7L_brWwoyeg@mail.gmail.com>
	<4EC54FA4.4070303@gmail.com>
	<CAAJw_ZsE-x34yMw4L39v7d7BOdohpOMmgRxGfptEc7w+ci7okA@mail.gmail.com>
	<4EC55D48.5090108@gmail.com>
Date: Fri, 18 Nov 2011 08:04:11 +0800
Message-ID: <CAAJw_Zs3OZ-MKVrtN88JrBkCp+qGOiKK3X_-ezwxEGAh8xnQwA@mail.gmail.com>
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move .org
	backwards
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Fri, 18 Nov 2011 00:04:14 -0000

2011/11/18 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 17.11.2011 19:36, Jeff Chua wrote:
>> 2011/11/18 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>>
>>>> Again, installing from Nov 14 src and "qemu /dev/sda" works.
>>> Which exact revision does it refer to? Did you try r3607? The only
>>> serious commit in that time is 3609
> Couly you try to find out the exact revision?
>> I just tried compiling and runing it on 32-bit and it's working. Looks
>> like it's a 64-bit problem only. =A0Same kernel version, gcc, glibc ...
>> but 32-bit only.
> It doesn't make any sense since there files modified since Nov 14 are
> always compiled as 32-bit

It's strange, but anyway I'll try to bisect it down. I don't know bzr
that well so learning as I go along.


Thanks,
Jeff

