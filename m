Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ib9kA-0008Gn-1G
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2019 15:53:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34033)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tsoome@me.com>) id 1ib9k7-0008Fv-Df
 for grub-devel@gnu.org; Sat, 30 Nov 2019 15:53:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <tsoome@me.com>) id 1ib9k6-0005KC-8Y
 for grub-devel@gnu.org; Sat, 30 Nov 2019 15:53:27 -0500
Received: from pv50p00im-ztbu10021601.me.com ([17.58.6.57]:49491)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <tsoome@me.com>) id 1ib9k5-0005JO-TX
 for grub-devel@gnu.org; Sat, 30 Nov 2019 15:53:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 t=1575147204; bh=rnwmHhwIZNWaMGGK1jgN6pv8nFMZ90JkrzNO5DckK4A=;
 h=From:Content-Type:Subject:Date:To:Message-Id;
 b=W+dSXQhqp+k8AxlfTZ3zM5hrKHU065oo4SgPq8Le5RMfNyPbMey9eVj7hDTkCCW+k
 vT2UZD56fIp1LEmowzTayhh5ScDDADGbL807DvZ5gIODFscC638B1aXBG/JcB/uWK1
 8dUw7ntSgIaY7TmE6zzQytX3vGfWha4WKGUskv+5bX9Fc9ChKYe7Sdgnj0g2pEPw6H
 pnwviPA1obW0/CVNaW7kQ0Y1W0IpQz2/teOGowtYBujEDX6wNebGH8FVePgtGolUMw
 91T+LCMsIxpzfSgnzBBNP6qiR0oTogmf6weVZcohj4NxmfBMzT2BamPGS8NFSlFnDo
 ZhwCrVy3af1bA==
Received: from nazgul.lan (148-52-235-80.sta.estpak.ee [80.235.52.148])
 by pv50p00im-ztbu10021601.me.com (Postfix) with ESMTPSA id B579E6E0980
 for <grub-devel@gnu.org>; Sat, 30 Nov 2019 20:53:23 +0000 (UTC)
From: Toomas Soome <tsoome@me.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Mac OS X Mail 13.0 \(3601.0.10\))
Subject: Re: phantom drives in GRUB on Apple Macbook Pro
Date: Sat, 30 Nov 2019 22:53:21 +0200
References: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
 <AA09FA44-2CDB-4B34-A827-4777E3BCA8D0@me.com>
 <CAJCQCtR5_M0pHvW6DM1yK6Gq2QS9Jw4JZU3JcgfyzN0sX3N=Rw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAJCQCtR5_M0pHvW6DM1yK6Gq2QS9Jw4JZU3JcgfyzN0sX3N=Rw@mail.gmail.com>
Message-Id: <D71D5114-968D-40CA-8C03-46F7952ADF74@me.com>
X-Mailer: Apple Mail (2.3601.0.10)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-30_06:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 mlxscore=0
 mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.0.1-1908290000 definitions=main-1911300186
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 17.58.6.57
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
X-List-Received-Date: Sat, 30 Nov 2019 20:53:28 -0000



> On 30. Nov 2019, at 22:41, Chris Murphy <lists@colorremedies.com> =
wrote:
>=20
> On Sat, Nov 30, 2019 at 11:47 AM Toomas Soome via Grub-devel
> <grub-devel@gnu.org> wrote:
>=20
>> APFS is not just stand alone partition, APFS is container for =
subvolumes (vendor media paths) - like having partition table inside the =
partition. It sounds like grub is sorting them out wrong.
>=20
> Perhaps. But I'd expect the firmware pre-boot environment can become
> aware of the container nature of APFS only if an APFS driver is
> loaded. Based on the "EFI jumpstart" description in the Apple File
> System Reference, I'm not sure if it is:
>=20
> "A partition formatted using the Apple File System contains an
> embedded EFI driver that=CA=BCs used to boot a machine from
> that partition."

It is not that simple. To access block device, you need to get handle, =
and unfortunately you get handles for *all* block devices. And you have =
no way to tell =E2=80=9Cplease only give me handles for hard disks=E2=80=9D=
.  So we need to identify those handles and use ones we know how to use. =
Unfortunately this identification is empirical and therefore prone to =
errors.


>=20
> That section describes the minimal steps needed to locate and load
> Apple's APFS EFI driver from within an APFS formatted partition. It's
> plausible that this jumpstart is skipped if the first boot entry in
> NVRAM is not APFS, and the referenced EFI file is found and loadable -
> which is the case in this situation. NVRAM first boot entry points to
> grubx64.efi. And even if an APFS EFI driver is loaded, I'm not sure if
> GRUB's ls command is expected to be able to read APFS volumes and
> subvolumes?

there is no apfs driver in grub2 source tree.

>=20
> When I do 'ls (hdX)/' I consistently get an error from
> efidisk.c:602:failure reading sector 0x80 for each of hd0, hd1, hd2,
> hd3. For hd4 I get a different error which is fs.c:120:unknown file
> system.
>=20


ya that depends on how grub is performing the device, partitioning and =
file system probing.

rgds,
toomas=

