Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6Sg0-0005qQ-4r
	for mharc-grub-devel@gnu.org; Tue, 19 May 2009 13:00:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6Sfx-0005ma-EZ
	for grub-devel@gnu.org; Tue, 19 May 2009 13:00:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6Sfs-0005gm-Hl
	for grub-devel@gnu.org; Tue, 19 May 2009 13:00:24 -0400
Received: from [199.232.76.173] (port=59152 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6Sfs-0005gb-E9
	for grub-devel@gnu.org; Tue, 19 May 2009 13:00:20 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:63222)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1M6Sfr-0004DW-N0
	for grub-devel@gnu.org; Tue, 19 May 2009 13:00:20 -0400
Received: from [85.180.16.21] (e180016021.adsl.alicedsl.de [85.180.16.21])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1M6Sfp1icN-000jDt; Tue, 19 May 2009 19:00:17 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A12DBF2.7050000@earthlink.net>
References: <4A107F87.2020009@earthlink.net> <4A108338.9000302@earthlink.net>
	<b6a2187b0905171821v5d3dcd59h54ee5867901efe17@mail.gmail.com>
	<4A12DBF2.7050000@earthlink.net>
Content-Type: text/plain
Date: Tue, 19 May 2009 19:00:16 +0200
Message-Id: <1242752416.3406.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/8iBIu4toIxrN0/TPitomBrvhHbRMkxafdNaI
	RMuOgqIQfa8Zv3j8C4Hh8itK6nQtONiR6V/HeEzYFRnj+p+2SK
	vcwt1tN/ZTF9ZBeADHXuQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Still getting segmentation fault!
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
X-List-Received-Date: Tue, 19 May 2009 17:00:26 -0000

Am Dienstag, den 19.05.2009, 12:18 -0400 schrieb BandiPat:
> Jeff Chua wrote:
> > On Mon, May 18, 2009 at 5:35 AM, BandiPat <magicpage91@earthlink.net> wrote:
> >> BandiPat wrote:
> >>> root[Y]# grub-install /dev/sda --recheck
> >>>
> >>> /usr/sbin/grub-install: line 307:   478 Segmentation fault $grub_setup
> >>> ${setup_verbose} ${setup_force} --directory=${grubdir}
> >>> --device-map=${device_map} ${install_device}
> > 
> > Same error here. Reverting back to git prior to May 05 fixes the issue.
> > 
> > Thanks,
> > Jeff.
> ---------------
> Has there been any progress made on getting the segmentation problem 
> fixed?  I've only tested to svn2225, but you guys have made several 
> changes since then.  Was one of those patches a fix for this problem?


No.
I'm not at all familiar with the partition code, so I don't have a clue
how to fix this best.
-- 
Felix Zielcke



