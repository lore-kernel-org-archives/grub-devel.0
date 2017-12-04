Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eLl7G-0006c3-19
	for mharc-grub-devel@gnu.org; Mon, 04 Dec 2017 02:24:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wojciech.m.szyfelbein@intel.com>) id 1eLl7D-0006a7-4F
	for grub-devel@gnu.org; Mon, 04 Dec 2017 02:24:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wojciech.m.szyfelbein@intel.com>) id 1eLl79-0003TX-W8
	for grub-devel@gnu.org; Mon, 04 Dec 2017 02:24:35 -0500
Received: from mga14.intel.com ([192.55.52.115]:61252)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <wojciech.m.szyfelbein@intel.com>)
	id 1eLl79-0003T8-Ln
	for grub-devel@gnu.org; Mon, 04 Dec 2017 02:24:31 -0500
Received: from orsmga004.jf.intel.com ([10.7.209.38])
	by fmsmga103.fm.intel.com with ESMTP/TLS/DHE-RSA-AES256-GCM-SHA384;
	03 Dec 2017 23:24:29 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.45,358,1508828400"; d="scan'208";a="155798141"
Received: from irsmsx101.ger.corp.intel.com ([163.33.3.153])
	by orsmga004.jf.intel.com with ESMTP; 03 Dec 2017 23:24:28 -0800
Received: from irsmsx102.ger.corp.intel.com ([169.254.2.180]) by
	IRSMSX101.ger.corp.intel.com ([169.254.1.22]) with mapi id
	14.03.0319.002; Mon, 4 Dec 2017 07:24:27 +0000
From: "Szyfelbein, Wojciech M" <wojciech.m.szyfelbein@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Julien Grall
	<julien.grall@linaro.org>
CC: "fu.wei@linaro.org" <fu.wei@linaro.org>, "xen-devel@lists.xen.org"
	<xen-devel@lists.xen.org>
Subject: RE: [PATCH] arm64/xen: Add missing #address-cells and #size-cells
	properties
Thread-Topic: [PATCH] arm64/xen: Add missing #address-cells and #size-cells
	properties
Thread-Index: AQHTaiFkfaVdIZ33S02G0Tvy4DdXaaMyGXqA
Date: Mon, 4 Dec 2017 07:24:27 +0000
Message-ID: <4E5F8BD4163D2644BB78CF96C7D66D16666FA164@IRSMSX102.ger.corp.intel.com>
References: <20171129170812.31951-1-julien.grall@linaro.org>
	<20171130130609.GA12877@olila.local.net-space.pl>
	<4ca4323f-54a3-b788-fef2-f764adb03ca8@linaro.org>
	<20171130212257.GD16962@olila.local.net-space.pl>
In-Reply-To: <20171130212257.GD16962@olila.local.net-space.pl>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ctpclassification: CTP_IC
x-titus-metadata-40: eyJDYXRlZ29yeUxhYmVscyI6IiIsIk1ldGFkYXRhIjp7Im5zIjoiaHR0cDpcL1wvd3d3LnRpdHVzLmNvbVwvbnNcL0ludGVsMyIsImlkIjoiYmI5NTVjNTAtNjY3NS00MGU5LWFkM2YtMmNmOTZjNzRjZTIwIiwicHJvcHMiOlt7Im4iOiJDVFBDbGFzc2lmaWNhdGlvbiIsInZhbHMiOlt7InZhbHVlIjoiQ1RQX0lDIn1dfV19LCJTdWJqZWN0TGFiZWxzIjpbXSwiVE1DVmVyc2lvbiI6IjE3LjIuNS4xOCIsIlRydXN0ZWRMYWJlbEhhc2giOiJJT0dCcWxSTldNN1k0a0R6NEtIYndqUzZnRzcwSUQwUUM4MTVRTjZcL09GTlwvMTFubEtHNGwrTWE5bzBnZ05TdzEifQ==
dlp-product: dlpe-windows
dlp-version: 11.0.0.116
dlp-reaction: no-action
x-originating-ip: [163.33.239.181]
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.115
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
X-List-Received-Date: Mon, 04 Dec 2017 07:24:36 -0000



-----Original Message-----
From: Grub-devel [mailto:grub-devel-bounces+wojciech.m.szyfelbein=3Dintel.c=
om@gnu.org] On Behalf Of Daniel Kiper
Sent: Thursday, November 30, 2017 10:23 PM
To: Julien Grall <julien.grall@linaro.org>
Cc: grub-devel@gnu.org; fu.wei@linaro.org; xen-devel@lists.xen.org
Subject: Re: [PATCH] arm64/xen: Add missing #address-cells and #size-cells =
properties

On Thu, Nov 30, 2017 at 01:22:37PM +0000, Julien Grall wrote:
> Hi Daniel,
>
> On 30/11/17 13:06, Daniel Kiper wrote:
> >On Wed, Nov 29, 2017 at 05:08:12PM +0000, Julien Grall wrote:
> >>The properties #address-cells and #size-cells are used to know the =

> >>number of cells for ranges provided by "regs". If they don't exist, =

> >>the value are resp. 2 and 1.
> >>
> >>Currently, when multiboot nodes are created it is assumed that =

> >>#address-cells
> >
> >IIRC ARM boot protocol is not related to Multiboot protocol in any way.
> >So, calling it in that way is very confusing. Could you invent a =

> >better not confusion name. Or at least provide a spec. I am happy to =

> >see it in GRUB2 tree.
>
> That's the name of the node see the MODULE_CUSTOM_COMPATIBLE in the =

> code... But this it not the Linux Arm boot protocol, it is an =

> extension currently only used by Xen. See [1].

Oh, boy! It is unfortunate. Sadly it looks that we have to live with this r=
ight now... Too late for change... I would just add the comment to this fil=
e that this is not related to the Multiboot protocol family in any way.

> >>and #size-cells are exactly 2. However, they are never set by GRUB =

> >>and will result to later failure when the device-tree is generated =

> >>by GRUB or contain different values.
> >>
> >>To prevent this failure, create the both properties in the chosen nodes.
> >>
> >>Signed-off-by: Julien Grall <julien.grall@linaro.org>
> >>---
> >>  grub-core/loader/arm64/xen_boot.c | 11 +++++++++++
> >>  1 file changed, 11 insertions(+)
> >>
> >>diff --git a/grub-core/loader/arm64/xen_boot.c =

> >>b/grub-core/loader/arm64/xen_boot.c
> >>index c95d6c5a8..6780b1f0c 100644
> >>--- a/grub-core/loader/arm64/xen_boot.c
> >>+++ b/grub-core/loader/arm64/xen_boot.c
> >>@@ -115,6 +115,17 @@ prepare_xen_hypervisor_params (void *xen_boot_fdt)
> >>    if (chosen_node < 1)
> >>      return grub_error (GRUB_ERR_IO, "failed to get chosen node in =

> >>FDT");
> >>
> >>+  /*
> >>+   * The address and size are always written using 64-bits value. =

> >>+ Set
> >
> >Here you say "64-bits value"...
> >
> >>+   * #address-cells and #size-cells accordingly.
> >>+   */
> >>+  retval =3D grub_fdt_set_prop32 (xen_boot_fdt, chosen_node, =

> >>+ "#address-cells", 2);
> >
> >...and then call grub_fdt_set_prop32(). I am confused...
>
> #address-cells and #size-cells are property to know the number of =

> cells per address/size.
>
> The address and size are 64-bit (i.e 2 cells) as you can see the call =

> to grub_fdt_set_reg64 in the prepare_xen_module_params.

Understood! I will apply this patch next week.

Daniel

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel
--------------------------------------------------------------------

Intel Technology Poland sp. z o.o.
ul. Slowackiego 173 | 80-298 Gdansk | Sad Rejonowy Gdansk Polnoc | VII Wydz=
ial Gospodarczy Krajowego Rejestru Sadowego - KRS 101882 | NIP 957-07-52-31=
6 | Kapital zakladowy 200.000 PLN.

Ta wiadomosc wraz z zalacznikami jest przeznaczona dla okreslonego adresata=
 i moze zawierac informacje poufne. W razie przypadkowego otrzymania tej wi=
adomosci, prosimy o powiadomienie nadawcy oraz trwale jej usuniecie; jakiek=
olwiek
przegladanie lub rozpowszechnianie jest zabronione.
This e-mail and any attachments may contain confidential material for the s=
ole use of the intended recipient(s). If you are not the intended recipient=
, please contact the sender and delete all copies; any review or distributi=
on by
others is strictly prohibited.


