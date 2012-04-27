Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNdva-0002Uh-MA
	for mharc-grub-devel@gnu.org; Fri, 27 Apr 2012 01:41:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58475)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SNdvY-0002UM-84
	for grub-devel@gnu.org; Fri, 27 Apr 2012 01:41:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SNdvV-00008T-Ps
	for grub-devel@gnu.org; Fri, 27 Apr 2012 01:41:07 -0400
Received: from mail-qa0-f41.google.com ([209.85.216.41]:55086)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SNdvV-00008G-Hc
	for grub-devel@gnu.org; Fri, 27 Apr 2012 01:41:05 -0400
Received: by qabg27 with SMTP id g27so159920qab.0
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 22:41:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=BfqXZsw6NDv1qu3xbU6wU6t72vChrcSN1fv7wUgIAQU=;
	b=vroS310d3WQL/zjo7ooQSW7IlvhcOlRfG9CTbWyXr+XePclrtkLVRPFOvBB2+79Qp2
	KJlpCB1dMGV2US+DTGEVfGD/vGolEwpPbDIBkBY3IUz9zz2HkvVV1s0ihwZoGbfjben2
	XRTQsHg2pN5Zagx5oN48nDH7Nh+95cLHDryTN6RNeOCDHw/7g5R4Ac0nVkNf9wg95B3s
	rUo1HnQheC7StJh9jnhS0SKSQBGVdHXiEndPhB7bMSkZvzRqDMks/9zrxYi0dihxQsTE
	DsAZuBan/v7lF2U/8oCjjlnxIcEL2SiEJj1Fbzr5pWm2vBvJFigk3Fa/wWpSdIJs4z6K
	mtkg==
MIME-Version: 1.0
Received: by 10.229.137.13 with SMTP id u13mr2295736qct.90.1335505263091; Thu,
	26 Apr 2012 22:41:03 -0700 (PDT)
Sender: shihping.chan@gmail.com
Received: by 10.229.165.7 with HTTP; Thu, 26 Apr 2012 22:41:03 -0700 (PDT)
In-Reply-To: <4F9860BA.3040701@gmail.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAHonLzjMk2eHQBRBMNTwCPf92EyDcF7jMp8rWfDLUKDn=PS=BA@mail.gmail.com>
	<4F9860BA.3040701@gmail.com>
Date: Fri, 27 Apr 2012 13:41:03 +0800
X-Google-Sender-Auth: 4isP1AmVWF2aksgigo9-VlcOqbg
Message-ID: <CAHonLzhPGggdAeRTzqJkri_VvzvGh5Ka24dKydn2RfuHJYJOBA@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Richard Chan <rspchan@starhub.net.sg>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.41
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
X-List-Received-Date: Fri, 27 Apr 2012 05:41:10 -0000

I found what seems to be an incompatiblity when GRUB/UEFI bootp is
used with PXE active: you cannot reuse the same IP address. I.e. you
cannot DHCP twice - once by UEFI/PXE and the 2nd time by GRUB/bootp
The 2nd attempt will fail.

Eg., UEFI/PXE has received address 172.31.0.202.
If I try to reuse the same IP address (either manually by net_add_addr
or via net_bootp) I get the error message "timeout cannot resolve
hardware address".
If I use a different IP address it works.

Hence it seems that with the native PXE stack active you cannot reuse
the same IP for GRUB IP stack and UEFI/PXE.

Is there a command that allows me to shutdown the PXE stack from the
grub shell? Then I might be able to try net_bootp again.






2012/4/26 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 25.04.2012 22:20, Richard Chan wrote:
>> Hi Vladimir and list
>>
>> "The information from EFI network is used only if efinet is embed in
>> grub.efi. Otherwise you have to call net_bootp manually"
>>
>> 1. How do you "embed" efinet.mod into the image so that
>> grub_efi_net_config is called?
>> I presume you mean somthing different from preload of module?
> No, just preload
>> ./grub-core/kern/efi/init.c: =C2=A0if (!*device && grub_efi_net_config)
>>
>> ./grub-core/net/drivers/efi/efinet.c: =C2=A0grub_efi_net_config =3D
>> grub_efi_net_config_real;
>>
>> The latter function populates the NIC structure from PXE, but in my case=
, it is
>> not being called.
> Network config is started only if root is on network. Otherwise network
> config is considered unnecessary and skipped.
>>
>> 2. For net_bootp, I can see the BOOTP request/reply but GRUB will
>> timeout setting the IP address. It is as if it doesn't see the BOOTP
>> reply.
> Do you have full dumps? It's possible GRUB rejects them for some field
> mismatch (not all bootp servers are good).
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

