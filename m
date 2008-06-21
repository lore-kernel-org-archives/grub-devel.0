Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KA3rl-0006Z6-2Q
	for mharc-grub-devel@gnu.org; Sat, 21 Jun 2008 10:14:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KA3rj-0006Yt-KI
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:14:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KA3rj-0006Yb-5U
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:14:55 -0400
Received: from [199.232.76.173] (port=36754 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KA3ri-0006YY-UT
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:14:54 -0400
Received: from aybabtu.com ([69.60.117.155]:42648)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KA3ri-0001Gl-Jz
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:14:54 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KA3p2-0003IR-6h
	for grub-devel@gnu.org; Sat, 21 Jun 2008 16:12:08 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KA3rI-0006PP-Eg
	for grub-devel@gnu.org; Sat, 21 Jun 2008 16:14:28 +0200
Date: Sat, 21 Jun 2008 16:14:28 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080621141428.GB24465@thorin>
References: <1213874531.10018.5.camel@localhost> <20080619122137.GB9906@thorin>
	<1213882606.10018.9.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1213882606.10018.9.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Small fix in i386 grub-setup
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
X-List-Received-Date: Sat, 21 Jun 2008 14:14:55 -0000

On Thu, Jun 19, 2008 at 03:36:46PM +0200, Javier Martín wrote:
> > 
> > Thanks.  Please could you include a ChangeLog entry?
> 
> Erm, ok... I didn't know if I just had to write it here or include it in
> the patch, so I did the latter

I think it's better to include it here (or in the patch header) instead of
making it part of the patch, because otherwise it tends to break when ChangeLog
changes.

But then again, it's no big deal ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


