Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fcr5W-0001Gu-Q3
	for mharc-grub-devel@gnu.org; Sun, 07 May 2006 17:46:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fcr5V-0001Gp-KU
	for grub-devel@gnu.org; Sun, 07 May 2006 17:46:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fcr5T-0001Gc-7l
	for grub-devel@gnu.org; Sun, 07 May 2006 17:46:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fcr5T-0001GZ-4x
	for grub-devel@gnu.org; Sun, 07 May 2006 17:46:47 -0400
Received: from [155.198.5.113] (helo=mr3.cc.ic.ac.uk)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Fcr69-0004XM-Sx
	for grub-devel@gnu.org; Sun, 07 May 2006 17:47:30 -0400
Received: from icexp4.cc.ic.ac.uk ([155.198.3.44] helo=icex.imperial.ac.uk)
	by mr3.cc.ic.ac.uk with smtp (Exim 4.51) id 1Fcr5Q-0008FG-Ez
	for grub-devel@gnu.org; Sun, 07 May 2006 22:46:44 +0100
Received: from icex3.ic.ac.uk ([155.198.3.3]) by icex.imperial.ac.uk with
	Microsoft SMTPSVC(6.0.3790.1830); Sun, 7 May 2006 22:45:52 +0100
X-MimeOLE: Produced By Microsoft Exchange V6.5.7226.0
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="----_=_NextPart_001_01C6721F.9CA0C723"
Date: Sun, 7 May 2006 22:44:52 +0100
Message-ID: <3C2082E50F32E1459503A8E675E24EE4B04629@icex3.ic.ac.uk>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: <3C2082E50F32E1459503A8E675E24EE4B04629@icex3.ic.ac.uk>
Thread-Topic: Re: GRUB2 netboot development
Thread-Index: AcZx4exp34rjEPDvRTyULt8WOwU6XAAPYw5C
From: "Guffens, Vincent" <v.guffens@imperial.ac.uk>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-OriginalArrivalTime: 07 May 2006 21:45:52.0742 (UTC)
	FILETIME=[9CD56060:01C6721F]
Subject: RE: GRUB2 netboot development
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
X-List-Received-Date: Sun, 07 May 2006 21:46:49 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01C6721F.9CA0C723
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable



>Well I followed you advice but I came across some issues, probably on
>customization of the driver, I'm trying to add the tg3 to it. I made
>some adjustments on the code add some here and remove some there to
>resolve dependencies but one dependency I can't resolve. This function
>is not in the tg3.c or tg3.h code ... :(=20

>I probably don't know enough C++ do understand that. If you have any
>ideas I would appreciate it very much.

=20

>genmoddep: error: pcibios_read_config_dword in tg3 is not defined

>make: *** [moddep.lst] Error 1


yes, this is right, this function is not implemented anywhere. I have =
published grub2_netboot_8.tgz on my website so that you can have a look. =
The module tg3.mod compiles successfully but I did not test it. By the =
way, this is not c++ but c (although with a nice object oriented =
design)!

I hope it will work, but if it does not, I think we should not worry too =
much about that for the moment as the netboot development is taking =
quite a different direction now.

Cheers!

------_=_NextPart_001_01C6721F.9CA0C723
Content-Type: application/ms-tnef;
	name="winmail.dat"
Content-Transfer-Encoding: base64

eJ8+IjUVAQaQCAAEAAAAAAABAAEAAQeQBgAIAAAA5AQAAAAAAADoAAEIgAcAGAAAAElQTS5NaWNy
b3NvZnQgTWFpbC5Ob3RlADEIAQ2ABAACAAAAAgACAAEEgAEAHgAAAFJFOiBHUlVCMiBuZXRib290
IGRldmVsb3BtZW50ADEKAQWAAwAOAAAA1gcFAAcAFgAsADQAAABfAQEggAMADgAAANYHBQAHABYA
LQA0AAAAYAEBCYABACEAAABGMkYxNTYwMzVCM0YwRTQ2OTY0RkU1RUEyREQ3Q0E2MwBTBwEDkAYA
GAsAADgAAAADACYAAAAAAAMANgAAAAAAQAA5AIsEongfcsYBHgA9AAEAAAAFAAAAUkU6IAAAAAAC
AUcAAQAAAC0AAABjPUdCO2E9IDtwPVVLLkFDO2w9SUNFWDMtMDYwNTA3MjE0NTUyWi0xMTE1MwAA
AAAeAEkAAQAAAB4AAABSZTogR1JVQjIgbmV0Ym9vdCBkZXZlbG9wbWVudAAAAEAATgCA/iPs4XHG
AR4AWgABAAAAMgAAAGdydWItZGV2ZWwtYm91bmNlcytndWZmZW5zPWlubWEudWNsLmFjLmJlQGdu
dS5vcmcAAAACAVsAAQAAAIEAAAAAAAAAgSsfpL6jEBmdbgDdAQ9UAgAAAABncnViLWRldmVsLWJv
dW5jZXMrZ3VmZmVucz1pbm1hLnVjbC5hYy5iZUBnbnUub3JnAFNNVFAAZ3J1Yi1kZXZlbC1ib3Vu
Y2VzK2d1ZmZlbnM9aW5tYS51Y2wuYWMuYmVAZ251Lm9yZwAAAAACAVwAAQAAADcAAABTTVRQOkdS
VUItREVWRUwtQk9VTkNFUytHVUZGRU5TPUlOTUEuVUNMLkFDLkJFQEdOVS5PUkcAAB4AXQABAAAA
DAAAAFJ1ZHkgQXR0aWFzAAIBXgABAAAARQAAAAAAAACBKx+kvqMQGZ1uAN0BD1QCAAAAAFJ1ZHkg
QXR0aWFzAFNNVFAAUnVkeS5BdHRpYXNAYmxhZGVmdXNpb24uY29tAAAAAAIBXwABAAAAIQAAAFNN
VFA6UlVEWS5BVFRJQVNAQkxBREVGVVNJT04uQ09NAAAAAB4AZgABAAAABQAAAFNNVFAAAAAAHgBn
AAEAAAAyAAAAZ3J1Yi1kZXZlbC1ib3VuY2VzK2d1ZmZlbnM9aW5tYS51Y2wuYWMuYmVAZ251Lm9y
ZwAAAB4AaAABAAAABQAAAFNNVFAAAAAAHgBpAAEAAAAcAAAAUnVkeS5BdHRpYXNAYmxhZGVmdXNp
b24uY29tAB4AcAABAAAAHgAAAFJlOiBHUlVCMiBuZXRib290IGRldmVsb3BtZW50AAAAAgFxAAEA
AAAbAAAAAcZx4exp34rjEPDvRTyULt8WOwU6XAAPYw5CAB4AdAABAAAAEwAAAGdydWItZGV2ZWxA
Z251Lm9yZwAAHgAaDAEAAAARAAAAR3VmZmVucywgVmluY2VudAAAAAAeAB0OAQAAABoAAABHUlVC
MiBuZXRib290IGRldmVsb3BtZW50AAAAAgEJEAEAAAC9AwAAuQMAAGwFAABMWkZ1H9NtJwMACgBy
Y3BnMTI14jIDQ3RleAVBAQMB9/8KgAKkA+QHEwKAD/MAUARWPwhVB7IRJQ5RAwECAGNo4QrAc2V0
MgYABsMRJfYzBEYTtzASLBEzCO8J97Y7GB8OMDURIgxgYwBQ8wsJAWQzNhZQC6YK4wqEIQqAPldl
bAMgSSCTAhAd4G93CYAgeQhgECBhZHYN4GUgYuZ1BUAeEGNhB4Ae8AUAem8EEXMDcB9QBAEKUHMo
LCBwA2BiAaBseYYgAiAdVWN1c3QDcGBpemF0aQIgIeBmqCB0aB9QZAUQdgSQkSFASSdtI4ByeQuA
OmcjgG8e8R6gI5J0Z+IzJPJpdC4eAQDAAQD3HVUgkx8AaiKRB4ACMAQg/yMxI5IFoAEAJSMgkyOg
GCD9HvBuHqAYIARgJAAghCOR3ymxIrAdVRggIJBsKmEBAOZwCfABAG5jCJAEIB9yzwIgLDkh0B+y
bicFQCvV2SZAVGgEAB4gdSzAIxJzHVUvgW5vBUALgCVmLq5jIeAFwDGCaCikLjLAuCA6KBzsHhAh
Z2QCIL0uoWsw0AfgCfAIYGcyUOhDKys0oSAvwASBIqD/KeIjkCMAJkEjcB7CE+AqYW0AcHkwNgEA
YQQgHhB35QhgbB6gYXAhYAWQBzBbDrAmESAkASHQbRrQaHYuHPoc7GcJ8ARhLFE6VTVQcgNgcj1A
cCzQYlkjIHNfGCAfAF8FoG7gZmlnX2Q5MAsgMQN/JcEwpQEBC4AJgBz7AMBrSmU9QCpB8CBbPOQu
omwioF0gRT1yIBrz+x02HPR5ISIjkC+BL4EFEP01oHRExS+2P9YHcAtQKjB3J/EekTgRdymSJkI3
w3B+dQJgBAAjoB6gCcBJADIWXy1wAlBvMOBfOC61JbB6KDJtIdAegGIAkL86ESCQNuMesy5xN7Ug
F7D8b2svQh9QBGE5UDFkBGHfKKFHMAMQB5EhAGMfQAQQ7y+wHeAh0B90ZDiwMMMOsBsioCYTQiHQ
I5J3YXm7RMgw0mM14R9yMcAoB0D/I5A1gwPwI5BM8QMAH0EhgH5qBZAtQQiBR5MBAACQZ9huKSEc
+kiBbyxwOjL3A/Ad4T8hayFAH3IGkDoynzSwB5Ew0SQxRNJua0sh/yCAU+E5YTDSPyE6kSKwJRD/
OsIe8AbgH4FL4wIQMfFNk/8n4h7wBCAjkkn1LEEkABewLnBdcy+BAZBrJMJxdf9Lck0AUHABICmh
XZFQcDnBdyMTNSE7C0MjoDZxVnV9AWOwAAAAHgA1EAEAAAA4AAAAPDNDMjA4MkU1MEYzMkUxNDU5
NTAzQThFNjc1RTI0RUU0QjA0NjI5QGljZXgzLmljLmFjLnVrPgAeAEcQAQAAAA8AAABtZXNzYWdl
L3JmYzgyMgAACwDyEAEAAAAfAPMQAQAAAEgAAABSAEUAJQAzAEEAIABHAFIAVQBCADIAIABuAGUA
dABiAG8AbwB0ACAAZABlAHYAZQBsAG8AcABtAGUAbgB0AC4ARQBNAEwAAAALAPYQAAAAAEAABzCL
BKJ4H3LGAUAACDCLd7GcH3LGAQMA3j+vbwAAAwDxPwkIAAAeAPg/AQAAABEAAABHdWZmZW5zLCBW
aW5jZW50AAAAAAIB+T8BAAAAZwAAAAAAAADcp0DIwEIQGrS5CAArL+GCAQAAAAAAAAAvTz1JTVBF
UklBTCBDT0xMRUdFL09VPUlNUEVSSUFMIENPTExFR0UgKExPTkRPTikvQ049UkVDSVBJRU5UUy9D
Tj1WR1VGRkVOUwAAHgD6PwEAAAAVAAAAU3lzdGVtIEFkbWluaXN0cmF0b3IAAAAAAgH7PwEAAAAe
AAAAAAAAANynQMjAQhAatLkIACsv4YIBAAAAAAAAAC4AAAADAP0/5AQAAAMAGUAAAAAAAwAaQAAA
AAADAB1AAAAAAAMAHkAAAAAAHgAwQAEAAAAJAAAAVkdVRkZFTlMAAAAAHgAxQAEAAAAJAAAAVkdV
RkZFTlMAAAAAHgAyQAEAAAAyAAAAZ3J1Yi1kZXZlbC1ib3VuY2VzK2d1ZmZlbnM9aW5tYS51Y2wu
YWMuYmVAZ251Lm9yZwAAAB4AM0ABAAAAHAAAAFJ1ZHkuQXR0aWFzQGJsYWRlZnVzaW9uLmNvbQAe
ADhAAQAAAAkAAABWR1VGRkVOUwAAAAAeADlAAQAAAAIAAAAuAAAAAwB2QP////8LACkAAAAAAAsA
IwAAAAAAAwAGEIU/8lADAAcQEwMAAAMAEBABAAAAAwAREAEAAAAeAAgQAQAAAGUAAABXRUxMSUZP
TExPV0VEWU9VQURWSUNFQlVUSUNBTUVBQ1JPU1NTT01FSVNTVUVTLFBST0JBQkxZT05DVVNUT01J
WkFUSU9OT0ZUSEVEUklWRVIsSU1UUllJTkdUT0FERFRIRVRHAAAAAAIBfwABAAAAOAAAADwzQzIw
ODJFNTBGMzJFMTQ1OTUwM0E4RTY3NUUyNEVFNEIwNDYyOUBpY2V4My5pYy5hYy51az4AguA=

------_=_NextPart_001_01C6721F.9CA0C723--


