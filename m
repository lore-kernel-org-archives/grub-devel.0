Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCXa8-0004E3-8E
	for mharc-grub-devel@gnu.org; Mon, 23 Nov 2009 06:59:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCXa5-0004DC-Sc
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:59:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCXa1-0004C7-PJ
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:59:45 -0500
Received: from [199.232.76.173] (port=45768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCXa0-0004Bo-Ec
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:59:40 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:42582 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NCXZy-0000uK-VH
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:59:39 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCXZw-000192-Hi
	for grub-devel@gnu.org; Mon, 23 Nov 2009 12:59:37 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCXZt-0006ad-1N
	for grub-devel@gnu.org; Mon, 23 Nov 2009 12:59:33 +0100
Date: Mon, 23 Nov 2009 12:59:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091123115933.GD25009@thorin>
References: <20091123001518.GA13208@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091123001518.GA13208@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext order
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Nov 2009 11:59:46 -0000

On Mon, Nov 23, 2009 at 12:15:18AM +0000, Carles Pina i Estany wrote:
> >From the utilities, something that would be good to priorize?

I think that, barring the obvious strings we'd like to translate (which
you already spotted), utilities should be the top priority.  The other
non-util strings need to be considered carefully, there's no hurry about
them.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


