Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e2bu0-0001EL-VD
	for mharc-grub-devel@gnu.org; Thu, 12 Oct 2017 07:43:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47344)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1e2bty-0001Cu-3N
	for grub-devel@gnu.org; Thu, 12 Oct 2017 07:43:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1e2btv-0000pM-Fd
	for grub-devel@gnu.org; Thu, 12 Oct 2017 07:43:46 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:17842)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1e2btv-0000od-6A
	for grub-devel@gnu.org; Thu, 12 Oct 2017 07:43:43 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v9CBhdOm024832
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 12 Oct 2017 11:43:39 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v9CBhdxN019286
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 12 Oct 2017 11:43:39 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v9CBhcT6011284;
	Thu, 12 Oct 2017 11:43:39 GMT
Received: from olila.local.net-space.pl (/10.175.197.32)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 12 Oct 2017 04:43:38 -0700
Date: Thu, 12 Oct 2017 13:43:34 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [PATCH] parser: Remove escape from the state transitions
Message-ID: <20171012114334.GT7593@olila.local.net-space.pl>
References: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
	<20171006144735.GB2075@router-fw-old.local.net-space.pl>
	<2118C79B-07C9-4C38-9BEF-99A9AFDF68DB@oracle.com>
	<20171009114819.GL4307@olila.local.net-space.pl>
	<28709149-26A7-47D9-AE0E-B7AA728E77FC@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <28709149-26A7-47D9-AE0E-B7AA728E77FC@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp1040.oracle.com id
	v9CBhdOm024832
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
X-List-Received-Date: Thu, 12 Oct 2017 11:43:47 -0000

On Mon, Oct 09, 2017 at 09:23:44AM -0600, Eric Snowberg wrote:
> > On Oct 9, 2017, at 5:48 AM, Daniel Kiper <daniel.kiper@oracle.com> wr=
ote:
> > On Fri, Oct 06, 2017 at 09:37:54AM -0600, Eric Snowberg wrote:
> >>> On Oct 6, 2017, at 8:47 AM, Daniel Kiper <dkiper@net-space.pl> wrot=
e:
> >>> On Tue, May 30, 2017 at 04:07:52PM -0600, Eric Snowberg wrote:
> >>>> Remove GRUB_PARSER_STATE_ESC with state GRUB_PARSER_STATE_TEXT fro=
m
> >>>> the list of not allowed characters.
> >>>
> >>> Once again, NACK for this patch. I explained why earlier but...
> >>>
> >>>> This fixes a problem where a properly escaped comma is in the disk=
 path.
> >>>>
> >>>> For example: /pci@306/pci@1/LSI,mrsas@0/disk@0:a
> >>>>
> >>>> During grub install, the search.fs_uuid is correctly stored in the
> >>>> core.img.
> >>>>
> >>>> As seen here:
> >>>>
> >>>> 001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  search.fs_uuid 9
> >>>> 001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  dba7c36-d1d2-4ac
> >>>> 001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  d-a507-064a24b58
> >>>> 001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root ieee127
> >>>> 001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  5//pci@306/pci@1
> >>>> 001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  /LSI\,mrsas@0/di
> >>>> 001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set pref
> >>>> 001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  ix=3D($root)'/gr=
ub
> >>>> 001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  2'..............
> >>>> 001e410: 2f67 7275 6232 0000                      /grub2..
> >>>>
> >>>> Before this change the following args would be sent to
> >>>> grub_cmd_do_search:
> >>>>
> >>>> key: 9dba7c36-d1d2-4acd-a507-064a24b586f4
> >>>> var: root
> >>>> hint: ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a
> >>>
> >>> ...because hint should be quoted in core.img using double quotes or=
 even single quotes...
> >>> Or every control char should be escaped. Normal shell rules apply h=
ere.
> >>
> >> Hints are written during the install into the core.img. Once the sys=
tem
> >> boots, the parser is used to retrieve information from the core.img.
> >> Currently the parser will strip double quotes, single quotes and esc=
apes.
> >> So I don=E2=80=99t understand how you recommend fixing this then.
> >
> > Could you send me or point a script which creates embedded config for=
 you?
>
> There is no script.
>
> As I explained in the patch.  If your boot device name has a comma, whi=
ch
> it does with a Megaraid, you can not boot GRUB.
>
> Install as follows:
>
> $ grub-install =E2=80=94force /dev/sda1
>
> By default it creates a core.img with what I provided in the git commen=
t:
>
> 001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  search.fs_uuid 9
> 001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  dba7c36-d1d2-4ac
> 001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  d-a507-064a24b58
> 001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root ieee127
> 001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  5//pci@306/pci@1
> 001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  /LSI\,mrsas@0/di
> 001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set pref
> 001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  ix=3D($root)'/grub
> 001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  2'..............
> 001e410: 2f67 7275 6232 0000                      /grub2..
>
> As you can see, everything is escaped as GRUB expects.
>
> Now during boot, the parser is used.  Without my patch, it will strip t=
he \,.

AIUI you mean it strips '\'. If yes then it is correct behavior. And it
should stay as is. If you wish to leave '\' you have to quote hint.
Hence probably you have to fiddle with grub-install code or whatever
creates the hint. Or the hint consumer code to properly consume ',' alone.

> So it changes the hint from:
>
> ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a
> to
> ieee1275//pci@306/pci@1/LSI\,mrsas@0/disk@0:a
>
> Later on, when it tries to use this disk, it incorrectly truncates
> the device name since the comma isn=E2=80=99t escaped and tries to do t=
he
> grub_disk_open with ieee1275//pci@306/pci@1/LSI.

I am not sure who strips everything after the ','. Whoever it is it is
not the parser for sure. There is a chance that you should look for
problem here.

Daniel

