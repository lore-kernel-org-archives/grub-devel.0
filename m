Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K91jw-0005i6-Dp
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 13:46:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K91jt-0005h1-L9
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:46:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K91jr-0005fk-Sj
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:46:33 -0400
Received: from [199.232.76.173] (port=45962 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K91jr-0005fh-QE
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:46:31 -0400
Received: from aybabtu.com ([69.60.117.155]:34768)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K91jr-0001DD-Jg
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:46:31 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K91hS-00070E-Tv
	for grub-devel@gnu.org; Wed, 18 Jun 2008 19:44:03 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K91jT-0006lP-Nr
	for grub-devel@gnu.org; Wed, 18 Jun 2008 19:46:07 +0200
Date: Wed, 18 Jun 2008 19:46:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080618174607.GE25553@thorin>
References: <20080617104448.2b43f109@gibibit.com>
	<20080617203710.GA31785@thorin>
	<20080617153154.143e2e20@gibibit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080617153154.143e2e20@gibibit.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Tidy up 'make' output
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
X-List-Received-Date: Wed, 18 Jun 2008 17:46:34 -0000

On Tue, Jun 17, 2008 at 03:31:54PM -0700, Colin D Bennett wrote:
> I'm all for warning-free code, but if we try to
> use -Werror, the code won't even begin to compile in the current state.

Of course, I wasn't proposing to add -Werror in the current state and just
throw the hot potato into everyone ;-)

Ideally, someone (or all of us ;-)) could do the work to eliminate those
warnings, then add -Werror, and at that point it's the responsibility of
every contributor that new code is warning-free.

So is the proposed situation you don't like, or the path that would be
needed to archieve it?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


