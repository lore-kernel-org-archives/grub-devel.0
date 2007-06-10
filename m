Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HxKUx-0004M5-LA
	for mharc-grub-devel@gnu.org; Sun, 10 Jun 2007 06:18:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HxKUt-0004KY-0w
	for grub-devel@gnu.org; Sun, 10 Jun 2007 06:18:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HxKUp-0004JX-My
	for grub-devel@gnu.org; Sun, 10 Jun 2007 06:18:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HxKUp-0004JG-14
	for grub-devel@gnu.org; Sun, 10 Jun 2007 06:18:07 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HxKUo-00051Y-UM
	for grub-devel@gnu.org; Sun, 10 Jun 2007 06:18:07 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HxKUk-0003Ii-U3
	for grub-devel@gnu.org; Sun, 10 Jun 2007 12:18:04 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HxKVT-0006O1-Hi
	for grub-devel@gnu.org; Sun, 10 Jun 2007 12:18:47 +0200
Date: Sun, 10 Jun 2007 12:18:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070610101847.GA23918@aragorn>
References: <20070609045616.GA9839@ws3.vdp.com> <87645x2ebq.fsf@xs4all.nl>
	<20070610034253.GA617@ws3.vdp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070610034253.GA617@ws3.vdp.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: history of fsys_ntfs.c (Re: Update for NTFS file system driver)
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
X-List-Received-Date: Sun, 10 Jun 2007 10:18:12 -0000

On Sun, Jun 10, 2007 at 11:42:53AM +0800, Bean wrote:
> > Did you write all the code yourself or did you use code from another
> > project, like Linux or grub4dos or so?
> >
> 
> Yes, I write the code myself, which is based on the NTFS driver fsys_ntfs.c in grub4dos.

I had a look at that file, trying to trace its origin.  As for the file header,
it seems that Samuel Leo <samuel@szonline.net> wrote it.  GRUB maintainers, do
we need to contact Samuel about this, or can we take the copyright as ok now ?

His patch (for GRUB Legacy) was sent to bug-grub in 2003:

  http://lists.gnu.org/archive/html/bug-grub/2003-04/msg00032.html

It was also discussed on 2005:

  http://lists.gnu.org/archive/html/bug-grub/2005-05/msg00046.html

There are also a few bugs in Savannah:

  http://savannah.gnu.org/bugs/?4149
  http://savannah.gnu.org/bugs/?9180

Some contain improvements/fixes that I guess they have made into grub4dos
already, hence present in the patch Bean sent.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


