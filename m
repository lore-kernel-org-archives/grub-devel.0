Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1atAPx-0003ZX-0C
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2016 04:56:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43773)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chenzhihui244@msn.com>) id 1atAPt-0003VM-VC
	for grub-devel@gnu.org; Thu, 21 Apr 2016 04:56:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chenzhihui244@msn.com>) id 1atAPp-0003QJ-Ia
	for grub-devel@gnu.org; Thu, 21 Apr 2016 04:56:53 -0400
Received: from bay004-omc2s9.hotmail.com ([65.54.190.84]:59181)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chenzhihui244@msn.com>) id 1atAPp-0003QD-7S
	for grub-devel@gnu.org; Thu, 21 Apr 2016 04:56:49 -0400
Received: from APC01-PU1-obe.outbound.protection.outlook.com ([65.54.190.124])
	by BAY004-OMC2S9.hotmail.com over TLS secured channel with
	Microsoft SMTPSVC(7.5.7601.23008); Thu, 21 Apr 2016 01:36:46 -0700
Received: from HK2APC01FT053.eop-APC01.prod.protection.outlook.com
	(10.152.248.60) by HK2APC01HT051.eop-APC01.prod.protection.outlook.com
	(10.152.249.143) with Microsoft SMTP Server (TLS) id 15.1.453.6;
	Thu, 21 Apr 2016 08:36:44 +0000
Received: from KL1PR06MB1141.apcprd06.prod.outlook.com (10.152.248.58) by
	HK2APC01FT053.mail.protection.outlook.com (10.152.249.8) with Microsoft
	SMTP Server (TLS) id 15.1.453.6 via Frontend Transport;
	Thu, 21 Apr 2016 08:36:43 +0000
Received: from KL1PR06MB1141.apcprd06.prod.outlook.com ([10.169.31.15]) by
	KL1PR06MB1141.apcprd06.prod.outlook.com ([10.169.31.15]) with mapi id
	15.01.0466.023; Thu, 21 Apr 2016 08:36:37 +0000
From: chen zhihui <chenzhihui244@msn.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: "jerome.forissier@linaro.org" <jerome.forissier@linaro.org>, chen zhihui
	<chenzhihui244@msn.com>, chenzhihui <chenzhihui4@huawei.com>
Subject: [PATCH] efinet: get bootstrap info from proxy offer packet
Thread-Topic: [PATCH] efinet: get bootstrap info from proxy offer packet
Thread-Index: AQHRm6jrVokM7N6wAkCOPHbhgJRfnw==
Date: Thu, 21 Apr 2016 08:36:37 +0000
Message-ID: <KL1PR06MB1141BCF659FD7622D3542592896E0@KL1PR06MB1141.apcprd06.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=softfail (sender IP is 25.152.248.58)
	smtp.mailfrom=msn.com; gnu.org; dkim=none (message not signed)
	header.d=none;gnu.org; dmarc=fail action=none header.from=msn.com;
received-spf: SoftFail (protection.outlook.com: domain of transitioning
	msn.com discourages use of 25.152.248.58 as permitted sender)
x-ms-exchange-messagesentrepresentingtype: 1
x-eopattributedmessage: 0
x-forefront-antispam-report: CIP:25.152.248.58; IPV:NLI; CTRY:GB; EFV:NLI;
	SFV:NSPM; SFS:(10019020)(98900003); DIR:OUT; SFP:1102; SCL:1;
	SRVR:HK2APC01HT051; H:KL1PR06MB1141.apcprd06.prod.outlook.com;
	FPR:; SPF:SoftFail; MLV:ovrnspm; A:1; MX:1; LANG:en; 
x-ms-office365-filtering-correlation-id: 13739637-a638-482e-8a19-08d369c00b45
x-microsoft-antispam: UriScan:; BCL:0; PCL:0; RULEID:(5061506196)(5061507196);
	SRVR:HK2APC01HT051; 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(432015012)(82015046);
	SRVR:HK2APC01HT051; BCL:0; PCL:0; RULEID:; SRVR:HK2APC01HT051; 
x-forefront-prvs: 091949432C
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Apr 2016 08:36:37.2492 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: HK2APC01HT051
X-OriginalArrivalTime: 21 Apr 2016 08:36:46.0299 (UTC)
	FILETIME=[F08C42B0:01D19BA8]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.54.190.84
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
X-List-Received-Date: Thu, 21 Apr 2016 08:56:55 -0000

From: chenzhihui <chenzhihui244@msn.com>

Bootstrap server ip address and boot file name maybe come from
a separate proxy DHCP server, check the proxy_offer packet if
failed with dhcp_ack packet.

Signed-off-by: chenzhihui <chenzhihui4@huawei.com>
Tested-by: Jerome Forissier <jerome.forissier@linaro.org>
---
 grub-core/net/bootp.c              | 170 +++++++++++++++++++++++++++++++++=
+++-
 grub-core/net/drivers/efi/efinet.c |  23 ++++-
 include/grub/net.h                 |  10 +++
 3 files changed, 200 insertions(+), 3 deletions(-)

diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
index 4fdeac3..52f4051 100644
--- a/grub-core/net/bootp.c
+++ b/grub-core/net/bootp.c
@@ -186,7 +186,7 @@ grub_net_configure_by_dhcp_ack (const char *name,
     }
 #endif
=20
-  if (size > OFFSET_OF (boot_file, bp))
+  if (size > OFFSET_OF (boot_file, bp) && bp->boot_file[0])
     grub_env_set_net_property (name, "boot_file", bp->boot_file,
                                sizeof (bp->boot_file));
   if (is_def)
@@ -233,7 +233,7 @@ grub_net_configure_by_dhcp_ack (const char *name,
 	}
     }
=20
-  if (size > OFFSET_OF (boot_file, bp) && path)
+  if (size > OFFSET_OF (boot_file, bp) && bp->boot_file[0] && path)
     {
       *path =3D grub_strndup (bp->boot_file, sizeof (bp->boot_file));
       grub_print_error ();
@@ -263,6 +263,172 @@ grub_net_configure_by_dhcp_ack (const char *name,
   return inter;
 }
=20
+struct dhcp4_packet_option {
+	grub_uint8_t code;
+	grub_uint8_t length;
+	grub_uint8_t data[0];
+};
+
+/*
+ * Get specified option from DHCP extension data
+ *
+ * from PxeBcDhcp.c of UEFI
+ *
+ */
+static struct dhcp4_packet_option *
+dhcp_proxy_extension_option (const grub_uint8_t *buf,
+		grub_size_t size,
+		grub_uint8_t code)
+{
+	struct dhcp4_packet_option *option =3D (struct dhcp4_packet_option *)buf;
+	grub_size_t offset =3D 0;
+
+	while (offset < size && option->code !=3D GRUB_NET_BOOTP_END) {
+		if (option->code =3D=3D code)
+			return option;
+
+		if (option->code =3D=3D GRUB_NET_BOOTP_PAD)
+			offset++;
+		else
+			offset +=3D option->length + 2;
+
+		option =3D (struct dhcp4_packet_option *)(buf + offset);
+	}
+
+	return NULL;
+}
+
+#define PXE_CLASS_ID "PXEClient"
+
+static int
+proxy_offer_is_valid(const struct grub_net_bootp_packet *bp,
+		grub_size_t size)
+{
+	const grub_uint8_t *buf;
+	grub_uint32_t option_size;
+	struct dhcp4_packet_option *option;
+
+	if (size <=3D OFFSET_OF (vendor, bp) + sizeof (grub_uint32_t))
+		return 0;
+
+	if (bp->vendor[0] !=3D GRUB_NET_BOOTP_RFC1048_MAGIC_0
+			|| bp->vendor[1] !=3D GRUB_NET_BOOTP_RFC1048_MAGIC_1
+			|| bp->vendor[2] !=3D GRUB_NET_BOOTP_RFC1048_MAGIC_2
+			|| bp->vendor[3] !=3D GRUB_NET_BOOTP_RFC1048_MAGIC_3)
+		return 0;
+
+	buf =3D bp->vendor + sizeof (grub_uint32_t);
+	option_size =3D size - OFFSET_OF(vendor, bp) - sizeof (grub_uint32_t);
+	option =3D dhcp_proxy_extension_option(buf, option_size, GRUB_NET_DHCP_CL=
ASS_ID);
+	if (option =3D=3D NULL)
+		return 0;
+
+	if (option->length < grub_strlen(PXE_CLASS_ID))
+		return 0;
+
+	if (grub_strncmp(option->data, PXE_CLASS_ID, grub_strlen(PXE_CLASS_ID)))
+		return 0;
+
+	return 1;
+}
+
+void
+grub_net_configure_by_proxy_offer (const struct grub_net_bootp_packet *bp,
+				grub_size_t size,
+				char **device,
+				char **path)
+{
+	const grub_uint8_t *buf =3D bp->vendor + sizeof (grub_uint32_t);
+	grub_uint32_t option_size =3D
+		size - OFFSET_OF(vendor, bp) - sizeof (grub_uint32_t);
+	struct dhcp4_packet_option *option;
+
+	if (device =3D=3D NULL)
+		return;
+
+	if (!proxy_offer_is_valid(bp, size))
+		return;
+
+	if (!*device && bp->server_ip)
+	{
+		*device =3D grub_xasprintf ("tftp,%d.%d.%d.%d",
+				((grub_uint8_t *) &bp->server_ip)[0],
+				((grub_uint8_t *) &bp->server_ip)[1],
+				((grub_uint8_t *) &bp->server_ip)[2],
+				((grub_uint8_t *) &bp->server_ip)[3]);
+		grub_print_error ();
+	}
+
+	option =3D dhcp_proxy_extension_option(buf,
+			option_size, GRUB_NET_DHCP_OVERLOAD);
+
+	if ((option =3D=3D NULL || option->data[0] =3D=3D 1) && !*device && bp->s=
erver_name[0])
+	{
+		*device =3D grub_xasprintf ("tftp,%s", bp->server_name);
+		grub_print_error ();
+	}
+
+	if (!*device)
+	{
+		option =3D dhcp_proxy_extension_option(buf,
+				option_size, GRUB_NET_DHCP_SERVER_ID);
+
+		if (option) {
+			*device =3D grub_xasprintf("tftp,%d.%d.%d.%d",
+					option->data[0],
+					option->data[1],
+					option->data[2],
+					option->data[3]);
+			grub_print_error ();
+		}
+	}
+
+	if (*device && grub_net_default_server =3D=3D NULL)
+		grub_net_default_server =3D grub_strdup((*device) + 5);
+
+	if (path && !*path) {
+		option =3D dhcp_proxy_extension_option(buf,
+				option_size, GRUB_NET_DHCP_OVERLOAD);
+
+		if (option =3D=3D NULL || option->data[0] =3D=3D 2)
+		{
+			*path =3D grub_strndup (bp->boot_file, sizeof (bp->boot_file));
+			grub_print_error ();
+
+			if (*path)
+			{
+				char *slash;
+
+				slash =3D grub_strrchr (*path, '/');
+				if (slash)
+					*slash =3D 0;
+				else
+					**path =3D 0;
+			}
+		}
+		else
+		{
+			option =3D dhcp_proxy_extension_option(buf,
+					option_size, GRUB_NET_DHCP_BOOTFILE);
+			if (option) {
+				*path =3D grub_strndup (option->data, option->length);
+				grub_print_error ();
+
+				if (*path)
+				{
+					char *slash;
+
+					slash =3D grub_strrchr (*path, '/');
+					if (slash)
+						*slash =3D 0;
+					else
+						**path =3D 0;
+				}
+			}
+		}
+	}
+}
+
 void
 grub_net_process_dhcp (struct grub_net_buff *nb,
 		       struct grub_net_card *card)
diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi=
/efinet.c
index 5388f95..ef0ccd9 100644
--- a/grub-core/net/drivers/efi/efinet.c
+++ b/grub-core/net/drivers/efi/efinet.c
@@ -338,6 +338,7 @@ grub_efi_net_config_real (grub_efi_handle_t hnd, char *=
*device,
   FOR_NET_CARDS (card)
   {
     grub_efi_device_path_t *cdp;
+	struct grub_net_network_level_interface *inter;
     struct grub_efi_pxe *pxe;
     struct grub_efi_pxe_mode *pxe_mode;
     if (card->driver !=3D &efidriver)
@@ -378,11 +379,31 @@ grub_efi_net_config_real (grub_efi_handle_t hnd, char=
 **device,
     if (! pxe)
       continue;
     pxe_mode =3D pxe->mode;
-    grub_net_configure_by_dhcp_ack (card->name, card, 0,
+    inter =3D grub_net_configure_by_dhcp_ack (card->name, card, 0,
 				    (struct grub_net_bootp_packet *)
 				    &pxe_mode->dhcp_ack,
 				    sizeof (pxe_mode->dhcp_ack),
 				    1, device, path);
+
+	/*
+	 * Bootstrap server ip address and file name maybe
+	 * come from a separate proxy DHCP server,
+	 * so check the proxy_offer DHCP packet
+	 *
+	 */
+	if (inter && *path =3D=3D NULL) {
+		if (*device) {
+			grub_free(*device);
+			*device =3D NULL;
+		}
+
+		grub_net_configure_by_proxy_offer(
+				(struct grub_net_bootp_packet *)&pxe_mode->proxy_offer,
+				sizeof (pxe_mode->proxy_offer),
+				device,
+				path);
+	}
+
     return;
   }
 }
diff --git a/include/grub/net.h b/include/grub/net.h
index b62643a..f107a23 100644
--- a/include/grub/net.h
+++ b/include/grub/net.h
@@ -433,6 +433,10 @@ enum
     GRUB_NET_BOOTP_DOMAIN =3D 0x0f,
     GRUB_NET_BOOTP_ROOT_PATH =3D 0x11,
     GRUB_NET_BOOTP_EXTENSIONS_PATH =3D 0x12,
+	GRUB_NET_DHCP_OVERLOAD =3D 0x34,
+	GRUB_NET_DHCP_SERVER_ID =3D 0x36,
+	GRUB_NET_DHCP_CLASS_ID =3D 0x3c,
+	GRUB_NET_DHCP_BOOTFILE =3D 0x43,
     GRUB_NET_BOOTP_END =3D 0xff
   };
=20
@@ -444,6 +448,12 @@ grub_net_configure_by_dhcp_ack (const char *name,
 				grub_size_t size,
 				int is_def, char **device, char **path);
=20
+void
+grub_net_configure_by_proxy_offer (const struct grub_net_bootp_packet *bp,
+				grub_size_t size,
+				char **device,
+				char **path);
+
 grub_err_t
 grub_net_add_ipv4_local (struct grub_net_network_level_interface *inf,
 			 int mask);
--=20
1.9.1


