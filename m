Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KcjCG-0003mo-LD
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 12:02:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KcjCE-0003mD-V9
	for grub-devel@gnu.org; Mon, 08 Sep 2008 12:02:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KcjCB-0003ki-7k
	for grub-devel@gnu.org; Mon, 08 Sep 2008 12:02:34 -0400
Received: from [199.232.76.173] (port=53528 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KcjC8-0003kc-KF
	for grub-devel@gnu.org; Mon, 08 Sep 2008 12:02:28 -0400
Received: from bay0-omc1-s40.bay0.hotmail.com ([65.54.246.112]:8441)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pcguy11@live.com>) id 1KcjC8-0005Q7-4j
	for grub-devel@gnu.org; Mon, 08 Sep 2008 12:02:28 -0400
Received: from BAY118-W54 ([207.46.8.217]) by bay0-omc1-s40.bay0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Mon, 8 Sep 2008 09:02:26 -0700
Message-ID: <BAY118-W5495B5D8067090D0E5C0BFDB550@phx.gbl>
X-Originating-IP: [99.140.199.49]
From: Greg White <pcguy11@live.com>
To: <grub-devel@gnu.org>
Date: Mon, 8 Sep 2008 11:02:27 -0500
Importance: Normal
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 08 Sep 2008 16:02:26.0812 (UTC)
	FILETIME=[49EE3BC0:01C911CC]
X-detected-kernel: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: grub and root=label=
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
X-List-Received-Date: Mon, 08 Sep 2008 16:02:35 -0000


Hi=2C
=20
I was wondering if support for root=3Dlabel=3D is coming to grub anytime so=
on?  I found someone who wrote a patch that did this back in 2004 (http://o=
sdir.com/ml/boot-loaders.grub.bugs/2004-02/msg00105.html).  I really need a=
 way to do root=3Dlabel WITHOUT an initrd.  I have a portable USB hard driv=
e that I boot on a variety of systems.  Sometimes root is sda=2C sometimes =
sdb=2C or even sdf.  Manually editing the root=3Dline takes time=2C and mor=
e time is spent on figuring out where root is.  I am using grub 0.97 and wo=
uld be willing to switch to grub 2 if it will help me.  I did try root=3DLA=
BEL=3DWD320G in my menu.lst and it didn't work=2C (I checked the label of t=
he hard drive it is WD320G).
=20
Thanks=2C
_________________________________________________________________
See how Windows Mobile brings your life together=97at home=2C work=2C or on=
 the go.
http://clk.atdmt.com/MRT/go/msnnkwxp1020093182mrt/direct/01/=


