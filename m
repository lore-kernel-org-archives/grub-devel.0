Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTJmX-0006IP-3Q
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 13:05:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTJmW-0006Gx-3M
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:05:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTJmT-0006EM-I8
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:05:07 -0400
Received: from [199.232.76.173] (port=48584 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTJmT-0006Dj-0B
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:05:05 -0400
Received: from aybabtu.com ([69.60.117.155]:52937)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KTJmS-0002cE-9A
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:05:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KTJeK-00060C-SE; Wed, 13 Aug 2008 18:56:41 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KTJlI-00018u-14; Wed, 13 Aug 2008 19:03:52 +0200
Date: Wed, 13 Aug 2008 19:03:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080813170351.GA4255@thorin>
References: <48A30377.2060707@gleim.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48A30377.2060707@gleim.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 494589@bugs.debian.org
Subject: Re: grub-setup fails with "error message = file not found"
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
X-List-Received-Date: Wed, 13 Aug 2008 17:05:08 -0000

On Wed, Aug 13, 2008 at 11:53:27AM -0400, Edward Allcutt wrote:
> [2] http://dev.teamgleim.com/~emallcut/grub2/sda.mbr.gz
> [3] http://dev.teamgleim.com/~emallcut/grub2/sda1.gz

Those scattered pieces of disk are not very useful.  My suspicion is that
grub-setup has trashed your GPT metadata.  Can you verify that all your
partitions are still readable from real GRUB, and that files are accessible
as well? (from a rescue disk or so)

grub-fstest / grub-emu checks are not that reliable, since they might still
work because of the host OS disk cache.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


