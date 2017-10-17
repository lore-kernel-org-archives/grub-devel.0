Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e4RNm-0006aC-K5
	for mharc-grub-devel@gnu.org; Tue, 17 Oct 2017 08:54:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49041)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1e4RNe-0006Y8-VW
	for grub-devel@gnu.org; Tue, 17 Oct 2017 08:54:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1e4RNb-0001i2-UX
	for grub-devel@gnu.org; Tue, 17 Oct 2017 08:53:59 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:46219)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1e4RNb-0001hH-Mq
	for grub-devel@gnu.org; Tue, 17 Oct 2017 08:53:55 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v9HCrqGx028501
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 17 Oct 2017 12:53:52 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v9HCrqIL017504
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 17 Oct 2017 12:53:52 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v9HCrpcs030711;
	Tue, 17 Oct 2017 12:53:51 GMT
Received: from olila.local.net-space.pl (/10.175.205.25)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 17 Oct 2017 05:53:51 -0700
Date: Tue, 17 Oct 2017 14:53:45 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [PATCH] parser: Remove escape from the state transitions
Message-ID: <20171017125345.GS7593@olila.local.net-space.pl>
References: <20171006144735.GB2075@router-fw-old.local.net-space.pl>
	<2118C79B-07C9-4C38-9BEF-99A9AFDF68DB@oracle.com>
	<20171009114819.GL4307@olila.local.net-space.pl>
	<28709149-26A7-47D9-AE0E-B7AA728E77FC@oracle.com>
	<20171012114334.GT7593@olila.local.net-space.pl>
	<3ADCC89C-9FE6-47E3-BD78-2EEDC96454C8@oracle.com>
	<20171013093657.GC7593@olila.local.net-space.pl>
	<7A17621E-0B35-44B4-A71F-1522848AE445@oracle.com>
	<20171016084422.GL7593@olila.local.net-space.pl>
	<2A38D0B1-B549-41BE-B657-D7EEE9F85C20@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2A38D0B1-B549-41BE-B657-D7EEE9F85C20@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp1040.oracle.com id
	v9HCrqGx028501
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
X-List-Received-Date: Tue, 17 Oct 2017 12:54:05 -0000

On Mon, Oct 16, 2017 at 02:04:17PM -0600, Eric Snowberg wrote:
> > On Oct 16, 2017, at 2:44 AM, Daniel Kiper <daniel.kiper@oracle.com> w=
rote:

[...]

> > I am a bit surprised that you are not able to quote a string but I wi=
ll
> > give you some examples:
> >
> > "/pci@306/pci@1/LSI\,mrsas@0/disk@0\,0"
> > '/pci@306/pci@1/LSI\,mrsas@0/disk@0\,0=E2=80=99
> > /pci@306/pci@1/LSI\\,mrsas@0/disk@0\\,0
>
> I just tried all three combinations above, none of which worked.
> All failed within the disk open during boot.

Really??? Have you tried __EXACTLY__ those listed above? At least
one should work. Try them with echo command. In all cases you should
see on the console: /pci@306/pci@1/LSI\,mrsas@0/disk@0\,0
No more no less.

> I=E2=80=99m moving on with my other patches now. If I get time in the f=
uture
> I=E2=80=99ll look at solving this a different way.  But for the moment,=
 trying
> to boot with search.fs_uuid does not work if a disk contains a comma.

If you __REALLY__ tried strings listed above they should work. If they do
not then it means that search.fs_uuid further process hint somehow. Then
probably it is a bug and should be fixed.

Daniel

