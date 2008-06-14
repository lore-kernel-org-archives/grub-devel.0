Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7Y3u-00013y-FE
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 11:53:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7Y3s-00012E-OC
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:53:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7Y3r-00010r-LH
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:53:04 -0400
Received: from [199.232.76.173] (port=59812 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7Y3r-00010h-Ec
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:53:03 -0400
Received: from mx20.gnu.org ([199.232.41.8]:39553)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K7XVu-0004KK-JX
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:17:58 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1K7UB5-0007Yp-7B
	for grub-devel@gnu.org; Sat, 14 Jun 2008 07:44:15 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K7U97-0000iE-HA
	for grub-devel@gnu.org; Sat, 14 Jun 2008 13:42:14 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K7UAa-0001X7-Hy
	for grub-devel@gnu.org; Sat, 14 Jun 2008 13:43:44 +0200
Date: Sat, 14 Jun 2008 13:43:44 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080614114344.GB5636@thorin>
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
	<1213388057.21899.20.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1213388057.21899.20.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Sat, 14 Jun 2008 15:53:05 -0000

On Fri, Jun 13, 2008 at 04:14:17PM -0400, Pavel Roskin wrote:
> 
> Your patch should fix the issue with hardcoding block locations, if I
> understand correctly.

Notice that hardcoding block locations only happens when core.img doesn't
fit in the post-mbr area.

Which is a situation we should try to avoid by making core.img small, which
means a smaller ext2.mod also helps ;-)

> I was asking where journal support would be beneficial in userspace at
> all.  And it has to be asked if journal support is useful at the boot
> time.
> 
> We have some code that is hard to get right and hard to test.  Yet it
> will be run every time an unclean ext3 filesystem is found at the boot
> time.  What are we gaining?  What is the situation where using the
> journal is beneficial?  How likely is it to happen?  Is it possible that
> we may be better off not using the journal?  How likely is that?
> 
> The standard use of the journal is to make the filesystem consistent
> after an unclean shutdown without having to run a time-consuming fsck.
> Since grub is not writing anything to the disk, consistency is not
> really important.  What's important got grub is reliability and ability
> to access all files on the filesystem.
> 
> > btw, the reiserfs driver is a little strange, it don't follow the
> > normal path of grub_fshelp_read_file, perhaps we just disable the
> > journal at the moment.
> 
> My impression is that we need to make journal support experimental and
> disabled by default for both ext3 and reiserfs.  It should only be
> enabled by default if there are a good arguments why it's useful and a
> testsuite to prove that it's reliable.

How about a separate module?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


