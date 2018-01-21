Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ed6F3-0000M5-1A
	for mharc-grub-devel@gnu.org; Sat, 20 Jan 2018 22:24:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42446)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andy@strugglers.net>) id 1ed6F0-0000LN-0j
	for grub-devel@gnu.org; Sat, 20 Jan 2018 22:24:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andy@strugglers.net>) id 1ed6Ey-0005il-NO
	for grub-devel@gnu.org; Sat, 20 Jan 2018 22:24:17 -0500
Received: from mail.bitfolk.com ([2001:ba8:1f1:f019::25]:42586)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <andy@strugglers.net>) id 1ed6Ey-0005dS-CJ
	for grub-devel@gnu.org; Sat, 20 Jan 2018 22:24:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitfolk.com;
	s=alpha; 
	h=Content-Type:MIME-Version:Message-ID:Subject:To:From:Date;
	bh=fWBy+/IOucFMeEyAk9j2veZci1Cliu05Gg9q+PLvbDM=; 
	b=AvF39EhkEwyg+/sEJiFxnyxXGZu8pVYdh752sYiwUtU66CuK2/FwZiUQOCXIfAPDAkuJvfwHDR2RXfLt+EgBnrT06qLgRY8BtoTQVMseZcyk88YK3CJ1jZ4gYj+ZiD7o4/weidZwwfzYeSmDpsk6Fc+MWLdp3v9HPPmoA1j63gQKPKKAe6M7J3Eu6BZo/g0kcmYpo31HdmBaO75TNik9AOeeIAP4S5TzSsr9h5Rxmpmw7YlU2gpA9HaGJebEcvXB5+liAL/jxzO7QUCrGUyth1qZF8dhOiwqFqXykf7P5MzvJXrdc8JgVKWmlQORc5qgSizb7iTQ9ebMsJ4U1CynRA==;
Received: from andy by mail.bitfolk.com with local (Exim 4.84_2)
	(envelope-from <andy@strugglers.net>) id 1ed6Er-0002dU-E6
	for grub-devel@gnu.org; Sun, 21 Jan 2018 03:24:09 +0000
Date: Sun, 21 Jan 2018 03:24:09 +0000
From: Andy Smith <andy@strugglers.net>
To: grub-devel@gnu.org
Subject: i386 target crashes under xen when booted with >= 3,928MiB memory
Message-ID: <20180121032409.GJ29360@bitfolk.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
OpenPGP: id=BF15490B; url=http://strugglers.net/~andy/pubkey.asc
X-URL: http://strugglers.net/wiki/User:Andy
User-Agent: Mutt/1.5.23 (2014-03-12)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: andy@strugglers.net
X-SA-Exim-Scanned: No (on mail.bitfolk.com); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:ba8:1f1:f019::25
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
X-List-Received-Date: Sun, 21 Jan 2018 03:24:19 -0000

Hi,

I have a pvgrub image of grub (tip of
https://git.savannah.gnu.org/git/grub.git) configured and built as
follows:

./configure --prefix=/opt/grub --target=i386 --with-platform=xen && \
make && \
sudo make install && \
sudo /opt/grub/bin/grub-mkimage -O i386-xen \
    -c /opt/grub/etc/grub-bootstrap.cfg \
    -m /opt/grub/share/memdisk.tar \
    -o /opt/grub/lib/grub-i386-xen.bin \
    -p /boot/grub -v /opt/grub/lib/grub/i386-xen/*.mod

When booted as a Xen PV guest from a 64-bit Debian jessie host (xen
4.8.1), this works fine as long as memory of the guest is set to
3,927MiB or less. At 3,928MiB or above the grub image immediately
crashes with the following text from "xl dmesg":

(XEN) d21v0: unhandled page fault (ec=0003)
(XEN) Pagetable walk from 00000000f580203a:
(XEN)  L4[0x000] = 0000001f4ae4c027 00000000000f504c
(XEN)  L3[0x003] = 0000001f4ae50027 00000000000f5050
(XEN)  L2[0x1ac] = 000000401e4000a1 ffffffffffffffff (PSE)
(XEN) domain_crash_sync called from entry.S: fault at ffff82d080235368 entry.o#compat_create_bounce_frame+0xd9/0xf1
(XEN) Domain 21 (vcpu#0) crashed on cpu#12:
(XEN) ----[ Xen-4.8.1  x86_64  debug=n   Not tainted ]----
(XEN) CPU:    12
(XEN) RIP:    e019:[<00000000000071be>]
(XEN) RFLAGS: 0000000000000203   EM: 1   CONTEXT: pv guest (d21v0)
(XEN) rax: 00000000f580202b   rbx: 0000000000000000   rcx: 000000000000000f
(XEN) rdx: 000000000040bdf0   rsi: 0000000000000010   rdi: 000000000040bdf0
(XEN) rbp: 000000000040bda8   rsp: 000000000040bd90   r8:  ffff83400e397d48
(XEN) r9:  ffff82d080196c63   r10: ffff83229c470b80   r11: 0000000000000246
(XEN) r12: ffff83400e39a140   r13: ffff82d08031ab40   r14: ffff82d080304e80
(XEN) r15: 0002bcb7963ee3bb   cr0: 000000008005003b   cr4: 00000000003526e0
(XEN) cr3: 00000022eaf15000   cr2: 00000000f580203a
(XEN) ds: e021   es: e021   fs: e021   gs: e021   ss: e021   cs: e019
(XEN) Guest stack trace from esp=0040bd90:
(XEN)   00000003 000071be 0001e019 00010003 00000010 00000010 0040bdd8 00000379
(XEN)   00000001 00000000 00000000 00000030 0f433629 00000000 0040bdf0 0000000b
(XEN)   00008d37 0000143d 0040be18 0000069e 0c564f96 00000757 000f4240 0040be2c
(XEN)   00000001 00000000 00000000 0000000b f489f000 00000000 0040be28 f4336420
(XEN)   f489f000 00000000 0040be38 00001f1e 756e6547 756e6547 0040be38 00000000
(XEN)   00000000 f4336420 0040bfb8 000010fc 00000000 00000024 bf740000 0000001e
(XEN)   f5800000 0000001e 12d92007 f5801000 000f5051 00000000 000f5a00 00000000
(XEN)   000f5804 00000000 000f5051 00000000 f5802000 0000001e f5803000 00000000
(XEN)   0000094d 00000000 000007ad 00000000 000f504c 00000000 000f5a00 00000000
(XEN)   0000094d 00000000 00000942 00569000 00000000 00000000 00000000 00000001
(XEN)   00007ff0 00000001 00000000 0040d000 000007ad 00000000 00000004 00000000
(XEN)   00000001 00000000 00000000 00000002 01f4ae4c 00000000 00000005 01f4ae4c
(XEN)   00000000 00000004 01ebf742 00000000 4a9ff001 0000001f 00000940 00000000
(XEN)   bf740001 0000001e 000f57ff 00000000 4a9fe001 0000001f 00000941 00000000
(XEN)   bf741001 0000001e 000f57fe 00000000 00000000 00000000 00000000 00000000
(XEN)   00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
(XEN)   00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
(XEN)   0093f000 00000000 0040bff8 00006d87 00000000 00000000 00000000 00000000
(XEN)   00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
(XEN)   0093f000 00000000 00000000 00000011 d4f4eb20 00d8418c 00000000 00000000

Is it expected that a guest with this much memory cannot be booted
with 32-bit grub?

64-bit guests can be booted regardless of memory amount with a
grub-x86_64-xen.bin built as above but s/i386/x86_64/g.

If I try to boot a 32-bit guest with this 64-bit grub, it does
manage to start and read guest's grub.cfg but then as soon as the
guest's 32-bit PAE kernel is selected it fails to boot with
"Incompatible architecture: 2". So it seems I do need both 32- and
64-bit grub images depending on which architecture of kernel the
guest will have. But is it expected that the 32-bit grub crashes
with >= 3,928MiB memory?

Thanks,
Andy

