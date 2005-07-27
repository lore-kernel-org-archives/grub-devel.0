Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dxg5H-0001WL-GU
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2005 03:12:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dxg5D-0001Sy-AO
	for grub-devel@gnu.org; Wed, 27 Jul 2005 03:12:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dxg58-0001Qn-P1
	for grub-devel@gnu.org; Wed, 27 Jul 2005 03:12:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dxg58-0001Pm-3z
	for grub-devel@gnu.org; Wed, 27 Jul 2005 03:11:58 -0400
Received: from [194.25.134.85] (helo=mailout11.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DxgCr-0008Q0-3u
	for grub-devel@gnu.org; Wed, 27 Jul 2005 03:19:57 -0400
Received: from fwd21.aul.t-online.de by mailout11.sul.t-online.com with smtp 
	id 1Dxg1v-0000ka-00; Wed, 27 Jul 2005 09:08:39 +0200
Received: from localhost
	(ZY7s1EZrre-FLMx2s6TJaxLMo2aIu-lQD71Pdr726x+ZkP4iB0qW0x@[172.20.101.250])
	by fwd21.aul.t-online.de
	with esmtp id 1Dxg1o-1iPeQy0; Wed, 27 Jul 2005 09:08:32 +0200
MIME-Version: 1.0
Date: Wed, 27 Jul 2005 09:08:32 +0200
To: grub-devel@gnu.org
X-UMS: email
X-Mailer: TOI Kommunikationscenter V5-1
From: "marm.mm@t-online.de" <marm.mm@t-online.de>
Content-Type: multipart/mixed;
	boundary="=_8c54cf1903433dfd5e3574205f22a4f4"
Message-ID: <1Dxg1o-1iPeQy0@fwd21.aul.t-online.de>
X-ID: ZY7s1EZrre-FLMx2s6TJaxLMo2aIu-lQD71Pdr726x+ZkP4iB0qW0x@t-dialin.net
X-TOI-MSGID: 21ceefe8-f1b7-472e-840f-a67fb674f683
Subject: grub-install awk
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Jul 2005 07:12:06 -0000

--=_8c54cf1903433dfd5e3574205f22a4f4
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit

Hi,

I'm not a pc expert but I would agree with the option, that writing a
tool for autochoosing the filesystem module for the core image. Here is
a little awk script which reads a file containing a mount table and
picks the file system that is used on the mounted device.

you can use it like this: (The script is attached)

> mount > test1
> awk -v dis=/path/to/rootdevice -f test2.awk test1
> maybe outputs e.g. ufs

Here is the source:

BEGIN {}
{
if ($1==dis) {
	match ($4,",")
	i=RSTART-2
	t=substr ($4,2,i)
	print t
    }

}

END {}

This is surley not what we want for the release grub2, but maybe you can
use it for another purpose.
--=_8c54cf1903433dfd5e3574205f22a4f4
Content-Type: application/octet-stream; name="test2.awk"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="test2.awk"

I0dSVUIyIFByb2plY3QKI0NvcHlyaWdodCBieTogQ2FzcGVyIEdlbnYgMjAwNQojRGlzdHJpYnV0
ZWQgIEFTOiAiQVMgSVMiIHVuZGVyIHB1YmxpYyBkb21haW4KI3J1biBpdDogaW52b2tlIGF3ayAt
diBkaXM9L1BBVEgvVE8vUk9PVERFVklDRSAtZiBBV0tTQ1JJUFQgZm9vCiNBcmd1bWVudHM6IGRp
cyAtLSBncnViMiByb290IGRldmljZSwgZm9vIC0tIGZpbGUgY29udGFpbmluZyBtb3VudCB0YWJs
ZQojQVdLU0NSSVBUIC0tIGZpbGUgbmFtZSBvZiBhd2sgc2NyaXB0IChtYXliZSB0ZXN0Mi5hd2sg
PykKQkVHSU4ge30KewppZiAoJDE9PWRpcykgewoJbWF0Y2ggKCQ0LCIsIikKCWk9UlNUQVJULTIK
CXQ9c3Vic3RyICgkNCwyLGkpCglwcmludCB0CiAgICB9Cgp9CgpFTkQge30KCiNQcm9ibGVtczoK
I0RvZXMgYWxsIG1vdW50IHRhYmxlcyBoYXZlIHRoZSBzYW1lIHN5bnRheCA/Cg==
--=_8c54cf1903433dfd5e3574205f22a4f4--




