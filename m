Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SN8hd-0000nV-TR
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 16:20:41 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50040)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SN8hb-0000nP-25
	for grub-devel@gnu.org; Wed, 25 Apr 2012 16:20:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SN8hX-0002Np-1F
	for grub-devel@gnu.org; Wed, 25 Apr 2012 16:20:38 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:36505)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SN8hW-0002NY-Pr
	for grub-devel@gnu.org; Wed, 25 Apr 2012 16:20:34 -0400
Received: by qcsd16 with SMTP id d16so370892qcs.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 13:20:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=vJlmy7J1EL7ho0dPc32yfyxAthPqvcgVu1OyGJlRAoQ=;
	b=PSWJ8UhEtJBsdugI/qShsZn/X9Tyzisw2qivTRl6lc7kEd63Zklywf2bUF/FlRIogT
	XE9e4bMvrMNw86dJjoxfdZ7pFJJV1hmoR6jwd822thOyuLkYVw+qwmd1Lg1UBY3uSXQD
	DE+m189DugcRe/0gf099xMY66MpcMLqxIBLBzJVQOknEsdQ6HhnD8nj2mbKfzHLPtu35
	9h1XcpgrV1jelqW9mJJjM8Nlxt9UTA3wh2c1jz4bsY1f5QOvKACS3kwJ5KAtHgXJ8ng9
	vHbsOdSR6+bffWW7pMGNzQJLbRJh6/NU2S1XeQX+ipKD/+ZKL5G2ZCMPYEBkg+VLYWSs
	Kd3g==
MIME-Version: 1.0
Received: by 10.229.137.133 with SMTP id w5mr931056qct.105.1335385232893; Wed,
	25 Apr 2012 13:20:32 -0700 (PDT)
Sender: shihping.chan@gmail.com
Received: by 10.229.165.7 with HTTP; Wed, 25 Apr 2012 13:20:32 -0700 (PDT)
In-Reply-To: <040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
Date: Thu, 26 Apr 2012 04:20:32 +0800
X-Google-Sender-Auth: T_AE54OmSEL6FUkO4D3HtN6mKTQ
Message-ID: <CAHonLzjMk2eHQBRBMNTwCPf92EyDcF7jMp8rWfDLUKDn=PS=BA@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Richard Chan <rspchan@starhub.net.sg>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Wed, 25 Apr 2012 20:20:40 -0000

Hi Vladimir and list

"The information from EFI network is used only if efinet is embed in
grub.efi. Otherwise you have to call net_bootp manually"

1. How do you "embed" efinet.mod into the image so that
grub_efi_net_config is called?
I presume you mean somthing different from preload of module?

./grub-core/kern/efi/init.c:  if (!*device && grub_efi_net_config)

./grub-core/net/drivers/efi/efinet.c:  grub_efi_net_config =
grub_efi_net_config_real;

The latter function populates the NIC structure from PXE, but in my case, it is
not being called.

2. For net_bootp, I can see the BOOTP request/reply but GRUB will
timeout setting the IP address. It is as if it doesn't see the BOOTP
reply.

3. On a Dell UEFI I have successfully used GRUB net/tftp with manual
IP addressing but can't see a simple way to set the netmask
insmod tftp
insmod efinet
net_bootp efinet0
## timeout , even though I can see BOOTP request/reply on the wire

insmod tftp
insmod efinet
net_add_addr em1 efinet0 172.31.0.167
## sets /16 netmask, any way to make it /nn?
net_del_route em1:local
net_add_route em1:local 172.31.0.0/24 em1
## now I can actualy ping the interface from another machine
##
linux (pxe:1.2.3.4)/vmlinuz root=/dev/sda3 ro
initrd (pxe:1.2.3.4)/initramfs.img
## Dell EFI network driver + GRUB tftp works  :-) :-)

Richard

