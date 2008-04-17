Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmSvW-0001H7-5y
	for mharc-grub-devel@gnu.org; Thu, 17 Apr 2008 08:09:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmSvU-0001Fh-MH
	for grub-devel@gnu.org; Thu, 17 Apr 2008 08:09:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmSvT-0001E1-9K
	for grub-devel@gnu.org; Thu, 17 Apr 2008 08:09:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmSvT-0001Dt-4P
	for grub-devel@gnu.org; Thu, 17 Apr 2008 08:09:15 -0400
Received: from mx1.redhat.com ([66.187.233.31])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lkundrak@redhat.com>) id 1JmSec-0005MP-P3
	for grub-devel@gnu.org; Thu, 17 Apr 2008 07:51:50 -0400
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.13.8/8.13.8) with ESMTP id m3HBpoxd018697
	for <grub-devel@gnu.org>; Thu, 17 Apr 2008 07:51:50 -0400
Received: from pobox.stuttgart.redhat.com (pobox.stuttgart.redhat.com
	[172.16.2.10])
	by int-mx1.corp.redhat.com (8.13.1/8.13.1) with ESMTP id m3HBpn2W009508
	for <grub-devel@gnu.org>; Thu, 17 Apr 2008 07:51:50 -0400
Received: from [10.34.1.17] (gopher.brq.redhat.com [10.34.1.17])
	by pobox.stuttgart.redhat.com (8.13.1/8.13.1) with ESMTP id
	m3HBpnHh031730
	for <grub-devel@gnu.org>; Thu, 17 Apr 2008 07:51:49 -0400
From: Lubomir Kundrak <lkundrak@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1208286266.23118.6.camel@dv>
References: <1208212910.3971.53.camel@localhost.localdomain>
	<20080415133501.GF21548@thorin>  <1208286266.23118.6.camel@dv>
Content-Type: text/plain
Organization: Red Hat Inc.
Date: Thu, 17 Apr 2008 13:51:51 +0200
Message-Id: <1208433111.770.40.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-3.fc8) 
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.58 on 172.16.52.254
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Preserve build IDs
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
X-List-Received-Date: Thu, 17 Apr 2008 12:09:16 -0000


On Tue, 2008-04-15 at 15:04 -0400, Pavel Roskin wrote:
> On Tue, 2008-04-15 at 15:35 +0200, Robert Millan wrote:
> > On Tue, Apr 15, 2008 at 12:41:50AM +0200, Lubomir Kundrak wrote:
> > > This will make Fedora packagers have good sleep. I think we discussed
> > > this already on the list. Rationale behind disabling build-ids
> > > completely was that it caused images to grow a lot. Correct solution is
> > > to disable it from images only and let it exists in elf files for
> > > debugging purposes.
> > > 
> > > 2008-04-15  Lubomir Kundrak  <lkundrak@redhat.com>
> > > 
> > > 	* aclocal.m4 (grub_PROG_OBJCOPY_ABSOLUTE): take only .text
> > > 	section into account, newer toolchains generate unique build ids
> > > 	* configure.ac: remove the test for --build-id=none acceptance,
> > > 	we want build ids to bre preserved
> > > 	* genmk.rb: add -R .note.gnu.build-id to objcopy, so build id
> > > 	far from other sections don't cause the raw binary images grow
> > > 	size
> > 
> > Looks good to me.  Pavel will probably know better though.
> 
> Looks good to me too.  There is a bug in objcopy if it's used without
> stripping the build ID.  But if we are stripping it, there should be no
> problem with it.

Actually that turned to not being a bug, if I recall correctly. It was
just that in plain flat binary files there's really no way to express
emptiness other by padding with zeroes.

However this is irrelevant since we no longer include that in the plain
binary files. There's little use of it anyways, as it would not be
possible to look it up in the file, given it resides in own section in
ELF, and plain binaries really have no sections.

Thanks,
-- 
Lubomir Kundrak (Red Hat Security Response Team)



