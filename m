Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S6S5n-0007SE-J7
	for mharc-grub-devel@gnu.org; Sat, 10 Mar 2012 14:36:39 -0500
Received: from eggs.gnu.org ([208.118.235.92]:37104)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <william.bittner@gmail.com>) id 1S6S5l-0007RQ-6N
	for grub-devel@gnu.org; Sat, 10 Mar 2012 14:36:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <william.bittner@gmail.com>) id 1S6S5i-0005EM-AN
	for grub-devel@gnu.org; Sat, 10 Mar 2012 14:36:36 -0500
Received: from mail-lb0-f169.google.com ([209.85.217.169]:43802)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <william.bittner@gmail.com>) id 1S6S5i-0005E4-0Q
	for grub-devel@gnu.org; Sat, 10 Mar 2012 14:36:34 -0500
Received: by lbbgf7 with SMTP id gf7so744543lbb.0
	for <grub-devel@gnu.org>; Sat, 10 Mar 2012 11:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=sOlLIBYetdG+MhGBYxIJqMHLJPrTq9Kh32A5SQUaizw=;
	b=PBNA4A2IeIZPIlIRzN1vx5Dk5AJqRu6mcxkU9mDaKAMfF+TnuTkzl5CQ5FkzjtZ1H3
	DEsHUOba7mWqjZI6kDvxPf0/iA0Hihq0VkHy55Nfny359K1klb2BpsopeZacIW8Q85Ek
	gnKLdE8UqHT1J5z1Hk57ZgwDtkPOCdJEKDWfUr5q4mYC8Sol/JXeIiQMCIbaIvW6kfVf
	KoX5+wqZEcsnRmdiTNOa1gYaIymSoFnMkvXWBpDntj91Roi4C7h4GSZV0c/Tz+ACbMx9
	qtdB5DVKcVSPnxUEDQBDcHnKg/Qp6vLatuExGZ0/aBO33s1off23tU0AMfcuYzQlW7Pa
	q/7A==
MIME-Version: 1.0
Received: by 10.152.128.163 with SMTP id np3mr4975064lab.51.1331408190883;
	Sat, 10 Mar 2012 11:36:30 -0800 (PST)
Received: by 10.112.67.36 with HTTP; Sat, 10 Mar 2012 11:36:30 -0800 (PST)
Date: Sat, 10 Mar 2012 19:36:30 +0000
Message-ID: <CAHtwe=81PaN_eQH66YyLNEuOpvVy7+7NMwnBXvcz1vNRyaWJ7w@mail.gmail.com>
Subject: import_unicode.py
From: William Bittner <william.bittner@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.217.169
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
X-List-Received-Date: Sat, 10 Mar 2012 19:36:38 -0000

Hi,
  A line in import_unicode.py was breaking my build. Just a simple
fix. Thanks. Sorry if the patch format is not correct.  I couldn't
find directions on how the mailing list wants their patches. Thanks.

---------- Forwarded message ----------
From: root <root@tripl3fault.com>
Date: Sat, Mar 10, 2012 at 7:32 PM
Subject: Grub2 patch
To: william.bittner@gmail.com


=3D=3D=3D modified file 'util/import_unicode.py'
--- util/import_unicode.py =A0 =A0 =A02011-12-25 15:03:42 +0000
+++ util/import_unicode.py =A0 =A0 =A02012-03-10 13:33:42 +0000
@@ -135,7 +135,7 @@
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0lastcombtype, lastmirrortype, \
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0lastjoin)))
=A0 =A0 =A0 =A0 =A0 =A0 if lastcode - begincode + 1 >=3D 0x200:
- =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0print "Too long range"
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0print("Too long range")
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 raise
=A0 =A0 =A0 =A0 begincode =3D curcode
=A0 =A0 lastcode =3D curcode




--
William K. Bittner
william.bittner@gmail.com
Senior, Physics & Mathematics
Research Assistant, High Energy Physics Group A
Florida Institute of Technology

