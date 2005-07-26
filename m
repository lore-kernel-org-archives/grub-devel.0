Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DxPkJ-00076C-TN
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2005 09:45:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DxPkI-00073K-4v
	for grub-devel@gnu.org; Tue, 26 Jul 2005 09:45:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DxPcY-0004qB-T1
	for grub-devel@gnu.org; Tue, 26 Jul 2005 09:37:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DxPcV-0004be-Gi
	for grub-devel@gnu.org; Tue, 26 Jul 2005 09:37:19 -0400
Received: from [213.94.219.177] (helo=corvil.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DxPQe-0002v1-4z
	for grub-devel@gnu.org; Tue, 26 Jul 2005 09:25:04 -0400
Received: from draigBrady.com (pixelbeat.local.corvil.com [172.18.1.170])
	by corvil.com (8.13.3/8.13.3) with ESMTP id j6QDDrfY097659
	for <grub-devel@gnu.org>; Tue, 26 Jul 2005 14:13:54 +0100 (IST)
	(envelope-from P@draigBrady.com)
Message-ID: <42E63711.3030309@draigBrady.com>
Date: Tue, 26 Jul 2005 14:13:53 +0100
From: P@draigBrady.com
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.6) Gecko/20040124
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200507242044.19861.okuji@enbug.org>	<b26fbc12845012da894d84a60dc0f2df@penguinppc.org>	<200507251111.56217.okuji@enbug.org>	<42E4BE5F.8030304@draigBrady.com>
	<42E4E543.4060405@draigBrady.com>
In-Reply-To: <42E4E543.4060405@draigBrady.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by corvil.com id
	j6QDDrfY097659
Subject: Re: grub-install
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Jul 2005 13:45:22 -0000

P@draigBrady.com wrote:
> P@draigBrady.com wrote:
>=20
>> As can be seen in the attached common linux disk layout diagram,
>=20
>=20
> sigh, that 16KiB in the diagram should be 32KiB.
> Anyway you get the idea...

Actually do we have 32,256 bytes to use?
I was wondering about sectors 62 & 63 (counting from 0).
On my laptop (that had windows wiped the minute I got it),
I notice that there is a MSWIN4.1 boot record in sector 63
(I think it actually flows over the next 2 sectors also).
So can we generally use that? I.E. does grub provide all
the functionality of that sector?
Also sector 62 has the following? Is that BIOS suspend
to disk info or something, or maybe something left
over from the windos install?

# dd count=3D1 skip=3D62 if=3D/dev/hda 2>/dev/null | od -Ax -tx1z
000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  >................=
<
*
0000c0 67 68 46 50 b6 96 ca 3e bb 35 eb 3d 32 54 4f 53  >ghFP...>.5.=3D2T=
OS<
0000d0 48 49 42 41 00 33 00 00 00 00 00 00 00 00 00 00  >HIBA.3..........=
<
0000e0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  >................=
<
*
000100 00 00 00 00 00 00 00 00 00 34 33 4d 35 33 36 38  >.........43M5368=
<
000110 39 54 00 00 00 00 00 00 00 00 00 00 00 54 4f 53  >9T...........TOS=
<
000120 48 49 42 41 20 4d 4b 32 30 31 38 47 41 53 00 00  >HIBA MK2018GAS..=
<
000130 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  >................=
<
*
000200


--=20
P=E1draig Brady - http://www.pixelbeat.org
--


