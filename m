Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NK1zs-0004Bb-I2
	for mharc-grub-devel@gnu.org; Sun, 13 Dec 2009 22:53:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NK1zq-0004BO-9Z
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:53:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NK1zl-0004Aw-Oo
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:53:17 -0500
Received: from [199.232.76.173] (port=56743 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NK1zl-0004At-Jj
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:53:13 -0500
Received: from norbert.marlboro.edu ([206.192.68.80]:50132)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NK1zl-0007OF-Dv
	for grub-devel@gnu.org; Sun, 13 Dec 2009 22:53:13 -0500
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by norbert.marlboro.edu (Postfix) with ESMTP id B89F536A033;
	Sun, 13 Dec 2009 22:52:57 -0500 (EST)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id E47DE11E6F2;
	Sun, 13 Dec 2009 22:52:56 -0500 (EST)
Received: from [10.1.4.38] (mdhcp38.marlboro.edu [10.1.4.38])
	by xyz.marlboro.edu (Postfix) with ESMTP id 9DF7F3AC029;
	Sun, 13 Dec 2009 22:52:45 -0500 (EST)
Message-ID: <4B25B694.6050602@isaac.cedarswampstudios.org>
Date: Sun, 13 Dec 2009 22:52:52 -0500
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1260523561-19086-1-git-send-email-yi.zhu@intel.com>	<1260524367.2832.10.camel@fz.local>	<1260758922.12157.281.camel@debian>	<c202cdf80912131859q7d71ea4exbef85d74dfc1c878@mail.gmail.com>	<2e59e6970912131908sd8e23bbu7caaaadbbd3815bd@mail.gmail.com>	<4B25B005.20206@isaac.cedarswampstudios.org>
	<1260761730.12157.342.camel@debian>
In-Reply-To: <1260761730.12157.342.camel@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: B89F536A033.A6F08
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-1.799,
	required 6, autolearn=disabled, ALL_TRUSTED -1.80, BAYES_50 0.00)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1261367580.85519@HVpa6ZBabGnxKwnENptFVg
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Backup old boot sectors before installation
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
X-List-Received-Date: Mon, 14 Dec 2009 03:53:18 -0000

Zhu Yi wrote:
> On Mon, 2009-12-14 at 11:24 +0800, Isaac Dupree wrote:
>> hmm....
>> bootloader installation is often done by distro install-CDs.
>>
>> Will the distro be smart enough to save these backups to the disk 
>> somewhere sensible, rather than to the temporary in-memory
>> filesystem? 
> 
> The backup files will (normally) be stored in /boot/grub/ together with
> grub.cfg and core.img.

if it's there, then excellent, you are right.  After all, /boot/grub 
needs to be permanently on the disk in order for the installed 
bootloader to work, also :-)


