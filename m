Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0kum-0003Uf-Fo
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2012 21:29:44 -0500
Received: from eggs.gnu.org ([140.186.70.92]:55685)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0kuk-0003U5-1W
	for grub-devel@gnu.org; Thu, 23 Feb 2012 21:29:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0kuh-0000YZ-Uv
	for grub-devel@gnu.org; Thu, 23 Feb 2012 21:29:40 -0500
Received: from nm27-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.232]:42864)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0kuh-0000YS-KP
	for grub-devel@gnu.org; Thu, 23 Feb 2012 21:29:39 -0500
Received: from [98.139.91.68] by nm27.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 02:29:38 -0000
Received: from [98.139.91.1] by tm8.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 02:29:38 -0000
Received: from [127.0.0.1] by omp1001.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 02:29:38 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 576111.74272.bm@omp1001.mail.sp2.yahoo.com
Received: (qmail 28873 invoked by uid 60001); 24 Feb 2012 02:29:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330050577; bh=VhydLcX280tfQrkr5PIi1zOmwJpP63jjVBFBAMusuPM=;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=jC5VGsRL6nLzYbgfwI1oII0PfO5WMuCWDeAh31lJe+1jsIwwHT/dB+tVlK3RLUnryQ+RdUuJEhEeYB9gNZ1wGEW/Y3kfV69H/4UdHmeoVRz2Y9iCMteLonhLIQ+fLEEB9OW+c/V7CVugUD5KjFUwIJXmXjUomEWgQlH0eSfo2WM=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=JmwBvvVXoY39BwbLdNJ5MiGdqUJRczvs11qCelVydEAzYvNIQAlagNXqvAqKT9CjCzprX8LxOT4GxIAl9++0ZepKABqx8+rCuFrAQfhvYPmJXBbWuBlpX3Lv0S8fRTvmCPHLYpqYPJpVR9kwzwtdoNPxjxl7Mg6ZjDNQuPbUdIg=;
X-YMail-OSG: aiEGU3wVM1ntJURj73C82j4pY.3AKOCiBkgIrZm8rJ.hwop
	T4sg9v3VEoAPEkzeHJl5qAHLBrQFtWzXRf3RxYpRADL7IFjLiYUZf4uCge_j
	ry2AGpPws_jUIM5bq0WjuZX.RZvE73WbC6uAO5_Lw6w2PayDDX46TCcoUH6q
	Zvjf9G_yJAuCqhrDASYoFcbcp81huIjAdOOu1TmImt69cWWxk89yHWp32ZYZ
	iakBvDA3L5qnVxBuFHGeCERV0a0drtXio_6RHRmLyuw2Afp0RYRIFH5oLMLA
	7Klz2OH7meNnRML0C5y63epVdPFInW6gPgsfV65iTDHgZUexnkIj94J0Sjei
	Erb9m_d9STZsPxSfUzb7QB6p4zFAO_Z8JD7ujaGZdHHU6ogNPRfzEBvsvV82
	hfSgt0c9afk.5chqxCJZP6wkW4boi3GV6ciWDirB_B.dw1f4dm4wEkGrHKUm t4YB_
Received: from [190.213.201.176] by web113511.mail.gq1.yahoo.com via HTTP;
	Thu, 23 Feb 2012 18:29:37 PST
X-Mailer: YahooMailWebService/0.8.116.338427
Message-ID: <1330050577.28785.YahooMailNeo@web113511.mail.gq1.yahoo.com>
Date: Thu, 23 Feb 2012 18:29:37 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Search for images within sub-directories of the theme's directory.
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.232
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
X-List-Received-Date: Fri, 24 Feb 2012 02:29:43 -0000

The following components:=0A1. image=0A2. progress_bar, and=0A=0A3. circula=
r_progress=0A=0Ahave the 'theme_dir' property.=A0 A theme designer can use =
this property to place image files within sub-directories of the theme's di=
rectory.=A0 However, 00_header searches for images only in the theme's dire=
ctory:=0A=0A=0A=A0=A0=A0=A0=A0=A0=A0 if [ x"`echo "$themedir"/*.jpg`" !=3D =
x"$themedir/*.jpg" ] || [ x"`echo "$themedir"/*.jpeg`" !=3D x"$themedir/*.j=
peg" ]; then=0A=A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cat << EOF=0A=A0=
=A0=A0=A0=A0=A0=A0 insmod jpeg=0A=A0=A0=A0=A0=A0=A0=A0 EOF=0A=A0=A0=A0 =A0=
=A0=A0=A0 fi=0A=A0=A0=A0 =A0=A0=A0=A0 if [ x"`echo "$themedir"/*.png`" !=3D=
 x"$themedir/*.png" ]; then=0A=A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 c=
at << EOF=0A=A0=A0=A0=A0=A0=A0=A0 insmod png=0A=A0=A0=A0=A0=A0=A0=A0 EOF=0A=
=A0=A0=A0 =A0=A0=A0=A0 fi=0A=A0=A0=A0 =A0=A0=A0=A0 if [ x"`echo "$themedir"=
/*.tga`" !=3D x"$themedir/*.tga" ]; then=0A=A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0 cat << EOF=0A=A0=A0=A0=A0=A0=A0=A0 insmod tga=0A=A0=A0=A0=A0=
=A0=A0=A0 EOF=0A=A0=A0=A0 =A0=A0=A0=A0 fi=0A=0APlease modify 00_header so t=
hat it will search for image files within sub-directories of the theme's di=
rectory.=0A=0A=0AThank you.=0A=0ATowheed Mohammed=0A

