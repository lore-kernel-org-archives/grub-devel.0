Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCuED-0003Cj-P7
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2009 07:10:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCuEB-0003Au-50
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:10:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCuE6-00035u-6G
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:10:38 -0500
Received: from [199.232.76.173] (port=51333 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCuE5-00035g-Nr
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:10:33 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:56204 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NCuE5-0005ka-7P
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:10:33 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCuDz-0003h2-Tt
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:10:29 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCuDz-00006O-6v
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:10:27 +0100
Date: Tue, 24 Nov 2009 13:10:27 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091124121027.GA317@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: fonts for gfxmenu, help needed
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
X-List-Received-Date: Tue, 24 Nov 2009 12:10:39 -0000


Hi,

Help is needed in order to provide the last bit that will make gfxmenu
functional: fonts of multiple sizes.

The sample tarball at http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz
includes a set of prebuilt fonts.  They were built using a Java utility
which ended up being replaced with grub-mkfont in our repository.

In order to provide the basic infrastructure so that theme authors can
begin developing their artwork, we need GRUB to build fonts from the original
unifont files (unifont.bdf or unifont.pcf.gz).

Can someone figure out appropiate parameters for grub-mkfont, such that
when applied on unifont.bdf or unifont.pcf.gz they will output suitable
PF2 font files?  A font file is suitable if it can be used to replace the
prebuilt ones in overlay_2009-07-19.tar.gz and its themes can still use
them.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


