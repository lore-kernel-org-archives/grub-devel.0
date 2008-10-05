Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KmRUs-0007Di-2S
	for mharc-grub-devel@gnu.org; Sun, 05 Oct 2008 07:09:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KmRUp-0007Cb-0l
	for grub-devel@gnu.org; Sun, 05 Oct 2008 07:09:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KmRUo-0007C9-AN
	for grub-devel@gnu.org; Sun, 05 Oct 2008 07:09:54 -0400
Received: from [199.232.76.173] (port=58175 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KmRUo-0007C4-2x
	for grub-devel@gnu.org; Sun, 05 Oct 2008 07:09:54 -0400
Received: from aybabtu.com ([69.60.117.155]:46379)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KmRUo-0004dt-2i
	for grub-devel@gnu.org; Sun, 05 Oct 2008 07:09:54 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KmRHH-00046f-Lp
	for grub-devel@gnu.org; Sun, 05 Oct 2008 12:55:56 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KmRSr-0003uz-9B
	for grub-devel@gnu.org; Sun, 05 Oct 2008 13:07:53 +0200
Date: Sun, 5 Oct 2008 13:07:53 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081005110753.GD5541@thorin>
References: <200809232051.22749.bakshi12@gmail.com> <48D916F7.10001@nic.fi>
	<ca0f59980809231942x5c897a5fqb6da3d89351d4bf4@mail.gmail.com>
	<48E12720.3030806@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48E12720.3030806@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 summer code theme in debian?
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
X-List-Received-Date: Sun, 05 Oct 2008 11:09:55 -0000

On Mon, Sep 29, 2008 at 10:06:08PM +0300, Vesa Jääskeläinen wrote:
> 
> Our second GSoC project for USB needs a bit more testing and perhaps
> some cleanups (Marco & Robert any comments?).

Marco seems to be busy atm;  anyway, the biggest blocker I see right now is
that the proposal for handlers (which implicitly includes terminal input &
output split) is stuck.

Ah and I don't have much time lately either :-(

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


