Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i7qsO-00050q-9U
	for mharc-grub-devel@gnu.org; Tue, 10 Sep 2019 20:52:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59248)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <michael@michaelbideau.net>) id 1i7oe4-0000H2-1D
 for grub-devel@gnu.org; Tue, 10 Sep 2019 18:29:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <michael@michaelbideau.net>) id 1i7odz-00062p-SP
 for grub-devel@gnu.org; Tue, 10 Sep 2019 18:29:55 -0400
Received: from relay5-d.mail.gandi.net ([217.70.183.197]:45695)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <michael@michaelbideau.net>)
 id 1i7ody-0005zQ-0L
 for grub-devel@gnu.org; Tue, 10 Sep 2019 18:29:50 -0400
X-Originating-IP: 80.215.219.196
Received: from [10.86.182.15] (unknown [80.215.219.196])
 (Authenticated sender: perso@michaelbideau.net)
 by relay5-d.mail.gandi.net (Postfix) with ESMTPSA id C49BC1C0005;
 Tue, 10 Sep 2019 22:29:44 +0000 (UTC)
Date: Wed, 11 Sep 2019 00:29:42 +0200
In-Reply-To: <b4c4749b-7d07-bf5a-54ce-7a21cfc39b4c@molgen.mpg.de>
References: <9AF3595C-1B98-4368-82AE-29EC48B4030B@gmail.com>
 <81599555-612e-fb2d-84d6-708f5c38c6fa@molgen.mpg.de>
 <918AA3F4-727E-4715-A06A-74C864249F82@gmail.com>
 <b4c4749b-7d07-bf5a-54ce-7a21cfc39b4c@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary="----17GHQLKPJ8RUZ2WV8A7B1E3KY75QCP"
Content-Transfer-Encoding: 7bit
Subject: Re: Patch that fixes an 'at_keyboard' module issue (unreliable key
 presses)
To: Paul Menzel <pmenzel@molgen.mpg.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>
From: Michael Bideau <michael@michaelbideau.net>
Message-ID: <BB12E251-5ED2-41B1-95F1-35DEA3B379A7@michaelbideau.net>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.70.183.197
X-Mailman-Approved-At: Tue, 10 Sep 2019 20:52:51 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Sep 2019 22:29:59 -0000

------17GHQLKPJ8RUZ2WV8A7B1E3KY75QCP
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Paul and everyone,

My turn to be sorry for the late reply=2E
I was on my first sailing cruise last week, no computer on board=2E Scary
(45 knots), beautiful and a real team effort=2E Like grub dev' ahah=2E

My answer inline below=2E=2E=2E

Best regards,

Michael

Le mardi 03 septembre 2019 =C3=A0 13:48 +0200, Paul Menzel a =C3=A9crit :
> Dear Michael,
>=20
>=20
> I am sorry for the late reply=2E
>=20
>=20
> On 2019-08-29 00:24, Michael Bideau wrote:
>=20
> > Le mardi 27 ao=C3=BBt 2019 =C3=A0 11:57 +0200, Paul Menzel a =C3=A9cri=
t :
> > > On 8/24/19 9:09 PM, Michael Bideau wrote:
> > >=20
> > > > This patch fixes an issue that prevented the 'at_keyboard'
> > > > module
> > > > to work (for me)=2E
> > > >=20
> > > > The cause is a bad/wrong return value in the function
> > > > 'grub_at_keyboard_getkey()' in file=20
> > > > 'grub-core/term/at_keyboard=2Ec' at line 234=2E
> > > >=20
> > > > ///////// patch /////////
> > > > diff --git a/grub-core/term/at_keyboard=2Ec b/grub-
> > > > core/term/at_keyboard=2Ec
> > > > index f0a986eb1=2E=2E597111077 100644
> > > > --- a/grub-core/term/at_keyboard=2Ec
> > > > +++ b/grub-core/term/at_keyboard=2Ec
> > > > @@ -234,7 +234,7 @@ grub_at_keyboard_getkey (struct
> > > > grub_term_input
> > > > *term __attribute__ ((unused)))
> > > >      return GRUB_TERM_NO_KEY;
> > > > =20
> > > >    if (! KEYBOARD_ISREADY (grub_inb (KEYBOARD_REG_STATUS)))
> > > > -    return -1;
> > > > +    return GRUB_TERM_NO_KEY;
> > > >    at_key =3D grub_inb (KEYBOARD_REG_DATA);
> > > >    old_led =3D ps2_state=2Eled_status;
> > > > ///////// end of patch /////////
> > > >=20
> > > >=20
> > > > My symptoms were to have an unresponsive keyboard: keys needed
> > > > to be pressed 10x and more to effectively be printed, sometimes
> > > > generating multiple key presses (after 1 or 2 sec of no
> > > > printing)=2E Very problematic for typing passphrase in early
> > > > stage
> > > > (with GRUB_ENABLE_CRYPTODISK)=2E When switching to 'console'
> > > > terminal input, keyboard works perfectly=2E It also worked great
> > > > with grub 2=2E02 packaged by Debian (2=2E02+dfsg1- 20)=2E It was n=
ot
> > > > an
> > > > output issue, but an input one=2E
> > >=20
> > > [=E2=80=A6]
> > > I think I had a similar issue and tried to fix it in commit
> > > d3a3543a
> > > (normal/menu: Do not treat error values as key presses) [1],
> > > present
> > > in GRUB 2=2E04=2E Do you have that commit in your tree?
> >=20
> > Yes I have this/your commit in my tree=2E
> >=20
> > ///////// your patch d3a3543a /////////
> > diff --git a/grub-core/normal/menu=2Ec b/grub-core/normal/menu=2Ec
> > index e7a83c2d6=2E=2Ed5e0c79a7 100644
> > --- a/grub-core/normal/menu=2Ec
> > +++ b/grub-core/normal/menu=2Ec
> > @@ -698,7 +698,8 @@ run_menu (grub_menu_t menu, int nested, int
> > *auto_boot)
> > =20
> >        c =3D grub_getkey_noblock ();
> > =20
> > -      if (c !=3D GRUB_TERM_NO_KEY)
> > +      /* Negative values are returned on error=2E */
> > +      if ((c !=3D GRUB_TERM_NO_KEY) && (c > 0))
> >         {
> >           if (timeout >=3D 0)
> >             {
> > ///////// end of your patch d3a3543a /////////
> >=20
> > For what I understand, your patch seems to "only" address
> > normal/menu
> > timeout issue (but I might be wrong, I'm still very new to grub2
> > code),
> > but mine fixes the keyboard (if input is 'at_keyboard') wherever it
> > is
> > used in the normal/menu or in the grub terminal/shell or even with
> > the
> > cryptomount utility (typing passphrase was my issue at the
> > beginning)=2E
> >=20
> > To be clear, with the last checkout (commit 4e75b2ae3), that
> > includes
> > your commit d3a3543a, I have my keyboard not working reliably (as
> > described previously), and with my patch it works perfectly
> > (meaning
> > in the grub terminal/shell I can type commands seamlessly and even
> > use different keyboard layouts)=2E
>=20
> You are correct=2E Thank you for the analysis=2E Could you please create
> a
> =E2=80=9Cproper=E2=80=9D commit with a commit message (most can be taken=
 from your
> mail), and send that to this list?

The "proper" commit :

///////// show 261dd4318 /////////
at_keyboard: fix unreliable key presses

This patch fixes an issue that prevented the 'at_keyboard' module to work =
(for me)=2E

The cause is a bad/wrong return value in the function 'grub_at_keyboard_ge=
tkey()' in file 'grub-core/term/at_keyboard=2Ec' at line 237=2E

My symptoms were to have an unresponsive keyboard: keys needed to be press=
ed 10x and more to
effectively be printed, sometimes generating multiple key presses (after 1=
 or 2 sec of no printing)=2E
Very problematic for typing passphrase in early stage (with GRUB_ENABLE_CR=
YPTODISK)=2E
When switching to 'console' terminal input, keyboard works perfectly=2E
It also worked great with grub 2=2E02 packaged by Debian (2=2E02+dfsg1-20)=
=2E
It was not an output issue, but an input one=2E

I've managed to analyse the issue and found where it came from: the follow=
ing commit:
---------- commit ----------
Commit: 216950a4eea1a1ead1c28eaca94e34ea2ef2ad19
Author: Vladimir Serbinenko <phcoder@gmail=2Ecom>
Date: Mon May 8 21:41:22 2017 +0200

at_keyboard: Split protocol from controller code=2E

On vexpress controller is different but protocol is the same, so reuse the=
 code=2E
---------- end of commit ----------

3 lines where moved from the function 'fetch_key()' in file 'grub-core/ter=
m/at_keyboard=2Ec', to the begining of function 'grub_at_keyboard_getkey()'=
 (same file)=2E
But returning '-1' made sense when in function 'fetch_key()' but not anymo=
re in function 'grub_at_keyboard_getkey()', which should return 'GRUB_TERM_=
NO_KEY'=2E

I think it was just an incomplete cut-paste, missing a small manual correc=
tion=2E
Better fix it=2E
///////// end of commit /////////

Please, feel free to edit/cut the commit message as you wish=2E

> By the way, do you only have this problem on one machine or all? Can
> it
> be reproduced in QEMU?

Actually I only have that issue with my libvirt-qemu-kvm virtual
machines (where I do grub tweaking and theming)=2E
I've never used qemu directly, only through libvirt and with a GUI
(virt-manager)=2E

But I can provide you the log of libvirt containing the qemu command,
and the dump of my VM configuration (and some host informations)=2E See
below=2E

///////// log of libvirt: /var/log/libvirt/qemu/debian9=2Elog /////////
019-09-10 21:27:15=2E157+0000: starting up libvirt version: 4=2E10=2E0, pa=
ckage: 2 (Guido G=C3=BCnther <agx@sigxcpu=2Eorg> Tue, 18 Dec 2018 12:55:10 =
+0100), qemu version: 2=2E12=2E0Debian 1:2=2E12+dfsg-3+b1, kernel: 4=2E9=2E=
0-8-amd64, hostname: debian-host
LC_ALL=3DC PATH=3D/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:=
/bin QEMU_AUDIO_DRV=3Dspice /usr/bin/kvm -name guest=3Ddebian9,debug-thread=
s=3Don -S -object secret,id=3DmasterKey0,format=3Draw,file=3D/var/lib/libvi=
rt/qemu/domain-1-debian9/master-key=2Eaes -machine pc-i440fx-2=2E8,accel=3D=
kvm,usb=3Doff,vmport=3Doff,dump-guest-core=3Doff -cpu Nehalem -m 1024 -real=
time mlock=3Doff -smp 1,sockets=3D1,cores=3D1,threads=3D1 -uuid 360d8792-c3=
4f-43d6-bc80-149de68ff11b -no-user-config -nodefaults -chardev socket,id=3D=
charmonitor,fd=3D26,server,nowait -mon chardev=3Dcharmonitor,id=3Dmonitor,m=
ode=3Dcontrol -rtc base=3Dutc,driftfix=3Dslew -global kvm-pit=2Elost_tick_p=
olicy=3Ddelay -no-hpet -no-shutdown -global PIIX4_PM=2Edisable_s3=3D1 -glob=
al PIIX4_PM=2Edisable_s4=3D1 -boot menu=3Don,strict=3Don -device ich9-usb-e=
hci1,id=3Dusb,bus=3Dpci=2E0,addr=3D0x4=2E0x7 -device ich9-usb-uhci1,masterb=
us=3Dusb=2E0,firstport=3D0,bus=3Dpci=2E0,multifunction=3Don,addr=3D0x4 -dev=
ice ich9-usb-uhci2,masterbus=3Dusb=2E0,firstport=3D2,bus=3Dpci=2E0,addr=3D0=
x4=2E0x1 -device ich9-usb-uhci3,masterbus=3Dusb=2E0,firstport=3D4,bus=3Dpci=
=2E0,addr=3D0x4=2E0x2 -device lsi,id=3Dscsi0,bus=3Dpci=2E0,addr=3D0x6 -devi=
ce ahci,id=3Dsata0,bus=3Dpci=2E0,addr=3D0x7 -device virtio-serial-pci,id=3D=
virtio-serial0,bus=3Dpci=2E0,addr=3D0x5 -drive file=3D/var/lib/libvirt/imag=
es/debian-9=2E5=2E0-amd64-netinst=2Eiso,format=3Draw,if=3Dnone,id=3Ddrive-i=
de0-0-0,readonly=3Don -device ide-cd,bus=3Dide=2E0,unit=3D0,drive=3Ddrive-i=
de0-0-0,id=3Dide0-0-0,bootindex=3D2 -drive file=3D/home/michael/VMs/test-bt=
rfs1=2Eqcow2,format=3Dqcow2,if=3Dnone,id=3Ddrive-sata0-0-0 -device ide-hd,b=
us=3Dsata0=2E0,drive=3Ddrive-sata0-0-0,id=3Dsata0-0-0,bootindex=3D1 -drive =
file=3D/home/michael/VMs/test-btrfs2=2Eqcow2,format=3Dqcow2,if=3Dnone,id=3D=
drive-sata0-0-1 -device ide-hd,bus=3Dsata0=2E1,drive=3Ddrive-sata0-0-1,id=
=3Dsata0-0-1 -netdev tap,fd=3D28,id=3Dhostnet0,vhost=3Don,vhostfd=3D29 -dev=
ice virtio-net-pci,netdev=3Dhostnet0,id=3Dnet0,mac=3D52:54:00:68:f1:50,bus=
=3Dpci=2E0,addr=3D0x3 -chardev pty,id=3Dcharserial0 -device isa-serial,char=
dev=3Dcharserial0,id=3Dserial0 -chardev socket,id=3Dcharchannel0,fd=3D30,se=
rver,nowait -device virtserialport,bus=3Dvirtio-serial0=2E0,nr=3D1,chardev=
=3Dcharchannel0,id=3Dchannel0,name=3Dorg=2Eqemu=2Eguest_agent=2E0 -chardev =
spicevmc,id=3Dcharchannel1,name=3Dvdagent -device virtserialport,bus=3Dvirt=
io-serial0=2E0,nr=3D2,chardev=3Dcharchannel1,id=3Dchannel1,name=3Dcom=2Ered=
hat=2Espice=2E0 -device usb-tablet,id=3Dinput0,bus=3Dusb=2E0,port=3D1 -spic=
e port=3D5900,addr=3D127=2E0=2E0=2E1,disable-ticketing,image-compression=3D=
off,seamless-migration=3Don -device qxl-vga,id=3Dvideo0,ram_size=3D67108864=
,vram_size=3D67108864,vram64_size_mb=3D0,vgamem_mb=3D16,max_outputs=3D1,bus=
=3Dpci=2E0,addr=3D0x2 -chardev spicevmc,id=3Dcharredir0,name=3Dusbredir -de=
vice usb-redir,chardev=3Dcharredir0,id=3Dredir0,bus=3Dusb=2E0,port=3D2 -cha=
rdev spicevmc,id=3Dcharredir1,name=3Dusbredir -device usb-redir,chardev=3Dc=
harredir1,id=3Dredir1,bus=3Dusb=2E0,port=3D3 -device virtio-balloon-pci,id=
=3Dballoon0,bus=3Dpci=2E0,addr=3D0x8 -sandbox on,obsolete=3Ddeny,elevatepri=
vileges=3Ddeny,spawn=3Ddeny,resourcecontrol=3Ddeny -msg timestamp=3Don

2019-09-10T21:27:15=2E760474Z qemu-system-x86_64: -chardev pty,id=3Dcharse=
rial0: char device redirected to /dev/pts/0 (label charserial0)
///////// end of log /////////


///////// XML output of command: sudo virsh dumpxml debian9 /////////
<domain type=3D'kvm' id=3D'1'>
  <name>debian9</name>
  <uuid>360d8792-c34f-43d6-bc80-149de68ff11b</uuid>
  <memory unit=3D'KiB'>1048576</memory>
  <currentMemory unit=3D'KiB'>1048576</currentMemory>
  <vcpu placement=3D'static'>1</vcpu>
  <resource>
    <partition>/machine</partition>
  </resource>
  <os>
    <type arch=3D'x86_64' machine=3D'pc-i440fx-2=2E8'>hvm</type>
    <bootmenu enable=3D'yes'/>
  </os>
  <features>
    <acpi/>
    <apic/>
    <vmport state=3D'off'/>
  </features>
  <cpu mode=3D'custom' match=3D'exact' check=3D'full'>
    <model fallback=3D'forbid'>Nehalem</model>
    <feature policy=3D'require' name=3D'vme'/>
    <feature policy=3D'require' name=3D'x2apic'/>
    <feature policy=3D'require' name=3D'hypervisor'/>
  </cpu>
  <clock offset=3D'utc'>
    <timer name=3D'rtc' tickpolicy=3D'catchup'/>
    <timer name=3D'pit' tickpolicy=3D'delay'/>
    <timer name=3D'hpet' present=3D'no'/>
  </clock>
  <on_poweroff>destroy</on_poweroff>
  <on_reboot>restart</on_reboot>
  <on_crash>restart</on_crash>
  <pm>
    <suspend-to-mem enabled=3D'no'/>
    <suspend-to-disk enabled=3D'no'/>
  </pm>
  <devices>
    <emulator>/usr/bin/kvm</emulator>
    <disk type=3D'file' device=3D'cdrom'>
      <driver name=3D'qemu' type=3D'raw'/>
      <source file=3D'/var/lib/libvirt/images/debian-9=2E5=2E0-amd64-
netinst=2Eiso'/>
      <backingStore/>
      <target dev=3D'hda' bus=3D'ide'/>
      <readonly/>
      <boot order=3D'2'/>
      <alias name=3D'ide0-0-0'/>
      <address type=3D'drive' controller=3D'0' bus=3D'0' target=3D'0'
unit=3D'0'/>
    </disk>
    <disk type=3D'file' device=3D'disk'>
      <driver name=3D'qemu' type=3D'qcow2'/>
      <source file=3D'/home/michael/VMs/test-btrfs1=2Eqcow2'/>
      <backingStore/>
      <target dev=3D'sda' bus=3D'sata'/>
      <boot order=3D'1'/>
      <alias name=3D'sata0-0-0'/>
      <address type=3D'drive' controller=3D'0' bus=3D'0' target=3D'0'
unit=3D'0'/>
    </disk>
    <disk type=3D'file' device=3D'disk'>
      <driver name=3D'qemu' type=3D'qcow2'/>
      <source file=3D'/home/michael/VMs/test-btrfs2=2Eqcow2'/>
      <backingStore/>
      <target dev=3D'sdb' bus=3D'sata'/>
      <alias name=3D'sata0-0-1'/>
      <address type=3D'drive' controller=3D'0' bus=3D'0' target=3D'0'
unit=3D'1'/>
    </disk>
    <controller type=3D'usb' index=3D'0' model=3D'ich9-ehci1'>
      <alias name=3D'usb'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
function=3D'0x7'/>
    </controller>
    <controller type=3D'usb' index=3D'0' model=3D'ich9-uhci1'>
      <alias name=3D'usb'/>
      <master startport=3D'0'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
function=3D'0x0' multifunction=3D'on'/>
    </controller>
    <controller type=3D'usb' index=3D'0' model=3D'ich9-uhci2'>
      <alias name=3D'usb'/>
      <master startport=3D'2'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
function=3D'0x1'/>
    </controller>
    <controller type=3D'usb' index=3D'0' model=3D'ich9-uhci3'>
      <alias name=3D'usb'/>
      <master startport=3D'4'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
function=3D'0x2'/>
    </controller>
    <controller type=3D'pci' index=3D'0' model=3D'pci-root'>
      <alias name=3D'pci=2E0'/>
    </controller>
    <controller type=3D'ide' index=3D'0'>
      <alias name=3D'ide'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x01'
function=3D'0x1'/>
    </controller>
    <controller type=3D'virtio-serial' index=3D'0'>
      <alias name=3D'virtio-serial0'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x05'
function=3D'0x0'/>
    </controller>
    <controller type=3D'sata' index=3D'0'>
      <alias name=3D'sata0'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x07'
function=3D'0x0'/>
    </controller>
    <controller type=3D'scsi' index=3D'0' model=3D'lsilogic'>
      <alias name=3D'scsi0'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x06'
function=3D'0x0'/>
    </controller>
    <interface type=3D'network'>
      <mac address=3D'52:54:00:68:f1:50'/>
      <source network=3D'default' bridge=3D'virbr0'/>
      <target dev=3D'vnet0'/>
      <model type=3D'virtio'/>
      <alias name=3D'net0'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x03'
function=3D'0x0'/>
    </interface>
    <serial type=3D'pty'>
      <source path=3D'/dev/pts/0'/>
      <target type=3D'isa-serial' port=3D'0'>
        <model name=3D'isa-serial'/>
      </target>
      <alias name=3D'serial0'/>
    </serial>
    <console type=3D'pty' tty=3D'/dev/pts/0'>
      <source path=3D'/dev/pts/0'/>
      <target type=3D'serial' port=3D'0'/>
      <alias name=3D'serial0'/>
    </console>
    <channel type=3D'unix'>
      <source mode=3D'bind'
path=3D'/var/lib/libvirt/qemu/channel/target/domain-1-
debian9/org=2Eqemu=2Eguest_agent=2E0'/>
      <target type=3D'virtio' name=3D'org=2Eqemu=2Eguest_agent=2E0'
state=3D'disconnected'/>
      <alias name=3D'channel0'/>
      <address type=3D'virtio-serial' controller=3D'0' bus=3D'0' port=3D'1=
'/>
    </channel>
    <channel type=3D'spicevmc'>
      <target type=3D'virtio' name=3D'com=2Eredhat=2Espice=2E0'
state=3D'disconnected'/>
      <alias name=3D'channel1'/>
      <address type=3D'virtio-serial' controller=3D'0' bus=3D'0' port=3D'2=
'/>
    </channel>
    <input type=3D'tablet' bus=3D'usb'>
      <alias name=3D'input0'/>
      <address type=3D'usb' bus=3D'0' port=3D'1'/>
    </input>
    <input type=3D'mouse' bus=3D'ps2'>
      <alias name=3D'input1'/>
    </input>
    <input type=3D'keyboard' bus=3D'ps2'>
      <alias name=3D'input2'/>
    </input>
    <graphics type=3D'spice' port=3D'5900' autoport=3D'yes'
listen=3D'127=2E0=2E0=2E1'>
      <listen type=3D'address' address=3D'127=2E0=2E0=2E1'/>
      <image compression=3D'off'/>
    </graphics>
    <video>
      <model type=3D'qxl' ram=3D'65536' vram=3D'65536' vgamem=3D'16384'
heads=3D'1' primary=3D'yes'/>
      <alias name=3D'video0'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x02'
function=3D'0x0'/>
    </video>
    <redirdev bus=3D'usb' type=3D'spicevmc'>
      <alias name=3D'redir0'/>
      <address type=3D'usb' bus=3D'0' port=3D'2'/>
    </redirdev>
    <redirdev bus=3D'usb' type=3D'spicevmc'>
      <alias name=3D'redir1'/>
      <address type=3D'usb' bus=3D'0' port=3D'3'/>
    </redirdev>
    <memballoon model=3D'virtio'>
      <stats period=3D'5'/>
      <alias name=3D'balloon0'/>
      <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x08'
function=3D'0x0'/>
    </memballoon>
  </devices>
  <seclabel type=3D'dynamic' model=3D'dac' relabel=3D'yes'>
    <label>+64055:+64055</label>
    <imagelabel>+64055:+64055</imagelabel>
  </seclabel>
</domain>
///////// XML end of output /////////

Hope this helps=2E
If you need more informations, I'll be glad to dig=2E

> > PS: there is a typo in my introduction of my patch: it is at the
> > line
> > 237 and not 234 as mentioned=2E Do you think I should answer to my
> > first
> > email to say it (so people not reading this sub-thread will know)?
>=20
> You can fix that in the commit message=2E
>=20
> Please ask if you need further help=2E

Thank you very much for your help and kind support=2E

> Kind regards,
>=20
> Paul
>=20
>=20
> > > [1]:=20
> > > https://git=2Esavannah=2Egnu=2Eorg/cgit/grub=2Egit/commit/?id=3Dd3a3=
543a5666c1dd180ae6027948ca753dcffc18
> > >=20

------17GHQLKPJ8RUZ2WV8A7B1E3KY75QCP
Content-Type: text/html;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Paul and everyone,<br><br>My turn to be sorry for the late reply=2E<br>I=
 was on my first sailing cruise last week, no computer on board=2E Scary<br=
>(45 knots), beautiful and a real team effort=2E Like grub dev' ahah=2E<br>=
<br>My answer inline below=2E=2E=2E<br><br>Best regards,<br><br>Michael<br>=
<br>Le mardi 03 septembre 2019 =C3=A0 13:48 +0200, Paul Menzel a =C3=A9crit=
 :<br>&gt; Dear Michael,<br>&gt; <br>&gt; <br>&gt; I am sorry for the late =
reply=2E<br>&gt; <br>&gt; <br>&gt; On 2019-08-29 00:24, Michael Bideau wrot=
e:<br>&gt; <br>&gt; &gt; Le mardi 27 ao=C3=BBt 2019 =C3=A0 11:57 +0200, Pau=
l Menzel a =C3=A9crit :<br>&gt; &gt; &gt; On 8/24/19 9:09 PM, Michael Bidea=
u wrote:<br>&gt; &gt; &gt; <br>&gt; &gt; &gt; &gt; This patch fixes an issu=
e that prevented the 'at_keyboard'<br>&gt; &gt; &gt; &gt; module<br>&gt; &g=
t; &gt; &gt; to work (for me)=2E<br>&gt; &gt; &gt; &gt; <br>&gt; &gt; &gt; =
&gt; The cause is a bad/wrong return value in the function<br>&gt; &gt; &gt=
; &gt; 'grub_at_keyboard_getkey()' in file <br>&gt; &gt; &gt; &gt; 'grub-co=
re/term/at_keyboard=2Ec' at line 234=2E<br>&gt; &gt; &gt; &gt; <br>&gt; &gt=
; &gt; &gt; ///////// patch /////////<br>&gt; &gt; &gt; &gt; diff --git a/g=
rub-core/term/at_keyboard=2Ec b/grub-<br>&gt; &gt; &gt; &gt; core/term/at_k=
eyboard=2Ec<br>&gt; &gt; &gt; &gt; index f0a986eb1=2E=2E597111077 100644<br=
>&gt; &gt; &gt; &gt; --- a/grub-core/term/at_keyboard=2Ec<br>&gt; &gt; &gt;=
 &gt; +++ b/grub-core/term/at_keyboard=2Ec<br>&gt; &gt; &gt; &gt; @@ -234,7=
 +234,7 @@ grub_at_keyboard_getkey (struct<br>&gt; &gt; &gt; &gt; grub_term=
_input<br>&gt; &gt; &gt; &gt; *term __attribute__ ((unused)))<br>&gt; &gt; =
&gt; &gt;      return GRUB_TERM_NO_KEY;<br>&gt; &gt; &gt; &gt;  <br>&gt; &g=
t; &gt; &gt;    if (! KEYBOARD_ISREADY (grub_inb (KEYBOARD_REG_STATUS)))<br=
>&gt; &gt; &gt; &gt; -    return -1;<br>&gt; &gt; &gt; &gt; +    return GRU=
B_TERM_NO_KEY;<br>&gt; &gt; &gt; &gt;    at_key =3D grub_inb (KEYBOARD_REG_=
DATA);<br>&gt; &gt; &gt; &gt;    old_led =3D ps2_state=2Eled_status;<br>&gt=
; &gt; &gt; &gt; ///////// end of patch /////////<br>&gt; &gt; &gt; &gt; <b=
r>&gt; &gt; &gt; &gt; <br>&gt; &gt; &gt; &gt; My symptoms were to have an u=
nresponsive keyboard: keys needed<br>&gt; &gt; &gt; &gt; to be pressed 10x =
and more to effectively be printed, sometimes<br>&gt; &gt; &gt; &gt; genera=
ting multiple key presses (after 1 or 2 sec of no<br>&gt; &gt; &gt; &gt; pr=
inting)=2E Very problematic for typing passphrase in early<br>&gt; &gt; &gt=
; &gt; stage<br>&gt; &gt; &gt; &gt; (with GRUB_ENABLE_CRYPTODISK)=2E When s=
witching to 'console'<br>&gt; &gt; &gt; &gt; terminal input, keyboard works=
 perfectly=2E It also worked great<br>&gt; &gt; &gt; &gt; with grub 2=2E02 =
packaged by Debian (2=2E02+dfsg1- 20)=2E It was not<br>&gt; &gt; &gt; &gt; =
an<br>&gt; &gt; &gt; &gt; output issue, but an input one=2E<br>&gt; &gt; &g=
t; <br>&gt; &gt; &gt; [=E2=80=A6]<br>&gt; &gt; &gt; I think I had a similar=
 issue and tried to fix it in commit<br>&gt; &gt; &gt; d3a3543a<br>&gt; &gt=
; &gt; (normal/menu: Do not treat error values as key presses) [1],<br>&gt;=
 &gt; &gt; present<br>&gt; &gt; &gt; in GRUB 2=2E04=2E Do you have that com=
mit in your tree?<br>&gt; &gt; <br>&gt; &gt; Yes I have this/your commit in=
 my tree=2E<br>&gt; &gt; <br>&gt; &gt; ///////// your patch d3a3543a //////=
///<br>&gt; &gt; diff --git a/grub-core/normal/menu=2Ec b/grub-core/normal/=
menu=2Ec<br>&gt; &gt; index e7a83c2d6=2E=2Ed5e0c79a7 100644<br>&gt; &gt; --=
- a/grub-core/normal/menu=2Ec<br>&gt; &gt; +++ b/grub-core/normal/menu=2Ec<=
br>&gt; &gt; @@ -698,7 +698,8 @@ run_menu (grub_menu_t menu, int nested, in=
t<br>&gt; &gt; *auto_boot)<br>&gt; &gt;  <br>&gt; &gt;        c =3D grub_ge=
tkey_noblock ();<br>&gt; &gt;  <br>&gt; &gt; -      if (c !=3D GRUB_TERM_NO=
_KEY)<br>&gt; &gt; +      /* Negative values are returned on error=2E */<br=
>&gt; &gt; +      if ((c !=3D GRUB_TERM_NO_KEY) &amp;&amp; (c &gt; 0))<br>&=
gt; &gt;         {<br>&gt; &gt;           if (timeout &gt;=3D 0)<br>&gt; &g=
t;             {<br>&gt; &gt; ///////// end of your patch d3a3543a ////////=
/<br>&gt; &gt; <br>&gt; &gt; For what I understand, your patch seems to "on=
ly" address<br>&gt; &gt; normal/menu<br>&gt; &gt; timeout issue (but I migh=
t be wrong, I'm still very new to grub2<br>&gt; &gt; code),<br>&gt; &gt; bu=
t mine fixes the keyboard (if input is 'at_keyboard') wherever it<br>&gt; &=
gt; is<br>&gt; &gt; used in the normal/menu or in the grub terminal/shell o=
r even with<br>&gt; &gt; the<br>&gt; &gt; cryptomount utility (typing passp=
hrase was my issue at the<br>&gt; &gt; beginning)=2E<br>&gt; &gt; <br>&gt; =
&gt; To be clear, with the last checkout (commit 4e75b2ae3), that<br>&gt; &=
gt; includes<br>&gt; &gt; your commit d3a3543a, I have my keyboard not work=
ing reliably (as<br>&gt; &gt; described previously), and with my patch it w=
orks perfectly<br>&gt; &gt; (meaning<br>&gt; &gt; in the grub terminal/shel=
l I can type commands seamlessly and even<br>&gt; &gt; use different keyboa=
rd layouts)=2E<br>&gt; <br>&gt; You are correct=2E Thank you for the analys=
is=2E Could you please create<br>&gt; a<br>&gt; =E2=80=9Cproper=E2=80=9D co=
mmit with a commit message (most can be taken from your<br>&gt; mail), and =
send that to this list?<br><br>The "proper" commit :<br><br>///////// show =
261dd4318 /////////<br>at_keyboard: fix unreliable key presses<br><br>This =
patch fixes an issue that prevented the 'at_keyboard' module to work (for m=
e)=2E<br><br>The cause is a bad/wrong return value in the function 'grub_at=
_keyboard_getkey()' in file 'grub-core/term/at_keyboard=2Ec' at line 237=2E=
<br><br>My symptoms were to have an unresponsive keyboard: keys needed to b=
e pressed 10x and more to<br>effectively be printed, sometimes generating m=
ultiple key presses (after 1 or 2 sec of no printing)=2E<br>Very problemati=
c for typing passphrase in early stage (with GRUB_ENABLE_CRYPTODISK)=2E<br>=
When switching to 'console' terminal input, keyboard works perfectly=2E<br>=
It also worked great with grub 2=2E02 packaged by Debian (2=2E02+dfsg1-20)=
=2E<br>It was not an output issue, but an input one=2E<br><br>I've managed =
to analyse the issue and found where it came from: the following commit:<br=
>---------- commit ----------<br>Commit: 216950a4eea1a1ead1c28eaca94e34ea2e=
f2ad19<br>Author: Vladimir Serbinenko &lt;phcoder@gmail=2Ecom&gt;<br>Date: =
Mon May 8 21:41:22 2017 +0200<br><br>at_keyboard: Split protocol from contr=
oller code=2E<br><br>On vexpress controller is different but protocol is th=
e same, so reuse the code=2E<br>---------- end of commit ----------<br><br>=
3 lines where moved from the function 'fetch_key()' in file 'grub-core/term=
/at_keyboard=2Ec', to the begining of function 'grub_at_keyboard_getkey()' =
(same file)=2E<br>But returning '-1' made sense when in function 'fetch_key=
()' but not anymore in function 'grub_at_keyboard_getkey()', which should r=
eturn 'GRUB_TERM_NO_KEY'=2E<br><br>I think it was just an incomplete cut-pa=
ste, missing a small manual correction=2E<br>Better fix it=2E<br>///////// =
end of commit /////////<br><br>Please, feel free to edit/cut the commit mes=
sage as you wish=2E<br><br>&gt; By the way, do you only have this problem o=
n one machine or all? Can<br>&gt; it<br>&gt; be reproduced in QEMU?<br><br>=
Actually I only have that issue with my libvirt-qemu-kvm virtual<br>machine=
s (where I do grub tweaking and theming)=2E<br>I've never used qemu directl=
y, only through libvirt and with a GUI<br>(virt-manager)=2E<br><br>But I ca=
n provide you the log of libvirt containing the qemu command,<br>and the du=
mp of my VM configuration (and some host informations)=2E See<br>below=2E<b=
r><br>///////// log of libvirt: /var/log/libvirt/qemu/debian9=2Elog ///////=
//<br>019-09-10 21:27:15=2E157+0000: starting up libvirt version: 4=2E10=2E=
0, package: 2 (Guido G=C3=BCnther &lt;agx@sigxcpu=2Eorg&gt; Tue, 18 Dec 201=
8 12:55:10 +0100), qemu version: 2=2E12=2E0Debian 1:2=2E12+dfsg-3+b1, kerne=
l: 4=2E9=2E0-8-amd64, hostname: debian-host<br>LC_ALL=3DC PATH=3D/usr/local=
/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin QEMU_AUDIO_DRV=3Dspice /=
usr/bin/kvm -name guest=3Ddebian9,debug-threads=3Don -S -object secret,id=
=3DmasterKey0,format=3Draw,file=3D/var/lib/libvirt/qemu/domain-1-debian9/ma=
ster-key=2Eaes -machine pc-i440fx-2=2E8,accel=3Dkvm,usb=3Doff,vmport=3Doff,=
dump-guest-core=3Doff -cpu Nehalem -m 1024 -realtime mlock=3Doff -smp 1,soc=
kets=3D1,cores=3D1,threads=3D1 -uuid 360d8792-c34f-43d6-bc80-149de68ff11b -=
no-user-config -nodefaults -chardev socket,id=3Dcharmonitor,fd=3D26,server,=
nowait -mon chardev=3Dcharmonitor,id=3Dmonitor,mode=3Dcontrol -rtc base=3Du=
tc,driftfix=3Dslew -global kvm-pit=2Elost_tick_policy=3Ddelay -no-hpet -no-=
shutdown -global PIIX4_PM=2Edisable_s3=3D1 -global PIIX4_PM=2Edisable_s4=3D=
1 -boot menu=3Don,strict=3Don -device ich9-usb-ehci1,id=3Dusb,bus=3Dpci=2E0=
,addr=3D0x4=2E0x7 -device ich9-usb-uhci1,masterbus=3Dusb=2E0,firstport=3D0,=
bus=3Dpci=2E0,multifunction=3Don,addr=3D0x4 -device ich9-usb-uhci2,masterbu=
s=3Dusb=2E0,firstport=3D2,bus=3Dpci=2E0,addr=3D0x4=2E0x1 -device ich9-usb-u=
hci3,masterbus=3Dusb=2E0,firstport=3D4,bus=3Dpci=2E0,addr=3D0x4=2E0x2 -devi=
ce lsi,id=3Dscsi0,bus=3Dpci=2E0,addr=3D0x6 -device ahci,id=3Dsata0,bus=3Dpc=
i=2E0,addr=3D0x7 -device virtio-serial-pci,id=3Dvirtio-serial0,bus=3Dpci=2E=
0,addr=3D0x5 -drive file=3D/var/lib/libvirt/images/debian-9=2E5=2E0-amd64-n=
etinst=2Eiso,format=3Draw,if=3Dnone,id=3Ddrive-ide0-0-0,readonly=3Don -devi=
ce ide-cd,bus=3Dide=2E0,unit=3D0,drive=3Ddrive-ide0-0-0,id=3Dide0-0-0,booti=
ndex=3D2 -drive file=3D/home/michael/VMs/test-btrfs1=2Eqcow2,format=3Dqcow2=
,if=3Dnone,id=3Ddrive-sata0-0-0 -device ide-hd,bus=3Dsata0=2E0,drive=3Ddriv=
e-sata0-0-0,id=3Dsata0-0-0,bootindex=3D1 -drive file=3D/home/michael/VMs/te=
st-btrfs2=2Eqcow2,format=3Dqcow2,if=3Dnone,id=3Ddrive-sata0-0-1 -device ide=
-hd,bus=3Dsata0=2E1,drive=3Ddrive-sata0-0-1,id=3Dsata0-0-1 -netdev tap,fd=
=3D28,id=3Dhostnet0,vhost=3Don,vhostfd=3D29 -device virtio-net-pci,netdev=
=3Dhostnet0,id=3Dnet0,mac=3D52:54:00:68:f1:50,bus=3Dpci=2E0,addr=3D0x3 -cha=
rdev pty,id=3Dcharserial0 -device isa-serial,chardev=3Dcharserial0,id=3Dser=
ial0 -chardev socket,id=3Dcharchannel0,fd=3D30,server,nowait -device virtse=
rialport,bus=3Dvirtio-serial0=2E0,nr=3D1,chardev=3Dcharchannel0,id=3Dchanne=
l0,name=3Dorg=2Eqemu=2Eguest_agent=2E0 -chardev spicevmc,id=3Dcharchannel1,=
name=3Dvdagent -device virtserialport,bus=3Dvirtio-serial0=2E0,nr=3D2,chard=
ev=3Dcharchannel1,id=3Dchannel1,name=3Dcom=2Eredhat=2Espice=2E0 -device usb=
-tablet,id=3Dinput0,bus=3Dusb=2E0,port=3D1 -spice port=3D5900,addr=3D127=2E=
0=2E0=2E1,disable-ticketing,image-compression=3Doff,seamless-migration=3Don=
 -device qxl-vga,id=3Dvideo0,ram_size=3D67108864,vram_size=3D67108864,vram6=
4_size_mb=3D0,vgamem_mb=3D16,max_outputs=3D1,bus=3Dpci=2E0,addr=3D0x2 -char=
dev spicevmc,id=3Dcharredir0,name=3Dusbredir -device usb-redir,chardev=3Dch=
arredir0,id=3Dredir0,bus=3Dusb=2E0,port=3D2 -chardev spicevmc,id=3Dcharredi=
r1,name=3Dusbredir -device usb-redir,chardev=3Dcharredir1,id=3Dredir1,bus=
=3Dusb=2E0,port=3D3 -device virtio-balloon-pci,id=3Dballoon0,bus=3Dpci=2E0,=
addr=3D0x8 -sandbox on,obsolete=3Ddeny,elevateprivileges=3Ddeny,spawn=3Dden=
y,resourcecontrol=3Ddeny -msg timestamp=3Don<br><br>2019-09-10T21:27:15=2E7=
60474Z qemu-system-x86_64: -chardev pty,id=3Dcharserial0: char device redir=
ected to /dev/pts/0 (label charserial0)<br>///////// end of log /////////<b=
r><br><br>///////// XML output of command: sudo virsh dumpxml debian9 /////=
////<br>&lt;domain type=3D'kvm' id=3D'1'&gt;<br>  &lt;name&gt;debian9&lt;/n=
ame&gt;<br>  &lt;uuid&gt;360d8792-c34f-43d6-bc80-149de68ff11b&lt;/uuid&gt;<=
br>  &lt;memory unit=3D'KiB'&gt;1048576&lt;/memory&gt;<br>  &lt;currentMemo=
ry unit=3D'KiB'&gt;1048576&lt;/currentMemory&gt;<br>  &lt;vcpu placement=3D=
'static'&gt;1&lt;/vcpu&gt;<br>  &lt;resource&gt;<br>    &lt;partition&gt;/m=
achine&lt;/partition&gt;<br>  &lt;/resource&gt;<br>  &lt;os&gt;<br>    &lt;=
type arch=3D'x86_64' machine=3D'pc-i440fx-2=2E8'&gt;hvm&lt;/type&gt;<br>   =
 &lt;bootmenu enable=3D'yes'/&gt;<br>  &lt;/os&gt;<br>  &lt;features&gt;<br=
>    &lt;acpi/&gt;<br>    &lt;apic/&gt;<br>    &lt;vmport state=3D'off'/&gt=
;<br>  &lt;/features&gt;<br>  &lt;cpu mode=3D'custom' match=3D'exact' check=
=3D'full'&gt;<br>    &lt;model fallback=3D'forbid'&gt;Nehalem&lt;/model&gt;=
<br>    &lt;feature policy=3D'require' name=3D'vme'/&gt;<br>    &lt;feature=
 policy=3D'require' name=3D'x2apic'/&gt;<br>    &lt;feature policy=3D'requi=
re' name=3D'hypervisor'/&gt;<br>  &lt;/cpu&gt;<br>  &lt;clock offset=3D'utc=
'&gt;<br>    &lt;timer name=3D'rtc' tickpolicy=3D'catchup'/&gt;<br>    &lt;=
timer name=3D'pit' tickpolicy=3D'delay'/&gt;<br>    &lt;timer name=3D'hpet'=
 present=3D'no'/&gt;<br>  &lt;/clock&gt;<br>  &lt;on_poweroff&gt;destroy&lt=
;/on_poweroff&gt;<br>  &lt;on_reboot&gt;restart&lt;/on_reboot&gt;<br>  &lt;=
on_crash&gt;restart&lt;/on_crash&gt;<br>  &lt;pm&gt;<br>    &lt;suspend-to-=
mem enabled=3D'no'/&gt;<br>    &lt;suspend-to-disk enabled=3D'no'/&gt;<br> =
 &lt;/pm&gt;<br>  &lt;devices&gt;<br>    &lt;emulator&gt;/usr/bin/kvm&lt;/e=
mulator&gt;<br>    &lt;disk type=3D'file' device=3D'cdrom'&gt;<br>      &lt=
;driver name=3D'qemu' type=3D'raw'/&gt;<br>      &lt;source file=3D'/var/li=
b/libvirt/images/debian-9=2E5=2E0-amd64-<br>netinst=2Eiso'/&gt;<br>      &l=
t;backingStore/&gt;<br>      &lt;target dev=3D'hda' bus=3D'ide'/&gt;<br>   =
   &lt;readonly/&gt;<br>      &lt;boot order=3D'2'/&gt;<br>      &lt;alias =
name=3D'ide0-0-0'/&gt;<br>      &lt;address type=3D'drive' controller=3D'0'=
 bus=3D'0' target=3D'0'<br>unit=3D'0'/&gt;<br>    &lt;/disk&gt;<br>    &lt;=
disk type=3D'file' device=3D'disk'&gt;<br>      &lt;driver name=3D'qemu' ty=
pe=3D'qcow2'/&gt;<br>      &lt;source file=3D'/home/michael/VMs/test-btrfs1=
=2Eqcow2'/&gt;<br>      &lt;backingStore/&gt;<br>      &lt;target dev=3D'sd=
a' bus=3D'sata'/&gt;<br>      &lt;boot order=3D'1'/&gt;<br>      &lt;alias =
name=3D'sata0-0-0'/&gt;<br>      &lt;address type=3D'drive' controller=3D'0=
' bus=3D'0' target=3D'0'<br>unit=3D'0'/&gt;<br>    &lt;/disk&gt;<br>    &lt=
;disk type=3D'file' device=3D'disk'&gt;<br>      &lt;driver name=3D'qemu' t=
ype=3D'qcow2'/&gt;<br>      &lt;source file=3D'/home/michael/VMs/test-btrfs=
2=2Eqcow2'/&gt;<br>      &lt;backingStore/&gt;<br>      &lt;target dev=3D's=
db' bus=3D'sata'/&gt;<br>      &lt;alias name=3D'sata0-0-1'/&gt;<br>      &=
lt;address type=3D'drive' controller=3D'0' bus=3D'0' target=3D'0'<br>unit=
=3D'1'/&gt;<br>    &lt;/disk&gt;<br>    &lt;controller type=3D'usb' index=
=3D'0' model=3D'ich9-ehci1'&gt;<br>      &lt;alias name=3D'usb'/&gt;<br>   =
   &lt;address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'<br=
>function=3D'0x7'/&gt;<br>    &lt;/controller&gt;<br>    &lt;controller typ=
e=3D'usb' index=3D'0' model=3D'ich9-uhci1'&gt;<br>      &lt;alias name=3D'u=
sb'/&gt;<br>      &lt;master startport=3D'0'/&gt;<br>      &lt;address type=
=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'<br>function=3D'0x0' m=
ultifunction=3D'on'/&gt;<br>    &lt;/controller&gt;<br>    &lt;controller t=
ype=3D'usb' index=3D'0' model=3D'ich9-uhci2'&gt;<br>      &lt;alias name=3D=
'usb'/&gt;<br>      &lt;master startport=3D'2'/&gt;<br>      &lt;address ty=
pe=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'<br>function=3D'0x1'=
/&gt;<br>    &lt;/controller&gt;<br>    &lt;controller type=3D'usb' index=
=3D'0' model=3D'ich9-uhci3'&gt;<br>      &lt;alias name=3D'usb'/&gt;<br>   =
   &lt;master startport=3D'4'/&gt;<br>      &lt;address type=3D'pci' domain=
=3D'0x0000' bus=3D'0x00' slot=3D'0x04'<br>function=3D'0x2'/&gt;<br>    &lt;=
/controller&gt;<br>    &lt;controller type=3D'pci' index=3D'0' model=3D'pci=
-root'&gt;<br>      &lt;alias name=3D'pci=2E0'/&gt;<br>    &lt;/controller&=
gt;<br>    &lt;controller type=3D'ide' index=3D'0'&gt;<br>      &lt;alias n=
ame=3D'ide'/&gt;<br>      &lt;address type=3D'pci' domain=3D'0x0000' bus=3D=
'0x00' slot=3D'0x01'<br>function=3D'0x1'/&gt;<br>    &lt;/controller&gt;<br=
>    &lt;controller type=3D'virtio-serial' index=3D'0'&gt;<br>      &lt;ali=
as name=3D'virtio-serial0'/&gt;<br>      &lt;address type=3D'pci' domain=3D=
'0x0000' bus=3D'0x00' slot=3D'0x05'<br>function=3D'0x0'/&gt;<br>    &lt;/co=
ntroller&gt;<br>    &lt;controller type=3D'sata' index=3D'0'&gt;<br>      &=
lt;alias name=3D'sata0'/&gt;<br>      &lt;address type=3D'pci' domain=3D'0x=
0000' bus=3D'0x00' slot=3D'0x07'<br>function=3D'0x0'/&gt;<br>    &lt;/contr=
oller&gt;<br>    &lt;controller type=3D'scsi' index=3D'0' model=3D'lsilogic=
'&gt;<br>      &lt;alias name=3D'scsi0'/&gt;<br>      &lt;address type=3D'p=
ci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x06'<br>function=3D'0x0'/&gt;<b=
r>    &lt;/controller&gt;<br>    &lt;interface type=3D'network'&gt;<br>    =
  &lt;mac address=3D'52:54:00:68:f1:50'/&gt;<br>      &lt;source network=3D=
'default' bridge=3D'virbr0'/&gt;<br>      &lt;target dev=3D'vnet0'/&gt;<br>=
      &lt;model type=3D'virtio'/&gt;<br>      &lt;alias name=3D'net0'/&gt;<=
br>      &lt;address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x=
03'<br>function=3D'0x0'/&gt;<br>    &lt;/interface&gt;<br>    &lt;serial ty=
pe=3D'pty'&gt;<br>      &lt;source path=3D'/dev/pts/0'/&gt;<br>      &lt;ta=
rget type=3D'isa-serial' port=3D'0'&gt;<br>        &lt;model name=3D'isa-se=
rial'/&gt;<br>      &lt;/target&gt;<br>      &lt;alias name=3D'serial0'/&gt=
;<br>    &lt;/serial&gt;<br>    &lt;console type=3D'pty' tty=3D'/dev/pts/0'=
&gt;<br>      &lt;source path=3D'/dev/pts/0'/&gt;<br>      &lt;target type=
=3D'serial' port=3D'0'/&gt;<br>      &lt;alias name=3D'serial0'/&gt;<br>   =
 &lt;/console&gt;<br>    &lt;channel type=3D'unix'&gt;<br>      &lt;source =
mode=3D'bind'<br>path=3D'/var/lib/libvirt/qemu/channel/target/domain-1-<br>=
debian9/org=2Eqemu=2Eguest_agent=2E0'/&gt;<br>      &lt;target type=3D'virt=
io' name=3D'org=2Eqemu=2Eguest_agent=2E0'<br>state=3D'disconnected'/&gt;<br=
>      &lt;alias name=3D'channel0'/&gt;<br>      &lt;address type=3D'virtio=
-serial' controller=3D'0' bus=3D'0' port=3D'1'/&gt;<br>    &lt;/channel&gt;=
<br>    &lt;channel type=3D'spicevmc'&gt;<br>      &lt;target type=3D'virti=
o' name=3D'com=2Eredhat=2Espice=2E0'<br>state=3D'disconnected'/&gt;<br>    =
  &lt;alias name=3D'channel1'/&gt;<br>      &lt;address type=3D'virtio-seri=
al' controller=3D'0' bus=3D'0' port=3D'2'/&gt;<br>    &lt;/channel&gt;<br> =
   &lt;input type=3D'tablet' bus=3D'usb'&gt;<br>      &lt;alias name=3D'inp=
ut0'/&gt;<br>      &lt;address type=3D'usb' bus=3D'0' port=3D'1'/&gt;<br>  =
  &lt;/input&gt;<br>    &lt;input type=3D'mouse' bus=3D'ps2'&gt;<br>      &=
lt;alias name=3D'input1'/&gt;<br>    &lt;/input&gt;<br>    &lt;input type=
=3D'keyboard' bus=3D'ps2'&gt;<br>      &lt;alias name=3D'input2'/&gt;<br>  =
  &lt;/input&gt;<br>    &lt;graphics type=3D'spice' port=3D'5900' autoport=
=3D'yes'<br>listen=3D'127=2E0=2E0=2E1'&gt;<br>      &lt;listen type=3D'addr=
ess' address=3D'127=2E0=2E0=2E1'/&gt;<br>      &lt;image compression=3D'off=
'/&gt;<br>    &lt;/graphics&gt;<br>    &lt;video&gt;<br>      &lt;model typ=
e=3D'qxl' ram=3D'65536' vram=3D'65536' vgamem=3D'16384'<br>heads=3D'1' prim=
ary=3D'yes'/&gt;<br>      &lt;alias name=3D'video0'/&gt;<br>      &lt;addre=
ss type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x02'<br>function=3D=
'0x0'/&gt;<br>    &lt;/video&gt;<br>    &lt;redirdev bus=3D'usb' type=3D'sp=
icevmc'&gt;<br>      &lt;alias name=3D'redir0'/&gt;<br>      &lt;address ty=
pe=3D'usb' bus=3D'0' port=3D'2'/&gt;<br>    &lt;/redirdev&gt;<br>    &lt;re=
dirdev bus=3D'usb' type=3D'spicevmc'&gt;<br>      &lt;alias name=3D'redir1'=
/&gt;<br>      &lt;address type=3D'usb' bus=3D'0' port=3D'3'/&gt;<br>    &l=
t;/redirdev&gt;<br>    &lt;memballoon model=3D'virtio'&gt;<br>      &lt;sta=
ts period=3D'5'/&gt;<br>      &lt;alias name=3D'balloon0'/&gt;<br>      &lt=
;address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x08'<br>funct=
ion=3D'0x0'/&gt;<br>    &lt;/memballoon&gt;<br>  &lt;/devices&gt;<br>  &lt;=
seclabel type=3D'dynamic' model=3D'dac' relabel=3D'yes'&gt;<br>    &lt;labe=
l&gt;+64055:+64055&lt;/label&gt;<br>    &lt;imagelabel&gt;+64055:+64055&lt;=
/imagelabel&gt;<br>  &lt;/seclabel&gt;<br>&lt;/domain&gt;<br>///////// XML =
end of output /////////<br><br>Hope this helps=2E<br>If you need more infor=
mations, I'll be glad to dig=2E<br><br>&gt; &gt; PS: there is a typo in my =
introduction of my patch: it is at the<br>&gt; &gt; line<br>&gt; &gt; 237 a=
nd not 234 as mentioned=2E Do you think I should answer to my<br>&gt; &gt; =
first<br>&gt; &gt; email to say it (so people not reading this sub-thread w=
ill know)?<br>&gt; <br>&gt; You can fix that in the commit message=2E<br>&g=
t; <br>&gt; Please ask if you need further help=2E<br><br>Thank you very mu=
ch for your help and kind support=2E<br><br>&gt; Kind regards,<br>&gt; <br>=
&gt; Paul<br>&gt; <br>&gt; <br>&gt; &gt; &gt; [1]: <br>&gt; &gt; &gt; <a hr=
ef=3D"https://git=2Esavannah=2Egnu=2Eorg/cgit/grub=2Egit/commit/?id=3Dd3a35=
43a5666c1dd180ae6027948ca753dcffc18">https://git=2Esavannah=2Egnu=2Eorg/cgi=
t/grub=2Egit/commit/?id=3Dd3a3543a5666c1dd180ae6027948ca753dcffc18</a><br>&=
gt; &gt; &gt; <br>
------17GHQLKPJ8RUZ2WV8A7B1E3KY75QCP--

