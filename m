Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YhuzS-0007Zw-68
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 03:10:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53613)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YhuzO-0007Zo-Ek
	for grub-devel@gnu.org; Tue, 14 Apr 2015 03:10:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YhuzJ-0004Ru-P9
	for grub-devel@gnu.org; Tue, 14 Apr 2015 03:10:30 -0400
Received: from nk11p03mm-asmtpout002.mac.com ([17.158.232.237]:33309
	helo=nk11p03mm-asmtp002.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YhuzJ-0004Rq-7n
	for grub-devel@gnu.org; Tue, 14 Apr 2015 03:10:25 -0400
Received: from [88.196.10.210] (210-10-196-88.dyn.estpak.ee [88.196.10.210])
	by nk11p03mm-asmtp002.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMS00E5FBX7U040@nk11p03mm-asmtp002.mac.com> for
	grub-devel@gnu.org; Tue, 14 Apr 2015 07:10:23 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-14_02:2015-04-10, 2015-04-14,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=0 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504140064
Content-type: multipart/alternative;
	boundary="Apple-Mail=_A2E0418E-A097-4A26-97E6-6926BE1F9751"
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH] zfs module update
From: Toomas Soome <tsoome@me.com>
In-reply-to: <4B6D7EDB-AEAC-49F3-8A8E-F11031CEEE95@me.com>
Date: Tue, 14 Apr 2015 10:10:19 +0300
Message-id: <3F7D08A9-BCDC-40A6-B564-6C757A38CBBE@me.com>
References: <FCE85E9D-543B-4BAC-BAEE-8D86CF4C7ADD@me.com>
	<20150414073415.3af557e5@opensuse.site>
	<4B6D7EDB-AEAC-49F3-8A8E-F11031CEEE95@me.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.237
Cc: Andrei Borzenkov <arvidjaar@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Apr 2015 07:10:33 -0000


--Apple-Mail=_A2E0418E-A097-4A26-97E6-6926BE1F9751
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On 14.04.2015, at 8:53, Toomas Soome <tsoome@me.com> wrote:
>=20
>=20
>> On 14.04.2015, at 7:34, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>=20
>> =D0=92 Tue, 14 Apr 2015 02:17:43 +0300
>> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>=20
>>> hi!
>>>=20
>>> this is the major update to grub2 zfs module; the work is based on =
Oracle code drops from Solaris 11, and Illumos.
>>=20
>> IANAL but I suspect such changes require at least submission from
>> someone with Oracle E-Mail
>>=20
>> + *  Copyright (c) 2010, 2012, Oracle and/or its affiliates. All =
rights reserved
>=20
> the oracle related bits are from:
> =
http://www.oracle.com/technetwork/opensource/systems-solaris-1562786.html
>=20
> which states clearly:=20
> "The source code for open source software and firmware components, as =
licensed under the applicable open source licenses, may be found by =
following the links below.=E2=80=9D
>=20
> And grub code has open source license and is included in links =
provided by this page. Therefore I see no problem using this published =
source just as well as grub is using for example, the libgcrypt from =
gnupg  or using bits from illumos - which is just as open source as =
grub. The copyright lines added by Oracle are preserved, just as well as =
for other entities who have contributed updates to openzfs.
>=20

adding up a bit more; the parent page of this link (  Go back to Source =
Code for Open Source Software Components) is stating the intent and =
purpose more clearly. If we still need more clarification, it is =
possible to get it, but so far I have felt quite ok with it:)

rgds,
toomas


--Apple-Mail=_A2E0418E-A097-4A26-97E6-6926BE1F9751
Content-Type: multipart/related;
	type="text/html";
	boundary="Apple-Mail=_860C422F-9E2D-4C72-8CA4-C9E0994D9091"


--Apple-Mail=_860C422F-9E2D-4C72-8CA4-C9E0994D9091
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><body style=3D"word-wrap: break-word; -webkit-nbsp-mode: space; =
-webkit-line-break: after-white-space;"><br class=3D""><blockquote =
type=3D"cite" class=3D"">On 14.04.2015, at 8:53, Toomas Soome &lt;<a =
href=3D"mailto:tsoome@me.com" class=3D"">tsoome@me.com</a>&gt; wrote:<br =
class=3D""><br class=3D""><br class=3D""><blockquote type=3D"cite" =
class=3D"">On 14.04.2015, at 7:34, Andrei Borzenkov &lt;<a =
href=3D"mailto:arvidjaar@gmail.com" class=3D"">arvidjaar@gmail.com</a>&gt;=
 wrote:<br class=3D""><br class=3D"">=D0=92 Tue, 14 Apr 2015 02:17:43 =
+0300<br class=3D"">Toomas Soome &lt;<a href=3D"mailto:tsoome@me.com" =
class=3D"">tsoome@me.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br =
class=3D""><br class=3D""><blockquote type=3D"cite" class=3D"">hi!<br =
class=3D""><br class=3D"">this is the major update to grub2 zfs module; =
the work is based on Oracle code drops from Solaris 11, =
and&nbsp;Illumos.<br class=3D""></blockquote><br class=3D"">IANAL but I =
suspect such changes require at least submission from<br =
class=3D"">someone with Oracle E-Mail<br class=3D""><br class=3D"">+ * =
&nbsp;Copyright (c) 2010, 2012, Oracle and/or its affiliates. All rights =
reserved<br class=3D""></blockquote><br class=3D"">the oracle related =
bits are from:<br class=3D""><a =
href=3D"http://www.oracle.com/technetwork/opensource/systems-solaris-15627=
86.html" =
class=3D"">http://www.oracle.com/technetwork/opensource/systems-solaris-15=
62786.html</a><br class=3D""><br class=3D"">which states =
clearly:&nbsp;<br class=3D"">"The source code for open source software =
and firmware components, as licensed under the applicable open =
source&nbsp;licenses, may be found by following the links below.=E2=80=9D<=
br class=3D""><br class=3D"">And grub code has open source license and =
is included in links provided by this page. Therefore I see no =
problem&nbsp;using this published source just as well as grub is using =
for example, the libgcrypt from gnupg &nbsp;or using bits =
from&nbsp;illumos - which is just as open source as grub. The copyright =
lines added by Oracle are preserved, just as well as for&nbsp;other =
entities who have contributed updates to openzfs.<br class=3D""><br =
class=3D""></blockquote><br class=3D""><div class=3D"">adding up a bit =
more; the parent page of this link (<img alt=3D" " apple-inline=3D"yes" =
id=3D"22D53A9B-34FE-47CE-AAEB-F476C557829A" height=3D"9" width=3D"9" =
apple-width=3D"yes" apple-height=3D"yes" style=3D"margin: 0px; padding: =
0px; list-style: none; -webkit-font-smoothing: antialiased; border: 0px; =
font-family: Arial, Helvetica, sans-serif; line-height: 16px;" =
src=3D"cid:73E6E2FA-E9A9-4DEF-AA77-EFD89E3B1F7F@estpak.ee" =
class=3D"">&nbsp;&nbsp;Go back to Source Code for Open Source Software =
Components) is stating the intent and purpose more clearly. If we still =
need more clarification, it is possible to get it, but so far I have =
felt quite ok with it:)</div><div class=3D""><br class=3D""></div><div =
class=3D"">rgds,</div><div class=3D"">toomas</div><div class=3D""><br =
class=3D""></div></body></html>=

--Apple-Mail=_860C422F-9E2D-4C72-8CA4-C9E0994D9091
Content-Transfer-Encoding: base64
Content-Disposition: inline;
	filename=red-arrow-box-111282.gif
Content-Type: image/gif;
	name="red-arrow-box-111282.gif"
Content-Id: <73E6E2FA-E9A9-4DEF-AA77-EFD89E3B1F7F@estpak.ee>

R0lGODlhCQAJAKIAAPePh/iQiPsAB/////sACPwACAAAAAAAACH5BAAAAAAALAAAAAAJAAkAAAMd
OFW0q401IVxQstRyK/lDGGpfA0AOcToaK0RY+SQAOw==
--Apple-Mail=_860C422F-9E2D-4C72-8CA4-C9E0994D9091--

--Apple-Mail=_A2E0418E-A097-4A26-97E6-6926BE1F9751--

