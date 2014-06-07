Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WtB8Q-00078o-5n
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2014 03:33:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtB8G-00078I-FR
	for grub-devel@gnu.org; Sat, 07 Jun 2014 03:33:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtB87-0000Tk-2B
	for grub-devel@gnu.org; Sat, 07 Jun 2014 03:33:40 -0400
Received: from mail-vc0-x22f.google.com ([2607:f8b0:400c:c03::22f]:54577)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtB86-0000TP-TF
	for grub-devel@gnu.org; Sat, 07 Jun 2014 03:33:30 -0400
Received: by mail-vc0-f175.google.com with SMTP id lc6so4236927vcb.6
	for <grub-devel@gnu.org>; Sat, 07 Jun 2014 00:33:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=XlqwD2o04TQdSwN8v57aAqhnxH+ABn+Wc8ExA2x0VTI=;
	b=bJtevUWemXxKLfjXsJbqoIFbo0KVvY37vbDTNPhv1mrJqeU3Vj0GGLsGEpjoSVRXjT
	8RPNuTRU/nHI3FYulOpun/hY2ffDp7yTzK/nxDfXRSG8KmLc8puZomL2pLcPDzcWoWgr
	Or+M/3uGj/wFqxxyhop2up2d2HGt+r8ZipCok=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=XlqwD2o04TQdSwN8v57aAqhnxH+ABn+Wc8ExA2x0VTI=;
	b=GmKpkdCg05RiH5ELNJsnJylB3NGgUqfuJyLx7LBfRqGv5d6dqUBbaZLowEk1KtZl56
	uf4H0WTPLkqotboMeQNtS+1I96LSGc0GEP4dmp+K0SWKA6r47hkWEUapbsmCuGqBU6pr
	kPbztGLEeVlk200OR4NxZb0jUDK+DvAkp3mU1tsavKY+774wbfX/9dxGgyUrVQa/V5T7
	7tiYScxjIJCyXs+/D+LE0ADdyezWswTR3V5OzzSbq4+ZwvgljZcKNAbipHn0e0PAzzvq
	kigUHIKFacgqazuMcw1MHEFFd2Zn0gmjJRvaloMJzaqgJ+7KMEoyBhXkGeYjymAK9nV7
	sXhQ==
X-Gm-Message-State: ALoCoQkJ3Zi4t8bfYv1Xqfh0e8CwwX6zVU592kCMeWJx6CVmuGWd9eDZc8WIvd4DR5JNOxiagbO2
X-Received: by 10.221.20.199 with SMTP id qp7mr11441475vcb.24.1402126410283;
	Sat, 07 Jun 2014 00:33:30 -0700 (PDT)
Received: from mail-vc0-f170.google.com (mail-vc0-f170.google.com
	[209.85.220.170])
	by mx.google.com with ESMTPSA id xl1sm7774311vec.6.2014.06.07.00.33.29
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 07 Jun 2014 00:33:29 -0700 (PDT)
Received: by mail-vc0-f170.google.com with SMTP id lc6so4281632vcb.1
	for <grub-devel@gnu.org>; Sat, 07 Jun 2014 00:33:29 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.58.246.132 with SMTP id xw4mr11678900vec.2.1402126409767;
	Sat, 07 Jun 2014 00:33:29 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Sat, 7 Jun 2014 00:33:29 -0700 (PDT)
X-Originating-IP: [83.66.218.11]
In-Reply-To: <CAPSTsktxqXEOmH_BB1gfX7gsZ4cqg6dP+7C66567X1U--NCkLQ@mail.gmail.com>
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
Date: Sat, 7 Jun 2014 10:33:29 +0300
Message-ID: <CAPSTskvV_=Af-gkzQ+DbCs81ZdUfnWZtgkN3xkb3M_gZ7Sn9Yw@mail.gmail.com>
Subject: Re: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bd8fe9495b1a604fb39fe33
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22f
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
X-List-Received-Date: Sat, 07 Jun 2014 07:33:48 -0000

--047d7bd8fe9495b1a604fb39fe33
Content-Type: text/plain; charset=UTF-8

I was just preparing this email when yours arrived.
The example below does not work either - client just reboots.
The module in my grub/i386-pc folder is named pxechain, so I have corrected
the insmod to that.

menuentry 'FreeBSD amd64' --class freebsd --class bsd --class os {
insmod pxechain
pxechainloader (pxeboot NOR loader)   }

Same result from grub command line:
grub> pxechainloader pxeboot
grub> boot
<REBOOTS>
My TFTP root is /boot, so pxeboot file and grub folder reside in the TFTP
root.
Regards.

--047d7bd8fe9495b1a604fb39fe33
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div>I was just preparing this =
email when yours arrived.</div><div>The example below does not work either =
- client just reboots.</div><div>The module in my grub/i386-pc folder is na=
med pxechain, so I have corrected the insmod to that.</div>
<div><br></div><div><div>menuentry &#39;FreeBSD amd64&#39; --class freebsd =
--class bsd --class os {</div>
<div>insmod pxechain<br></div><div>pxechainloader (pxeboot NOR loader) =C2=
=A0 }</div></div><div><br></div><div>Same result from grub command line:</d=
iv><div>grub&gt; pxechainloader pxeboot</div><div>grub&gt; boot</div><div>&=
lt;REBOOTS&gt;</div>
<div>My TFTP root is /boot, so pxeboot file and grub folder reside in the T=
FTP root.</div><div>Regards.</div>
</div></div>

--047d7bd8fe9495b1a604fb39fe33--

