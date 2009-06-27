Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKWvN-000713-Lr
	for mharc-grub-devel@gnu.org; Sat, 27 Jun 2009 08:22:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKWvL-00070f-Vf
	for grub-devel@gnu.org; Sat, 27 Jun 2009 08:22:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKWvH-0006w7-4I
	for grub-devel@gnu.org; Sat, 27 Jun 2009 08:22:27 -0400
Received: from [199.232.76.173] (port=43271 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKWvH-0006w0-08
	for grub-devel@gnu.org; Sat, 27 Jun 2009 08:22:23 -0400
Received: from aybabtu.com ([69.60.117.155]:40637)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MKWvG-0006Lm-ML
	for grub-devel@gnu.org; Sat, 27 Jun 2009 08:22:22 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MKVro-0007p6-Ch; Sat, 27 Jun 2009 13:14:44 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MKWvD-0007cG-BK; Sat, 27 Jun 2009 14:22:19 +0200
Date: Sat, 27 Jun 2009 14:22:19 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Felix Zielcke <fzielcke@z-51.de>
Message-ID: <20090627122219.GA29196@thorin>
References: <E1MGynD-0005z5-PM@cvs.savannah.gnu.org>
	<20090620134351.GA22660@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090620134351.GA22660@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Cc: grub-devel@gnu.org
Subject: Re: [2338] 2009-06-17  Felix Zielcke  <fzielcke@z-51.de>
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
X-List-Received-Date: Sat, 27 Jun 2009 12:22:28 -0000

On Sat, Jun 20, 2009 at 03:43:51PM +0200, Robert Millan wrote:
> 
> Hi Felix,
> 
> This commit looks wrong.  grub_file_open is already supposed to set
> grub_errno and grub_errmsg appropiately.
> 
> Is there a specific problem you wanted to fix here?

Hi,

I reverted this.  If there's something that needs fixing here, let us know
about it! :-)

Thanks

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


