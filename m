Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hut43-0006Ib-9x
	for mharc-grub-devel@gnu.org; Tue, 06 Aug 2019 02:35:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34096)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <xypron.glpk@gmx.de>) id 1hut41-0006I4-Fy
 for grub-devel@gnu.org; Tue, 06 Aug 2019 02:35:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <xypron.glpk@gmx.de>) id 1hut40-00040s-I8
 for grub-devel@gnu.org; Tue, 06 Aug 2019 02:35:17 -0400
Received: from mout.gmx.net ([212.227.17.21]:44889)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <xypron.glpk@gmx.de>) id 1hut40-0003xV-68
 for grub-devel@gnu.org; Tue, 06 Aug 2019 02:35:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1565073304;
 bh=WmOfraJU260Is2baXOmtrhwC559/5+V6Dsk0WgnJRww=;
 h=X-UI-Sender-Class:Subject:From:To:Cc:References:Date:In-Reply-To;
 b=D0qw8QJ8Egom3z+/oUeBd8KjYYLr3GNf+RoUSSBo2m0lBh6vbAqaT6QtYm6F8DXpu
 VGdUsi3JY/AtgLgXfMng2g0I/tHup/iicg9J2ecpSR/RaapFZhPNq4DmlQCDk7FHbM
 IJSvT7wMY0hNjtA3lpDG2waPjEwZg0SYYyobPX0U=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.71] ([84.118.159.3]) by mail.gmx.com (mrgmx103
 [212.227.17.168]) with ESMTPSA (Nemesis) id 0Mbfyr-1heB1Z27kL-00J2nb; Tue, 06
 Aug 2019 08:35:04 +0200
Subject: Re: EFI_PXE_BASE_CODE_PROTOCOL
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Patrick Wildt <patrick@blueri.se>, Alexander Graf <agraf@csgraf.de>,
 u-boot@lists.denx.de, Simon Glass <sjg@chromium.org>,
 AKASHI Takahiro <takahiro.akashi@linaro.org>,
 GRUB development mailing list <grub-devel@gnu.org>
References: <20180327122405.GB94872@nyx.local>
 <51ad49ad-05ec-c502-5b16-5abc61418413@gmx.de>
 <141d2897-07ae-f1ef-bb01-83cd49d792fd@suse.de>
 <20190131142525.GA37117@nyx.local>
 <22d7dfc2-6013-00e4-b477-0c7d4151dceb@suse.de>
 <20190131145423.GA37343@nyx.local>
 <12c99515-030e-3cd6-1eca-cb839d47b00b@gmx.de>
 <20190410092035.GA96616@thor.local> <20190410092453.GA96737@thor.local>
 <20190802192639.GA4631@nyx.fritz.box>
 <bdf6659f-6cf4-2b83-5d5b-954377145f8a@gmx.de>
 <e1486b62-0be1-4e3c-9d74-9ffda89cbb4d@gmx.de>
Message-ID: <3b958976-1801-c3cc-196d-606293a06938@gmx.de>
Date: Tue, 6 Aug 2019 08:34:58 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
MIME-Version: 1.0
In-Reply-To: <e1486b62-0be1-4e3c-9d74-9ffda89cbb4d@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:M3fo98NEvoTbP6exT0F4hhv4zCofSZFpkYTWO2LBqNh5uQg1oXk
 z2+INQ6CaG1pNpioCzjNlrBco+DxvF4ALleXY97XyGbHfAmKKcTYi23sX4mRVkU0leLWoaK
 vvujWuwloUiYbU7yjA9IJRu9+66/WW135ZyhBogAf93+zr9Ed4paPjoTuKuwTruTu0BrykM
 UqKmHDiynixPGJT406BQg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:/uDfVffnuEY=:3htHZF/7jODrHXp77JahgR
 xxq+Cw+RCPZZBJv61csm2AvsgoIRJg9PbbFqM3dODy52NEHssvZ2GRZqk/9kMr5w8FgYGLTRj
 RVHqMT3nmmPYcqX5hloASjnDNaGZEmW3dbU+rWv2M2MQ/ve9Tqu0uz0UK6eL2/sGJJ2MZisby
 X4Fd4kmHTK3WqS6+FwJBJrYQ7lVIqgGwZDpzvrZG1SYa/v6qHqv+JqledrBxWM37X/gR31+Jk
 SK3Jh2VQ8YcIhjWnn7QHJYia1mNLcd1cSDT9KV6ufKP8p6DlG1OTl4rrbRn/tN8I/w3B2UK/e
 oKUEj2aARCMMWKtEs2dZq1AudUrwxWhR6rg6cgGLLK1sVhdF3WoGLy0J+dFg+K6tg1ySiSa/i
 cKRTJtdWBIy0K35DRO5Gdxhvyw5zH5r9kUB2IxaD0R1m2U9gvSSBZiTatxWsO8wjNctHWqE8N
 6QTYbdy9QKpVJBxYQxJbPGxWUslYdg/3T0mrr42S/dRcdLxZBW5K9mq6TOi57WK9movNmaP/J
 tZLA4sCOv69oEVILhTDdVEhASdgPdT2B2ylzTIaVxjYXF5WTT+2MMqlofWnl0oycG+W1FcSbq
 /fLGCZD3aDkmzq2r/Rqcmth79dOu9a3f1xSvRuxw8OkU7TKYE1CTFy1KNXQmbUCClyVmFyCZi
 O4VXvii+ZpQyYbK2cTZnlx5Qd6dps/mHVctt3riFX1xyXlr3zhB3ThfY64rsorE82rhPl3Ddu
 7o4xmhd+27ETV6lmPJOjU3sZ807S05+X4ZbbGIr74qw87utDveMoTlxnMyJclcM7azCe5Yv1a
 AVmq+gsFbOChro+BuDYI/01Zlr/8cNMvw1goI7x5ULMpHfTOA5rcqLBPE0h4z8BY8ZYrdEGl/
 ayn/QEkuOuSmAqdHw2m7fVq3jIG6qnhJdLXt22rGNN2UGRZq6d63GLxSe/3y69yx3Y54E3bam
 1MdGUp8pEBVoAtNeQMDsSrA/ZKxZR6KJrrJCUF2gXSu7wo1qqMpbZt/iD5DI5DwFZP5NsXE0n
 q7AVE94JKX8R02N40mvkJteKlngLHWwCTf5z+IjRRtOgs2CL5VoB4iIm21jYhhLckw8+MnS8z
 Q843oOsaKuzgQsWwcV6RuLLDYElsJeKPN3SpMGYc8CXamZrjvbFyAHyKeAgu/csXm4VD9cgJt
 fmpHc=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.21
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
X-List-Received-Date: Tue, 06 Aug 2019 06:35:18 -0000

Hello Leif,

iPXE uses the EFI simple network protocol to execute DHCP.

Can GRUB already do the same when the EFI_PXE_BASE_CODE_PROTOCOL is not
present?

What I do not understand about GRUB's grub_net_configure_by_dhcp_ack()
is that it silently assumes IPv4 being used without even checking. This
contradicts the definition of the PXE base code protocol in the UEFI
standard:

EFI_PXE_BASE_CODE_PACKET DhcpAck is a union:

typedef union {
  UINT8                             Raw[1472];
  EFI_PXE_BASE_CODE_DHCPV4_PACKET   Dhcpv4;
  EFI_PXE_BASE_CODE_DHCPV6_PACKET   Dhcpv6;
} EFI_PXE_BASE_CODE_PACKET;

Should the check be done in grub_efi_net_config_real()?

Best regards

Heinrich

On 8/5/19 10:08 PM, Heinrich Schuchardt wrote:
> Hello Alex,
>
> lib/efi_loader/efi_net.c contains pieces of the
> EFI_PXE_BASE_CODE_PROTOCOL. But it is incompletely implemented: all
> function pointers are NULL and so immediate failure is expected when
> using the protocol.
>
> Do you remember why you introduced this protocol into U-Boot?
> It is not part of the EBBR specification.
>
> It is not needed for booting via GRUB from disk but seems to be used to
> configure the network device in GRUB (grub_net_configure_by_dhcp_ack()
> seems only to consume pxe_mode->dhcp_ack).
>
> If the UEFI subsystem is initialized before using the 'dhcp' command the
> DHCP results are ignored.
>
> @Patrick:
> What do you use the protocol for? GRUB?
>
> Best regards
>
> Heinrich
>


