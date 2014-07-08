Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X4Vcm-0006rg-IQ
	for mharc-grub-devel@gnu.org; Tue, 08 Jul 2014 09:40:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43297)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1X4Vcd-0006p5-AP
	for grub-devel@gnu.org; Tue, 08 Jul 2014 09:39:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1X4VcX-0003AS-Ba
	for grub-devel@gnu.org; Tue, 08 Jul 2014 09:39:51 -0400
Received: from mail-we0-x235.google.com ([2a00:1450:400c:c03::235]:60197)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1X4VcX-0003AI-3v
	for grub-devel@gnu.org; Tue, 08 Jul 2014 09:39:45 -0400
Received: by mail-we0-f181.google.com with SMTP id q59so5992192wes.40
	for <grub-devel@gnu.org>; Tue, 08 Jul 2014 06:39:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=cJiTJE0esTm/GlJvXfDxO16Z+HscE+TSwJk1LUBf9n4=;
	b=X5yPJKEdaLi7kzVQLgtmD1F9lo+sj25FRU+KFm/ALNa5eu1j3do8FiUiRqXS+9p48H
	vXVx+yZo9XEjoaYbEtSWlOCC+RkxZZQzGUKnwHFuDZcXsmHZ9ce/rLpKB4DMi5sIzRn4
	XWZexp4tl1ZxoS9VeKJKsfjF0wgnluAIc1Sow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=cJiTJE0esTm/GlJvXfDxO16Z+HscE+TSwJk1LUBf9n4=;
	b=NecMBqpPuW2oqn/gAZpPEJe1tOhMZmcWo4ElN0E+Dzg3cKoZrg5creD+qSDr0iAnA2
	Nn8OiF3MTUx7ET0pTwiV9+bq+sKDQShuRm1j+gLrZQ/jAdeADR/wZGlkuHd+Zs1xZqSO
	fhfjwJH9PVz+teF4Syu/ItKJ4owwXnd7rCrgfQpwconaIPvASS9m2duvnkV2T0+hKL4i
	mU3P3oTU3K3OiKEEPe2pKX999FQOAw0VprP/PqrVVt2FdJntZEAndhmUl9bThGDLHdp/
	LHApC/zFYXK0WJnnViOCVghKxA0hSVXGtpzRTGzPpEQ5ICKYb0ElSWF3nt9qfXH6Wi5e
	2KCA==
X-Gm-Message-State: ALoCoQnxr4kodlltkiKUHBbr+c4A9PxpEdBgks6txAl1ypcTVyrNfXPc6O9mfdJ3FpiDIzbrIJh1
X-Received: by 10.180.106.66 with SMTP id gs2mr4112831wib.5.1404826783717;
	Tue, 08 Jul 2014 06:39:43 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.218.53]) by mx.google.com with ESMTPSA id
	i12sm96485666wjr.32.2014.07.08.06.39.41 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 08 Jul 2014 06:39:42 -0700 (PDT)
Date: Tue, 8 Jul 2014 16:39:41 +0300
From: "Raif S. Berent" <rsb@berentweb.com>
To: grub-devel@gnu.org
Subject: Re: Chainloadig from grub2 to isolinux
Message-ID: <20140708163941.1ae7c9ce@rsbsd.rsb>
In-Reply-To: <20140702175254.5bc1b2ab@rsbsd.rsb>
References: <20140702124650.683dd1a1@rsbsd.rsb>
	<20140702163755.50be186b@rsbsd.rsb>
	<20140702175254.5bc1b2ab@rsbsd.rsb>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::235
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
X-List-Received-Date: Tue, 08 Jul 2014 13:39:57 -0000

Not to beat a dead horse, but I'd like to clarify a few issues that
seem to be not working.

1. I compiled and installed Grub_trunk on an old laptop, then copied
the debian.iso to a folder under (hd0,gpt*). Modified the grub.cfg and
tried to use "syslinux_configfile -i (loop)/isolinux/isolinux.cfg -r
(loop)" I got the exact same result as PXE booting (No CD-ROM). From
what I can tell, debian needs the loopback module from the iso loaded
and the iso to be loop-mounted as a second device in order to get this
working (have not asked the debian folk).

2. Most Debian-based iso's fail to properly boot with loopback over
PXE, including the likes of GParted and Inquisitor. They mostly fail
with kernel panic: can't mount root.

3. MEMDISK: There were several programs I can boot from my USB setup by
including syslinux memdisk. These now fail due to memdisk error - for
example (<...> means options I have tried): menuentry "HDT: hardware
diagnostics tool" { set root=3D"http,192.168.2.100" set
memfile=3D"/pub/tftp/rescue/rscd/memdisk" set
isofile=3D"/pub/tftp/rescue/rscd/hdt.img" linux16  ($root)$memfile
<keeppxe floppy raw safeint> initrd16 ($root)$isofile	}
With PXE, memdisk may need to be replaced with gpxelinux.0, but that
will require using Grub's broken pxechain. Is there a better way to do
this? syslinux apparently can also use memdisk for iso booting KERNEL
memdisk  \  APPEND iso initrd=3Dhttp://192.168.2.100/path/isofile.iso

4. I think it would be a great idea if known grub.cfg entries could be
listed in the official Grub-wiki. The distro maintainers might also be
convinced or willing to post their code and solutions regarding iso
loopback from HDD/USB/PXE variations. I don't know, Just an idea...

Regards.

