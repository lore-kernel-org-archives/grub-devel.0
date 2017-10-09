Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e1WXy-0004UN-92
	for mharc-grub-devel@gnu.org; Mon, 09 Oct 2017 07:48:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34410)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1e1WXw-0004UG-1L
	for grub-devel@gnu.org; Mon, 09 Oct 2017 07:48:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1e1WXs-00022r-Vr
	for grub-devel@gnu.org; Mon, 09 Oct 2017 07:48:32 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:43893)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1e1WXs-00022I-Mp
	for grub-devel@gnu.org; Mon, 09 Oct 2017 07:48:28 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v99BmOBo024076
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 9 Oct 2017 11:48:24 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v99BmOI6005906
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 9 Oct 2017 11:48:24 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v99BmNRo030719;
	Mon, 9 Oct 2017 11:48:23 GMT
Received: from olila.local.net-space.pl (/10.175.227.206)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 09 Oct 2017 04:48:23 -0700
Date: Mon, 9 Oct 2017 13:48:19 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com
Subject: Re: [PATCH] parser: Remove escape from the state transitions
Message-ID: <20171009114819.GL4307@olila.local.net-space.pl>
References: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
	<20171006144735.GB2075@router-fw-old.local.net-space.pl>
	<2118C79B-07C9-4C38-9BEF-99A9AFDF68DB@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2118C79B-07C9-4C38-9BEF-99A9AFDF68DB@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp1040.oracle.com id
	v99BmOBo024076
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
X-List-Received-Date: Mon, 09 Oct 2017 11:48:33 -0000

On Fri, Oct 06, 2017 at 09:37:54AM -0600, Eric Snowberg wrote:
> > On Oct 6, 2017, at 8:47 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Tue, May 30, 2017 at 04:07:52PM -0600, Eric Snowberg wrote:
> >> Remove GRUB_PARSER_STATE_ESC with state GRUB_PARSER_STATE_TEXT from
> >> the list of not allowed characters.
> >
> > Once again, NACK for this patch. I explained why earlier but...
> >
> >> This fixes a problem where a properly escaped comma is in the disk p=
ath.
> >>
> >> For example: /pci@306/pci@1/LSI,mrsas@0/disk@0:a
> >>
> >> During grub install, the search.fs_uuid is correctly stored in the
> >> core.img.
> >>
> >> As seen here:
> >>
> >> 001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  search.fs_uuid 9
> >> 001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  dba7c36-d1d2-4ac
> >> 001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  d-a507-064a24b58
> >> 001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root ieee127
> >> 001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  5//pci@306/pci@1
> >> 001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  /LSI\,mrsas@0/di
> >> 001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set pref
> >> 001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  ix=3D($root)'/grub
> >> 001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  2'..............
> >> 001e410: 2f67 7275 6232 0000                      /grub2..
> >>
> >> Before this change the following args would be sent to
> >> grub_cmd_do_search:
> >>
> >> key: 9dba7c36-d1d2-4acd-a507-064a24b586f4
> >> var: root
> >> hint: ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a
> >
> > ...because hint should be quoted in core.img using double quotes or e=
ven single quotes...
> > Or every control char should be escaped. Normal shell rules apply her=
e.
>
> Hints are written during the install into the core.img. Once the system
> boots, the parser is used to retrieve information from the core.img.
> Currently the parser will strip double quotes, single quotes and escape=
s.
> So I don=E2=80=99t understand how you recommend fixing this then.

Could you send me or point a script which creates embedded config for you=
?

Daniel

