Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dKnn1-0000Ch-QQ
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2017 11:31:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1dKnmz-0000CS-IE
	for grub-devel@gnu.org; Tue, 13 Jun 2017 11:31:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1dKnmu-0004CS-LS
	for grub-devel@gnu.org; Tue, 13 Jun 2017 11:31:29 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:43379)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1dKnmu-0004Bn-Ag
	for grub-devel@gnu.org; Tue, 13 Jun 2017 11:31:24 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v5DFVJsp002307
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 13 Jun 2017 15:31:20 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v5DFVJQ0022936
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 13 Jun 2017 15:31:19 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id v5DFVH87004167;
	Tue, 13 Jun 2017 15:31:18 GMT
Received: from dhcp-amer-vpn-adc-anyconnect-10-154-180-14.vpn.oracle.com
	(/10.154.180.14) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 13 Jun 2017 08:31:17 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] parser: Remove escape from the state transitions
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20170613125913.GF4441@olila.local.net-space.pl>
Date: Tue, 13 Jun 2017 09:31:15 -0600
Cc: arvidjaar@gmail.com, alexander.burmashev@oracle.com,
	"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <905F6D5D-8F42-41BD-B9E9-6563919B2880@oracle.com>
References: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
	<20170602104121.GI19333@olila.local.net-space.pl>
	<EEF3A6F7-DB71-4EE2-828F-D451260C77C6@oracle.com>
	<20170607192331.GH711@olila.local.net-space.pl>
	<026D638D-7E2A-4C74-BF4E-6201897E0C08@oracle.com>
	<20170607213657.GI711@olila.local.net-space.pl>
	<37A8B0CB-420C-4811-9B41-6099E65021A2@oracle.com>
	<20170613125913.GF4441@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Tue, 13 Jun 2017 15:31:30 -0000


> On Jun 13, 2017, at 6:59 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Wed, Jun 07, 2017 at 03:43:34PM -0600, Eric Snowberg wrote:
>>=20
>>> On Jun 7, 2017, at 3:36 PM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>>>=20
>>> On Wed, Jun 07, 2017 at 02:48:04PM -0600, Eric Snowberg wrote:
>>>>> On Jun 7, 2017, at 1:23 PM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>>>>> On Mon, Jun 05, 2017 at 08:29:47AM -0600, Eric Snowberg wrote:
>>>>>>> On Jun 2, 2017, at 4:41 AM, Daniel Kiper =
<daniel.kiper@oracle.com> wrote:
>>>>>>> On Tue, May 30, 2017 at 04:07:52PM -0600, Eric Snowberg wrote:
>>>>>>>> Remove GRUB_PARSER_STATE_ESC with state GRUB_PARSER_STATE_TEXT =
from
>>>>>>>> the list of not allowed characters.
>>>>>>>>=20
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
>>>>>>>>=20
>>>>>>>> The hint above is not correct.  It should be:
>>>>>>>>=20
>>>>>>>> hint: ieee1275//pci@306/pci@1/LSI\,mrsas@0/disk@0:a
>>>>>>>>=20
>>>>>>>> Later on, when it tries to use this disk, it incorrectly =
truncates
>>>>>>>> the device name since the comma isn=E2=80=99t escaped and tries =
to do the
>>>>>>>> grub_disk_open with ieee1275//pci@306/pci@1/LSI.
>>>>>>>>=20
>>>>>>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>>>>>>>> ---
>>>>>>>> grub-core/kern/parser.c |    1 -
>>>>>>>> 1 files changed, 0 insertions(+), 1 deletions(-)
>>>>>>>>=20
>>>>>>>> diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
>>>>>>>> index 78175aa..be88baa 100644
>>>>>>>> --- a/grub-core/kern/parser.c
>>>>>>>> +++ b/grub-core/kern/parser.c
>>>>>>>> @@ -30,7 +30,6 @@ static struct grub_parser_state_transition =
state_transitions[] =3D {
>>>>>>>> {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_QUOTE, '\'', 0},
>>>>>>>> {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_DQUOTE, '\"', 0},
>>>>>>>> {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_VAR, '$', 0},
>>>>>>>> -  {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_ESC, '\\', 0},
>>>>>>>=20
>>>>>>> I have a feeling that this way you break parser for everybody.
>>>>>>=20
>>>>>> Can you explain what would break on other platforms with this =
change?
>>>>>=20
>>>>> After your patch embedded config is parsed incorrectly, e.g. "set =
a=3D\f"
>>>>> sets $a to "\f" instead of "f=E2=80=9D.
>>>>=20
>>>> That is a useful config?
>>>=20
>>> Sorry, I do not understand the question.
>>>=20
>>>>>>> Could you explain why it is valid for all?
>>>>>>=20
>>>>>> Any platform containing a device with a comma in it would have =
the
>>>>>> problem I identified above.
>>>>>=20
>>>>> So, I think that you should store unescaped strings in core.img if =
it is required.
>>>>=20
>>>> Throughout GRUB a comma is escaped unless it is before a partition =
number.
>>>> If I store it unescaped in the core.img I would still have the same =
problem
>>>> above when going into grub_disk_open.
>=20
> Hmmm... Does it (un)escape paths?

My patch does not unescape paths, it leaves them alone.  I think there =
is some confusion here.  The example you provided above is currently =
broken in the upstream code.  You would need this patch to get the =
result you requested.

before patch:
=E2=80=9Cset a=3D\f=E2=80=9D sets $a to =E2=80=98f'

after patch:
=E2=80=9Cset a=3D\f=E2=80=9D sets $a to =E2=80=98\f'


>=20
>>> I understand that this can be a problem for you and I am happy that =
you wish
>>> to fix it. However, I do not accept breakage of the parser as a =
solution for
>>> this problem. At least in such form (by the way, even if we assume =
that patch
>>> is correct it seems to me incomplete after closer look). Sorry. So, =
I am looking
>>> forward for another patch(es) which properly fixes the issue.
>>=20
>> Could you provide a recommendation on how to fix it then?
>=20
> I think that we should store and use everywhere if possible unescaped
> texts. Escaped versions should be used only if required, e.g. if we
> pass something to a shell. On the other hand if we get as an input
> escaped form we should unsecape it immediately. This way we avoid
> a lot of problems coming from mixing escaped and unescaped forms
> in various places.

But this isn=E2=80=99t the way GRUB was designed:

grub-core/kern/disk.c

/* Return the location of the first ',', if any, which is not
   escaped by a '\'.  */
static const char *
find_part_sep (const char *name)

There are many other places in the code that make this same assumption.  =
You want this changed now?  This will impact every platform.




