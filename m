Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqbIp-00042i-Ru
	for mharc-grub-devel@gnu.org; Fri, 09 Nov 2007 16:22:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqbIn-00042I-Sw
	for grub-devel@gnu.org; Fri, 09 Nov 2007 16:22:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqbIk-000424-DF
	for grub-devel@gnu.org; Fri, 09 Nov 2007 16:22:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqbIk-000421-8p
	for grub-devel@gnu.org; Fri, 09 Nov 2007 16:22:06 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IqbIj-0004bF-UQ
	for grub-devel@gnu.org; Fri, 09 Nov 2007 16:22:06 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IqbIi-0002Xb-GP
	for grub-devel@gnu.org; Fri, 09 Nov 2007 22:22:04 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IqbIV-00080C-Pn
	for grub-devel@gnu.org; Fri, 09 Nov 2007 22:21:51 +0100
Date: Fri, 9 Nov 2007 22:21:51 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071109212151.GD23437@thorin>
References: <20071030025408.29550.1597.stgit@tt.roinet.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071030025408.29550.1597.stgit@tt.roinet.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Fix support for recent versions of GNU ld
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
X-List-Received-Date: Fri, 09 Nov 2007 21:22:10 -0000

On Mon, Oct 29, 2007 at 10:54:08PM -0400, Pavel Roskin wrote:
> * aclocal.m4 (grub_PROG_OBJCOPY_ABSOLUTE): Strip section
> .note.gnu.build-id created by the recent versions of GNU ld.
> It causes the test fail.

Why does the test fail with new ld ?  I don't see any strip command before
the objcopy, so if it cope with all the other debugging symbols, why not
this one?

Btw, next time please don't include auto-generated files in your patch ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


