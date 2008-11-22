Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L3mko-0006Jr-Tg
	for mharc-grub-devel@gnu.org; Sat, 22 Nov 2008 02:18:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L3mkm-0006GQ-Cg
	for grub-devel@gnu.org; Sat, 22 Nov 2008 02:18:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L3mkl-0006Eo-FV
	for grub-devel@gnu.org; Sat, 22 Nov 2008 02:18:03 -0500
Received: from [199.232.76.173] (port=53087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L3mkl-0006EX-1H
	for grub-devel@gnu.org; Sat, 22 Nov 2008 02:18:03 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:41635 helo=kirsi1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1L3mkk-00005r-KZ
	for grub-devel@gnu.org; Sat, 22 Nov 2008 02:18:02 -0500
Received: from [127.0.0.1] (84.248.105.254) by kirsi1.inet.fi (8.5.014)
	id 48FC5AC901909BC2 for grub-devel@gnu.org;
	Sat, 22 Nov 2008 09:17:56 +0200
Message-ID: <4927B22E.7080401@nic.fi>
Date: Sat, 22 Nov 2008 09:18:06 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.18 (Windows/20081105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <B27EBC40D200ED48A3F4CC2EBEABAE0B2331C29D@orsmsx501.amr.corp.intel.com>	<49147245.6080105@nic.fi>
	<20081108112536.GA11583@thorin>	<491584C4.5020407@nic.fi>
	<20081108124544.GA25958@thorin>	<20081109015819.GA4022@xolotl.n0ano.com>	<20081109215730.GA26330@thorin>	<20081112185803.GI17223@xolotl.n0ano.com>
	<491C6C71.1090903@nic.fi>	<20081114192458.GO17223@xolotl.n0ano.com>
	<5d649bdb0811211853w6c79ffe2s44fb86cb2f440c01@mail.gmail.com>
In-Reply-To: <5d649bdb0811211853w6c79ffe2s44fb86cb2f440c01@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] PCI serial card support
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
X-List-Received-Date: Sat, 22 Nov 2008 07:18:05 -0000

Neo Jia wrote:
> hi,
>=20
> Will the current GRUB 2 trunk from SVN repository contain the PCI
> searil port card support?
>=20
> I would like to try it out as my mb doesn't have a onboad serial port.

Hi Neo,

Not at this time. Please wait a bit until legal stuff has been completed
so it can be merged.

In meanwhile you can try to determine your IO base address and try it
out with serial's --port=3D0x<base address> argument. With luck you are f=
ine.

Please report what kind of card you have and some details about it (in
example verbose dump of lspci with your serial card section included).

Thanks,
Vesa J=E4=E4skel=E4inen


