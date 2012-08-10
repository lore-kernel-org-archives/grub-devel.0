Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Szsbv-0000UJ-6d
	for mharc-grub-devel@gnu.org; Fri, 10 Aug 2012 13:02:55 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36088)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Szsbs-0000S6-An
	for grub-devel@gnu.org; Fri, 10 Aug 2012 13:02:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Szsbo-00043Q-U3
	for grub-devel@gnu.org; Fri, 10 Aug 2012 13:02:52 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:33408)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Szsbo-00042x-NJ
	for grub-devel@gnu.org; Fri, 10 Aug 2012 13:02:48 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by acsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q7AH2itN009539
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 10 Aug 2012 17:02:45 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q7AH2iNV016379
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 10 Aug 2012 17:02:44 GMT
Received: from abhmt102.oracle.com (abhmt102.oracle.com [141.146.116.54])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q7AH2hh9013932
	for <grub-devel@gnu.org>; Fri, 10 Aug 2012 12:02:44 -0500
Received: from [192.168.1.61] (/64.139.48.92)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 10 Aug 2012 10:02:43 -0700
Subject: Re: Does Grub 2.00 fix the gfxmenu delay when using a theme?
References: <COL002-W72F4E48F754FA7B4D8E5EEFDB30@phx.gbl>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: multipart/alternative;
	boundary=Apple-Mail-244E50B2-020F-494E-A54C-480B2014E724
X-Mailer: iPhone Mail (9B179)
In-Reply-To: <COL002-W72F4E48F754FA7B4D8E5EEFDB30@phx.gbl>
Message-Id: <F32B6274-83F3-43B9-9F64-F23548710EF9@oracle.com>
Date: Fri, 10 Aug 2012 10:01:54 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (1.0)
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Fri, 10 Aug 2012 17:02:53 -0000


--Apple-Mail-244E50B2-020F-494E-A54C-480B2014E724
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

Hi,

On Aug 10, 2012, at 9:40 AM, Gerard Butler <legendary_bibo@hotmail.com> wrot=
e:

> I searched all around to see if the gfxmenu was patched in 2.00 to fix the=
 delay some users were experiencing when using a theme for Grub, so I was ju=
st wondering if this was fixed or not (I experience this on one of my laptop=
s, and recently started experiencing it on another laptop recently once I se=
t up a triple boot). Every time I make a new theme I get asked by 5-8 users a=
s to why there's a delay, and I don't really know what to tell them or how t=
o fix it. If upgrading to 2.00 fixes the issue then I'd be glad to point the=
m in the right direction on how to do so.

There were a few optimizations that Vladimir and others committed, so please=
 try the latest trunk.  In my experience, the changes resulted in a 2x speed=
up.  There is still a small delay but it's reasonable now.

  --S


> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--Apple-Mail-244E50B2-020F-494E-A54C-480B2014E724
Content-Transfer-Encoding: 7bit
Content-Type: text/html;
	charset=utf-8

<html><head></head><body bgcolor="#FFFFFF"><div>Hi,<br><br>On Aug 10, 2012, at 9:40 AM, Gerard Butler &lt;<a href="mailto:legendary_bibo@hotmail.com">legendary_bibo@hotmail.com</a>&gt; wrote:<br><br></div><div></div><blockquote type="cite"><div>

<style><!--
.hmmessage P
{
margin:0px;
padding:0px
}
body.hmmessage
{
font-size: 12pt;
font-family:Calibri
}
--></style>
<div dir="ltr">I searched all around to see if the gfxmenu was patched in 2.00 to fix the delay some users were experiencing when using a theme for Grub, so I was just wondering if this was fixed or not (I experience this on one of my laptops, and recently started experiencing it on another laptop recently once I set up a triple boot). Every time I make a new theme I get asked by 5-8 users as to why there's a delay, and I don't really know what to tell them or how to fix it. If upgrading to 2.00 fixes the issue then I'd be glad to point them in the right direction on how to do so. 		 	   		  </div>
</div></blockquote><div><br></div><div>There were a few optimizations that Vladimir and others committed, so please try the latest trunk. &nbsp;In my experience, the changes resulted in a 2x speedup. &nbsp;There is still a small delay but it's reasonable now.</div><div><br></div><div>&nbsp; --S</div><div><br></div><br><blockquote type="cite"><div><span>_______________________________________________</span><br><span>Grub-devel mailing list</span><br><span><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></span><br><span><a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a></span><br></div></blockquote></body></html>
--Apple-Mail-244E50B2-020F-494E-A54C-480B2014E724--

