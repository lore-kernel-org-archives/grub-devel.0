Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3jTn-0007QJ-HB
	for mharc-grub-devel@gnu.org; Sat, 03 Mar 2012 02:34:11 -0500
Received: from eggs.gnu.org ([208.118.235.92]:45554)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1S3jTk-0007Q6-Sp
	for grub-devel@gnu.org; Sat, 03 Mar 2012 02:34:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1S3jTi-0006BP-P7
	for grub-devel@gnu.org; Sat, 03 Mar 2012 02:34:08 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:27022)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1S3jTi-0006Al-Iv
	for grub-devel@gnu.org; Sat, 03 Mar 2012 02:34:06 -0500
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q237Y1cZ009284
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 3 Mar 2012 07:34:01 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by ucsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q237Y0ZJ002517
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 3 Mar 2012 07:34:01 GMT
Received: from abhmt101.oracle.com (abhmt101.oracle.com [141.146.116.53])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q237Xxue030772
	for <grub-devel@gnu.org>; Sat, 3 Mar 2012 01:34:00 -0600
Received: from dhcp-whq-twvpn-1-vpnpool-10-159-218-141.vpn.oracle.com
	(/10.159.218.141) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 02 Mar 2012 23:33:59 -0800
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: default menuentry matching similar entries is broken
Date: Fri, 2 Mar 2012 23:33:52 -0800
Message-Id: <BD0AA701-E11B-4396-A7C2-8309DD7C0A61@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Apple Message framework v1084)
X-Mailer: Apple Mail (2.1084)
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-CT-RefId: str=0001.0A090208.4F51C96A.000C,ss=1,re=0.000,fgs=0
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
X-List-Received-Date: Sat, 03 Mar 2012 07:34:10 -0000

Hi,

  This code in menu.c::menuentry_eq() looks wrong:

{
  const char *ptr1, *ptr2;
  ptr1 =3D title;
  ptr2 =3D spec;
  while (1)
    {
      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>' && *ptr1 =3D=3D 0)
        return 1;
      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>')
        return 0;
      if (*ptr2 =3D=3D '>')
        ptr2++;
      if (*ptr1 !=3D *ptr2)
        return 0;
      if (*ptr1 =3D=3D 0)   <----
        return 1;
      ptr1++;
      ptr2++;
    }
}


  Specifically, if there are two menuentries that differ by adding =
characters, this function will match the wrong one, i.e.:

set default=3D'entry a with more words'

menuentry "entry a" {
}

menuentry "entry a with more words" {
}

 The default that will be booted will the the first one, which is =
clearly wrong.

  Why was the *ptr1 =3D=3D 0 code added?  Also, what's the deal with the =
'>' characters?  What are they supposed to do? I can't seem to find the =
use of '>'  documented anywhere.

 Thanks,
 --S=

