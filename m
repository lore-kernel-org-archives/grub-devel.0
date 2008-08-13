Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTJU1-0003Ej-T9
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 12:46:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTJU1-0003EY-4E
	for grub-devel@gnu.org; Wed, 13 Aug 2008 12:46:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTJTz-0003Dc-6S
	for grub-devel@gnu.org; Wed, 13 Aug 2008 12:46:00 -0400
Received: from [199.232.76.173] (port=55055 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTJTy-0003DS-Lg
	for grub-devel@gnu.org; Wed, 13 Aug 2008 12:45:58 -0400
Received: from aybabtu.com ([69.60.117.155]:51119)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KTJTy-0005B1-6J
	for grub-devel@gnu.org; Wed, 13 Aug 2008 12:45:58 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KTJLq-0005z0-0i; Wed, 13 Aug 2008 18:37:34 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KTJSh-0000vm-I1; Wed, 13 Aug 2008 18:44:39 +0200
Date: Wed, 13 Aug 2008 18:44:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080813164439.GA3252@thorin>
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
X-List-Received-Date: Wed, 13 Aug 2008 16:46:01 -0000

On Wed, Aug 13, 2008 at 11:53:27AM -0400, Edward Allcutt wrote:
> [1] http://dev.teamgleim.com/~emallcut/grub2/grub-setup.log

> grub-setup: info: will leave the core image on the filesystem

The blocklist approach should still work, but it's not recommended.

I suggest you allow GRUB to embed core.img instead by adding a BIOS boot
partitition using Parted.  We still need to trace down the problem with
blocklists, but this will tell us whether the problem is related to this
or something else.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


