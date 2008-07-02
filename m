Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KE3GR-0001fN-Ai
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 10:24:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KE3GP-0001dR-GN
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:24:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KE3GO-0001c7-4f
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:24:53 -0400
Received: from [199.232.76.173] (port=57729 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KE3GN-0001bw-T7
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:24:51 -0400
Received: from aybabtu.com ([69.60.117.155]:43183)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KE3GN-0008Gp-6P
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:24:51 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KE3CV-0008Hm-J7; Wed, 02 Jul 2008 16:20:53 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KE3Fb-0005ff-21; Wed, 02 Jul 2008 16:24:03 +0200
Date: Wed, 2 Jul 2008 16:24:03 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub developers mailing list <grub-devel@gnu.org>,
	488840-forwarded@bugs.debian.org
Message-ID: <20080702142403.GB21064@thorin>
References: <20080701165537.GA7695@piper.oerlikon.madduck.net>
	<20080701175607.GB26400@thorin>
	<20080702105217.GA23665@piper.oerlikon.madduck.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080702105217.GA23665@piper.oerlikon.madduck.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: grub kernel flavours (feature proposal)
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
X-List-Received-Date: Wed, 02 Jul 2008 14:24:53 -0000

On Wed, Jul 02, 2008 at 12:52:17PM +0200, martin f krafft wrote:
> also sprach Robert Millan <rmh@aybabtu.com> [2008.07.01.1956 +0200]:
> > The usual way to alter behaviour of our update-grub add-ons is to define
> > variables in /etc/default/grub.  However, what you want to do can result
> > in a quite complicated layout (I suppose we'll have to live with that).
> 
> Isn't /etc/default/grub a Debian thing?

Upstream update-grub groks it, but doesn't provide a sample.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


