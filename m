Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NA72o-00077u-VT
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2009 14:15:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NA72n-00076i-2O
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:15:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NA72i-00073b-Df
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:15:20 -0500
Received: from [199.232.76.173] (port=34753 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NA72i-00073Q-41
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:15:16 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46164 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NA72h-0007IB-Rc
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:15:16 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NA72e-0003gf-Uk; Mon, 16 Nov 2009 20:15:13 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NA72e-0008Bu-1k; Mon, 16 Nov 2009 20:15:12 +0100
Date: Mon, 16 Nov 2009 20:15:12 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091116191512.GA31473@thorin>
References: <20091115231355.GA11962@thorin> <20091115235909.GA12905@thorin>
	<20091116002303.GV28534@riva.ucam.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="0F1p//8PRICkK4MW"
Content-Disposition: inline
In-Reply-To: <20091116002303.GV28534@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Jordi Mallach <jordi@sindominio.net>,
	Carles Pina i Estany <carles@pina.cat>
Subject: Re: gettext in build system
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 Nov 2009 19:15:21 -0000


--0F1p//8PRICkK4MW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 16, 2009 at 12:23:04AM +0000, Colin Watson wrote:
> > > +  textdomain ("grub");
> > 
> > What's the usual way to handle this?  TEXTDOMAIN macro?
> 
> I usually use textdomain (PACKAGE).

It's a bit unusual that we don't have PACKAGE.  This is usually provided
by aclocal via AM_INIT_AUTOMAKE(), so I guess it's time to start
auto-generating aclocal.m4, as with attached patch.

Comments?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."

--0F1p//8PRICkK4MW
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="aclocal.diff"

2009-11-16  Robert Millan  <rmh.grub@aybabtu.com>

	* aclocal.m4: Move from here ...
	* acinclude.m4: ... to here.
	* autogen.sh: Add call to `aclocal'.
	* configure.ac: Add AM_INIT_AUTOMAKE() after AC_INIT() call.

=== renamed file 'aclocal.m4' => 'acinclude.m4'
=== modified file 'autogen.sh'
--- autogen.sh	2009-11-08 16:43:36 +0000
+++ autogen.sh	2009-11-16 19:01:50 +0000
@@ -2,6 +2,7 @@
 
 set -e
 
+aclocal
 autoconf
 autoheader
 echo timestamp > stamp-h.in

=== modified file 'configure.ac'
--- configure.ac	2009-11-09 19:58:24 +0000
+++ configure.ac	2009-11-16 19:00:41 +0000
@@ -32,6 +32,7 @@ dnl type.
 
 
 AC_INIT([GRUB],[1.97],[bug-grub@gnu.org])
+AM_INIT_AUTOMAKE()
 AC_PREREQ(2.59d)
 AC_CONFIG_SRCDIR([include/grub/dl.h])
 AC_CONFIG_HEADER([config.h])


--0F1p//8PRICkK4MW--


