Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNLWR-0002Wb-DG
	for mharc-grub-devel@gnu.org; Mon, 16 Feb 2015 08:15:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46765)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YNLWO-0002WU-UT
	for grub-devel@gnu.org; Mon, 16 Feb 2015 08:15:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YNLWI-0001Hn-UD
	for grub-devel@gnu.org; Mon, 16 Feb 2015 08:15:32 -0500
Received: from mail-la0-f43.google.com ([209.85.215.43]:38541)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YNLWI-0001HS-Kz
	for grub-devel@gnu.org; Mon, 16 Feb 2015 08:15:26 -0500
Received: by lamq1 with SMTP id q1so28282180lam.5
	for <grub-devel@gnu.org>; Mon, 16 Feb 2015 05:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=7J14tBUjx16sB32aIt53OFTxf9RtX4LOZb5kP9Kx4qo=;
	b=AdxfkZGL8eS+sMDGZh52xI1On1sMvEd3wIUmZC//8ygzVNfqrID7s5PhGdtwSj6QA8
	yfPS2LeF9SLl4ZI/iEWI/pBN9zFJPP6cRfsTnjV7XXLsCp+a1zqfjf/CLNUEx3/Cv5Cn
	H5gVulJJUM24HUIbb9yFvWiShE2EspDFFKZMc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=7J14tBUjx16sB32aIt53OFTxf9RtX4LOZb5kP9Kx4qo=;
	b=cWVF9Q3skIl8Wg8N4nj3PJ749FTQCTsP5p3gJqtFm0RMBXSenBe3tL4LIVeMbkKFCN
	SBEI+Mn1CNjdPXSkCzSYcpi1Hb9L1x5CYyQzOgEhw4kd+9taR9ahE9nobR/tNUeJxgjN
	Uqzt4q67pfYZ+xLBDWAeYu++elY6vRTjvjpZ0NmAHDpsOGUD6bqf3F0pU5z40OMYjGD2
	0d+1yf1uE7DKVTsRrwUCTwha9FHgadhSX5nArajuskl4AXZeCR6ANzGMIxwz4LDm2jUt
	dlGX+nAYoccMHJUGR8sfjW9h4YxcPkd9ikbHmoGEN4yx7xfELXJ1LC75GlMK7s//oagp
	MEww==
X-Gm-Message-State: ALoCoQlILHmpRzGf0w+uwMVdgfKHu3sm1iuWtYRzOP9xAhUYteUKsXx2XTn5Jo6gTwv+Z7GXBpK2
X-Received: by 10.152.182.196 with SMTP id eg4mr17415231lac.70.1424092525791; 
	Mon, 16 Feb 2015 05:15:25 -0800 (PST)
Received: from rsbsd.rsb ([31.200.16.157])
	by mx.google.com with ESMTPSA id h7sm2939565lbj.29.2015.02.16.05.15.24
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 16 Feb 2015 05:15:25 -0800 (PST)
Date: Mon, 16 Feb 2015 15:15:22 +0200
From: Beeblebrox <zaphod@berentweb.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: Live-ISO's over PXE+HTTP using loopback
Message-ID: <20150216151522.4ba4e471@rsbsd.rsb>
In-Reply-To: <CAA91j0X0zo2LSMHAKB+8dn_5uVfoS0nsHeG=On1SY0D6++LXvg@mail.gmail.com>
References: <20150215213713.5123e30a@rsbsd.rsb>
	<20150216062933.2e36fe63@opensuse.site>
	<20150216092513.3e39a4c5@rsbsd.rsb>
	<CAA91j0X0zo2LSMHAKB+8dn_5uVfoS0nsHeG=On1SY0D6++LXvg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.43
Cc: grub-devel <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Feb 2015 13:15:34 -0000

I got the Gparted ISO to boot, although in a bit roun-about way:

menuentry 'Gparted i386' {
  set root=3D"http,192.168.2.100"
  set isofile=3D"gparted-live-0.19.0-beta1-3-i486.iso"
  loopback loop0 ($root)$isofile
  linux (loop0)/live/vmlinuz boot=3Dlive config noswap noprompt verbose noe=
ject fetch=3Dhttp://192.168.2.100/gparted-live-0.19.0-beta1-3-i486.iso
  initrd (loop0)/live/initrd.img  }

I did not use these, since the ISO boots witout them: toram=3Dfilesystem.sq=
uashfs fromiso=3Dgparted-live-0.19.0-beta1-3-i486.iso

Just to confirm I've got this in my head correctly: It's not possible to pa=
rtially load a live-CD.iso with the PXE method, unless using NFS or other b=
lock device. In absence of NFS/cifs or such, the entire iso must be loaded =
into RAM. Am I correct with this statement?

Yet, A similar ISO (Debian based) with below config fails due to no netboot=
 or nfsmount, and does not try to fetch the ISO from the http server like i=
t does in the above case. This ISO also has its own grub menu. Would it be =
possible to fetch the ISO then chainload to the grub inside the ISO? I'm pr=
obably overlooking something when asking this question...

menuentry "Inquisitor 3.1B-amd64" {
  set root=3D"http,192.168.2.100"
  set isofile=3D"inq-live-3.1beta2-amd64-debian.iso"
  loopback loop0 ($root)$path$isofile
  linux (loop0)/live/vmlinuz-2.6.26-2-amd64 boot=3Dlive config noswap nopro=
mpt verbose noeject noautologin union=3Daufs fetch=3Dhttp://192.168.2.100/p=
ub/tftp/rescue/inq-live-3.1beta2-amd64-debian.iso toram=3Dfilesystem.squash=
fs
  initrd (loop0)/live/initrd.img-2.6.26-2-amd64  }

