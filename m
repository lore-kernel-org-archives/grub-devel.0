Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XRmvS-0006cN-3T
	for mharc-grub-devel@gnu.org; Wed, 10 Sep 2014 14:47:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38335)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1XRmvJ-0006bw-Mf
	for grub-devel@gnu.org; Wed, 10 Sep 2014 14:47:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1XRmvC-0004Je-VP
	for grub-devel@gnu.org; Wed, 10 Sep 2014 14:47:21 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:48240)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1XRmvC-0004JO-On
	for grub-devel@gnu.org; Wed, 10 Sep 2014 14:47:14 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id s8AIlCC3021562
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 10 Sep 2014 18:47:13 GMT
Received: from userz7021.oracle.com (userz7021.oracle.com [156.151.31.85])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s8AIlBI9025711
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Wed, 10 Sep 2014 18:47:12 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userz7021.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s8AIlAUo025261
	for <grub-devel@gnu.org>; Wed, 10 Sep 2014 18:47:11 GMT
Received: from dhcp-whq-twvpn-2-vpnpool-10-159-177-84.vpn.oracle.com
	(/10.159.177.84) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 10 Sep 2014 11:47:10 -0700
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_EFDBC01D-A450-4447-BDD7-7FF4C149061C"
Message-Id: <4DB08B44-9706-430D-9BA4-F4F580D7D26D@oracle.com>
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.6\))
Subject: Re: Grub2 queries link status using GetStatus API quite often
Date: Wed, 10 Sep 2014 11:47:07 -0700
References: <49178FDCAE65D7429FD7FE232DCBE3CB301EEE11@CMEXMB1.ad.emulex.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <49178FDCAE65D7429FD7FE232DCBE3CB301EEE11@CMEXMB1.ad.emulex.com>
X-Mailer: Apple Mail (2.1878.6)
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Wed, 10 Sep 2014 18:47:28 -0000


--Apple-Mail=_EFDBC01D-A450-4447-BDD7-7FF4C149061C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252


On Sep 10, 2014, at 6:13 AM, Sajeesh Kochunny =
<Sajeesh.Kochunny@Emulex.Com> wrote:

> Hello,
> =20
> Recently we have an issue where is link status Is queried very often =
which is slowing down the PXE boot process.  grub2 is querying link =
status frequently using GetStatus API.
> Can you please confirm under what conditions link status gets queried =
??
> =20
> Thanks,
> Sajeesh.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


 GRUB2 source is here: =
http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dsummary

 GRUB2 polls the transmit status continuously after packets have been =
sent (see efinet.c).

 =97S=

--Apple-Mail=_EFDBC01D-A450-4447-BDD7-7FF4C149061C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=windows-1252

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dwindows-1252"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: =
after-white-space;"><br><div><div>On Sep 10, 2014, at 6:13 AM, Sajeesh =
Kochunny &lt;<a =
href=3D"mailto:Sajeesh.Kochunny@Emulex.Com">Sajeesh.Kochunny@Emulex.Com</a=
>&gt; wrote:</div><br class=3D"Apple-interchange-newline"><blockquote =
type=3D"cite"><div lang=3D"EN-US" link=3D"blue" vlink=3D"purple" =
style=3D"font-family: Helvetica; font-size: 12px; font-style: normal; =
font-variant: normal; font-weight: normal; letter-spacing: normal; =
line-height: normal; orphans: auto; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: auto; word-spacing: =
0px; -webkit-text-stroke-width: 0px;"><div class=3D"WordSection1" =
style=3D"page: WordSection1;"><div style=3D"margin: 0in 0in 0.0001pt; =
font-size: 11pt; font-family: Calibri, =
sans-serif;">Hello,<o:p></o:p></div><div style=3D"margin: 0in 0in =
0.0001pt; font-size: 11pt; font-family: Calibri, =
sans-serif;"><o:p>&nbsp;</o:p></div><div style=3D"margin: 0in 0in =
0.0001pt; font-size: 11pt; font-family: Calibri, sans-serif;">Recently =
we have an issue where is link status Is queried very often which is =
slowing down the PXE boot process. &nbsp;grub2 is querying link status =
frequently using GetStatus API.<o:p></o:p></div><div style=3D"margin: =
0in 0in 0.0001pt; font-size: 11pt; font-family: Calibri, =
sans-serif;">Can you please confirm under what conditions link status =
gets queried ??<o:p></o:p></div><div style=3D"margin: 0in 0in 0.0001pt; =
font-size: 11pt; font-family: Calibri, =
sans-serif;"><o:p>&nbsp;</o:p></div><div style=3D"margin: 0in 0in =
0.0001pt; font-size: 11pt; font-family: Calibri, =
sans-serif;">Thanks,<o:p></o:p></div><div style=3D"margin: 0in 0in =
0.0001pt; font-size: 11pt; font-family: Calibri, =
sans-serif;">Sajeesh.<o:p></o:p></div></div>______________________________=
_________________<br>Grub-devel mailing list<br><a =
href=3D"mailto:Grub-devel@gnu.org" style=3D"color: purple; =
text-decoration: underline;">Grub-devel@gnu.org</a><br><a =
href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" style=3D"color:=
 purple; text-decoration: =
underline;">https://lists.gnu.org/mailman/listinfo/grub-devel</a></div></b=
lockquote></div><br><div><br></div><div>&nbsp;GRUB2 source is =
here:&nbsp;<a =
href=3D"http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dsummary">http=
://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dsummary</a></div><div><br=
></div><div>&nbsp;GRUB2 polls the transmit status continuously after =
packets have been sent (see =
efinet.c).</div><div><br></div><div>&nbsp;=97S</div></body></html>=

--Apple-Mail=_EFDBC01D-A450-4447-BDD7-7FF4C149061C--

