Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hv2qr-0008Tb-K9
	for mharc-grub-devel@gnu.org; Tue, 06 Aug 2019 13:02:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52076)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <pjones@redhat.com>) id 1hv2qo-0008Q1-71
 for grub-devel@gnu.org; Tue, 06 Aug 2019 13:02:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pjones@redhat.com>) id 1hv2qm-000774-TC
 for grub-devel@gnu.org; Tue, 06 Aug 2019 13:02:18 -0400
Received: from mx1.redhat.com ([209.132.183.28]:45074)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pjones@redhat.com>) id 1hv2qm-00075m-N8
 for grub-devel@gnu.org; Tue, 06 Aug 2019 13:02:16 -0400
Received: from smtp.corp.redhat.com (int-mx08.intmail.prod.int.phx2.redhat.com
 [10.5.11.23])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id A53003091783;
 Tue,  6 Aug 2019 17:02:10 +0000 (UTC)
Received: from redhat.com (ovpn-116-65.phx2.redhat.com [10.3.116.65])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 4DBD31C945;
 Tue,  6 Aug 2019 17:02:05 +0000 (UTC)
Date: Tue, 6 Aug 2019 13:02:03 -0400
From: Peter Jones <pjones@redhat.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Patrick Wildt <patrick@blueri.se>, Alexander Graf <agraf@csgraf.de>,
 u-boot@lists.denx.de, Simon Glass <sjg@chromium.org>,
 AKASHI Takahiro <takahiro.akashi@linaro.org>,
 GRUB development mailing list <grub-devel@gnu.org>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: EFI_PXE_BASE_CODE_PROTOCOL
Message-ID: <20190806170202.tcav77l3a764wqxv@redhat.com>
References: <22d7dfc2-6013-00e4-b477-0c7d4151dceb@suse.de>
 <20190131145423.GA37343@nyx.local>
 <12c99515-030e-3cd6-1eca-cb839d47b00b@gmx.de>
 <20190410092035.GA96616@thor.local>
 <20190410092453.GA96737@thor.local>
 <20190802192639.GA4631@nyx.fritz.box>
 <bdf6659f-6cf4-2b83-5d5b-954377145f8a@gmx.de>
 <e1486b62-0be1-4e3c-9d74-9ffda89cbb4d@gmx.de>
 <3b958976-1801-c3cc-196d-606293a06938@gmx.de>
 <20190806084414.GD25813@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20190806084414.GD25813@bivouac.eciton.net>
User-Agent: NeoMutt/20180716
X-Scanned-By: MIMEDefang 2.84 on 10.5.11.23
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
 (mx1.redhat.com [10.5.110.41]); Tue, 06 Aug 2019 17:02:10 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Tue, 06 Aug 2019 17:02:19 -0000

On Tue, Aug 06, 2019 at 09:44:14AM +0100, Leif Lindholm wrote:
> +Peter Jones (sorry Peter)

+ Javier Martinez Canillas

> On Tue, Aug 06, 2019 at 08:34:58AM +0200, Heinrich Schuchardt wrote:
> > iPXE uses the EFI simple network protocol to execute DHCP.
> 
> OK.
> 
> > Can GRUB already do the same when the EFI_PXE_BASE_CODE_PROTOCOL is not
> > present?
> 
> Yes. As of very recently (proper* DHCP support was only merged in
> March 2019, so is included in 2.04 release, prior to that it
> technically performed BOOTP).
> 
> SNP means you do your own networking - it gives you access to the raw
> (usually) Ethernet packets.
> 
> * proper as in "it now conceptually does the correct thing", not as in
>   "I have extensively tested this".
> 
> > What I do not understand about GRUB's grub_net_configure_by_dhcp_ack()
> > is that it silently assumes IPv4 being used without even checking. This
> > contradicts the definition of the PXE base code protocol in the UEFI
> > standard:
> 
> Well, it would not surprise me if this function predates GRUB's UEFI
> support.
> 
> It actually gets even slightly messier when you look at what GRUB does
> when netbooting itself; it starts out using MNP (and hence IP
> addresses assigned by UEFI) to load its modules, switching to SNP once
> it loads efinet.mod.
> 
> > EFI_PXE_BASE_CODE_PACKET DhcpAck is a union:
> > 
> > typedef union {
> >  UINT8                             Raw[1472];
> >  EFI_PXE_BASE_CODE_DHCPV4_PACKET   Dhcpv4;
> >  EFI_PXE_BASE_CODE_DHCPV6_PACKET   Dhcpv6;
> > } EFI_PXE_BASE_CODE_PACKET;
> > 
> > Should the check be done in grub_efi_net_config_real()?
> 
> Possibly. I've cc:d Peter since he's the last person I know who took a
> proper look at this.

That's actually what we've got in our current patch set, based on
Michael Chang at SuSE's https work.  Javier Martinez (cc'd) is working
on getting those ready for upstream, but in the mean time, check out the
patches nearby to:

https://github.com/rhboot/grub2/commit/4f977935a9271727bf21889526fdf82f0fc8fed9

-- 
        Peter

