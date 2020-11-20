Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kgFH3-0006kt-1A
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2020 17:53:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33858)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.snowberg@oracle.com>)
 id 1kgFH1-0006kk-Vx
 for grub-devel@gnu.org; Fri, 20 Nov 2020 17:53:00 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:44748)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.snowberg@oracle.com>)
 id 1kgFGz-000507-CT
 for grub-devel@gnu.org; Fri, 20 Nov 2020 17:52:59 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 0AKMiCAH153555;
 Fri, 20 Nov 2020 22:52:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=content-type :
 mime-version : subject : from : in-reply-to : date : cc :
 content-transfer-encoding : message-id : references : to;
 s=corp-2020-01-29; bh=8XBTQBPFtrlLBaE05lDw1gbocchVhRSiw4JwplPZLqw=;
 b=gyr+Pi162QtmZFubXIV6/oPeH6GvqCeEi9wmOFBToYzbuGcUv7uX7MpxVCfBJnb8mAGh
 MR8o2BVECWTgHNA+zFZ7kYiRnECuFBZdSjkaXQPHFzVUVfcnIkFQXi0ME93nOjC5D9ou
 lmbcKCLlMwIrPay+oAOXDPeBuukQVhysYhOF94yVZpv05qZZeJgr/n7TagVtCPNRfpn0
 FIlEHUnCyg12GR/28KQuiVB1qmyZ0bcgmHEfiBWGJg2Au+XcxmtucCLZ7/tzxeyenw76
 KAlL3dj866J7BolGQK+prMdKzHjouFQxr3T/henICT0eXroBj81DptzfvEMxsM7oh3U4 BQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 34t7vnmv9h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Fri, 20 Nov 2020 22:52:50 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 0AKMigh9085236;
 Fri, 20 Nov 2020 22:52:50 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by userp3030.oracle.com with ESMTP id 34ts6267pj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Nov 2020 22:52:50 +0000
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 0AKMqn02023590;
 Fri, 20 Nov 2020 22:52:49 GMT
Received: from dhcp-10-65-129-141.vpn.oracle.com (/10.65.129.141)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 20 Nov 2020 14:52:49 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [RFC] ieee1275: Avoiding many unnecessary open/close
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <c07b5bcb716e3452726eb27bdf8d9a3f@linux.vnet.ibm.com>
Date: Fri, 20 Nov 2020 15:52:47 -0700
Cc: diegodo <diegodo@linux.vnet.ibm.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <B2792B0E-AA7C-45FD-BE69-49ECFA2E95C6@oracle.com>
References: <d96a9f91e68155c2510d29c5efa944b5@linux.vnet.ibm.com>
 <14A57B2B-5ED1-4B65-A10E-3C41725C3BDC@oracle.com>
 <c07b5bcb716e3452726eb27bdf8d9a3f@linux.vnet.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9811
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 spamscore=0 phishscore=0
 suspectscore=1 mlxscore=0 malwarescore=0 bulkscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2011200149
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9811
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=1
 malwarescore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 adultscore=0 mlxscore=0 priorityscore=1501 phishscore=0 clxscore=1011
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2011200149
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=eric.snowberg@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Fri, 20 Nov 2020 22:53:00 -0000


> On Nov 16, 2020, at 10:29 AM, diegodo <diegodo@linux.vnet.ibm.com> =
wrote:
>=20
> On 2020-09-24 20:58, Eric Snowberg wrote:
>>> On Sep 24, 2020, at 11:11 AM, diegodo <diegodo@linux.vnet.ibm.com> =
wrote:
>>> Hi,
>>> we are facing some performance issues with ieee1275 platform =
(ppc64le architecture to be more specific) and I would like to suggest a =
couple of changes to try to avoid them.
>>> Sometimes the system can take more than 10 minutes to boot (in fact, =
it can takes more than 30 and 40 minutes in some cases). =46rom my =
investigations, I noticied the following points:
>>> 1. Some types of storage devices (NVMe, Fibre Channel, ...) can have =
a long time for shutdown notification. Our investigation here showed us =
this shutdown increase with the size of the storage. For example, 6.4TB =
NVMe can takes something like 7 seconds just to issue a shutdown =
notification.
>>> 2. The grub calls a lot for OPEN/READ/CLOSE for each device. I ran =
some tests with just one disk (NVMe 6.4TB) and found that, even with one =
disk, grub call the OPEN/CLOSE functions more than 60 times. Considering =
the opening time of the device something like 1.5 seconds, we have =
almost 9 minutes just opening and closing the disk.
>>> I did some changes in the code and the time during the boot dropped =
drastically - from 492s to only 15s.
>>> The idea is to handle the _actual close_ while _opening_ the disk. =
So, during the _grub_ofdisk_open_ function, we check if the requested =
disk is the same as the already opened and close the previous one if we =
are dealing with a different disk. Yet, I removed the OPEN/CLOSE calls =
inside the _grub_ofdisk_get_block_size_ function and let it just =
checking for the block size.
>>> What are your suggestions? Is there a better way to handle this? I =
really appreciate your help here.
>> I ran into the same issue with the ieee1275 platform on SPARC when =
using
>> ofdisk. It would take 20+ minutes to get to the GRUB menu.  I found =
the same
>> problem, open and close can take a long time and upper level grub =
code would
>> issue hundreds of them. I ended up writing obdisk.c. Within it, each =
disk is
>> only opened once. I tried to make it as generic as possible. You =
might consider
>> moving from ofdisk to obdisk.  If you did, ppc64le device specific =
code would
>> need to be included in iterate_devtree.
>> It also includes new features not found in ofdisk, such as hot-plug =
support and
>> the ability to find disks that don=E2=80=99t have a device alias.
>>> Thanks
>>> ---
>>> grub-core/disk/ieee1275/ofdisk.c | 63 =
+++++++++++++++++---------------
>>> 1 file changed, 34 insertions(+), 29 deletions(-)
>>> diff --git a/grub-core/disk/ieee1275/ofdisk.c =
b/grub-core/disk/ieee1275/ofdisk.c
>>> index d887d4b..d0ee4ae 100644
>>> --- a/grub-core/disk/ieee1275/ofdisk.c
>>> +++ b/grub-core/disk/ieee1275/ofdisk.c
>>> @@ -44,7 +44,7 @@ struct ofdisk_hash_ent
>>> };
>>> static grub_err_t
>>> -grub_ofdisk_get_block_size (const char *device, grub_uint32_t =
*block_size,
>>> +grub_ofdisk_get_block_size (grub_uint32_t *block_size,
>>> 			    struct ofdisk_hash_ent *op);
>>> #define OFDISK_HASH_SZ	8
>>> @@ -461,6 +461,7 @@ grub_ofdisk_open (const char *name, grub_disk_t =
disk)
>>>  grub_ssize_t actual;
>>>  grub_uint32_t block_size =3D 0;
>>>  grub_err_t err;
>>> +  struct ofdisk_hash_ent *op;
>>>  if (grub_strncmp (name, "ieee1275/", sizeof ("ieee1275/") - 1) !=3D =
0)
>>>      return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
>>> @@ -471,6 +472,34 @@ grub_ofdisk_open (const char *name, grub_disk_t =
disk)
>>>  grub_dprintf ("disk", "Opening `%s'.\n", devpath);
>>> +  op =3D ofdisk_hash_find (devpath);
>>> +  if (!op)
>>> +    op =3D ofdisk_hash_add (devpath, NULL);
>>> +  if (!op)
>>> +    {
>>> +      grub_free (devpath);
>>> +      return grub_errno;
>>> +    }
>>> +
>>> +  /* Check if the call to open is the same to the last disk already =
opened */
>>> +  if (last_devpath && !grub_strcmp(op->open_path,last_devpath))
>>> +  {
>>> +      goto finish;
>>> +  }
>>> +
>>> + /* If not, we need to close the previous disk and open the new one =
*/
>>> +  else {
>>> +    if (last_ihandle){
>>> +        grub_ieee1275_close (last_ihandle);
>>> +    }
>>> +    last_ihandle =3D 0;
>>> +    last_devpath =3D NULL;
>>> +
>>> +    grub_ieee1275_open (op->open_path, &last_ihandle);
>>> +    if (! last_ihandle)
>>> +      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open =
device");
>>> +  }
>>> +
>>>  if (grub_ieee1275_finddevice (devpath, &dev))
>>>    {
>>>      grub_free (devpath);
>>> @@ -491,25 +520,18 @@ grub_ofdisk_open (const char *name, =
grub_disk_t disk)
>>>      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "not a block =
device");
>>>    }
>>> +
>>> +  finish:
>>>  /* XXX: There is no property to read the number of blocks.  There
>>>     should be a property `#blocks', but it is not there.  Perhaps it
>>>     is possible to use seek for this.  */
>>>  disk->total_sectors =3D GRUB_DISK_SIZE_UNKNOWN;
>>>  {
>>> -    struct ofdisk_hash_ent *op;
>>> -    op =3D ofdisk_hash_find (devpath);
>>> -    if (!op)
>>> -      op =3D ofdisk_hash_add (devpath, NULL);
>>> -    if (!op)
>>> -      {
>>> -        grub_free (devpath);
>>> -        return grub_errno;
>>> -      }
>>>    disk->id =3D (unsigned long) op;
>>>    disk->data =3D op->open_path;
>>> -    err =3D grub_ofdisk_get_block_size (devpath, &block_size, op);
>>> +    err =3D grub_ofdisk_get_block_size (&block_size, op);
>>>    if (err)
>>>      {
>>>        grub_free (devpath);
>>> @@ -532,13 +554,6 @@ grub_ofdisk_open (const char *name, grub_disk_t =
disk)
>>> static void
>>> grub_ofdisk_close (grub_disk_t disk)
>>> {
>>> -  if (disk->data =3D=3D last_devpath)
>>> -    {
>>> -      if (last_ihandle)
>>> -	grub_ieee1275_close (last_ihandle);
>>> -      last_ihandle =3D 0;
>>> -      last_devpath =3D NULL;
>>> -    }
>>>  disk->data =3D 0;
>>> }
>>> @@ -685,7 +700,7 @@ grub_ofdisk_init (void)
>>> }
>>> static grub_err_t
>>> -grub_ofdisk_get_block_size (const char *device, grub_uint32_t =
*block_size,
>>> +grub_ofdisk_get_block_size (grub_uint32_t *block_size,
>>> 			    struct ofdisk_hash_ent *op)
>>> {
>>>  struct size_args_ieee1275
>>> @@ -698,16 +713,6 @@ grub_ofdisk_get_block_size (const char *device, =
grub_uint32_t *block_size,
>>>      grub_ieee1275_cell_t size2;
>>>    } args_ieee1275;
>>> -  if (last_ihandle)
>>> -    grub_ieee1275_close (last_ihandle);
>>> -
>>> -  last_ihandle =3D 0;
>>> -  last_devpath =3D NULL;
>>> -
>>> -  grub_ieee1275_open (device, &last_ihandle);
>>> -  if (! last_ihandle)
>>> -    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open =
device");
>>> -
>>>  *block_size =3D 0;
>>>  if (op->block_size_fails >=3D 2)
>>> --
>>> 2.21.3
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> Thanks for the help here Eric and good job on writing this new module.
>=20
> Well, I'm still considering this patch because:
>=20
> 1. We are facing some problems with powerpc and it seems the code of =
ofdisk.c is somewhat bogus. IMO would be nice to have this code at least =
working well on community. It would help us almost instantly with our =
problems regarding grub on powerpc.
> 2. Although we are considering/discussing to switch to obdisk module, =
this will need an extra effort and time on writing specific code, =
testing, etc.
>=20
> =46rom our tests here with powerpc, this code is promising to solve =
many problems that we are currently facing.
>=20
> So, since we already have obdisk for SPARC, do you think it could be a =
problem to update this code as suggested in the patch?
>=20

Years ago I tried submitting a patch very similar to yours [1].  The=20
response I got back from the maintainers was there was concern it may=20
impact some of the other ieee1275 platforms.  I didn=E2=80=99t have the =
resources=20
to test them all.  Personally I don=E2=80=99t see how anyone can use =
ofdisk.  It=20
contains a terrible dangling pointer bug that prevented me from adding =
any
new code [2].


1. https://lists.gnu.org/archive/html/grub-devel/2016-06/msg00038.html
2. https://lists.gnu.org/archive/html/grub-devel/2016-06/msg00035.html




