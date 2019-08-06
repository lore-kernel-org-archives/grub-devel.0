Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hv4ZN-0002PE-JP
	for mharc-grub-devel@gnu.org; Tue, 06 Aug 2019 14:52:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40314)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <xypron.glpk@gmx.de>) id 1hv4ZL-0002P8-AQ
 for grub-devel@gnu.org; Tue, 06 Aug 2019 14:52:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <xypron.glpk@gmx.de>) id 1hv4ZK-0003oi-5u
 for grub-devel@gnu.org; Tue, 06 Aug 2019 14:52:23 -0400
Received: from mout.gmx.net ([212.227.15.15]:41575)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <xypron.glpk@gmx.de>) id 1hv4ZJ-0003nb-Po
 for grub-devel@gnu.org; Tue, 06 Aug 2019 14:52:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1565117532;
 bh=6H0g8jjJ8Elwf0EqIS59Dj+tGVdZbfdmqleWcxvbbLg=;
 h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
 b=QwK+f/jbrsd48bdBikJCHwrdFcVZ5fZShQdd/QyA0V7fljP82EupjtkEAVNQ947jq
 nzRFgj9OyLgUc0S/YggTYkXZ0Cf8hDPaxClhAgY2hN59IiNH5PCiOv21W9jTE1Dq4c
 JOirJinQr6y30zX7CgxHP0QlJUlBOkbi5wDogSh0=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.71] ([84.118.159.3]) by mail.gmx.com (mrgmx002
 [212.227.17.190]) with ESMTPSA (Nemesis) id 0MYwyp-1hqvxH2hFr-00Vd1R; Tue, 06
 Aug 2019 20:52:12 +0200
Subject: Re: EFI_PXE_BASE_CODE_PROTOCOL
To: Peter Jones <pjones@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>
Cc: Patrick Wildt <patrick@blueri.se>, Alexander Graf <agraf@csgraf.de>,
 u-boot@lists.denx.de, Simon Glass <sjg@chromium.org>,
 AKASHI Takahiro <takahiro.akashi@linaro.org>,
 GRUB development mailing list <grub-devel@gnu.org>,
 Javier Martinez Canillas <javierm@redhat.com>
References: <22d7dfc2-6013-00e4-b477-0c7d4151dceb@suse.de>
 <20190131145423.GA37343@nyx.local>
 <12c99515-030e-3cd6-1eca-cb839d47b00b@gmx.de>
 <20190410092035.GA96616@thor.local> <20190410092453.GA96737@thor.local>
 <20190802192639.GA4631@nyx.fritz.box>
 <bdf6659f-6cf4-2b83-5d5b-954377145f8a@gmx.de>
 <e1486b62-0be1-4e3c-9d74-9ffda89cbb4d@gmx.de>
 <3b958976-1801-c3cc-196d-606293a06938@gmx.de>
 <20190806084414.GD25813@bivouac.eciton.net>
 <20190806170202.tcav77l3a764wqxv@redhat.com>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <ce5d2304-78a1-65cf-b26e-c66d93dd5dd8@gmx.de>
Date: Tue, 6 Aug 2019 20:52:09 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
MIME-Version: 1.0
In-Reply-To: <20190806170202.tcav77l3a764wqxv@redhat.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2pBaVecC8vYbAvnhxbt1cBp5ZMUm4wbeJF0zi2rkLRq46JogKdn
 Rssry5vyiTq6lL97um9tDQLJPKdF8NxOBYNLfWSrE0hwbGT9/LHfkgcxbxsl2f6Ng6Gja0P
 SfdWlvr7E6Sj17EhLMhVzUNuVhjCx02Gy825pVj1tJvjo/e3fdU5I2hnjpERzcbinLYqj8X
 rsT3Lt3quxUM8s3Uth8OA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:DhmkH4XRj6w=:GMnp3F4wB0QkQlCBgUh45C
 zd1G2zDlwVcppR8VR9u2rohvsL7dDnqcfznZpqpGurNhq5VehqnJE5mCtFDsSAN45BPCi7/eL
 MHAEbwOchdfp9kwqq5M7vM8d7C09Fca43SyFVo9pdqP3h2V6KS1j9IV0fBTfNdDDxRXVqIQQf
 ZbKxi55PxeURh+5kRIK4aG7id4MxVkv/yOJOvwb9gcVy+2hjMqC2zoMmyHey1jM1IalruHvGp
 mSlLS1Zxzw/FecKsx/u2m8MbO6t7HHO1OTRTnVGrIYvXuNxyWHrbPWuI+cr2xrz9zYoayZ1Ay
 2D6dHs/OtYKCIzNeP8XSzFslohyrH7ar6qJfVpqeTRo28hBscrUYq9gVrdqex3kWhUtNyj6Ro
 jHIsNF3mLP9CP4XvyBHG9j0Ix2Rjs44UekdRaC0c6jjy2MEISfwSaLvHMD0eRNxU2jsWkFkQp
 MrHYiogacmfmpWnyqAOEfgm+wCm5y+3B9z91n2KdPFP5idzpunVDkKDUbM2GsppZxob7oLYem
 k1AdH8pQvMN2mnXBHIfdL9y03xHA07i52rTVR9nQmOWN5VMwuAkfJKbOGR2fOhvQhhAD8qVy6
 c84bsBlnlSbQEvzn1LgyhXViK9pk7Hu+fyiq3mCZqEFVZUWSzv/saWJxHnxxFHjnmJKC9ySBa
 G+cvi0MAt6dK0jFmWiT/UYzRGXA9TWKuwQm52yDqM+TQJByM46/VIojy5Z63OcDOBUh78njd6
 f2kfQS2HuXbta4avWM/DyQvTUcUOj1L+AAi7wA3OhpMtFJ0vTB1jPaXwxLWivMdiNboqDPRaj
 GRPKnDz5vGKn9OoQ0h7R1w6+ljDG9gNrPv3uTFrGppll5cCVXp4lLY4+zCsMEzcCUyAHcOvuA
 lj2fG10/A7BJmzA7O62APFg1Y2FOcjxn4XkVP9zc4HohwwmTG/CTVjVZtEtgQtW03NW92nrZj
 QzXBJpE7n6/SH5D1ccEQ4lcHzrT3LrvAgNhSi7EKT0Vh3xtvU1skkm4JFVbGbuINxFYZin035
 5sdVqoySgcbKdY7LQAEy+U+41SoJhT0Vq3fNcj0Dr9OKkMUR1INKh4sN2o3m/F4WaoQLIPGEB
 Hxqsq+cdEQ8Yock9z+6OqfcEN8CZ5NKnb1Ldt4FM3AefLpBUwY7cOJg6rsgiYKrXNEsz6Hhbo
 /EXts=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Aug 2019 18:52:24 -0000

On 8/6/19 7:02 PM, Peter Jones wrote:
> On Tue, Aug 06, 2019 at 09:44:14AM +0100, Leif Lindholm wrote:
>> +Peter Jones (sorry Peter)
>
> + Javier Martinez Canillas
>
>> On Tue, Aug 06, 2019 at 08:34:58AM +0200, Heinrich Schuchardt wrote:
>>> iPXE uses the EFI simple network protocol to execute DHCP.
>>
>> OK.
>>
>>> Can GRUB already do the same when the EFI_PXE_BASE_CODE_PROTOCOL is no=
t
>>> present?
>>
>> Yes. As of very recently (proper* DHCP support was only merged in
>> March 2019, so is included in 2.04 release, prior to that it
>> technically performed BOOTP).
>>
>> SNP means you do your own networking - it gives you access to the raw
>> (usually) Ethernet packets.
>>
>> * proper as in "it now conceptually does the correct thing", not as in
>>    "I have extensively tested this".
>>
>>> What I do not understand about GRUB's grub_net_configure_by_dhcp_ack()
>>> is that it silently assumes IPv4 being used without even checking. Thi=
s
>>> contradicts the definition of the PXE base code protocol in the UEFI
>>> standard:
>>
>> Well, it would not surprise me if this function predates GRUB's UEFI
>> support.
>>
>> It actually gets even slightly messier when you look at what GRUB does
>> when netbooting itself; it starts out using MNP (and hence IP
>> addresses assigned by UEFI) to load its modules, switching to SNP once
>> it loads efinet.mod.
>>
>>> EFI_PXE_BASE_CODE_PACKET DhcpAck is a union:
>>>
>>> typedef union {
>>>   UINT8                             Raw[1472];
>>>   EFI_PXE_BASE_CODE_DHCPV4_PACKET   Dhcpv4;
>>>   EFI_PXE_BASE_CODE_DHCPV6_PACKET   Dhcpv6;
>>> } EFI_PXE_BASE_CODE_PACKET;
>>>
>>> Should the check be done in grub_efi_net_config_real()?
>>
>> Possibly. I've cc:d Peter since he's the last person I know who took a
>> proper look at this.
>
> That's actually what we've got in our current patch set, based on
> Michael Chang at SuSE's https work.  Javier Martinez (cc'd) is working
> on getting those ready for upstream, but in the mean time, check out the
> patches nearby to:
>
> https://github.com/rhboot/grub2/commit/4f977935a9271727bf21889526fdf82f0=
fc8fed9
>

Thank you for the link.

There are currently no plans to implement these device paths in U-Boot:

* IPv4 Device Path
* IPv6 Device Path
* Uniform Resource Identifiers (URI) Device Path

I assume that these device paths would only be installed on handles
implementing the EFI DHCPv4 Protocol or the EFI DHCPv6 Protocol but
could not identify the relevant information in the specification.

Best regards

Heinrich

