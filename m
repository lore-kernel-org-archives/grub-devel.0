Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aW6Om-0000zY-MV
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2016 13:00:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48288)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1aW6Oe-0000yQ-Rk
	for grub-devel@gnu.org; Wed, 17 Feb 2016 13:00:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1aW6Ob-00049L-Ig
	for grub-devel@gnu.org; Wed, 17 Feb 2016 13:00:16 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:45157)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1aW6Ob-000499-Aa
	for grub-devel@gnu.org; Wed, 17 Feb 2016 13:00:13 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1HI0CEg030134
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 17 Feb 2016 18:00:12 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1HI0CpF019437
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Wed, 17 Feb 2016 18:00:12 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by userv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u1HI0AkK031052
	for <grub-devel@gnu.org>; Wed, 17 Feb 2016 18:00:11 GMT
Received: from xterra.us.oracle.com (/10.135.62.107)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 17 Feb 2016 10:00:10 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 8.2 \(2104\))
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAA91j0X-8mVx0zF9W0z2fv44gAnxzkppXDtFYXxfrKD7Mzbq4w@mail.gmail.com>
Date: Wed, 17 Feb 2016 11:05:04 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <AA280568-E425-4968-9F54-45D5BBEFC3C7@oracle.com>
References: <1455563481-87543-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0X3aN0=12Zyx_NTCbFGKLbJPwo54Bg4sQeSTh8XieDz-g@mail.gmail.com>
	<A929A9FD-A74B-4EE8-B1E4-FE4050FAC19B@oracle.com>
	<56C3E7EB.7080606@gmail.com>
	<CAA91j0X-8mVx0zF9W0z2fv44gAnxzkppXDtFYXxfrKD7Mzbq4w@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2104)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: Daniel Kiper <daniel.kiper@oracle.com>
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
X-List-Received-Date: Wed, 17 Feb 2016 18:00:23 -0000


> On Feb 16, 2016, at 11:21 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> On Wed, Feb 17, 2016 at 6:24 AM, Andrei Borzenkov =
<arvidjaar@gmail.com> wrote:
>> 17.02.2016 05:02, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>=20
>>>> On Feb 16, 2016, at 1:16 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>>=20
>>>> On Mon, Feb 15, 2016 at 10:11 PM, Eric Snowberg
>>>> <eric.snowberg@oracle.com> wrote:
>>>>> Fix the open firmware path property for sun4v SPARC systems. These
>>>>> platforms do not have a /sas/ within their path.  Over time
>>>>> different OF addressing schemes have been supported. There
>>>>> is no generic addressing scheme that works across every HBA.
>>>>>=20
>>>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>>>>> ---
>>>>> grub-core/osdep/linux/ofpath.c |  192 =
+++++++++++++++++++++++++++++++++++++++-
>>>>> 1 files changed, 190 insertions(+), 2 deletions(-)
>>>>>=20
>>>>> diff --git a/grub-core/osdep/linux/ofpath.c =
b/grub-core/osdep/linux/ofpath.c
>>>>> index a79682a..de51c57 100644
>>>>> --- a/grub-core/osdep/linux/ofpath.c
>>>>> +++ b/grub-core/osdep/linux/ofpath.c
>>>> ...
>>>>> @@ -444,6 +525,111 @@ of_path_of_scsi(const char *sys_devname =
__attribute__((unused)), const char *dev
>>>>>    }
>>>>>  else
>>>>>    {
>>>>> +#ifdef __sparc__
>>>>> +      int vendor =3D 0, device_id =3D 0;
>>>>> +      check_hba_identifiers(sysfs_path, &vendor, &device_id);
>>>>> +
>>>>> +      if (vendor =3D=3D 0x1000) /* LSI Logic Vendor ID */
>>>>> +        {
>>>>> +           /* Over time different OF addressing schemes have been =
supported */
>>>>> +           /* There is no generic addressing scheme that works =
across */
>>>>> +           /* every HBA */
>>>>> +          switch (device_id)
>>>>> +            {
>>>>> +            case 0x30: /* Rhea, Jasper 320, LSI53C1020/1030 */
>>>>> +            case 0x50: /* SAS-1068E                         */
>>>>> +            case 0x56: /* SAS-1064E                         */
>>>>> +            case 0x58: /* Pandora SAS-1068E                 */
>>>>> +            case 0x5d: /* Aspen, Invader, LSI SAS-3108      */
>>>>> +            case 0x79: /* Niwot, SAS 2108                   */
>>>>=20
>>>> That really does not scale. Can we enumerate device aliases and =
take
>>>> diskN and cdromN? So that we do not need to duplicate OBP logic?
>>>>=20
>>>=20
>>> Do you have an idea in mind on how to do this differently to make it =
scale better?  This patch will default to the old disk@N for unknown =
HBAs.  I agree it doesn=E2=80=99t scale that well, but new HBAs for =
SPARC with OF support don't come out that often.
>>>=20
>>> Before this patch, there isn=E2=80=99t a single SAS HBA that is =
enumerated correctly on SPARC.  I went back 10 years and believe I have =
added every HBA with OF support.  This isn=E2=80=99t duplicating OBP =
logic.  The final part of the device path is vendor specific.  OBP does =
not control that part of the path, it just uses it.  Unfortunately there =
isn=E2=80=99t a standard. This code only gets run during setup/install =
(not boot) to return the path for OBP to use.
>>>=20
>>> You mentioned cdroms being enumerated with cdromN.  I believe that =
type of enumeration stopped with IDE drives.  A USB cdrom would be =
enumerated something like this:
>>>=20
>>> /pci@308/pci@1/usb@0/hub@1/storage@1/disk@0
>>>=20
>>> So the function that runs during boot: check_string_removable does =
not identify the cdrom properly.
>>>=20
>>> I=E2=80=99m open to making any changes to this patch if you have =
some ideas in mind. I tried to base it off of what was already in =
ofpath.c and I have some follow on patches coming the rely on this path =
being correct.
>>>=20
>>=20
>> I mean to read device aliases created by OBP (those displayed by
>> devalias OBP command).
>>=20
>> disk0 /pci@308/pci@1/usb@0/hub@1/storage@1/disk@0
>> ...
>=20
> Here is example
>=20
>    Node 0xf022d638
>        screen:  '/pci@400/pci@1/pci@0/pci@7/pci@0/display@0'
>        mouse:
> '/pci@400/pci@1/pci@0/pci@8/pci@0/usb@0,2/hub@2/device@4/mouse@1'
>        disk7:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p3'
>        disk6:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p2'
>        disk5:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p1'
>        disk4:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p0'
>        scsi1:  '/pci@700/pci@1/pci@0/pci@0/@0'
>        net3:  '/pci@600/pci@2/pci@0/pci@3/network@0,1'
>        net2:  '/pci@600/pci@2/pci@0/pci@3/network@0'
>        rcdrom:
> =
'/pci@400/pci@1/pci@0/pci@8/pci@0/usb@0,2/hub@2/hub@3/storage@2/disk@0'
>        rkeyboard:
> '/pci@400/pci@1/pci@0/pci@8/pci@0/usb@0,2/hub@2/device@4/keyboard@0'
>        rscreen:  =
'/pci@400/pci@1/pci@0/pci@7/pci@0/display@0:r1280x1024x60'
>        net1:  '/pci@400/pci@1/pci@0/pci@2/network@0,1'
>        net0:  '/pci@400/pci@1/pci@0/pci@2/network@0'
>        net:  '/pci@400/pci@1/pci@0/pci@2/network@0'
>        disk3:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p3'
>        disk2:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p2'
>        disk1:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p1'
>        disk0:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p0'
>        disk:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p0'
>        scsi0:  '/pci@400/pci@1/pci@0/pci@0/@0'
>        scsi:  '/pci@400/pci@1/pci@0/pci@0/@0'
>        virtual-console:  '/virtual-devices@100/console@1'
>        name:  =E2=80=98aliases'
>=20

With the example provided, the current code in ofpath.c, will not =
correctly enumerate any of those drives.=20

To prove this, simply run grub-ofpathname /dev/sd<n> on your machine.

Then look at what follows disk@.  I=E2=80=99m sure you will not see the =
=E2=80=9Cp=E2=80=9D. Therefore the wrong path is placed in grub.cfg and =
in core.img.


> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


