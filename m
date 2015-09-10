Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Za6re-0007YA-NO
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2015 14:46:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33622)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shaun.reitan@ndchost.com>) id 1Za6rb-0007Wn-Jg
	for grub-devel@gnu.org; Thu, 10 Sep 2015 14:46:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shaun.reitan@ndchost.com>) id 1Za6rX-0008EJ-E5
	for grub-devel@gnu.org; Thu, 10 Sep 2015 14:46:27 -0400
Received: from jade.ndchost.com ([204.10.36.36]:55068)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shaun.reitan@ndchost.com>) id 1Za6rX-0008E5-6n
	for grub-devel@gnu.org; Thu, 10 Sep 2015 14:46:23 -0400
Received: from staff.ndchost.com ([204.10.36.76]:51884 helo=[10.1.0.100])
	by jade.ndchost.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.85)
	(envelope-from <shaun.reitan@ndchost.com>) id 1Za6rU-00041s-Pk
	for grub-devel@gnu.org; Thu, 10 Sep 2015 11:46:20 -0700
From: "Shaun Reitan" <shaun.reitan@ndchost.com>
To: grub-devel@gnu.org
Subject: PV-Grub2 works here but doesnt work their...
Date: Thu, 10 Sep 2015 18:46:23 +0000
Message-Id: <em8035b73b-6c6b-4805-ae95-1c9f9ed4f944@ndc-wkst-2>
User-Agent: eM_Client/6.0.23181.0
Mime-Version: 1.0
Content-Type: multipart/alternative;
	boundary="------=_MB4B910A20-82E1-4994-BC45-152EB4E86B60"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - jade.ndchost.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - ndchost.com
X-Get-Message-Sender-Via: jade.ndchost.com: authenticated_id:
	shaun.reitan@ndchost.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 204.10.36.36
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
X-List-Received-Date: Thu, 10 Sep 2015 18:46:28 -0000


--------=_MB4B910A20-82E1-4994-BC45-152EB4E86B60
Content-Type: text/plain; format=flowed; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I posted this to the Xen Mailing Lists too but figured i should post=20
here as well.

We are experiencing a odd issue after we built grub2 support.  The image=
=20
we built works fine on some hosts and then just hangs on others.

I built grub2 as follows...
-------------
git clone http://git.savannah.gnu.org/cgit/grub.git
cd  grub
wget http://prgmr.com/~srn/grub2/xen-linux16.patch
patch -p1 < xen-linux16.patch
./autogen.sh
./configure --target=3Dx86_64 --with-platform=3Dxen --prefix=3D/opt/grub2
make
make install
export PATH=3D/opt/grub2/bin:/opt/grub2/sbin:$PATH

Next I built the image as follows...
---------------
cat > grub-bootstrap.cfg << EOF
normal (memdisk)/grub.cfg
EOF
cat > grub.cfg << EOF
for grubcfg in /boot/grub2/grub.cfg /boot/grub2/grub2.cfg=20
/boot/grub/grub2.cfg /boot/grub/grub.cfg /grub2/grub2.cfg /grub/grub.cfg=
=20
/etc/grub2.cfg /etc/grub.cfg ; do
    if search -s -f $grubcfg ; then
       echo "Reading (${root}$grubcfg"
       configfile $grubcfg
    fi
done
EOF
tar cf memdisk.tar grub.cfg
/opt/grub2/bin/grub-mkimage -O x86_64-xen -c grub-bootstrap.cfg -m=20
memdisk.tar -o grub2-x86_64 /opt/grub2/lib/grub/x86_64-xen/*.mod

This works fine on some of our hosts, but then just seams to hang on=20
others.  When starting the guest i see the following...

[root@devhostxxx ~]# xm create -c /home/username/vs.config
Using config file "/home/username/vs.config".
Started domain username (id=3D34)
                                  [root@devhostxxx ~]#

Then it just hangs from their.

These hosts are CentOS 6 using the CentOS-Xen RPMS. Hosts are running=20
Xen version 4.4.1-8el6 and still using xend with xm commands


Any idea what may be going on here? Or how i should go about debugging=20
this issue?

--
Shaun
--------=_MB4B910A20-82E1-4994-BC45-152EB4E86B60
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<HTML><HEAD>
<STYLE id=3DeMClientCss>BLOCKQUOTE.cite {
	PADDING-LEFT: 10px; MARGIN-LEFT: 5px; BORDER-LEFT: #cccccc 1px solid; PADD=
ING-RIGHT: 0px; MARGIN-RIGHT: 0px
}
BLOCKQUOTE.cite2 {
	MARGIN-TOP: 3px; PADDING-TOP: 0px; PADDING-LEFT: 10px; MARGIN-LEFT: 5px;=
 BORDER-LEFT: #cccccc 1px solid; PADDING-RIGHT: 0px; MARGIN-RIGHT: 0px
}
.plain PRE {
	FONT-SIZE: 100%; FONT-FAMILY: monospace; WHITE-SPACE: pre-wrap; FONT-WEIGH=
T: normal; FONT-STYLE: normal
}
.plain TT {
	FONT-SIZE: 100%; FONT-FAMILY: monospace; WHITE-SPACE: pre-wrap; FONT-WEIGH=
T: normal; FONT-STYLE: normal
}
A IMG {
	BORDER-TOP: 0px; BORDER-RIGHT: 0px; BORDER-BOTTOM: 0px; BORDER-LEFT: 0px
}
.plain PRE {
	FONT-SIZE: 12pt; FONT-FAMILY: Tahoma
}
.plain TT {
	FONT-SIZE: 12pt; FONT-FAMILY: Tahoma
}
BODY {
	FONT-SIZE: 12pt; FONT-FAMILY: Tahoma
}
</STYLE>
</HEAD>
<BODY>
<DIV>I posted this to the Xen Mailing Lists too but figured i should post=
 here as well.&nbsp; </DIV>
<DIV>&nbsp;</DIV>
<DIV><SPAN id=3Dx1b558c0a47da47e991b43ad56ee40f84>
<DIV>We are experiencing a odd issue after we built grub2 support.&nbsp;=
 The image we built works fine on some hosts and then just hangs on others.=
</DIV>
<DIV>&nbsp;</DIV>
<DIV>I built grub2 as follows...</DIV>
<DIV>-------------</DIV>
<DIV>git clone <A href=3D"http://git.savannah.gnu.org/cgit/grub.git">http:/=
/git.savannah.gnu.org/cgit/grub.git</A></DIV>
<DIV>cd&nbsp; grub</DIV>
<DIV>wget <A href=3D"http://prgmr.com/~srn/grub2/xen-linux16.patch">http://=
prgmr.com/~srn/grub2/xen-linux16.patch</A></DIV>
<DIV>patch -p1 &lt; xen-linux16.patch</DIV>
<DIV>./autogen.sh</DIV>
<DIV>./configure --target=3Dx86_64 --with-platform=3Dxen --prefix=3D/opt/gr=
ub2</DIV>
<DIV>make</DIV>
<DIV>make install</DIV>
<DIV>export PATH=3D/opt/grub2/bin:/opt/grub2/sbin:$PATH</DIV>
<DIV>&nbsp;</DIV>
<DIV>Next I built the image as follows...</DIV>
<DIV>---------------</DIV>
<DIV>cat &gt; grub-bootstrap.cfg &lt;&lt; EOF<BR>normal (memdisk)/grub.cfg<=
BR>EOF<BR></DIV>
<DIV>cat &gt; grub.cfg &lt;&lt; EOF<BR>for grubcfg in /boot/grub2/grub.cfg=
 /boot/grub2/grub2.cfg /boot/grub/grub2.cfg /boot/grub/grub.cfg /grub2/grub=
2.cfg /grub/grub.cfg /etc/grub2.cfg /etc/grub.cfg ; do<BR>&nbsp;&nbsp; if=
 search -s -f $grubcfg ; then<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; echo "Readi=
ng (${root}$grubcfg"<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; configfile $grubcfg<=
BR>&nbsp;&nbsp; fi<BR>done<BR>EOF<BR></DIV>
<DIV>tar cf memdisk.tar grub.cfg<BR>/opt/grub2/bin/grub-mkimage -O x86_64-x=
en -c grub-bootstrap.cfg -m memdisk.tar -o grub2-x86_64 /opt/grub2/lib/grub=
/x86_64-xen/*.mod<BR></DIV>
<DIV>&nbsp;</DIV>
<DIV>This works fine on some of our hosts, but then just seams to hang on=
 others.&nbsp; When starting the guest i see the following...</DIV>
<DIV>&nbsp;</DIV>
<DIV>[root@devhostxxx ~]# xm create -c /home/username/vs.config<BR>Using=
 config file "/home/username/vs.config".<BR>Started domain&nbsp;username=
 (id=3D34)<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [root@devhostxxx=
 ~]#<BR></DIV>
<DIV>&nbsp;</DIV>
<DIV>Then it just hangs from their.</DIV>
<DIV>&nbsp;</DIV>
<DIV>These hosts are CentOS 6 using the CentOS-Xen RPMS. Hosts are running=
 Xen version 4.4.1-8el6 and still using xend with xm commands</DIV>
<DIV>&nbsp;</DIV>
<DIV>&nbsp;</DIV>
<DIV>Any idea what may be going on here? Or how i should go about debugging=
 this issue?</DIV>
<DIV>&nbsp;</DIV>
<DIV id=3Dsignature_old>
<DIV style=3D"FONT-SIZE: 12pt; FONT-FAMILY: Tahoma">
<DIV>--</DIV>
<DIV>Shaun</DIV></DIV></DIV></SPAN></DIV></BODY></HTML>
--------=_MB4B910A20-82E1-4994-BC45-152EB4E86B60--


