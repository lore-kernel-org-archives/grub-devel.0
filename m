Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WnWqx-00088U-Fw
	for mharc-grub-devel@gnu.org; Thu, 22 May 2014 13:32:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44855)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1WnWqo-00083L-6q
	for grub-devel@gnu.org; Thu, 22 May 2014 13:32:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1WnWqg-0005Ou-Ds
	for grub-devel@gnu.org; Thu, 22 May 2014 13:32:18 -0400
Received: from mta5.srv.hcvlny.cv.net ([167.206.4.200]:48956)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1WnWqg-0005Oh-AC
	for grub-devel@gnu.org; Thu, 22 May 2014 13:32:10 -0400
Received: from pavo (ool-44c537b4.dyn.optonline.net [68.197.55.180])
	by mta5.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0N5Z004MDKPK8CI0@mta5.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 22 May 2014 13:32:08 -0400 (EDT)
Received: from gavron by pavo with local (Exim 4.82)
	(envelope-from <cjns1989@gmail.com>)
	id 1WnWqe-0003TT-8I	for grub-devel@gnu.org;
	Thu, 22 May 2014 13:32:08 -0400
Date: Thu, 22 May 2014 13:32:08 -0400
From: Chris Jones <cjns1989@gmail.com>
Subject: Re: Grub2 theme error: "png: interlace method not supported"
In-reply-to: <537D2552.6090208@prpcompany.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20140522173208.GB1741@pavo.local>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <537D2552.6090208@prpcompany.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Solaris 10
X-Received-From: 167.206.4.200
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 22 May 2014 17:32:26 -0000

On Wed, May 21, 2014 at 06:14:42PM EDT, John Hupp wrote:

> I'm trying to design a theme, and I'm using a certain png file for
> both desktop-image and GRUB_BACKGROUND.  After I update-grub and
> reboot, I get error: png: interlace method not supported.

[...]

Open the png in the Gimp and "export" (file menu) it to whatever.png.
You will be presented with a popup with "advanced options". Uncheck
"progressive" before clicking "Export".

If I understand the message correctly this should solve your problem.

CJ

