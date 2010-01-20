Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXkA9-0002Tz-7S
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 18:40:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXkA7-0002Ro-K8
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:40:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXkA3-0002Lx-EA
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:40:35 -0500
Received: from [199.232.76.173] (port=39794 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXkA3-0002Lc-9t
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:40:31 -0500
Received: from nereid.marlboro.edu ([206.192.68.76]:60366)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NXkA2-0004D5-S9
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:40:31 -0500
Received: from [192.168.1.102] (71-10-224-192.dhcp.oxfr.ma.charter.com
	[71.10.224.192]) (Authenticated sender: idupree)
	by nereid.marlboro.edu (Postfix) with ESMTPSA id F2FC7234084;
	Wed, 20 Jan 2010 18:40:14 -0500 (EST)
Message-ID: <4B57945E.3030108@isaac.cedarswampstudios.org>
Date: Wed, 20 Jan 2010 18:40:14 -0500
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100120233042.GA4749@pina.cat>
In-Reply-To: <20100120233042.GA4749@pina.cat>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: F2FC7234084.AFCF8
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-1.799,
	required 5.5, autolearn=disabled, ALL_TRUSTED -1.80, BAYES_50 0.00)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1264635616.2625@ytluTDgx16IZ/qT7tW/5iw
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: handling "/"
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
X-List-Received-Date: Wed, 20 Jan 2010 23:40:36 -0000

Carles Pina i Estany wrote:
> Is this not everywhere? I've not verified if POSIX paths says this, but
> would avoid the things that has been patching and unpatching today.

I believe it is POSIX mandated paths behavior.  (Windows on the other 
hand has limitations on the number of slashes/backslashes... I heard 
somewhere that it allows two but not three-or-more)

-Isaac


