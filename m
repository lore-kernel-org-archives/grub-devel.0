Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K9J89-0003CS-9R
	for mharc-grub-devel@gnu.org; Thu, 19 Jun 2008 08:20:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K9J87-0003Ar-3u
	for grub-devel@gnu.org; Thu, 19 Jun 2008 08:20:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K9J85-0003A7-7D
	for grub-devel@gnu.org; Thu, 19 Jun 2008 08:20:42 -0400
Received: from [199.232.76.173] (port=49969 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K9J84-00039w-Sl
	for grub-devel@gnu.org; Thu, 19 Jun 2008 08:20:40 -0400
Received: from aybabtu.com ([69.60.117.155]:52594)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K9J84-0002eH-RW
	for grub-devel@gnu.org; Thu, 19 Jun 2008 08:20:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1K9J5a-0004Wg-NP
	for grub-devel@gnu.org; Thu, 19 Jun 2008 14:18:07 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K9J7e-0002bx-U4
	for grub-devel@gnu.org; Thu, 19 Jun 2008 14:20:14 +0200
Date: Thu, 19 Jun 2008 14:20:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080619122014.GA9906@thorin>
References: <20080616091535.GA17206@thorin> <20080618221502.GA24751@thorin>
	<1213833412.5258.5.camel@dv> <200806190414.03881.okuji@enbug.org>
	<1213843023.5258.54.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1213843023.5258.54.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Thu, 19 Jun 2008 12:20:43 -0000

On Wed, Jun 18, 2008 at 10:37:03PM -0400, Pavel Roskin wrote:
> On Thu, 2008-06-19 at 04:14 +0200, Yoshinori K. Okuji wrote:
> 
> > I took a look at lzma 4.32.6. All code in liblzmadec is licensed with LGPL 2.1 
> > or any later version. So where is the problem?
> 
> Indeed, the "any later version" provision is there.  It wasn't mentioned
> in the original discussion.  Then we are fine.

Maybe I didn't check in the right place.  Anyway, the matrix at:

  http://www.gnu.org/licenses/gpl-faq.html#AllCompatibility

seems to indicate LGPL 2.1 and GPL 3 are compatible.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


