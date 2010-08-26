Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OobX3-0006M8-4E
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 08:26:13 -0400
Received: from [140.186.70.92] (port=58768 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OobWx-0006G3-JO
	for grub-devel@gnu.org; Thu, 26 Aug 2010 08:26:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OobWu-0000pa-Gi
	for grub-devel@gnu.org; Thu, 26 Aug 2010 08:26:05 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:65233)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OobWu-0000pU-Db
	for grub-devel@gnu.org; Thu, 26 Aug 2010 08:26:04 -0400
Received: by qwf7 with SMTP id 7so2023870qwf.0
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 05:26:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=janc5W5Z2HS/KoJe4r/PTrTV5qL/Hmo2npIGcXY4MWo=;
	b=orj6K1xydF6NxmoUQ8wo8Y8FsK4J5ff3+lF82JoVZ20j5CV/ZM4iqFHqurCOTn0vvy
	/aXE4kHvTEgW3IZQoioonBmlg6mt9sDt4hBjQLURLOP5MjlcLK3M6qS+KQrtj9Mz2RRW
	AX49MjyCpW3e3C1Ct21SlzzRPsMUZI0oSXMUI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=WTgz24buLOXT2+NB+CCCrSinUOVgzMfDrMfvrQaNLr5AY/uOV2F/FQ8y8sYmoxYxxT
	TlhefH73eQrNRQDA9d4SYXatOhp1SwJDIvFGw1o9+LDJJciVysju+4KHwMTiYmQotvnj
	L8DAI4lXDRoin7nBnt6SwWa4YrI7tYrnWOTQ4=
MIME-Version: 1.0
Received: by 10.224.28.70 with SMTP id l6mr6561043qac.254.1282825563632; Thu,
	26 Aug 2010 05:26:03 -0700 (PDT)
Received: by 10.229.1.158 with HTTP; Thu, 26 Aug 2010 05:26:03 -0700 (PDT)
In-Reply-To: <AANLkTimQ20Q6_Ag8+kXNa34r+pFW-8jTHZSJYAx5kXsj@mail.gmail.com>
References: <AANLkTin=6G8xiibdnUR9XzZH_v7Pv1p5ADKiUK33zL_m@mail.gmail.com>
	<4C747249.4080205@gmail.com>
	<AANLkTi=ojV6b2ed6_CGvHaCbQrkaz9DR2Kc=J38Wgbzc@mail.gmail.com>
	<4C74E602.1060308@gmail.com>
	<AANLkTingjPUTUSCgkURXR8HDDWQrBVVYn41GQG+EaUt6@mail.gmail.com>
	<AANLkTin7Ri_3-QqDv7xtp0f_1s_S2geA7xdjr9HcMbAq@mail.gmail.com>
	<4C762609.303@gmail.com>
	<AANLkTikKaE0sd2kLRdqhy_uUYVERVXCfz0g_UHQ4uXjv@mail.gmail.com>
	<4C76415C.2060609@gmail.com>
	<AANLkTimtkFZc_fzTM_DuU_Usny2FWaNiWeQgnPCOF6dd@mail.gmail.com>
	<AANLkTimHhFLaJOnkwP1p0wraC75k_T=e_7AL5oLEMocz@mail.gmail.com>
	<AANLkTimQ20Q6_Ag8+kXNa34r+pFW-8jTHZSJYAx5kXsj@mail.gmail.com>
Date: Thu, 26 Aug 2010 14:26:03 +0200
Message-ID: <AANLkTikdL8J=nrni6Lbh9k86HWO7SNXro7M-6x5Fkbcu@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Completely disable graphics support in grub2 x86_64-efi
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
X-List-Received-Date: Thu, 26 Aug 2010 12:26:09 -0000

On Thu, Aug 26, 2010 at 2:02 PM, KESHAV P.R. <skodabenz@gmail.com> wrote:
> On Thu, Aug 26, 2010 at 17:17, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>
>> Nicest way would be to implement multiboot for efildr. If I had more time I'd do it myself
>> (and I still might).
> If you plan to implement this I can test it for you in real hardware.
Setting the environment to compile DUET is painful
>
> I have known about coreboot but I do not want to mess up my bios. DUET
> acts like a uefi wrapper for bios. I used it because no "flashing the
> motherboard" was involved. I do not want to try flashing coreboot to
> my motherboard.
>
I wouldn't recommend flashing if you don't have a way to recover the
original firmware.
> grub2 efi works fine in my VirtualBox 3.2.8 PUEL. IN edk1 duet it has
> these graphics problems. It works fine in edk2 duet.
I'm a bit lost. Are there any issues with edk2 duet on real hardware?
> Sorry, but i do not have a qemu image because I am using actual
> hardware. I guess you are asking for qemu image of my DUET USB
> pendrive. Can you provide link to instructions on how to create one?
dd if=/dev/sdX of=- bs=1M | bzip2 > usb.img.bz2



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

