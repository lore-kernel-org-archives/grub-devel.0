Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOUrz-0006qA-V7
	for mharc-grub-devel@gnu.org; Tue, 24 Sep 2013 11:49:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56400)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VOUrs-0006pd-Px
	for grub-devel@gnu.org; Tue, 24 Sep 2013 11:49:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VOUrm-0005RJ-Uh
	for grub-devel@gnu.org; Tue, 24 Sep 2013 11:49:40 -0400
Received: from mail-qc0-x236.google.com ([2607:f8b0:400d:c01::236]:64270)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VOUrm-0005RF-OU
	for grub-devel@gnu.org; Tue, 24 Sep 2013 11:49:34 -0400
Received: by mail-qc0-f182.google.com with SMTP id n4so3264507qcx.27
	for <grub-devel@gnu.org>; Tue, 24 Sep 2013 08:49:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=3iOq2k8xA60ljbjfJIemWAiaZ14CbRQyQsInC5ZqqqQ=;
	b=hadSSkVrQotUDkQ9X4dBtctUfMPRT/zizrOPrNVkFcfTtLDCcD6zNJO6eZ54WajIr/
	tbabROm2wbQAZlputfEWx4+XxQVxTT7vZ6JUZltArD+zDiRIeOWVmX0XZTaiQ+y3mFzQ
	QRIrrO+GnhtAkQRS+NpWqztxU3Q1H806zswfs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=3iOq2k8xA60ljbjfJIemWAiaZ14CbRQyQsInC5ZqqqQ=;
	b=mw0BnUIfDpqWEJFPtX+SfnloF1FgmwCEU50fkhthnjDRr8nQumdpnjDNScRDSHBbVP
	A4H1W5N39Zl/YzcmnxWXuocMEJvSQGTBVgulwFBhJt0FP0b0PeWWUGKWgNtiIR/BXMQn
	Azg0Gn28lEQT4y+OeBaZY+ysOwOE27GUzxovdX4jkjiSHeGi764nY8+XDdPBjDghgzj5
	6Ou0tzQHOaY9Rm+JM6HByYGLi8syJe1w7MEziV3FkpP+KPK352NfPa/nFDGlTms54knf
	sPHn+ElAr2GR1vXzoMDn7u4nhBLzpOmHPc4qPYApDgPZIcN17BZYnti7H2CYfqTYl4fr
	t2Ww==
X-Gm-Message-State: ALoCoQkCgCdtAm1U3Q/T+lbdIyjRRqyeQmXSLHmsfUmF2YVmEfnmP8SLFz8xhsigeO4PD5/Dw3uB
MIME-Version: 1.0
X-Received: by 10.224.28.201 with SMTP id n9mr8343385qac.95.1380037773958;
	Tue, 24 Sep 2013 08:49:33 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.206.130 with HTTP; Tue, 24 Sep 2013 08:49:33 -0700 (PDT)
X-Originating-IP: [94.123.110.248]
In-Reply-To: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
References: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
Date: Tue, 24 Sep 2013 18:49:33 +0300
X-Google-Sender-Auth: Qod1iPIDijKFOWzra1_2fKjdI94
Message-ID: <CAPSTskujZ10jENh-mDbKLoEQQXHSk7=z498u1_uiOE87aWWuUA@mail.gmail.com>
Subject: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::236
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
X-List-Received-Date: Tue, 24 Sep 2013 15:49:46 -0000

Massimo:
>> should be written as (hd0,gpt2)/mydataset/@/myfolder/myfile.
Yes, of course - I made the mistake because I was in a hurry writing
the mail. My current & corrected menu choices are:

menuentry "Test1-BSD-ZFS Direct-Boot" {
    insmod zfs
    search -s -l bsds
    set root='hd0,gpt2'
    kfreebsd (hd0,gpt2)/bsds/@/boot/kernel/kernel
    kfreebsd_module_elf (hd0,gpt2)/bsds/@/boot/kernel/opensolaris.ko
    kfreebsd_module_elf (hd0,gpt2)/bsds/@/boot/kernel/zfs.ko
    kfreebsd_module (hd0,gpt2)/bsds/@/boot/zfs/zpool.cache
type=/boot/zfs/zpool.cache
    kfreebsd_loadenv (hd0,gpt2)/bsds/@/boot/device.hints
    set kFreeBSD.vfs.root.mountfrom=zfs:bsds
}
menuentry 'Test2-BSD-ZFS ChainloadBTX' {
    insmod zfs
    set root='hd0,gpt2'
    kfreebsd (hd0,gpt2)/bsds/@/boot/loader
}

Neither of the above entries work. My root zpool is named "bsds" and
the zfs is the same as the root pool. In other words, zfs list =>
bsds   /
bsds/usr   /usr
bsds/var   /var
etc...
I have also tried (unsuccessfully) the above with
    set root='hd0,gpt2'
    kfreebsd /@/boot/loader  OR
    kfreebsd (hd0,gpt2)/@/boot/loader  OR
    kfreebsd (hd0,gpt2)//@/boot/loader
All give "unknown filesystem" message. When I drop to grub
command-propmt, and try:
zfsinfo (hd0,gpt2)  => error: couldn't find a valid label
I did not try the other 2 zfs-related commands because I do not know
how to use them.

Finally, The grub version on the HDD is from Ubuntu-Raring (2.0). I
should and want to re-code grub from the FreeBSD side, but I am
hesitant since I don't want to fail and work to re-install the
bootloader. FreeBSD's grub is also 2.0. The grub-mkconfig command
however, generates a completely different grub.cfg. The currently
installed (ubuntu) grub does not recognize the "t" command and neither
the root ID c2955d0d7dd8618b (no such device)
menuentry 'FreeBSD' --class freebsd --class bsd --class os
$menuentry_id_option 'kfreebsd-simple-c2955d0d7dd8618b' {
tinsmod part_gpt
tinsmod zfs
tif [ x$feature_platform_search_hint = xy ]; then
t  search --no-floppy --fs-uuid --set=root  c2955d0d7dd8618b
telse
t  search --no-floppy --fs-uuid --set=root c2955d0d7dd8618b
tfi
    echo            'Loading kernel of FreeBSD kernel ...'
    kfreebsd        //@/boot/kernel/kernel
    kfreebsd_loadenv    //@/boot/device.hints
tinsmod part_gpt
tinsmod zfs
tif [ x$feature_platform_search_hint = xy ]; then
t  search --no-floppy --fs-uuid --set=root  c2955d0d7dd8618b
telse
t  search --no-floppy --fs-uuid --set=root c2955d0d7dd8618b
tfi
    kfreebsd_module_elf    //@/boot/kernel/opensolaris.ko

