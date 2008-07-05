Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFAlP-00031E-Fa
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 12:37:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFAlN-0002zM-QE
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:37:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFAlM-0002xH-0x
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:37:29 -0400
Received: from [199.232.76.173] (port=33741 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFAlL-0002x1-Ol
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:37:27 -0400
Received: from mx20.gnu.org ([199.232.41.8]:22299)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KFAlH-0001bu-Kd
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:37:24 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1KF6fz-0002L6-6y
	for grub-devel@gnu.org; Sat, 05 Jul 2008 08:15:39 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KF6bs-0005gU-Lp
	for grub-devel@gnu.org; Sat, 05 Jul 2008 14:11:24 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KF6fN-0000cg-5y
	for grub-devel@gnu.org; Sat, 05 Jul 2008 14:15:01 +0200
Date: Sat, 5 Jul 2008 14:15:01 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080705121501.GB1647@thorin>
References: <ca0f59980807041946u5c7c174eqd1314ae05e475e43@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807041946u5c7c174eqd1314ae05e475e43@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Idea: elimination of the normal mode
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
X-List-Received-Date: Sat, 05 Jul 2008 16:37:30 -0000

On Sat, Jul 05, 2008 at 10:46:56AM +0800, Bean wrote:
> If we move the option analyzer from normal.mod to
> kernel, then we can have one unified set of commands.

How much space could this represent?

> About the duplicated commands, we can create a module minicmd to
> include the most basic command

Then we can't have a rescue shell before heap is initialised and minicmd
is loaded.  Should we be concerned about this?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


