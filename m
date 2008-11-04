Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxQWa-00052Y-Rg
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 13:21:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxQWY-0004zp-7L
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:21:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxQWW-0004zD-Jo
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:21:05 -0500
Received: from [199.232.76.173] (port=40032 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxQWW-0004zA-63
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:21:04 -0500
Received: from igw3.br.ibm.com ([32.104.18.26]:60771)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1KxQWV-0003KF-Hi
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:21:04 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw3.br.ibm.com (Postfix) with ESMTP id B54DB3900A1
	for <grub-devel@gnu.org>; Tue,  4 Nov 2008 16:19:31 -0200 (BRDT)
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.18.232.46])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mA4IKeMw4177952
	for <grub-devel@gnu.org>; Tue, 4 Nov 2008 15:20:40 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mA4IL1PN022643
	for <grub-devel@gnu.org>; Tue, 4 Nov 2008 16:21:01 -0200
Received: from [9.18.253.73] (dyn536766.br.ibm.com [9.18.253.73])
	by d24av01.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mA4IL0tL022640; Tue, 4 Nov 2008 16:21:00 -0200
From: Manoel <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1225822685.6767.28.camel@manoel-laptop>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224784802.9254.56.camel@manoel-laptop>
	<1224788935.16720.38.camel@localhost.localdomain>
	<1224885201.7358.53.camel@manoel-laptop> <1225127982.4991.7.camel@dv>
	<1225814725.6767.20.camel@manoel-laptop>
	<1225815138.15410.19.camel@localhost.localdomain>
	<1225822685.6767.28.camel@manoel-laptop>
Content-Type: multipart/mixed; boundary="=-AsStHniRjbZm5NtlWmK9"
Date: Tue, 04 Nov 2008 16:21:00 -0200
Message-Id: <1225822860.6767.31.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
Cc: Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>,
	Hollis Blanchard <hollisb@us.ibm.com>
Subject: Re: PPC64 mlongcall gcc flag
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
X-List-Received-Date: Tue, 04 Nov 2008 18:21:06 -0000


--=-AsStHniRjbZm5NtlWmK9
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

sorry, forgot the patch.

On Tue, 2008-11-04 at 16:18 -0200, Manoel wrote:
> I did this patch to add a  gcc flag to the modules compilation. Is that
> the correct place to put this flag?
> 
> Also I would like to know what the command "cursor-on" and "cursor-off"
> do in OLPC firmware (they dont exist in PowerPC firmware). 
> How can I attain the same functionality in PowerPC machine? Or is it
> unnecessary in PowerPC firmware?
> 
> 

--=-AsStHniRjbZm5NtlWmK9
Content-Disposition: attachment; filename="flag.patch"
Content-Type: text/x-patch; name="flag.patch"; charset="UTF-8"
Content-Transfer-Encoding: 7bit

Index: Makefile.in
===================================================================
--- Makefile.in	(revision 1893)
+++ Makefile.in	(working copy)
@@ -65,7 +65,7 @@
 CPPFLAGS = @CPPFLAGS@ -I$(builddir) -I$(builddir)/include -I$(srcdir)/include -Wall -W \
 	 -DGRUB_LIBDIR=\"$(pkglibdir)\"
 TARGET_CC = @TARGET_CC@
-TARGET_CFLAGS = @TARGET_CFLAGS@
+TARGET_CFLAGS = @TARGET_CFLAGS@ -mlongcall
 TARGET_CPPFLAGS = @TARGET_CPPFLAGS@ -I$(builddir) -I$(builddir)/include -I$(srcdir)/include \
 	-Wall -W
 TARGET_LDFLAGS = @TARGET_LDFLAGS@
 static void

--=-AsStHniRjbZm5NtlWmK9--



