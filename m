Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EsxEP-0001BX-6L
	for mharc-grub-devel@gnu.org; Sun, 01 Jan 2006 02:02:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EsxEM-0001BO-3w
	for grub-devel@gnu.org; Sun, 01 Jan 2006 02:02:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EsxEI-0001BC-VX
	for grub-devel@gnu.org; Sun, 01 Jan 2006 02:02:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EsxEI-0001B9-1y
	for grub-devel@gnu.org; Sun, 01 Jan 2006 02:02:10 -0500
Received: from [69.17.117.49] (helo=webmail2.sea5.speakeasy.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EsxF7-0003tA-H4
	for grub-devel@gnu.org; Sun, 01 Jan 2006 02:03:01 -0500
Received: (qmail 10590 invoked from network); 1 Jan 2006 07:00:32 -0000
Received: from localhost (HELO webmail2) ([127.0.0.1])
	(envelope-sender <andre-smith@speakeasy.net>)
	by localhost (qmail-ldap-1.03) with SMTP
	for <grub-devel@gnu.org>; 1 Jan 2006 07:00:32 -0000
Received: from 66.93.53.89 (unverified [66.93.53.89])
	by webmail2 (VisualMail 4.0) with WEBMAIL id 31712;
	Sun, 01 Jan 2006 07:00:32 +0000
From: "Andre Smith" <andre-smith@speakeasy.net>
To: grub-devel@gnu.org
Importance: Normal
Sensitivity: Normal
Message-ID: <W985297393317121136098832@webmail2>
X-Mailer: Mintersoft VisualMail, Build 4.0.111601
X-Originating-IP: [66.93.53.89]
Date: Sun, 01 Jan 2006 07:00:32 +0000
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Subject: GRUB2 Compilation Error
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
X-List-Received-Date: Sun, 01 Jan 2006 07:02:15 -0000

I attempted to compile GRUB2 on Ubuntu Linux and I got the following mess=
age:

make: *** No rule to make target `util/powerpc/ieee1275/grub-install.in',=
 needed by `grub-install'.  Stop.

As I mentioned, I am new to the development process, but is this as simpl=
e as it seems; a make rule missing for powerpc ieee1275. I did get much f=
urther than using my Mac since Linux didn't barf on nested functions.




