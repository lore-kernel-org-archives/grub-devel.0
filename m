Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pb8jZ-00021c-U3
	for mharc-grub-devel@gnu.org; Fri, 07 Jan 2011 04:35:46 -0500
Received: from [140.186.70.92] (port=45302 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pb8jW-0001zp-NB
	for grub-devel@gnu.org; Fri, 07 Jan 2011 04:35:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Pb8jV-0007fl-J1
	for grub-devel@gnu.org; Fri, 07 Jan 2011 04:35:42 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:55343)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Pb8jV-0007fb-Bp
	for grub-devel@gnu.org; Fri, 07 Jan 2011 04:35:41 -0500
Received: by wyj26 with SMTP id 26so17991031wyj.0
	for <grub-devel@gnu.org>; Fri, 07 Jan 2011 01:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type;
	bh=Sy024pPzMbR+/7j+VZnZzzNVOKgIq+xPBKwMvfHfOsw=;
	b=MGApYm/O8+E099DqUhCm9kOgv7/+jbrMx5A7JRgRoZ8tdv2QVbNor/RR3misQK90OD
	c+rMSzNickyrhMDAyXqkFZdpFkqGXHQaxyyE7hZVuB9SSJGJWR8WwWNiVstkCYenN51L
	eoXsMzDM+1ZU6YG5q9mJUgRnp2wWe4zBakaPw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type;
	b=jYpJx+BFUUtHyLvGjM0tUDSRIX9q1kxfnodUyg66AYzzACNeYmvW8VZDD8mwJaLAnn
	6bvuNC9pL5V4Zw9/OZ5U8SafJysI593QD0kN4JSv4u2rWux09/Rpm6pFP83GT7g2x6g8
	Cl7rDlP5SAIVmcioEZG35y9Wys2Ge2CIGS5UY=
Received: by 10.216.205.94 with SMTP id i72mr1271876weo.71.1294392940260;
	Fri, 07 Jan 2011 01:35:40 -0800 (PST)
Received: from [147.210.128.210] (laptop-147-210-128-210.labri.fr
	[147.210.128.210])
	by mx.google.com with ESMTPS id t11sm11698680wes.17.2011.01.07.01.35.39
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 07 Jan 2011 01:35:39 -0800 (PST)
Message-ID: <4D26DE69.5080106@gmail.com>
Date: Fri, 07 Jan 2011 10:35:37 +0100
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; NetBSD i386; en-US;
	rv:1.9.2.11) Gecko/20101130 Lightning/1.0b3pre Lanikai/3.1.5
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="------------020504030403060700070601"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Reserved first sector for UFS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 07 Jan 2011 09:35:43 -0000

This is a multi-part message in MIME format.
--------------020504030403060700070601
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit

Isn't the first sector reserved for the boot block in UFS?

Grégoire

--------------020504030403060700070601
Content-Type: text/plain;
 name="grub-ufs.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="grub-ufs.diff"

=== modified file 'grub-core/fs/ufs.c'
--- grub-core/fs/ufs.c	2010-10-16 20:16:52 +0000
+++ grub-core/fs/ufs.c	2011-01-07 09:31:49 +0000
@@ -786,6 +786,9 @@ static struct grub_fs grub_ufs_fs =
 #endif
     .uuid = grub_ufs_uuid,
     .mtime = grub_ufs_mtime,
+#ifdef GRUB_UTIL
+    .reserved_first_sector = 1,
+#endif
     .next = 0
   };
 


--------------020504030403060700070601--

