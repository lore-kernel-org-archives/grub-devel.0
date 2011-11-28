Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RV9ht-0004vZ-Q6
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2011 17:29:49 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RV9hr-0004vQ-Jk
	for grub-devel@gnu.org; Mon, 28 Nov 2011 17:29:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RV9hq-0000Bv-Ot
	for grub-devel@gnu.org; Mon, 28 Nov 2011 17:29:47 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:44573)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RV9hq-0000BU-II
	for grub-devel@gnu.org; Mon, 28 Nov 2011 17:29:46 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pASMTglZ020700
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 22:29:43 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pASMTfGq012346
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 22:29:42 GMT
Received: from abhmt108.oracle.com (abhmt108.oracle.com [141.146.116.60])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pASMTZDn020864
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 16:29:36 -0600
Received: from [192.168.2.6] (/98.210.248.164)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 28 Nov 2011 14:29:35 -0800
From: Seth Goldberg <seth.goldberg@oracle.com>
Mime-Version: 1.0 (Apple Message framework v1084)
Content-Type: multipart/alternative; boundary=Apple-Mail-1-614790473
Subject: Re: [PATCH, RFC, RFT] Mactel integration
Date: Mon, 28 Nov 2011 14:29:33 -0800
In-Reply-To: <4ED409C8.1000307@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4ED38BC0.6090100@gmail.com> <4ED409C8.1000307@gmail.com>
Message-Id: <609E67CF-D6AC-4ADA-A027-C440CEEA1203@oracle.com>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090203.4ED40B57.0038,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Mon, 28 Nov 2011 22:29:48 -0000


--Apple-Mail-1-614790473
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi,

  I *REALLY* REALLY like the grub-install changes -- I was about to =
propose the --efi-directory option myself!  THe rest of the code looks =
ok to me.

 --S


On Nov 28, 2011, at 2:23 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> <mactel.diff>


--Apple-Mail-1-614790473
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space; =
">Hi,<div><br></div><div>&nbsp; I *REALLY* REALLY like the grub-install =
changes -- I was about to propose the --efi-directory option myself! =
&nbsp;THe rest of the code looks ok to =
me.</div><div><br></div><div>&nbsp;--S</div><div><br></div><div><br><div><=
div>On Nov 28, 2011, at 2:23 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko wrote:</div><br class=3D"Apple-interchange-newline"><blockquote=
 type=3D"cite"><span class=3D"Apple-style-span" style=3D"border-collapse: =
separate; font-family: Helvetica; font-style: normal; font-variant: =
normal; font-weight: normal; letter-spacing: normal; line-height: =
normal; orphans: 2; text-align: -webkit-auto; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-border-horizontal-spacing: 0px; -webkit-border-vertical-spacing: =
0px; -webkit-text-decorations-in-effect: none; -webkit-text-size-adjust: =
auto; -webkit-text-stroke-width: 0px; font-size: medium; "><span =
class=3D"Apple-style-span" style=3D"font-family: monospace; =
"><span>&lt;mactel.diff&gt;</span></span></span></blockquote></div><br></d=
iv></body></html>=

--Apple-Mail-1-614790473--

