Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e31LF-0005bU-Oo
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2017 10:53:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47962)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e31LB-0005bC-VI
	for grub-devel@gnu.org; Fri, 13 Oct 2017 10:53:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e31L8-0004WC-Pf
	for grub-devel@gnu.org; Fri, 13 Oct 2017 10:53:33 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:22027)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1e31L8-0004MP-Fp
	for grub-devel@gnu.org; Fri, 13 Oct 2017 10:53:30 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v9DErQ1U006418
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 13 Oct 2017 14:53:26 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v9DErQVG012715
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 13 Oct 2017 14:53:26 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v9DErQVd016083;
	Fri, 13 Oct 2017 14:53:26 GMT
Received: from dhcp-amer-vpn-adc-anyconnect-10-154-151-223.vpn.oracle.com
	(/10.154.151.223) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 13 Oct 2017 07:53:25 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] parser: Remove escape from the state transitions
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171013093657.GC7593@olila.local.net-space.pl>
Date: Fri, 13 Oct 2017 08:53:23 -0600
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <7A17621E-0B35-44B4-A71F-1522848AE445@oracle.com>
References: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
	<20171006144735.GB2075@router-fw-old.local.net-space.pl>
	<2118C79B-07C9-4C38-9BEF-99A9AFDF68DB@oracle.com>
	<20171009114819.GL4307@olila.local.net-space.pl>
	<28709149-26A7-47D9-AE0E-B7AA728E77FC@oracle.com>
	<20171012114334.GT7593@olila.local.net-space.pl>
	<3ADCC89C-9FE6-47E3-BD78-2EEDC96454C8@oracle.com>
	<20171013093657.GC7593@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Fri, 13 Oct 2017 14:53:35 -0000


> On Oct 13, 2017, at 3:36 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Thu, Oct 12, 2017 at 08:38:51AM -0600, Eric Snowberg wrote:
>>> On Oct 12, 2017, at 5:43 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>>> On Mon, Oct 09, 2017 at 09:23:44AM -0600, Eric Snowberg wrote:
>>>>> On Oct 9, 2017, at 5:48 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>>>>> On Fri, Oct 06, 2017 at 09:37:54AM -0600, Eric Snowberg wrote:
>>>>>>> On Oct 6, 2017, at 8:47 AM, Daniel Kiper <dkiper@net-space.pl> =
wrote:
>>>>>>> On Tue, May 30, 2017 at 04:07:52PM -0600, Eric Snowberg wrote:
>>>>>>>> Remove GRUB_PARSER_STATE_ESC with state GRUB_PARSER_STATE_TEXT =
from
>>>>>>>> the list of not allowed characters.
>>>>>>>=20
>>>>>>> Once again, NACK for this patch. I explained why earlier but...
>>>>>>>=20
>>>>>>>> This fixes a problem where a properly escaped comma is in the =
disk path.
>>>>>>>>=20
>>>>>>>> For example: /pci@306/pci@1/LSI,mrsas@0/disk@0:a
>>>>>>>>=20
>>>>>>>> During grub install, the search.fs_uuid is correctly stored in =
the
>>>>>>>> core.img.
>>>>>>>>=20
>>>>>>>> As seen here:
>>>>>>>>=20
>>>>>>>> 001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  =
search.fs_uuid 9
>>>>>>>> 001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  =
dba7c36-d1d2-4ac
>>>>>>>> 001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  =
d-a507-064a24b58
>>>>>>>> 001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root =
ieee127
>>>>>>>> 001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  =
5//pci@306/pci@1
>>>>>>>> 001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  =
/LSI\,mrsas@0/di
>>>>>>>> 001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set =
pref
>>>>>>>> 001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  =
ix=3D($root)'/grub
>>>>>>>> 001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  =
2'..............
>>>>>>>> 001e410: 2f67 7275 6232 0000                      /grub2..
>>>>>>>>=20
>>>>>>>> Before this change the following args would be sent to
>>>>>>>> grub_cmd_do_search:
>>>>>>>>=20
>>>>>>>> key: 9dba7c36-d1d2-4acd-a507-064a24b586f4
>>>>>>>> var: root
>>>>>>>> hint: ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a
>>>>>>>=20
>>>>>>> ...because hint should be quoted in core.img using double quotes =
or even single quotes...
>>>>>>> Or every control char should be escaped. Normal shell rules =
apply here.
>>>>>>=20
>>>>>> Hints are written during the install into the core.img. Once the =
system
>>>>>> boots, the parser is used to retrieve information from the =
core.img.
>>>>>> Currently the parser will strip double quotes, single quotes and =
escapes.
>>>>>> So I don=E2=80=99t understand how you recommend fixing this then.
>>>>>=20
>>>>> Could you send me or point a script which creates embedded config =
for you?
>>>>=20
>>>> There is no script.
>>>>=20
>>>> As I explained in the patch.  If your boot device name has a comma, =
which
>>>> it does with a Megaraid, you can not boot GRUB.
>>>>=20
>>>> Install as follows:
>>>>=20
>>>> $ grub-install =E2=80=94force /dev/sda1
>>>>=20
>>>> By default it creates a core.img with what I provided in the git =
comment:
>>>>=20
>>>> 001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  search.fs_uuid 9
>>>> 001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  dba7c36-d1d2-4ac
>>>> 001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  d-a507-064a24b58
>>>> 001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root ieee127
>>>> 001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  5//pci@306/pci@1
>>>> 001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  /LSI\,mrsas@0/di
>>>> 001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set pref
>>>> 001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  ix=3D($root)'/grub
>>>> 001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  2'..............
>>>> 001e410: 2f67 7275 6232 0000                      /grub2..
>>>>=20
>>>> As you can see, everything is escaped as GRUB expects.
>>>>=20
>>>> Now during boot, the parser is used.  Without my patch, it will =
strip the \,.
>>>=20
>>> AIUI you mean it strips '\'. If yes then it is correct behavior. And =
it
>>> should stay as is. If you wish to leave '\' you have to quote hint.
>>> Hence probably you have to fiddle with grub-install code or whatever
>>> creates the hint.Or the hint consumer code to properly consume ',' =
alone.
>>>=20
>>>> So it changes the hint from:
>>>>=20
>>>> ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a
>>>> to
>>>> ieee1275//pci@306/pci@1/LSI\,mrsas@0/disk@0:a
>>>>=20
>>>> Later on, when it tries to use this disk, it incorrectly truncates
>>>> the device name since the comma isn=E2=80=99t escaped and tries to =
do the
>>>> grub_disk_open with ieee1275//pci@306/pci@1/LSI.
>>>=20
>>> I am not sure who strips everything after the ','. Whoever it is it =
is
>>> not the parser for sure. There is a chance that you should look for
>>> problem here.
>>=20
>> As I pointed out in the past, this is what strips everything after =
the
>> =E2=80=98,=E2=80=99 during boot. This is called after the parser has =
stripped the =E2=80=98\=E2=80=99.
>>=20
>> grub-core/kern/disk.c
>>=20
>> /* Return the location of the first ',', if any, which is not
>>  escaped by a '\'.  */
>> static const char *
>> find_part_sep (const char *name)
>>=20
>> Changing this would impact every platform. Also, it was my =
understanding
>> that disks were to follow this encoding style for commas.  Since it =
is
>> an easy way to find the disk partition. Your recommending this be =
changed now?
>> And you would approve such a patch?
>=20
> Nope, I told you that you should check where it happens. And if it is =
done by
> purpose then you should not touch it. And it looks that it is. So, as =
I told
> you earlier you have to quote the hint. Otherwise, '\' will be always =
stripped
> by the parser. This is its normal behavior if string is not quoted.
>=20


It seems like there are two parts of GRUB that are not compatible with =
one another if a disk name contains a comma.  There is a parser which =
strips the escaped commas and there is the base disk driver that expects =
them.

If you do not believe this is the case, please provide an example of how =
this disk can be quoted properly to work with both the parser and the =
disk driver during boot:

/pci@306/pci@1/LSI,mrsas@0/disk@0,0



