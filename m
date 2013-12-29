Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxKqa-0003oY-BC
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 13:12:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxKqT-0003nw-J1
	for grub-devel@gnu.org; Sun, 29 Dec 2013 13:12:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxKqO-0006oU-Nq
	for grub-devel@gnu.org; Sun, 29 Dec 2013 13:12:13 -0500
Received: from mail-ig0-f181.google.com ([209.85.213.181]:42400)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxKqO-0006o0-J6
	for grub-devel@gnu.org; Sun, 29 Dec 2013 13:12:08 -0500
Received: by mail-ig0-f181.google.com with SMTP id k19so25865434igc.2
	for <grub-devel@gnu.org>; Sun, 29 Dec 2013 10:12:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=ts9xdYloW4dPDVg9iecfvaq82kn4aUemlDWrTLfyHdI=;
	b=BgQwF7uZ8o1fDa/rIi24VfgCM/2IlhiEw89SSChNhzuf0KuKmZhZgb42AMlP+Fc+y+
	r9ljvidIh/pr2dfEd7qo8VPuYZE1j+B0w2qbEWbW//3xkVYY93jIpznDKV/YnpWkh5Hd
	tX8OF2e9fzbKjJBynFlq0si2ta8fVKsqI/dHNmEhegmKZBSOJmu2yej116xW05B1LKm5
	HCckPvjgibVN4W4nOGjTkVTrvj/+xfRmMd1mxDAzUk0p2h6Q7zopiUt9P0/eIQXTk4QP
	lYkM+H34phltHEU4RAKW/jKfnbFcBkyAkg37chAbV9JP20xpM69dRc6P5+JnurGdPANt
	0dNQ==
X-Gm-Message-State: ALoCoQmfBwoOl+ygo2R1Vb56in/gZsT1urpu2xQbEhhUlug5fNcyiswcRCUPZMNjnJhjbrZ29Blj
MIME-Version: 1.0
X-Received: by 10.50.30.166 with SMTP id t6mr51919539igh.7.1388340727643; Sun,
	29 Dec 2013 10:12:07 -0800 (PST)
Received: by 10.64.172.133 with HTTP; Sun, 29 Dec 2013 10:12:07 -0800 (PST)
In-Reply-To: <1388325687.918.107.camel@opensuse.site>
References: <1388171255.918.80.camel@opensuse.site> <52BF0657.806@gmail.com>
	<1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
	<CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
	<1388294644.918.99.camel@opensuse.site>
	<CAF7UmSwUcPmAfjzunGQyt6gVkoM7yfVR5Vi3QVF_EfKTu_4i1g@mail.gmail.com>
	<CAF7UmSzi37e70uEt1c2b1Cnn9dO_MMcVaUNbjT7sgg-ZOhsyeA@mail.gmail.com>
	<CAF7UmSzB_Xz6KVQDf8+y3hExJjKmkW8VGu3ej0iqRUEsH76TZQ@mail.gmail.com>
	<1388325687.918.107.camel@opensuse.site>
Date: Sun, 29 Dec 2013 18:12:07 +0000
Message-ID: <CAF7UmSwS9ZnSGYXxcnTBg_EADGAhuY5zw7gS04xPVJCeXTbWWQ@mail.gmail.com>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.181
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
X-List-Received-Date: Sun, 29 Dec 2013 18:12:18 -0000

On 29 December 2013 14:01, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
>> On arm64_efi stripflags obviously.
>
> Yes, this works (i.e. - grub-mkimage does not fail). Of course, module
> relocation happens at run time and I do not have hardware or software to
> test it - could you do it? You can download RPM here:
>
> https://api.opensuse.org/build/home:arvidjaar:grub2-next:ARM/openSUSE_Factory/aarch64/grub2/grub2-arm64-efi-2.02~beta2-225.1.aarch64.rpm

Unfortunately, this link appears to require authentication.

/
    Leif

