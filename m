Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBQzb-0000cv-Oy
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2009 06:13:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBQzY-0000YK-OZ
	for grub-devel@gnu.org; Tue, 02 Jun 2009 06:13:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBQzT-0000QN-6c
	for grub-devel@gnu.org; Tue, 02 Jun 2009 06:13:11 -0400
Received: from [199.232.76.173] (port=41426 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBQzS-0000Q7-PH
	for grub-devel@gnu.org; Tue, 02 Jun 2009 06:13:06 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:60307)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MBQzR-0004mO-D8
	for grub-devel@gnu.org; Tue, 02 Jun 2009 06:13:06 -0400
Received: from [85.180.60.75] (e180060075.adsl.alicedsl.de [85.180.60.75])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MKuxg-1MBQzP2JRv-000cOd; Tue, 02 Jun 2009 12:13:03 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1243863443.11160.10.camel@mj>
References: <1243863443.11160.10.camel@mj>
Content-Type: text/plain
Date: Tue, 02 Jun 2009 12:13:02 +0200
Message-Id: <1243937582.3400.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/Oo24nbChXm8LodQw318BlwJEHYg79t6UNgDM
	gHSILzAZARGm6adYEdVVtScELpByokcbwGTJJ+fhLqly0Hqr+0
	cVSy/zf6xz21nNZ/h12cA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Tue, 02 Jun 2009 10:13:13 -0000

Am Montag, den 01.06.2009, 09:37 -0400 schrieb Pavel Roskin:
> It looks like savannah.gnu.org has suffered a data loss.  The last
> valid
> backup is for April.  Please see http://savannah.gnu.org/ for details.
> 
> Since now having a repository affects out effectiveness, we may opt to
> switch to a git repository.  The git service is down now, but the
> status
> report says it will be restarted soon:
> http://lists.gnu.org/archive/html/savannah-users/2009-05/msg00023.html

Savannah has recovered now:
https://savannah.gnu.org/forum/forum.php?forum_id=5828

I checked out both their SVN backups with rsync.
The April one seems to be really working but the incomplete May not:
$ svnadmin verify grub-new
svnadmin: No such revision 0
The April one is up to rev 2148.

So now we have to decide what to do.

Unfortunately Okuji already objected against git [0]
Though I don't understand why the 3-way merge could be a problem. With
SVN you even can't do local commits and with git you don't need to use
them if you have fear. Or even merging from other people like the Kernel
team does. We could still use it more like SVN.

[0] http://lists.gnu.org/archive/html/grub-devel/2007-12/msg00094.html
-- 
Felix Zielcke



