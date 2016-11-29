Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBmcs-00083b-8X
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2016 12:55:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51391)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBmcq-00083V-Ak
	for grub-devel@gnu.org; Tue, 29 Nov 2016 12:55:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBmcm-0006Vm-9z
	for grub-devel@gnu.org; Tue, 29 Nov 2016 12:55:28 -0500
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:34489)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cBmcl-0006Uo-Rm
	for grub-devel@gnu.org; Tue, 29 Nov 2016 12:55:24 -0500
Received: by mail-lf0-x22b.google.com with SMTP id o141so127698200lff.1
	for <grub-devel@gnu.org>; Tue, 29 Nov 2016 09:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=pu5BoNgSpK3SEg8AC/CY9a9r1mFx9NHCd0i8vlXPhG4=;
	b=Qh3FET8wvRcqcRv+vLXS8RxAZhbBqjI7wBQWLi81MF9xtTacBSHnl6EO/d4SmE+Lqx
	ac2PnUasbYkP16VXBNXlSq0Gpbkajbrcl3n0qTRLPOwIAwBjDm0uFeYZwto9b+IQqija
	aQtcdhfEHNmiJY1JsOsY52lcVS5jfW9te6gSmFgGoCLDyoMG/mWA4m2sW2b++F3tujEl
	0abM8kNpYYSUrPuUjW41Mfy9R3in7KpSp29fnI4pdazRhEb5NAyyZyfEfdiOB9nkb3To
	+I02xydEIS2mpRt/XG9xbkD0hvZUcCnIWxtsQ5kdHKAwVyYc3MhNauiMJHiTbev/NM5f
	nmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=pu5BoNgSpK3SEg8AC/CY9a9r1mFx9NHCd0i8vlXPhG4=;
	b=lprq9ycGoxNn/VxmnM5iI94bSK8urvnX+KD00YPxG6cCzyaZWJwjQdgvbiBL8GeJ4H
	88buls9u7l/g+Gf5npXfZl5Yr5YzrXNDNDsHR/pIqpEjEaHbrJ64Kd5im0k7LtLLwb+g
	BJTAdvfx6v+d+LG9pFF52WfTvYvgW7Po1U0uJmTpeP8P2dnLyvJmag9TPLbt5lKNR5DM
	M9Y2w/Lj3GJpQiMrXtgKzFR4xxDNE94ndqdFszxzVvd6AxovOlYKtEJG56Lxctc224TZ
	wyCZMM+HLxKP2LgH1f9oP+BdFIQt5ojt3kD4IHlQnh3OXEori1i8rLggcv/Mc7qx/OwQ
	kpNA==
X-Gm-Message-State: AKaTC02BwPLhwcLWJmUwdYAquzIQK6dI/rHwia9aRv7vdeWfylM+2GitDsNBNlh0WKb5qA==
X-Received: by 10.46.9.194 with SMTP id 185mr12984533ljj.3.1480442120577;
	Tue, 29 Nov 2016 09:55:20 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	u204sm13654669lja.5.2016.11.29.09.55.19 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 29 Nov 2016 09:55:20 -0800 (PST)
Subject: Re: Boot Linux through GRUB2 on AMD DB-FT3b-LC
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAC=inJi=28DqNqUuF=an0OyDz7B+kQ3oyzzp7Q8+zAcqgs+zaQ@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <6c16e594-c514-549b-ee73-311756f64ebb@gmail.com>
Date: Tue, 29 Nov 2016 20:55:19 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <CAC=inJi=28DqNqUuF=an0OyDz7B+kQ3oyzzp7Q8+zAcqgs+zaQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22b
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
X-List-Received-Date: Tue, 29 Nov 2016 17:55:29 -0000

28.11.2016 21:19, Grigore Lupescu пишет:
> Hello,
> 
> I am trying to run Linux through the GRUB2 payload. I am using Coreboot and
> AMD FT3B-LC and execute GRUB2 as a payload.
> 
> I have the latest Coreboot/GRUB2 sources, set config accordingly in
> Coreboot, getting an image on HDMI and the GRUB2 payload is executing.
> In GRUB2 payload I seem to have an overflow issue possibly related to the
> *vga_text* mode. If I put a proprietary AMI BIOS, GRUB2 works without issue
> in gfxterm mode and boots Linux without issue.
> 
> Using Coreboot every time the screen gets full of text, GRUB2 re-executes.
> If I though set the terminal_output to cbmemc then commands would execute
> but Linux still fails to execute - at the end GRUB2 would restart.
> 
> Also the GRUB2 payload on Coreboot does see the drive/files and attempts to
> execute - I looks like a GRUB2/Coreboot config/code problem.
> 
> I execute the below in GRUB2 (which work on AMI BIOS + GRUB2).
> grub> set root=(hd0,gpt2)
> grub> linux /boot/vmlinuz-3.13.0-29-generic root=/dev/sda2
> grub> initrd /boot/initrd.img-3.13.0-29-generic
> grub> boot
> 
> 1. Would anyone have any recommendation about the overflow in GRUB2 payload
> ? (when executed through Coreboot)
> 2. Any suggestions on debug the Linux boot given this board's limitations
> on output (HDMI only) in GRUB2 ?
> 

Do you have possibility to attach serial console? It would make
debugging more convenient.

