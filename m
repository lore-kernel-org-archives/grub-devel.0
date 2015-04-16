Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yipvk-0007bY-QO
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2015 15:58:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46568)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yipvh-0007ad-1F
	for grub-devel@gnu.org; Thu, 16 Apr 2015 15:58:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yipvc-00061E-AS
	for grub-devel@gnu.org; Thu, 16 Apr 2015 15:58:28 -0400
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:35992)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yipvb-000618-TK
	for grub-devel@gnu.org; Thu, 16 Apr 2015 15:58:24 -0400
Received: by lbbqq2 with SMTP id qq2so67033385lbb.3
	for <grub-devel@gnu.org>; Thu, 16 Apr 2015 12:58:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=8XaaItLI4I9PvLdxiXp3pGtK2yVeO9GCiuiwrV0VxSk=;
	b=BUpPu4N4QFVRs6+nPygF8caoUB9CK8w+Eux7Lhgs7f9eq61H8AT8XkFRRC2t7kk+hc
	hQpuBvXn/XNbU4WKpnVWW917H3dLg7giQLL6mAwP08c2mcx9aEkW5Lp54Amn7+iFaNbi
	JeAlL2vodP3bgVLjfgYMX1gpIJMYGO4dQiJKRH9S+Dm8r9fHGXo47hq417qIHVLXCjQI
	yMhCXE/q08Rxg7wTI2CXR7YpLZaNNQakGld5g9tXd7jTTYlMJSF7SZQCsbRYU4QPUsWq
	lAR1tDz24fNfg0/tyeBve7IvIED91p/6Vbee6HzA+K3FDY0ndUjB/3ZWt5FDdAKnuayM
	WjPA==
X-Received: by 10.112.151.211 with SMTP id us19mr29335460lbb.120.1429214302919;
	Thu, 16 Apr 2015 12:58:22 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	ky7sm1905699lab.37.2015.04.16.12.58.21
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 16 Apr 2015 12:58:22 -0700 (PDT)
Date: Thu, 16 Apr 2015 22:58:19 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Michael Chang <mchang@suse.com>
Subject: Re: [PATCH 3/3] Use UEFI MAC device as default configured by
	net_bootp6
Message-ID: <20150416225819.7819ee12@opensuse.site>
In-Reply-To: <1429088709-924-4-git-send-email-mchang@suse.com>
References: <1429088709-924-1-git-send-email-mchang@suse.com>
	<1429088709-924-4-git-send-email-mchang@suse.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::231
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Thu, 16 Apr 2015 19:58:30 -0000

=D0=92 Wed, 15 Apr 2015 17:05:09 +0800
Michael Chang <mchang@suse.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> The grub_efinet_findcards will register cards by checking if it can suppo=
rt EFI
> Simple Netowork Protocol which create more than one device to a physical =
NIC
> device.
>=20

Yes, indeed.

  /ACPI(a0341d0,0)/PCI(0,3)/MacAddr(52:54:00:12:34:56,1)/EndEntire
  28be27e5-66cc-4a31-a315-db14c3744d85
  fa3cde4c-87c2-427d-aede-7dd096c88c58
  b95e9fda-26de-48d2-8807-1f9107ac5e3a
  d9760ff3-3cca-4267-80f9-7527fafa4223
  9fb9a8a1-2f4a-43a6-889c-d0f7b6c47ad5
  66ed4721-3c98-4d3e-81e3-d03dd39a7254
  ec20eb79-6c1a-4664-9a0d-d2e4cc16d664
  00720665-67eb-4a99-baf7-d3c33a1c7cc9
  937fe521-95ae-4d1a-8929-48bcd90ad31a
  ec835dd3-fe0f-617b-a621-b350c3e13388
  2fe800be-8f01-4aa6-946b-d71388e1833f
  9d9a39d8-bd42-4a73-a4d5-8ee94be11380
  83f01464-99bd-45e5-b383-af6305d8e9e6
  c51711e7-b4bf-404a-bfb8-0a048ef1ffe4
  3b95aa31-3793-434b-8667-c8070892e05e
  f44c00ee-1f2c-4a00-aa09-1c9f3e0800a3
  e4f61863-fe2c-4b56-a8f4-08519bc439df
  f36ff770-a7e1-42cf-9ed2-56f0f271f44c (Managed Network Protocol)
  9e23d768-d2f3-4366-9fc3-3a7aba864374 (VLAN Configuration Protocol)
  device path
  network

  /ACPI(a0341d0,0)/PCI(0,3)/MacAddr(52:54:00:12:34:56,1)/HardwareVendor(d79=
df6b0-ef44-43bd-9797-43e93bcf5fa8)[0:
  ]/EndEntire HII configuration access
  device path

  /ACPI(a0341d0,0)/PCI(0,3)/MacAddr(52:54:00:12:34:56,1)/HardwareVendor(d89=
44553-c4dd-41f4-9b30-e1397cfb267b)[0:
  ]/EndEntire HII configuration access
  device path

  /ACPI(a0341d0,0)/PCI(0,3)/MacAddr(52:54:00:12:34:56,1)/HardwareVendor(5be=
db5cc-d830-4eb2-8742-2d4cc9b54f2c)[0:
  ]/EndEntire HII configuration access
  device path

  /ACPI(a0341d0,0)/PCI(0,3)/MacAddr(52:54:00:12:34:56,1)/IPv4(0.0.0.0,0.0.0=
.0,0,0,0,0)/EndEntire
  network
  pxe
  load file
  device path

  /ACPI(a0341d0,0)/PCI(0,3)/MacAddr(52:54:00:12:34:56,1)/IPv6(0:0:0:0:0:0:0=
:0,0:0:0:0:0:0:0:0,0,0,0,0)/EndEntire
  network
  pxe
  load file
  device path


> If without specifying any device to be configured by net_bootp6, it shoul=
d pick
> up one from them but not all.

Right now I am not even able to netboot in QEMU. Booting from CD and
attempting to read anything over net results in random failure.

There are multiple reports of similar problem in EFI. One of possible
explanations is that EFI drivers are active and steal some packets from
GRUB.

There is patch suggested in bug report
https://savannah.gnu.org/bugs/index.php?41731 but it currently crashes
OVMF so I cannot test it. Also it effectively makes multiple efinet on
single HW card useless anyway (it will open exclusively IPv4 instance
thus blocking any access to MAC device using SNP).

So it looks like efinet needs redesign anyway.

>                              In my case three firmware device are listed.
> IPv4, IPv6 and MAC device. Both IPv4 and IPv6 are derived from MAC device=
 for
> providing PXE Base Code Protocol. I think we should use MAC device instea=
d of
> those two to avoid collision, because net_bootp6 command does not depend =
on PXE
> Base Code but only Simple Network Protocol to work
> ---
>  grub-core/net/bootp.c              |    8 +++++++
>  grub-core/net/drivers/efi/efinet.c |   40 ++++++++++++++++++++++++++++++=
++++++
>  include/grub/net.h                 |    1 +
>  3 files changed, 49 insertions(+), 0 deletions(-)
>=20
> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> index 477f205..c4963ca 100644
> --- a/grub-core/net/bootp.c
> +++ b/grub-core/net/bootp.c
> @@ -1290,6 +1290,10 @@ grub_cmd_bootp6 (struct grub_command *cmd __attrib=
ute__ ((unused)),
>    {
>      if (argc > 0 && grub_strcmp (card->name, args[0]) !=3D 0)
>        continue;
> +#ifdef GRUB_MACHINE_EFI
> +    else if (!card->is_efi_mac_device (card))
> +      continue;
> +#endif
>      ncards++;
>    }
> =20
> @@ -1299,6 +1303,10 @@ grub_cmd_bootp6 (struct grub_command *cmd __attrib=
ute__ ((unused)),
> =20
>      if (argc > 0 && grub_strcmp (card->name, args[0]) !=3D 0)
>        continue;
> +#ifdef GRUB_MACHINE_EFI
> +    else if (!card->is_efi_mac_device (card))
> +      continue;
> +#endif
> =20
>      ifaces =3D grub_net_ipv6_get_link_local (card, &card->default_addres=
s);
>      if (!ifaces)
> diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/e=
fi/efinet.c
> index b1837e3..900384f 100644
> --- a/grub-core/net/drivers/efi/efinet.c
> +++ b/grub-core/net/drivers/efi/efinet.c
> @@ -157,6 +157,45 @@ grub_efinet_get_device_handle (struct grub_net_card =
*card)
>    return card->efi_handle;
>  }
> =20
> +static int
> +grub_efinet_is_mac_device (struct grub_net_card *card)
> +{
> +  grub_efi_handle_t efi_handle;
> +  grub_efi_device_path_t *dp;
> +  grub_efi_device_path_t *next, *p;
> +  grub_efi_uint8_t type;
> +  grub_efi_uint8_t subtype;
> +
> +  efi_handle =3D grub_efinet_get_device_handle (card);
> +
> +  if (!efi_handle)
> +    return 0;
> +
> +  dp =3D grub_efi_get_device_path (efi_handle);
> +
> +  if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (dp))
> +    return 0;
> +
> +  for (p =3D (grub_efi_device_path_t *) dp, next =3D GRUB_EFI_NEXT_DEVIC=
E_PATH (p);
> +       ! GRUB_EFI_END_ENTIRE_DEVICE_PATH (next);
> +       p =3D next, next =3D GRUB_EFI_NEXT_DEVICE_PATH (next))
> +    ;
> +
> +  if (p)
> +    {
> +      type =3D GRUB_EFI_DEVICE_PATH_TYPE (p);
> +      subtype =3D GRUB_EFI_DEVICE_PATH_SUBTYPE (p);
> +
> +      if (type =3D=3D GRUB_EFI_MESSAGING_DEVICE_PATH_TYPE
> +	  && subtype =3D=3D GRUB_EFI_MAC_ADDRESS_DEVICE_PATH_SUBTYPE)
> +	{
> +	  return 1;
> +	}
> +    }
> +
> +  return 0;
> +}
> +
>  static void
>  grub_efinet_findcards (void)
>  {
> @@ -223,6 +262,7 @@ grub_efinet_findcards (void)
>  		   sizeof (card->default_address.mac));
>        card->efi_net =3D net;
>        card->efi_handle =3D *handle;
> +      card->is_efi_mac_device =3D grub_efinet_is_mac_device;
> =20
>        grub_net_card_register (card);
>      }
> diff --git a/include/grub/net.h b/include/grub/net.h
> index 71dc243..4571b72 100644
> --- a/include/grub/net.h
> +++ b/include/grub/net.h
> @@ -140,6 +140,7 @@ struct grub_net_card
>        struct grub_efi_simple_network *efi_net;
>        grub_efi_handle_t efi_handle;
>        grub_size_t last_pkt_size;
> +      int (*is_efi_mac_device) (struct grub_net_card* card);
>      };
>  #endif
>      void *data;


