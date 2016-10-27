Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bzqCZ-0001jZ-CU
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2016 15:18:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bzqCU-0001g6-Am
	for grub-devel@gnu.org; Thu, 27 Oct 2016 15:18:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bzqCP-00079l-ON
	for grub-devel@gnu.org; Thu, 27 Oct 2016 15:18:54 -0400
Received: from st13p35im-asmtp004.me.com ([17.164.199.67]:55004)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tsoome@me.com>) id 1bzqCP-000769-Gs
	for grub-devel@gnu.org; Thu, 27 Oct 2016 15:18:49 -0400
Received: from process-dkim-sign-daemon.st13p35im-asmtp004.me.com by
	st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	id <0OFQ0080008YAB00@st13p35im-asmtp004.me.com> for grub-devel@gnu.org;
	Thu, 27 Oct 2016 19:18:45 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=4d515a;
	t=1477595925; bh=t9awzf80NvNyBENoN+szFSG9AcWzoOdWFAvcJwqOhzI=;
	h=From:Content-type:MIME-version:Subject:Date:To:Message-id;
	b=iV+9IXIjVaVcRc/KXvk8suuELo6tqfAJs7GkS2jnA20aIDMjRtIShJH0IF0ZlXGkb
	qUWu4jKLPoqxFPUZF3/tdnRTBX4yBOp8WWHIHhr7uGkCV4qDp4JIwsSRXh5RfUqMIX
	dMkmus6Sqe2C1mH30BX03EI34XwGMydc2RcOb7dBG1uNDiDeG6TiBi2G85Fp3qxvCR
	jarbwLzWDscO7TVQqjoZotI+/ryLiDgai/vr/7zsMMFP+kgve0KQK6En23xVrWy5GU
	5M/Lb75qdGinT9F1vLHE3BlU6ltUeYlndYlMV1gMJiGZjZK4JuH2+ZPM5u8yo0nAkC
	ZQ4RrRr21gTRg==
Received: from nazgul.lan (220-90-235-80.dyn.estpak.ee [80.235.90.220])
	by st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	with ESMTPSA id <0OFQ005820B40C30@st13p35im-asmtp004.me.com> for
	grub-devel@gnu.org; Thu, 27 Oct 2016 19:18:44 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-10-27_12:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1034 suspectscore=2 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1603290000 definitions=main-1610270316
From: Toomas Soome <tsoome@me.com>
Content-type: multipart/alternative;
	boundary="Apple-Mail=_5B998161-4B25-480C-A8E2-A9A8F5F56AF6"
MIME-version: 1.0 (Mac OS X Mail 10.1 \(3251\))
Subject: Re: [GRUB2 PATCH v6 0/4] multiboot2: Add two extensions
Date: Thu, 27 Oct 2016 22:18:40 +0300
References: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
	<20161027144359.GW24377@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-reply-to: <20161027144359.GW24377@olila.local.net-space.pl>
Message-id: <6FBDE6E2-DA49-41D0-9278-137889A9401F@me.com>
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
X-List-Received-Date: Thu, 27 Oct 2016 19:18:58 -0000


--Apple-Mail=_5B998161-4B25-480C-A8E2-A9A8F5F56AF6
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On 27. okt 2016, at 17:43, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Wed, Mar 30, 2016 at 05:06:15PM +0200, Daniel Kiper wrote:
>> Hi,
>>=20
>> This patch series:
>>  - enables EFI boot services usage in loaded images
>>    by multiboot2 protocol,
>>  - add support for multiboot2 protocol compatible
>>    relocatable images.
>=20
> FYI, applied...
>=20
> Daniel
>=20

nice=E2=80=A6 I have one question, however;)  Is there updated =
multiboot2 spec around?;) The =
http://nongnu.askapache.com/grub/phcoder/multiboot.pdf =
<http://nongnu.askapache.com/grub/phcoder/multiboot.pdf> is getting =
quite outdated=E2=80=A6

rgds,
toomas=

--Apple-Mail=_5B998161-4B25-480C-A8E2-A9A8F5F56AF6
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" =
class=3D""><br class=3D""><div><blockquote type=3D"cite" class=3D""><div =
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
class=3D""></div></div></blockquote><br class=3D""></div><div>nice=E2=80=A6=
 I have one question, however;) &nbsp;Is there updated multiboot2 spec =
around?;) The&nbsp;<a =
href=3D"http://nongnu.askapache.com/grub/phcoder/multiboot.pdf" =
class=3D"">http://nongnu.askapache.com/grub/phcoder/multiboot.pdf</a>&nbsp=
;is getting quite outdated=E2=80=A6</div><div><br =
class=3D""></div><div>rgds,</div><div>toomas</div></body></html>=

--Apple-Mail=_5B998161-4B25-480C-A8E2-A9A8F5F56AF6--

