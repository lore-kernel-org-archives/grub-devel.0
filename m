Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e4Z39-0008Af-El
	for mharc-grub-devel@gnu.org; Tue, 17 Oct 2017 17:05:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34534)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e4Z34-00086y-Cz
	for grub-devel@gnu.org; Tue, 17 Oct 2017 17:05:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e4Z30-0005z8-58
	for grub-devel@gnu.org; Tue, 17 Oct 2017 17:05:14 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:35194)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1e4Z2z-0005vR-SK
	for grub-devel@gnu.org; Tue, 17 Oct 2017 17:05:10 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v9HL55Xv031215
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 17 Oct 2017 21:05:05 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v9HL54Jq014568
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 17 Oct 2017 21:05:04 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v9HL53kf006051;
	Tue, 17 Oct 2017 21:05:03 GMT
Received: from dhcp-amer-vpn-adc-anyconnect-10-154-137-135.vpn.oracle.com
	(/10.154.137.135) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 17 Oct 2017 14:05:03 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] parser: Remove escape from the state transitions
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171017125345.GS7593@olila.local.net-space.pl>
Date: Tue, 17 Oct 2017 15:05:02 -0600
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <FCC8687E-0872-4820-B672-A6DB8CF94D8C@oracle.com>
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
	<20171017125345.GS7593@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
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
X-List-Received-Date: Tue, 17 Oct 2017 21:05:18 -0000


> On Oct 17, 2017, at 6:53 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Mon, Oct 16, 2017 at 02:04:17PM -0600, Eric Snowberg wrote:
>>> On Oct 16, 2017, at 2:44 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> [...]
>=20
>>> I am a bit surprised that you are not able to quote a string but I =
will
>>> give you some examples:
>>>=20
>>> "/pci@306/pci@1/LSI\,mrsas@0/disk@0\,0"
>>> '/pci@306/pci@1/LSI\,mrsas@0/disk@0\,0=E2=80=99
>>> /pci@306/pci@1/LSI\\,mrsas@0/disk@0\\,0
>>=20
>> I just tried all three combinations above, none of which worked.
>> All failed within the disk open during boot.
>=20
> Really??? Have you tried __EXACTLY__ those listed above? At least
> one should work. Try them with echo command. In all cases you should
> see on the console: /pci@306/pci@1/LSI\,mrsas@0/disk@0\,0
> No more no less.

AFAIU the search.fs_uuid doesn=E2=80=99t show up in the console.  The =
console comes up too late in the boot. It is embedded into the core.img. =
  I verified they were quoted as you stated above with hexdump. I did =
need to add the necessary ieee1275/ in front of the disk name so they =
get routed to the correct driver. The open failed for each case.  =
Something is transforming them that I haven=E2=80=99t found yet.

I started looking at just having grub-install embed something like =
(,gpt1)/grub instead of using the uuid by default.  We could then pick =
up the disk name from OBPs /chosen/bootpath instead.

>=20
>> I=E2=80=99m moving on with my other patches now. If I get time in the =
future
>> I=E2=80=99ll look at solving this a different way.  But for the =
moment, trying
>> to boot with search.fs_uuid does not work if a disk contains a comma.
>=20
> If you __REALLY__ tried strings listed above they should work. If they =
do
> not then it means that search.fs_uuid further process hint somehow. =
Then
> probably it is a bug and should be fixed.
>=20

I agree, one of many on SPARC.


