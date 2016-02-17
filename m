Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVvrd-0004Dc-EM
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2016 01:45:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35304)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aVvrb-0004DP-0Y
	for grub-devel@gnu.org; Wed, 17 Feb 2016 01:45:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aVvrX-0000CZ-O0
	for grub-devel@gnu.org; Wed, 17 Feb 2016 01:45:26 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:32373)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aVvrX-0000CO-Fm
	for grub-devel@gnu.org; Wed, 17 Feb 2016 01:45:23 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1H6jLMC026134
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 17 Feb 2016 06:45:21 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.13.8) with ESMTP id u1H6jLna017171
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL) for <grub-devel@gnu.org>; Wed, 17 Feb 2016 06:45:21 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u1H6jKXV014955
	for <grub-devel@gnu.org>; Wed, 17 Feb 2016 06:45:21 GMT
Received: from [192.168.2.109] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 16 Feb 2016 22:45:20 -0800
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=windows-1251
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
Message-Id: <A0351DB6-8A26-44EA-AB77-C3C43AED0719@oracle.com>
Date: Tue, 16 Feb 2016 22:45:17 -0800
References: <1455563481-87543-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0X3aN0=12Zyx_NTCbFGKLbJPwo54Bg4sQeSTh8XieDz-g@mail.gmail.com>
	<A929A9FD-A74B-4EE8-B1E4-FE4050FAC19B@oracle.com>
	<56C3E7EB.7080606@gmail.com>
In-Reply-To: <56C3E7EB.7080606@gmail.com>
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
X-List-Received-Date: Wed, 17 Feb 2016 06:45:28 -0000



> On Feb 16, 2016, at 7:24 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:=

>=20
> 17.02.2016 05:02, Eric Snowberg =EF=E8=F8=E5=F2:
>>=20
>>> On Feb 16, 2016, at 1:16 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
>>>=20
>>> On Mon, Feb 15, 2016 at 10:11 PM, Eric Snowberg
>>> <eric.snowberg@oracle.com> wrote:
>>>> Fix the open firmware path property for sun4v SPARC systems. These
>>>> platforms do not have a /sas/ within their path.  Over time
>>>> different OF addressing schemes have been supported. There
>>>> is no generic addressing scheme that works across every HBA.
>>>>=20
>>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>>>> ---
>>>> grub-core/osdep/linux/ofpath.c |  192 +++++++++++++++++++++++++++++++++=
++++++-
>>>> 1 files changed, 190 insertions(+), 2 deletions(-)
>>>>=20
>>>> diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/ofp=
ath.c
>>>> index a79682a..de51c57 100644
>>>> --- a/grub-core/osdep/linux/ofpath.c
>>>> +++ b/grub-core/osdep/linux/ofpath.c
>>> ...
>>>> @@ -444,6 +525,111 @@ of_path_of_scsi(const char *sys_devname __attribu=
te__((unused)), const char *dev
>>>>    }
>>>>  else
>>>>    {
>>>> +#ifdef __sparc__
>>>> +      int vendor =3D 0, device_id =3D 0;
>>>> +      check_hba_identifiers(sysfs_path, &vendor, &device_id);
>>>> +
>>>> +      if (vendor =3D=3D 0x1000) /* LSI Logic Vendor ID */
>>>> +        {
>>>> +           /* Over time different OF addressing schemes have been supp=
orted */
>>>> +           /* There is no generic addressing scheme that works across *=
/
>>>> +           /* every HBA */
>>>> +          switch (device_id)
>>>> +            {
>>>> +            case 0x30: /* Rhea, Jasper 320, LSI53C1020/1030 */
>>>> +            case 0x50: /* SAS-1068E                         */
>>>> +            case 0x56: /* SAS-1064E                         */
>>>> +            case 0x58: /* Pandora SAS-1068E                 */
>>>> +            case 0x5d: /* Aspen, Invader, LSI SAS-3108      */
>>>> +            case 0x79: /* Niwot, SAS 2108                   */
>>>=20
>>> That really does not scale. Can we enumerate device aliases and take
>>> diskN and cdromN? So that we do not need to duplicate OBP logic?
>>=20
>> Do you have an idea in mind on how to do this differently to make it scal=
e better?  This patch will default to the old disk@N for unknown HBAs.  I ag=
ree it doesn=92t scale that well, but new HBAs for SPARC with OF support don=
't come out that often.=20
>>=20
>> Before this patch, there isn=92t a single SAS HBA that is enumerated corr=
ectly on SPARC.  I went back 10 years and believe I have added every HBA wit=
h OF support.  This isn=92t duplicating OBP logic.  The final part of the de=
vice path is vendor specific.  OBP does not control that part of the path, i=
t just uses it.  Unfortunately there isn=92t a standard. This code only gets=
 run during setup/install (not boot) to return the path for OBP to use.
>>=20
>> You mentioned cdroms being enumerated with cdromN.  I believe that type o=
f enumeration stopped with IDE drives.  A USB cdrom would be enumerated some=
thing like this:
>>=20
>> /pci@308/pci@1/usb@0/hub@1/storage@1/disk@0
>>=20
>> So the function that runs during boot: check_string_removable does not id=
entify the cdrom properly.
>>=20
>> I=92m open to making any changes to this patch if you have some ideas in m=
ind. I tried to base it off of what was already in ofpath.c and I have some f=
ollow on patches coming the rely on this path being correct.
>=20
> I mean to read device aliases created by OBP (those displayed by
> devalias OBP command).
>=20
> disk0 /pci@308/pci@1/usb@0/hub@1/storage@1/disk@0

  Devaliases are not guaranteed to be there for all devices.  It is highly d=
ependent on the system vendor to create them and we certainly have systems w=
ith disk drives that have no aliases.

  --S



> ...
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

