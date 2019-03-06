Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1Yd1-0007cn-BT
	for mharc-grub-devel@gnu.org; Wed, 06 Mar 2019 10:38:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59984)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h1Ycy-0007cb-U3
	for grub-devel@gnu.org; Wed, 06 Mar 2019 10:38:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h1Ycu-00061a-97
	for grub-devel@gnu.org; Wed, 06 Mar 2019 10:38:38 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:42272)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h1Ycs-0005v0-1F
	for grub-devel@gnu.org; Wed, 06 Mar 2019 10:38:36 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x26FXtOV081278; Wed, 6 Mar 2019 15:38:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=H/bYgkHlhTHKXmrLvyc63/ItXROk3A75mVCvubqj7dU=;
	b=g1z+EFSiJ77uYe4CNTlJ+d0OquZrkmTM+ld5n804u5gHaZGvh/vBA0k4GNGMlsc3R8g6
	4gB701AjoOjc6E8RYwCNcgH02DTLGarzPNo/W7/PPAZoHQam9cSuZAYL8CdMATDLvawS
	yzh2mZUjKSVWWwwTRs30+ZBS+fZoNk/d1iflg6mAS6UVLoDR+BbxJwL/U7sisQ+WRhvC
	IassgzJose/GgPi8v1I04GVUgL6hR/1fFe6HEgVhZEC5Cc/UtV2i7hpJB16z0oz30eji
	x50SHd1AGY5iuvDfFhrjeh9llXxhTnQy1ZQYbSq2+ZRtOQD7XOjC3sNJmIoihCJHiJIM
	LA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2qyfbecrdg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 06 Mar 2019 15:38:29 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x26FcSGO009694
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 6 Mar 2019 15:38:29 GMT
Received: from abhmp0022.oracle.com (abhmp0022.oracle.com [141.146.116.28])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x26FcRVY030329;
	Wed, 6 Mar 2019 15:38:28 GMT
Received: from [172.16.177.128] (/174.29.37.61)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 06 Mar 2019 07:38:27 -0800
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH V3] ieee1275: obdisk driver
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20190306113255.w6cag2w72shoymez@tomti.i.net-space.pl>
Date: Wed, 6 Mar 2019 08:38:27 -0700
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <9C470A7D-58FE-4F23-93B5-F79EB430654E@oracle.com>
References: <1551749259-41217-1-git-send-email-eric.snowberg@oracle.com>
	<20190306113255.w6cag2w72shoymez@tomti.i.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9187
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903060108
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Wed, 06 Mar 2019 15:38:42 -0000


> On Mar 6, 2019, at 4:32 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Mon, Mar 04, 2019 at 05:27:39PM -0800, Eric Snowberg wrote:
>> Add a new disk driver called obdisk for IEEE1275 platforms.  =
Currently
>> the only platform using this disk driver is SPARC, however other =
IEEE1275
>> platforms could start using it if they so choose.  While the =
functionality
>> within the current IEEE1275 ofdisk driver may be suitable for PPC and =
x86, it
>> presented too many problems on SPARC hardware.
>>=20
>> Within the old ofdisk, there is not a way to determine the true =
canonical
>> name for the disk.  Within Open Boot, the same disk can have multiple =
names
>> but all reference the same disk.  For example the same disk can be =
referenced
>> by its SAS WWN, using this form:
>>=20
>> /pci@302/pci@2/pci@0/pci@17/LSI,sas@0/disk@w5000cca02f037d6d,0
>>=20
>> It can also be referenced by its PHY identifier using this form:
>>=20
>> /pci@302/pci@2/pci@0/pci@17/LSI,sas@0/disk@p0
>>=20
>> It can also be referenced by its Target identifier using this form:
>>=20
>> /pci@302/pci@2/pci@0/pci@17/LSI,sas@0/disk@0
>>=20
>> Also, when the LUN=3D0, it is legal to omit the ,0 from the device =
name.  So with
>> the disk above, before taking into account the device aliases, there =
are 6 ways
>> to reference the same disk.
>>=20
>> Then it is possible to have 0 .. n device aliases all representing =
the same disk.
>> Within this new driver the true canonical name is determined using =
the the
>> IEEE1275 encode-unit and decode-unit commands when address_cells =3D=3D=
 4.  This
>> will determine the true single canonical name for the device so =
multiple ihandles
>> are not opened for the same device.  This is what frequently happens =
with the old
>> ofdisk driver.  With some devices when they are opened multiple times =
it causes
>> the entire system to hang.
>>=20
>> Another problem solved with this driver is devices that do not have a =
device
>> alias can be booted and used within GRUB. Within the old ofdisk, this =
was not
>> possible, unless it was the original boot device.  All devices behind =
a SAS
>> or SCSI parent can be found.   Within the old ofdisk, finding these =
disks
>> relied on there being an alias defined.  The alias requirement is not
>> necessary with this new driver.  It can also find devices behind a =
parent
>> after they have been hot-plugged.  This is something that is not =
possible
>> with the old ofdisk driver.
>>=20
>> The old ofdisk driver also incorrectly assumes that the device =
pointing to by a
>> device alias is in its true canonical form. This assumption is never =
made with
>> this new driver.
>>=20
>> Another issue solved with this driver is that it properly caches the =
ihandle
>> for all open devices.  The old ofdisk tries to do this by caching the =
last
>> opened ihandle.  However this does not work properly because the =
layer above
>> does not use a consistent device name for the same disk when calling =
into the
>> driver.  This is because the upper layer uses the bootpath value =
returned within
>> /chosen, other times it uses the device alias, and other times it =
uses the
>> value within grub.cfg.  It does not have a way to figure out that =
these devices
>> are the same disk.  This is not a problem with this new driver.
>>=20
>> Due to the way GRUB repeatedly opens and closes the same disk. =
Caching the
>> ihandle is important on SPARC.  Without caching, some SAS devices can =
take
>> 15 - 20 minutes to get to the GRUB menu. This ihandle caching is not =
possible
>> without correctly having the canonical disk name.
>>=20
>> When available, this driver also tries to use the deblocker #blocks =
and
>> a way of determining the disk size.
>>=20
>> Finally and probably most importantly, this new driver is also =
capable of
>> seeing all partitions on a GPT disk.  With the old driver, the GPT
>> partition table can not be read and only the first partition on the =
disk
>> can be seen.
>>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>=20
> In the general I am OK with the patch but...
>=20
>> ---
>> Changes since V2 (all requested in the last review):
>>=20
>> Changed all if (x) to if (x !=3D NULL)
>>=20
>> Removed static NULL initializations
>>=20
>> Removed all code to allow a user to easily retrieve the disk name =
thru the
>> shell without needing to understand the grub2 escaping policy for
>> disk names with commas. SPARC disks frequently contain commas, =
figuring
>> this out is now up to the user. Cut and pasting the disk name is no
>> longer possible. Also, this will make automated testing thru the =
shell
>> extremely difficult.
>>=20
>> Changed the order of the functions to escape_commas(),
>> replace_escaped_commas(), and finally count_commas().
>=20
> ... I am a bit confused with this. You left escape_commas() and
> count_commas(). Both are used in encode_grub_devname(). IMO this does
> not agree with "Removed all code to allow a user to easily retrieve =
the
> disk name thru the shell without needing to understand the grub2
> escaping policy for disk names with commas." Does it?
>=20

The disk enumeration code within this driver retrieves device names. For =
example it can find all SAS disks in a system.  These device names are =
not in a format understandable by GRUB2.  These functions are required =
for converting a device name OpenFirmware understands to a device name =
GRUB2 understands. These functions have nothing to do with the code for =
a user to easily retrieve the disk name thru the shell.




