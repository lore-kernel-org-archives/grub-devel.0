Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Td1in-0003wi-8u
	for mharc-grub-devel@gnu.org; Mon, 26 Nov 2012 11:39:49 -0500
Received: from eggs.gnu.org ([208.118.235.92]:34745)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1Td1if-0003ti-RE
	for grub-devel@gnu.org; Mon, 26 Nov 2012 11:39:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1Td1iX-0003XF-EQ
	for grub-devel@gnu.org; Mon, 26 Nov 2012 11:39:41 -0500
Received: from e38.co.us.ibm.com ([32.97.110.159]:37155)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1Td1iX-0003T5-7j
	for grub-devel@gnu.org; Mon, 26 Nov 2012 11:39:33 -0500
Received: from /spool/local
	by e38.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Mon, 26 Nov 2012 09:39:30 -0700
Received: from d03dlp01.boulder.ibm.com (9.17.202.177)
	by e38.co.us.ibm.com (192.168.1.138) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Mon, 26 Nov 2012 09:39:27 -0700
Received: from d03relay02.boulder.ibm.com (d03relay02.boulder.ibm.com
	[9.17.195.227])
	by d03dlp01.boulder.ibm.com (Postfix) with ESMTP id C6D271FF004A
	for <grub-devel@gnu.org>; Mon, 26 Nov 2012 09:39:20 -0700 (MST)
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by d03relay02.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	qAQGd9nZ293906
	for <grub-devel@gnu.org>; Mon, 26 Nov 2012 09:39:10 -0700
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP
	id qAQGd9LX013944
	for <grub-devel@gnu.org>; Mon, 26 Nov 2012 09:39:09 -0700
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d03av01.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	qAQGd9dr013933
	for <grub-devel@gnu.org>; Mon, 26 Nov 2012 09:39:09 -0700
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 12265160083F; Mon, 26 Nov 2012 11:39:09 -0500 (EST)
Received: from 9.8.3.145 ([9.8.3.145]) by imap.linux.ibm.com (Horde
	Framework) with HTTP; Mon, 26 Nov 2012 11:39:08 -0500
Date: Mon, 26 Nov 2012 11:39:08 -0500
Message-ID: <20121126113908.Horde.FEmqqJir309Qs5ss71u1KgA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Fix dhcp parse
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_ISUXh5ir309Qs5ss7zh1KgA"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12112616-5518-0000-0000-0000098D089B
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.110.159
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
X-List-Received-Date: Mon, 26 Nov 2012 16:39:47 -0000

This message is in MIME format.

--=_ISUXh5ir309Qs5ss7zh1KgA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

A small fix in the parse_dhcp_vendor function. The pointer was already  
incremented inside the case. Use a continue to skip the additional one.

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group

--=_ISUXh5ir309Qs5ss7zh1KgA
Content-Type: text/x-patch; charset=utf-8; name=dhcp_parse.patch
Content-Disposition: attachment; filename=dhcp_parse.patch; size=709
Content-Transfer-Encoding: quoted-printable

=3D=3D=3D modified file 'ChangeLog'
--- ChangeLog	2012-10-28 10:55:22 +0000
+++ ChangeLog	2012-11-26 16:24:42 +0000
@@ -1,3 +1,7 @@
+2012-11-26  Paulo Flabiano <pfsmorigo@br.ibm.com>
+
+	* grub-core/net/bootp.c (parse_dhcp_vendor): Fix dhcp parse.
+
 2012-10-28  Gr=C3=A9goire Sutre  <gregoire.sutre@gmail.com>
 
 	* util/grub.d/10_netbsd.in: Fix tab indentation and make sure

=3D=3D=3D modified file 'grub-core/net/bootp.c'
--- grub-core/net/bootp.c	2012-06-21 20:20:57 +0000
+++ grub-core/net/bootp.c	2012-11-26 16:20:59 +0000
@@ -121,6 +121,8 @@
 		grub_net_add_dns_server (&s);
 		ptr +=3D 4;
 	      }
+            /*  Skip additional increment */
+            continue;
 	  }
 	  break;
 	case GRUB_NET_BOOTP_HOSTNAME:


--=_ISUXh5ir309Qs5ss7zh1KgA--


