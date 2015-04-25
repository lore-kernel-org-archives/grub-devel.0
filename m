Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ym0p2-0006zo-NN
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2015 10:12:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47657)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ym0oz-0006zg-U5
	for grub-devel@gnu.org; Sat, 25 Apr 2015 10:12:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ym0ov-0001YI-S7
	for grub-devel@gnu.org; Sat, 25 Apr 2015 10:12:41 -0400
Received: from mail-la0-x231.google.com ([2a00:1450:4010:c03::231]:34642)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ym0ov-0001YB-FO
	for grub-devel@gnu.org; Sat, 25 Apr 2015 10:12:37 -0400
Received: by laat2 with SMTP id t2so53119240laa.1
	for <grub-devel@gnu.org>; Sat, 25 Apr 2015 07:12:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=8fnHXnx/KapMCKL69/FzXszndLkimvY2QpH2g8AcQHo=;
	b=o/I92BdOnmAYf9x45nw63E2evgaxKivw8Z+TZH/QWLjThxvgO2iUapwo1T1HVBKxeO
	/uKBA8CwNYCaJVz9MSquEaQORWvMwFnrMRlGkxO3mICMjrW779PdUFxgJRVMne4MqP3a
	woZ4TmOCdKO2O4GwVA7HfAS13dqytCOpOWaFj5aMZ3v3+1G9HnwPaPPaTKq1gQujIK8D
	xCKRRW9mKspX31cpNUIsMNImgOuGUNUJhxHdTDr49yM01lmDW6jUPDDje/yEhiDmAYKd
	3k+znB/LUx5rO+83xBR3KxjWLk4KM7moeb5Y7azUBO1+y7tT55TY9+6b+ecWj4uyotcP
	LW7w==
X-Received: by 10.112.204.72 with SMTP id kw8mr2944712lbc.88.1429971156240;
	Sat, 25 Apr 2015 07:12:36 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	r6sm3416830lbw.10.2015.04.25.07.12.34
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 25 Apr 2015 07:12:35 -0700 (PDT)
Date: Sat, 25 Apr 2015 17:12:33 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Michael Chang <mchang@suse.com>
Subject: Re: [edk2] [PATCH 2/2] efinet: fix lost packets due to active MNP
	instances
Message-ID: <20150425171233.19436c4e@opensuse.site>
In-Reply-To: <20150421061254.GA19491@linux-dsax.tai.apac.novell.com>
References: <1429430471-7229-1-git-send-email-arvidjaar@gmail.com>
	<1429430471-7229-2-git-send-email-arvidjaar@gmail.com>
	<20150420063000.GA19089@linux-dsax.tai.apac.novell.com>
	<20150421061254.GA19491@linux-dsax.tai.apac.novell.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::231
Cc: grub-devel@gnu.org, edk2-devel@lists.sourceforge.net, mmazur@kernel.pl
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
X-List-Received-Date: Sat, 25 Apr 2015 14:12:44 -0000

=D0=92 Tue, 21 Apr 2015 14:12:54 +0800
Michael Chang <mchang@suse.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> > > =20
> > > +static grub_err_t
> > > +open_card (struct grub_net_card *dev)
> > > +{
> > > +  grub_efi_simple_network_t *net;
> >=20
> > I'm not sure about adding null check for dev->efi_net here is necessary
> > or not, as we don't close it in close_card so that reopening a closed
> > interface would make open_protocol fail with EFI_ACCESS_DENIED and in
> > turn makes the entire open_card funtion fail with GRUB_ERR_BAD_DEVICE.
> >=20

This is now implicit in new version - SNP remains open for the driver
lifetime.

> > > +
> > > +  /* FIXME do we need to close Simple Network Protocol here? */
> >=20
> > The question from me is why not? :)
> >=20
> > If we don't close it, the consequence might prevent other application
> > (for eg, the chainloaded one from grub) from using managed network
> > protocol or related one ?
> >=20

That's not so simple. Opening SNP exclusively actually shuts down all
other drivers using it together with all protocols. So if you load e.g.
EFI Shell you cannot use ifconfig there anymore as protocols are no
more present. Of course it is probably possible to bind them again.

Probably this patch should be split in skipping extra devices and
opening SNP exclusively, as they are more or less independent.

>=20
> 2. I tried to get it going by adding card open to
> grub_net_send_ip6_packet (), but experienced another problem as the link
> layer resolve timeout due to the network interface's hardware mac
> address unset (inf->hwaddress.mac). After some debugging I realized
> that's in my net_bootp6 patch, the network interface is added during
> handling of cached dhcpv6 reply packets using the hardware mac provided
> by the card instance, which is again not yet opened.:(
>=20

I tried to avoid second open to avoid situation when those values
change between two open instances. I really miss the possibility to
promote open protocol instance to exclusive use. I now reverted changes
to grub_efinet_findcards and do second exclusive open in ->open.

>=20
> 3. Even I can add the card open earler before hadling the dhcpv6
> packets, it will freeze at grub_efi_open_protocol if the option in use
> is GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE. I was actually using
> GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL in the entire test and am running
> out of idea how to deal with that diversity.
>=20

Somehow I cannot convince my QEMU to netboot over IPv6, so please test
updated version of patch.

From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: [PATCH v2] efinet: fix lost packets due to active MNP instances
Cc: edk2-devel@lists.sourceforge.net
Cc: Michael Chang <mchang@suse.com>
Cc: mmazur@kernel.pl
Cc: msalter@redhat.com

EDK2 network stack is based on Managed Network Protocol which is layered
on top of Simple Management Protocol and does background polling. This
polling races with grub for received (and probably trasmitted) packets
which causes either serious slowdown or complete failure to load files.

Additionaly PXE driver creates two child devices - IPv4 and IPv6 - with
bound SNP instance as well. This means we get three cards for every
physical adapter when enumerating. Not only is this confusing, this
may result in grub ignoring packets that come in via the "wrong" card.

Example of device hierarchy is

 Ctrl[91] PciRoot(0x0)/Pci(0x3,0x0)
   Ctrl[95] PciRoot(0x0)/Pci(0x3,0x0)/MAC(525400123456,0x1)
     Ctrl[B4] PciRoot(0x0)/Pci(0x3,0x0)/MAC(525400123456,0x1)/IPv4(0.0.0.0)
     Ctrl[BC] PciRoot(0x0)/Pci(0x3,0x0)/MAC(525400123456,0x1)/IPv6(0000:000=
0:0000:0000:0000:0000:0000:0000)

Skip PXE created virtual devices and open SNP on base device exclusively.
This destroys all child MNP instances and stops background polling.  We
cannot do it for virtual devices anyway as PXE would probably attempt
to destroy them when stopped and current OVMF crashes when we try to do it.

Exclusive open cannot be done when enumerating cards, as it would destroy
PXE information we need to autoconfigure interface; and it cannot be done
during autoconfiguration as we need to do it for non-PXE boot as well. So
move SNP open to card ->open method and add matching ->close to clean up.

References: https://savannah.gnu.org/bugs/?41731

---
 grub-core/net/drivers/efi/efinet.c | 101 +++++++++++++++++++++++++++++++++=
+++-
 1 file changed, 99 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi=
/efinet.c
index f171f20..46e337a 100644
--- a/grub-core/net/drivers/efi/efinet.c
+++ b/grub-core/net/drivers/efi/efinet.c
@@ -142,9 +142,52 @@ get_card_packet (struct grub_net_card *dev)
   return nb;
 }
=20
+static grub_err_t
+open_card (struct grub_net_card *dev)
+{
+  grub_efi_simple_network_t *net;
+
+  /* Try to reopen SNP exlusively to close any active MNP protocol instance
+     that may compete for packet polling
+   */
+  net =3D grub_efi_open_protocol (dev->efi_handle, &net_io_guid,
+				GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE);
+  if (net)
+    {
+      if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STOPPED
+	  && efi_call_1 (net->start, net) !=3D GRUB_EFI_SUCCESS)
+	return GRUB_ERR_BAD_DEVICE;
+
+      if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STOPPED)
+	return GRUB_ERR_BAD_DEVICE;
+
+      if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STARTED
+	  && efi_call_3 (net->initialize, net, 0, 0) !=3D GRUB_EFI_SUCCESS)
+	return GRUB_ERR_BAD_DEVICE;
+
+      efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
+		  dev->efi_net, &net_io_guid,
+		  grub_efi_image_handle, dev->efi_handle);
+      dev->efi_net =3D net;
+    }
+
+  /* If it failed we just try to run as best as we can */
+  return GRUB_ERR_NONE;
+}
+
+static void
+close_card (struct grub_net_card *dev)
+{
+  efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
+	      dev->efi_net, &net_io_guid,
+	      grub_efi_image_handle, dev->efi_handle);
+}
+
 static struct grub_net_card_driver efidriver =3D
   {
     .name =3D "efinet",
+    .open =3D open_card,
+    .close =3D close_card,
     .send =3D send_card_buffer,
     .recv =3D get_card_packet
   };
@@ -174,6 +217,29 @@ grub_efinet_findcards (void)
     {
       grub_efi_simple_network_t *net;
       struct grub_net_card *card;
+      grub_efi_device_path_t *dp, *parent =3D NULL, *child =3D NULL;
+
+      /* EDK2 UEFI PXE driver creates IPv4 and IPv6 messaging devices as
+	 children of main MAC messaging device. We only need one device with
+	 bound SNP per physical card, otherwise they compete with each other
+	 when polling for incoming packets.
+       */
+      dp =3D grub_efi_get_device_path (*handle);
+      if (!dp)
+	continue;
+      for (; ! GRUB_EFI_END_ENTIRE_DEVICE_PATH (dp); dp =3D GRUB_EFI_NEXT_=
DEVICE_PATH (dp))
+	{
+	  parent =3D child;
+	  child =3D dp;
+	}
+      if (child
+	  && GRUB_EFI_DEVICE_PATH_TYPE (child) =3D=3D GRUB_EFI_MESSAGING_DEVICE_P=
ATH_TYPE
+	  && (GRUB_EFI_DEVICE_PATH_SUBTYPE (child) =3D=3D GRUB_EFI_IPV4_DEVICE_PA=
TH_SUBTYPE
+	      || GRUB_EFI_DEVICE_PATH_SUBTYPE (child) =3D=3D GRUB_EFI_IPV6_DEVICE=
_PATH_SUBTYPE)
+	  && parent
+	  && GRUB_EFI_DEVICE_PATH_TYPE (parent) =3D=3D GRUB_EFI_MESSAGING_DEVICE_=
PATH_TYPE
+	  && GRUB_EFI_DEVICE_PATH_SUBTYPE (parent) =3D=3D GRUB_EFI_MAC_ADDRESS_DE=
VICE_PATH_SUBTYPE)
+	continue;
=20
       net =3D grub_efi_open_protocol (*handle, &net_io_guid,
 				    GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
@@ -251,7 +317,33 @@ grub_efi_net_config_real (grub_efi_handle_t hnd, char =
**device,
     if (! cdp)
       continue;
     if (grub_efi_compare_device_paths (dp, cdp) !=3D 0)
-      continue;
+      {
+	grub_efi_device_path_t *ldp, *dup_dp, *dup_ldp;
+	int match;
+
+	/* EDK2 UEFI PXE driver creates pseudo devices with type IPv4/IPv6
+	   as children of Ethernet card and binds PXE and Load File protocols
+	   to it. Loaded Image Device Path protocol will point to these pseudo
+	   devices. We skip them when enumerating cards, so here we need to
+	   find matching MAC device.
+         */
+	ldp =3D grub_efi_find_last_device_path (dp);
+	if (GRUB_EFI_DEVICE_PATH_TYPE (ldp) !=3D GRUB_EFI_MESSAGING_DEVICE_PATH_T=
YPE
+	    || (GRUB_EFI_DEVICE_PATH_SUBTYPE (ldp) !=3D GRUB_EFI_IPV4_DEVICE_PATH=
_SUBTYPE
+		&& GRUB_EFI_DEVICE_PATH_SUBTYPE (ldp) !=3D GRUB_EFI_IPV6_DEVICE_PATH_SUB=
TYPE))
+	  continue;
+	dup_dp =3D grub_efi_duplicate_device_path (dp);
+	if (!dup_dp)
+	  continue;
+	dup_ldp =3D grub_efi_find_last_device_path (dup_dp);
+	dup_ldp->type =3D GRUB_EFI_END_DEVICE_PATH_TYPE;
+	dup_ldp->subtype =3D GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;
+	dup_ldp->length =3D sizeof (*dup_ldp);
+	match =3D grub_efi_compare_device_paths (dup_dp, cdp) =3D=3D 0;
+	grub_free (dup_dp);
+	if (!match)
+	  continue;
+      }
     pxe =3D grub_efi_open_protocol (hnd, &pxe_io_guid,
 				  GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
     if (! pxe)
@@ -278,6 +370,11 @@ GRUB_MOD_FINI(efinet)
=20
   FOR_NET_CARDS_SAFE (card, next)=20
     if (card->driver =3D=3D &efidriver)
-      grub_net_card_unregister (card);
+      {
+	grub_net_card_unregister (card);
+	grub_free (card->txbuf);
+	grub_free (card->rcvbuf);
+	grub_free (card);
+      }
 }
=20
--=20
tg: (c981fc7..) u/efinet/skip_ipv46 (depends on: e/efinet/dp_utils)

