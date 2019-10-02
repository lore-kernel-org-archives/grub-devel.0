Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iFeQX-000518-Ky
	for mharc-grub-devel@gnu.org; Wed, 02 Oct 2019 09:12:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53550)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iFeQT-0004uo-J2
 for grub-devel@gnu.org; Wed, 02 Oct 2019 09:12:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iFeQQ-0007Aw-1n
 for grub-devel@gnu.org; Wed, 02 Oct 2019 09:12:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47260)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iFeQP-0007AL-B1
 for grub-devel@gnu.org; Wed, 02 Oct 2019 09:12:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58776 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1680768AbfJBNMK (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Oct 2019 15:12:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Oct 2019 15:12:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Bideau <michael@michaelbideau.net>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Patch that fixes an 'at_keyboard' module issue (unreliable key
 presses)
Message-ID: <20191002131208.ul3hxqzlv6foxgsu@tomti.i.net-space.pl>
References: <9AF3595C-1B98-4368-82AE-29EC48B4030B@gmail.com>
 <81599555-612e-fb2d-84d6-708f5c38c6fa@molgen.mpg.de>
 <918AA3F4-727E-4715-A06A-74C864249F82@gmail.com>
 <b4c4749b-7d07-bf5a-54ce-7a21cfc39b4c@molgen.mpg.de>
 <BB12E251-5ED2-41B1-95F1-35DEA3B379A7@michaelbideau.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <BB12E251-5ED2-41B1-95F1-35DEA3B379A7@michaelbideau.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 02 Oct 2019 13:12:20 -0000

Folks,

I am happy to take this patch but I need it in proper form. Michael,
"git format-patch" and "git send-email" are your friends.

Daniel

On Wed, Sep 11, 2019 at 12:29:42AM +0200, Michael Bideau wrote:
> Hi Paul and everyone,
>
> My turn to be sorry for the late reply.
> I was on my first sailing cruise last week, no computer on board. Scary
> (45 knots), beautiful and a real team effort. Like grub dev' ahah.
>
> My answer inline below...
>
> Best regards,
>
> Michael
>
> Le mardi 03 septembre 2019 =C3=A0 13:48 +0200, Paul Menzel a =C3=A9crit :
> > Dear Michael,
> >
> >
> > I am sorry for the late reply.
> >
> >
> > On 2019-08-29 00:24, Michael Bideau wrote:
> >
> > > Le mardi 27 ao=C3=BBt 2019 =C3=A0 11:57 +0200, Paul Menzel a =C3=A9cr=
it :
> > > > On 8/24/19 9:09 PM, Michael Bideau wrote:
> > > >
> > > > > This patch fixes an issue that prevented the 'at_keyboard'
> > > > > module
> > > > > to work (for me).
> > > > >
> > > > > The cause is a bad/wrong return value in the function
> > > > > 'grub_at_keyboard_getkey()' in file
> > > > > 'grub-core/term/at_keyboard.c' at line 234.
> > > > >
> > > > > ///////// patch /////////
> > > > > diff --git a/grub-core/term/at_keyboard.c b/grub-
> > > > > core/term/at_keyboard.c
> > > > > index f0a986eb1..597111077 100644
> > > > > --- a/grub-core/term/at_keyboard.c
> > > > > +++ b/grub-core/term/at_keyboard.c
> > > > > @@ -234,7 +234,7 @@ grub_at_keyboard_getkey (struct
> > > > > grub_term_input
> > > > > *term __attribute__ ((unused)))
> > > > >      return GRUB_TERM_NO_KEY;
> > > > >
> > > > >    if (! KEYBOARD_ISREADY (grub_inb (KEYBOARD_REG_STATUS)))
> > > > > -    return -1;
> > > > > +    return GRUB_TERM_NO_KEY;
> > > > >    at_key =3D grub_inb (KEYBOARD_REG_DATA);
> > > > >    old_led =3D ps2_state.led_status;
> > > > > ///////// end of patch /////////
> > > > >
> > > > >
> > > > > My symptoms were to have an unresponsive keyboard: keys needed
> > > > > to be pressed 10x and more to effectively be printed, sometimes
> > > > > generating multiple key presses (after 1 or 2 sec of no
> > > > > printing). Very problematic for typing passphrase in early
> > > > > stage
> > > > > (with GRUB_ENABLE_CRYPTODISK). When switching to 'console'
> > > > > terminal input, keyboard works perfectly. It also worked great
> > > > > with grub 2.02 packaged by Debian (2.02+dfsg1- 20). It was not
> > > > > an
> > > > > output issue, but an input one.
> > > >
> > > > [=E2=80=A6]
> > > > I think I had a similar issue and tried to fix it in commit
> > > > d3a3543a
> > > > (normal/menu: Do not treat error values as key presses) [1],
> > > > present
> > > > in GRUB 2.04. Do you have that commit in your tree?
> > >
> > > Yes I have this/your commit in my tree.
> > >
> > > ///////// your patch d3a3543a /////////
> > > diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
> > > index e7a83c2d6..d5e0c79a7 100644
> > > --- a/grub-core/normal/menu.c
> > > +++ b/grub-core/normal/menu.c
> > > @@ -698,7 +698,8 @@ run_menu (grub_menu_t menu, int nested, int
> > > *auto_boot)
> > >
> > >        c =3D grub_getkey_noblock ();
> > >
> > > -      if (c !=3D GRUB_TERM_NO_KEY)
> > > +      /* Negative values are returned on error. */
> > > +      if ((c !=3D GRUB_TERM_NO_KEY) && (c > 0))
> > >         {
> > >           if (timeout >=3D 0)
> > >             {
> > > ///////// end of your patch d3a3543a /////////
> > >
> > > For what I understand, your patch seems to "only" address
> > > normal/menu
> > > timeout issue (but I might be wrong, I'm still very new to grub2
> > > code),
> > > but mine fixes the keyboard (if input is 'at_keyboard') wherever it
> > > is
> > > used in the normal/menu or in the grub terminal/shell or even with
> > > the
> > > cryptomount utility (typing passphrase was my issue at the
> > > beginning).
> > >
> > > To be clear, with the last checkout (commit 4e75b2ae3), that
> > > includes
> > > your commit d3a3543a, I have my keyboard not working reliably (as
> > > described previously), and with my patch it works perfectly
> > > (meaning
> > > in the grub terminal/shell I can type commands seamlessly and even
> > > use different keyboard layouts).
> >
> > You are correct. Thank you for the analysis. Could you please create
> > a
> > =E2=80=9Cproper=E2=80=9D commit with a commit message (most can be take=
n from your
> > mail), and send that to this list?
>
> The "proper" commit :
>
> ///////// show 261dd4318 /////////
> at_keyboard: fix unreliable key presses
>
> This patch fixes an issue that prevented the 'at_keyboard' module to work=
 (for me).
>
> The cause is a bad/wrong return value in the function 'grub_at_keyboard_g=
etkey()' in file 'grub-core/term/at_keyboard.c' at line 237.
>
> My symptoms were to have an unresponsive keyboard: keys needed to be pres=
sed 10x and more to
> effectively be printed, sometimes generating multiple key presses (after =
1 or 2 sec of no printing).
> Very problematic for typing passphrase in early stage (with GRUB_ENABLE_C=
RYPTODISK).
> When switching to 'console' terminal input, keyboard works perfectly.
> It also worked great with grub 2.02 packaged by Debian (2.02+dfsg1-20).
> It was not an output issue, but an input one.
>
> I've managed to analyse the issue and found where it came from: the follo=
wing commit:
> ---------- commit ----------
> Commit: 216950a4eea1a1ead1c28eaca94e34ea2ef2ad19
> Author: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Mon May 8 21:41:22 2017 +0200
>
> at_keyboard: Split protocol from controller code.
>
> On vexpress controller is different but protocol is the same, so reuse th=
e code.
> ---------- end of commit ----------
>
> 3 lines where moved from the function 'fetch_key()' in file 'grub-core/te=
rm/at_keyboard.c', to the begining of function 'grub_at_keyboard_getkey()' =
(same file).
> But returning '-1' made sense when in function 'fetch_key()' but not anym=
ore in function 'grub_at_keyboard_getkey()', which should return 'GRUB_TERM=
_NO_KEY'.
>
> I think it was just an incomplete cut-paste, missing a small manual corre=
ction.
> Better fix it.
> ///////// end of commit /////////
>
> Please, feel free to edit/cut the commit message as you wish.
>
> > By the way, do you only have this problem on one machine or all? Can
> > it
> > be reproduced in QEMU?
>
> Actually I only have that issue with my libvirt-qemu-kvm virtual
> machines (where I do grub tweaking and theming).
> I've never used qemu directly, only through libvirt and with a GUI
> (virt-manager).
>
> But I can provide you the log of libvirt containing the qemu command,
> and the dump of my VM configuration (and some host informations). See
> below.
>
> ///////// log of libvirt: /var/log/libvirt/qemu/debian9.log /////////
> 019-09-10 21:27:15.157+0000: starting up libvirt version: 4.10.0, package=
: 2 (Guido G=C3=BCnther <agx@sigxcpu.org> Tue, 18 Dec 2018 12:55:10 +0100),=
 qemu version: 2.12.0Debian 1:2.12+dfsg-3+b1, kernel: 4.9.0-8-amd64, hostna=
me: debian-host
> LC_ALL=3DC PATH=3D/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin=
:/bin QEMU_AUDIO_DRV=3Dspice /usr/bin/kvm -name guest=3Ddebian9,debug-threa=
ds=3Don -S -object secret,id=3DmasterKey0,format=3Draw,file=3D/var/lib/libv=
irt/qemu/domain-1-debian9/master-key.aes -machine pc-i440fx-2.8,accel=3Dkvm=
,usb=3Doff,vmport=3Doff,dump-guest-core=3Doff -cpu Nehalem -m 1024 -realtim=
e mlock=3Doff -smp 1,sockets=3D1,cores=3D1,threads=3D1 -uuid 360d8792-c34f-=
43d6-bc80-149de68ff11b -no-user-config -nodefaults -chardev socket,id=3Dcha=
rmonitor,fd=3D26,server,nowait -mon chardev=3Dcharmonitor,id=3Dmonitor,mode=
=3Dcontrol -rtc base=3Dutc,driftfix=3Dslew -global kvm-pit.lost_tick_policy=
=3Ddelay -no-hpet -no-shutdown -global PIIX4_PM.disable_s3=3D1 -global PIIX=
4_PM.disable_s4=3D1 -boot menu=3Don,strict=3Don -device ich9-usb-ehci1,id=
=3Dusb,bus=3Dpci.0,addr=3D0x4.0x7 -device ich9-usb-uhci1,masterbus=3Dusb.0,=
firstport=3D0,bus=3Dpci.0,multifunction=3Don,addr=3D0x4 -device ich9-usb-uh=
ci2,masterbus=3Dusb.0,firstport=3D2,bus=3Dpci.0,addr=3D0x4.0x1 -device ich9=
-usb-uhci3,masterbus=3Dusb.0,firstport=3D4,bus=3Dpci.0,addr=3D0x4.0x2 -devi=
ce lsi,id=3Dscsi0,bus=3Dpci.0,addr=3D0x6 -device ahci,id=3Dsata0,bus=3Dpci.=
0,addr=3D0x7 -device virtio-serial-pci,id=3Dvirtio-serial0,bus=3Dpci.0,addr=
=3D0x5 -drive file=3D/var/lib/libvirt/images/debian-9.5.0-amd64-netinst.iso=
,format=3Draw,if=3Dnone,id=3Ddrive-ide0-0-0,readonly=3Don -device ide-cd,bu=
s=3Dide.0,unit=3D0,drive=3Ddrive-ide0-0-0,id=3Dide0-0-0,bootindex=3D2 -driv=
e file=3D/home/michael/VMs/test-btrfs1.qcow2,format=3Dqcow2,if=3Dnone,id=3D=
drive-sata0-0-0 -device ide-hd,bus=3Dsata0.0,drive=3Ddrive-sata0-0-0,id=3Ds=
ata0-0-0,bootindex=3D1 -drive file=3D/home/michael/VMs/test-btrfs2.qcow2,fo=
rmat=3Dqcow2,if=3Dnone,id=3Ddrive-sata0-0-1 -device ide-hd,bus=3Dsata0.1,dr=
ive=3Ddrive-sata0-0-1,id=3Dsata0-0-1 -netdev tap,fd=3D28,id=3Dhostnet0,vhos=
t=3Don,vhostfd=3D29 -device virtio-net-pci,netdev=3Dhostnet0,id=3Dnet0,mac=
=3D52:54:00:68:f1:50,bus=3Dpci.0,addr=3D0x3 -chardev pty,id=3Dcharserial0 -=
device isa-serial,chardev=3Dcharserial0,id=3Dserial0 -chardev socket,id=3Dc=
harchannel0,fd=3D30,server,nowait -device virtserialport,bus=3Dvirtio-seria=
l0.0,nr=3D1,chardev=3Dcharchannel0,id=3Dchannel0,name=3Dorg.qemu.guest_agen=
t.0 -chardev spicevmc,id=3Dcharchannel1,name=3Dvdagent -device virtserialpo=
rt,bus=3Dvirtio-serial0.0,nr=3D2,chardev=3Dcharchannel1,id=3Dchannel1,name=
=3Dcom.redhat.spice.0 -device usb-tablet,id=3Dinput0,bus=3Dusb.0,port=3D1 -=
spice port=3D5900,addr=3D127.0.0.1,disable-ticketing,image-compression=3Dof=
f,seamless-migration=3Don -device qxl-vga,id=3Dvideo0,ram_size=3D67108864,v=
ram_size=3D67108864,vram64_size_mb=3D0,vgamem_mb=3D16,max_outputs=3D1,bus=
=3Dpci.0,addr=3D0x2 -chardev spicevmc,id=3Dcharredir0,name=3Dusbredir -devi=
ce usb-redir,chardev=3Dcharredir0,id=3Dredir0,bus=3Dusb.0,port=3D2 -chardev=
 spicevmc,id=3Dcharredir1,name=3Dusbredir -device usb-redir,chardev=3Dcharr=
edir1,id=3Dredir1,bus=3Dusb.0,port=3D3 -device virtio-balloon-pci,id=3Dball=
oon0,bus=3Dpci.0,addr=3D0x8 -sandbox on,obsolete=3Ddeny,elevateprivileges=
=3Ddeny,spawn=3Ddeny,resourcecontrol=3Ddeny -msg timestamp=3Don
>
> 2019-09-10T21:27:15.760474Z qemu-system-x86_64: -chardev pty,id=3Dcharser=
ial0: char device redirected to /dev/pts/0 (label charserial0)
> ///////// end of log /////////
>
>
> ///////// XML output of command: sudo virsh dumpxml debian9 /////////
> <domain type=3D'kvm' id=3D'1'>
>   <name>debian9</name>
>   <uuid>360d8792-c34f-43d6-bc80-149de68ff11b</uuid>
>   <memory unit=3D'KiB'>1048576</memory>
>   <currentMemory unit=3D'KiB'>1048576</currentMemory>
>   <vcpu placement=3D'static'>1</vcpu>
>   <resource>
>     <partition>/machine</partition>
>   </resource>
>   <os>
>     <type arch=3D'x86_64' machine=3D'pc-i440fx-2.8'>hvm</type>
>     <bootmenu enable=3D'yes'/>
>   </os>
>   <features>
>     <acpi/>
>     <apic/>
>     <vmport state=3D'off'/>
>   </features>
>   <cpu mode=3D'custom' match=3D'exact' check=3D'full'>
>     <model fallback=3D'forbid'>Nehalem</model>
>     <feature policy=3D'require' name=3D'vme'/>
>     <feature policy=3D'require' name=3D'x2apic'/>
>     <feature policy=3D'require' name=3D'hypervisor'/>
>   </cpu>
>   <clock offset=3D'utc'>
>     <timer name=3D'rtc' tickpolicy=3D'catchup'/>
>     <timer name=3D'pit' tickpolicy=3D'delay'/>
>     <timer name=3D'hpet' present=3D'no'/>
>   </clock>
>   <on_poweroff>destroy</on_poweroff>
>   <on_reboot>restart</on_reboot>
>   <on_crash>restart</on_crash>
>   <pm>
>     <suspend-to-mem enabled=3D'no'/>
>     <suspend-to-disk enabled=3D'no'/>
>   </pm>
>   <devices>
>     <emulator>/usr/bin/kvm</emulator>
>     <disk type=3D'file' device=3D'cdrom'>
>       <driver name=3D'qemu' type=3D'raw'/>
>       <source file=3D'/var/lib/libvirt/images/debian-9.5.0-amd64-
> netinst.iso'/>
>       <backingStore/>
>       <target dev=3D'hda' bus=3D'ide'/>
>       <readonly/>
>       <boot order=3D'2'/>
>       <alias name=3D'ide0-0-0'/>
>       <address type=3D'drive' controller=3D'0' bus=3D'0' target=3D'0'
> unit=3D'0'/>
>     </disk>
>     <disk type=3D'file' device=3D'disk'>
>       <driver name=3D'qemu' type=3D'qcow2'/>
>       <source file=3D'/home/michael/VMs/test-btrfs1.qcow2'/>
>       <backingStore/>
>       <target dev=3D'sda' bus=3D'sata'/>
>       <boot order=3D'1'/>
>       <alias name=3D'sata0-0-0'/>
>       <address type=3D'drive' controller=3D'0' bus=3D'0' target=3D'0'
> unit=3D'0'/>
>     </disk>
>     <disk type=3D'file' device=3D'disk'>
>       <driver name=3D'qemu' type=3D'qcow2'/>
>       <source file=3D'/home/michael/VMs/test-btrfs2.qcow2'/>
>       <backingStore/>
>       <target dev=3D'sdb' bus=3D'sata'/>
>       <alias name=3D'sata0-0-1'/>
>       <address type=3D'drive' controller=3D'0' bus=3D'0' target=3D'0'
> unit=3D'1'/>
>     </disk>
>     <controller type=3D'usb' index=3D'0' model=3D'ich9-ehci1'>
>       <alias name=3D'usb'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
> function=3D'0x7'/>
>     </controller>
>     <controller type=3D'usb' index=3D'0' model=3D'ich9-uhci1'>
>       <alias name=3D'usb'/>
>       <master startport=3D'0'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
> function=3D'0x0' multifunction=3D'on'/>
>     </controller>
>     <controller type=3D'usb' index=3D'0' model=3D'ich9-uhci2'>
>       <alias name=3D'usb'/>
>       <master startport=3D'2'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
> function=3D'0x1'/>
>     </controller>
>     <controller type=3D'usb' index=3D'0' model=3D'ich9-uhci3'>
>       <alias name=3D'usb'/>
>       <master startport=3D'4'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x04'
> function=3D'0x2'/>
>     </controller>
>     <controller type=3D'pci' index=3D'0' model=3D'pci-root'>
>       <alias name=3D'pci.0'/>
>     </controller>
>     <controller type=3D'ide' index=3D'0'>
>       <alias name=3D'ide'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x01'
> function=3D'0x1'/>
>     </controller>
>     <controller type=3D'virtio-serial' index=3D'0'>
>       <alias name=3D'virtio-serial0'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x05'
> function=3D'0x0'/>
>     </controller>
>     <controller type=3D'sata' index=3D'0'>
>       <alias name=3D'sata0'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x07'
> function=3D'0x0'/>
>     </controller>
>     <controller type=3D'scsi' index=3D'0' model=3D'lsilogic'>
>       <alias name=3D'scsi0'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x06'
> function=3D'0x0'/>
>     </controller>
>     <interface type=3D'network'>
>       <mac address=3D'52:54:00:68:f1:50'/>
>       <source network=3D'default' bridge=3D'virbr0'/>
>       <target dev=3D'vnet0'/>
>       <model type=3D'virtio'/>
>       <alias name=3D'net0'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x03'
> function=3D'0x0'/>
>     </interface>
>     <serial type=3D'pty'>
>       <source path=3D'/dev/pts/0'/>
>       <target type=3D'isa-serial' port=3D'0'>
>         <model name=3D'isa-serial'/>
>       </target>
>       <alias name=3D'serial0'/>
>     </serial>
>     <console type=3D'pty' tty=3D'/dev/pts/0'>
>       <source path=3D'/dev/pts/0'/>
>       <target type=3D'serial' port=3D'0'/>
>       <alias name=3D'serial0'/>
>     </console>
>     <channel type=3D'unix'>
>       <source mode=3D'bind'
> path=3D'/var/lib/libvirt/qemu/channel/target/domain-1-
> debian9/org.qemu.guest_agent.0'/>
>       <target type=3D'virtio' name=3D'org.qemu.guest_agent.0'
> state=3D'disconnected'/>
>       <alias name=3D'channel0'/>
>       <address type=3D'virtio-serial' controller=3D'0' bus=3D'0' port=3D'=
1'/>
>     </channel>
>     <channel type=3D'spicevmc'>
>       <target type=3D'virtio' name=3D'com.redhat.spice.0'
> state=3D'disconnected'/>
>       <alias name=3D'channel1'/>
>       <address type=3D'virtio-serial' controller=3D'0' bus=3D'0' port=3D'=
2'/>
>     </channel>
>     <input type=3D'tablet' bus=3D'usb'>
>       <alias name=3D'input0'/>
>       <address type=3D'usb' bus=3D'0' port=3D'1'/>
>     </input>
>     <input type=3D'mouse' bus=3D'ps2'>
>       <alias name=3D'input1'/>
>     </input>
>     <input type=3D'keyboard' bus=3D'ps2'>
>       <alias name=3D'input2'/>
>     </input>
>     <graphics type=3D'spice' port=3D'5900' autoport=3D'yes'
> listen=3D'127.0.0.1'>
>       <listen type=3D'address' address=3D'127.0.0.1'/>
>       <image compression=3D'off'/>
>     </graphics>
>     <video>
>       <model type=3D'qxl' ram=3D'65536' vram=3D'65536' vgamem=3D'16384'
> heads=3D'1' primary=3D'yes'/>
>       <alias name=3D'video0'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x02'
> function=3D'0x0'/>
>     </video>
>     <redirdev bus=3D'usb' type=3D'spicevmc'>
>       <alias name=3D'redir0'/>
>       <address type=3D'usb' bus=3D'0' port=3D'2'/>
>     </redirdev>
>     <redirdev bus=3D'usb' type=3D'spicevmc'>
>       <alias name=3D'redir1'/>
>       <address type=3D'usb' bus=3D'0' port=3D'3'/>
>     </redirdev>
>     <memballoon model=3D'virtio'>
>       <stats period=3D'5'/>
>       <alias name=3D'balloon0'/>
>       <address type=3D'pci' domain=3D'0x0000' bus=3D'0x00' slot=3D'0x08'
> function=3D'0x0'/>
>     </memballoon>
>   </devices>
>   <seclabel type=3D'dynamic' model=3D'dac' relabel=3D'yes'>
>     <label>+64055:+64055</label>
>     <imagelabel>+64055:+64055</imagelabel>
>   </seclabel>
> </domain>
> ///////// XML end of output /////////
>
> Hope this helps.
> If you need more informations, I'll be glad to dig.
>
> > > PS: there is a typo in my introduction of my patch: it is at the
> > > line
> > > 237 and not 234 as mentioned. Do you think I should answer to my
> > > first
> > > email to say it (so people not reading this sub-thread will know)?
> >
> > You can fix that in the commit message.
> >
> > Please ask if you need further help.
>
> Thank you very much for your help and kind support.
>
> > Kind regards,
> >
> > Paul
> >
> >
> > > > [1]:
> > > > https://git.savannah.gnu.org/cgit/grub.git/commit/?id=3Dd3a3543a566=
6c1dd180ae6027948ca753dcffc18

