Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsfD0-0004RG-Ac
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 15:56:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VsfCr-0004Fk-Bf
	for grub-devel@gnu.org; Mon, 16 Dec 2013 15:56:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VsfCj-0004PW-Mk
	for grub-devel@gnu.org; Mon, 16 Dec 2013 15:56:01 -0500
Received: from gmmr2.centrum.cz ([46.255.227.252]:47403)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VsfCj-0004PK-As
	for grub-devel@gnu.org; Mon, 16 Dec 2013 15:55:53 -0500
Received: from gm-as2.cent (unknown [10.32.3.102])
	by gmmr2.centrum.cz (Postfix) with ESMTP id 73E186000291
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 21:55:50 +0100 (CET)
Received: by gm-as2.cent (Postfix, from userid 65534)
	id 67C896F7E444E; Mon, 16 Dec 2013 21:55:50 +0100 (CET)
X-Original-From: starous@volny.cz
X-Envelope-To: grub-devel@gnu.org
X-Original-IP: 193.86.90.90
Received: from [192.168.6.11] (unknown [193.86.90.90])
	by gm-smtp1.centrum.cz (Postfix) with ESMTPX id 8138460049969
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 21:55:49 +0100 (CET)
Message-ID: <52AF68D1.9060303@volny.cz>
Date: Mon, 16 Dec 2013 21:55:45 +0100
From: =?UTF-8?B?QWxlxaEgTmVzcnN0YQ==?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] EHCI/USBMS corrections
References: <52AACEDA.9060201@volny.cz>	<BBCDB0B9B472124D9EED8CB900AA04CA1F95D181@corpappl747.corp.saab.se>	<20131216145849.4912F50C@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F95D1AD@corpappl747.corp.saab.se>
In-Reply-To: <BBCDB0B9B472124D9EED8CB900AA04CA1F95D1AD@corpappl747.corp.saab.se>
X-Enigmail-Version: 1.6
OpenPGP: id=9AEF08D1
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="USfEHBG1g9TwXL0a8MT4HWOQal8QoWSUC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 46.255.227.252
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
X-List-Received-Date: Mon, 16 Dec 2013 20:56:08 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--USfEHBG1g9TwXL0a8MT4HWOQal8QoWSUC
Content-Type: multipart/mixed;
 boundary="------------020902010505070902040806"

This is a multi-part message in MIME format.
--------------020902010505070902040806
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Dne 16.12.2013 15:42, Melki Christian (consultant) napsal(a):
> I think there was more than that.
> Several lines was more than 80 chars long with diff additions. Cutting =
and pasting them that was wrapped by some client leads to errors.
Yes, you are right.
You can find patch in attachment - I hope in this form it will be OK.
Sorry for inconvenience related to this patch.

>> ... I'd like to try too. Just to get some
>> generic feel for the patch, not that I have any current major problems=
=2E
The problem is random and depends most probably on speed of CPU and EHCI
DMA access. On my desktop PC it usually does not happen but it often
happened on my old notebook where I tried replicate the problem "flash
drive timing out, can't boot vmlinuz/initrd (coreboot payload)".

The problem never happens if "ehci" debugging is on (debug=3D"ehci" or
debug=3D"all") - it is because in this case the debugging texts make
sufficient delay between setup of transfer QH/TD(s) and first test of QH
TD overlay state.

BR,
Ales

--------------020902010505070902040806
Content-Type: text/x-patch;
 name="usb_patch_131212_0.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="usb_patch_131212_0.diff"

diff -purB '--exclude=3D.git*' ./grub/grub-core/bus/usb/ehci.c ./grub_pat=
ched/grub-core/bus/usb/ehci.c
--- ./grub/grub-core/bus/usb/ehci.c	2013-12-13 08:37:58.898205106 +0100
+++ ./grub_patched/grub-core/bus/usb/ehci.c	2013-12-12 23:39:39.048697014=
 +0100
@@ -1483,6 +1483,8 @@ grub_ehci_parse_halt (grub_usb_controlle
   else if ((token & GRUB_EHCI_STATUS_MISSDMF) !=3D 0)
     err =3D GRUB_USB_ERR_DATA;
=20
+  grub_dprintf ("usb", "EHCI-halt: token=3D%08x\n", token);
+
   return err;
 }
=20
@@ -1513,7 +1515,7 @@ grub_ehci_check_transfer (grub_usb_contr
   struct grub_ehci *e =3D dev->data;
   struct grub_ehci_transfer_controller_data *cdata =3D
     transfer->controller_data;
-  grub_uint32_t token;
+  grub_uint32_t token, token_ftd;
=20
   grub_dprintf ("ehci",
 		"check_transfer: EHCI STATUS=3D%08x, cdata=3D%p, qh=3D%p\n",
@@ -1541,13 +1543,18 @@ grub_ehci_check_transfer (grub_usb_contr
     return grub_ehci_parse_notrun (dev, transfer, actual);
=20
   token =3D grub_le_to_cpu32 (cdata->qh_virt->td_overlay.token);
+  /* If the transfer consist from only one TD, we should check */
+  /* if the TD was really executed and deactivated - to prevent */
+  /* false detection of transfer finish. */
+  token_ftd =3D grub_le_to_cpu32 (cdata->td_first_virt->token);
=20
   /* Detect QH halted */
   if ((token & GRUB_EHCI_STATUS_HALTED) !=3D 0)
     return grub_ehci_parse_halt (dev, transfer, actual);
=20
   /* Detect QH not active - QH is not active and no next TD */
-  if ((token & GRUB_EHCI_STATUS_ACTIVE) =3D=3D 0)
+  if (token && ((token & GRUB_EHCI_STATUS_ACTIVE) =3D=3D 0)
+	&& ((token_ftd & GRUB_EHCI_STATUS_ACTIVE) =3D=3D 0))
     {
       /* It could be finish at all or short packet condition */
       if ((grub_le_to_cpu32 (cdata->qh_virt->td_overlay.next_td)
diff -purB '--exclude=3D.git*' ./grub/grub-core/bus/usb/usbtrans.c ./grub=
_patched/grub-core/bus/usb/usbtrans.c
--- ./grub/grub-core/bus/usb/usbtrans.c	2013-12-13 08:37:58.901538939 +01=
00
+++ ./grub_patched/grub-core/bus/usb/usbtrans.c	2013-12-12 22:45:44.07754=
7313 +0100
@@ -302,7 +302,7 @@ grub_usb_bulk_finish_readwrite (grub_usb
     toggle =3D transfer->transactions[transfer->last_trans].toggle ? 0 :=
 1;
   else
     toggle =3D dev->toggle[transfer->endpoint]; /* Nothing done, take or=
iginal */
-  grub_dprintf ("usb", "bulk: toggle=3D%d\n", toggle);
+  grub_dprintf ("usb", "bulk: toggle[%d]=3D%d\n", transfer->endpoint, to=
ggle);
   dev->toggle[transfer->endpoint] =3D toggle;
=20
   if (transfer->dir =3D=3D GRUB_USB_TRANSFER_TYPE_IN)
@@ -342,9 +342,9 @@ grub_usb_bulk_readwrite_packetize (grub_
 				   grub_transfer_type_t type,
 				   grub_size_t size, char *data)
 {
-  grub_size_t actual, transferred;
+  grub_size_t actual=3D0, transferred;
   grub_usb_err_t err =3D GRUB_USB_ERR_NONE;
-  grub_size_t current_size, position;
+  grub_size_t current_size=3D0, position;
   grub_size_t max_bulk_transfer_len =3D MAX_USB_TRANSFER_LEN;
   grub_size_t max;
=20
@@ -369,7 +369,11 @@ grub_usb_bulk_readwrite_packetize (grub_
     }
=20
   if (!err && transferred !=3D size)
+	{
     err =3D GRUB_USB_ERR_DATA;
+    grub_dprintf ("usb", "short packet: size=3D%d, transferred=3D%d\n\t\=
tcurrent_size=3D%d, actual=3D%d\n",
+      size, transferred, current_size, actual);
+	}
   return err;
 }
=20
diff -purB '--exclude=3D.git*' ./grub/grub-core/disk/usbms.c ./grub_patch=
ed/grub-core/disk/usbms.c
--- ./grub/grub-core/disk/usbms.c	2013-12-13 08:37:58.928209769 +0100
+++ ./grub_patched/grub-core/disk/usbms.c	2013-12-12 21:50:07.680775667 +=
0100
@@ -298,6 +298,8 @@ grub_usbms_transfer_bo (struct grub_scsi
   grub_usb_err_t errCSW =3D GRUB_USB_ERR_NONE;
   int retrycnt =3D 3 + 1;
  =20
+  tag++;
+ =20
  retry:
   retrycnt--;
   if (retrycnt =3D=3D 0)
@@ -306,7 +308,7 @@ grub_usbms_transfer_bo (struct grub_scsi
   /* Setup the request.  */
   grub_memset (&cbw, 0, sizeof (cbw));
   cbw.signature =3D grub_cpu_to_le32 (0x43425355);
-  cbw.tag =3D tag++;
+  cbw.tag =3D tag;
   cbw.transfer_length =3D grub_cpu_to_le32 (size);
   cbw.flags =3D (!read_write) << GRUB_USBMS_DIRECTION_BIT;
   cbw.lun =3D scsi->lun; /* In USB MS CBW are LUN bits on another place =
than in SCSI CDB, both should be set correctly. */
@@ -328,6 +330,7 @@ grub_usbms_transfer_bo (struct grub_scsi
    * XXX: Error recovery is maybe still not fully correct. */
   err =3D grub_usb_bulk_write (dev->dev, dev->out,
 			     sizeof (cbw), (char *) &cbw);
+  grub_dprintf ("usb", "write: %d %d\n", err, GRUB_USB_ERR_STALL);
   if (err)
     {
       if (err =3D=3D GRUB_USB_ERR_STALL)
@@ -335,7 +338,7 @@ grub_usbms_transfer_bo (struct grub_scsi
 	  grub_usb_clear_halt (dev->dev, dev->out->endp_addr);
 	  goto CheckCSW;
 	}
-      return grub_error (GRUB_ERR_IO, "USB Mass Storage request failed")=
;
+      goto retry;
     }
=20
   /* Read/write the data, (maybe) according to specification.  */

--------------020902010505070902040806--

--USfEHBG1g9TwXL0a8MT4HWOQal8QoWSUC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iF4EAREIAAYFAlKvaNIACgkQT72HYprvCNFwoQD+Iw6lKmigMg1cKaYt45Df9n5+
sMiPuBBEkqKns/aBSeMA/j3bl9+Kn0XUD4nDqTboefc+soxhMWiZhcqXa/5utXpU
=zpYm
-----END PGP SIGNATURE-----

--USfEHBG1g9TwXL0a8MT4HWOQal8QoWSUC--

