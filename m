Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNnEm-00005x-Tf
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 05:47:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNnEl-0008Ui-76
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:47:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNnEj-0008QW-FQ
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:47:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNnEj-0008Q9-9k
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:47:09 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNnEj-0005ed-14
	for grub-devel@gnu.org; Sat, 09 Feb 2008 05:47:09 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNnEh-0000QS-Cs
	for grub-devel@gnu.org; Sat, 09 Feb 2008 11:47:07 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNnD5-0007Me-56
	for grub-devel@gnu.org; Sat, 09 Feb 2008 11:45:27 +0100
Date: Sat, 9 Feb 2008 11:45:27 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080209104526.GB21087@thorin>
References: <20080206163908.GA3027@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080206163908.GA3027@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use debug=all in util/ to increase verbosity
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
X-List-Received-Date: Sat, 09 Feb 2008 10:47:11 -0000

On Wed, Feb 06, 2008 at 05:39:08PM +0100, Robert Millan wrote:
> 
> What do you think of this?  It worked very well for me when I just wanted
> to debug a problem with disk/raid.c.
> 
> Should we add the same to other util/ commands like grub-setup ?

Added.  Also for grub-setup.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


