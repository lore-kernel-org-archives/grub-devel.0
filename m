Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jmol1-0004P1-D2
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 07:27:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jmokz-0004MW-4a
	for grub-devel@gnu.org; Fri, 18 Apr 2008 07:27:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jmokw-0004Kv-Jm
	for grub-devel@gnu.org; Fri, 18 Apr 2008 07:27:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jmokw-0004Kc-2f
	for grub-devel@gnu.org; Fri, 18 Apr 2008 07:27:50 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jmokv-0004Se-IK
	for grub-devel@gnu.org; Fri, 18 Apr 2008 07:27:49 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jmokp-0003YD-BL
	for grub-devel@gnu.org; Fri, 18 Apr 2008 13:27:43 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JmokS-0006xc-K0
	for grub-devel@gnu.org; Fri, 18 Apr 2008 13:27:20 +0200
Date: Fri, 18 Apr 2008 13:27:20 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080418112720.GC26239@thorin>
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48086495.1c365e0a.2f2f.107f@mx.google.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: TPM support with SATA drives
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
X-List-Received-Date: Fri, 18 Apr 2008 11:27:53 -0000

On Fri, Apr 18, 2008 at 11:06:19AM +0200, Laurent Dufréchou wrote:
> 
> Now, Ive just discovered Grub2.
> 
> Im wondering if there is some patch to add support for TPM chip and
> measurement of files on system, thus on sata drive.

Just in case my last message was a bit too confusing, measurement is something
that I think would be nice to have.  It just happens that we don't need a TPM
at all to implement it (TPM is not about measuring but _being_ measured, and
by an hostile party).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


