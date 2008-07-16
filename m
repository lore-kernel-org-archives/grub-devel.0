Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJB3O-0000VU-67
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 13:44:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJB3L-0000UF-Ur
	for grub-devel@gnu.org; Wed, 16 Jul 2008 13:44:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJB3I-0000SU-Rw
	for grub-devel@gnu.org; Wed, 16 Jul 2008 13:44:35 -0400
Received: from [199.232.76.173] (port=50086 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJB3I-0000SQ-Pp
	for grub-devel@gnu.org; Wed, 16 Jul 2008 13:44:32 -0400
Received: from moutng.kundenserver.de ([212.227.126.174]:60042)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KJB3I-0001HH-FA
	for grub-devel@gnu.org; Wed, 16 Jul 2008 13:44:32 -0400
Received: from fz (e180023049.adsl.alicedsl.de [85.180.23.49])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1KJB3H14XZ-00011X; Wed, 16 Jul 2008 19:44:31 +0200
Message-ID: <EBD0C81046554CEC91EBBC94BB75E3A6@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <20080702142245.GA21064@thorin><1215027160.9353.125.camel@localhost><20080703140211.GA19341@thorin><1215104875.8123.23.camel@localhost><20080704000829.GE4074@thorin><1215135163.26019.44.camel@localhost><20080704142125.GC2663@thorin><1215182702.26019.130.camel@localhost><20080704185723.GB32625@thorin><1215204095.26019.142.camel@localhost><20080705120757.GA1647@thorin><1215282973.26019.183.camel@localhost><1216220945.13612.13.camel@localhost><C1915CE4533B47129A352F88C937B29F@fz><1216226289.13612.38.camel@localhost><D37BB7FADAB14EE4B617FD5E4160F5BE@fz>
	<D278E38D5C0849779140156145DB3E5D@fz>
Date: Wed, 16 Jul 2008 19:44:24 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="utf-8"; reply-type=response
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1/4tk7o0zBHDnECGljBmFUg+wTyRlbvPKJhEba
	QeZk90YQbKDrLYfUqlcnTFYc0cAT8J5DR+7svHnYx9q/KpW/xP
	Ujj6/g6F7kZ+sls64j1RhDfRUJQ+ITG
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Wed, 16 Jul 2008 17:44:36 -0000


> Oh well I should have used grep with -i
> meta_bg and META_BG does make a difference
>
> Anyway in release-notes I now found this:
>
> Add support for the an alternative block group descriptor layout which
> allows for on-line resizing without needing to prepare the filesystem
> in advance.  (This is the incomat feature flag meta_bg.)
>
> So it seems you'll have sooner or later to worry about that.
> But I still think it's currently not that important to implement it, 
> because it's currently not compatible with resize_inode
>

I should really take me more time for such things, but I think it's at least 
better then sending the same mail twice :)
(Robert Millan knows why I say this)

Anyway I thought that the release-notes are just for the current release not 
complete list for every like NEWS or even the changelog
This entry is from version 1.30 dated October 31, 2002
So I think resize_inode has completly replaced meta_bg
It's at least not mentioned anymore in the mke2fs(8) man page or even set by 
mke2fs.conf
But probably the question remains, if grub should ignore it or reject it if 
it's set
 



