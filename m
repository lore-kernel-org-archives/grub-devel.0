Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IA7ZN-0006JB-TZ
	for mharc-grub-devel@gnu.org; Sun, 15 Jul 2007 13:07:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IA7ZM-0006J1-9T
	for grub-devel@gnu.org; Sun, 15 Jul 2007 13:07:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IA7ZI-0006I5-MH
	for grub-devel@gnu.org; Sun, 15 Jul 2007 13:07:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IA7ZI-0006Hu-If
	for grub-devel@gnu.org; Sun, 15 Jul 2007 13:07:36 -0400
Received: from smtp-out1.libero.it ([212.52.84.41])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <whites11@inwind.it>) id 1IA7ZH-00089t-WE
	for grub-devel@gnu.org; Sun, 15 Jul 2007 13:07:36 -0400
Received: from localhost (172.31.0.51) by smtp-out1.libero.it (7.3.120)
	id 4688F317014DA909 for grub-devel@gnu.org;
	Sun, 15 Jul 2007 19:07:33 +0200
X-Scanned: with antispam and antivirus automated system at libero.it
Received: from smtp-out2.libero.it ([172.31.0.38])
	by localhost (asav-out10.libero.it [192.168.32.38]) (amavisd-new,
	port 10024) with ESMTP id XvkHsBgKK+DD for <grub-devel@gnu.org>;
	Sun, 15 Jul 2007 19:07:33 +0200 (CEST)
Received: from outrelay08.libero.it (192.168.32.103) by smtp-out2.libero.it
	(7.3.120) id 4611FD38079E2D3B for grub-devel@gnu.org;
	Sun, 15 Jul 2007 19:07:33 +0200
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AgAAAI7xmUbAqBEF/2dsb2JhbAANiEyeKg
Received: from unknown (HELO libero.it) ([192.168.17.5])
	by outrelay08.libero.it with ESMTP; 15 Jul 2007 19:07:31 +0200
Date: Sun, 15 Jul 2007 19:07:33 +0200
Message-Id: <JL8CWL$A0904A31A72873822C81D59FE68CF8D1@libero.it>
MIME-Version: 1.0
X-Sensitivity: 3
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
From: "whites11\@inwind\.it" <whites11@inwind.it>
To: "grub-devel" <grub-devel@gnu.org>
X-XaM3-API-Version: 4.3 (R1) (B3pl19)
X-SenderIP: 83.176.108.165
X-detected-kernel: Linux 2.4-2.6
Subject: Acer arcade instantOn and grub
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
X-List-Received-Date: Sun, 15 Jul 2007 17:07:40 -0000

Hi all.
i have a nice question for you :)
in many acer laptops there is a second poweron button which is called "ar=
cade button".
this is a normal power on button, as you can see:

# more /proc/bus/input/devices
I: Bus=3D0019 Vendor=3D0000 Product=3D0002 Version=3D0000
N: Name=3D"Power Button (FF)"
P: Phys=3Dbutton_power/button/input0
S: Sysfs=3D/class/input/input0
U: Uniq=3D
H: Handlers=3Dkbd event0
B: EV=3D3
B: KEY=3D100000 0 0 0

...

I: Bus=3D0019 Vendor=3D0000 Product=3D0001 Version=3D0000
N: Name=3D"Power Button (CM)"
P: Phys=3DPNP0C0C/button/input0
S: Sysfs=3D/class/input/input2
U: Uniq=3D
H: Handlers=3Dkbd event2
B: EV=3D3
B: KEY=3D100000 0 0 0

when laptop is new (read "when you haven't overridden window's bootloader=
"), pressing the normal power on button causes a normal boot sequence, bu=
t pressing the arcade button causes a different boot sequence.

i don't really want to restore windows boot loader, so: is there a way to=
 replicate this job with grub or grub2?

for any further info please ask.

whites=0A=0A=0A------------------------------------------------------=0AL=
eggi GRATIS le tue mail con il telefonino i-mode=99 di Wind=0Ahttp://i-mo=
de.wind.it/=0A


