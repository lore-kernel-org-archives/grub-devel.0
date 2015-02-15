Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YN50T-0008Jr-T4
	for mharc-grub-devel@gnu.org; Sun, 15 Feb 2015 14:37:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YN50O-0008JN-CV
	for grub-devel@gnu.org; Sun, 15 Feb 2015 14:37:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YN50J-0006R2-Kh
	for grub-devel@gnu.org; Sun, 15 Feb 2015 14:37:24 -0500
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:49865)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YN50J-0006Qe-C5
	for grub-devel@gnu.org; Sun, 15 Feb 2015 14:37:19 -0500
Received: by mail-lb0-f181.google.com with SMTP id b6so23747118lbj.12
	for <grub-devel@gnu.org>; Sun, 15 Feb 2015 11:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=XmUsAp/33IJXxvQE9EMyGby5L9uZ+ZqHFcRCpRtnvNE=;
	b=FZMlb/ID828S+UKKmv4DrYhqZzAWlzImjTO5G+i0P1XO9Q3LifUgl2/t6CMeKBmraP
	v148mJggQ98Q/v/wk2m2qzgZyEltJ7DB76pLa7342Vt87kMWBd6qQvDqP0eg+JkmsVRV
	Wjry90J8NuSGvzgOxoSLmTkViw+N5af1FMaVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=XmUsAp/33IJXxvQE9EMyGby5L9uZ+ZqHFcRCpRtnvNE=;
	b=cvekTIxpkAkM3n6an/w/JLPc2tUkdGZAGN96toG/YmPTB/+UHNNcJgUb9wYJ5+BxIi
	lKnEFDxkyhEUHaYzEMmtLBmAjGvmZ1VTemj1QefjaBu3P/lOF9snm4AK89r/Ho/2inK8
	zCXW5/dlvzzgVHtTIn93qmiCyRbrmEA8N1XZ6wbRPVNyV9g3urKXUyt4qfzwpsuL4iwP
	/AQ8PNQzTB5lmAxWS2bnud+N/gXtJr1OAN9piMFgRyXP6GrGJZ93AG80ZggFMmyBb+yz
	XeQDFl9geGzCEKhkYdqayMCIGyQqa0xuAAhUTTGhvg+6n0MJh57DjftbrVdVxZ2F4Til
	1hDA==
X-Gm-Message-State: ALoCoQly5fRtXmAFTgvRn5pwz2wbfsIIE420wDxNO9+Qvqsepq9Q2x5LuxAjY5u4d3y9LFEHBMV3
X-Received: by 10.152.5.41 with SMTP id p9mr18959810lap.7.1424029037967;
	Sun, 15 Feb 2015 11:37:17 -0800 (PST)
Received: from rsbsd.rsb ([31.200.18.113])
	by mx.google.com with ESMTPSA id n12sm1761235lbg.31.2015.02.15.11.37.16
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 15 Feb 2015 11:37:17 -0800 (PST)
Date: Sun, 15 Feb 2015 21:37:13 +0200
From: Beeblebrox <zaphod@berentweb.com>
To: grub-devel <grub-devel@gnu.org>
Subject: Live-ISO's over PXE+HTTP using loopback
Message-ID: <20150215213713.5123e30a@rsbsd.rsb>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::235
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
X-List-Received-Date: Sun, 15 Feb 2015 19:37:29 -0000

Hi.
I'm trying to boot several live ISO's using my PXE-boot server and Grub loo=
pback. ISO's are fetched by Grub from an HTTP server on the same host.
* I can boot the kernels of all live ISO's through PXE+HTTP transfer.
* Boot process fails at mount-root stage, where rootfs will obviously be mo=
unted from the ISO.  Error message is usually similar "could not find the I=
SO" or "unable to find medium containing a live file system".
* A sample menu entry I'm using (thanks to previous answers from this list):
  menuentry "Debian-testing-i386-lxde.iso"" --class gnu-linux --class gnu -=
-class os {
  set root=3D"http,192.168.2.100"
  set isofile=3D"debian-testing-i386-lxde.iso"
  loopback loop0 ($root)/iso/$isofile
  linux (loop0)/install.386/vmlinuz
  initrd (loop0)/install.386/initrd.gz

As the first step of solving this problem: Is ISO modification the only cho=
ice, or is it possible to boot a normal ISO by passing the correct paramete=
rs to grub.cfg? I think the problem could be that ramdisk fails to be creat=
ed when PXE is involved.

Regards
--=20
FreeBSD_amd64_11-Current_RadeonKMS

