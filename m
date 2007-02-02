Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HCuZQ-0002e0-9Z
	for mharc-grub-devel@gnu.org; Fri, 02 Feb 2007 04:19:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HCuZO-0002bp-2Y
	for grub-devel@gnu.org; Fri, 02 Feb 2007 04:18:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HCuZK-0002aO-Qh
	for grub-devel@gnu.org; Fri, 02 Feb 2007 04:18:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HCuZK-0002aI-J0
	for grub-devel@gnu.org; Fri, 02 Feb 2007 04:18:54 -0500
Received: from [202.54.124.203] (helo=rediffmail.com)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1HCuZJ-0004gV-OS
	for grub-devel@gnu.org; Fri, 02 Feb 2007 04:18:54 -0500
Received: (qmail 4688 invoked by uid 510); 2 Feb 2007 09:15:55 -0000
Comment: DomainKeys? See http://antispam.yahoo.com/domainkeys
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=redf; d=rediffmail.com;
	b=sNGr+7YF5rve9BhmByG+Z/MkjZ4GI31NlP5QBqjyUEjeIytcR8qXcyFFiS7Dq7IiMyVh/xNKzmi+8piQuf0mwCrhJwa7WSYZrgbsP7W0xYOFzJmezJy2UU2LaAEq3jn7dRSiz4GfQjCxqb7pR0MnnvTh2SmRpjbmhpZ0aejP9SE=
	; 
Date: 2 Feb 2007 09:15:55 -0000
Message-ID: <20070202091555.4686.qmail@webmail57.rediffmail.com>
Received: from unknown (220.225.137.249) by rediffmail.com via HTTP;
	02 feb 2007 09:15:55 -0000
MIME-Version: 1.0
From: "jayanth" <gjayanth8@rediffmail.com>
To: grub-devel@gnu.org
Content-type: multipart/alternative;
	boundary="Next_1170407755---0-202.54.124.203-4684"
X-detected-kernel: Linux 2.6? (barebone, rare!)
Subject: libparted integration with grub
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
X-List-Received-Date: Fri, 02 Feb 2007 09:18:58 -0000

 This is a multipart mime message


--Next_1170407755---0-202.54.124.203-4684
Content-type: text/plain;
	charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi,=0AI am working on using the libparted library in grub. I have completed=
 the basic work and am able to use the library to disply the partition info=
rmation, remove partitions, toggle partiton flags etc. I am currently to tr=
ying to create partitions for whichc the ext2 filesystem need uuids. I woul=
d like to have suggestions on how to go about doing it. I can use the sysem=
 time?? is it alone sufficient?? is there some way of getting the MAC addre=
ss of the system from grub??=0AThanks =0AJayanth=0A
--Next_1170407755---0-202.54.124.203-4684
Content-type: text/html;
	charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<P>=0AHi,<BR>=0AI am working on using the libparted library in grub. I have=
 completed the basic work and am able to use the library to disply the part=
ition information, remove partitions, toggle partiton flags etc. I am curre=
ntly to trying to create partitions for whichc the ext2 filesystem need uui=
ds. I would like to have suggestions on how to go about doing it. I can use=
 the sysem time?? is it alone sufficient?? is there some way of getting the=
 MAC address of the system from grub??<BR>=0AThanks <BR>=0AJayanth<BR>=0A=
=0A</P>=0A<br><br>=0A<a href=3D"http://adworks.rediff.com/cgi-bin/AdWorks/s=
igclick.cgi/www.rediff.com/signature-home.htm/1507191490@Middle5?PARTNER=3D=
3"><IMG SRC=3D"http://adworks.rediff.com/cgi-bin/AdWorks/sigimpress.cgi/www=
.rediff.com/signature-home.htm/1963059423@Middle5?OAS_query=3Dnull&PARTNER=
=3D3" BORDER=3D0 VSPACE=3D0 HSPACE=3D0></a>=0A
--Next_1170407755---0-202.54.124.203-4684--



