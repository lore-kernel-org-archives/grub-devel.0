Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bzqLV-0005dD-Rw
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2016 15:28:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59561)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1bzqLT-0005bo-IR
	for grub-devel@gnu.org; Thu, 27 Oct 2016 15:28:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1bzqLN-0003tQ-OV
	for grub-devel@gnu.org; Thu, 27 Oct 2016 15:28:11 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:39846)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <seth.goldberg@oracle.com>)
	id 1bzqLN-0003s1-HA
	for grub-devel@gnu.org; Thu, 27 Oct 2016 15:28:05 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u9RJS29k017385
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 27 Oct 2016 19:28:02 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u9RJRxcZ008385
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 27 Oct 2016 19:28:02 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id u9RJRwxo026251
	for <grub-devel@gnu.org>; Thu, 27 Oct 2016 19:27:59 GMT
Received: from [192.168.2.101] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 27 Oct 2016 12:27:58 -0700
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_8DF03788-106A-415C-B291-1DC000C5E811"
Mime-Version: 1.0 (Mac OS X Mail 10.1 \(3251\))
Subject: Re: [GRUB2 PATCH v6 0/4] multiboot2: Add two extensions
Date: Thu, 27 Oct 2016 12:27:57 -0700
References: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
	<20161027144359.GW24377@olila.local.net-space.pl>
	<6FBDE6E2-DA49-41D0-9278-137889A9401F@me.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <6FBDE6E2-DA49-41D0-9278-137889A9401F@me.com>
Message-Id: <5319B14D-004D-4A2B-86D9-8A512BFCA48D@oracle.com>
X-Mailer: Apple Mail (2.3251)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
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
X-List-Received-Date: Thu, 27 Oct 2016 19:28:12 -0000


--Apple-Mail=_8DF03788-106A-415C-B291-1DC000C5E811
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On Oct 27, 2016, at 12:18 PM, Toomas Soome <tsoome@me.com> wrote:
>=20
>=20
>> On 27. okt 2016, at 17:43, Daniel Kiper <daniel.kiper@oracle.com =
<mailto:daniel.kiper@oracle.com>> wrote:
>>=20
>> On Wed, Mar 30, 2016 at 05:06:15PM +0200, Daniel Kiper wrote:
>>> Hi,
>>>=20
>>> This patch series:
>>>  - enables EFI boot services usage in loaded images
>>>    by multiboot2 protocol,
>>>  - add support for multiboot2 protocol compatible
>>>    relocatable images.
>>=20
>> FYI, applied...
>>=20
>> Daniel
>>=20
>=20
> nice=E2=80=A6 I have one question, however;)  Is there updated =
multiboot2 spec around?;) The =
http://nongnu.askapache.com/grub/phcoder/multiboot.pdf =
<http://nongnu.askapache.com/grub/phcoder/multiboot.pdf> is getting =
quite outdated=E2=80=A6
>=20

  There used to be a requirement that any changes to the multiboot2 =
implementation required updating the multiboot2 spec in lockstep.   =
Since GRUB2 is the canonical implementation of multiboot2, I think =
it=E2=80=99s essential that the spec be well-maintained and that it =
reflect the GRUB2 implementation.

 Thanks,
 =E2=80=94S


--Apple-Mail=_8DF03788-106A-415C-B291-1DC000C5E811
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" =
class=3D""><br class=3D""><div><blockquote type=3D"cite" class=3D""><div =
class=3D"">On Oct 27, 2016, at 12:18 PM, Toomas Soome &lt;<a =
href=3D"mailto:tsoome@me.com" class=3D"">tsoome@me.com</a>&gt; =
wrote:</div><br class=3D"Apple-interchange-newline"><div class=3D""><meta =
http-equiv=3D"Content-Type" content=3D"text/html charset=3Dutf-8" =
class=3D""><div style=3D"word-wrap: break-word; -webkit-nbsp-mode: =
space; -webkit-line-break: after-white-space;" class=3D""><br =
class=3D""><div class=3D""><blockquote type=3D"cite" class=3D""><div =
class=3D"">On 27. okt 2016, at 17:43, Daniel Kiper &lt;<a =
href=3D"mailto:daniel.kiper@oracle.com" =
class=3D"">daniel.kiper@oracle.com</a>&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div class=3D""><div class=3D"">On =
Wed, Mar 30, 2016 at 05:06:15PM +0200, Daniel Kiper wrote:<br =
class=3D""><blockquote type=3D"cite" class=3D"">Hi,<br class=3D""><br =
class=3D"">This patch series:<br class=3D""> &nbsp;- enables EFI boot =
services usage in loaded images<br class=3D""> &nbsp;&nbsp;&nbsp;by =
multiboot2 protocol,<br class=3D""> &nbsp;- add support for multiboot2 =
protocol compatible<br class=3D""> &nbsp;&nbsp;&nbsp;relocatable =
images.<br class=3D""></blockquote><br class=3D"">FYI, applied...<br =
class=3D""><br class=3D"">Daniel<br class=3D""><br =
class=3D""></div></div></blockquote><br class=3D""></div><div =
class=3D"">nice=E2=80=A6 I have one question, however;) &nbsp;Is there =
updated multiboot2 spec around?;) The&nbsp;<a =
href=3D"http://nongnu.askapache.com/grub/phcoder/multiboot.pdf" =
class=3D"">http://nongnu.askapache.com/grub/phcoder/multiboot.pdf</a>&nbsp=
;is getting quite outdated=E2=80=A6</div><div class=3D""><br =
class=3D""></div></div></div></blockquote><div><br =
class=3D""></div><div>&nbsp; There used to be a requirement that any =
changes to the multiboot2 implementation required updating the =
multiboot2 spec in lockstep. &nbsp; Since GRUB2 is the canonical =
implementation of multiboot2, I think it=E2=80=99s essential that the =
spec be well-maintained and that it reflect the GRUB2 =
implementation.</div><div><br =
class=3D""></div><div>&nbsp;Thanks,</div><div>&nbsp;=E2=80=94S</div><div><=
br class=3D""></div></div></body></html>=

--Apple-Mail=_8DF03788-106A-415C-B291-1DC000C5E811--

