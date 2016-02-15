Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVAXj-0003Lc-Gg
	for mharc-grub-devel@gnu.org; Sun, 14 Feb 2016 23:13:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60019)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aVAXh-0003L9-BR
	for grub-devel@gnu.org; Sun, 14 Feb 2016 23:13:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aVAXc-0003PV-A4
	for grub-devel@gnu.org; Sun, 14 Feb 2016 23:13:45 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:45724)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aVAXc-0003PQ-29
	for grub-devel@gnu.org; Sun, 14 Feb 2016 23:13:40 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1F4DcKk015811
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 15 Feb 2016 04:13:39 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.13.8) with ESMTP id u1F4DcdI003916
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Mon, 15 Feb 2016 04:13:38 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u1F4Dboh017043
	for <grub-devel@gnu.org>; Mon, 15 Feb 2016 04:13:38 GMT
Received: from [192.168.2.109] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 14 Feb 2016 20:13:36 -0800
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v3 2/3] i386: Add support for loading from android bootimg
Message-Id: <75F9C507-BFA5-442E-9447-F58CB44EF6D8@oracle.com>
Date: Sun, 14 Feb 2016 20:13:35 -0800
References: <1454964459-28213-1-git-send-email-shea@shealevy.com>
	<1454964459-28213-3-git-send-email-shea@shealevy.com>
	<56BE1B60.5060900@gmail.com>
	<7384a36941a77cced1fde7e3d084280a@shealevy.com>
	<CAEaD8JM1y7soSVFw+Xz03Q=hoQGDf=3ghG7zw9L2CHzROHh_+Q@mail.gmail.com>
	<2b7ecf3a0dda2687029878e0e745bd73@shealevy.com>
	<56BE4BB7.6040203@gmail.com>
	<e312e41ddc851e948b66dcbeae9b9f40@shealevy.com>
	<CAEaD8JOx+sn91V-fdE9vD_jRxtuS3byb3nbbrA=ctwdFsnaUCw@mail.gmail.com>
	<68B03F79-6B46-4AEA-A573-9782E56BADE3@oracle.com>
	<56C148DC.8020305@gmail.com>
In-Reply-To: <56C148DC.8020305@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (13D15)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Mon, 15 Feb 2016 04:13:46 -0000



> On Feb 14, 2016, at 7:41 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:=

>=20
> 14.02.2016 23:58, Seth Goldberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>=20
>>=20
>>> On Feb 14, 2016, at 5:26 AM, Vladimir 'phcoder' Serbinenko
>>> <phcoder@gmail.com> wrote:
>>>=20
>>>=20
>>>=20
>>> Le dim. 14 f=C3=A9vr. 2016 14:21, Shea Levy <shea@shealevy.com> a =C3=A9=
crit
>>> :
>>>> This patch uses grub_file_open, but the android bootimg is a
>>>> disk, not a file. You mentioned something about file_offset_open,
>>>> but that also expects an input file, not a disk. Should I modify
>>>> your patch with my code I wrote to create a grub_file_t from an
>>>> android_bootimg disk device, or is there another approach?
>>>=20
>>> We already have syntax (hd0,1)+<number of sectors> that we use for
>>> i.a. chainloader perhaps we should extend it to have (hd0,1)+
>>> meaning whole disk as file? Or even allow the disk to be opened
>>> with GRUB_file_open? I'd like a second opinion on this. Andrei,
>>> what do you think?
>>=20
>> I think syntax that allows a whole disk to be specified (e.g. To the
>> multiboot module command so a disk image can be passed that way) is a
>> great idea.
>=20
> The problem is that "whole" disk may not have define length which in
> turn means quite a lot of rewrite everywhere (most loaders assume that
> file they get has size and this size is what they load).
>=20
> I assume you do know in advance whether you have file or device. In
> which case what about extending probe to return size and do
>=20
> probe --set size --size $dev
> multiboot ($dev)+$size

  Yes I'm referring to devices for which size is
known mostly, though it would also be interesting to support on-demand loadi=
ng of devices that don't have a fully known size.  The probe syntax is=20
also acceptable though some syntactic sugar would also be appreciated ;).

  Thanks,
  --S

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

