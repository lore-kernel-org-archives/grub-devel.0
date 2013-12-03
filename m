Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnoYt-0008O7-Fu
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 06:54:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58929)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VnoYm-0008Gq-1Q
	for grub-devel@gnu.org; Tue, 03 Dec 2013 06:54:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VnoYf-00005l-TM
	for grub-devel@gnu.org; Tue, 03 Dec 2013 06:54:35 -0500
Received: from mga09.intel.com ([134.134.136.24]:44183)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VnoYf-00005d-ND
	for grub-devel@gnu.org; Tue, 03 Dec 2013 06:54:29 -0500
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by orsmga102.jf.intel.com with ESMTP; 03 Dec 2013 03:50:46 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.93,817,1378882800"; d="scan'208";a="445969090"
Received: from irsmsx101.ger.corp.intel.com ([163.33.3.153])
	by orsmga002.jf.intel.com with ESMTP; 03 Dec 2013 03:54:26 -0800
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.135]) by
	IRSMSX101.ger.corp.intel.com ([163.33.3.153]) with mapi id
	14.03.0123.003; Tue, 3 Dec 2013 11:54:26 +0000
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, "cjwatson@ubuntu.com"
	<cjwatson@ubuntu.com>
Subject: RE: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from
	GRUB 0.97?
Thread-Topic: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from
	GRUB 0.97?
Thread-Index: Ac7wHmdXQYLn7/DCQGGYL3nbdf3Tvw==
Date: Tue, 3 Dec 2013 11:54:25 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B13D1FE@IRSMSX104.ger.corp.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.180]
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.24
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
X-List-Received-Date: Tue, 03 Dec 2013 11:54:42 -0000

Hello Colin,

Yes, I discovered it myself. I somehow found one HDD with 32bit GRUB... Ver=
sion 1.96. Lazy to pull and install from grub git the latest snapshot, sinc=
e I am busy with many other stuff (and I should do that, this is the proper=
 way).

But anyway, thank you for the tip. For both versions (1.96 and 2.00+) exact=
ly what you wrote there:

multiboot (hd0,1)/images/kernel
boot

Best Regards,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

-----Original Message-----
From: grub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org [mailto:gr=
ub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org] On Behalf Of Coli=
n Watson
Sent: Tuesday, December 03, 2013 11:18 AM
To: grub-devel@gnu.org
Subject: Re: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from=
 GRUB 0.97?

On Mon, Dec 02, 2013 at 03:38:16PM +0000, Stojsavljevic, Zoran wrote:
> I have old 32bit GRUB version 0.97 installed long time ago on HDD. I =

> am adding to it 32bit kernels for testing with the command: linux =

> (hd0, 1)/images/bzImage_x.y.z [options] ...<cr>
> =

> I was able to add and boot standalone Bare Metal environment (around =

> 60KB in size) using the following two lines:
> kernel (hd0,1)/images/kernel<cr>
> boot<cr>
> =

> This does boot my CPUs to use cases I would like them to execute.
> =

> I tried the same for GRUB version 1.96, but this does not work =

> anymore! Did not try it for GRUB 2.00+...
> =

> The question is: what are the substitutes for commands (in GRUB 0.97):  =

> kernel (hd0,1)/images/kernel<cr> boot<cr> [1] For GRUB 1.96?

I'm pretty sure nobody cares about 1.96 any more; it was a five-year-old ve=
rsion of a development branch.  I'm certainly not going to try to go back a=
nd work out what would have worked with it.  Sorry.  You could always try g=
oing with the instructions for 2.00 if you're desperate, but please just up=
grade instead.

> [2] For GRUB 2.00+?

GRUB Legacy's "kernel" command was a magic thing that tried to detect the k=
ernel type and implement appropriate loading.  In GRUB 2, there's instead a=
 loader command for each kernel type: "linux", "multiboot2", "knetbsd", etc.

Given that your kernel worked with GRUB 0.97, my guesses would be that eith=
er it's a Multiboot 1 kernel (since GRUB Legacy didn't support Multiboot 2)=
, in which case you want the "multiboot" command; or it was relying on the =
16-bit Linux boot protocol, in which case you want the "linux16" command.

The other thing to bear in mind is that GRUB 2 numbers partitions starting =
at 1, not 0, so (hd0,1) in GRUB Legacy typically becomes
(hd0,2) in GRUB 2.

So, putting that all together, my guess is that a menu entry declaration fo=
r your kernel in GRUB 2 would be something like this:

  menuentry "My bare-metal environment" {
    multiboot (hd0,2)/images/kernel
  }

... or, if you just want to type directly at the GRUB shell:

  multiboot (hd0,2)/images/kernel
  boot

Cheers,

-- =

Colin Watson                                       [cjwatson@ubuntu.com]

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel
Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052


