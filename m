Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZRMJ6-0003XD-DZ
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2015 11:26:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34475)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mark@markelee.com>) id 1ZRMJ3-0003Wj-KA
	for grub-devel@gnu.org; Mon, 17 Aug 2015 11:26:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mark@markelee.com>) id 1ZRMIy-00053M-LK
	for grub-devel@gnu.org; Mon, 17 Aug 2015 11:26:37 -0400
Received: from mail-qk0-f177.google.com ([209.85.220.177]:35595)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mark@markelee.com>) id 1ZRMIy-00050t-Hn
	for grub-devel@gnu.org; Mon, 17 Aug 2015 11:26:32 -0400
Received: by qkbm65 with SMTP id m65so47632445qkb.2
	for <grub-devel@gnu.org>; Mon, 17 Aug 2015 08:26:31 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:to:subject:date:message-id:organization
	:user-agent:in-reply-to:references:mime-version:content-type;
	bh=AWpJsPMlFkrcyeDWKKvpMldUtwMtxwozOz94FtMA3Tc=;
	b=MncPjqOFpKjpNhd5F2ktcIaW8b/zzhmxbiMhCRI9wq85Xhvz152e0CQv3PaeT+uiFx
	jUHG7Q5yzKUMMKYGSbVsPdAy4iVm4LEuuuJi1Yd3VHkYeHPXztAP5iwXWsYzS+wZG9lc
	d36sGuSKR/0iOve057lVZxh0ysebO2Iw4LwQg0Z7bSniNWebbVo0eiNctv6aBfq0x6Zm
	f24aaKvxwkyAhubfC5an6BpP8+o2s2xYH5zWAl6bX26XhfWrDPKMzTynzRWxRYHN9qe5
	hwL1dDyxExwruHwWnNN9XgxumqPbc8CMrqH2QRc2YDSmvYVX8ozhykEKD4sw3Pg+xzCR
	TlrQ==
X-Gm-Message-State: ALoCoQnx2JVjqsj7zUxnKjkIdKLJmNSqb5EwIoE3gw8kwzoBWWZyrgmG2rSoVaS6I1nqLfWzN1nK
X-Received: by 10.55.201.27 with SMTP id q27mr3340708qki.57.1439825190881;
	Mon, 17 Aug 2015 08:26:30 -0700 (PDT)
Received: from melech-hp.localnet (cpe-69-203-11-147.nyc.res.rr.com.
	[69.203.11.147]) by smtp.gmail.com with ESMTPSA id
	n191sm8341863qhb.29.2015.08.17.08.26.30 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 17 Aug 2015 08:26:30 -0700 (PDT)
From: Mark Lee <mark@markelee.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Kernel panics (in QEMU) when booting with GRUB2 + OVMF + QEMU.
Date: Mon, 17 Aug 2015 11:26:27 -0400
Message-ID: <23605156.RTsPClSAyz@melech-hp>
Organization: Lee Consultations
User-Agent: KMail/4.14.10 (Linux/4.1.4-1-ARCH; KDE/4.14.10; x86_64; ; )
In-Reply-To: <CAA91j0UX2zYTfikhza618Jtbk=We7_xXP0OMSrJSFeJUHqK1yQ@mail.gmail.com>
References: <16954915.kKtRLGMXJZ@melech-hp> <1467654.OnXeFgi1KE@melech-hp>
	<CAA91j0UX2zYTfikhza618Jtbk=We7_xXP0OMSrJSFeJUHqK1yQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart9412087.NAAG7G8UDb";
	micalg="pgp-sha256"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.220.177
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
X-List-Received-Date: Mon, 17 Aug 2015 15:26:38 -0000

--nextPart9412087.NAAG7G8UDb
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

On Monday, August 17, 2015 05:22:43 PM Andrei Borzenkov wrote:
> Error itself simply says that kernel cannot find root fs. It does not
> say anything about why it happened.
Yes. It boots on hardware (dd if=test.img of=<usb device>). Just  not on qemu 
+ ovmf.

> >               Find pictures of the qemu OVMF error :
> > https://drive.google.com/file/d/0Bx2cO4TT8XjeMTNLTHJRZzhiSHM/view?usp=shar
> > ing
> You have incorrect kernel command line. It should be root=/dev/sda3
> not root/dev/sda3.
> 
I apologize. I've fixed it. Find the errors at :
https://drive.google.com/file/d/0Bx2cO4TT8XjeTnY4a0luclpNUVk/view?usp=sharing
https://drive.google.com/file/d/0Bx2cO4TT8XjeRzFVRGZ1NF9ZZW8/view?usp=sharing

Regards,
Mark
--nextPart9412087.NAAG7G8UDb
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EABEIAAYFAlXR/SMACgkQZ/Z80n6+J/Z3iAEAi7YV0XiH16FHcHDMVJx7SQdt
Wvm9QwMV8LeNeidJI2EA+wYzhuTXj/CRp2vrwugGlRBAOlrpLFLEg/iFxdD06Hn2
=V/jb
-----END PGP SIGNATURE-----

--nextPart9412087.NAAG7G8UDb--


