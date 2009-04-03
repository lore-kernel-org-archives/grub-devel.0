Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LphJX-00069f-2w
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 07:11:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LphJV-000697-62
	for grub-devel@gnu.org; Fri, 03 Apr 2009 07:11:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LphJP-00068m-NC
	for grub-devel@gnu.org; Fri, 03 Apr 2009 07:11:55 -0400
Received: from [199.232.76.173] (port=39040 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LphJP-00068j-Gi
	for grub-devel@gnu.org; Fri, 03 Apr 2009 07:11:51 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:63634)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LphJP-0003h9-1x
	for grub-devel@gnu.org; Fri, 03 Apr 2009 07:11:51 -0400
Received: from [85.180.24.159] (e180024159.adsl.alicedsl.de [85.180.24.159])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1LphJM2Koa-0004u8; Fri, 03 Apr 2009 13:11:48 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1238443459.6969.106.camel@localhost.localdomain>
References: <1238443459.6969.106.camel@localhost.localdomain>
Content-Type: text/plain
Date: Fri, 03 Apr 2009 12:11:58 +0200
Message-Id: <1238753518.3487.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/5E+kiT4aXW35qXfR9torOIJ5JaqTHphzZix4
	OgJ9TpFJABtjkVXeohflPVGIkDWKmee5wqbCwwtqjNl4ixF9bM
	LuxBEjWFaZ1AY+QbF4hjdV6/M2j0/cd
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Raid 5 on raw disk install is broken.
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
X-List-Received-Date: Fri, 03 Apr 2009 11:11:57 -0000

Am Dienstag, den 31.03.2009, 09:04 +1300 schrieb Centurion Computer
Technology (2005) Ltd:

Hi,

> Also,  can someone point me to the resources I need so I can build the
> debian package out of the svn tree?

just checkout `svn://svn.debian.org/svn/pkg-grub/grub2/trunk' into your
grub2 svn directory and then you can use dpkg-buildpackage or debuild to
create the Debian packages.

-- 
Felix Zielcke



