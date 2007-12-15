Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3ksL-0001U6-B5
	for mharc-grub-devel@gnu.org; Sat, 15 Dec 2007 23:13:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3ksJ-0001Sh-Kq
	for grub-devel@gnu.org; Sat, 15 Dec 2007 23:13:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3ksH-0001R4-BS
	for grub-devel@gnu.org; Sat, 15 Dec 2007 23:13:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3ksH-0001Qu-33
	for grub-devel@gnu.org; Sat, 15 Dec 2007 23:13:09 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J3jpZ-00074c-5H
	for grub-devel@gnu.org; Sat, 15 Dec 2007 22:06:18 -0500
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1J3Ugb-00080s-62
	for grub-devel@gnu.org; Sat, 15 Dec 2007 05:56:01 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J3Ufc-0000aN-Gd
	for grub-devel@gnu.org; Sat, 15 Dec 2007 11:55:00 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J3UfV-0004KC-RT
	for grub-devel@gnu.org; Sat, 15 Dec 2007 11:54:53 +0100
Date: Sat, 15 Dec 2007 11:54:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071215105453.GB16364@thorin>
References: <1196963148.15804.44.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1196963148.15804.44.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Switching to git?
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
X-List-Received-Date: Sun, 16 Dec 2007 04:13:11 -0000



So it seems nobody objected.  What do we need to proceed?


On Thu, Dec 06, 2007 at 12:45:48PM -0500, Pavel Roskin wrote:
> Hello!
> 
> This is a reaction to the "BTS overhaul" post, I just don't want to
> hijack the thread with a separate topic.
> 
> If someone asked me what is the project that is not using git but would
> benefit from it most, I would say it's GRUB.
> 
> First and foremost, git (together with StGIT and other tools) relieves
> the pressure to commit.  CVS and Subversion allow to work with only one
> patch at a time.  I can have only one patch applied to the working
> directory if I want to commit one of the patches safely.  There is no
> support for refining series of patches.  StGIT exists precisely for
> that, and even bare git is getting better at that.
> 
> Another closely related advantage is that git allows parallel
> development.  Branching is built in from the beginning.  There are
> unofficial forks of GRUB 1 already (such as grub4dos).  git would help
> turn forks into branches, bring them under one roof and eventually allow
> merging all useful features together.
> 
> Not to be overlooked it the git-bisect command.  No amount of code
> review can prevent bugs, especially for software that interacts with
> "black box" firmware and hardware.  Having an effective mechanism for
> bug isolation is essential.
> 
> Tools for viewing history of the git repository, such as qgit, gitk and
> tig have no equivalents for CVS.  And the tools for mailing series of
> patches are great time savers.  git is actively developed and has a
> vibrant community.  Yet it's well past the point where major
> incompatibilities are routinely introduced.
> 
> Other GNU projects have switched to git.  Savannah supports git.  The
> list of the GNU projects using git is pretty impressive:
> http://git.sv.gnu.org/gitweb/
> 
> I think GNU GRUB would be a welcome addition.
> 
> -- 
> Regards,
> Pavel Roskin
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


