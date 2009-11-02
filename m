Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N542U-000461-8R
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 16:02:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N542T-00045f-8H
	for grub-devel@gnu.org; Mon, 02 Nov 2009 16:02:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N542O-00042B-KD
	for grub-devel@gnu.org; Mon, 02 Nov 2009 16:02:08 -0500
Received: from [199.232.76.173] (port=42845 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N542O-000428-Hu
	for grub-devel@gnu.org; Mon, 02 Nov 2009 16:02:04 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41940 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N542N-0006VZ-Tt
	for grub-devel@gnu.org; Mon, 02 Nov 2009 16:02:04 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N542H-0003NC-R5
	for grub-devel@gnu.org; Mon, 02 Nov 2009 22:01:57 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N542L-0003Lp-10
	for grub-devel@gnu.org; Mon, 02 Nov 2009 22:02:01 +0100
Date: Mon, 2 Nov 2009 22:02:00 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091102210200.GA12763@thorin>
References: <20091102193605.GN4515@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091102193605.GN4515@const.famille.thibault.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH,HURD] Fix GNU/Hurd menu entry generation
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
X-List-Received-Date: Mon, 02 Nov 2009 21:02:09 -0000

On Mon, Nov 02, 2009 at 08:36:05PM +0100, Samuel Thibault wrote:
> Hello,
> 
> The patch below fixes menu entry generation for GNU/Hurd.

Committed.  Btw, next time please use text/plain attachments.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


