Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c0BOk-00071S-Nl
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2016 13:56:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46364)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1c0BOi-000703-1z
	for grub-devel@gnu.org; Fri, 28 Oct 2016 13:56:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1c0BOf-00036B-0L
	for grub-devel@gnu.org; Fri, 28 Oct 2016 13:56:56 -0400
Received: from st13p35im-asmtp004.me.com ([17.164.199.67]:52631)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tsoome@me.com>) id 1c0BOe-00035p-Pq
	for grub-devel@gnu.org; Fri, 28 Oct 2016 13:56:52 -0400
Received: from process-dkim-sign-daemon.st13p35im-asmtp004.me.com by
	st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	id <0OFR00I00R0EJV00@st13p35im-asmtp004.me.com> for grub-devel@gnu.org;
	Fri, 28 Oct 2016 17:56:52 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=4d515a;
	t=1477677411; bh=KJMjN1K/mLPtvLYOJpiYcQGwJHolZbs8cZANbuqhSek=;
	h=From:Content-type:MIME-version:Subject:Date:To:Message-id;
	b=o3eMB5Qz2R3w4TDsOAdTQLEsj9FtBIymmkWEgge3C78m1jiMADRYDuhhcsfa8eKMx
	oGPVdzx/mKKwPkbIm03spllq4C8oRpVIth1oKKwladd0PmYfqke6qW7XGIb7w5gN10
	pky+UY0hqZf2JeSwQhbzmCCvGebmIsp4PbXZnqSoW5OtVD4zKj4d2EacTFP5VPKG65
	Jds7CdYzgNRVetgJBh5ePimZhqh18oQhQOqCgY7SJ73+NKcT1DShcQsCu1jdgDOIJJ
	51pHnveZCoCWemBE5rsXsNu9LvMFaTkXL3Eq7YWup7eFVWJY4nlzntluOuCAi73YS9
	VcuTrg3gUtxFw==
Received: from nazgul.lan (220-90-235-80.dyn.estpak.ee [80.235.90.220])
	by st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	with ESMTPSA id <0OFR000K5R6PL130@st13p35im-asmtp004.me.com> for
	grub-devel@gnu.org; Fri, 28 Oct 2016 17:56:51 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-10-28_11:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1034 suspectscore=2 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1603290000 definitions=main-1610280303
From: Toomas Soome <tsoome@me.com>
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: quoted-printable
MIME-version: 1.0 (Mac OS X Mail 10.1 \(3251\))
Subject: Re: [GRUB2 PATCH v6 0/4] multiboot2: Add two extensions
Date: Fri, 28 Oct 2016 20:56:49 +0300
References: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
	<20161027144359.GW24377@olila.local.net-space.pl>
	<6FBDE6E2-DA49-41D0-9278-137889A9401F@me.com>
	<5319B14D-004D-4A2B-86D9-8A512BFCA48D@oracle.com>
	<20161028164838.GA20569@router-fw-old.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-reply-to: <20161028164838.GA20569@router-fw-old.local.net-space.pl>
Message-id: <68D53C1E-A940-4F31-858E-9136A8E2254C@me.com>
X-Mailer: Apple Mail (2.3251)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 17.164.199.67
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
X-List-Received-Date: Fri, 28 Oct 2016 17:56:57 -0000


> On 28. okt 2016, at 19:48, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> On Thu, Oct 27, 2016 at 12:27:57PM -0700, Seth Goldberg wrote:
>>> On Oct 27, 2016, at 12:18 PM, Toomas Soome <tsoome@me.com> wrote:
>>>> On 27. okt 2016, at 17:43, Daniel Kiper <daniel.kiper@oracle.com =
<mailto:daniel.kiper@oracle.com>> wrote:
>>>> On Wed, Mar 30, 2016 at 05:06:15PM +0200, Daniel Kiper wrote:
>>>>> Hi,
>>>>>=20
>>>>> This patch series:
>>>>> - enables EFI boot services usage in loaded images
>>>>>   by multiboot2 protocol,
>>>>> - add support for multiboot2 protocol compatible
>>>>>   relocatable images.
>>>>=20
>>>> FYI, applied...
>>>>=20
>>>> Daniel
>>>>=20
>>>=20
>>> nice??? I have one question, however;)  Is there updated multiboot2 =
spec around?;)
>>> The http://nongnu.askapache.com/grub/phcoder/multiboot.pdf is =
getting quite outdated???
>>=20
>> There used to be a requirement that any changes to the multiboot2 =
implementation
>> required updating the multiboot2 spec in lockstep. Since GRUB2 is the =
canonical
>> implementation of multiboot2, I think it???s essential that the spec =
be well-maintained
>> and that it reflect the GRUB2 implementation.
>=20
> Check multiboot2 branch in GRUB tree and this thread:
> http://lists.gnu.org/archive/html/grub-devel/2016-06/msg00004.html
>=20
> I am going to release v2 of updated spec, later (probably after 2.02
> release) merge doc branch with master and publish official multiboot2
> spec in more convinet place.
>=20
> I hope that helps.
>=20
> Daniel
>=20

Indeed, thanks!

rgds,
toomas


