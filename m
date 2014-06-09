Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WtrcY-00048d-7x
	for mharc-grub-devel@gnu.org; Mon, 09 Jun 2014 00:55:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50927)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtrcR-00045e-5T
	for grub-devel@gnu.org; Mon, 09 Jun 2014 00:55:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtrcK-0007rn-RZ
	for grub-devel@gnu.org; Mon, 09 Jun 2014 00:55:38 -0400
Received: from mail-vc0-x231.google.com ([2607:f8b0:400c:c03::231]:32995)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtrcK-0007ri-L7
	for grub-devel@gnu.org; Mon, 09 Jun 2014 00:55:32 -0400
Received: by mail-vc0-f177.google.com with SMTP id ij19so254056vcb.36
	for <grub-devel@gnu.org>; Sun, 08 Jun 2014 21:55:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=e5K09w+zyqhhNZDDnUaXYUfscmAljHjGRAmbXM38Dfg=;
	b=Y/Ek+o+kiP520zZdERGtUcQALAipiWdL743bfSFp8xe7oapl0oYkhCTff5KHOENZNV
	9A5DDotGZYG3hGvp7ZuQTNFuyptBwGnHssOVOGt5iSoWh4C8SjqKM6X8oCNDYnT7+1Lg
	1Nh5L3DOUtJp/6EzFoPK9Ht6m1Y6ElJEdAXdw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=e5K09w+zyqhhNZDDnUaXYUfscmAljHjGRAmbXM38Dfg=;
	b=gUTueXKR4+veLyqSyY6U/xCMzoUB9GiJiKqtKw31rQ4RWJdQCD/SfmpPWSmbnQCYl6
	5RzL/IXK+UhvMCNP3731odDKoHeQXPI9KJdV9/191x7IpKnIRsYq2C2mR+JzHPazPmN5
	0FRWbSbJ2H8CZSSt+7t5s0a8w4Finj9AqlUjZ+or65tV7QfOWpfnsmP4sndGfPBMwGew
	tA17g0OKU/IET7EOIte5ja4hgQ8jBc0Wdip/xYGICb+kavSTSBb6Y9w/npbZ6ixDbEJO
	WCTd3vd6uBg0t7yE2lJQzrkysgvlPAdEyNmlYOBIpbKZOweM1o6iwOBuihJyf44IOC4c
	a9xQ==
X-Gm-Message-State: ALoCoQn8TVPCKAFHkUFdV0Z1szx35+c2z6fQ+czUBKZBaT13ECEcI7fvh0Dw46nMpJXnLho21ufA
X-Received: by 10.52.189.161 with SMTP id gj1mr3198686vdc.2.1402289731693;
	Sun, 08 Jun 2014 21:55:31 -0700 (PDT)
Received: from mail-ve0-f172.google.com (mail-ve0-f172.google.com
	[209.85.128.172]) by mx.google.com with ESMTPSA id
	pb10sm21636110vec.17.2014.06.08.21.55.31 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 08 Jun 2014 21:55:31 -0700 (PDT)
Received: by mail-ve0-f172.google.com with SMTP id jz11so1798056veb.17
	for <grub-devel@gnu.org>; Sun, 08 Jun 2014 21:55:31 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.53.12.229 with SMTP id et5mr20213796vdd.32.1402289731019;
	Sun, 08 Jun 2014 21:55:31 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Sun, 8 Jun 2014 21:55:30 -0700 (PDT)
X-Originating-IP: [83.66.210.173]
In-Reply-To: <CAPSTskvV_=Af-gkzQ+DbCs81ZdUfnWZtgkN3xkb3M_gZ7Sn9Yw@mail.gmail.com>
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
	<CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
	<C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
	<CAPSTskukWX7kYMMXj+fdb5xKHbN3ZC+jXvJE4QqHNF==HjU6ug@mail.gmail.com>
	<20140602195031.5cdd6497@opensuse.site>
	<CAPSTskvHJx-ArBDuiSMit3WYmMB1hgN8uQwpYetaxP16jzC4Yg@mail.gmail.com>
	<CAPSTsksFBbKSKn4a+akDzmMTvpyLt_pBXop4YsvTyQGGrbhNpw@mail.gmail.com>
	<20140607085931.6e540749@opensuse.site>
	<CAPSTsktxqXEOmH_BB1gfX7gsZ4cqg6dP+7C66567X1U--NCkLQ@mail.gmail.com>
	<CAPSTskvV_=Af-gkzQ+DbCs81ZdUfnWZtgkN3xkb3M_gZ7Sn9Yw@mail.gmail.com>
Date: Mon, 9 Jun 2014 07:55:30 +0300
Message-ID: <CAPSTsksX0O_Q15c331c_df7UrAQjccnnze=rP1gZjRrVZOs8=w@mail.gmail.com>
Subject: Re: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1133fa5e4a3baf04fb600580
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::231
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Mon, 09 Jun 2014 04:55:45 -0000

--001a1133fa5e4a3baf04fb600580
Content-Type: text/plain; charset=UTF-8

Hi.
It looks like a PR was in fact filed: https://savannah.gnu.org/bugs/?41447
Is there anything I should add to it? Seems prety complete.

Before my other reported problem, I had gotten FreeBSD to boot with this
entry. If I can figure out how to load kernel module from grub, I won't
need to chainload to BTX.

menuentry 'FreeBSD amd64' --class freebsd --class bsd --class os {
   kfreebsd kernel/kernel
   kfreebsd_loadenv device.hints
   set kFreeBSD.boot.nfsroot.server="192.168.2.1"
   set kFreeBSD.boot.nfsroot.path="/data/amd64"
   set kFreeBSD.vfs.root.mountfrom="nfs:192.168.2.1:/data/amd64"
  }

It hangs at NFS mount stage however, because the NIC driver is not in the
kernel and must be loaded separately in order for NFS mount to proceed.

What is the grub syntax for loading a FreeBSD kernel module?
FreeBSD's loader.conf syntax is:   if_msk_load="YES".
This unfortunately did not work:   set kFreeBSD.if_msk_load="YES"

Regards.

--001a1133fa5e4a3baf04fb600580
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div>Hi.</div><div>It looks lik=
e a PR was in fact filed:=C2=A0<a href=3D"https://savannah.gnu.org/bugs/?41=
447" target=3D"_blank">https://savannah.gnu.org/bugs/?41447</a></div><div>I=
s there anything I should add to it? Seems prety complete.</div>

<div><br></div><div>Before my other reported problem, I had gotten FreeBSD =
to boot with this entry. If I can figure out how to load kernel module from=
 grub, I won&#39;t need to chainload to BTX.</div><div><div><br></div>
<div>menuentry &#39;FreeBSD amd64&#39; --class freebsd --class bsd --class =
os {</div><div>=C2=A0 =C2=A0kfreebsd kernel/kernel</div>

<div>=C2=A0 =C2=A0kfreebsd_loadenv device.hints</div><div>=C2=A0 =C2=A0set =
kFreeBSD.boot.nfsroot.server=3D&quot;192.168.2.1&quot;</div><div>=C2=A0 =C2=
=A0set kFreeBSD.boot.nfsroot.path=3D&quot;/data/amd64&quot;</div><div>=C2=
=A0 =C2=A0set kFreeBSD.vfs.root.mountfrom=3D&quot;nfs:192.168.2.1:/data/amd=
64&quot;</div>


<div>=C2=A0 }</div></div><div><br></div><div>It hangs at NFS mount stage ho=
wever, because the NIC driver is not in the kernel and must be loaded separ=
ately in order for NFS mount to proceed.</div>
<div><br></div><div>What is the grub syntax for loading a FreeBSD kernel mo=
dule?</div><div>FreeBSD&#39;s loader.conf syntax is: =C2=A0 if_msk_load=3D&=
quot;YES&quot;.=C2=A0</div><div>This unfortunately did not work: =C2=A0 set=
 kFreeBSD.if_msk_load=3D&quot;YES&quot;</div>


<div><br></div><div>Regards.</div>
</div></div>

--001a1133fa5e4a3baf04fb600580--

