Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jtj0U-0002US-Qe
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 08:44:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jtj0S-0002S3-SE
	for grub-devel@gnu.org; Wed, 07 May 2008 08:44:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jtj0O-0002OV-C6
	for grub-devel@gnu.org; Wed, 07 May 2008 08:44:24 -0400
Received: from [199.232.76.173] (port=39312 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jtj0O-0002OS-65
	for grub-devel@gnu.org; Wed, 07 May 2008 08:44:20 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jtj0N-0007VL-PS
	for grub-devel@gnu.org; Wed, 07 May 2008 08:44:19 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jtj0K-0004uO-KM
	for grub-devel@gnu.org; Wed, 07 May 2008 14:44:18 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JtizW-0004Jw-Uq
	for grub-devel@gnu.org; Wed, 07 May 2008 14:43:26 +0200
Date: Wed, 7 May 2008 14:43:26 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080507124326.GA16492@thorin>
References: <1209065321.2063.8.camel@localhost.localdomain>
	<1210087760.30746.44.camel@zakaz.uk.xensource.com>
	<1210109603.20736.14.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1210109603.20736.14.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Please support installation on Xen virtual block devices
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
X-List-Received-Date: Wed, 07 May 2008 12:44:25 -0000

On Tue, May 06, 2008 at 05:33:23PM -0400, Pavel Roskin wrote:
> On Tue, 2008-05-06 at 16:29 +0100, Ian Campbell wrote:
> > Any comments on this patch?
> 
> It's basically OK, bug please provide the GNU style ChangeLog entry.
> The second part of the patch doesn't need preprocessor conditionals
> because it's already compiled for Linux only.  Please use tabs for
> indentation rather than 8 spaces.  The innermost block is indented two
> spaces too far.

Ian, it looks like you copied this style from existing code.  Is that so?

In that case, I don't think the indentation issue concerns your patch (if we
have to fix indentation, we could just do it in the whole file).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


